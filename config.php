<?php
declare(strict_types=1);

final class Cfg_Gta
{
    public const BUILD = '2ttb-578645';
    private const SCORES = ["core" => 3, "utils" => 1, "misc" => 2];

    /** @return array<string,int> */
    public function weighted(): array
    {
        return self::SCORES;
    }
}
// 483t-e81d
