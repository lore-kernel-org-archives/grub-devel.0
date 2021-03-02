Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9Ng-0004Zi-2Q
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:04:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:33706)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9NV-0004UA-K4
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:04:13 -0500
Received: from aserp2120.oracle.com ([141.146.126.78]:46784)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9NM-00006p-NC
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:04:11 -0500
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
 by aserp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I0XdZ102222
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:04:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=fCNO+qlB44yS40Hck1pZFFblcNLgxGCWOZGlDZYEQ4s=;
 b=Mh5aDaP6oqIGoRa6JnwJ8YGnzDEofWT3V050kpfseW4Nu7p+JeFLryrYTEj7xNfi8eVO
 rK7MeR48qN8BQA2XNyL2h5cAg4q6avG9mdEOSmTwOEsH4WvA9GCiDjwbs+beaNZtTbAb
 EDt44u68lxb0hTSHuers3BGzcRe5QEhBSTffI3n4AKxjfmE5vluASmtbCcWIf4tOVCpO
 Ce/Ggu59CMko35WqIuzHg6mTPPATn9iLsqpZOkfT/UwQYqWTEUJsNBjpMcbCdZuZKLCg
 Y8XPws5RrmHkYNfvNJTxX+F9zgPztRAZJfwF5dV4/B8sSQrP90DBnrrC+ctCoKY4VdU3 eA== 
Received: from userp3030.oracle.com (userp3030.oracle.com [156.151.31.80])
 by aserp2120.oracle.com with ESMTP id 36ye1m8kkg-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:04:03 +0000
Received: from pps.filterd (userp3030.oracle.com [127.0.0.1])
 by userp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I12s1173242
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:04:02 GMT
Received: from nam02-bl2-obe.outbound.protection.outlook.com
 (mail-bl2nam02lp2051.outbound.protection.outlook.com [104.47.38.51])
 by userp3030.oracle.com with ESMTP id 37000xc0px-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:04:02 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=bpmeJhUKS62fs3KC536/2gSWmjQ1HY2I/65GgRbJ9M6iO4b3JFIF0Rny69pb3womrc+MaYPRDM3xSLMXTyrdLpGlZLQfcSsVE3p5RR6pkjI7Q25tEEtTMZ4QLaTMRe1hmArFTv40r6+hCrHYbd6wk37Rr0YzX8+JkX7va+8iwg5/djVmpVCVmNeg6OC47HzugBi+59OTWDuWG8ZtuJ0Dd9Cta7MwzwPj6mFMFhCkHowx2RLFcbzgZLv9kaQYm2FoMcIbXUoLfuSNziOhhLFaTLsj/+HETsxBpmQEu1CqhBZ8dw472FCyb1oxR5BOY2IGoXE+JcA2IztPTRUTMlgsvw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fCNO+qlB44yS40Hck1pZFFblcNLgxGCWOZGlDZYEQ4s=;
 b=OtJVXPNNwr3cPTqqaz6EAISY5sOVj6NNz0/NfNmiTMNkauftNwMdF8wYLc/CIf8fKAWfdvPMNxXJB39E6dNz4WBXURMbjxFpBIcXFgrp5aIFuHy1ooPgF35YpZNuSUgrczW1p5B3xOW/yqvludFRhIkJWbVQSSSw+hxDmQq6H0gciCUAjeOGTw5+7RaqJYCJqexMnbGO8UqgItN/8iyKAlbEExlJLfvipMWAZL17oGtocySRLMwwwJ8VcErD9YMkIbzUHFGP8uEmU0f/xB0F/pRtDoiMZP5gkAA2Df3AwKFINWr/CZFHSEehUdwWO7PuFRRS2xxELlAejroAT+n1Nw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fCNO+qlB44yS40Hck1pZFFblcNLgxGCWOZGlDZYEQ4s=;
 b=vCILP3BmYnI9KWYOXfUyBTgo5qnin+54QsCiCA52Ex8Ot+7fKfP5ypo2i+TrNUH84oVrBlQi+AqsujZE8S8ZGhgaufUL9juIsyqeT/1YQjtgsdcCRi/ShFfXQbqAcbqzMK8Ytvb9SlhE07QiafXM6HabUyoXV680zibxKCOvqgg=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN6PR10MB1937.namprd10.prod.outlook.com
 (2603:10b6:404:102::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.19; Tue, 2 Mar
 2021 18:04:00 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:04:00 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 059/117] util/glue-efi: Fix incorrect use of a
 possibly negative value
Date: Tue,  2 Mar 2021 19:01:06 +0100
Message-Id: <20210302180204.23887-59-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:03:28 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 380d300f-a233-4129-0c86-08d8dda57bff
X-MS-TrafficTypeDiagnostic: BN6PR10MB1937:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN6PR10MB1937060C822B9346D33A3689E3999@BN6PR10MB1937.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:12;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: Op+uFyDzcnXUwubxBOfg+EvQ9/03wpYGafcgm4uelHFuKrtwVX737l++hjElezgIIuKftPV9WhsQ5qhEHMXTJUBuccH8ysS0Jkd9vvKJ1Me5SnqNM3UhTu0+PzdU0++kZqb5h7pVHOjbL2UAuRCiEUXRpk7+0vwOFrSnVVmqBYOkj6IRwyp31sI/Z4ccVAWhvzLjVZ++k9vAO9Z9mesHgs0wrmUsCXtD6/wzggP2VXV5BOb9ceqs7Nz4lW+AkGEHgEo/5PmIyPg365Lact07Dq6l54dcKBT+d24PvzIwyt8TTj0x8hixNY2vwOtIQp1dW0yTKQz0EZODFWLTnSKJZIjA/1Nn0qIfERSQayVjKaOp1JZOOajYENz0AfKZT5df4iUmKUs6PzVaiIOcktIZ6xsQk5ryiVfBNfiC6JmTN3qj/xsB2bh23oPd+N3Be4zzru8/uYMEUBQhDSCehnCJMABhnowboIv0QG49UDIDqbNcGkPOHGFLgePmKAUYyyOj0eLwe20cpsGn+lX/ACm/QQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(136003)(396003)(346002)(39860400002)(366004)(376002)(8936002)(5660300002)(6666004)(6506007)(186003)(66946007)(6486002)(66476007)(2616005)(83380400001)(66556008)(8676002)(6512007)(26005)(6916009)(1076003)(956004)(86362001)(44832011)(2906002)(16526019)(478600001)(36756003)(316002)(52116002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?C4D2sZiwJYAvled27+pChkSwhKWEULjAHA0hhvwyZ4DpOEEOIvoX8wwNrExI?=
 =?us-ascii?Q?retLw1lZHSbJs5b9DGBS1pDADVF+zSXklJJlEmF3IAmkHWqUZtEf5qayfNEa?=
 =?us-ascii?Q?ackaAGP7GcHdYSlLctGodnYWS07wTgrhLyoXuuCz+s4sG1VJoum975rQbK7T?=
 =?us-ascii?Q?FhLfFgC1zAj22O6AdjFUCpH1qMWt09fkM1zsXl3n3TdytJDJiWLOXOaklL5T?=
 =?us-ascii?Q?qs+ik00xzItbUwnBJ2PnEhjZCq5csigG11NwXiXKX+8GP0frh5IKlgKfAEX8?=
 =?us-ascii?Q?x+EIsmlGPGb1UWFU/PUgVlne0m6PDumkhwXHYX7PKgohyPPuGEuND9OEdv0t?=
 =?us-ascii?Q?Fj8gDLXpktcOdkn7Xlz5GlFEJpsWiBTKHz+en/GThtGqJFTYUOG+9XWxBx1A?=
 =?us-ascii?Q?4UmOPMXR224sAa1DUkZ9Eki7Fet7zNyeOrDBYDcOXFHjsbSuvQLMCevtzylA?=
 =?us-ascii?Q?en45PZH547m2ZJjoUmHngZNdItk8q8YoAbPxyN6T73UY7ro1tlUp7s3XcqKu?=
 =?us-ascii?Q?9AtAonwmRatJ70d6bY/iEttExDU0GGdAY7u7xBiY8CbdP/lYycMq5ODa0KAF?=
 =?us-ascii?Q?ztB5PrlALz7oNT+kBEtcc0WQy76VQ6zbJw9fZy/fXhOYpZBkBfBp19EEhEuI?=
 =?us-ascii?Q?1sL8F01F8ULzLmoIRQOr2hzCKtNml76kIhf0TpqmEUHutW3F3v3C5kNOmx9V?=
 =?us-ascii?Q?n2CwUVWAHMQh4sYvVxLOIFwDrCZoAHGHxha6ZQvNbQdV6GeP/LwGRcTPhklL?=
 =?us-ascii?Q?PSbxfKXQiP/tBUPjuA/zKO4IWRL7BRIvrVZeRMT7Tka6fkCFo3XVs+2hNObl?=
 =?us-ascii?Q?eZ1EwRSlZOeh6wL5jkF7WrFyGQh8WgiPx1N60cj9rMR3nwb+MZ179vDqrrGh?=
 =?us-ascii?Q?/HLcp5CBLnlq92y00vDpx8WzGQ+kNgnScjziXA6IluOGA/rwQNpoqHL1x64D?=
 =?us-ascii?Q?T3amN0o/iATG8lashv2gtcnyiCmZeuFGzGLGBvBFIdWXNLP3R8GFZDBOw0Qx?=
 =?us-ascii?Q?vnGuySFl6APGIesXsrpcAJX+K9AUzA2DZpDTv84wb0+NpEv4OMtRQn/Of6tL?=
 =?us-ascii?Q?ucK3YhiOzd16j4HC03NFt3ztlGMLvvQ4zpjrzCSwenVbo6VYHCwoLCTOsBSP?=
 =?us-ascii?Q?RCJ0eFBabK+T6Tir/+AJkXoztGvsPXWcZ6MPAPzofsEE7WO9xYaue31FvTEv?=
 =?us-ascii?Q?Qey8mZIVHvTKe1r7Iu8/K1BzedZmyGgr7rP7Ss9h0NAOKnppl5/xnZl1Biou?=
 =?us-ascii?Q?GqnlZ7PpEHT9+124iS/IsNvbHv4BKOM5/kfvQMHvkniQEwOFrzLuXJ+qY4Ma?=
 =?us-ascii?Q?ZSyYy6Pknc1gKwP52Uxafx2F?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 380d300f-a233-4129-0c86-08d8dda57bff
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:03:29.3779 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LBC79Bbw+dTHlO0sEDIe/efnh1f6PBr3whUXtnbmnut8DvBxsFKKkVABQzLVmwQNyFr7t0Bn1KVuIwWIWtrjng==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN6PR10MB1937
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxscore=0 phishscore=0
 malwarescore=0 spamscore=0 mlxlogscore=999 suspectscore=0 bulkscore=0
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
X-List-Received-Date: Tue, 02 Mar 2021 18:04:16 -0000

From: Darren Kenny <darren.kenny@oracle.com>

It is possible for the ftell() function to return a negative value,
although it is fairly unlikely here, we should be checking for
a negative value before we assign it to an unsigned value.

Fixes: CID 73744

Signed-off-by: Darren Kenny <darren.kenny@oracle.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 util/glue-efi.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/util/glue-efi.c b/util/glue-efi.c
index 68f53168b..de0fa6d33 100644
--- a/util/glue-efi.c
+++ b/util/glue-efi.c
@@ -39,13 +39,23 @@ write_fat (FILE *in32, FILE *in64, FILE *out, const char *out_filename,
   struct grub_macho_fat_header head;
   struct grub_macho_fat_arch arch32, arch64;
   grub_uint32_t size32, size64;
+  long size;
   char *buf;
 
   fseek (in32, 0, SEEK_END);
-  size32 = ftell (in32);
+  size = ftell (in32);
+  if (size < 0)
+    grub_util_error ("cannot get end of input file '%s': %s",
+		     name32, strerror (errno));
+  size32 = (grub_uint32_t) size;
   fseek (in32, 0, SEEK_SET);
+
   fseek (in64, 0, SEEK_END);
-  size64 = ftell (in64);
+  size = ftell (in64);
+  if (size < 0)
+    grub_util_error ("cannot get end of input file '%s': %s",
+		     name64, strerror (errno));
+  size64 = (grub_uint64_t) size;
   fseek (in64, 0, SEEK_SET);
 
   head.magic = grub_cpu_to_le32_compile_time (GRUB_MACHO_FAT_EFI_MAGIC);
-- 
2.11.0


