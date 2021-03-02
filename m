Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9Lx-0001QT-Ln
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:02:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:60796)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9Lw-0001NZ-96
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:02:36 -0500
Received: from userp2130.oracle.com ([156.151.31.86]:54780)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9Ls-0008Gw-Su
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:02:35 -0500
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
 by userp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I0D03181612
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:02:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=Wo6iyvM+og/t5/FhxMcJOvO76mMz7xMwHZjVNKFCV5M=;
 b=EF2skQyj6IReW32tEOwK30rfD2vpSAKwrioCxBz+HMS3MYW6t8Vc8ZDqeRUiO3HMzv5X
 vOFO2z9hR2metaodAveYkGBN8zbzbgKVzuEuFEHez/3QSw70cg6HAWiwdA81COZdYnjy
 NBozM4uiLFMPtMLl+aQTZSu5Bsx8RxlGOmru/mH0WE42bvNNA6stjCEO6mjx+onjZACk
 eYoPL/1yC8R/Ul0OecvpSsS4bCW8+u//iaJEEZYJhQ2pXzy/6mAPCTnTaFcMnIbvfiez
 D0evtBiEtB6uYl7XD9FAFHu6PbgUjEVLJja+HUfDepjB3DLd26OyzHjT0etsTqICNjxM iA== 
Received: from aserp3030.oracle.com (aserp3030.oracle.com [141.146.126.71])
 by userp2130.oracle.com with ESMTP id 371hhc21hw-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:02:31 +0000
Received: from pps.filterd (aserp3030.oracle.com [127.0.0.1])
 by aserp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I13xE135258
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:02:30 GMT
Received: from nam12-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam12lp2043.outbound.protection.outlook.com [104.47.66.43])
 by aserp3030.oracle.com with ESMTP id 36yynpgmg6-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:02:30 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=YUpxDUUK6qraEjBnw860CyTeuLBk3ZAuIlZly3F9QTCLmWlJE6CIRfHRDyveVI+rUNMZ3TKpbKhdfLvUPhAw4Tb/2Vn/lFodVh5lZV0tugx13XiHN5Sx1F4oZlBLywzvfTZiS0yKxLtwqt+YkK7H6mOAxZvxbJhZ0HFdoPTWvCWrPMvQcABsHPyIE8sNNPH3rXqlCkCe5O8QN0HWCux08lgPxTyqwOv8OmW9qy0dCgw7FLfOIbb5RpUOPgJbu0RN05cL/pL06yMKFUVxcycYdjH6J6BXDxr2PHQ3Ulxn0LKEvqFRnyykihM06Sie9ACOuMpOwmHGHPq9qB9w+1Q6bg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Wo6iyvM+og/t5/FhxMcJOvO76mMz7xMwHZjVNKFCV5M=;
 b=jtKDJk0bA5ouT6teD1ZtR0o88Luanzt5se/ONJGVmrpYxRJoUG2dkwMJIM6FlfLxV1NXnQtXuOmurCLno7eP8oe9YKcUqf6Su79Oc52nw9PidzWkF7CX5tHnir9UXdEqru6Q/n4venI58wxXWqBUWoN49TLZjhqBijkedzDJ/oGooG6u9Qc+Svf+JvoelxRjmbXl0YQQN4X6t6+tmHrbSSiG+VFRH0MXaQ1vt0NWwNF5+OdfYTo3ktmzNlRhgNS6IISOZk7bJK44CcBkXy04KXlI1OVwEbUaOGwgWQgQPn4IIFHKf2DDD3QI637lvREq/FNNdLUdkm5iHLzDwMgfUg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Wo6iyvM+og/t5/FhxMcJOvO76mMz7xMwHZjVNKFCV5M=;
 b=pffSkGXGx9ppUHr7nce2slswBNAN1ZOlGbloEwkGzueaJSmLNi2/KAo6y3evkuDPawjV7ABH2vXWzdMUHNHB8zEn/MTpTWUmYVwFYwYF1LkrIVxy5AGPMfKqiWUNal02R421bdAlB1iHoyAJ9pSthOTo1EgfYFlS/it9TeSEOL0=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN7PR10MB2723.namprd10.prod.outlook.com
 (2603:10b6:406:c7::26) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.19; Tue, 2 Mar
 2021 18:02:28 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:02:28 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 006/117] efi: Use grub_is_lockdown() instead of
 hardcoding a disabled modules list
Date: Tue,  2 Mar 2021 19:00:13 +0100
Message-Id: <20210302180204.23887-6-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:02:26 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 86b95424-4c44-4235-73ea-08d8dda556c6
X-MS-TrafficTypeDiagnostic: BN7PR10MB2723:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN7PR10MB272323BF906EFBBB0F7B1D90E3999@BN7PR10MB2723.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:3044;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: tuRVLhDoXLWh3MGDwqWb+VTdn24Fs3hovMQGvHC9ZFQYBoWgvsMUxMEttIN8/uMRp+TmHjnywZOwY4VMtIYdcjrYWfBur/JiVs70vcU5jtMf1I7HkkgYvwpCGEJiu7aeesvHpdvVLD4Xe5lb5ZbABSrGE+kUQwvL4Op29WwfeeMgK0FqYuRXhnKDazXCOzNy1Ahpk30q7wmCvWAg6gdxc1jqRUtRMkeXbK2qmmscmW5iYHIRiS0o+UiaOyJK7L9mWFXvuzuaVuz1bguopOqcw+9E20bIVHC7QYkAI/EaaP3wkQ/lmhn2KkrFQzS2yZZUVs82+At6zIRgGGIyU42MX0qCaPjiVE9al68tDYH3NK4kMow20gU4A4AQZ2xz2lfsnB4+ploCQgEMCTNFZBQ3xBpBqkSg59UI/vh4ZzLdrdXYIJsLKgya7Z6IjQHJXaAfZHgiOMULvf6kqFZw5wYiY25eCo5aConpvct02m29eHp09ZK9uQlw4lsHy6Qq+tHXfxGKYnUfTyQQK2UTzIHBHg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(396003)(39860400002)(346002)(366004)(136003)(376002)(8936002)(66556008)(316002)(8676002)(66476007)(6506007)(15650500001)(66946007)(478600001)(6486002)(5660300002)(6666004)(86362001)(26005)(44832011)(2616005)(52116002)(186003)(1076003)(6512007)(956004)(2906002)(6916009)(36756003)(83380400001)(16526019);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?UYjbBwmiLZFlVH8OHlH/NXKaHzgJVCaiwUijM1B+qjxEucN6W+bjfGcovOzb?=
 =?us-ascii?Q?qX7OtlTeetBkfMIJIOmqonYc44Wd5SMRdaHX8VvQEl361spxYhjxapda3iNk?=
 =?us-ascii?Q?Pxl0Evc4dyYV1bums4+jfRNkwHnvHX/Vw+f9FdEow6+Oo5J74gzbwhjhhZRY?=
 =?us-ascii?Q?BpGPKcF/tsgrCD4uqB4Sb+uQ3Lu3y1rUYvXTP7TOIfFoSrTjXGCJKt436c1m?=
 =?us-ascii?Q?I2rHJ/BCtAFZUp6WhVRnK/ZxpY0+WXtuCuLcjIAfmQIczpLUN2HQfchioAyO?=
 =?us-ascii?Q?rSa927Wm5tRwYF+queppALdRdv7Q7PBVDW0ghjfFP/banpjbBzrdkxI9O4vJ?=
 =?us-ascii?Q?dM4YzUg/noSuaiihTggu3gSYKvpmcsS3JHZaqabII5lk2Tmgc/zZOrU74rWR?=
 =?us-ascii?Q?g/DaZFVSAToLdBFNZgXGAcbX2R+l42tFW2B0J24GNk/0vc6evBtpmnw4IPZq?=
 =?us-ascii?Q?n4oEgBy2u+1lQVMtgfd/sWPpxKwAmRGHPe+bGtEaL4T7sAFnQwxgqVv/2S5b?=
 =?us-ascii?Q?AgOeerri3OW3fUUoExjRE35mo2+PXKV9k8A/1efi6QscYQ7tPJ1JrEuRx83c?=
 =?us-ascii?Q?O0UeSWlrY2DGZCUXccCxduIzRtADXsCsZ3wKcOlbU57yYBTDLb8ixKQYvFqx?=
 =?us-ascii?Q?/wzFHjLJdZHC4BPC5oNIUxBrZYX/UhVyiguY9Mem5gipwGyxvX2OG2vz+oJH?=
 =?us-ascii?Q?QNasEZUbaVRqgYyEJXzDOUBprGCqziNNqaBGg87eO9hXOoy7956lEnEeCpDh?=
 =?us-ascii?Q?QI2AMawBBapZINmx4tdGPaNgYS+1P8thlmaY6H26Q2fRSw/A17pkU31yOCLL?=
 =?us-ascii?Q?+zZG8Pz+RQYynIa0gAMmeCz3dzSU5t/CraDPQELXe3642VMWzH4jIA8mo6kx?=
 =?us-ascii?Q?i+oQqiPmOMv1mnUrzMDPUYINv48GmCKJITSSs53njmaWq7BVO2u2AM9YE+3/?=
 =?us-ascii?Q?xz2Zv2nQxL2PKXhIbYO48G0efYDlXsr60B+QhUduPurMcIBfh+wmGACmMegp?=
 =?us-ascii?Q?xB/LnXQgoky1bdzNT/sOVuo9+h5x5w7fJDYmL5D9XIG5l5hmZ/HqG752HAy/?=
 =?us-ascii?Q?+b6KTLnJpWGKh8WNrM3Zd/PBRXcTnQQUdZOmx09h8s7gcCaXVTQw4NxhiWux?=
 =?us-ascii?Q?3CvIik25DeHJz/S9BfkKGjSYz405Ikd0khCyyKWzMGMGM/T/9BbzB9F/hosq?=
 =?us-ascii?Q?xuGV43Q18glZTCdgdyFxfJEo4MPvC4/Dms6Ly2xx0EZx+29MSiQ3jPWSo7Dn?=
 =?us-ascii?Q?18WKD907wttcjGfzAKgaBuC48LuqQfo5vwXBt/nZVyeWgyb/MZAEDtFNYGwb?=
 =?us-ascii?Q?05rI1vdkNeF+7jImbhiNUdk7?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 86b95424-4c44-4235-73ea-08d8dda556c6
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:02:28.0296 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tqlKFowYaFBBdkx7HAbBfBkVzvQO955xPF+WgNZ+u15Yk4fGFCzV5oNg6/+XkWujUyE5beI4lupZlwmuI4zEFg==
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
X-List-Received-Date: Tue, 02 Mar 2021 18:02:36 -0000

From: Javier Martinez Canillas <javierm@redhat.com>

Now the GRUB can check if it has been locked down and this can be used to
prevent executing commands that can be utilized to circumvent the UEFI
Secure Boot mechanisms. So, instead of hardcoding a list of modules that
have to be disabled, prevent the usage of commands that can be dangerous.

This not only allows the commands to be disabled on other platforms, but
also properly separate the concerns. Since the shim_lock verifier logic
should be only about preventing to run untrusted binaries and not about
defining these kind of policies.

Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 docs/grub.texi                  | 15 +++++++++------
 grub-core/commands/i386/wrmsr.c |  5 +++--
 grub-core/commands/iorw.c       | 19 ++++++++++---------
 grub-core/commands/memrw.c      | 19 ++++++++++---------
 grub-core/kern/efi/sb.c         | 41 -----------------------------------------
 5 files changed, 32 insertions(+), 67 deletions(-)

diff --git a/docs/grub.texi b/docs/grub.texi
index 4c980d356..c3e015d4f 100644
--- a/docs/grub.texi
+++ b/docs/grub.texi
@@ -5405,6 +5405,9 @@ only applies to the particular cpu/core/thread that runs the command.
 Also, if you specify a reserved or unimplemented MSR address, it will
 cause a general protection exception (which is not currently being handled)
 and the system will reboot.
+
+Note: The command is not allowed when lockdown is enforced (@pxref{Lockdown}).
+      This is done to prevent subverting various security mechanisms.
 @end deffn
 
 @node xen_hypervisor
@@ -5915,12 +5918,12 @@ boot and the shim. This functionality is provided by the shim_lock verifier. It
 is built into the @file{core.img} and is registered if the UEFI secure boot is
 enabled.
 
-All modules not stored in the @file{core.img} and the ACPI tables for the
-@command{acpi} command have to be signed, e.g. using PGP. Additionally, the
-@command{iorw}, the @command{memrw} and the @command{wrmsr} commands are
-prohibited if the UEFI secure boot is enabled. This is done due to
-security reasons. All above mentioned requirements are enforced by the
-shim_lock verifier logic.
+All GRUB modules not stored in the @file{core.img}, OS kernels, ACPI tables,
+Device Trees, etc. have to be signed, e.g, using PGP. Additionally, the commands
+that can be used to subvert the UEFI secure boot mechanism, such as @command{iorw}
+and @command{memrw} will not be available when the UEFI secure boot is enabled.
+This is done for security reasons and are enforced by the GRUB Lockdown mechanism
+(@pxref{Lockdown}).
 
 @node Measured Boot
 @section Measuring boot components
diff --git a/grub-core/commands/i386/wrmsr.c b/grub-core/commands/i386/wrmsr.c
index fa76f5aed..1b143b888 100644
--- a/grub-core/commands/i386/wrmsr.c
+++ b/grub-core/commands/i386/wrmsr.c
@@ -24,6 +24,7 @@
 #include <grub/env.h>
 #include <grub/command.h>
 #include <grub/extcmd.h>
+#include <grub/lockdown.h>
 #include <grub/i18n.h>
 #include <grub/i386/cpuid.h>
 #include <grub/i386/wrmsr.h>
@@ -83,8 +84,8 @@ grub_cmd_msr_write (grub_command_t cmd __attribute__ ((unused)), int argc, char
 
 GRUB_MOD_INIT(wrmsr)
 {
-  cmd_write = grub_register_command ("wrmsr", grub_cmd_msr_write, N_("ADDR VALUE"),
-				     N_("Write a value to a CPU model specific register."));
+  cmd_write = grub_register_command_lockdown ("wrmsr", grub_cmd_msr_write, N_("ADDR VALUE"),
+                                              N_("Write a value to a CPU model specific register."));
 }
 
 GRUB_MOD_FINI(wrmsr)
diff --git a/grub-core/commands/iorw.c b/grub-core/commands/iorw.c
index a0c164e54..584baec8f 100644
--- a/grub-core/commands/iorw.c
+++ b/grub-core/commands/iorw.c
@@ -23,6 +23,7 @@
 #include <grub/env.h>
 #include <grub/cpu/io.h>
 #include <grub/i18n.h>
+#include <grub/lockdown.h>
 
 GRUB_MOD_LICENSE ("GPLv3+");
 
@@ -131,17 +132,17 @@ GRUB_MOD_INIT(memrw)
 			  N_("PORT"), N_("Read 32-bit value from PORT."),
 			  options);
   cmd_write_byte =
-    grub_register_command ("outb", grub_cmd_write,
-			   N_("PORT VALUE [MASK]"),
-			   N_("Write 8-bit VALUE to PORT."));
+    grub_register_command_lockdown ("outb", grub_cmd_write,
+                                    N_("PORT VALUE [MASK]"),
+                                    N_("Write 8-bit VALUE to PORT."));
   cmd_write_word =
-    grub_register_command ("outw", grub_cmd_write,
-			   N_("PORT VALUE [MASK]"),
-			   N_("Write 16-bit VALUE to PORT."));
+    grub_register_command_lockdown ("outw", grub_cmd_write,
+                                    N_("PORT VALUE [MASK]"),
+                                    N_("Write 16-bit VALUE to PORT."));
   cmd_write_dword =
-    grub_register_command ("outl", grub_cmd_write,
-			   N_("ADDR VALUE [MASK]"),
-			   N_("Write 32-bit VALUE to PORT."));
+    grub_register_command_lockdown ("outl", grub_cmd_write,
+                                    N_("ADDR VALUE [MASK]"),
+                                    N_("Write 32-bit VALUE to PORT."));
 }
 
 GRUB_MOD_FINI(memrw)
diff --git a/grub-core/commands/memrw.c b/grub-core/commands/memrw.c
index 98769eadb..d401a6db0 100644
--- a/grub-core/commands/memrw.c
+++ b/grub-core/commands/memrw.c
@@ -22,6 +22,7 @@
 #include <grub/extcmd.h>
 #include <grub/env.h>
 #include <grub/i18n.h>
+#include <grub/lockdown.h>
 
 GRUB_MOD_LICENSE ("GPLv3+");
 
@@ -133,17 +134,17 @@ GRUB_MOD_INIT(memrw)
 			  N_("ADDR"), N_("Read 32-bit value from ADDR."),
 			  options);
   cmd_write_byte =
-    grub_register_command ("write_byte", grub_cmd_write,
-			   N_("ADDR VALUE [MASK]"),
-			   N_("Write 8-bit VALUE to ADDR."));
+    grub_register_command_lockdown ("write_byte", grub_cmd_write,
+                                    N_("ADDR VALUE [MASK]"),
+                                    N_("Write 8-bit VALUE to ADDR."));
   cmd_write_word =
-    grub_register_command ("write_word", grub_cmd_write,
-			   N_("ADDR VALUE [MASK]"),
-			   N_("Write 16-bit VALUE to ADDR."));
+    grub_register_command_lockdown ("write_word", grub_cmd_write,
+                                    N_("ADDR VALUE [MASK]"),
+                                    N_("Write 16-bit VALUE to ADDR."));
   cmd_write_dword =
-    grub_register_command ("write_dword", grub_cmd_write,
-			   N_("ADDR VALUE [MASK]"),
-			   N_("Write 32-bit VALUE to ADDR."));
+    grub_register_command_lockdown ("write_dword", grub_cmd_write,
+                                    N_("ADDR VALUE [MASK]"),
+                                    N_("Write 32-bit VALUE to ADDR."));
 }
 
 GRUB_MOD_FINI(memrw)
diff --git a/grub-core/kern/efi/sb.c b/grub-core/kern/efi/sb.c
index 8bd5e936d..5d7210a82 100644
--- a/grub-core/kern/efi/sb.c
+++ b/grub-core/kern/efi/sb.c
@@ -30,9 +30,6 @@
 
 static grub_efi_guid_t shim_lock_guid = GRUB_EFI_SHIM_LOCK_GUID;
 
-/* List of modules which cannot be loaded if UEFI secure boot mode is enabled. */
-static const char * const disabled_mods[] = {"iorw", "memrw", "wrmsr", NULL};
-
 /*
  * Determine whether we're in secure boot mode.
  *
@@ -121,53 +118,15 @@ shim_lock_verifier_init (grub_file_t io __attribute__ ((unused)),
 			 void **context __attribute__ ((unused)),
 			 enum grub_verify_flags *flags)
 {
-  const char *b, *e;
-  int i;
-
   *flags = GRUB_VERIFY_FLAGS_SKIP_VERIFICATION;
 
   switch (type & GRUB_FILE_TYPE_MASK)
     {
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
     case GRUB_FILE_TYPE_LINUX_KERNEL:
     case GRUB_FILE_TYPE_MULTIBOOT_KERNEL:
     case GRUB_FILE_TYPE_BSD_KERNEL:
     case GRUB_FILE_TYPE_XNU_KERNEL:
     case GRUB_FILE_TYPE_PLAN9_KERNEL:
-      for (i = 0; disabled_mods[i]; i++)
-	if (grub_dl_get (disabled_mods[i]))
-	  {
-	    grub_error (GRUB_ERR_ACCESS_DENIED,
-			N_("cannot boot due to dangerous module in memory: %s"),
-			disabled_mods[i]);
-	    return GRUB_ERR_ACCESS_DENIED;
-	  }
-
       *flags = GRUB_VERIFY_FLAGS_SINGLE_CHUNK;
 
       /* Fall through. */
-- 
2.11.0


