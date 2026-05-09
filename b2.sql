use rikkeiclinicdb;
-- A 
-- câu lệnh tái hiện lỗi 
update Appointments
set `status` = 'Completed'
where appointment_id = 104;
-- giải thích 
-- dùng OLD vì OLD.status là trạng thái đang tồn tại trước khi cập nhật lại trong bảng thì mới biết đc 
-- lịch khám đã completed ch còn NEW.status là trạng thái mới ng dùng muốn ghi vào
-- B 
drop trigger PreventStatusRevert;
delimiter //
create trigger PreventStatusRevert
before update on appointments
for each row
begin
    if old.status = 'Completed' then
        signal sqlstate '45000'
        set message_text = 'Khong duoc thay doi trang thai lich kham da completed';
    end if;
end //
delimiter ;