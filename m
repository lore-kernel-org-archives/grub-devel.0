Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oVTsE-0002QV-6x
	for mharc-grub-devel@gnu.org; Tue, 06 Sep 2022 04:23:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:45644)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1oVTsC-0002LW-Fj
 for grub-devel@gnu.org; Tue, 06 Sep 2022 04:23:56 -0400
Received: from mail-eopbgr130047.outbound.protection.outlook.com
 ([40.107.13.47]:15106 helo=EUR01-HE1-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1oVTs7-00037v-UZ
 for grub-devel@gnu.org; Tue, 06 Sep 2022 04:23:53 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=fuLMSLRcJugf4Ljj1jKA3m23iYfghKlwSf9d5THDtNTsNDnHWXKHbYkDjI25FZ91K1e7IWkPzKMUw5bqB7TWqsBReRY95PApafLrjFkKb1/xcnv/s8OAkpRolHUMc5h+wekjdRppGO6WPb48zpXvIXvvC5DDMs7TJFgA4b7pqReaOE6/dcgxwfLBJnZPXOkG8uyAdIGx03m8498atvK/DFX2N2AG7NK5l/dzT/lwuzjAFBj11rQ7msS4yZt/CDbVVlnjKZDYbzRJR0rzuNxV7cXIcBGiVFITd4hBDq5H3bmxibfe+C5MXkVu0YMBk7p9ffrSYBnNKyREKXrQ7AgmDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+ZhT3CxJoXKAc1n+DgB/NzisL6XLxZV9ec6h8HLbrzM=;
 b=BzLxT41eJDlgr79+9kxwAC9ioRoJRMPC+gN6DpFIHtH0SDOxeqHKpmJd/R2sbWJu37IdCGcYQpqGoyO6x8GBewRs/pTGA3PE1CQ7BCK3DcHVHP59A2urW9PX1qt8ulQavoEByNcnrEk8JR3w5nVez0G5BEeh9v7pGmZmCNsdQB5drPHo9qRBbxn2iVd9mdBr27Wn0ik+laW48K3QE48aeSCAdPMbvleL2u5UYanm3vWStaT7q9eGlatf2g/RLoI39mZdn3hJgeBkrlreDV3evibWMVDu/UfQ6hQh8Uld1MhQ1Zh5+jYgUmThN7dGl312iymQSRu/Q7Laip7MIZ/WRQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+ZhT3CxJoXKAc1n+DgB/NzisL6XLxZV9ec6h8HLbrzM=;
 b=h8VzE/4aFwJ2rVjH1iMsTA4Zq/2BrSgz6NClFhoLJQhoeyWce40BZicCt1k3qPHoLNKl5qilsxoWv58XR9iHC62P+0Srz4+M8qonjFH7W3mjV8eDzQnYj5yRo9vBfC2J8phOy/WEDQMG1cHesNcPxW+S/70lbRCOoDyzHV4N2c1cP5AXAhPAQ5eRUBcZDPGW387cXbpqKZhUU7kp7nrUzikhnthQwqOH35i3VHzGhHufEPcetVYL90tnuO0YikPlnGZOmbUIq+HWTs2WuNQs6kPxopcWjMIg8OExawC7uqsELzyrgSKEl83Wlfem874HIOenRaRZA02QEULVV/dv2A==
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=suse.com;
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com (2603:10a6:10:c7::18)
 by PR3PR04MB7404.eurprd04.prod.outlook.com (2603:10a6:102:8f::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5588.18; Tue, 6 Sep
 2022 08:23:08 +0000
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::3c9d:640a:1d48:fc6a]) by DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::3c9d:640a:1d48:fc6a%4]) with mapi id 15.20.5588.018; Tue, 6 Sep 2022
 08:23:08 +0000
From: Gary Lin <glin@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH 2/2] kern/efi/mm: Allocate the initial heap based on the
 available memory
Date: Tue,  6 Sep 2022 16:22:56 +0800
Message-Id: <20220906082256.1277-3-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20220906082256.1277-1-glin@suse.com>
References: <20220906082256.1277-1-glin@suse.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR3P281CA0072.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:4b::23) To DBBPR04MB6140.eurprd04.prod.outlook.com
 (2603:10a6:10:c7::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 73dbb06e-efd0-4433-34cb-08da8fe10719
X-MS-TrafficTypeDiagnostic: PR3PR04MB7404:EE_
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: ZksAdRZJawSdw+WPywbGherEJay2i6xAcuC2RrBDk7eMEHB3GtCmGRoJJ3PZkK4E0zO0qgcl31MM9IPIVCYZkE31tcQh6aPde7Jl/a+miyTjnpybcPSGcUqF+bXgdDZDRnidCNExmxtR1lTLz4gL2y8FKm8H9uZDZR+RaESwo2mcJs4uHrEzI5omeMjwbuHODA/SDZjrR80CuT+JwQd14lFhRiRG4vWX32NOY93HYsZu/qHHaLlCZI/GW2lK9IH2Y+ZF9BWF2ikG+16box8EPzYMtCow4VafIGVmzFP+dLt6xCZiuy4PgZEieV8O7nrveAkSiEYgewZ2iF7ump2/Qx/+NTrscxeduwSIZiEgcCJqOj9ggBB6IEqUTpnaNYkPNsUwmxQYMwmcYpQ4yQsVEypxj77crSsNhHb73iTtr7Dp43zQJW9QYW8YhjIOXeueDViF5QO3RUAOoeKQf4TbYsgNZNw6cSK3L4c6vAsM0ANRd4J1GLg/k5yG02SJKDe9G88O4HukhvWuj0ePoobT5tqhmmTsjuCcMZjEkYEWJPax+rx3FAP4yt8psvAieNEEK8b5wSyDJmF/HTYinZK+EYoA9/+yRzX3vmW008JA4EZzo8e8mpU8ucc8gEfaGRxLji2zwcLN2rS+ptomYbllcw5zGnuIipJ++ZLYUSKzA7xduEAmYfHDIZLioC7EirAfy2Zf4O6wfrUR7HOcR2RvaBCGGjiv85vGEn4kOYZ+biJwPguoR7IGQ/+AOX5DyjbiiSD3DfvkWH4tClwSwlVAFQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DBBPR04MB6140.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230016)(366004)(39860400002)(346002)(376002)(136003)(396003)(186003)(6916009)(1076003)(83380400001)(316002)(2616005)(26005)(6486002)(2906002)(966005)(8936002)(36756003)(478600001)(41300700001)(6512007)(5660300002)(8676002)(6506007)(38100700002)(66946007)(66476007)(86362001)(66556008)(6666004);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?u4EyUiKDx1XA6/YNVCo86DtmH2x3RBDcC/aX3cIlB/GgYsqp1aDqXW9ivLJI?=
 =?us-ascii?Q?ABvn5CZRD2U1eMomE+hpHtxVjVgYFM1kk+0dplz1DSVHcpYhKf6EMqG/1HO8?=
 =?us-ascii?Q?cqA+lGJlU9VkRx9IBl2mWIwBytRDtaGHj2TVD6N5TB4gBYvRHFvs1oHCCKer?=
 =?us-ascii?Q?9e11Larl71UJA0B3eX0ou+wARep870zghPTt9LOyUTNC8L+EUhBQA7+VEwTt?=
 =?us-ascii?Q?LSis+CKBOsDe1I3qb428zxU+roTbFmP2ewdL8vxuk7saLZF1v39HEL5Dtzd6?=
 =?us-ascii?Q?bYT2Mfif5n07psCUQtFgBU9BaSZTg8Ldf7cI+6ZfkvsxgUBX1nGAsdqs6TQT?=
 =?us-ascii?Q?KnuzNa+XNrQD/SqHXMoPfD0i5U4KQKYiCgRgggEQ4znAFYlW6kN5pkdCBOjh?=
 =?us-ascii?Q?tfu5nAM9XQJXaLa/zcGrjICRLHmYB+9zAmWVOOSG1DYJdxS5gkcOfQ2CoM67?=
 =?us-ascii?Q?7NrGnL7D63Ivzk4LfvciTGAaichOoqNnvbdCFoCw8/zVsSHc20eNneM4pNzF?=
 =?us-ascii?Q?hTgaWKc7IYkPyNneu3Eekt6kcqtqCz0wm8aTRMg1cOUE/nR8Ckr5fxzpYDgj?=
 =?us-ascii?Q?EK/91bH2nnMKit3djwjLS/ZCoYay01BYXF2zXkDhfBwmhHpqt58ShAwZ8kF3?=
 =?us-ascii?Q?GFNnZLzBHkIm9YIK1g9RmN9cRLS8dP9b5vYC770wxUH0Zj+ufq0n2PSGh/B/?=
 =?us-ascii?Q?6wExI/WHaQEHzYCpe68ZbRVGa7F3OvD+pWPtetYslnzhaIybYGB9SrXDOQFY?=
 =?us-ascii?Q?j2fb0sbPz7SQaUIyvVB2H6fX+FgIsMjw9q48bc/n/+2YHmqPrzWEEGxNIUJn?=
 =?us-ascii?Q?X7QBf+WyuJ7p2vvfODQ4E4bIlhsXf5yWPRQ0vPmztcZtOLUHSVhy4amp/8in?=
 =?us-ascii?Q?bgphpBVVx0BPCHD6o0g5G46Yx8aOw6+p8VJ12TcRnie3Z4qmU81CZ+RfzsVp?=
 =?us-ascii?Q?tz2vXOjZcwnWBSU2KyhMHLHDnV2X3lWlG8KjgnneUkK++cRimkxlbsGpJOnB?=
 =?us-ascii?Q?ps+2qy58D8BzFtFYfwiOPzIv7gk2yl+r/nXzAofWY6sss0qu6NbxjECC6W8M?=
 =?us-ascii?Q?oOLaMP/L78sSegdqVyc2K48WWClyUdDAdITYiaw0vFkZ7UVNE6DC17OQUa4K?=
 =?us-ascii?Q?A+gUaD0L/05BeEvyRhVoC/60CLHBdYFaKiLEWUacoijIwqfcwqmsrU1sulhU?=
 =?us-ascii?Q?/fHeo3V3pOaKrQpJ+I+u8cJ0lULsxQWtokuhIUOhWTg7HZFyiYUvQJMlAYnb?=
 =?us-ascii?Q?kmY8O6H4WRS89Jf4uMZBtza4OTe5LvxVXf6J/Wf504MehkbqLbiNUUjQiOg1?=
 =?us-ascii?Q?+Z4jolfbK1vdU2qSyGVcacBVO5fn4CLyvWKhymcHl/WAbrNcCOtuwrg1sUDb?=
 =?us-ascii?Q?EcMf/ZnsU8BL5qs17yv3RPEvD4SSnOwA9gtyItkzrA+HhMC8O/Gh4E6s2+W+?=
 =?us-ascii?Q?uWHU8pmc/fDTjaH6RHwIwyo/fjFY69MpZlP5boqjrZYhSCrahBV2AWwLYqtt?=
 =?us-ascii?Q?sPfvonxzKKEnJI5rM0UIDFLm4gd0HEdWD/026b0f3Y2ElbCk9Rxr6sg+eYSB?=
 =?us-ascii?Q?cl1H6CIGbpK8R0c+gt8=3D?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 73dbb06e-efd0-4433-34cb-08da8fe10719
X-MS-Exchange-CrossTenant-AuthSource: DBBPR04MB6140.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 06 Sep 2022 08:23:08.3195 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: W8bc1gjp8CmkVyAWOb7Q83LUrXgSM2FhHfHCdHYZtJDNVcU0/dUKOOnbPKeD5siR
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PR3PR04MB7404
Received-SPF: pass client-ip=40.107.13.47; envelope-from=GLin@suse.com;
 helo=EUR01-HE1-obe.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 06 Sep 2022 08:23:57 -0000

We currently request 1MB memory as the initial heap and then request
pages on demand. However, it caused some noticeable delays(*) due to the
small heap size. To mitigate the delays, this patch reimplements the
previous heap size: a quarter of the available memory. The setting may
not be ideal but already works for years, so it would fulfill the known
good cases and the dynamic allocation mechanism could cover the
additional memory demands.

(*) https://lists.gnu.org/archive/html/grub-devel/2022-09/msg00005.html
    https://bugzilla.opensuse.org/show_bug.cgi?id=1202438#c20

Signed-off-by: Gary Lin <glin@suse.com>
---
 grub-core/kern/efi/mm.c | 81 +++++++++++++++++++++++++++++++++++++++--
 1 file changed, 78 insertions(+), 3 deletions(-)

diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c
index 8fd89b7d4..11f0852b2 100644
--- a/grub-core/kern/efi/mm.c
+++ b/grub-core/kern/efi/mm.c
@@ -38,8 +38,9 @@
    a multiplier of 4KB.  */
 #define MEMORY_MAP_SIZE	0x3000
 
-/* The default heap size for GRUB itself in bytes.  */
-#define DEFAULT_HEAP_SIZE	0x100000
+/* The minimum and maximum heap size for GRUB itself.  */
+#define MIN_HEAP_SIZE	0x100000
+#define MAX_HEAP_SIZE	(1600 * 0x100000)
 
 static void *finish_mmap_buf = 0;
 static grub_efi_uintn_t finish_mmap_size = 0;
@@ -661,10 +662,84 @@ grub_efi_mm_add_regions (grub_size_t required_bytes, unsigned int flags)
   return GRUB_ERR_NONE;
 }
 
+/* Return the total number of pages.  */
+static grub_efi_uint64_t
+get_total_pages (grub_efi_memory_descriptor_t *memory_map,
+		 grub_efi_uintn_t desc_size,
+		 grub_efi_memory_descriptor_t *memory_map_end)
+{
+  grub_efi_memory_descriptor_t *desc;
+  grub_efi_uint64_t total = 0;
+
+  for (desc = memory_map;
+       desc < memory_map_end;
+       desc = NEXT_MEMORY_DESCRIPTOR (desc, desc_size))
+    total += desc->num_pages;
+
+  return total;
+}
+
+static grub_err_t
+grub_efi_mm_add_first_region (void)
+{
+  grub_efi_memory_descriptor_t *memory_map = NULL;
+  grub_efi_memory_descriptor_t *filtered_memory_map = NULL;
+  grub_efi_memory_descriptor_t *filtered_memory_map_end = NULL;
+  grub_efi_uintn_t desc_size = 0;
+  grub_efi_uint64_t total_pages;
+  grub_efi_uint64_t required_pages;
+  grub_err_t err;
+
+  err = get_filtered_memory_map (&memory_map, &filtered_memory_map,
+                                 &filtered_memory_map_end, &desc_size);
+  if (err != GRUB_ERR_NONE)
+    return err;
+
+  /* By default, request a quarter of the available memory.  */
+  total_pages = get_total_pages (filtered_memory_map, desc_size,
+				 filtered_memory_map_end);
+  required_pages = (total_pages >> 2);
+  if (required_pages < BYTES_TO_PAGES (MIN_HEAP_SIZE))
+    required_pages = BYTES_TO_PAGES (MIN_HEAP_SIZE);
+  else if (required_pages > BYTES_TO_PAGES (MAX_HEAP_SIZE))
+    required_pages = BYTES_TO_PAGES (MAX_HEAP_SIZE);
+
+  /* Sort the filtered descriptors, so that GRUB can allocate pages
+     from smaller regions.  */
+  sort_memory_map (filtered_memory_map, desc_size, filtered_memory_map_end);
+
+  /* Allocate memory regions for GRUB's memory management.  */
+  err = add_memory_regions (filtered_memory_map, desc_size,
+			    filtered_memory_map_end,
+			    required_pages,
+			    GRUB_MM_ADD_REGION_NONE);
+  if (err != GRUB_ERR_NONE)
+    return err;
+
+#if 0
+  /* For debug.  */
+  map_size = MEMORY_MAP_SIZE;
+
+  if (grub_efi_get_memory_map (&map_size, memory_map, 0, &desc_size, 0) < 0)
+    grub_fatal ("cannot get memory map");
+
+  grub_printf ("printing memory map\n");
+  print_memory_map (memory_map, desc_size,
+		    NEXT_MEMORY_DESCRIPTOR (memory_map, map_size));
+  grub_fatal ("Debug. ");
+#endif
+
+  /* Release the memory maps.  */
+  grub_efi_free_pages ((grub_addr_t) memory_map,
+		       2 * BYTES_TO_PAGES (MEMORY_MAP_SIZE));
+
+  return GRUB_ERR_NONE;
+}
+
 void
 grub_efi_mm_init (void)
 {
-  if (grub_efi_mm_add_regions (DEFAULT_HEAP_SIZE, GRUB_MM_ADD_REGION_NONE) != GRUB_ERR_NONE)
+  if (grub_efi_mm_add_first_region () != GRUB_ERR_NONE)
     grub_fatal ("%s", grub_errmsg);
   grub_mm_add_region_fn = grub_efi_mm_add_regions;
 }
-- 
2.35.3


