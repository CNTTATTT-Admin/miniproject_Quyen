import faiss
import numpy as np
import os
import glob
from embedding_utils import process_image_with_background_removal


index_path="faiss_index.bin"
metadata_path="metadata.npy"

def get_image_files(image_dir, extensions=None):
    """Lấy danh sách tất cả file ảnh từ thư mục"""
    if extensions is None:
        extensions = ['*.jpg', '*.JPG', '*.jpeg', '*.JPEG',
                      '*.png', '*.PNG', '*.bmp', '*.BMP',
                      '*.gif', '*.GIF', '*.tiff', '*.TIFF',
                      '*.webp', '*.WEBP']

    image_files = []
    for ext in extensions:
        image_files.extend(glob.glob(os.path.join(image_dir, ext)))

    return sorted(image_files)

def search_similar_images(query_img_path: str, top_k: int = 5, threshold: float = 0.7):
    """
    Tìm top_k ảnh có embedding gần nhất với ảnh query trong FAISS index (IndexFlatL2).
    Nếu trùng product_id -> chỉ giữ lại bản ghi có khoảng cách nhỏ nhất.
    """

    if not (os.path.exists(index_path) and os.path.exists(metadata_path)):
        print("❌ FAISS index hoặc metadata chưa tồn tại!")
        return []

    # Load index + metadata
    index = faiss.read_index(index_path)
    metadata = np.load(metadata_path, allow_pickle=True).tolist()

    # Nếu index không phải IndexFlatL2 -> convert lại
    if not isinstance(index, faiss.IndexFlatL2):
        xb = index.reconstruct_n(0, index.ntotal)
        d = xb.shape[1]
        index = faiss.IndexFlatL2(d)
        index.add(xb)
        faiss.write_index(index, index_path)
        print("✅ Đã chuyển sang IndexFlatL2.")

    # Xử lý ảnh query
    query_embedding = process_image_with_background_removal(query_img_path)
    if query_embedding is None:
        print("⚠️ Không thể tạo embedding cho ảnh query.")
        return []

    query_embedding = np.array(query_embedding, dtype=np.float32).reshape(1, -1)

    # Tìm kiếm
    distances, indices = index.search(query_embedding, top_k * 3)  # lấy rộng hơn để lọc trùng
    raw_results = []

    for idx, dist in zip(indices[0], distances[0]):
        if idx < len(metadata):
            pid = metadata[idx]
            if dist < threshold:
                raw_results.append({
                    "product_id": pid,
                    "distance": float(dist)
                })

    # 👉 Lọc trùng product_id: giữ khoảng cách nhỏ nhất
    unique_results = {}
    for item in raw_results:
        pid = item["product_id"]
        dist = item["distance"]
        if pid not in unique_results or dist < unique_results[pid]["distance"]:
            unique_results[pid] = item

    # Chuyển sang danh sách và sắp xếp theo khoảng cách tăng dần
    final_results = sorted(unique_results.values(), key=lambda x: x["distance"])[:top_k]

    # In kết quả
    print("\n🎯 Kết quả tìm kiếm sau khi lọc trùng:")
    for rank, res in enumerate(final_results, start=1):
        print(f"  {rank}. product_id={res['product_id']} | khoảng cách={res['distance']:.6f}")

    return final_results



def save_faiss(embedding: np.ndarray, product_id: int):
    """
    Lưu embedding và product_id vào FAISS index + metadata.
    Tự động tạo mới nếu chưa có file index.
    """
    try:
        # Ép kiểu float32 để tương thích với FAISS
        embedding = np.array(embedding, dtype=np.float32)

        # Đảm bảo shape (1, d)
        if embedding.ndim == 1:
            embedding = np.expand_dims(embedding, axis=0)

        d = embedding.shape[1]

        # Load FAISS index và metadata nếu có
        if os.path.exists(index_path) and os.path.exists(metadata_path):
            index = faiss.read_index(index_path)
            metadata = np.load(metadata_path, allow_pickle=True).tolist()
        else:
            print(" Tạo FAISS index mới...")
            index = faiss.IndexFlatL2(d)  # khoảng cách Euclidean
            metadata = []

        # Thêm embedding vào index
        index.add(embedding)
        metadata.append(product_id)

        # Lưu lại
        faiss.write_index(index, index_path)
        np.save(metadata_path, np.array(metadata, dtype=object))

        print(f" Đã lưu embedding (id={product_id}), tổng số mẫu = {index.ntotal}")

    except Exception as e:
        print(f" Lỗi khi lưu FAISS index: {e}")







