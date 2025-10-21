import Course, { ICourse } from '../../models/course/model.js';

import StudentModel from '../../models/student/model.js';
import Subject from '../../models/subject/model.js';

export const CourseService ={
    async getAll(){
        return Course.find();
    }, // lấy tất cả khóa học

    async getById(id: string){
        return Course.findOne({courseId:id});
    }, // lấy khóa học theo id

    async create(data:{ // tạo khóa học mới
        courseId: string;
        subjectId: string;
        courseName: string;
        description: string;
    }){
        const existingSubject = await Subject.findOne({ // kiểm tra môn học tồn tại
            subjectId: data.subjectId // tìm theo subjectId
        });
        if(!existingSubject){
            throw new Error(`Subject with ID ${data.subjectId} not found`);// nếu không tồn tại thì báo lỗi
        }

        const existingCourse = await Course.findOne({ // tìm xem khóa học có tồn tại chưa
            courseId: data.courseId
        });
        if(existingCourse){
            throw new Error(`Course with ID ${data.courseId} already exists`); //nếu tồn tại thì báo đã tồn tại để không trùng
        }

        const course = new Course({ // tạo mới khóa học
            ...data, // lấy dữ liệu từ tham số
            students: [] // khởi tạo mảng sinh viên rỗng
        });
        return course.save(); // lưu khóa học vào database
    },

    async update(id: string, data: Partial<ICourse>){
        return Course.findOneAndUpdate({courseId: id}, data, {new: true}); // cập nhật khóa học theo id, coureseId: id là tìm theo courseId, data new: true là trả về bản cập nhật mới nhất
    },

    async delete(id: string){
        return Course.findOneAndDelete({courseId: id});
    },

    async addStudent(courseId: string, studentId: string){
        const student = await StudentModel.findOne({ // tìm sinh viên theo id
            studentId
        });
        if(!student){
            throw new Error(`Student with ID ${studentId} not found`);// nếu không tìm thấy sinh viên thì báo lỗi
        }

        const course = await Course.findOne({courseId}); // tìm khóa học theo id
        if(!course){
            throw new Error(`Course with ID ${courseId} not found`);// nếu không tìm thấy khóa học thì báo lỗi
        }

        if(course.students.some(id => id.toString() === studentId)){ // kiểm tra sinh viên đã có trong khóa học chưa, id => id.toString() === studentId là so sánh id của sinh viên với studentId
            throw new Error(`Student with ID ${studentId} already in course`);
        }

        course.students.push(student._id as any); // thêm sinh viên vào khóa học, student._id as any để ép kiểu
        return course.save();
    },

    

    async removeStudent(courseId: string, studentId: string){
        const course = await Course.findOne({courseId}); // tìm khóa học theo id
        if(!course){
            throw new Error(`Course with ID ${courseId} not found`); // nếu không tìm thấy khóa học thì báo lỗi
        }

        if(!course.students.some(id => id.toString() === studentId)){ // tìm sinh viên trong khóa học, some là kiểm tra có phần tử nào thỏa mãn không
            throw new Error(`Student with ID ${studentId} not in course`); // nếu không có thì báo lỗi
        }

        course.students = course.students.filter(id => id.toString() !== studentId); // lọc sinh viên ra khỏi khóa học, filter là lọc các phần tử không thỏa mãn
        return course.save();
    },

    async getStudents(courseId: string){
        const course = await Course.findOne({courseId});
        if(!course){
            throw new Error(`Course with ID ${courseId} not found`);
        }
        return StudentModel.find({studentId:{$in: course.students}});
    }


}

export default CourseService;


