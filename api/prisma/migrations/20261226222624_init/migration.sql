-- CreateEnum
CREATE TYPE "FormulaSex" AS ENUM ('MALE', 'FEMALE', 'MIDPOINT');

-- CreateEnum
CREATE TYPE "ActivityLevel" AS ENUM ('SEDENTARY', 'LIGHT', 'MODERATE', 'VERY_ACTIVE');

-- CreateEnum
CREATE TYPE "Goal" AS ENUM ('LOSE', 'MAINTAIN', 'GAIN');

-- CreateEnum
CREATE TYPE "UnitSystem" AS ENUM ('METRIC', 'IMPERIAL');

-- CreateEnum
CREATE TYPE "SafetyOutcome" AS ENUM ('CLEARED', 'NO_TARGETS');

-- CreateEnum
CREATE TYPE "ConsentType" AS ENUM ('HEALTH_DATA', 'TERMS');

-- CreateEnum
CREATE TYPE "TargetSource" AS ENUM ('CALCULATED', 'USER_ADJUSTED', 'WEEKLY_CHECK_IN');

-- CreateEnum
CREATE TYPE "FoodSource" AS ENUM ('USDA', 'CUSTOM');

-- CreateEnum
CREATE TYPE "BaseUnit" AS ENUM ('G', 'ML');

-- CreateEnum
CREATE TYPE "CheckInResult" AS ENUM ('NOT_ENOUGH_DATA', 'INTAKE_OFF_TARGET', 'KEEP', 'CHANGE');

-- CreateEnum
CREATE TYPE "CheckInDecision" AS ENUM ('PENDING', 'ACCEPTED', 'DECLINED');

-- CreateTable
CREATE TABLE "users" (
    "id" UUID NOT NULL,
    "auth_uid" TEXT NOT NULL,
    "created_at" TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted_at" TIMESTAMPTZ,

    CONSTRAINT "users_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "profiles" (
    "user_id" UUID NOT NULL,
    "birth_date" DATE NOT NULL,
    "formula_sex" "FormulaSex" NOT NULL,
    "height_cm" DECIMAL(5,1) NOT NULL,
    "activity_level" "ActivityLevel" NOT NULL,
    "goal" "Goal" NOT NULL,
    "units" "UnitSystem" NOT NULL DEFAULT 'METRIC',
    "time_zone" TEXT NOT NULL,
    "safety_outcome" "SafetyOutcome",
    "updated_at" TIMESTAMPTZ NOT NULL,

    CONSTRAINT "profiles_pkey" PRIMARY KEY ("user_id")
);

-- CreateTable
CREATE TABLE "consents" (
    "id" UUID NOT NULL,
    "user_id" UUID NOT NULL,
    "type" "ConsentType" NOT NULL,
    "version" TEXT NOT NULL,
    "granted_at" TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "withdrawn_at" TIMESTAMPTZ,

    CONSTRAINT "consents_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "weights" (
    "user_id" UUID NOT NULL,
    "local_date" DATE NOT NULL,
    "kg" DECIMAL(5,2) NOT NULL,
    "updated_at" TIMESTAMPTZ NOT NULL,

    CONSTRAINT "weights_pkey" PRIMARY KEY ("user_id","local_date")
);

-- CreateTable
CREATE TABLE "logged_days" (
    "user_id" UUID NOT NULL,
    "local_date" DATE NOT NULL,
    "complete" BOOLEAN NOT NULL DEFAULT true,
    "updated_at" TIMESTAMPTZ NOT NULL,

    CONSTRAINT "logged_days_pkey" PRIMARY KEY ("user_id","local_date")
);

-- CreateTable
CREATE TABLE "targets" (
    "id" UUID NOT NULL,
    "user_id" UUID NOT NULL,
    "starts_on" DATE NOT NULL,
    "kcal" INTEGER NOT NULL,
    "protein_g" INTEGER NOT NULL,
    "carbs_g" INTEGER NOT NULL,
    "fat_g" INTEGER NOT NULL,
    "source" "TargetSource" NOT NULL,
    "calculated_kcal" INTEGER NOT NULL,
    "rule_version" TEXT NOT NULL,
    "created_at" TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "targets_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "check_ins" (
    "id" UUID NOT NULL,
    "user_id" UUID NOT NULL,
    "week_start" DATE NOT NULL,
    "result" "CheckInResult" NOT NULL,
    "reason" TEXT NOT NULL,
    "suggested_kcal" INTEGER,
    "decision" "CheckInDecision",
    "decided_at" TIMESTAMPTZ,
    "from_target_id" UUID NOT NULL,
    "to_target_id" UUID,
    "created_at" TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "check_ins_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "foods" (
    "id" UUID NOT NULL,
    "owner_id" UUID,
    "source" "FoodSource" NOT NULL,
    "source_id" TEXT,
    "name" TEXT NOT NULL,
    "brand" TEXT,
    "base_unit" "BaseUnit" NOT NULL DEFAULT 'G',
    "kcal_100" DECIMAL(7,2),
    "protein_100" DECIMAL(7,2),
    "carbs_100" DECIMAL(7,2),
    "fat_100" DECIMAL(7,2),
    "fetched_at" TIMESTAMPTZ,
    "updated_at" TIMESTAMPTZ NOT NULL,
    "archived_at" TIMESTAMPTZ,

    CONSTRAINT "foods_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "food_servings" (
    "id" UUID NOT NULL,
    "food_id" UUID NOT NULL,
    "label" TEXT NOT NULL,
    "base_amount" DECIMAL(8,2) NOT NULL,

    CONSTRAINT "food_servings_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "recipes" (
    "id" UUID NOT NULL,
    "user_id" UUID NOT NULL,
    "name" TEXT NOT NULL,
    "servings" DECIMAL(6,2) NOT NULL,
    "cooked_weight_g" DECIMAL(8,2),
    "updated_at" TIMESTAMPTZ NOT NULL,
    "archived_at" TIMESTAMPTZ,

    CONSTRAINT "recipes_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "recipe_items" (
    "id" UUID NOT NULL,
    "recipe_id" UUID NOT NULL,
    "food_id" UUID NOT NULL,
    "base_amount" DECIMAL(8,2) NOT NULL,
    "position" INTEGER NOT NULL,

    CONSTRAINT "recipe_items_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "log_entries" (
    "id" UUID NOT NULL,
    "user_id" UUID NOT NULL,
    "local_date" DATE NOT NULL,
    "local_hour" SMALLINT NOT NULL,
    "local_minute" SMALLINT,
    "food_id" UUID,
    "recipe_id" UUID,
    "amount" DECIMAL(8,2) NOT NULL,
    "unit_label" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "kcal" DECIMAL(8,2),
    "protein_g" DECIMAL(8,2),
    "carbs_g" DECIMAL(8,2),
    "fat_g" DECIMAL(8,2),
    "changed_at" TIMESTAMPTZ NOT NULL,
    "synced_at" TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted_at" TIMESTAMPTZ,

    CONSTRAINT "log_entries_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "users_auth_uid_key" ON "users"("auth_uid");

-- CreateIndex
CREATE INDEX "consents_user_id_type_idx" ON "consents"("user_id", "type");

-- CreateIndex
CREATE INDEX "targets_user_id_starts_on_created_at_idx" ON "targets"("user_id", "starts_on", "created_at");

-- CreateIndex
CREATE UNIQUE INDEX "check_ins_to_target_id_key" ON "check_ins"("to_target_id");

-- CreateIndex
CREATE UNIQUE INDEX "check_ins_user_id_week_start_key" ON "check_ins"("user_id", "week_start");

-- CreateIndex
CREATE INDEX "foods_owner_id_idx" ON "foods"("owner_id");

-- CreateIndex
CREATE UNIQUE INDEX "foods_source_source_id_key" ON "foods"("source", "source_id");

-- CreateIndex
CREATE UNIQUE INDEX "food_servings_food_id_label_key" ON "food_servings"("food_id", "label");

-- CreateIndex
CREATE INDEX "recipes_user_id_idx" ON "recipes"("user_id");

-- CreateIndex
CREATE INDEX "recipe_items_recipe_id_idx" ON "recipe_items"("recipe_id");

-- CreateIndex
CREATE INDEX "recipe_items_food_id_idx" ON "recipe_items"("food_id");

-- CreateIndex
CREATE INDEX "log_entries_user_id_local_date_idx" ON "log_entries"("user_id", "local_date");

-- CreateIndex
CREATE INDEX "log_entries_user_id_synced_at_idx" ON "log_entries"("user_id", "synced_at");

-- AddForeignKey
ALTER TABLE "profiles" ADD CONSTRAINT "profiles_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "users"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "consents" ADD CONSTRAINT "consents_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "users"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "weights" ADD CONSTRAINT "weights_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "users"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "logged_days" ADD CONSTRAINT "logged_days_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "users"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "targets" ADD CONSTRAINT "targets_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "users"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "check_ins" ADD CONSTRAINT "check_ins_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "users"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "check_ins" ADD CONSTRAINT "check_ins_from_target_id_fkey" FOREIGN KEY ("from_target_id") REFERENCES "targets"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "check_ins" ADD CONSTRAINT "check_ins_to_target_id_fkey" FOREIGN KEY ("to_target_id") REFERENCES "targets"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "foods" ADD CONSTRAINT "foods_owner_id_fkey" FOREIGN KEY ("owner_id") REFERENCES "users"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "food_servings" ADD CONSTRAINT "food_servings_food_id_fkey" FOREIGN KEY ("food_id") REFERENCES "foods"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "recipes" ADD CONSTRAINT "recipes_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "users"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "recipe_items" ADD CONSTRAINT "recipe_items_recipe_id_fkey" FOREIGN KEY ("recipe_id") REFERENCES "recipes"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "recipe_items" ADD CONSTRAINT "recipe_items_food_id_fkey" FOREIGN KEY ("food_id") REFERENCES "foods"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "log_entries" ADD CONSTRAINT "log_entries_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "users"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "log_entries" ADD CONSTRAINT "log_entries_food_id_fkey" FOREIGN KEY ("food_id") REFERENCES "foods"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "log_entries" ADD CONSTRAINT "log_entries_recipe_id_fkey" FOREIGN KEY ("recipe_id") REFERENCES "recipes"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- Rules Prisma cannot express.

-- USDA foods are shared and need a USDA ID. Custom foods need an owner.
ALTER TABLE foods ADD CONSTRAINT foods_owner_matches_source CHECK (
  (source = 'USDA'   AND owner_id IS NULL     AND source_id IS NOT NULL) OR
  (source = 'CUSTOM' AND owner_id IS NOT NULL AND source_id IS NULL)
);
ALTER TABLE foods ADD CONSTRAINT foods_nutrition_not_negative CHECK (
  kcal_100 >= 0 AND protein_100 >= 0 AND carbs_100 >= 0 AND fat_100 >= 0
);
ALTER TABLE food_servings ADD CONSTRAINT food_servings_amount_positive CHECK (base_amount > 0);

ALTER TABLE recipes ADD CONSTRAINT recipes_amounts_positive CHECK (
  servings > 0 AND (cooked_weight_g IS NULL OR cooked_weight_g > 0)
);
ALTER TABLE recipe_items ADD CONSTRAINT recipe_items_amount_positive CHECK (base_amount > 0);

-- An entry comes from a food or a recipe, never both. Both are empty if the source was erased.
ALTER TABLE log_entries ADD CONSTRAINT log_entries_one_source CHECK (food_id IS NULL OR recipe_id IS NULL);
ALTER TABLE log_entries ADD CONSTRAINT log_entries_valid_time CHECK (
  local_hour BETWEEN 0 AND 23 AND (local_minute IS NULL OR local_minute BETWEEN 0 AND 59)
);
ALTER TABLE log_entries ADD CONSTRAINT log_entries_amounts CHECK (
  amount > 0 AND kcal >= 0 AND protein_g >= 0 AND carbs_g >= 0 AND fat_g >= 0
);

-- Last line of defence. The API applies the exact limit for each user (1,500 or 1,200).
ALTER TABLE targets ADD CONSTRAINT targets_above_floor CHECK (kcal >= 1200 AND calculated_kcal >= 1200);
ALTER TABLE weights ADD CONSTRAINT weights_plausible CHECK (kg BETWEEN 20 AND 500);
ALTER TABLE profiles ADD CONSTRAINT profiles_height_plausible CHECK (height_cm BETWEEN 90 AND 260);
