// 商品图片上传 - 前端工具函数

// ==================== 1. 单张图片上传 ====================
async function uploadProductImage(productId, imageFile, isPrimary = false) {
  const token = localStorage.getItem('token')
  const formData = new FormData()
  
  // 添加图片文件
  formData.append('image', imageFile)
  // 是否设为主图
  formData.append('is_primary', isPrimary)
  // 排序顺序（可选）
  formData.append('sort_order', 0)
  
  try {
    const response = await fetch(`/products/products/${productId}/upload-image/`, {
      method: 'POST',
      headers: {
        'Authorization': `Token ${token}`
        // 注意：不要设置 Content-Type，浏览器会自动设置为 multipart/form-data
      },
      body: formData
    })
    
    if (!response.ok) {
      throw new Error(`上传失败: ${response.status}`)
    }
    
    const data = await response.json()
    console.log('上传成功:', data)
    return data
    
  } catch (error) {
    console.error('上传错误:', error)
    throw error
  }
}


// ==================== 2. 批量图片上传 ====================
async function uploadProductImagesBatch(productId, imageFiles, isFirstPrimary = true) {
  const token = localStorage.getItem('token')
  const formData = new FormData()
  
  // 添加多个图片文件
  imageFiles.forEach((file, index) => {
    formData.append('images', file)
  })
  
  // 第一张是否设为主图
  formData.append('is_primary', isFirstPrimary)
  
  try {
    const response = await fetch(`/products/products/${productId}/upload-images-batch/`, {
      method: 'POST',
      headers: {
        'Authorization': `Token ${token}`
      },
      body: formData
    })
    
    if (!response.ok) {
      const errorData = await response.json()
      throw new Error(errorData.error || `上传失败: ${response.status}`)
    }
    
    const data = await response.json()
    console.log('批量上传成功:', data)
    return data
    
  } catch (error) {
    console.error('批量上传错误:', error)
    throw error
  }
}


// ==================== 3. 删除商品图片 ====================
async function deleteProductImage(productId, imageId) {
  const token = localStorage.getItem('token')
  
  try {
    const response = await fetch(
      `/products/products/${productId}/delete-image/${imageId}/`,
      {
        method: 'DELETE',
        headers: {
          'Authorization': `Token ${token}`
        }
      }
    )
    
    if (!response.ok) {
      if (response.status === 404) {
        throw new Error('图片不存在或无权删除')
      }
      throw new Error(`删除失败: ${response.status}`)
    }
    
    console.log('删除成功')
    return true
    
  } catch (error) {
    console.error('删除错误:', error)
    throw error
  }
}



