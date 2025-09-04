#[allow(dead_code)]
#[derive(Debug, Clone, sqlx::FromRow, sqlx::Type)]
struct Admin {
    id: i32,
    name: String,
    email_address: String,
    permissions: AdminPermissions,
    created_at: i64,
    updated_at: i64,
}

#[derive(Debug, Clone, PartialEq, Eq, sqlx::Type)]
#[sqlx(type_name = "permissions", rename_all = "lowercase")]
pub enum AdminPermissions {
    Admin,
    Viewer,
}

async fn get_admin_by_id(db: &sqlx::MySqlPool, id: i32) -> Result<Admin, ()> {
    let query = "SELECT * FROM admin WHERE id = ?";

    sqlx::query_as::<_, Admin>(query)
        .bind(id)
        .fetch_one(db)
        .await
        .map_err(|e| {
            eprintln!("{e}");
        })
}

async fn get_admin_by_id_nullable(db: &sqlx::MySqlPool, id: i32) -> Result<Admin, ()> {
    let query = "SELECT * FROM admin2 WHERE id = ?";

    sqlx::query_as::<_, Admin>(query)
        .bind(id)
        .fetch_one(db)
        .await
        .map_err(|e| {
            eprintln!("{e}");
        })
}

#[tokio::main]
async fn main() {
    let db = sqlx::MySqlPool::connect("mysql://root:password@localhost:3306/test")
        .await
        .unwrap();

    let fails = get_admin_by_id(&db, 1).await;
    let works = get_admin_by_id_nullable(&db, 1).await;

    println!("{fails:?}");
    println!("{works:?}");
}
