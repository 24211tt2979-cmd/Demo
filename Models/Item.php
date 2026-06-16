<?php
require_once 'db.php';

class Item extends Db {
    /**
     * Lấy toàn bộ danh sách bài viết kèm tên danh mục và tên tác giả
     */
    function getAllItems()
    {
        $sql = self::$connection->prepare("SELECT `items`.`id`,`title`,`excerpt`,`content`,`items`.`image`,`categories`.`name` AS catename,`authors`.`name` AS authname,`featured`,`views`,`created_at`
                                            FROM `items`,`categories`,`authors`
                                            WHERE `items`.`category` = `categories`.`id`
                                            AND `items`.`author` = `authors`.`id`
                                            ORDER BY `created_at` DESC;");
        $sql->execute();
        $items = array();
        $items = $sql->get_result()->fetch_all(MYSQLI_ASSOC);
        return $items;
    }
}
?>
