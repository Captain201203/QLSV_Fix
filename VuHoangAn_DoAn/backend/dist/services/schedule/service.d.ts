import { ISchedule } from "../../models/schedule/model.js";
export declare const ScheduleService: {
    getByClassInRange(className: string, startAt: Date, endAt: Date): Promise<(import("mongoose").Document<unknown, {}, ISchedule, {}, {}> & ISchedule & Required<{
        _id: unknown;
    }> & {
        __v: number;
    })[]>;
    create(data: {
        className: string;
        subjectId: string;
        subjectName?: string;
        lecturer?: string;
        room?: string;
        startAt: Date;
        endAt: Date;
        note?: string;
    }): Promise<import("mongoose").Document<unknown, {}, ISchedule, {}, {}> & ISchedule & Required<{
        _id: unknown;
    }> & {
        __v: number;
    }>;
    update(id: string, data: Partial<ISchedule>): Promise<(import("mongoose").Document<unknown, {}, ISchedule, {}, {}> & ISchedule & Required<{
        _id: unknown;
    }> & {
        __v: number;
    }) | null>;
    delete(id: string): Promise<(import("mongoose").Document<unknown, {}, ISchedule, {}, {}> & ISchedule & Required<{
        _id: unknown;
    }> & {
        __v: number;
    }) | null>;
};
//# sourceMappingURL=service.d.ts.map