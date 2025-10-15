import { createSlice, createAsyncThunk } from "@reduxjs/toolkit";
import {getPost} from "../services/postService";

export const fetchPost = createAsyncThunk(
    "post/fetch",
    async () =>{
        const response = await getPost();
        return response;
    }
);

const postSlice = createSlice({
    name: "post",
    initialState:{
         result: null,
        loading: false,
        error: null
    },
    reducers:{
        clearPost(state){
            state.result=null;
        }
    },

    extraReducers:(builder) =>{
        builder
            .addCase(fetchPost.pending,(state)=>{
                state.loading= true;
                state.error = null;
            })
            .addCase(fetchPost.fulfilled,(state,action)=>{
                state.loading=false;
                state.result=action.payload;
            })
            .addCase(fetchPost.rejected,(state,action) =>{
                state.loading= true;
                state.error= action.error.message;
            })
    }
})
export const { clearPost } = postSlice.actions;
export default postSlice.reducer;