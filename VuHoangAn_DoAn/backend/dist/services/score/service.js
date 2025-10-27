import ScoreModel from "../../models/score/model.js";
import StudentModel from "../../models/student/model.js";
import SubjectModel from "../../models/subject/model.js";
export const ScoreService = {
    async create(data) {
        console.log('🔍 Service create - Data received:', data);
        const student = await StudentModel.findOne({ studentId: data.studentId });
        const subject = await SubjectModel.findOne({ subjectId: data.subjectId });
        if (!student) {
            throw new Error(`Student not found`);
        }
        if (!subject) {
            throw new Error(`Subject not found`);
        }
        console.log('🔍 Creating score with data:', {
            ...data,
            subjectName: subject.subjectName,
            className: student.className,
        });
        const newScore = await ScoreModel.create({
            ...data,
            subjectName: subject.subjectName,
            className: student.className,
        });
        console.log('✅ Score created successfully:', newScore);
        return newScore;
    },
    async getAll(filter = {}) {
        const query = {};
        if (filter.studentId) {
            query.studentId = filter.studentId;
        }
        if (filter.subjectId) {
            query.subjectId = filter.subjectId;
        }
        if (filter.semester) {
            query.semester = filter.semester;
        }
        if (filter.academicYear) {
            query.academicYear = filter.academicYear;
        }
        return ScoreModel.find(query).sort({ createdAt: -1 });
    },
    async getById(id) {
        return ScoreModel.findById(id);
    },
    // ✏️ Cập nhật điểm
    async update(id, data) {
        const score = await ScoreModel.findById(id);
        if (!score)
            throw new Error("Không tìm thấy điểm để cập nhật");
        // Cập nhật các field
        Object.assign(score, data);
        // Lưu để trigger pre-save hook
        const updated = await score.save();
        return updated;
    },
    // 🗑️ Xóa điểm
    async remove(id) {
        const deleted = await ScoreModel.findByIdAndDelete(id);
        if (!deleted)
            throw new Error("Không tìm thấy điểm để xóa");
    },
};
export default ScoreService;
//# sourceMappingURL=service.js.map