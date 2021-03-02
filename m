Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9Ly-0001Sp-Jm
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:02:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:60790)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9Lv-0001Lk-IA
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:02:35 -0500
Received: from aserp2120.oracle.com ([141.146.126.78]:45986)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9Lt-0008H8-L1
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:02:35 -0500
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
 by aserp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I0c2R102245
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:02:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=vM82oRKSvoTbiAmwW6FOuAAbsfgXBNfh7vtFp/uFQH8=;
 b=CXABKwUfiz569o3/kyIkiLbZNkclOyvM1xWehe34eRMAFUqMXLTCyDN6UeXnYU5az5AL
 rzlU3WyvOnEkxhuMRnzxjY+GQoNwYhceip737yvSVgrmusoNgEuJoH9eSx3SXwDb4X/k
 oKhrYLAVX26Mm1krRHmV6ZK8k99y5bw4cTumOiHmDgpCiLGyOH2fr6T5dJhAcD8DioHE
 IAx4kZcbx232zy+NteJ82aCy1QVmn2FSl6LiwFedNZxdDiLNGgiOGXYKQiX8CJpnZUEF
 Lry38sezfJFDqzIoT/AjUe7dIEaf+CfVMHukrQ6W4tiCZDtVIBZ3oCug2u2O8up/Ga/P 1A== 
Received: from aserp3030.oracle.com (aserp3030.oracle.com [141.146.126.71])
 by aserp2120.oracle.com with ESMTP id 36ye1m8kf2-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:02:32 +0000
Received: from pps.filterd (aserp3030.oracle.com [127.0.0.1])
 by aserp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I13xG135258
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:02:32 GMT
Received: from nam12-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam12lp2043.outbound.protection.outlook.com [104.47.66.43])
 by aserp3030.oracle.com with ESMTP id 36yynpgmg6-3
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:02:32 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=W7kbJOUEyhiGfVEJiVdJe3LjikSM5l66Dd1AmxPMzuqDY1xH2gNCyQh/olCz48UNufT5IbQxFGLr+b4rsKZXell+E4u++MBctPGBOwLElR66KksSd6n5SK5lOheExflKVmobnk2G9iddHdL17Du0ZZk1omwIGSWPO8gHPsKCuYJ6WwIiZxc6lCk76m7KB0h4808z0zj3ccFiBL1y+/8MsusPsW4WaI3WkW7MeqKLjSNr+JKr4mtRgjhyw1iSNWtOfgs7dU4iqemEKD+7UctmtGkUJyPkD1QjJDyebTU0EbgACGLm4bFtjHc2lF44ji1UpAA+6RFAs8Dohy8yfLuOjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vM82oRKSvoTbiAmwW6FOuAAbsfgXBNfh7vtFp/uFQH8=;
 b=NVYPb3rUgSHffgL2OUna0DEyIP7Vikf59GX9uiQhXJfxMuE+vi4pak8BeTEjafeldUNdeXOSlCbpDOqjiwJmkNoYFs/Nbyq0DKLz9EjuEKendagKruyW6pld7z6xNVACksAh+lspQrtDqWixGIQ58V0bh9KMQ/bHa787fU1qu9Jysim+/20aaJ6076jCM6DteAur+ocXFgazghvNqWDTdosqxYnxHvIjcjg20lC/c6MBrodEPTfxjOQq9qXzWTikgqAwnRX0A6P2rP69tBmeufsbg3QgSKSnKEOCHYN71oLxxcO/8f21prvVVDDB2WntqoUM78UU8krKev6B5KUZWw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vM82oRKSvoTbiAmwW6FOuAAbsfgXBNfh7vtFp/uFQH8=;
 b=Mq1Il9HhGFRK02I1NWN1Qx8AKIuPoul2wWSvhMJPpUz9+LNbvwpxd0IxOb5GHwIfSQpYMstBxZ/2Pq8EigBldfzoh4WTbJDKAKo4hx04jJ3SFKYqWi/YyzKpRrFObM3gEq+0o22b0CSpLBS/X46NLRzPXr5PXyV/1OKvesij+e8=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN7PR10MB2723.namprd10.prod.outlook.com
 (2603:10b6:406:c7::26) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.19; Tue, 2 Mar
 2021 18:02:30 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:02:30 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 008/117] mmap: Don't register cutmem and badram
 commands when lockdown is enforced
Date: Tue,  2 Mar 2021 19:00:15 +0100
Message-Id: <20210302180204.23887-8-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:02:29 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: acdbdae7-2b56-44aa-2281-08d8dda55895
X-MS-TrafficTypeDiagnostic: BN7PR10MB2723:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN7PR10MB2723D4DF9F0C9301F2902082E3999@BN7PR10MB2723.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:8882;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: WGRsgLmxY68O87+Lqfg4I9whQIDGG+hlYx6DzO2aDRgR17tydUEcLoBIwvlFx8tmCA9w/wZtS+VJLQ45GAZ772Xh2/nnrzkFUOSgD0Eso8r5mv68wmwJqRjR6accIPB4kVOGUvuGSWwyPSnegbaIE/yarWUANpeF5qNVhcJ6E33eG9RGhnTHS6mdFCpU3cQU5M1jmdDeww6aL3wSPVtx/leHHWb5udhNNLoX51flZnUMsO3TYCs4nvCVDmlQFNjbl9xx30vhwtX1gECAF3NamkqnGjxDAQoPCy1P6XJLqkbsIKu/JFdZ8MUYzCUPPPoUCXcacAcpJxNNKKbe7tDoUofR/+sN1BfF9eJEUm9OjrcS6DVQy15pc0xSSsDgcLJp3Gmy95j2vXntyugrKjALBub1Jv1l8QCQMY1Qn3rlwjjj7F9Oqr3cjgZq95n0QAExiKpEr/zOpRDmkY9REk+GVoccMG/NbZi7GblN5wPp6VnWOOIdMkeZ8ZQkWUHs0PzoqMb7bDk0+HJZQqvRxrvpHA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(396003)(39860400002)(346002)(366004)(136003)(376002)(8936002)(66556008)(316002)(8676002)(66476007)(6506007)(15650500001)(66946007)(478600001)(6486002)(5660300002)(6666004)(86362001)(26005)(44832011)(2616005)(52116002)(186003)(1076003)(6512007)(956004)(2906002)(6916009)(36756003)(83380400001)(16526019);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?rhgKqmcyztXlK55rV11shUpROzjeeV+khdYSl8lcL2NiKW4xKzrkK0UFceZu?=
 =?us-ascii?Q?QIMJHGQHc2V2zqcvkDcqnp7R00P1Vcoe378xD+2yNsbQfCdNOzitdu9hrd8W?=
 =?us-ascii?Q?Ne0Wo1ajfvvyu9A92QFk+vfBna7FHOtH+eYW3OGhvt87Jp6T8yDGEiGkJZx7?=
 =?us-ascii?Q?SxS0Q4YpYBWIvkBV3wkz5Cjd42HjjKD+toZD743IxzHwLp75+XZBThXMID1H?=
 =?us-ascii?Q?zVzT57oA60GeGOITaAKh3CnCU2ozde1tsBq7lIO1pbGSTL3+vM0C4nLymH41?=
 =?us-ascii?Q?3gDgfUhzay8DtWI2amhK4rzb+3M2Usrszu49l57qzkFcO7AOzqESRlI/Bs3C?=
 =?us-ascii?Q?pWS2kWdpH0lZLH9+DvSwMXzOVtEmPSiNE9QTU4S0p6MSe1PpydzkSMemrB9E?=
 =?us-ascii?Q?AzD4cQmzcNwp9kunfr9wUIbH/UfZxHWWgGdgUMGR/kheNoXQhMRv1K4bbDGL?=
 =?us-ascii?Q?iXhFyee53D1c1ynrW7SqoRRcR7wrPGm0IuXIU+mHxpJpnAOW6BBP2MLLO1Hb?=
 =?us-ascii?Q?Dst9LFxRoqcWuGChwH9gBp/hBMoVNa3CT8DABVI6fM7ov1tdNiIZLs8d//eT?=
 =?us-ascii?Q?327Mx5RnrQxXONNggllwSJyCSGkcrL8PpArKkJnhdURm4mBWPUXiCvjHjrW7?=
 =?us-ascii?Q?K5yjNmruGPbiwnltTMh0wp6QN30rcxLxaYzcS/qu5CBAD29FiNQRPc/Z28vb?=
 =?us-ascii?Q?D3mJDPo4SCRzwk/ls9oVUv0I4XCaEukndg7FHT+xrZM4TEI2qh4JlhiZB4XO?=
 =?us-ascii?Q?vGIirIssS4t24GVD1kY1ZSxjH17G3gSugZK93td1boTOvN2PLN9WqqnL1U20?=
 =?us-ascii?Q?JWVpqonKP5W3Wk7K0v8OHOfRKlZJDd3Z3knwVQW9t7SPRbvXsD9K30S4LKfL?=
 =?us-ascii?Q?D3/SF2osllX+qcTHjeTy3h0hJBjTwOH9MS1brAhVkwe0Bv7p99oA9TexWlXL?=
 =?us-ascii?Q?CtC9aL+9a/sPVny1In2syfHv8fhyT8622sHVzJRsaBwNCynnna0zoubK17SP?=
 =?us-ascii?Q?L4s62X3bPZVJDN2tq4lLRl8GeoDh/1OEbddpYTxFHUvGVstFFTEtfpBIOpZ9?=
 =?us-ascii?Q?GEqcu8gF4UrEbfMkRADD/SEzBem0cqgsu5Q594Ui7O4TAzYtd/FFUctYfhuf?=
 =?us-ascii?Q?fHDCnbmxajbaExW3QcVqCfQv/yCVbX3VamT4F6LsTyKTUl1/KmyD17T8Yrr5?=
 =?us-ascii?Q?9H5uwMcyixl9LIccJTlOYtlw2QVfErRnNnNL5EfX0tZqGi4mb976PZoE9eLa?=
 =?us-ascii?Q?d/YCe6TZjyvj1LthAaZyuecy7OwpJVFESwNoPHFhjcSVyBTSz/SQMdLCUahl?=
 =?us-ascii?Q?anIzrefQ+My1qNCAmMLQJ7QI?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: acdbdae7-2b56-44aa-2281-08d8dda55895
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:02:29.9295 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RDBfWO9k/nkZZgVCRsjjPipjuZBxAgvTtdDH667goDxm07+zm/055EKA8ysOQQA93GO7ol43aENUuvbqt2YZ9Q==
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

The cutmem and badram commands can be used to remove EFI memory regions
and potentially disable the UEFI Secure Boot. Prevent the commands to be
registered if the GRUB is locked down.

Fixes: CVE-2020-27779

Reported-by: Teddy Reed <teddy.reed@gmail.com>
Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 docs/grub.texi        |  4 ++++
 grub-core/mmap/mmap.c | 13 +++++++------
 2 files changed, 11 insertions(+), 6 deletions(-)

diff --git a/docs/grub.texi b/docs/grub.texi
index 4ce31c2d4..5dbb02f1c 100644
--- a/docs/grub.texi
+++ b/docs/grub.texi
@@ -4139,6 +4139,10 @@ this page is to be filtered.  This syntax makes it easy to represent patterns
 that are often result of memory damage, due to physical distribution of memory
 cells.
 
+Note: The command is not allowed when lockdown is enforced (@pxref{Lockdown}).
+      This prevents removing EFI memory regions to potentially subvert the
+      security mechanisms provided by the UEFI secure boot.
+
 @node blocklist
 @subsection blocklist
 
diff --git a/grub-core/mmap/mmap.c b/grub-core/mmap/mmap.c
index 64684c23d..3cae68364 100644
--- a/grub-core/mmap/mmap.c
+++ b/grub-core/mmap/mmap.c
@@ -20,6 +20,7 @@
 #include <grub/memory.h>
 #include <grub/machine/memory.h>
 #include <grub/err.h>
+#include <grub/lockdown.h>
 #include <grub/misc.h>
 #include <grub/mm.h>
 #include <grub/command.h>
@@ -534,12 +535,12 @@ static grub_command_t cmd, cmd_cut;
 
 GRUB_MOD_INIT(mmap)
 {
-  cmd = grub_register_command ("badram", grub_cmd_badram,
-			       N_("ADDR1,MASK1[,ADDR2,MASK2[,...]]"),
-			       N_("Declare memory regions as faulty (badram)."));
-  cmd_cut = grub_register_command ("cutmem", grub_cmd_cutmem,
-				   N_("FROM[K|M|G] TO[K|M|G]"),
-				   N_("Remove any memory regions in specified range."));
+  cmd = grub_register_command_lockdown ("badram", grub_cmd_badram,
+                                        N_("ADDR1,MASK1[,ADDR2,MASK2[,...]]"),
+                                        N_("Declare memory regions as faulty (badram)."));
+  cmd_cut = grub_register_command_lockdown ("cutmem", grub_cmd_cutmem,
+                                            N_("FROM[K|M|G] TO[K|M|G]"),
+                                            N_("Remove any memory regions in specified range."));
 
 }
 
-- 
2.11.0


