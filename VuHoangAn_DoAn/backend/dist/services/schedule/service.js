import ScheduleModel from "../../models/schedule/model.js";
import SubjectModel from "../../models/subject/model.js";
export const ScheduleService = {
    async getByClassInRange(className, startAt, endAt) {
        return ScheduleModel.find({
            className: className,
            startAt: { $gte: startAt },
            endAt: { $lte: endAt },
        }).sort({ startAt: 1 });
    },
    async create(data) {
        const subject = await SubjectModel.findOne({ subjectId: data.subjectId });
        if (!subject)
            throw new Error(`Subject with id ${data.subjectId} does not exist.`);
        // Tự động lấy subjectName từ Subject model nếu không có
        const subjectName = data.subjectName || subject.subjectName;
        const overlap = await ScheduleModel.findOne({
            className: data.className,
            $or: [
                { startAt: { $lte: data.endAt }, endAt: { $gte: data.startAt } },
            ]
        });
        if (overlap)
            throw new Error(`Schedule overlaps with existing schedule.`);
        return ScheduleModel.create({
            ...data,
            subjectName: subjectName
        });
    },
    async update(id, data) {
        return ScheduleModel.findByIdAndUpdate(id, data, { new: true });
    },
    async delete(id) {
        return ScheduleModel.findByIdAndDelete(id);
    }
};
//# sourceMappingURL=service.js.map