import tkinter as tk
from tkinter import filedialog
from faiss_utils import search_similar_images

if __name__ == "__main__":
    # 🖼 Mở hộp thoại chọn ảnh
    root = tk.Tk()
    root.withdraw()  # Ẩn cửa sổ chính
    query_path = filedialog.askopenfilename(
        title="Chọn ảnh để tìm kiếm",
        filetypes=[("Image Files", "*.jpg *.jpeg *.png *.bmp *.webp")]
    )

    if not query_path:
        print("Bạn chưa chọn ảnh nào!")
    else:
        print(f" Ảnh được chọn: {query_path}")
        search_similar_images(query_path, top_k=5)
