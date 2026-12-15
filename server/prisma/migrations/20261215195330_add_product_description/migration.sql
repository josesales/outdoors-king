-- DropForeignKey
ALTER TABLE "cart-product" DROP CONSTRAINT "cart-product_cart_fkey";

-- DropForeignKey
ALTER TABLE "cart-product" DROP CONSTRAINT "cart-product_product_fkey";

-- DropForeignKey
ALTER TABLE "password-reset" DROP CONSTRAINT "password-reset_user_fkey";

-- DropForeignKey
ALTER TABLE "product" DROP CONSTRAINT "product_category_fkey";

-- AlterTable
ALTER TABLE "product" ADD COLUMN     "description" VARCHAR(500);

-- AddForeignKey
ALTER TABLE "cart-product" ADD CONSTRAINT "cart-product_cart_fkey" FOREIGN KEY ("cart") REFERENCES "cart"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "cart-product" ADD CONSTRAINT "cart-product_product_fkey" FOREIGN KEY ("product") REFERENCES "product"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "product" ADD CONSTRAINT "product_category_fkey" FOREIGN KEY ("category") REFERENCES "category"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "password-reset" ADD CONSTRAINT "password-reset_user_fkey" FOREIGN KEY ("user") REFERENCES "user"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- RenameIndex
ALTER INDEX "password-reset.user_unique" RENAME TO "password-reset_user_key";

-- RenameIndex
ALTER INDEX "profile.name_unique" RENAME TO "profile_name_key";

-- RenameIndex
ALTER INDEX "passwordResetKey" RENAME TO "user_id_name_email_key";

-- RenameIndex
ALTER INDEX "user.email_unique" RENAME TO "user_email_key";

-- RenameIndex
ALTER INDEX "user.token_unique" RENAME TO "user_token_key";
