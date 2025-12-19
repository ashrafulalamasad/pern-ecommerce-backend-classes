import { prisma } from "../database/prisma.js";
import { z } from "zod";

export const getAllCategory = async (req, res) => {
  const categories = await prisma.category.findMany();
  res.json({
    status: 'success',
    message: 'Category fetched Successfully',
    data: { categories }
  });
};

export const getACategory = async (req, res) => {
  const categoryId = req.params.id;
  const categorySchema = z.object({
    id: z.uuid()
  });
  const { success, error } = categorySchema.safeParse({
    id: categoryId
  });
  if (!success){
    return res.status(400).json({
      status: 'error',
      message: 'Bad request',
      data: z.flattenError(error)
    });
  }
  const category = await prisma.category.findUnique({
    where: {
        id: categoryId
    }
  });
  if (!category) {
    return res.status(404).json({
      status: 'error',
      message: 'Category not found',
    });
  }
  res.json({
    status: 'success',
    message: 'Category fetched Successfully',
    data: { category }
  });
}

export const createCategory = async (req, res) =>{
  const categoryCreateSchema = z.object({
    name: z.string().min(3),
    description: z.string().min(5)
  });
  const { success, data, error } = categoryCreateSchema.safeParse(req.body);
  if (!success){
    return res.status(400).json({
      status: 'error',
      message: 'Bad request',
      data: z.flattenError(error)
    });
  }
  const categoryPayload = {
    name: data.name,
    description: data.description
  }
  const createdCategory = await prisma.category.create({
    data: categoryPayload
  });
  res.json({
    status: 'success',
    message: 'Category created Successfully',
    data: { category: createdCategory }
  });
};

export const updateCategory = async (req, res) =>{
  const categoryId = req.params.id;
  const categorySchema = z.object({
    id: z.uuid()
  });
  const { success: paramSuccess, data: paramData, error: paramError } = categorySchema.safeParse({
    id: categoryId
  });
  if (!paramSuccess){
    return res.status(400).json({
      status: 'error',
      message: 'Bad request',
      data: z.flattenError(paramError)
    });
  }
  const categoryUpdateSchema = z.object({
    name: z.string().min(3).optional(),
    description: z.string().min(5).optional()
  });
  const { success: bodySuccess, data: bodyData, error: bodyError } = categoryUpdateSchema.safeParse(req.body);
  if (!bodySuccess){
    return res.status(400).json({
      status: 'error',
      message: 'Bad request',
      data: z.flattenError(bodyError)
    });
  }
  const updatedCategory = await prisma.category.update({
    where: {
      id: categoryId
    },
    data: bodyData
  });
  res.json({
    status: 'success',
    message: 'Category updated Successfully',
    data: { category: updatedCategory }
  });
};

export const deleteCategory = async (req, res) =>{
  const categoryId = req.params.id;
  const categorySchema = z.object({
    id: z.uuid()
  });
  const { success, error } = categorySchema.safeParse({
    id: categoryId
  });
  if (!success){
    res.status(400).json({
      status: 'error',
      message: 'Bad request',
      data: z.flattenError(error)
    });
  }
  const existingCategory = await prisma.category.findUnique({
    where: {
        id: categoryId
    }
  });
  if (!existingCategory){
    return  res.status(404).json({
      status: 'error',
      message: 'Category not found',
    });
  }
  const deletedCategory = await prisma.category.delete({
    where: {
        id: categoryId
    }
  });
  res.json({
    status: 'success',
    message: 'Category deleted Successfully',
    data: { category: deletedCategory }
  })
};
