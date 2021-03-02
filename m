Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9Lu-0001Hr-5W
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:02:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:60742)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9Lr-0001BI-Mt
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:02:31 -0500
Received: from aserp2130.oracle.com ([141.146.126.79]:52684)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9Ln-0008Fq-RJ
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:02:31 -0500
Received: from pps.filterd (aserp2130.oracle.com [127.0.0.1])
 by aserp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122Hx8e6041314
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:02:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=S81N90OiQoNQ/4sXNOwd+Do/X5NIouefQ2suc0px3KI=;
 b=x0BkESYKorHm2BTJ+6Ybhxx+Z+MPfG/29X2ufF9ezonEMWy/0GWCS69t++nD68DiJAvL
 ur+PCBo5iZWMORU+tES0LYlc2NYpa1WwwXDKird/TjCGFo/TKMBBcFkw01tNvOkDZsWd
 aGXQ7xbAfxc3CZ1Qg7VAsv/fx2crjO9XS9sBg029deTKHGlUJGtMQhm/CTrUTRadhPeE
 +Ydm+FmK6iX5OchigNVgAuQSIld4t/UxwJuGtAQEDdq0yUciVMgVIdes7qxcNh5FRhXp
 xagg5vzrz9/V4Ks/FUBOcOQY2iajIo0+vioqYffLszjcov0qwFqrvqBdyDzaSYLgdZlU og== 
Received: from aserp3030.oracle.com (aserp3030.oracle.com [141.146.126.71])
 by aserp2130.oracle.com with ESMTP id 36ybkb8qts-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:02:26 +0000
Received: from pps.filterd (aserp3030.oracle.com [127.0.0.1])
 by aserp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I14lL135306
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:02:25 GMT
Received: from nam02-cy1-obe.outbound.protection.outlook.com
 (mail-cys01nam02lp2053.outbound.protection.outlook.com [104.47.37.53])
 by aserp3030.oracle.com with ESMTP id 36yynpgmd4-2
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:02:25 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=CrkIXhT+nDIxPMM2qO+qM6AMitAru5fDldsjW2vRfMIuPOooVnAp5U3Of7kckCdwvqqHsuUwucVilWr13ySFsQSoDxiWxRuNXkzSLcc41HwepYOuu8V5JOsiqjGansiVAq+vDVDuppNnraHiNxTjXIphz6LFGD5BFA6mxr3eSOq3Eozn4FEqGQCOrRACfyiyqW0yzb0a06w7SpZ5ixEJ64H60r5Sgkgq1jOiYkV858raS5mUOS8UekcF6q9oP60fZ28V8uIBk/pR8hCiWSmAlu5b+sCr/unpI44tt20KMD4Z925jyYsmECg/DnEG5CtOIXpJutdO2/Qe3DxaM42gcw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=S81N90OiQoNQ/4sXNOwd+Do/X5NIouefQ2suc0px3KI=;
 b=BnmgArHeks9lC7bNTmFobi31f0/hcgFiq9enw0WYpyMQm+wG2fxJnKxmYa8EvDas+4xYj72zlh7ekemzXIKOeE4W6Xdr39x0x+Wx4aklg68uMB5xoSmCPQUFZpqgCwJggAQYj+evlSLf51b06OCuyt4MgjJhdlQAqXgxKdy6SqfWPalj9AjRhthdlNvszMxHqFaFUQd+xlk51va/+vTvufRG5hQFgcdKdkwuGn+q1/WBGAJvHBV49W7CANY5myBZNDfmM8cCCV4pzOYojHmKuMlM5cBMBGn7AHEAI918vfswL6F3CPVv5aZBbJ7yEidl3w0X3m6oHgCloq5oOeMbwg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=S81N90OiQoNQ/4sXNOwd+Do/X5NIouefQ2suc0px3KI=;
 b=zx5j6lXeLpxEgGfwcqn4Y9IgQ19IR1LTZHzAjLbOrsrD+Oo7rOpy+jp/ryww2DDxYmGObODiPIyOu2szBcG6LNiwzuJRnSi26o6eXR2BYjS19HOJvPlAnO9PzOBiv1+nG9sVSjf2frCNPp4GvLX59opQqbAV18VM/loNhZTtnUk=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN6PR1001MB2387.namprd10.prod.outlook.com
 (2603:10b6:405:31::30) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.19; Tue, 2 Mar
 2021 18:02:23 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:02:23 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 002/117] efi: Move the shim_lock verifier to the GRUB
 core
Date: Tue,  2 Mar 2021 19:00:09 +0100
Message-Id: <20210302180204.23887-2-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:02:22 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 72978e6c-bf33-46c9-da10-08d8dda55451
X-MS-TrafficTypeDiagnostic: BN6PR1001MB2387:
X-MS-Exchange-MinimumUrlDomainAge: gnu.org#9230
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN6PR1001MB2387FF8C3B5985B3826ECA9AE3999@BN6PR1001MB2387.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:4502;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: ufQd30Ta/RLV4BCpxRAhxpjen5l9/KxWj/1jPKfAp289U88zLVk6N6ahS4Tf0fZcJBJrzEetBIzu5Ls2ipP6L5su04BJER7dboJhNJlNG5usVmK2va40vysPmK/QepYEo0A/S2HZ/D9kzTa2+GaLPRmal4QGUcBlPBUkbBiMsujbD7tHEnPMXXE8AbraFprjGS20S+YQncFaXu6nS8wxJOIaqmwOZIyBfTXoyff9otLZjxrP3dZNqJ4PhZGY4piTs/Uq+reAZU9YxwstHL100ZpUDdQf4tzu/4tm3DnlEihgNk5ew97zaUl7zzsvGhsTtm7xlRLOJKuYvCd+idU2S/At4dLU6BIF+yBXR38laULG9THhGZlUnsSnvJ8IkPEjMx9OuGxA4hI7O/Qc0bc9IzBmmE5nZzBE3sXQo85jsVQmDJrqVz0+KtTp5SWrw8inns2TvVALI5qU6+Y+a5x0qLVs7VJSfMnoZ/AsUmCCCieNH9Ac+tQnNY5FgW4RB0rx21QxwbkfHoZEab3JCZE0eVUW3HLQJDjerBT7gXDeyxRs8LlSWvg+qWudz80HSUmfVMHxLxOUT+hkR0kKEdBdLje1+Qw6YyN+wad2gWkeAwrOqcEuftdd4XLQlcpFhya7HG+zrF6sQEYgMG/dS8lwMw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(366004)(396003)(376002)(39860400002)(136003)(346002)(66946007)(83380400001)(478600001)(6512007)(44832011)(66556008)(66476007)(8936002)(16526019)(6666004)(8676002)(2616005)(86362001)(316002)(26005)(186003)(956004)(30864003)(6506007)(6916009)(6486002)(52116002)(5660300002)(36756003)(2906002)(15650500001)(1076003)(2004002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?t0hlA72UNkx+LNiCwL/43zLQVzkFI8k7U4YLILKmInJsVNcP/inEqfBGeBja?=
 =?us-ascii?Q?PR6BpQDIha0RoN//+pj+ZThW47+RREjlQxE0DTo2LXlOUBoNkI1IEGCdKqOe?=
 =?us-ascii?Q?pGFrXM1+NZx6AOJUQ1C+O0CC9RIiBeQVtCMDIzlts0zWYvxrVZu2Giqf/emT?=
 =?us-ascii?Q?hMmk9wza4paCp6tBA0LN3U3XcEvbUt+T0R2p+crmWTeNe8n5BdZqPH1PyYt4?=
 =?us-ascii?Q?QWTTaODwU8f1fEdm+Fo3CaeofCaDovBXWBqqmqGdIZdE29/j0DZ/QL1W78tm?=
 =?us-ascii?Q?3bZ1wJTDfV7IulY7XBoZmm1tTaZo7oN03SfVL6C5ECLp4ehBRf6lEgkAddfj?=
 =?us-ascii?Q?hg5emOfklBuIqVm4vNoLFEA3xle1fAxLm6LhiNBYMGB99NMj18YtVOqvdVo8?=
 =?us-ascii?Q?7XBP5BnsjQFbalezPETKKXgbBOiM2/jiPzbMHKwkVwew+4/PEb6S+hsUnlBH?=
 =?us-ascii?Q?p46qb6iwL9niA79mPzMZpOb+xf4Sry8HvtP7DrfWA7vqjHMpX1Yv57TYUt66?=
 =?us-ascii?Q?+GHq5DQ0qD6Gj3kPVx+gPfPKXSGQpgt/aetZZyDuHsYX7ibfXNP2Js8s1vAH?=
 =?us-ascii?Q?sVak7XLwC3lLp+HGB1d1LUqrxY9mkzERuvOZKQhZDJWRNzXtj0lBwCWpPcW1?=
 =?us-ascii?Q?uDRPbL7WoPw8LxBVKL1fI/36LMFPNzLq7m4Qw5Lextgv5/g19Jd54kK2e6GU?=
 =?us-ascii?Q?uicQfTVyISb/kuUWGFsaajRFGxcinrtgJR/D7KFF9nS3w3jiXbKn5zxPv5m4?=
 =?us-ascii?Q?Aa33jTR0G5wdqxBvQ1qH7AbyGGtCfhEic1ncIucXzKEn4rvwCMXAbcxomGmF?=
 =?us-ascii?Q?7GgPrArsbogw+OpR3vmXog4e8QXOGL5UNQcQQIR0UD+AF2x5LRGsUVcH/q8W?=
 =?us-ascii?Q?Hq2OB93t42FYSaq6/FYnkKgN36SCRK4mfrmOzeIgzD6SefzASnlZBjOa+TkC?=
 =?us-ascii?Q?qdJJFbL3FWyB9OUZIU+B/A6ZZFxq4nYoUjJyrnF9XsO9u70SB5c5eDHikpTL?=
 =?us-ascii?Q?6SebtWsHiQDWf6UrmaxRel6BMDY+xLtmc4dBggjkmMimdQGAAwGmbH+vuZYj?=
 =?us-ascii?Q?5mcWhi0nymNpLP+727KZ5l2kvz6bm61vtufOXTtWd2t0d+cifhmzNAyXvdKx?=
 =?us-ascii?Q?ThcIcnNLgMPeR/2vpXLEngtaz/ph5xcrl5oxB0dQ189Kf1qTgc6GIb44O92G?=
 =?us-ascii?Q?yrtltE58OJUsDOCo7jLd1V1cRAtsZP1ieI1usvJJjXMbrA4uGf3KRvm/P2CT?=
 =?us-ascii?Q?k18EVV5wJdto72yh2B/0ArtO49tSHM1i1LasRPpESge6LkrhutOqxHa4NBHw?=
 =?us-ascii?Q?WvTfvd8kbsSWxAvfKqF55+ds?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 72978e6c-bf33-46c9-da10-08d8dda55451
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:02:23.2524 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sgzGDEWe/2ve4EozM7NlV0dgfG8ovn/VPnyLSGbo15VHAwDI/CBLjLgTYYdUlk2Q4xWzMooCXqc2g8JfUVP8dQ==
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
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 impostorscore=0
 suspectscore=0 phishscore=0 bulkscore=0 mlxscore=0 lowpriorityscore=0
 clxscore=1015 mlxlogscore=999 adultscore=0 malwarescore=0
 priorityscore=1501 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2009150000 definitions=main-2103020140
Received-SPF: pass client-ip=141.146.126.79;
 envelope-from=daniel.kiper@oracle.com; helo=aserp2130.oracle.com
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
X-List-Received-Date: Tue, 02 Mar 2021 18:02:32 -0000

From: Marco A Benatto <mbenatto@redhat.com>

Move the shim_lock verifier from its own module into the core image. The
Secure Boot lockdown mechanism has the intent to prevent the load of any
unsigned code or binary when Secure Boot is enabled.

The reason is that GRUB must be able to prevent executing untrusted code
if UEFI Secure Boot is enabled, without depending on external modules.

Signed-off-by: Marco A Benatto <mbenatto@redhat.com>
Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 docs/grub.texi                     |   9 +--
 grub-core/Makefile.core.def        |   6 --
 grub-core/commands/efi/shim_lock.c | 133 -------------------------------------
 grub-core/kern/efi/init.c          |   4 ++
 grub-core/kern/efi/sb.c            | 105 +++++++++++++++++++++++++++++
 include/grub/efi/sb.h              |   3 +
 6 files changed, 117 insertions(+), 143 deletions(-)
 delete mode 100644 grub-core/commands/efi/shim_lock.c

diff --git a/docs/grub.texi b/docs/grub.texi
index eeac9b2ce..e3de2a4dc 100644
--- a/docs/grub.texi
+++ b/docs/grub.texi
@@ -5910,15 +5910,16 @@ secure boot chain.
 @section UEFI secure boot and shim support
 
 The GRUB, except the @command{chainloader} command, works with the UEFI secure
-boot and the shim. This functionality is provided by the shim_lock module. It
-is recommend to build in this and other required modules into the @file{core.img}.
+boot and the shim. This functionality is provided by the shim_lock verifier. It
+is built into the @file{core.img} and is registered if the UEFI secure boot is
+enabled.
+
 All modules not stored in the @file{core.img} and the ACPI tables for the
 @command{acpi} command have to be signed, e.g. using PGP. Additionally, the
 @command{iorw}, the @command{memrw} and the @command{wrmsr} commands are
 prohibited if the UEFI secure boot is enabled. This is done due to
 security reasons. All above mentioned requirements are enforced by the
-shim_lock module. And itself it is a persistent module which means that
-it cannot be unloaded if it was loaded into the memory.
+shim_lock verifier logic.
 
 @node Measured Boot
 @section Measuring boot components
diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
index 0cecc3875..2b98fe1fc 100644
--- a/grub-core/Makefile.core.def
+++ b/grub-core/Makefile.core.def
@@ -945,12 +945,6 @@ module = {
 };
 
 module = {
-  name = shim_lock;
-  common = commands/efi/shim_lock.c;
-  enable = efi;
-};
-
-module = {
   name = hdparm;
   common = commands/hdparm.c;
   enable = pci;
diff --git a/grub-core/commands/efi/shim_lock.c b/grub-core/commands/efi/shim_lock.c
deleted file mode 100644
index f7f3109d6..000000000
--- a/grub-core/commands/efi/shim_lock.c
+++ /dev/null
@@ -1,133 +0,0 @@
-/*
- *  GRUB  --  GRand Unified Bootloader
- *  Copyright (C) 2017  Free Software Foundation, Inc.
- *
- *  GRUB is free software: you can redistribute it and/or modify
- *  it under the terms of the GNU General Public License as published by
- *  the Free Software Foundation, either version 3 of the License, or
- *  (at your option) any later version.
- *
- *  GRUB is distributed in the hope that it will be useful,
- *  but WITHOUT ANY WARRANTY; without even the implied warranty of
- *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
- *  GNU General Public License for more details.
- *
- *  You should have received a copy of the GNU General Public License
- *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
- *
- *  EFI shim lock verifier.
- */
-
-#include <grub/dl.h>
-#include <grub/efi/efi.h>
-#include <grub/efi/sb.h>
-#include <grub/err.h>
-#include <grub/file.h>
-#include <grub/misc.h>
-#include <grub/verify.h>
-
-GRUB_MOD_LICENSE ("GPLv3+");
-
-static grub_efi_guid_t shim_lock_guid = GRUB_EFI_SHIM_LOCK_GUID;
-
-/* List of modules which cannot be loaded if UEFI secure boot mode is enabled. */
-static const char * const disabled_mods[] = {"iorw", "memrw", "wrmsr", NULL};
-
-static grub_err_t
-shim_lock_init (grub_file_t io, enum grub_file_type type,
-		void **context __attribute__ ((unused)),
-		enum grub_verify_flags *flags)
-{
-  const char *b, *e;
-  int i;
-
-  *flags = GRUB_VERIFY_FLAGS_SKIP_VERIFICATION;
-
-  switch (type & GRUB_FILE_TYPE_MASK)
-    {
-    case GRUB_FILE_TYPE_GRUB_MODULE:
-      /* Establish GRUB module name. */
-      b = grub_strrchr (io->name, '/');
-      e = grub_strrchr (io->name, '.');
-
-      b = b ? (b + 1) : io->name;
-      e = e ? e : io->name + grub_strlen (io->name);
-      e = (e > b) ? e : io->name + grub_strlen (io->name);
-
-      for (i = 0; disabled_mods[i]; i++)
-	if (!grub_strncmp (b, disabled_mods[i], grub_strlen (b) - grub_strlen (e)))
-	  {
-	    grub_error (GRUB_ERR_ACCESS_DENIED,
-			N_("module cannot be loaded in UEFI secure boot mode: %s"),
-			io->name);
-	    return GRUB_ERR_ACCESS_DENIED;
-	  }
-
-      /* Fall through. */
-
-    case GRUB_FILE_TYPE_ACPI_TABLE:
-    case GRUB_FILE_TYPE_DEVICE_TREE_IMAGE:
-      *flags = GRUB_VERIFY_FLAGS_DEFER_AUTH;
-
-      return GRUB_ERR_NONE;
-
-    case GRUB_FILE_TYPE_LINUX_KERNEL:
-    case GRUB_FILE_TYPE_MULTIBOOT_KERNEL:
-    case GRUB_FILE_TYPE_BSD_KERNEL:
-    case GRUB_FILE_TYPE_XNU_KERNEL:
-    case GRUB_FILE_TYPE_PLAN9_KERNEL:
-      for (i = 0; disabled_mods[i]; i++)
-	if (grub_dl_get (disabled_mods[i]))
-	  {
-	    grub_error (GRUB_ERR_ACCESS_DENIED,
-			N_("cannot boot due to dangerous module in memory: %s"),
-			disabled_mods[i]);
-	    return GRUB_ERR_ACCESS_DENIED;
-	  }
-
-      *flags = GRUB_VERIFY_FLAGS_SINGLE_CHUNK;
-
-      /* Fall through. */
-
-    default:
-      return GRUB_ERR_NONE;
-    }
-}
-
-static grub_err_t
-shim_lock_write (void *context __attribute__ ((unused)), void *buf, grub_size_t size)
-{
-  grub_efi_shim_lock_protocol_t *sl = grub_efi_locate_protocol (&shim_lock_guid, 0);
-
-  if (sl == NULL)
-    return grub_error (GRUB_ERR_ACCESS_DENIED, N_("shim_lock protocol not found"));
-
-  if (sl->verify (buf, size) != GRUB_EFI_SUCCESS)
-    return grub_error (GRUB_ERR_BAD_SIGNATURE, N_("bad shim signature"));
-
-  return GRUB_ERR_NONE;
-}
-
-struct grub_file_verifier shim_lock =
-  {
-    .name = "shim_lock",
-    .init = shim_lock_init,
-    .write = shim_lock_write
-  };
-
-GRUB_MOD_INIT(shim_lock)
-{
-  grub_efi_shim_lock_protocol_t *sl = grub_efi_locate_protocol (&shim_lock_guid, 0);
-
-  if (sl == NULL || grub_efi_get_secureboot () != GRUB_EFI_SECUREBOOT_MODE_ENABLED)
-    return;
-
-  grub_verifier_register (&shim_lock);
-
-  grub_dl_set_persistent (mod);
-}
-
-GRUB_MOD_FINI(shim_lock)
-{
-  grub_verifier_unregister (&shim_lock);
-}
diff --git a/grub-core/kern/efi/init.c b/grub-core/kern/efi/init.c
index 2c31847bf..b683bec5a 100644
--- a/grub-core/kern/efi/init.c
+++ b/grub-core/kern/efi/init.c
@@ -20,6 +20,7 @@
 #include <grub/efi/efi.h>
 #include <grub/efi/console.h>
 #include <grub/efi/disk.h>
+#include <grub/efi/sb.h>
 #include <grub/term.h>
 #include <grub/misc.h>
 #include <grub/env.h>
@@ -39,6 +40,9 @@ grub_efi_init (void)
   /* Initialize the memory management system.  */
   grub_efi_mm_init ();
 
+  /* Register the shim_lock verifier if UEFI Secure Boot is enabled. */
+  grub_shim_lock_verifier_setup ();
+
   efi_call_4 (grub_efi_system_table->boot_services->set_watchdog_timer,
 	      0, 0, 0, NULL);
 
diff --git a/grub-core/kern/efi/sb.c b/grub-core/kern/efi/sb.c
index 19658d962..8bd5e936d 100644
--- a/grub-core/kern/efi/sb.c
+++ b/grub-core/kern/efi/sb.c
@@ -22,9 +22,16 @@
 #include <grub/efi/pe32.h>
 #include <grub/efi/sb.h>
 #include <grub/err.h>
+#include <grub/file.h>
 #include <grub/i386/linux.h>
 #include <grub/mm.h>
 #include <grub/types.h>
+#include <grub/verify.h>
+
+static grub_efi_guid_t shim_lock_guid = GRUB_EFI_SHIM_LOCK_GUID;
+
+/* List of modules which cannot be loaded if UEFI secure boot mode is enabled. */
+static const char * const disabled_mods[] = {"iorw", "memrw", "wrmsr", NULL};
 
 /*
  * Determine whether we're in secure boot mode.
@@ -107,3 +114,101 @@ grub_efi_get_secureboot (void)
 
   return secureboot;
 }
+
+static grub_err_t
+shim_lock_verifier_init (grub_file_t io __attribute__ ((unused)),
+			 enum grub_file_type type,
+			 void **context __attribute__ ((unused)),
+			 enum grub_verify_flags *flags)
+{
+  const char *b, *e;
+  int i;
+
+  *flags = GRUB_VERIFY_FLAGS_SKIP_VERIFICATION;
+
+  switch (type & GRUB_FILE_TYPE_MASK)
+    {
+    case GRUB_FILE_TYPE_GRUB_MODULE:
+      /* Establish GRUB module name. */
+      b = grub_strrchr (io->name, '/');
+      e = grub_strrchr (io->name, '.');
+
+      b = b ? (b + 1) : io->name;
+      e = e ? e : io->name + grub_strlen (io->name);
+      e = (e > b) ? e : io->name + grub_strlen (io->name);
+
+      for (i = 0; disabled_mods[i]; i++)
+	if (!grub_strncmp (b, disabled_mods[i], grub_strlen (b) - grub_strlen (e)))
+	  {
+	    grub_error (GRUB_ERR_ACCESS_DENIED,
+			N_("module cannot be loaded in UEFI secure boot mode: %s"),
+			io->name);
+	    return GRUB_ERR_ACCESS_DENIED;
+	  }
+
+      /* Fall through. */
+
+    case GRUB_FILE_TYPE_ACPI_TABLE:
+    case GRUB_FILE_TYPE_DEVICE_TREE_IMAGE:
+      *flags = GRUB_VERIFY_FLAGS_DEFER_AUTH;
+
+      return GRUB_ERR_NONE;
+
+    case GRUB_FILE_TYPE_LINUX_KERNEL:
+    case GRUB_FILE_TYPE_MULTIBOOT_KERNEL:
+    case GRUB_FILE_TYPE_BSD_KERNEL:
+    case GRUB_FILE_TYPE_XNU_KERNEL:
+    case GRUB_FILE_TYPE_PLAN9_KERNEL:
+      for (i = 0; disabled_mods[i]; i++)
+	if (grub_dl_get (disabled_mods[i]))
+	  {
+	    grub_error (GRUB_ERR_ACCESS_DENIED,
+			N_("cannot boot due to dangerous module in memory: %s"),
+			disabled_mods[i]);
+	    return GRUB_ERR_ACCESS_DENIED;
+	  }
+
+      *flags = GRUB_VERIFY_FLAGS_SINGLE_CHUNK;
+
+      /* Fall through. */
+
+    default:
+      return GRUB_ERR_NONE;
+    }
+}
+
+static grub_err_t
+shim_lock_verifier_write (void *context __attribute__ ((unused)), void *buf, grub_size_t size)
+{
+  grub_efi_shim_lock_protocol_t *sl = grub_efi_locate_protocol (&shim_lock_guid, 0);
+
+  if (!sl)
+    return grub_error (GRUB_ERR_ACCESS_DENIED, N_("shim_lock protocol not found"));
+
+  if (sl->verify (buf, size) != GRUB_EFI_SUCCESS)
+    return grub_error (GRUB_ERR_BAD_SIGNATURE, N_("bad shim signature"));
+
+  return GRUB_ERR_NONE;
+}
+
+struct grub_file_verifier shim_lock_verifier =
+  {
+    .name = "shim_lock_verifier",
+    .init = shim_lock_verifier_init,
+    .write = shim_lock_verifier_write
+  };
+
+void
+grub_shim_lock_verifier_setup (void)
+{
+  grub_efi_shim_lock_protocol_t *sl =
+    grub_efi_locate_protocol (&shim_lock_guid, 0);
+
+  if (!sl)
+    return;
+
+  if (grub_efi_get_secureboot () != GRUB_EFI_SECUREBOOT_MODE_ENABLED)
+    return;
+
+  grub_verifier_register (&shim_lock_verifier);
+}
diff --git a/include/grub/efi/sb.h b/include/grub/efi/sb.h
index a33d985e3..30c4335bb 100644
--- a/include/grub/efi/sb.h
+++ b/include/grub/efi/sb.h
@@ -30,6 +30,9 @@
 #ifdef GRUB_MACHINE_EFI
 extern grub_uint8_t
 EXPORT_FUNC (grub_efi_get_secureboot) (void);
+
+extern void
+grub_shim_lock_verifier_setup (void);
 #else
 static inline grub_uint8_t
 grub_efi_get_secureboot (void)
-- 
2.11.0


