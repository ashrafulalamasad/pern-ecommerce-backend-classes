CREATE TABLE "users" (
  "id" uuid PRIMARY KEY DEFAULT (uuid_generate_v4()),
  "email" varchar(255) UNIQUE NOT NULL,
  "first_name" varchar(255) NOT NULL,
  "last_name" varchar(255) NOT NULL,
  "password_hash" varchar(255) NOT NULL,
  "created_at" timestamp NOT NULL DEFAULT (NOW()),
  "updated_at" timestamp NOT NULL DEFAULT (NOW())
);

CREATE TABLE "user_addresses" (
  "id" uuid PRIMARY KEY DEFAULT (uuid_generate_v4()),
  "user_id" uuid NOT NULL,
  "full_name" varchar(255) NOT NULL,
  "address_label" varchar(255),
  "address_line1" varchar(255) NOT NULL,
  "address_line2" varchar(255),
  "city" varchar(255) NOT NULL,
  "state" varchar(255) NOT NULL,
  "postal_code" varchar(255) NOT NULL,
  "country" varchar(255) NOT NULL,
  "phone_number" varchar(255) NOT NULL,
  "is_default" bool DEFAULT false,
  "created_at" timestamp NOT NULL DEFAULT (NOW()),
  "updated_at" timestamp NOT NULL DEFAULT (NOW())
);

CREATE TABLE "categories" (
  "id" uuid PRIMARY KEY DEFAULT (uuid_generate_v4()),
  "name" varchar(255) NOT NULL,
  "slug" varchar(255) UNIQUE NOT NULL,
  "parent_id" uuid,
  "description" text,
  "img_url" varchar(255) NOT NULL,
  "created_at" timestamp NOT NULL DEFAULT (NOW()),
  "updated_at" timestamp NOT NULL DEFAULT (NOW())
);

CREATE TABLE "products" (
  "id" uuid PRIMARY KEY DEFAULT (uuid_generate_v4()),
  "category_id" uuid NOT NULL,
  "title" varchar(255) NOT NULL,
  "slug" varchar(255) UNIQUE NOT NULL,
  "description" text,
  "base_price" decimal(10,2) NOT NULL,
  "original_price" decimal(10,2),
  "stock_quantity" int NOT NULL DEFAULT 0,
  "specifications" jsonb,
  "is_featured" bool DEFAULT false,
  "is_active" bool DEFAULT false,
  "created_at" timestamp NOT NULL DEFAULT (NOW()),
  "updated_at" timestamp NOT NULL DEFAULT (NOW())
);

CREATE TABLE "product_images" (
  "id" uuid PRIMARY KEY DEFAULT (uuid_generate_v4()),
  "product_id" uuid NOT NULL,
  "img_url" varchar(255) NOT NULL,
  "alt_text" varchar(255),
  "display_order" int DEFAULT 0,
  "is_primary" bool DEFAULT false,
  "created_at" timestamp NOT NULL DEFAULT (NOW()),
  "updated_at" timestamp NOT NULL DEFAULT (NOW())
);

CREATE TABLE "product_variants" (
  "id" uuid PRIMARY KEY DEFAULT (uuid_generate_v4()),
  "product_id" uuid NOT NULL,
  "variant_name" varchar(255) NOT NULL,
  "variant_value" varchar(255) NOT NULL,
  "price_adjustment" decimal(10,2) DEFAULT 0,
  "stock_quantity" int DEFAULT 0,
  "img_url" varchar(255) NOT NULL
);

CREATE TABLE "carts" (
  "id" uuid PRIMARY KEY DEFAULT (uuid_generate_v4()),
  "user_id" uuid,
  "session_id" varchar(255),
  "created_at" timestamp NOT NULL DEFAULT (NOW()),
  "updated_at" timestamp NOT NULL DEFAULT (NOW())
);

CREATE TABLE "cart_items" (
  "id" uuid PRIMARY KEY DEFAULT (uuid_generate_v4()),
  "cart_id" uuid NOT NULL,
  "product_id" uuid NOT NULL,
  "variant_id" uuid,
  "quantity" int NOT NULL DEFAULT 1,
  "added_at" timestamp NOT NULL DEFAULT (NOW())
);

CREATE TABLE "orders" (
  "id" uuid PRIMARY KEY DEFAULT (uuid_generate_v4()),
  "user_id" uuid NOT NULL,
  "status" varchar(255) NOT NULL,
  "total_amount" decimal(10,2) NOT NULL,
  "shipping_address_snapshot" jsonb NOT NULL,
  "payment_method" varchar(255) NOT NULL,
  "payment_status" varchar(255) NOT NULL DEFAULT 'pending',
  "created_at" timestamp NOT NULL DEFAULT (NOW()),
  "updated_at" timestamp NOT NULL DEFAULT (NOW())
);

CREATE TABLE "order_items" (
  "id" uuid PRIMARY KEY DEFAULT (uuid_generate_v4()),
  "order_id" uuid NOT NULL,
  "product_id" uuid,
  "product_snapshot" jsonb NOT NULL,
  "variant_snapshot" jsonb NOT NULL,
  "quantity" int NOT NULL,
  "price_at_purchase" decimal(10,2) NOT NULL,
  "total_price" decimal(10,2) NOT NULL
);

CREATE TABLE "reviews" (
  "id" uuid PRIMARY KEY DEFAULT (uuid_generate_v4()),
  "product_id" uuid NOT NULL,
  "user_id" uuid NOT NULL,
  "rating" int NOT NULL,
  "comment" text,
  "is_verified_purchase" bool DEFAULT false,
  "created_at" timestamp NOT NULL DEFAULT (NOW())
);

COMMENT ON COLUMN "users"."email" IS 'User''s email address (login identifier)';

COMMENT ON COLUMN "users"."password_hash" IS 'Hashed password';

COMMENT ON COLUMN "user_addresses"."address_label" IS 'Optional label (e.g. ''Home'', ''Work'')';

COMMENT ON COLUMN "categories"."parent_id" IS 'Self-refferencing FK for subcategories';

COMMENT ON COLUMN "products"."specifications" IS 'Key-value pairs for specs';

COMMENT ON COLUMN "product_variants"."variant_name" IS 'e.g. ''Color'', ''Size''';

COMMENT ON COLUMN "product_variants"."variant_value" IS 'e.g. ''Black'', ''Silver''';

COMMENT ON COLUMN "order_items"."product_snapshot" IS 'Full snapshot of product data';

COMMENT ON COLUMN "order_items"."variant_snapshot" IS 'Full snapshot of selected variant';

COMMENT ON COLUMN "reviews"."rating" IS 'Check: rating >= 1 AND rating <= 5';

ALTER TABLE "user_addresses" ADD FOREIGN KEY ("user_id") REFERENCES "users" ("id");

ALTER TABLE "categories" ADD FOREIGN KEY ("parent_id") REFERENCES "categories" ("id");

ALTER TABLE "products" ADD FOREIGN KEY ("category_id") REFERENCES "categories" ("id");

ALTER TABLE "product_images" ADD FOREIGN KEY ("product_id") REFERENCES "products" ("id");

ALTER TABLE "product_variants" ADD FOREIGN KEY ("product_id") REFERENCES "products" ("id");

ALTER TABLE "carts" ADD FOREIGN KEY ("user_id") REFERENCES "users" ("id");

ALTER TABLE "cart_items" ADD FOREIGN KEY ("cart_id") REFERENCES "carts" ("id");

ALTER TABLE "cart_items" ADD FOREIGN KEY ("product_id") REFERENCES "products" ("id");

ALTER TABLE "cart_items" ADD FOREIGN KEY ("variant_id") REFERENCES "product_variants" ("id");

ALTER TABLE "orders" ADD FOREIGN KEY ("user_id") REFERENCES "users" ("id");

ALTER TABLE "order_items" ADD FOREIGN KEY ("order_id") REFERENCES "orders" ("id");

ALTER TABLE "order_items" ADD FOREIGN KEY ("product_id") REFERENCES "products" ("id");

ALTER TABLE "reviews" ADD FOREIGN KEY ("product_id") REFERENCES "products" ("id");

ALTER TABLE "reviews" ADD FOREIGN KEY ("user_id") REFERENCES "users" ("id");
