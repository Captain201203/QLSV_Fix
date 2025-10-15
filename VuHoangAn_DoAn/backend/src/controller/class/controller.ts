import {Request, Response} from 'express';
import {ClassService} from '../../services/class/service.js';

export const ClassController = {
    async getAll(req: Request, res: Response){
        try{
            const classes = await ClassService.getAll();
            return res.status(200).json(classes);
        }catch(error: any){
            return res.status(500).json({message: error.message});
        }
    },

    async getById(req: Request, res: Response){
        try{
            const{id} = req.params;
            if(!id){
                return res.status(400).json({message: "id not found"});
            }
            return res.status(200).json(await ClassService.getById(id));
        }catch(error: any){
            return res.status(500).json({message: error.message});
        }
    },

    async create(req: Request, res: Response){
        try{
            const data = req.body;
            const newClass = await ClassService.create(data);
            return res.status(201).json(newClass);

        }catch(error:any){
            return res.status(500).json({message: error.message});
        }
    },

    async update(req: Request, res: Response){
        try{
            const{id} = req.params;

            if(!id){
                return res.status(400).json({message:"id not found"});
            }
            return res.status(200).json(await ClassService.update(id, req.body));
        }catch(error:any){
            return res.status(500).json({message: error.message});
        }
    },

    async delete(req: Request, res: Response){
        try{
            const {id} = req.params;
            if(!id){
                return res.status(400).json({message: "id not found"});
            }
            return res.status(200).json(await ClassService.delete(id));
        }catch(error:any){
            return res.status(500).json({message: error.message});
        }
    },

    async getStudentsInClass(req: Request, res: Response){
        try{
            const {id} = req.params;
            if(!id){
                return res.status(400).json({message: "Class ID is required"});
            }
            
            console.log("🔍 Tìm sinh viên của lớp:", id);
            const students = await ClassService.getStudentInClass(id);
            console.log("✅ Tìm thấy", students.length, "sinh viên");
            
            return res.status(200).json({
                classId: id,
                totalStudents: students.length,
                students: students
            });
        }catch(error: any){
            console.error("❌ Lỗi khi lấy sinh viên theo lớp:", error);
            return res.status(500).json({
                message: "Không thể lấy danh sách sinh viên",
                error: error.message
            });
        }
    },

    async getStudentsInClassByName(req: Request, res: Response){
        try{
            const {className} = req.params;
            if(!className){
                return res.status(400).json({message: "Class name is required"});
            }
            
            console.log("🔍 Tìm sinh viên của lớp:", className);
            const students = await ClassService.getStudentInClassByName(className);
            console.log("✅ Tìm thấy", students.length, "sinh viên");
            
            return res.status(200).json({
                className: className,
                totalStudents: students.length,
                students: students
            });
        }catch(error: any){
            console.error("❌ Lỗi khi lấy sinh viên theo tên lớp:", error);
            return res.status(500).json({
                message: "Không thể lấy danh sách sinh viên",
                error: error.message
            });
        }
    }
}