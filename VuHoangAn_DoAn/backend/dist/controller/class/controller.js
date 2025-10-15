import { ClassService } from '../../services/class/service.js';
export const ClassController = {
    async getAll(req, res) {
        try {
            const classes = await ClassService.getAll();
            return res.status(200).json(classes);
        }
        catch (error) {
            return res.status(500).json({ message: error.message });
        }
    },
    async getById(req, res) {
        try {
            const { id } = req.params;
            if (!id) {
                return res.status(400).json({ message: "id not found" });
            }
            return res.status(200).json(await ClassService.getById(id));
        }
        catch (error) {
            return res.status(500).json({ message: error.message });
        }
    },
    async create(req, res) {
        try {
            const data = req.body;
            const newClass = await ClassService.create(data);
            return res.status(201).json(newClass);
        }
        catch (error) {
            return res.status(500).json({ message: error.message });
        }
    },
    async update(req, res) {
        try {
            const { id } = req.params;
            if (!id) {
                return res.status(400).json({ message: "id not found" });
            }
            return res.status(200).json(await ClassService.update(id, req.body));
        }
        catch (error) {
            return res.status(500).json({ message: error.message });
        }
    },
    async delete(req, res) {
        try {
            const { id } = req.params;
            if (!id) {
                return res.status(400).json({ message: "id not found" });
            }
            return res.status(200).json(await ClassService.delete(id));
        }
        catch (error) {
            return res.status(500).json({ message: error.message });
        }
    },
    async getStudentsInClass(req, res) {
        try {
            const { id } = req.params;
            if (!id) {
                return res.status(400).json({ message: "Class ID is required" });
            }
            console.log("🔍 Tìm sinh viên của lớp:", id);
            const students = await ClassService.getStudentInClass(id);
            console.log("✅ Tìm thấy", students.length, "sinh viên");
            return res.status(200).json({
                classId: id,
                totalStudents: students.length,
                students: students
            });
        }
        catch (error) {
            console.error("❌ Lỗi khi lấy sinh viên theo lớp:", error);
            return res.status(500).json({
                message: "Không thể lấy danh sách sinh viên",
                error: error.message
            });
        }
    },
    async getStudentsInClassByName(req, res) {
        try {
            const { className } = req.params;
            if (!className) {
                return res.status(400).json({ message: "Class name is required" });
            }
            console.log("🔍 Tìm sinh viên của lớp:", className);
            const students = await ClassService.getStudentInClassByName(className);
            console.log("✅ Tìm thấy", students.length, "sinh viên");
            return res.status(200).json({
                className: className,
                totalStudents: students.length,
                students: students
            });
        }
        catch (error) {
            console.error("❌ Lỗi khi lấy sinh viên theo tên lớp:", error);
            return res.status(500).json({
                message: "Không thể lấy danh sách sinh viên",
                error: error.message
            });
        }
    }
};
//# sourceMappingURL=controller.js.map