Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9Lq-00017g-Ib
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:02:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:60690)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9Lp-00014E-FF
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:02:29 -0500
Received: from userp2130.oracle.com ([156.151.31.86]:54682)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9Ln-0008Fl-DC
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:02:29 -0500
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
 by userp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122HxaZm180629
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:02:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=eLeRqLj3iPfGEbXTKpQM+FOxQXD6j3W00YbOSoYwx4s=;
 b=ifQBGrpCo2qoLzPTU62p4cPFHR9md4AGHUf6M5hjBeXYGVTOU2KVIzEUd6wPpt9ygOiV
 SxAS+YdF8SBwLIw2i4W/4xhtnzNio65KVrBcBZeV9oqdWlPJuWf1Zkd/Z/p0gVczue/D
 IlmWpdRR8GSGJIFvi3epryAn3HkC/KLXmoV7YSdNPQXN306R37N0r/D2DGtk8pyr1hh9
 tl7AJuKN5xLqELYrfJxsqAoq2czQyqYtlXfb4RAxTylCRpg+S6xD0u7C0zfr3HhCIGT6
 MFG+ukvwBGCyzD1v2Fb46aKM/80lSku4KUxI5nNXxhDWZqcUzgpvr2CsvVzyHjC6KmDg lg== 
Received: from aserp3030.oracle.com (aserp3030.oracle.com [141.146.126.71])
 by userp2130.oracle.com with ESMTP id 371hhc21hc-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:02:25 +0000
Received: from pps.filterd (aserp3030.oracle.com [127.0.0.1])
 by aserp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I14lK135306
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:02:25 GMT
Received: from nam02-cy1-obe.outbound.protection.outlook.com
 (mail-cys01nam02lp2053.outbound.protection.outlook.com [104.47.37.53])
 by aserp3030.oracle.com with ESMTP id 36yynpgmd4-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:02:24 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=iO01n+dybOs+Pz7jsgcJ+N4yLfqLcwNOpQWGhdxxD5gKnDqhfed9TqwYitCOShRzJE8hE90SC6/eYyMI7zdsV48+R+UchgTk8SV8ywEjheaxnIwO/beNi8U+4lS26I1dw6hdWnx0nyVChsdxv5RIG0nJPTT0bT6Eh998FY7Ws1rwOE/kxnamXTkUAFkAmJiOcgpTIP8uBmbExLKPeNbnMFbDqQMnJ6YZ+2/J8dBPJLB61HyIf7pGiweLI7JGnba/9ZNoGILE5xe2/uvZIq7MPRd+iWwTYYQCusKqU0xw1xgoCMH+bZ0PnMnCAlq3gi1x1w+pgNHBoOHrBqSjX9jqmw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eLeRqLj3iPfGEbXTKpQM+FOxQXD6j3W00YbOSoYwx4s=;
 b=avpn7YfXvQLG9TFNl3QE9gBnmSdmyNf0E4id0FEv5WrJAGFwuOjj3f7RtBmpLZhWr+Rp3/DouPk1Xoa4YA+42KjEDb2Gtd9ZGWZG8Oj1aD6Y0g4sxuaXBi0sLrVqJUF7EKlxm+R8pHGNqNijNnnDmjUIcVgyE1LgiYzIjMs732JzxUE0Qhxjd4PZuTwJHNGbLsO3oqP8v9qih5KFa++3TWojxcWIAGIotIPf9IiOBeguLxd/gN1Eh6MLA7o6svAuJPgSIu+gl0CkO6nerWVD5wEm1sSFLzsUnw1QWZ9EznjvP2xeZ0L9ZVKjC+dF1qV1vQlHZ+7sguqfdIrum6zBWQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eLeRqLj3iPfGEbXTKpQM+FOxQXD6j3W00YbOSoYwx4s=;
 b=j1C2Zp4qrlDQU86zQoHhh8jYng/I68s0nAuLtOFclayBPjsmPioje+WLgxoqqbCh21ALw30T/IHYVTZ3IZ2pgl2odQcyeOVzh2fThuO9Fscruf8u9YTVVmdOGmrzQ32f7w1ngNV8XPcSGBelBR0FygLayiqVtwRjSVmZEm8TPSE=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN6PR1001MB2387.namprd10.prod.outlook.com
 (2603:10b6:405:31::30) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.19; Tue, 2 Mar
 2021 18:02:21 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:02:21 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 001/117] verifiers: Move verifiers API to kernel image
Date: Tue,  2 Mar 2021 19:00:08 +0100
Message-Id: <20210302180204.23887-1-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20210302180056.zq4bk2w2cuqhbvx3@tomti.i.net-space.pl>
References: <20210302180056.zq4bk2w2cuqhbvx3@tomti.i.net-space.pl>
Content-Type: text/plain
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
 Transport; Tue, 2 Mar 2021 18:02:21 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: dbbe9393-28f9-4a9b-c01f-08d8dda5539d
X-MS-TrafficTypeDiagnostic: BN6PR1001MB2387:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN6PR1001MB23877BE38C7B45C3087D1A6DE3999@BN6PR1001MB2387.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:5797;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: ktRffUEdyxsTqm4NhOt8RED528W5x/Jmxyurad3PRMJUxl5pcp2KHlnqFv2CAjxj3czDfBTEaAXs+tGYurkof3loxBuoKISqwNDihHppSGz4ZgZrFjcaj+pFh5anqI5Bg3D7PuQdpxYgXVGS+vCUqTx4w9WYg2gEvYPJoX26wcUStwCIqzqgjMSd0U1UOkBrbOalb1tqDKacouH26vAaU1mM0wXAF6v6Ooikf/gmhezaNLJjXpz6G4OsFOsZ+rPliadDby6Xebz81TFRElMK/TWfYQQ9PYulbB6dulGtk0tRIyzsfdON9hgGxOYqiyK4pk5f6RuBJb1cT6Keaaz/Rty7/M8VLtE9OY+6KcTQrdm8L3Cyta3qic+YEvGPb0yIq+Krv+6bnT+F6E5ypFw40gt5EQZgLoHG3NcHihQRmPvukyDpH0Aynuo4lCxeurvvIUjTr/hIj6i1lcXnHqZ6Eyv/OBFcPQmKmhlokr2+leFe5kvj2gv6tBCeKgCNCC6EHo9f98LmX29hk8fkBFRM9g==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(366004)(396003)(376002)(39860400002)(136003)(346002)(66946007)(83380400001)(478600001)(6512007)(44832011)(66556008)(66476007)(8936002)(16526019)(6666004)(8676002)(2616005)(86362001)(316002)(26005)(186003)(956004)(6506007)(6916009)(6486002)(52116002)(5660300002)(36756003)(2906002)(15650500001)(1076003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?e56/jDCMU05ZQPK0Aj/9JHUxjUf03EUm/43eg8ciB8uoZXUg/cOjBcA2aR1D?=
 =?us-ascii?Q?ZMtSpcWwUv26sXyZb8aL7l/CCR/fzndfDrg3KZrNIb8O/RTBYqG3fXbCmS9/?=
 =?us-ascii?Q?Z8JiboMVpspYsi+l2PgFEvv2vA3Ty4CvpJ12MEmL1WRoPzcR2c+gsNxNqv1h?=
 =?us-ascii?Q?8Xz93dlc/9NYDAdOCF8v0+5q572jKPS8kktit+TK5lR3VZoU85NYmFzgUsq7?=
 =?us-ascii?Q?vEverAvaeJMEdu0LR3L7UXJXgon0I7HYXGNO2h0Qw3dvgJY13sJBblwEpwGU?=
 =?us-ascii?Q?qCRIE7Uawd6ustzz0OpN7zuQm/BMxCtKrFBacQpSb19MaN6EU0vEB9D+7kzN?=
 =?us-ascii?Q?FhAkiaFCSKnmB1vic0/n4iIMeX8Splq71Sp80jQIj6vtSUHF3T/99EuZYzgV?=
 =?us-ascii?Q?SPjeOYQySBq2KZ4tTkaV5ftafEtXubyh9P4GeSKXCCG5uBhjkifLnk3iTFwz?=
 =?us-ascii?Q?ih271onMseeNvs0rhFj0u4NFJq2zDh50wkzPVNgw6UmBnBwLNHPgZqmUy9bj?=
 =?us-ascii?Q?wlgxPZv21smdH412/ZPqbltua0qQs66vLdz8iduYta4+YPrIZ86fT6evaVZm?=
 =?us-ascii?Q?YvzCNfSkT0RkSvpCILE2D/orsAIL4PHB+k8StBG7WC1jMLFQFq9Y/ZkLctSX?=
 =?us-ascii?Q?47oVrZAoE9kRPKqGa7g1TzzzPgt8kAOFiQ0Naeap3TvOZ0kfG+Txpj+fICPs?=
 =?us-ascii?Q?PErchVCWrBNd8z8w9UEiOdRpRujBg/mHSmS9mAIScGNnYU0ptIReeMVGs+YQ?=
 =?us-ascii?Q?DthR2zmjimmk82rg1AuAIABhuIlAZ2rOk85mC581iKhwVAe68dtPfIvReFsJ?=
 =?us-ascii?Q?xHvqh5o5MbqLSfkfOOUZMr4hbhIv4H74hrS38iK16a6eQvYqQ32V3MzS6kFq?=
 =?us-ascii?Q?jG7vK8csqitUF25e0VzVX2cBSa6TBWb/IF7u2d8wzNrrHGykPdbiWiMxFMhj?=
 =?us-ascii?Q?I3c5W+NISgAGlEwpVWPbUeJP5bgRAdrkRQhImcWC5pIYCgMIuAABlPNni5/e?=
 =?us-ascii?Q?14TiKq3jOmOxOGYX4mO6GKpUZKD3EPb6rM05Mw3clnALIzx8p2V4iY2Z1S1B?=
 =?us-ascii?Q?cGN0CEywDG1wjcYjQMmrDG13SM3impd1Ackpv2pVDc4zLySmnF6xkd9Gyw9o?=
 =?us-ascii?Q?wT6vbwYXoCW/TATkRSRFE7XpuWFbpy7FVNP2/8VBD5bKB6vj2AuYlomSsuem?=
 =?us-ascii?Q?vcsDxsKkEnLjR/2QUCbvh+7utT3I/p+MZZQf+fLxf3UXj4Hz6D5XSeJQsxDU?=
 =?us-ascii?Q?R19aOiK7Ti5ISKFscZRjecvsbmzsKhaFU0oaGJk1osboYOW0NX2VIIFGcV9v?=
 =?us-ascii?Q?gXo4Nv6Mj/HydHgnO74nUTTS?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dbbe9393-28f9-4a9b-c01f-08d8dda5539d
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:02:21.6643 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 32+3m7u4I3CLRq7EIKMs19YvMqEFYcFWaq0ozdxjpKqx3sQwUT4T5+2BtkyBdGhC/vvyuuGZtXJv6l++k1e2kA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN6PR1001MB2387
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxscore=0 spamscore=0
 bulkscore=0 suspectscore=0 mlxlogscore=999 phishscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2009150000
 definitions=main-2103020140
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 clxscore=1015
 malwarescore=0
 mlxlogscore=999 spamscore=0 phishscore=0 lowpriorityscore=0
 impostorscore=0 mlxscore=0 suspectscore=0 bulkscore=0 adultscore=0
 priorityscore=1501 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2009150000 definitions=main-2103020140
Received-SPF: pass client-ip=156.151.31.86;
 envelope-from=daniel.kiper@oracle.com; helo=userp2130.oracle.com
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
X-List-Received-Date: Tue, 02 Mar 2021 18:02:29 -0000

From: Marco A Benatto <mbenatto@redhat.com>

Move verifiers API from a module to the kernel image, so it can be
used there as well. There are no functional changes in this patch.

Signed-off-by: Marco A Benatto <mbenatto@redhat.com>
Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/Makefile.am                    | 1 +
 grub-core/Makefile.core.def              | 6 +-----
 grub-core/kern/main.c                    | 4 ++++
 grub-core/{commands => kern}/verifiers.c | 8 ++------
 include/grub/verify.h                    | 9 ++++++---
 5 files changed, 14 insertions(+), 14 deletions(-)
 rename grub-core/{commands => kern}/verifiers.c (97%)

diff --git a/grub-core/Makefile.am b/grub-core/Makefile.am
index c6ba5b2d7..cc6fc7dfa 100644
--- a/grub-core/Makefile.am
+++ b/grub-core/Makefile.am
@@ -91,6 +91,7 @@ KERNEL_HEADER_FILES += $(top_srcdir)/include/grub/parser.h
 KERNEL_HEADER_FILES += $(top_srcdir)/include/grub/partition.h
 KERNEL_HEADER_FILES += $(top_srcdir)/include/grub/term.h
 KERNEL_HEADER_FILES += $(top_srcdir)/include/grub/time.h
+KERNEL_HEADER_FILES += $(top_srcdir)/include/grub/verify.h
 KERNEL_HEADER_FILES += $(top_srcdir)/include/grub/mm_private.h
 KERNEL_HEADER_FILES += $(top_srcdir)/include/grub/net.h
 KERNEL_HEADER_FILES += $(top_srcdir)/include/grub/memory.h
diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
index 68b9e9f68..0cecc3875 100644
--- a/grub-core/Makefile.core.def
+++ b/grub-core/Makefile.core.def
@@ -140,6 +140,7 @@ kernel = {
   common = kern/rescue_parser.c;
   common = kern/rescue_reader.c;
   common = kern/term.c;
+  common = kern/verifiers.c;
 
   noemu = kern/compiler-rt.c;
   noemu = kern/mm.c;
@@ -944,11 +945,6 @@ module = {
 };
 
 module = {
-  name = verifiers;
-  common = commands/verifiers.c;
-};
-
-module = {
   name = shim_lock;
   common = commands/efi/shim_lock.c;
   enable = efi;
diff --git a/grub-core/kern/main.c b/grub-core/kern/main.c
index 9cad0c448..73967e2f5 100644
--- a/grub-core/kern/main.c
+++ b/grub-core/kern/main.c
@@ -29,6 +29,7 @@
 #include <grub/command.h>
 #include <grub/reader.h>
 #include <grub/parser.h>
+#include <grub/verify.h>
 
 #ifdef GRUB_MACHINE_PCBIOS
 #include <grub/machine/memory.h>
@@ -274,6 +275,9 @@ grub_main (void)
   grub_printf ("Welcome to GRUB!\n\n");
   grub_setcolorstate (GRUB_TERM_COLOR_STANDARD);
 
+  /* Init verifiers API. */
+  grub_verifiers_init ();
+
   grub_load_config ();
 
   grub_boot_time ("Before loading embedded modules.");
diff --git a/grub-core/commands/verifiers.c b/grub-core/kern/verifiers.c
similarity index 97%
rename from grub-core/commands/verifiers.c
rename to grub-core/kern/verifiers.c
index aae4d84bb..75d7994cf 100644
--- a/grub-core/commands/verifiers.c
+++ b/grub-core/kern/verifiers.c
@@ -221,12 +221,8 @@ grub_verify_string (char *str, enum grub_verify_string_type type)
   return GRUB_ERR_NONE;
 }
 
-GRUB_MOD_INIT(verifiers)
+void
+grub_verifiers_init (void)
 {
   grub_file_filter_register (GRUB_FILE_FILTER_VERIFY, grub_verifiers_open);
 }
-
-GRUB_MOD_FINI(verifiers)
-{
-  grub_file_filter_unregister (GRUB_FILE_FILTER_VERIFY);
-}
diff --git a/include/grub/verify.h b/include/grub/verify.h
index ea0491433..cd129c398 100644
--- a/include/grub/verify.h
+++ b/include/grub/verify.h
@@ -64,7 +64,10 @@ struct grub_file_verifier
   grub_err_t (*verify_string) (char *str, enum grub_verify_string_type type);
 };
 
-extern struct grub_file_verifier *grub_file_verifiers;
+extern struct grub_file_verifier *EXPORT_VAR (grub_file_verifiers);
+
+extern void
+grub_verifiers_init (void);
 
 static inline void
 grub_verifier_register (struct grub_file_verifier *ver)
@@ -78,7 +81,7 @@ grub_verifier_unregister (struct grub_file_verifier *ver)
   grub_list_remove (GRUB_AS_LIST (ver));
 }
 
-grub_err_t
-grub_verify_string (char *str, enum grub_verify_string_type type);
+extern grub_err_t
+EXPORT_FUNC (grub_verify_string) (char *str, enum grub_verify_string_type type);
 
 #endif /* ! GRUB_VERIFY_HEADER */
-- 
2.11.0


