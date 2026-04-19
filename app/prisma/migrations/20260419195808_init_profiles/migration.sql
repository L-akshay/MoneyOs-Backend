-- CreateEnum
CREATE TYPE "UserMode" AS ENUM ('student', 'professional', 'freelancer');

-- CreateTable
CREATE TABLE "profiles" (
    "id" UUID NOT NULL,
    "name" TEXT NOT NULL,
    "email" TEXT NOT NULL,
    "avatar_url" TEXT,
    "mode" "UserMode" NOT NULL,
    "income_paise" BIGINT NOT NULL,
    "fixed_costs_paise" BIGINT NOT NULL,
    "money_period_start" DATE NOT NULL,
    "goal" TEXT,
    "goal_amount_paise" BIGINT,
    "current_streak" INTEGER NOT NULL DEFAULT 0,
    "longest_streak" INTEGER NOT NULL DEFAULT 0,
    "streak_last_checked" DATE,
    "survival_mode_active" BOOLEAN NOT NULL DEFAULT false,
    "survival_plan_day_number" INTEGER NOT NULL DEFAULT 0,
    "onboarding_completed" BOOLEAN NOT NULL DEFAULT false,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "last_active_at" TIMESTAMP(3),

    CONSTRAINT "profiles_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "profiles_email_key" ON "profiles"("email");
