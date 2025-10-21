import httpClient  from "../configurations/httpClient";
import { API } from "../configurations/configuration";

export const getProduct = async (page = 1) => {
    try{
        const response = await httpClient.get(API.GET_PRODUCT, {
            params: {
                page: page,
                size: 100,
            },
        });
        return response.data.result;
    }catch(error){
        console.error('Error fetching product:', error);
        throw error;
    }
};

export const searchAutoComplete = async (text) => {
  try {
    const response = await httpClient.get(API.SEARCH_PRODUCT_AUTOCOMPLETE, {
      params: { prefix: text }, 
    });
    
    return response.data;
  } catch (error) {
    console.error("Error fetching autocomplete suggestions:", error);
  }
};


export const searchText = async (text, limit = 50) => {
  try {
    const response = await httpClient.get(API.SEARCH_PRODUCT_TEXT, {
      params: { keyword: text, limit },
    });
    console.log("Dữ liệu searchText:", response.data.result);
    return response.data.result; // vì backend trả list<Long>
  } catch (error) {
    console.error("Error fetching text search:", error);
    throw error;
  }
};
  


export const searchProduct = async (file, k = 5) => {
    try {
        const formData = new FormData();
        formData.append("file", file);
        formData.append("k", k);

        const response = await httpClient.post(API.SEARCH_PRODUCT, formData, {
            headers: {
                "Content-Type": "multipart/form-data",
            },
        });
        console.log("Response from searchProduct:", response.data.result);
        return response.data.result; 
    } catch (error) {
        console.error("Error searching product:", error);
        throw error;
    }
};