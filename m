Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9Lz-0001VV-T8
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:02:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:60788)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9Lv-0001LZ-Fp
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:02:35 -0500
Received: from aserp2120.oracle.com ([141.146.126.78]:45976)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9Lt-0008H1-8J
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:02:35 -0500
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
 by aserp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I14Yj102477
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:02:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 content-transfer-encoding : mime-version; s=corp-2020-01-29;
 bh=N11A8vrok27f45O6Qc2iPtBl4NbiKawTzYXUf4jlgk4=;
 b=OvI93OFG0iHYP9g8IUMW1aUNOF/z8gKytbofxTbaxs+GzS/HkYWwTtjXkY/gO9iC/rsj
 D1iPtgT/T5fBAueHq/oc9NHkL/zy2hY22Vz1wMdf7bjDqAKmZQHgUvAXBLBvrhLIwRIM
 57m2ZO0zI+2xbgp60hi7CR40VJTDWzIqR8y9ABTugZvcwIyh2J18+T+4TFs/4I0blDWU
 YW6i0Vycp0eQrwFMmYmuoNziWCpq/QRU/P1O+hYFMgWI2EBpZknYday7qnxXB6x1KY6C
 EWCEmo5HvGEId/Jcdtlt1kwBQbkJVaRX0bH5tfw30eI9HnGv99ynw6mH8fhwC1GTM4oX 6Q== 
Received: from aserp3030.oracle.com (aserp3030.oracle.com [141.146.126.71])
 by aserp2120.oracle.com with ESMTP id 36ye1m8kf1-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:02:31 +0000
Received: from pps.filterd (aserp3030.oracle.com [127.0.0.1])
 by aserp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I13xF135258
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:02:31 GMT
Received: from nam12-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam12lp2043.outbound.protection.outlook.com [104.47.66.43])
 by aserp3030.oracle.com with ESMTP id 36yynpgmg6-2
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:02:31 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=GEO10Ijn4t4zCleeWcqbeAbdWjouFPLNmqLaTths1crgEhiDss3hYhoPpurH6Zu8F/c4mfyaKktxWtQpC9GSxJywDuPK7kuX7NgBTeI1JTxIysYYCG1FRXzEHVXUlMBHVpft27pWzG+K+7N3aNgQxlKKKST1bGNp2FAojn9aUA5I0xJo6JlvXt8atJCdcdLejtZ4RV1q0XjaaSkWLlSB0RjNbqxl9llwVVhuAT/fV/FMOZ7Gk1vsS3YsiRfMuBAACJ2gY7b2ukByQ9i3BoemooQ+DNSrvDX8Fl5rF2CgboBqkd6fOc7guF2s91FhnyqDBE7yvoCdlUGTxj5QjCcC9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=N11A8vrok27f45O6Qc2iPtBl4NbiKawTzYXUf4jlgk4=;
 b=OARPp+8Zlcl+KmGPIr4XtpkRbnxtbgNz8U+yOZkr1P52EvJ4G9dhRf/nL8/xW8NtLdJiWuuxV3KUWJ0+W0nypsiJVcnEzfAEpOsqOpe5hju+jFxwLlj43NOYvBjcQ3y9W4hUse5Qny3kX/3Tym+x3tb/4D33bql5tmX941iubZZ2arL8Q9KOgrULIYvNtH90e6TpJtCiYhMqiCKsSyuktFdCs2g56Bijf6e+DvZwVodjIJHMDcG2M8SzDX1yVm5JkLSdix5Ht14jTFL3OgKzDkQYQ0mrncgzqkE8CRZ5zrudpeajhxi88WP+WT5F8Fhm+BJZHrDFKx9qZRSZc8hn0w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=N11A8vrok27f45O6Qc2iPtBl4NbiKawTzYXUf4jlgk4=;
 b=Of41MuQWSF3b1qedwyD6E6UUHbtu4Mi8Rb0ibMNX96xhZHaowwntjTLWIHWTDVTriCa/IHRkiqx1NE93r+6/BXI5vVGe0rljjiNrTuhrjvGjVdmE+YHqg4XZdQYFERWBcBgc1LY0jmuSl19nhuVKC8mrEBj+19Dp/ntRn5pWfIE=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN7PR10MB2723.namprd10.prod.outlook.com
 (2603:10b6:406:c7::26) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.19; Tue, 2 Mar
 2021 18:02:29 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:02:29 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 007/117] acpi: Don't register the acpi command when
 locked down
Date: Tue,  2 Mar 2021 19:00:14 +0100
Message-Id: <20210302180204.23887-7-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20210302180056.zq4bk2w2cuqhbvx3@tomti.i.net-space.pl>
References: <20210302180056.zq4bk2w2cuqhbvx3@tomti.i.net-space.pl>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Originating-IP: [84.10.22.86]
X-ClientProxiedBy: AM6PR0502CA0048.eurprd05.prod.outlook.com
 (2603:10a6:20b:56::25) To BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from tomti.i.net-space.pl (84.10.22.86) by
 AM6PR0502CA0048.eurprd05.prod.outlook.com (2603:10a6:20b:56::25) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3912.17 via Frontend
 Transport; Tue, 2 Mar 2021 18:02:28 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 00121d25-b067-4585-15e6-08d8dda55818
X-MS-TrafficTypeDiagnostic: BN7PR10MB2723:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN7PR10MB27234BCC4BA65ACE907F1D7EE3999@BN7PR10MB2723.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:8273;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: zbSjerxFqQ25axJ6qCHeed49UZMFIjae/AmDQ+snEy24KSyov8kvU85d0BpGo9bsDsWqx7A0kEwyWHhAE1mrOEBN8aiwRgktAsEr4gXnQZgNucUu1utlLeC4//hCj5ODKW9i4y0XF698nCMHZrf4fhWLFCKMYIYeFOR1hZaWvzHl1RxG4bswXqfuGs3Q52//MiFOa0U5pXcbuapb0Evk0bujywbYSfbt+nHwtb8Xc4486DY5ntZqJGwHmldarWOJ3RuGw6ZhzCHCybk5ZAokPm224E4cMU8JudkVmy8uJ0QQrtVseRyn6/sDDrsvWENmmOFZNPTYbqRhezdQGFN2mGZOfeExCyAjhzaaoh+NNqHRIiQOYHfoPLJOjK3UfxhfYjAz1ShVKTVigvSSupz5gZRK5pmYE+AQiBE7AhEcOnUexuiq4x6vZj1VlmmPey27vsgAIiw0A+7OwazamVr2YumIRgUU1ILbUryN0oqPe5ExG8eplSjZFepazw1t5473Srljl4l/9Qq6wYuuFH2CoQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(396003)(39860400002)(346002)(366004)(136003)(376002)(8936002)(66556008)(316002)(8676002)(66476007)(6506007)(66946007)(478600001)(6486002)(5660300002)(6666004)(86362001)(26005)(44832011)(2616005)(52116002)(186003)(1076003)(6512007)(956004)(2906002)(6916009)(36756003)(83380400001)(16526019);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?utf-8?B?enN3YTh4VlRqR0ZOcmxPQzhaSEEyRXZjblR6dGlJS3FpWDlML0xDTkR4dC80?=
 =?utf-8?B?WWE1NVJITkR4OWh6bFR1S0REKys5bm5ZY3FCbEJEOXpobUo1Z05RUGNzTW5z?=
 =?utf-8?B?RnJSL1R0Tk0vVGxMWGVuRjhWb003cWZodC9rblgxdWw0ZlBrbXFjcnpyNnpQ?=
 =?utf-8?B?Z005ZzJHRWJKdjNTSGJ6S2dOeDRGc0UvYStKZGFtS2NneXpiaTdGcm1NUnpj?=
 =?utf-8?B?eWVNUnI1RGJmbmIwaHB5YVl3RWNndEtJZWV0aW9pdGRCbDIvVHRYU3I1N2NP?=
 =?utf-8?B?Q0s5ZC9TT0srU1RsOW9JeXk0a1Z3R0dTWDBNVTArcE1Tb1ZQOUZPT2liQ1Zl?=
 =?utf-8?B?L0VZOXBUcVcyS0Z5KzZxaCtzSWJHaXpBV1ZGa3NvMVR4NDQrMEk2V05hWjB4?=
 =?utf-8?B?bURSQWk4TVJNS21DSG1haDhjalhpZ3Q3S2NoMndWckIvZzl4anQwdEJwK1Zq?=
 =?utf-8?B?U2tTSUNqRkkxZmhUUWI5TEhZQVZxZmZxbGdjUi91VFpzemlqam93NEpYWFQv?=
 =?utf-8?B?UnRXY0hPdEZaVzBIY1V1c3FjNERKemxDc1g3bC9IZkVMSGhZSEg5bVJxUTZV?=
 =?utf-8?B?aUdoWDVmQXZObTlBUXMySHBSdWJNWXcrVzVBLzBYdkxvN213VTVxTnRBaW5V?=
 =?utf-8?B?SzFOeDFoRjM4dmxWQ1JEVXI1bUZGM3dMdzZFL1doRE0yeFEyd0xTNmZGKzJi?=
 =?utf-8?B?YWJYTUhVOGJBUmt4ZnBJSm9tR0pZbE1YUWVtT3ZhejZTU1JKSTdQamhJL1cv?=
 =?utf-8?B?cW82djJDdlJOcm4yTlpIZ3ZGNlF3cEJsNnhSaURkYSsySnZzajZNcjNkZ2JR?=
 =?utf-8?B?Y016eU5NMHVSM2dyUmxiYzU0Y1BQMi9aRzVVa3M1RytqWlFFQ1EvdDhSd2tU?=
 =?utf-8?B?OUt4Q1pVZ1VpaXFaTHdEZGJrKzJ1QTd6bHRybFFaRUpTd2lYSy9rY08wWTd1?=
 =?utf-8?B?MUhxeFlGd0FWb2gxSk5JdlhIRlJoZm5reGtGVFhJc05hM0ZsdWtpdEorWGg3?=
 =?utf-8?B?SG04UlRMZmdGY002cDdLV3lubXFtZzNLRmhuYkRLWHNUTVkzS2NYeS9RTWJu?=
 =?utf-8?B?WGFlNWFPNHZ0OFUvL3hJNWtONUJzY3dRQnlCN2xBR2h0dnB6V3hpV2R4d3N5?=
 =?utf-8?B?TFNscFMvYjI4OGsreGVpVmc2YlNYMTEvR3pXNSt5WUhSUkc3aXVaNmdIQmU0?=
 =?utf-8?B?cDgrYmFucmgxNjFzYkRENEFoamc2aG12TjdIQWtDN0VnaVROaVlmY1pYR1Vo?=
 =?utf-8?B?Z1hUYVR3cHVOcXZOaGxYOFRoblJNSngwbml5OGc3azBpTzhsNHgrSnFxTWQy?=
 =?utf-8?B?MHpTajFPYTR1bllSUmUzeTdsd1dBb293bmJPR3FNU3dGemU2cFpPdW1Gdmg0?=
 =?utf-8?B?Y0psZ1pMcHVqbnZSd0QzRk1NTUJVTkFOdGhSeWxXaUZMVXBOMm1Ma3FCM2Nj?=
 =?utf-8?B?bGd0OUZsMDdQa0k1TDBNUFRvc3hhdTdaK2JVeW9pbG5FYnUyUVVtVjhXNVNz?=
 =?utf-8?B?blJ0TCtXVUdhZFoxeTNBRTZFL0paczBwS25JdzZ4RWwwMDhxMUc3NGFSSlMz?=
 =?utf-8?B?Y0RjdEdrUkJVK0psUnNTNlUvSE9mYndMV1VlbU9ZblNOdEJWbjNiejFhK0tR?=
 =?utf-8?B?TnYralpPblRiMjJKQ3hubjk1VzRNOUxpWG1EYjZabHhGZEJPdFBOM0d6alV6?=
 =?utf-8?B?T1MzL2k0NzUvbVR0d2k0TVhDNmlteDJyQ0hwWm1mdi9EdEJJMy9WaWRRbUFT?=
 =?utf-8?Q?6tTlXmOdSguXJt/0Skgf1HBXIIgnoUKUNWg8CI5?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 00121d25-b067-4585-15e6-08d8dda55818
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:02:29.1500 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Sj+APlfDXGHv10cAjUvRguz0a+qTIDsXrjyxbqVKy4ueA/XqgmiTVUk3P80JTWZaNwpLQr/aXAWa3go5DOXq8g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN7PR10MB2723
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxscore=0 spamscore=0
 bulkscore=0 suspectscore=0 mlxlogscore=999 phishscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2009150000
 definitions=main-2103020140
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 priorityscore=1501
 mlxlogscore=999 impostorscore=0 suspectscore=0 adultscore=0 malwarescore=0
 mlxscore=0 spamscore=0 bulkscore=0 lowpriorityscore=0 clxscore=1015
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2009150000
 definitions=main-2103020140
Received-SPF: pass client-ip=141.146.126.78;
 envelope-from=daniel.kiper@oracle.com; helo=aserp2120.oracle.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_MSPIKE_H2=-0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 02 Mar 2021 18:02:35 -0000

From: Javier Martinez Canillas <javierm@redhat.com>

The command is not allowed when lockdown is enforced. Otherwise an
attacker can instruct the GRUB to load an SSDT table to overwrite
the kernel lockdown configuration and later load and execute
unsigned code.

Fixes: CVE-2020-14372

Reported-by: Máté Kukri <km@mkukri.xyz>
Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 docs/grub.texi            |  5 +++++
 grub-core/commands/acpi.c | 15 ++++++++-------
 2 files changed, 13 insertions(+), 7 deletions(-)

diff --git a/docs/grub.texi b/docs/grub.texi
index c3e015d4f..4ce31c2d4 100644
--- a/docs/grub.texi
+++ b/docs/grub.texi
@@ -4074,6 +4074,11 @@ Normally, this command will replace the Root System Description Pointer
 (RSDP) in the Extended BIOS Data Area to point to the new tables. If the
 @option{--no-ebda} option is used, the new tables will be known only to
 GRUB, but may be used by GRUB's EFI emulation.
+
+Note: The command is not allowed when lockdown is enforced (@pxref{Lockdown}).
+      Otherwise an attacker can instruct the GRUB to load an SSDT table to
+      overwrite the kernel lockdown configuration and later load and execute
+      unsigned code.
 @end deffn
 
 
diff --git a/grub-core/commands/acpi.c b/grub-core/commands/acpi.c
index 5a1499aa0..1215f2a62 100644
--- a/grub-core/commands/acpi.c
+++ b/grub-core/commands/acpi.c
@@ -27,6 +27,7 @@
 #include <grub/mm.h>
 #include <grub/memory.h>
 #include <grub/i18n.h>
+#include <grub/lockdown.h>
 
 #ifdef GRUB_MACHINE_EFI
 #include <grub/efi/efi.h>
@@ -775,13 +776,13 @@ static grub_extcmd_t cmd;
 
 GRUB_MOD_INIT(acpi)
 {
-  cmd = grub_register_extcmd ("acpi", grub_cmd_acpi, 0,
-			      N_("[-1|-2] [--exclude=TABLE1,TABLE2|"
-			      "--load-only=TABLE1,TABLE2] FILE1"
-			      " [FILE2] [...]"),
-			      N_("Load host ACPI tables and tables "
-			      "specified by arguments."),
-			      options);
+  cmd = grub_register_extcmd_lockdown ("acpi", grub_cmd_acpi, 0,
+                                       N_("[-1|-2] [--exclude=TABLE1,TABLE2|"
+                                          "--load-only=TABLE1,TABLE2] FILE1"
+                                          " [FILE2] [...]"),
+                                       N_("Load host ACPI tables and tables "
+                                          "specified by arguments."),
+                                       options);
 }
 
 GRUB_MOD_FINI(acpi)
-- 
2.11.0


