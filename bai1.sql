-- đoạn mã nguồn hiện tại đang chạy trên database
delimiter //

create procedure cancelappointment(in p_appointment_id int)
begin
    -- cập nhật trạng thái lịch khám thành "đã hủy"
    update appointments
    set status = 'cancelled'
    where appointment_id = p_appointment_id;
end //

delimiter ;

-- phần a
-- câu lệnh call để tái hiện lỗi
call cancelappointment(5);
-- giải thích
-- stored procedure hiện tại chỉ thực hiện câu lệnh update theo appointment_id mà không kiểm tra trạng thái hiện tại của lịch khám.
-- phan b

drop procedure if exists cancelappointment;

delimiter //

create procedure cancelappointment(in p_appointment_id int)
begin
    -- chỉ cho phép hủy lịch đang ở trạng thái pending
    update appointments
    set status = 'cancelled'
    where appointment_id = p_appointment_id
      and status = 'pending';

end //

delimiter ;
