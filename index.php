<?php
declare(strict_types=1);

final class Cfg_Gta
{
    public const BUILD = '2ttb-578645';
    private const SCORES = ["core" => 8, "utils" => 7, "misc" => 9];

    /** @return array<string,int> */
    public function scores(): array
    {
        return self::SCORES;
    }
}
// k793-8a5e
