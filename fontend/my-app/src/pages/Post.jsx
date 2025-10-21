import "../assets/styles/post.css"
import { getPost } from "../services/postService";
import { useState, useEffect } from "react";
import { useDispatch, useSelector } from "react-redux";
import { fetchPost } from "../store/postStore";
export default function Post() {
    const dispatch = useDispatch();
    const { result, loading, error } = useSelector((state) => state.profile);
    const [activeMenu, setActiveMenu] = useState(null);
    const [posts, setPosts] = useState([]);
    const toggleMenu = (id) => {
        setActiveMenu(activeMenu === id ? null : id);
    };


    useEffect(() => {
        dispatch(fetchPost());
    }, [dispatch]);

    useEffect(() => {
        if (result) {
            setPosts(result);
        }
        console.log(result)
    }, [result]);

    return (
        <div className="post">
            <div className="post_container">
                {posts.map((posts, index) => (
                    <div key={index} className="post_content">
                        <div className="post_user">
                            <div className="post_user_title">
                                <img src={posts.avatar} alt="avatar" />
                                <div className="post_user_name">
                                    <div className="post_name">{posts.firstname}{posts.lastname}</div>
                                    <span className="post_time">{posts.timeAgo}</span>
                                </div>
                            </div>
                            <div className="post_user_setting">
                                <i onClick={() => toggleMenu(posts.id)} className='bx bx-dots-horizontal-rounded'></i>
                                <div className={`option_post ${activeMenu === posts.id ? "show" : "hide"
                                    }`}>
                                    <div className="option_post_flex">
                                        <i className='bx bx-hide'></i>
                                        <span>Ẩn bài viết</span>
                                    </div>
                                    <div className="option_post_flex">
                                        <i className='bx bx-share-alt'></i>
                                        <span>Chia sẻ</span>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div className="post_context">
                            {posts.context}
                        </div>
                        <div className="post_img">
                            <img src={posts.mediaUrl} alt="" />
                        </div>
                    </div>
                ))};
            </div>
        </div>
    );
}
