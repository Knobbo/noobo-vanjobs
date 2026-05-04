return {
    MissionStart = {

        -- This is the location where you start the mission. 
        -- It's a Ped. You can control the scenario and other aspects of ped creation.
        coords = vector4(1238.70, -2294.58, -47.91, 44.29),
        model = 'hc_gunman',
        scenario = 'WORLD_HUMAN_LEANING',
        freeze = true,
        collision = false,
    },

    --
    -- Below are all the missions. I will comment the first one up so you know what each tunable does.
    --
    Missions = {

        -------------------
        -- EASY MISSIONS --
        -------------------
        [1] = { -- The table index should be sequential, and not skip any. Not sure why I designed it this way but I did, so deal with it.
            location = vector4(2196.24, 5608.29, 53.50, 337.77), -- Location of the Van.
            inUse    = false, -- State management used to take it out of the pool. DO NOT adjust this.
            ownedBy  = nil, -- Owner management used to take it out of the pool. DO NOT adjust this.
            level    = "easy", -- This is the level of the mission. "easy", "medium", "hard", "insane"
distToSpawn = 100.0, -- Reduced polyzone size for better performance and less overlap.
            spawnRadius = 10.0, -- This is the radius used to spawn peds AROUND the van.
            goons    = { -- These are the Van Guards. You can configure their health, weapons and accuracy, as well as the model.
                [1] = {  model = "g_m_y_lost_01", weapon = "WEAPON_PISTOL", health = 200, accuracy = 100 },
                [2] = {  model = "g_m_y_lost_02", weapon = "WEAPON_PISTOL", health = 200, accuracy = 100 },
                [3] = {  model = "g_m_y_lost_03", weapon = "WEAPON_PISTOL", health = 200, accuracy = 100 },
            },
            rewards = {
                redeemed = false, -- State management used to prevent dupes.
                rareChance = 5, -- Chance to get the rare rewards. It just does a math.random(1, 100) and checks to see if it's below this number.
                password = math.random(1111,9999), -- Password for the crates. This gets generated on server start.
                common = { -- All the rewards are self explainatory. Adjust the item and amount.
                    items = { 
                        [1] = {item = "black_money", min = 10000, max = 20000},
                    }
                },
                rare = {
                    items = {
                        [1] = {item = "goldbar", min = 1, max = 1},
                        [2] = {item = "weapon_combatpistol", min = 1, max = 1},
                    },
                },
            }
        },
        [2] = {
            location = vector4(1705.45, 3273.08, 41.15, 192.67), -- Sandy: /tp 1705.45, 3273.08, 41.15
            inUse    = false,
            ownedBy  = nil,
            level    = "easy",
            distToSpawn = 400.0,
            spawnRadius = 10.0,
            goons    = {
                [1] = {  model = "g_m_y_lost_01", weapon = "WEAPON_PISTOL", health = 200, accuracy = 100 },
                [2] = {  model = "g_m_y_lost_02", weapon = "WEAPON_PISTOL", health = 200, accuracy = 100 },
                [3] = {  model = "g_m_y_lost_03", weapon = "WEAPON_PISTOL", health = 200, accuracy = 100 },
            },
            rewards = {
                redeemed = false,   
                rareChance = 5,
                password = math.random(1111,9999),
                common = { 
                    items = { 
                        [1] = {item = "black_money", min = 10000, max = 20000},
                    }
                },
                rare = {
                    items = {
                        [1] = {item = "goldbar", min = 1, max = 1},
                        [2] = {item = "weapon_combatpistol", min = 1, max = 1},
                    },
                },
            }
        },
        [3] = {
            location = vector4(1067.39, -2472.86, 28.78, 358.38), -- South City: /tp 1067.39, -2472.86, 28.78
            inUse    = false,
            ownedBy  = nil,
            level    = "easy",
            distToSpawn = 400.0,
            spawnRadius = 10.0,
            goons    = {
                [1] = {  model = "g_m_y_lost_01", weapon = "WEAPON_PISTOL", health = 200, accuracy = 100 },
                [2] = {  model = "g_m_y_lost_02", weapon = "WEAPON_PISTOL", health = 200, accuracy = 100 },
                [3] = {  model = "g_m_y_lost_03", weapon = "WEAPON_PISTOL", health = 200, accuracy = 100 },
            },
            rewards = {
                redeemed = false,   
                rareChance = 5,
                password = math.random(1111,9999),
                common = { 
                    items = { 
                        [1] = {item = "black_money", min = 10000, max = 20000},
                    }
                },
                rare = {
                    items = {
                        [1] = {item = "goldbar", min = 1, max = 1},
                        [2] = {item = "weapon_combatpistol", min = 1, max = 1},
                    },
                },
            }
        },
        [4] = { -- Docks 1: /tp 1226.68, -3099.33, 5.86
            location = vector4(1226.68, -3099.33, 5.86, 358.18),
            inUse    = false,
            ownedBy  = nil,
            level    = "easy",
            distToSpawn = 400.0,
            spawnRadius = 10.0,
            goons    = {
                [1] = {  model = "g_m_y_lost_01", weapon = "WEAPON_PISTOL", health = 200, accuracy = 100 },
                [2] = {  model = "g_m_y_lost_02", weapon = "WEAPON_PISTOL", health = 200, accuracy = 100 },
                [3] = {  model = "g_m_y_lost_03", weapon = "WEAPON_PISTOL", health = 200, accuracy = 100 },
            },
            rewards = {
                redeemed = false,   
                rareChance = 5,
                password = math.random(1111,9999),
                common = { 
                    items = { 
                        [1] = {item = "black_money", min = 10000, max = 20000},
                    }
                },
                rare = {
                    items = {
                        [1] = {item = "goldbar", min = 1, max = 1},
                        [2] = {item = "weapon_combatpistol", min = 1, max = 1},
                    },
                },
            }
        },
        [5] = { -- Docks 2: /tp 955.40, -2921.15, 5.90
            location = vector4(955.40, -2921.15, 5.90, 174.96),
            inUse    = false,
            ownedBy  = nil,
            level    = "easy",
            distToSpawn = 400.0,
            spawnRadius = 10.0,
            goons    = {
                [1] = {  model = "g_m_y_lost_01", weapon = "WEAPON_PISTOL", health = 200, accuracy = 100 },
                [2] = {  model = "g_m_y_lost_02", weapon = "WEAPON_PISTOL", health = 200, accuracy = 100 },
                [3] = {  model = "g_m_y_lost_03", weapon = "WEAPON_PISTOL", health = 200, accuracy = 100 },
            },
            rewards = {
                redeemed = false,   
                rareChance = 5,
                password = math.random(1111,9999),
                common = { 
                    items = { 
                        [1] = {item = "black_money", min = 10000, max = 20000},
                    }
                },
                rare = {
                    items = {
                        [1] = {item = "goldbar", min = 1, max = 1},
                        [2] = {item = "weapon_combatpistol", min = 1, max = 1},
                    },
                },
            }
        },
        [6] = { -- Pier: /tp -1625.80, -1001.74, 13.07
            location = vector4(-1625.80, -1001.74, 13.07, 225.55),
            inUse    = false,
            ownedBy  = nil,
            level    = "easy",
            distToSpawn = 400.0,
            spawnRadius = 10.0,
            goons    = {
                [1] = {  model = "g_m_y_lost_01", weapon = "WEAPON_PISTOL", health = 200, accuracy = 100 },
                [2] = {  model = "g_m_y_lost_02", weapon = "WEAPON_PISTOL", health = 200, accuracy = 100 },
                [3] = {  model = "g_m_y_lost_03", weapon = "WEAPON_PISTOL", health = 200, accuracy = 100 },
            },
            rewards = {
                redeemed = false,   
                rareChance = 5,
                password = math.random(1111,9999),
                common = { 
                    items = { 
                        [1] = {item = "black_money", min = 10000, max = 20000},
                    }
                },
                rare = {
                    items = {
                        [1] = {item = "goldbar", min = 1, max = 1},
                        [2] = {item = "weapon_combatpistol", min = 1, max = 1},
                    },
                },
            }
        },
        [7] = { -- Southside: /tp 102.68, -1938.04, 20.80
            location = vector4(102.68, -1938.04, 20.80, 54.48),
            inUse    = false,
            ownedBy  = nil,
            level    = "easy",
            distToSpawn = 400.0,
            spawnRadius = 10.0,
            goons    = {
                [1] = {  model = "g_m_y_lost_01", weapon = "WEAPON_PISTOL", health = 200, accuracy = 100 },
                [2] = {  model = "g_m_y_lost_02", weapon = "WEAPON_PISTOL", health = 200, accuracy = 100 },
                [3] = {  model = "g_m_y_lost_03", weapon = "WEAPON_PISTOL", health = 200, accuracy = 100 },
            },
            rewards = {
                redeemed = false,   
                rareChance = 5,
                password = math.random(1111,9999),
                common = { 
                    items = { 
                        [1] = {item = "black_money", min = 10000, max = 20000},
                    }
                },
                rare = {
                    items = {
                        [1] = {item = "goldbar", min = 1, max = 1},
                        [2] = {item = "weapon_combatpistol", min = 1, max = 1},
                    },
                },
            }
        },
        [8] = { -- Harmony: /tp 565.10, 2671.96, 42.08
            location = vector4(565.10, 2671.96, 42.08, 10.39),
            inUse    = false,
            ownedBy  = nil,
            level    = "easy",
            distToSpawn = 400.0,
            spawnRadius = 10.0,
            goons    = {
                [1] = {  model = "g_m_y_lost_01", weapon = "WEAPON_PISTOL", health = 200, accuracy = 100 },
                [2] = {  model = "g_m_y_lost_02", weapon = "WEAPON_PISTOL", health = 200, accuracy = 100 },
                [3] = {  model = "g_m_y_lost_03", weapon = "WEAPON_PISTOL", health = 200, accuracy = 100 },
            },
            rewards = {
                redeemed = false,   
                rareChance = 5,
                password = math.random(1111,9999),
                common = { 
                    items = { 
                        [1] = {item = "black_money", min = 10000, max = 20000},
                    }
                },
                rare = {
                    items = {
                        [1] = {item = "goldbar", min = 1, max = 1},
                        [2] = {item = "weapon_combatpistol", min = 1, max = 1},
                    },
                },
            }
        },
        [9] = { -- Sandy: /tp 1597.86, 3895.05, 32.25
            location = vector4(1597.86, 3895.05, 32.25, 245.62),
            inUse    = false,
            ownedBy  = nil,
            level    = "easy",
            distToSpawn = 400.0,
            spawnRadius = 10.0,
            goons    = {
                [1] = {  model = "g_m_y_lost_01", weapon = "WEAPON_PISTOL", health = 200, accuracy = 100 },
                [2] = {  model = "g_m_y_lost_02", weapon = "WEAPON_PISTOL", health = 200, accuracy = 100 },
                [3] = {  model = "g_m_y_lost_03", weapon = "WEAPON_PISTOL", health = 200, accuracy = 100 },
            },
            rewards = {
                redeemed = false,   
                rareChance = 5,
                password = math.random(1111,9999),
                common = { 
                    items = { 
                        [1] = {item = "black_money", min = 10000, max = 20000},
                    }
                },
                rare = {
                    items = {
                        [1] = {item = "goldbar", min = 1, max = 1},
                        [2] = {item = "weapon_combatpistol", min = 1, max = 1},
                    },
                },
            }
        },
        [10] = { -- Grapeseed: /tp 1699.85, 4802.97, 41.81
            location = vector4(1699.85, 4802.97, 41.81, 87.70),
            inUse    = false,
            ownedBy  = nil,
            level    = "easy",
            distToSpawn = 400.0,
            spawnRadius = 10.0,
            goons    = {
                [1] = {  model = "g_m_y_lost_01", weapon = "WEAPON_PISTOL", health = 200, accuracy = 100 },
                [2] = {  model = "g_m_y_lost_02", weapon = "WEAPON_PISTOL", health = 200, accuracy = 100 },
                [3] = {  model = "g_m_y_lost_03", weapon = "WEAPON_PISTOL", health = 200, accuracy = 100 },
            },
            rewards = {
                redeemed = false,   
                rareChance = 5,
                password = math.random(1111,9999),
                common = { 
                    items = { 
                        [1] = {item = "black_money", min = 10000, max = 20000},
                    }
                },
                rare = {
                    items = {
                        [1] = {item = "goldbar", min = 1, max = 1},
                        [2] = {item = "weapon_combatpistol", min = 1, max = 1},
                    },
                },
            }
        },

        [11] = { -- Grapeseed: /tp 2837.37, 4488.95, 48.87
            location = vector4(2837.37, 4488.95, 48.87, 76.54),
            inUse    = false,
            ownedBy  = nil,
            level    = "easy",
            distToSpawn = 400.0,
            spawnRadius = 10.0,
            goons    = {
                [1] = {  model = "g_m_y_lost_01", weapon = "WEAPON_PISTOL", health = 200, accuracy = 100 },
                [2] = {  model = "g_m_y_lost_02", weapon = "WEAPON_PISTOL", health = 200, accuracy = 100 },
                [3] = {  model = "g_m_y_lost_03", weapon = "WEAPON_PISTOL", health = 200, accuracy = 100 },
            },
            rewards = {
                redeemed = false,   
                rareChance = 5,
                password = math.random(1111,9999),
                common = { 
                    items = { 
                        [1] = {item = "black_money", min = 10000, max = 20000},
                    }
                },
                rare = {
                    items = {
                        [1] = {item = "goldbar", min = 1, max = 1},
                        [2] = {item = "weapon_combatpistol", min = 1, max = 1},
                    },
                },
            }
        },

        [12] = { -- Paleto: /tp -260.66, 6302.44, 32.12
            location = vector4(-260.66, 6302.44, 32.12, 219.89),
            inUse    = false,
            ownedBy  = nil,
            level    = "easy",
            distToSpawn = 400.0,
            spawnRadius = 10.0,
            goons    = {
                [1] = {  model = "g_m_y_lost_01", weapon = "WEAPON_PISTOL", health = 200, accuracy = 100 },
                [2] = {  model = "g_m_y_lost_02", weapon = "WEAPON_PISTOL", health = 200, accuracy = 100 },
                [3] = {  model = "g_m_y_lost_03", weapon = "WEAPON_PISTOL", health = 200, accuracy = 100 },
            },
            rewards = {
                redeemed = false,   
                rareChance = 5,
                password = math.random(1111,9999),
                common = { 
                    items = { 
                        [1] = {item = "black_money", min = 10000, max = 20000},
                    }
                },
                rare = {
                    items = {
                        [1] = {item = "goldbar", min = 1, max = 1},
                        [2] = {item = "weapon_combatpistol", min = 1, max = 1},
                    },
                },
            }
        },

        [13] = { -- Paleto: /tp 148.14, 6585.73, 31.85
            location = vector4(148.14, 6585.73, 31.85, 220.35),
            inUse    = false,
            ownedBy  = nil,
            level    = "easy",
            distToSpawn = 400.0,
            spawnRadius = 10.0,
            goons    = {
                [1] = {  model = "g_m_y_lost_01", weapon = "WEAPON_PISTOL", health = 200, accuracy = 100 },
                [2] = {  model = "g_m_y_lost_02", weapon = "WEAPON_PISTOL", health = 200, accuracy = 100 },
                [3] = {  model = "g_m_y_lost_03", weapon = "WEAPON_PISTOL", health = 200, accuracy = 100 },
            },
            rewards = {
                redeemed = false,   
                rareChance = 5,
                password = math.random(1111,9999),
                common = { 
                    items = { 
                        [1] = {item = "black_money", min = 10000, max = 20000},
                    }
                },
                rare = {
                    items = {
                        [1] = {item = "goldbar", min = 1, max = 1},
                        [2] = {item = "weapon_combatpistol", min = 1, max = 1},
                    },
                },
            }
        },

        [14] = { -- Paleto: /tp 325.45, -210.55, 54.09
            location = vector4(325.45, -210.55, 54.09, 161.83),
            inUse    = false,
            ownedBy  = nil,
            level    = "easy",
            distToSpawn = 400.0,
            spawnRadius = 10.0,
            goons    = {
                [1] = {  model = "g_m_y_lost_01", weapon = "WEAPON_PISTOL", health = 200, accuracy = 100 },
                [2] = {  model = "g_m_y_lost_02", weapon = "WEAPON_PISTOL", health = 200, accuracy = 100 },
                [3] = {  model = "g_m_y_lost_03", weapon = "WEAPON_PISTOL", health = 200, accuracy = 100 },
            },
            rewards = {
                redeemed = false,   
                rareChance = 5,
                password = math.random(1111,9999),
                common = { 
                    items = { 
                        [1] = {item = "black_money", min = 10000, max = 20000},
                    }
                },
                rare = {
                    items = {
                        [1] = {item = "goldbar", min = 1, max = 1},
                        [2] = {item = "weapon_combatpistol", min = 1, max = 1},
                    },
                },
            }
        },

        [15] = {
            location = vector4(1220.188965, -1386.685669, 35.109863, 178.582672), -- /tp 1220.188965, -1386.685669, 35.109863
            inUse    = false,
            ownedBy  = nil,
            level    = "easy",
            distToSpawn = 400.0,
            spawnRadius = 10.0,
            goons    = {
                [1] = {  model = "g_m_y_lost_01", weapon = "WEAPON_PISTOL", health = 200, accuracy = 100 },
                [2] = {  model = "g_m_y_lost_02", weapon = "WEAPON_PISTOL", health = 200, accuracy = 100 },
                [3] = {  model = "g_m_y_lost_03", weapon = "WEAPON_PISTOL", health = 200, accuracy = 100 },
            },
            rewards = {
                redeemed = false,   
                rareChance = 5,
                password = math.random(1111,9999),
                common = { 
                    items = { 
                        [1] = {item = "black_money", min = 5000, max = 10000},
                    }
                },
                rare = {
                    items = {
                        [1] = {item = "goldbar", min = 1, max = 1},
                        [2] = {item = "weapon_combatpistol", min = 1, max = 1},
                    },
                },
            }
        },

        [16] = {
            location = vector4(1009.701111, -690.501099, 56.947266, 62.362206), -- /tp 1009.701111, -690.501099, 56.947266
            inUse    = false,
            ownedBy  = nil,
            level    = "easy",
            distToSpawn = 400.0,
            spawnRadius = 10.0,
            goons    = {
                [1] = {  model = "g_m_y_lost_01", weapon = "WEAPON_PISTOL", health = 200, accuracy = 100 },
                [2] = {  model = "g_m_y_lost_02", weapon = "WEAPON_PISTOL", health = 200, accuracy = 100 },
                [3] = {  model = "g_m_y_lost_03", weapon = "WEAPON_PISTOL", health = 200, accuracy = 100 },
            },
            rewards = {
                redeemed = false,   
                rareChance = 5,
                password = math.random(1111,9999),
                common = { 
                    items = { 
                        [1] = {item = "black_money", min = 5000, max = 10000},
                    }
                },
                rare = {
                    items = {
                        [1] = {item = "goldbar", min = 1, max = 1},
                        [2] = {item = "weapon_combatpistol", min = 1, max = 1},
                    },
                },
            }
        },
    
        [17] = {
            location = vector4(1211.340698, -657.296692, 62.827881, 110.551186), -- /tp 1211.340698, -657.296692, 62.827881
            inUse    = false,
            ownedBy  = nil,
            level    = "easy",
            distToSpawn = 400.0,
            spawnRadius = 10.0,
            goons    = {
                [1] = {  model = "g_m_y_lost_01", weapon = "WEAPON_PISTOL", health = 200, accuracy = 100 },
                [2] = {  model = "g_m_y_lost_02", weapon = "WEAPON_PISTOL", health = 200, accuracy = 100 },
                [3] = {  model = "g_m_y_lost_03", weapon = "WEAPON_PISTOL", health = 200, accuracy = 100 },
            },
            rewards = {
                redeemed = false,   
                rareChance = 5,
                password = math.random(1111,9999),
                common = { 
                    items = { 
                        [1] = {item = "black_money", min = 5000, max = 10000},
                    }
                },
                rare = {
                    items = {
                        [1] = {item = "goldbar", min = 1, max = 1},
                        [2] = {item = "weapon_combatpistol", min = 1, max = 1},
                    },
                },
            }
        },
    
        ------------
        -- Medium --
        ------------
        [18] = {
            location = vector4(236.993408, 1864.668091, 189.841797, 8.503937), -- /tp 236.993408, 1864.668091, 189.841797
            inUse    = false,
            ownedBy  = nil,
            level    = "medium",
            distToSpawn = 400.0,
            spawnRadius = 10.0,
            goons    = {
                [1] = {  model = "g_m_y_famca_01", weapon = "WEAPON_NAVYREVOLVER", health = 300, accuracy = 100 },
                [2] = {  model = "mp_m_famdd_01", weapon = "WEAPON_MICROSMG", health = 300, accuracy = 100 },
                [3] = {  model = "g_m_y_famdnf_01", weapon = "WEAPON_MACHINEPISTOL", health = 300, accuracy = 100 },
                [4] = {  model = "g_m_y_famfor_01", weapon = "WEAPON_COMBATPISTOL", health = 300, accuracy = 100 },
                [5] = {  model = "g_f_y_families_01", weapon = "WEAPON_COMBATPISTOL", health = 300, accuracy = 100 },
            },
            rewards = {
                redeemed = false,   
                rareChance = 5,
                password = math.random(1111,9999),
                common = { 
                    items = { 
                        [1] = {item = "black_money", min = 20000, max = 40000},
                    }
                },
                rare = {
                    items = {
                        [1] = {item = "goldbar", min = 1, max = 5},
                        [2] = {item = "weapon_appistol", min = 1, max = 1},
                    },
                },
            }
        },
    
        [19] = {
            location = vector4(-1508.413208, 1488.487915, 116.326050, 257.952759), -- /tp -1508.413208, 1488.487915, 116.326050
            inUse    = false,
            ownedBy  = nil,
            level    = "medium",
            distToSpawn = 400.0,
            spawnRadius = 10.0,
            goons    = {
                [1] = {  model = "g_m_y_famca_01", weapon = "WEAPON_NAVYREVOLVER", health = 300, accuracy = 100 },
                [2] = {  model = "mp_m_famdd_01", weapon = "WEAPON_MICROSMG", health = 300, accuracy = 100 },
                [3] = {  model = "g_m_y_famdnf_01", weapon = "WEAPON_MACHINEPISTOL", health = 300, accuracy = 100 },
                [4] = {  model = "g_m_y_famfor_01", weapon = "WEAPON_COMBATPISTOL", health = 300, accuracy = 100 },
                [5] = {  model = "g_f_y_families_01", weapon = "WEAPON_COMBATPISTOL", health = 300, accuracy = 100 },
            },
            rewards = {
                redeemed = false,   
                rareChance = 5,
                password = math.random(1111,9999),
                common = { 
                    items = { 
                        [1] = {item = "black_money", min = 20000, max = 40000},
                    }
                },
                rare = {
                    items = {
                        [1] = {item = "goldbar", min = 1, max = 5},
                        [2] = {item = "weapon_appistol", min = 1, max = 1},
                    },
                },
            }
        },
    
        [20] = {
            location = vector4(-1751.076904, 1997.512085, 116.983154, 34.015747), -- /tp -1751.076904, 1997.512085, 116.983154
            inUse    = false,
            ownedBy  = nil,
            level    = "medium",
            distToSpawn = 400.0,
            spawnRadius = 10.0,
            goons    = {
                [1] = {  model = "g_m_y_famca_01", weapon = "WEAPON_NAVYREVOLVER", health = 300, accuracy = 100 },
                [2] = {  model = "mp_m_famdd_01", weapon = "WEAPON_MICROSMG", health = 300, accuracy = 100 },
                [3] = {  model = "g_m_y_famdnf_01", weapon = "WEAPON_MACHINEPISTOL", health = 300, accuracy = 100 },
                [4] = {  model = "g_m_y_famfor_01", weapon = "WEAPON_COMBATPISTOL", health = 300, accuracy = 100 },
                [5] = {  model = "g_f_y_families_01", weapon = "WEAPON_COMBATPISTOL", health = 300, accuracy = 100 },
            },
            rewards = {
                redeemed = false,   
                rareChance = 5,
                password = math.random(1111,9999),
                common = { 
                    items = { 
                        [1] = {item = "black_money", min = 20000, max = 40000},
                    }
                },
                rare = {
                    items = {
                        [1] = {item = "goldbar", min = 1, max = 5},
                        [2] = {item = "weapon_appistol", min = 1, max = 1},
                    },
                },
            }
        },

        [21] = {
            location = vector4(56.545055, 3716.281250, 39.743530, 22.677164), -- /tp 56.545055, 3716.281250, 39.743530
            inUse    = false,
            ownedBy  = nil,
            level    = "medium",
            distToSpawn = 400.0,
            spawnRadius = 10.0,
            goons    = {
                [1] = {  model = "g_m_y_famca_01", weapon = "WEAPON_NAVYREVOLVER", health = 300, accuracy = 100 },
                [2] = {  model = "mp_m_famdd_01", weapon = "WEAPON_MICROSMG", health = 300, accuracy = 100 },
                [3] = {  model = "g_m_y_famdnf_01", weapon = "WEAPON_MACHINEPISTOL", health = 300, accuracy = 100 },
                [4] = {  model = "g_m_y_famfor_01", weapon = "WEAPON_COMBATPISTOL", health = 300, accuracy = 100 },
                [5] = {  model = "g_f_y_families_01", weapon = "WEAPON_COMBATPISTOL", health = 300, accuracy = 100 },
            },
            rewards = {
                redeemed = false,   
                rareChance = 5,
                password = math.random(1111,9999),
                common = { 
                    items = { 
                        [1] = {item = "black_money", min = 20000, max = 40000},
                    }
                },
                rare = {
                    items = {
                        [1] = {item = "goldbar", min = 1, max = 5},
                        [2] = {item = "weapon_appistol", min = 1, max = 1},
                    },
                },
            }
        },

        [22] = {
            location = vector4(-1120.166992, 4926.329590, 218.469604, 238.110229), -- /tp -1120.166992, 4926.329590, 218.469604
            inUse    = false,
            ownedBy  = nil,
            level    = "medium",
            distToSpawn = 400.0,
            spawnRadius = 10.0,
            goons    = {
                [1] = {  model = "g_m_y_famca_01", weapon = "WEAPON_NAVYREVOLVER", health = 300, accuracy = 100 },
                [2] = {  model = "mp_m_famdd_01", weapon = "WEAPON_MICROSMG", health = 300, accuracy = 100 },
                [3] = {  model = "g_m_y_famdnf_01", weapon = "WEAPON_MACHINEPISTOL", health = 300, accuracy = 100 },
                [4] = {  model = "g_m_y_famfor_01", weapon = "WEAPON_COMBATPISTOL", health = 300, accuracy = 100 },
                [5] = {  model = "g_f_y_families_01", weapon = "WEAPON_COMBATPISTOL", health = 300, accuracy = 100 },
            },
            rewards = {
                redeemed = false,   
                rareChance = 5,
                password = math.random(1111,9999),
                common = { 
                    items = { 
                        [1] = {item = "black_money", min = 20000, max = 40000},
                    }
                },
                rare = {
                    items = {
                        [1] = {item = "goldbar", min = 1, max = 5},
                        [2] = {item = "weapon_appistol", min = 1, max = 1},
                    },
                },
            }
        },
    
        [23] = {
            location = vector4(-630.804382, 5864.544922, 21.225586, 19.842520), -- /tp -630.804382, 5864.544922, 21.225586
            inUse    = false,
            ownedBy  = nil,
            level    = "medium",
            distToSpawn = 400.0,
            spawnRadius = 10.0,
            goons    = {
                [1] = {  model = "g_m_y_famca_01", weapon = "WEAPON_NAVYREVOLVER", health = 300, accuracy = 100 },
                [2] = {  model = "mp_m_famdd_01", weapon = "WEAPON_MICROSMG", health = 300, accuracy = 100 },
                [3] = {  model = "g_m_y_famdnf_01", weapon = "WEAPON_MACHINEPISTOL", health = 300, accuracy = 100 },
                [4] = {  model = "g_m_y_famfor_01", weapon = "WEAPON_COMBATPISTOL", health = 300, accuracy = 100 },
                [5] = {  model = "g_f_y_families_01", weapon = "WEAPON_COMBATPISTOL", health = 300, accuracy = 100 },
            },
            rewards = {
                redeemed = false,   
                rareChance = 5,
                password = math.random(1111,9999),
                common = { 
                    items = { 
                        [1] = {item = "black_money", min = 20000, max = 40000},
                    }
                },
                rare = {
                    items = {
                        [1] = {item = "goldbar", min = 1, max = 5},
                        [2] = {item = "weapon_appistol", min = 1, max = 1},
                    },
                },
            }
        },

        [24] = {
            location = vector4(105.507698, 6983.762695, 8.453491, 266.456696), -- /tp 105.507698, 6983.762695, 8.453491
            inUse    = false,
            ownedBy  = nil,
            level    = "medium",
            distToSpawn = 400.0,
            spawnRadius = 10.0,
            goons    = {
                [1] = {  model = "g_m_y_famca_01", weapon = "WEAPON_NAVYREVOLVER", health = 300, accuracy = 100 },
                [2] = {  model = "mp_m_famdd_01", weapon = "WEAPON_MICROSMG", health = 300, accuracy = 100 },
                [3] = {  model = "g_m_y_famdnf_01", weapon = "WEAPON_MACHINEPISTOL", health = 300, accuracy = 100 },
                [4] = {  model = "g_m_y_famfor_01", weapon = "WEAPON_COMBATPISTOL", health = 300, accuracy = 100 },
                [5] = {  model = "g_f_y_families_01", weapon = "WEAPON_COMBATPISTOL", health = 300, accuracy = 100 },
            },
            rewards = {
                redeemed = false,   
                rareChance = 5,
                password = math.random(1111,9999),
                common = { 
                    items = { 
                        [1] = {item = "black_money", min = 20000, max = 40000},
                    }
                },
                rare = {
                    items = {
                        [1] = {item = "goldbar", min = 1, max = 5},
                        [2] = {item = "weapon_appistol", min = 1, max = 1},
                    },
                },
            }
        },
    
        [25] = {
            location = vector4(2377.094482, 4862.624023, 41.024170, 130.393707), -- /tp 2377.094482, 4862.624023, 41.024170
            inUse    = false,
            ownedBy  = nil,
            level    = "medium",
            distToSpawn = 400.0,
            spawnRadius = 10.0,
            goons    = {
                [1] = {  model = "g_m_y_famca_01", weapon = "WEAPON_NAVYREVOLVER", health = 300, accuracy = 100 },
                [2] = {  model = "mp_m_famdd_01", weapon = "WEAPON_MICROSMG", health = 300, accuracy = 100 },
                [3] = {  model = "g_m_y_famdnf_01", weapon = "WEAPON_MACHINEPISTOL", health = 300, accuracy = 100 },
                [4] = {  model = "g_m_y_famfor_01", weapon = "WEAPON_COMBATPISTOL", health = 300, accuracy = 100 },
                [5] = {  model = "g_f_y_families_01", weapon = "WEAPON_COMBATPISTOL", health = 300, accuracy = 100 },
            },
            rewards = {
                redeemed = false,   
                rareChance = 5,
                password = math.random(1111,9999),
                common = { 
                    items = { 
                        [1] = {item = "black_money", min = 20000, max = 40000},
                    }
                },
                rare = {
                    items = {
                        [1] = {item = "goldbar", min = 1, max = 5},
                        [2] = {item = "weapon_appistol", min = 1, max = 1},
                    },
                },
            }
        },
    
        [26] = {
            location = vector4(2688.738525, 4471.134277, 40.939941, 226.771667), -- /tp 2688.738525, 4471.134277, 40.939941
            inUse    = false,
            ownedBy  = nil,
            level    = "medium",
            distToSpawn = 400.0,
            spawnRadius = 10.0,
            goons    = {
                [1] = {  model = "g_m_y_famca_01", weapon = "WEAPON_NAVYREVOLVER", health = 300, accuracy = 100 },
                [2] = {  model = "mp_m_famdd_01", weapon = "WEAPON_MICROSMG", health = 300, accuracy = 100 },
                [3] = {  model = "g_m_y_famdnf_01", weapon = "WEAPON_MACHINEPISTOL", health = 300, accuracy = 100 },
                [4] = {  model = "g_m_y_famfor_01", weapon = "WEAPON_COMBATPISTOL", health = 300, accuracy = 100 },
                [5] = {  model = "g_f_y_families_01", weapon = "WEAPON_COMBATPISTOL", health = 300, accuracy = 100 },
            },
            rewards = {
                redeemed = false,   
                rareChance = 5,
                password = math.random(1111,9999),
                common = { 
                    items = { 
                        [1] = {item = "black_money", min = 20000, max = 40000},
                    }
                },
                rare = {
                    items = {
                        [1] = {item = "goldbar", min = 1, max = 5},
                        [2] = {item = "weapon_appistol", min = 1, max = 1},
                    },
                },
            }
        },

        [27] = {
            location = vector4(2026.523071, 3917.683594, 33.711304, 119.055107), -- /tp 2026.523071, 3917.683594, 33.711304
            inUse    = false,
            ownedBy  = nil,
            level    = "medium",
            distToSpawn = 400.0,
            spawnRadius = 10.0,
            goons    = {
                [1] = {  model = "g_m_y_famca_01", weapon = "WEAPON_NAVYREVOLVER", health = 300, accuracy = 100 },
                [2] = {  model = "mp_m_famdd_01", weapon = "WEAPON_MICROSMG", health = 300, accuracy = 100 },
                [3] = {  model = "g_m_y_famdnf_01", weapon = "WEAPON_MACHINEPISTOL", health = 300, accuracy = 100 },
                [4] = {  model = "g_m_y_famfor_01", weapon = "WEAPON_COMBATPISTOL", health = 300, accuracy = 100 },
                [5] = {  model = "g_f_y_families_01", weapon = "WEAPON_COMBATPISTOL", health = 300, accuracy = 100 },
            },
            rewards = {
                redeemed = false,   
                rareChance = 5,
                password = math.random(1111,9999),
                common = { 
                    items = { 
                        [1] = {item = "black_money", min = 20000, max = 40000},
                    }
                },
                rare = {
                    items = {
                        [1] = {item = "goldbar", min = 1, max = 5},
                        [2] = {item = "weapon_appistol", min = 1, max = 1},
                    },
                },
            }
        },
    
        [28] = {
            location = vector4(2523.309814, 3607.384521, 94.572876, 127.559052), -- /tp 2523.309814, 3607.384521, 94.572876
            inUse    = false,
            ownedBy  = nil,
            level    = "medium",
            distToSpawn = 400.0,
            spawnRadius = 10.0,
            goons    = {
                [1] = {  model = "g_m_y_famca_01", weapon = "WEAPON_NAVYREVOLVER", health = 300, accuracy = 100 },
                [2] = {  model = "mp_m_famdd_01", weapon = "WEAPON_MICROSMG", health = 300, accuracy = 100 },
                [3] = {  model = "g_m_y_famdnf_01", weapon = "WEAPON_MACHINEPISTOL", health = 300, accuracy = 100 },
                [4] = {  model = "g_m_y_famfor_01", weapon = "WEAPON_COMBATPISTOL", health = 300, accuracy = 100 },
                [5] = {  model = "g_f_y_families_01", weapon = "WEAPON_COMBATPISTOL", health = 300, accuracy = 100 },
            },
            rewards = {
                redeemed = false,   
                rareChance = 5,
                password = math.random(1111,9999),
                common = { 
                    items = { 
                        [1] = {item = "black_money", min = 20000, max = 40000},
                    }
                },
                rare = {
                    items = {
                        [1] = {item = "goldbar", min = 1, max = 5},
                        [2] = {item = "weapon_appistol", min = 1, max = 1},
                    },
                },
            }
        },
    
        [29] = {
            location = vector4(-75.547249, -1565.591187, 31.402954, 226.771667), -- /tp -75.547249, -1565.591187, 31.402954
            inUse    = false,
            ownedBy  = nil,
            level    = "medium",
            distToSpawn = 400.0,
            spawnRadius = 10.0,
            goons    = {
                [1] = {  model = "g_m_y_famca_01", weapon = "WEAPON_NAVYREVOLVER", health = 300, accuracy = 100 },
                [2] = {  model = "mp_m_famdd_01", weapon = "WEAPON_MICROSMG", health = 300, accuracy = 100 },
                [3] = {  model = "g_m_y_famdnf_01", weapon = "WEAPON_MACHINEPISTOL", health = 300, accuracy = 100 },
                [4] = {  model = "g_m_y_famfor_01", weapon = "WEAPON_COMBATPISTOL", health = 300, accuracy = 100 },
                [5] = {  model = "g_f_y_families_01", weapon = "WEAPON_COMBATPISTOL", health = 300, accuracy = 100 },
            },
            rewards = {
                redeemed = false,   
                rareChance = 5,
                password = math.random(1111,9999),
                common = { 
                    items = { 
                        [1] = {item = "black_money", min = 20000, max = 40000},
                    }
                },
                rare = {
                    items = {
                        [1] = {item = "goldbar", min = 1, max = 5},
                        [2] = {item = "weapon_appistol", min = 1, max = 1},
                    },
                },
            }
        },
    
        [30] = {
            location = vector4(27.626375, -1616.558228, 29.195557, 133.228333), -- /tp 27.626375, -1616.558228, 29.195557
            inUse    = false,
            ownedBy  = nil,
            level    = "medium",
            distToSpawn = 400.0,
            spawnRadius = 10.0,
            goons    = {
                [1] = {  model = "g_m_y_famca_01", weapon = "WEAPON_NAVYREVOLVER", health = 300, accuracy = 100 },
                [2] = {  model = "mp_m_famdd_01", weapon = "WEAPON_MICROSMG", health = 300, accuracy = 100 },
                [3] = {  model = "g_m_y_famdnf_01", weapon = "WEAPON_MACHINEPISTOL", health = 300, accuracy = 100 },
                [4] = {  model = "g_m_y_famfor_01", weapon = "WEAPON_COMBATPISTOL", health = 300, accuracy = 100 },
                [5] = {  model = "g_f_y_families_01", weapon = "WEAPON_COMBATPISTOL", health = 300, accuracy = 100 },
            },
            rewards = {
                redeemed = false,   
                rareChance = 5,
                password = math.random(1111,9999),
                common = { 
                    items = { 
                        [1] = {item = "black_money", min = 20000, max = 40000},
                    }
                },
                rare = {
                    items = {
                        [1] = {item = "goldbar", min = 1, max = 5},
                        [2] = {item = "weapon_appistol", min = 1, max = 1},
                    },
                },
            }
        },
    
        [31] = {
            location = vector4(22.483519, -1729.701050, 29.296753, 138.897629), -- /tp 22.483519, -1729.701050, 29.296753
            inUse    = false,
            ownedBy  = nil,
            level    = "medium",
            distToSpawn = 400.0,
            spawnRadius = 10.0,
            goons    = {
                [1] = {  model = "g_m_y_famca_01", weapon = "WEAPON_NAVYREVOLVER", health = 300, accuracy = 100 },
                [2] = {  model = "mp_m_famdd_01", weapon = "WEAPON_MICROSMG", health = 300, accuracy = 100 },
                [3] = {  model = "g_m_y_famdnf_01", weapon = "WEAPON_MACHINEPISTOL", health = 300, accuracy = 100 },
                [4] = {  model = "g_m_y_famfor_01", weapon = "WEAPON_COMBATPISTOL", health = 300, accuracy = 100 },
                [5] = {  model = "g_f_y_families_01", weapon = "WEAPON_COMBATPISTOL", health = 300, accuracy = 100 },
            },
            rewards = {
                redeemed = false,   
                rareChance = 5,
                password = math.random(1111,9999),
                common = { 
                    items = { 
                        [1] = {item = "black_money", min = 20000, max = 40000},
                    }
                },
                rare = {
                    items = {
                        [1] = {item = "goldbar", min = 1, max = 5},
                        [2] = {item = "weapon_appistol", min = 1, max = 1},
                    },
                },
            }
        },
    
        ----------
        -- Hard --
        ----------

        [32] = {
            location = vector4(1375.793457, -739.674744, 67.225586, 73.700790), -- /tp 1375.793457, -739.674744, 67.225586
            inUse    = false,
            ownedBy  = nil,
            level    = "hard",
            distToSpawn = 400.0,
            spawnRadius = 10.0,
            goons    = {
                [1] = {  model = "a_m_m_acult_01", weapon = "WEAPON_NAVYREVOLVER", health = 400, accuracy = 100 },
                [2] = {  model = "a_m_o_acult_01", weapon = "WEAPON_MILITARYRIFLE", health = 400, accuracy = 100 },
                [3] = {  model = "a_m_y_acult_01", weapon = "WEAPON_MILITARYRIFLE", health = 400, accuracy = 100 },
                [4] = {  model = "a_m_o_acult_02", weapon = "WEAPON_PISTOL50", health = 400, accuracy = 100 },
                [5] = {  model = "a_m_y_acult_02", weapon = "WEAPON_PISTOL50", health = 400, accuracy = 100 },
                [6] = {  model = "a_m_o_acult_02", weapon = "WEAPON_PISTOL50", health = 400, accuracy = 100 },
                [7] = {  model = "a_m_y_acult_02", weapon = "WEAPON_HEAVYSNIPER", health = 400, accuracy = 100 },
                [8] = {  model = "a_m_y_acult_02", weapon = "WEAPON_HEAVYSNIPER", health = 400, accuracy = 100 },
            },
            rewards = {
                redeemed = false,   
                rareChance = 10,
                password = math.random(1111,9999),
                common = { 
                    items = { 
                        [1] = {item = "black_money", min = 25000, max = 55000},
                    }
                },
                rare = {
                    items = {
                        [1] = {item = "goldbar", min = 5, max = 10},
                        [2] = {item = "WEAPON_DBSHOTGUN", min = 1, max = 1},
                    },
                },
            }
        },
    
        [33] = {
            location = vector4(664.219788, -892.272522, 22.337769, 175.748032), -- /tp 664.219788, -892.272522, 22.337769
            inUse    = false,
            ownedBy  = nil,
            level    = "hard",
            distToSpawn = 400.0,
            spawnRadius = 10.0,
            goons    = {
                [1] = {  model = "a_m_m_acult_01", weapon = "WEAPON_NAVYREVOLVER", health = 400, accuracy = 100 },
                [2] = {  model = "a_m_o_acult_01", weapon = "WEAPON_MILITARYRIFLE", health = 400, accuracy = 100 },
                [3] = {  model = "a_m_y_acult_01", weapon = "WEAPON_MILITARYRIFLE", health = 400, accuracy = 100 },
                [4] = {  model = "a_m_o_acult_02", weapon = "WEAPON_PISTOL50", health = 400, accuracy = 100 },
                [5] = {  model = "a_m_y_acult_02", weapon = "WEAPON_PISTOL50", health = 400, accuracy = 100 },
                [6] = {  model = "a_m_o_acult_02", weapon = "WEAPON_PISTOL50", health = 400, accuracy = 100 },
                [7] = {  model = "a_m_y_acult_02", weapon = "WEAPON_HEAVYSNIPER", health = 400, accuracy = 100 },
                [8] = {  model = "a_m_y_acult_02", weapon = "WEAPON_HEAVYSNIPER", health = 400, accuracy = 100 },
            },
            rewards = {
                redeemed = false,   
                rareChance = 10,
                password = math.random(1111,9999),
                common = { 
                    items = { 
                        [1] = {item = "black_money", min = 25000, max = 55000},
                    }
                },
                rare = {
                    items = {
                        [1] = {item = "goldbar", min = 5, max = 10},
                        [2] = {item = "WEAPON_DBSHOTGUN", min = 1, max = 1},
                    },
                },
            }
        },

        [34] = {
            location = vector4(541.120850, -2290.338379, 5.959717, 164.409454), -- /tp 541.120850, -2290.338379, 5.959717
            inUse    = false,
            ownedBy  = nil,
            level    = "hard",
            distToSpawn = 400.0,
            spawnRadius = 10.0,
            goons    = {
                [1] = {  model = "a_m_m_acult_01", weapon = "WEAPON_NAVYREVOLVER", health = 400, accuracy = 100 },
                [2] = {  model = "a_m_o_acult_01", weapon = "WEAPON_MILITARYRIFLE", health = 400, accuracy = 100 },
                [3] = {  model = "a_m_y_acult_01", weapon = "WEAPON_MILITARYRIFLE", health = 400, accuracy = 100 },
                [4] = {  model = "a_m_o_acult_02", weapon = "WEAPON_PISTOL50", health = 400, accuracy = 100 },
                [5] = {  model = "a_m_y_acult_02", weapon = "WEAPON_PISTOL50", health = 400, accuracy = 100 },
                [6] = {  model = "a_m_o_acult_02", weapon = "WEAPON_PISTOL50", health = 400, accuracy = 100 },
                [7] = {  model = "a_m_y_acult_02", weapon = "WEAPON_HEAVYSNIPER", health = 400, accuracy = 100 },
                [8] = {  model = "a_m_y_acult_02", weapon = "WEAPON_HEAVYSNIPER", health = 400, accuracy = 100 },
            },
            rewards = {
                redeemed = false,   
                rareChance = 10,
                password = math.random(1111,9999),
                common = { 
                    items = { 
                        [1] = {item = "black_money", min = 25000, max = 55000},
                    }
                },
                rare = {
                    items = {
                        [1] = {item = "goldbar", min = 5, max = 10},
                        [2] = {item = "WEAPON_DBSHOTGUN", min = 1, max = 1},
                    },
                },
            }
        },
    
        [35] = {
            location = vector4(2325.718750, 1855.371460, 103.638062, 70.866142), -- /tp 2325.718750, 1855.371460, 103.638062
            inUse    = false,
            ownedBy  = nil,
            level    = "hard",
            distToSpawn = 400.0,
            spawnRadius = 10.0,
            goons    = {
                [1] = {  model = "a_m_m_acult_01", weapon = "WEAPON_NAVYREVOLVER", health = 400, accuracy = 100 },
                [2] = {  model = "a_m_o_acult_01", weapon = "WEAPON_MILITARYRIFLE", health = 400, accuracy = 100 },
                [3] = {  model = "a_m_y_acult_01", weapon = "WEAPON_MILITARYRIFLE", health = 400, accuracy = 100 },
                [4] = {  model = "a_m_o_acult_02", weapon = "WEAPON_PISTOL50", health = 400, accuracy = 100 },
                [5] = {  model = "a_m_y_acult_02", weapon = "WEAPON_PISTOL50", health = 400, accuracy = 100 },
                [6] = {  model = "a_m_o_acult_02", weapon = "WEAPON_PISTOL50", health = 400, accuracy = 100 },
                [7] = {  model = "a_m_y_acult_02", weapon = "WEAPON_HEAVYSNIPER", health = 400, accuracy = 100 },
                [8] = {  model = "a_m_y_acult_02", weapon = "WEAPON_HEAVYSNIPER", health = 400, accuracy = 100 },
            },
            rewards = {
                redeemed = false,   
                rareChance = 10,
                password = math.random(1111,9999),
                common = { 
                    items = { 
                        [1] = {item = "black_money", min = 25000, max = 55000},
                    }
                },
                rare = {
                    items = {
                        [1] = {item = "goldbar", min = 5, max = 10},
                        [2] = {item = "WEAPON_DBSHOTGUN", min = 1, max = 1},
                    },
                },
            }
        },

        [36] = {
            location = vector4(2661.995605, 2895.507812, 36.542114, 2.834646), -- /tp 2661.995605, 2895.507812, 36.542114
            inUse    = false,
            ownedBy  = nil,
            level    = "hard",
            distToSpawn = 400.0,
            spawnRadius = 10.0,
            goons    = {
                [1] = {  model = "a_m_m_acult_01", weapon = "WEAPON_NAVYREVOLVER", health = 400, accuracy = 100 },
                [2] = {  model = "a_m_o_acult_01", weapon = "WEAPON_MILITARYRIFLE", health = 400, accuracy = 100 },
                [3] = {  model = "a_m_y_acult_01", weapon = "WEAPON_MILITARYRIFLE", health = 400, accuracy = 100 },
                [4] = {  model = "a_m_o_acult_02", weapon = "WEAPON_PISTOL50", health = 400, accuracy = 100 },
                [5] = {  model = "a_m_y_acult_02", weapon = "WEAPON_PISTOL50", health = 400, accuracy = 100 },
                [6] = {  model = "a_m_o_acult_02", weapon = "WEAPON_PISTOL50", health = 400, accuracy = 100 },
                [7] = {  model = "a_m_y_acult_02", weapon = "WEAPON_HEAVYSNIPER", health = 400, accuracy = 100 },
                [8] = {  model = "a_m_y_acult_02", weapon = "WEAPON_HEAVYSNIPER", health = 400, accuracy = 100 },
            },
            rewards = {
                redeemed = false,   
                rareChance = 10,
                password = math.random(1111,9999),
                common = { 
                    items = { 
                        [1] = {item = "black_money", min = 25000, max = 55000},
                    }
                },
                rare = {
                    items = {
                        [1] = {item = "goldbar", min = 5, max = 10},
                        [2] = {item = "WEAPON_DBSHOTGUN", min = 1, max = 1},
                    },
                },
            }
        },
    
        [37] = {
            location = vector4(2556.474609, 2739.731934, 42.894531, 331.653534), -- /tp 2556.474609, 2739.731934, 42.894531
            inUse    = false,
            ownedBy  = nil,
            level    = "hard",
            distToSpawn = 400.0,
            spawnRadius = 10.0,
            goons    = {
                [1] = {  model = "a_m_m_acult_01", weapon = "WEAPON_NAVYREVOLVER", health = 400, accuracy = 100 },
                [2] = {  model = "a_m_o_acult_01", weapon = "WEAPON_MILITARYRIFLE", health = 400, accuracy = 100 },
                [3] = {  model = "a_m_y_acult_01", weapon = "WEAPON_MILITARYRIFLE", health = 400, accuracy = 100 },
                [4] = {  model = "a_m_o_acult_02", weapon = "WEAPON_PISTOL50", health = 400, accuracy = 100 },
                [5] = {  model = "a_m_y_acult_02", weapon = "WEAPON_PISTOL50", health = 400, accuracy = 100 },
                [6] = {  model = "a_m_o_acult_02", weapon = "WEAPON_PISTOL50", health = 400, accuracy = 100 },
                [7] = {  model = "a_m_y_acult_02", weapon = "WEAPON_HEAVYSNIPER", health = 400, accuracy = 100 },
                [8] = {  model = "a_m_y_acult_02", weapon = "WEAPON_HEAVYSNIPER", health = 400, accuracy = 100 },
            },
            rewards = {
                redeemed = false,   
                rareChance = 10,
                password = math.random(1111,9999),
                common = { 
                    items = { 
                        [1] = {item = "black_money", min = 25000, max = 55000},
                    }
                },
                rare = {
                    items = {
                        [1] = {item = "goldbar", min = 5, max = 10},
                        [2] = {item = "WEAPON_DBSHOTGUN", min = 1, max = 1},
                    },
                },
            }
        },
    
        [38] = {
            location = vector4(2375.142822, 3075.243896, 48.185303, 90.708656), -- /tp 2375.142822, 3075.243896, 48.185303
            inUse    = false,
            ownedBy  = nil,
            level    = "hard",
            distToSpawn = 400.0,
            spawnRadius = 10.0,
            goons    = {
                [1] = {  model = "a_m_m_acult_01", weapon = "WEAPON_NAVYREVOLVER", health = 400, accuracy = 100 },
                [2] = {  model = "a_m_o_acult_01", weapon = "WEAPON_MILITARYRIFLE", health = 400, accuracy = 100 },
                [3] = {  model = "a_m_y_acult_01", weapon = "WEAPON_MILITARYRIFLE", health = 400, accuracy = 100 },
                [4] = {  model = "a_m_o_acult_02", weapon = "WEAPON_PISTOL50", health = 400, accuracy = 100 },
                [5] = {  model = "a_m_y_acult_02", weapon = "WEAPON_PISTOL50", health = 400, accuracy = 100 },
                [6] = {  model = "a_m_o_acult_02", weapon = "WEAPON_PISTOL50", health = 400, accuracy = 100 },
                [7] = {  model = "a_m_y_acult_02", weapon = "WEAPON_HEAVYSNIPER", health = 400, accuracy = 100 },
                [8] = {  model = "a_m_y_acult_02", weapon = "WEAPON_HEAVYSNIPER", health = 400, accuracy = 100 },
            },
            rewards = {
                redeemed = false,   
                rareChance = 10,
                password = math.random(1111,9999),
                common = { 
                    items = { 
                        [1] = {item = "black_money", min = 25000, max = 55000},
                    }
                },
                rare = {
                    items = {
                        [1] = {item = "goldbar", min = 5, max = 10},
                        [2] = {item = "WEAPON_DBSHOTGUN", min = 1, max = 1},
                    },
                },
            }
        },
    
        [39] = {
            location = vector4(748.391235, 2519.775879, 73.106201, 184.251968), -- /tp 748.391235, 2519.775879, 73.106201
            inUse    = false,
            ownedBy  = nil,
            level    = "hard",
            distToSpawn = 400.0,
            spawnRadius = 10.0,
            goons    = {
                [1] = {  model = "a_m_m_acult_01", weapon = "WEAPON_NAVYREVOLVER", health = 400, accuracy = 100 },
                [2] = {  model = "a_m_o_acult_01", weapon = "WEAPON_MILITARYRIFLE", health = 400, accuracy = 100 },
                [3] = {  model = "a_m_y_acult_01", weapon = "WEAPON_MILITARYRIFLE", health = 400, accuracy = 100 },
                [4] = {  model = "a_m_o_acult_02", weapon = "WEAPON_PISTOL50", health = 400, accuracy = 100 },
                [5] = {  model = "a_m_y_acult_02", weapon = "WEAPON_PISTOL50", health = 400, accuracy = 100 },
                [6] = {  model = "a_m_o_acult_02", weapon = "WEAPON_PISTOL50", health = 400, accuracy = 100 },
                [7] = {  model = "a_m_y_acult_02", weapon = "WEAPON_HEAVYSNIPER", health = 400, accuracy = 100 },
                [8] = {  model = "a_m_y_acult_02", weapon = "WEAPON_HEAVYSNIPER", health = 400, accuracy = 100 },
            },
            rewards = {
                redeemed = false,   
                rareChance = 10,
                password = math.random(1111,9999),
                common = { 
                    items = { 
                        [1] = {item = "black_money", min = 25000, max = 55000},
                    }
                },
                rare = {
                    items = {
                        [1] = {item = "goldbar", min = 5, max = 10},
                        [2] = {item = "WEAPON_DBSHOTGUN", min = 1, max = 1},
                    },
                },
            }
        },
    
        [40] = {
            location = vector4(-92.940659, 2795.301025, 53.290894, 272.125977), -- /tp -92.940659, 2795.301025, 53.290894
            inUse    = false,
            ownedBy  = nil,
            level    = "hard",
            distToSpawn = 400.0,
            spawnRadius = 10.0,
            goons    = {
                [1] = {  model = "a_m_m_acult_01", weapon = "WEAPON_NAVYREVOLVER", health = 400, accuracy = 100 },
                [2] = {  model = "a_m_o_acult_01", weapon = "WEAPON_MILITARYRIFLE", health = 400, accuracy = 100 },
                [3] = {  model = "a_m_y_acult_01", weapon = "WEAPON_MILITARYRIFLE", health = 400, accuracy = 100 },
                [4] = {  model = "a_m_o_acult_02", weapon = "WEAPON_PISTOL50", health = 400, accuracy = 100 },
                [5] = {  model = "a_m_y_acult_02", weapon = "WEAPON_PISTOL50", health = 400, accuracy = 100 },
                [6] = {  model = "a_m_o_acult_02", weapon = "WEAPON_PISTOL50", health = 400, accuracy = 100 },
                [7] = {  model = "a_m_y_acult_02", weapon = "WEAPON_HEAVYSNIPER", health = 400, accuracy = 100 },
                [8] = {  model = "a_m_y_acult_02", weapon = "WEAPON_HEAVYSNIPER", health = 400, accuracy = 100 },
            },
            rewards = {
                redeemed = false,   
                rareChance = 10,
                password = math.random(1111,9999),
                common = { 
                    items = { 
                        [1] = {item = "black_money", min = 25000, max = 55000},
                    }
                },
                rare = {
                    items = {
                        [1] = {item = "goldbar", min = 5, max = 10},
                        [2] = {item = "WEAPON_DBSHOTGUN", min = 1, max = 1},
                    },
                },
            }
        },
    
    
    
    
    
    
    
        ---------------------
        -- INSANE MISSIONS --
        ---------------------
        [41] = { -- Near Police: /tp 462.16, 242.23, 103.21
            location = vector4(462.16, 242.23, 103.21, 333.28),
            inUse    = false,
            ownedBy  = nil,
            level    = "hard",
            distToSpawn = 400.0,
            spawnRadius = 10.0,
            goons    = {
                [1] = {  model = "a_m_m_hasjew_01", weapon = "WEAPON_HEAVYSNIPER", health = 500, accuracy = 100 },
                [2] = {  model = "a_m_y_hasjew_01", weapon = "WEAPON_MINISMG", health = 500, accuracy = 100 },
                [3] = {  model = "a_m_y_hasjew_01", weapon = "WEAPON_MG", health = 500, accuracy = 100 },
                [4] = {  model = "a_m_m_hasjew_01", weapon = "WEAPON_MARKSMANPISTOL", health = 500, accuracy = 100 },
                [5] = {  model = "a_m_y_hasjew_01", weapon = "WEAPON_PISTOL50", health = 500, accuracy = 100 },
                [6] = {  model = "a_m_m_hasjew_01", weapon = "WEAPON_NAVYREVOLVER", health = 500, accuracy = 100 },
                [7] = {  model = "a_m_m_hasjew_01", weapon = "WEAPON_PISTOL50", health = 500, accuracy = 100 },
                [8] = {  model = "a_m_y_hasjew_01", weapon = "WEAPON_SPECIALCARBINE", health = 500, accuracy = 100 },
                [9] = {  model = "a_m_y_hasjew_01", weapon = "WEAPON_SCARH", health = 500, accuracy = 100 },
                [10] = {  model = "a_m_y_hasjew_01", weapon = "WEAPON_SCARH", health = 500, accuracy = 100 },
            },
            rewards = {
                redeemed = false,   
                rareChance = 5,
                password = math.random(1111,9999),
                common = { 
                    items = { 
                        [1] = {item = "black_money", min = 40000, max = 65000},
                    }
                },
                rare = {
                    items = {
                        [1] = {item = "goldbar", min = 5, max = 20},
                        [2] = {item = "WEAPON_PISTOL50", min = 1, max = 1},
                    },
                },
            }
        },
        [42] = { -- Oil Fields: /tp 1567.21, -2323.83, 86.99
            location = vector4(1567.21, -2323.83, 86.99, 12.75),
            inUse    = false,
            ownedBy  = nil,
            level    = "insane",
            distToSpawn = 400.0,
            spawnRadius = 10.0,
            goons    = {
                [1] = {  model = "a_m_m_hasjew_01", weapon = "WEAPON_HEAVYSNIPER", health = 500, accuracy = 100 },
                [2] = {  model = "a_m_y_hasjew_01", weapon = "WEAPON_MINISMG", health = 500, accuracy = 100 },
                [3] = {  model = "a_m_y_hasjew_01", weapon = "WEAPON_MG", health = 500, accuracy = 100 },
                [4] = {  model = "a_m_m_hasjew_01", weapon = "WEAPON_MARKSMANPISTOL", health = 500, accuracy = 100 },
                [5] = {  model = "a_m_y_hasjew_01", weapon = "WEAPON_PISTOL50", health = 500, accuracy = 100 },
                [6] = {  model = "a_m_m_hasjew_01", weapon = "WEAPON_NAVYREVOLVER", health = 500, accuracy = 100 },
                [7] = {  model = "a_m_m_hasjew_01", weapon = "WEAPON_PISTOL50", health = 500, accuracy = 100 },
                [8] = {  model = "a_m_y_hasjew_01", weapon = "WEAPON_SPECIALCARBINE", health = 500, accuracy = 100 },
                [9] = {  model = "a_m_y_hasjew_01", weapon = "WEAPON_SCARH", health = 500, accuracy = 100 },
                [10] = {  model = "a_m_y_hasjew_01", weapon = "WEAPON_SCARH", health = 500, accuracy = 100 },
            },
            rewards = {
                redeemed = false,   
                rareChance = 5,
                password = math.random(1111,9999),
                common = { 
                    items = { 
                        [1] = {item = "black_money", min = 40000, max = 65000},
                    }
                },
                rare = {
                    items = {
                        [1] = {item = "goldbar", min = 5, max = 20},
                        [2] = {item = "WEAPON_PISTOL50", min = 1, max = 1},
                    },
                },
            }
        },
        [43] = { -- South Side: /tp 417.97, -1330.26, 46.05
            location = vector4(417.97, -1330.26, 46.05, 313.75),
            inUse    = false,
            ownedBy  = nil,
            level    = "insane",
            distToSpawn = 400.0,
            spawnRadius = 10.0,
            goons    = {
                [1] = {  model = "a_m_m_hasjew_01", weapon = "WEAPON_HEAVYSNIPER", health = 500, accuracy = 100 },
                [2] = {  model = "a_m_y_hasjew_01", weapon = "WEAPON_MINISMG", health = 500, accuracy = 100 },
                [3] = {  model = "a_m_y_hasjew_01", weapon = "WEAPON_MG", health = 500, accuracy = 100 },
                [4] = {  model = "a_m_m_hasjew_01", weapon = "WEAPON_MARKSMANPISTOL", health = 500, accuracy = 100 },
                [5] = {  model = "a_m_y_hasjew_01", weapon = "WEAPON_SCARH", health = 500, accuracy = 100 },
                [6] = {  model = "a_m_m_hasjew_01", weapon = "WEAPON_NAVYREVOLVER", health = 500, accuracy = 100 },
                [7] = {  model = "a_m_m_hasjew_01", weapon = "WEAPON_PISTOL50", health = 500, accuracy = 100 },
                [8] = {  model = "a_m_y_hasjew_01", weapon = "WEAPON_SPECIALCARBINE", health = 500, accuracy = 100 },
                [9] = {  model = "a_m_y_hasjew_01", weapon = "WEAPON_SCARH", health = 500, accuracy = 100 },
                [10] = {  model = "a_m_y_hasjew_01", weapon = "WEAPON_SCARH", health = 500, accuracy = 100 },
            },
            rewards = {
                redeemed = false,   
                rareChance = 5,
                password = math.random(1111,9999),
                common = { 
                    items = { 
                        [1] = {item = "black_money", min = 40000, max = 65000},
                    }
                },
                rare = {
                    items = {
                        [1] = {item = "goldbar", min = 5, max = 20},
                        [2] = {item = "WEAPON_PISTOL50", min = 1, max = 1},
                    },
                },
            }
        },
    },
    RandomPasswordPhrases = {
        "Hey, if the cops grab you, eat this note after memorizing: ",
        "Keep it tight, keep it safe, and never write it down: ",
        "Only punch this in when no one's looking over your shoulder: ",
        "Guard this with your life, or don't bother coming back: ",
        "After the job, burn this note and forget the number: ",
        "Double-check you're not tailed before you pop the lock: ",
        "This is the key to our retirement fund: ",
        "If you mess this up, don't bother calling for backup: ",
        "Make sure it’s clear, then use this to unlock our future: ",
        "You didn’t get this from me, and this message will self-destruct: ",
        "Use this when you've lost the heat, not a moment before: ",
        "If anyone asks, you didn’t see nothin’: ",
        "This stays between us, the walls have ears: ",
        "For your hands only—lose it and it’s curtains: ",
        "Memorize, use it, then forget it ever existed: ",
        "Don’t let this fall into the wrong hands, or we’re all done: ",
        "Keep cool, act natural, and when it’s time, punch in: ",
        "Just another day, just another dollar, now type in: ",
        "Make sure the coast is clear, then go for the jackpot: ",
        "Nobody but you needs to know about this, capiche?: ",
        "This opens more than just doors; it opens opportunities: ",
        "The boss says this is our ticket to the big leagues: ",
        "If you see blue lights, swallow this paper first: ",
        "Remember, it’s for the chest in the van, nowhere else: ",
        "Look left, look right, then secure our loot: ",
        "Quiet as a mouse, safe as a bank, here’s your key: ",
        "No slip-ups, or you’ll be swimming with the fishes: ",
        "This is hotter than your momma’s lasagna, handle with care: ",
        "When it’s go-time, you know what to do: ",
        "This secret’s yours and mine, not for the crew: ",
        "Triple check no one’s peeking, then type it quick: ",
        "Like a ghost, use this and vanish, no traces: ",
        "It’s not just numbers, it’s the pass to paradise: ",
        "Lock it down, keep it tight, this is the magic spell: ",
        "Forget the code once you’ve used it, or it’s your hide: ",
        "Follow the plan, use the code, grab the goods: ",
        "Don’t chicken out now, here’s the golden ticket: ",
        "You got one shot, make it count, or we’re ghost: ",
        "This ain’t just any code, it’s the keys to the kingdom: ",
        "Once you’re in, there’s no going back, remember: ",
        "Use this, then lose this, like a shadow in the night: ",
        "Check twice, enter once, and then let’s ride: ",
        "Under the radar, under lock and key, here’s the opener: ",
        "Quiet as the grave, swift as a thief, here’s your pass: ",
        "Don't screw this up, or you’ll be the one locked up: ",
        "If this gets out, we’re all in cuffs, so zip it: ",
        "Before you type, make sure you’re not on candid camera: ",
        "Stick to the shadows, use the code, disappear: ",
        "This is it, the moment of truth, don’t botch it: ",
        "One chance, one code, make it count, then vanish: ",
    }
}