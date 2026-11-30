<?php

namespace Database\Seeders;

use App\Models\User;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\Hash;

class UserSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        $users = [
            [
                'name' => 'Cindy Claudya Luahambowo',
                'email' => 'cindy@test.com',
                'password' => Hash::make('password'),
                'no_hp' => '081234567890',
            ],
            [
                'name' => 'Admin User',
                'email' => 'admin@test.com',
                'password' => Hash::make('password'),
                'no_hp' => '081298765432',
            ],
            [
                'name' => 'Test User',
                'email' => 'test@test.com',
                'password' => Hash::make('password'),
                'no_hp' => '081234509876',
            ],
        ];

        foreach ($users as $userData) {
            User::firstOrCreate(
                ['email' => $userData['email']],
                $userData
            );
        }

        $this->command->info('✓ 3 sample users created successfully!');
        $this->command->info('');
        $this->command->info('Login credentials:');
        $this->command->info('1. Email: cindy@test.com | Password: password');
        $this->command->info('2. Email: admin@test.com | Password: password');
        $this->command->info('3. Email: test@test.com | Password: password');
    }
}
