Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9Lu-0001IL-Cx
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:02:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:60744)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9Ls-0001CZ-39
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:02:32 -0500
Received: from aserp2120.oracle.com ([141.146.126.78]:45944)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9Lp-0008GX-QV
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:02:31 -0500
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
 by aserp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I0XdX102222
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:02:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=2RbmcGyKOCZucD6LBPvf3OzJbm7Dz6O1Y23P8UYH1hM=;
 b=fj9OIsXJUSThO7S8iDSrM6zhyH7XBa/0CGrw5X9FfzpfvlnIbjDdITlxwZ34rAO+H4JQ
 Jq8Q4tFDXdN3HJxikukQF0lOKsElTXSe52fSz74erVmMS7Nkc/3YwOQq7YcEALOsgybt
 eVXXNa17zSILnu/Bx0VZruGrMM+/N/yMWIeBunlipgL1b2cBa/YX/lujBuMgbXmW2iDu
 pF9ontVQunjP19nP9Nd/YtTL03VGkEPEH1ITU/PCwk9eFmsJSfhb/5UZMaDturk2W1zl
 6Ryx0ijP09ZZgZllpjWwMDCtavcp1iAmD8B9BBVvY7GIEUA+H1FlnUITKYZrozXLLnJZ 8w== 
Received: from userp3020.oracle.com (userp3020.oracle.com [156.151.31.79])
 by aserp2120.oracle.com with ESMTP id 36ye1m8kes-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:02:28 +0000
Received: from pps.filterd (userp3020.oracle.com [127.0.0.1])
 by userp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I0ZVT067599
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:02:27 GMT
Received: from nam11-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam11lp2170.outbound.protection.outlook.com [104.47.57.170])
 by userp3020.oracle.com with ESMTP id 36yyuscc3h-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:02:27 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=Ybw+i5fZTDUgCthLNbC7WHQZaKVPI9zTgM/QIKajhQRN1JbjteZcIIOqGaoJ9ehVnQr+6NMPqNb/PdQH6dz3ZJyMVwmgq5rDs507o9opJNfJohVspgNNq0E18gMG3H2J3qx7OqeVr8ZOL5++Irctc11iG81GPJoX2WkhPwP9iYgnKAXgEBYSiAeFxUk3THS5NN0Y+n5Z3nkgmSJAtRFz4xpHEZAcW0L0+VK++9AAG9ofGG+/9qWxXdk/hz7TFeJ5bBoRGPh+2n7khIU2HDZ7qDeiunMXrCOC1ptbQdkDGOnrwFw8qYcGFZv4ylchxUosvOVouXUODRf6UVx4J2inOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2RbmcGyKOCZucD6LBPvf3OzJbm7Dz6O1Y23P8UYH1hM=;
 b=BICBlBfIOXgYQUFxx7A8yrwLn2y4YdBbXV706WG3taPWBYFylMte/p0k+gVYT4YZkxgUQOW7i2b3COO+z5rIDVP8cU5Ra+FjVupORjGfDk2RLxKXKra9zzuKdp71kuCy30l51wIvPNnzJBASSnQp94w8iQEyeOHPUVvVzApORIGx2sm4sFd+6K9GZKhpHGoKnd5eCKg/hUnJYDZb66Zm6FvRS4YduOtEuqx+fTCe6OWAkFOYPLofZKqqhn7kXh6l8lvS/7R27IBcHAcKNSHo8yyT0PgLjtGjrQTGSMkBimDEFhfb+f8XgLFN76AXVhnZQBNsp48swWQEaj5CcIO6SA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2RbmcGyKOCZucD6LBPvf3OzJbm7Dz6O1Y23P8UYH1hM=;
 b=L1OFzDbAlNeSKO2sDgndyKDyN1iVBMV8vRmTj5cPe4gL5cgicHXy55aGD5GpOCQfQWdCgw38qSzNZfvmQvYAaBkbRW8OnMmXbfi305bC2sDDboCOpVXb3PGxZgrW4OgyZXsN0xq+hGzh492W37roA+UfaB8uzUsUOvRsqGzUHfU=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN8PR10MB3282.namprd10.prod.outlook.com
 (2603:10b6:408:d2::29) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.26; Tue, 2 Mar
 2021 18:02:25 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:02:25 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 004/117] kern/lockdown: Set a variable if the GRUB is
 locked down
Date: Tue,  2 Mar 2021 19:00:11 +0100
Message-Id: <20210302180204.23887-4-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:02:24 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 66a18896-4380-4758-4972-08d8dda555cb
X-MS-TrafficTypeDiagnostic: BN8PR10MB3282:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN8PR10MB3282936C852CE0FFFD9D419EE3999@BN8PR10MB3282.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:7691;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: gz/WzED3Y8+wftMJybbvTo4FCvoenbDIVm6Ch0u97cgAh7Ah6pfkXO8d4J7MQoDvyLMn2DkxfzUUih9Skx19kFqwHo5fIB6K4VqcX5Mv26J5K00pxGdmZR4YUzbvvJkaXiIkA2Hn1PtBwsk/PU0wFfMYseaHGqwhBKbOmRI3meMW3lbjU/gLsa1puoqP4sFH9ZCYkfksHfrKv1JGUqcbhfVp98FT9prvdBvpnkWfh2UmFFNdBEuZg+iN8/kEcBcDuk/tZLWhSpTR4CjsFSHQJOUC87voMzIJvSGFAs3GAX8h/bNqrPnqlCQBdzCjYSL8Nt+9olcBwHZESyUiC3kMlsr1OF/GLakcFVg7eML9FhBfJvr/6pThofLv9Pi5wSY+K+S2QUuOk/BPJJcp6u6oC8j8ktjtWaIhwrt/deSUmW2WGkniMaDnWXNaZtTU8udo79uN3oqTMZ+JtAdDwGKgOOs5Jb15P1WrqNXLTlLnPViZ+R2njUn0chOhFiLQUflF+PIH4UQNHKLnegpx1wM1nA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(376002)(366004)(136003)(346002)(396003)(39860400002)(2906002)(6512007)(52116002)(36756003)(6506007)(86362001)(15650500001)(6486002)(8676002)(66946007)(6666004)(66476007)(2616005)(26005)(316002)(186003)(1076003)(8936002)(66556008)(83380400001)(16526019)(5660300002)(44832011)(956004)(6916009)(478600001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?nKLIgShjVKd+LU6494E+Y9pClD3LMRl8NNgdcbRwavR8eqMCVWQnSX5J4apO?=
 =?us-ascii?Q?k3y1wJ7Dg3Xfq6bhLvuaFxg5w0ZzMYbGps4AnzsR2fr1mAfoG0I4J+nTGBTI?=
 =?us-ascii?Q?QGke7RlFJ/yFiSCCXA54OdejY1/SREJtm5H5kgtCVMwyQ9ahfvK6WEHAWTP1?=
 =?us-ascii?Q?2mreXI/taiDP9VhwO+Yz4ECdCQ4H8M5ISB3MNRH5P3RAE/wqH3PA/8zFiZua?=
 =?us-ascii?Q?OsoRh3o9czS7RTU3zzuL/zUNJ/oC+K5euzQE6cCJgoBTPdwotbD+P6KkAd0r?=
 =?us-ascii?Q?URUFdmYlca6zjkEjVOm69i0XDN55vLi+gaCFkt7Jui4eRFZvufYhc2QYvK1e?=
 =?us-ascii?Q?bF8imXodCvL2BpkXMYLAb9VRUqIPD/vWgPQ3igx75FW8hubYB7g1+THs62xn?=
 =?us-ascii?Q?y9PQSprfPCwYQDN7+4qLatVoWbaVR0p3rqfC8XpsGLmDfCG69mMPfxdLTR2x?=
 =?us-ascii?Q?nUiWqMNrvuGut8x6JbRhkHy70pZOYwddqs8tQKJiAHqnpIpWD+nU8Vhc1CBO?=
 =?us-ascii?Q?5UF3d1n9QaJgbjtOhVWxRZjPPDDrc8IKd1E2P5DI+Cd3OeU/GWLpsFEVmsoM?=
 =?us-ascii?Q?IJcx/fExphNbS560h6LXu98roLUz2QJcoUvYQUdWRPfrN8ocwhR4dDSNWVyH?=
 =?us-ascii?Q?FThIQBkViuvbsC+lUDHq40+/fsGxeFff0kquzx0i+qs9IHgjCnSbgqzY8k0Q?=
 =?us-ascii?Q?3eeqc1DDILUVwwybU5TnYCUO60s6T/haKemXXqaRwAXZfyeWM8O63CLP+624?=
 =?us-ascii?Q?zENbpi5RuAiBDYYShBXCiLiOFQ2+w1zbV/Lf+iIV57aT/ngKYaFEsiLHAffQ?=
 =?us-ascii?Q?MrbDuUiwYHK91wDxxhJefbaZrFn6GdFnUSi6UsiTKwP5qMRJUWf50lRcMJdO?=
 =?us-ascii?Q?JBVqwfIM17gZgKkZTZq5qIzQtRNMExe76NMbGCKkSUxZghafQXMuZbCXSW2/?=
 =?us-ascii?Q?lo2T0PmpLTJXtvHj6q+s/xqkOJYQSwVeoEZ1oGAZlMF1TyFSZNuBXZSGU2Fu?=
 =?us-ascii?Q?4bp2oQ7c1lyBPAYeOvGgfUZ+WD4YYTmUZa7Db7EytIRZwr0BlrKq3d17GYlJ?=
 =?us-ascii?Q?q98uHPDBZJ8EIQw8KSoRAWgbiwWOCL0/K0cZijdXXDWDi4ybcTJoU3hDJUmk?=
 =?us-ascii?Q?a59Cbf+WFdyJo59riA9pieXoXHen2INkW8/wzu7w64QylMlS1oCATU+GVpMI?=
 =?us-ascii?Q?NJsYv+Umxhet/Dxv3AumnvJGQEEdeU6XLa9MtSJs06xo3ZzYU9T4NsXWlLRB?=
 =?us-ascii?Q?mTHV9FyDmycMhwxhCZoyQQsZjphNC1sX430Nnkk27FgB789BDiSuTYd0xBMj?=
 =?us-ascii?Q?xWvzh5xStLpv7kdw9kd1L6wZ?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 66a18896-4380-4758-4972-08d8dda555cb
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:02:25.2832 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Qeg90rFkAzI98eUI6obsmomqltG6xzu68Fobnuu1bmWnWy/zaZgRmVGE573mLtybULxK6ewmxLOplUAoC6TW4g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN8PR10MB3282
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 spamscore=0 suspectscore=0
 mlxlogscore=999 bulkscore=0 adultscore=0 phishscore=0 malwarescore=0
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
X-List-Received-Date: Tue, 02 Mar 2021 18:02:32 -0000

From: Javier Martinez Canillas <javierm@redhat.com>

It may be useful for scripts to determine whether the GRUB is locked
down or not. Add the lockdown variable which is set to "y" when the GRUB
is locked down.

Suggested-by: Dimitri John Ledkov <xnox@ubuntu.com>
Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 docs/grub.texi            | 3 +++
 grub-core/kern/lockdown.c | 4 ++++
 2 files changed, 7 insertions(+)

diff --git a/docs/grub.texi b/docs/grub.texi
index fd3c78054..4c980d356 100644
--- a/docs/grub.texi
+++ b/docs/grub.texi
@@ -5966,6 +5966,9 @@ The GRUB can be locked down when booted on a secure boot environment, for exampl
 if the UEFI secure boot is enabled. On a locked down configuration, the GRUB will
 be restricted and some operations/commands cannot be executed.
 
+The @samp{lockdown} variable is set to @samp{y} when the GRUB is locked down.
+Otherwise it does not exit.
+
 @node Platform limitations
 @chapter Platform limitations
 
diff --git a/grub-core/kern/lockdown.c b/grub-core/kern/lockdown.c
index 1e56c0b80..0bc70fd42 100644
--- a/grub-core/kern/lockdown.c
+++ b/grub-core/kern/lockdown.c
@@ -18,6 +18,7 @@
  */
 
 #include <grub/dl.h>
+#include <grub/env.h>
 #include <grub/file.h>
 #include <grub/lockdown.h>
 #include <grub/verify.h>
@@ -71,6 +72,9 @@ grub_lockdown (void)
   lockdown = GRUB_LOCKDOWN_ENABLED;
 
   grub_verifier_register (&lockdown_verifier);
+
+  grub_env_set ("lockdown", "y");
+  grub_env_export ("lockdown");
 }
 
 int
-- 
2.11.0


