Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9NK-0004Js-T1
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:04:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:33524)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9NI-0004Dp-PH
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:04:00 -0500
Received: from userp2130.oracle.com ([156.151.31.86]:56104)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9ND-00004t-LX
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:04:00 -0500
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
 by userp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122Hxb3Z180660
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:03:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=q2UfHAcx3eg8mK2p/b6yVNL3+Rk7Eqtf9UXwu02KWBY=;
 b=WZTua+U4nP/jbhsikwVshOuhFz8RDukAKqfrJtnXMg/MLAN/Fz5yJUrY9cJAtYlUx00T
 tAc8E1Rls9/m70fVVCQrFLeiH0VfLB+jMYUJjMZXqPnudSPaW5VDykhYXgf0+JwnMBMe
 XNBeLEQ2yjFdzZcV/FtcCfjhAnBfG4CRsbz64fNGyv+Tfz0OPg83MPautkU+EFkheF/M
 DfkXzJV1RiB8bt/EUls8BlYBxhsUBYvL6DhiIYdlIW0x9DFWYp+x/7njJeEY5GAArkNX
 16TvdK8vkoCnGn5irnPF8EA0HWZx80XRE6fiL/W60IhRGNUQGorHlJLdi5QO/nfcFAHu cQ== 
Received: from userp3030.oracle.com (userp3030.oracle.com [156.151.31.80])
 by userp2130.oracle.com with ESMTP id 371hhc21pa-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:03:54 +0000
Received: from pps.filterd (userp3030.oracle.com [127.0.0.1])
 by userp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I0xcI172910
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:03:54 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2100.outbound.protection.outlook.com [104.47.55.100])
 by userp3030.oracle.com with ESMTP id 37000xc0du-2
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:03:53 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=V+SU4mCFB1RTSm+aJDPiGwZTsr9GQhXdWbot3nQj3PsrWjrxTmUrx+SggTF7DS03TLBW4QFqdc45G+f6NTdjaSRl+tptWmc19WJoBAKxQlRNa0v/9/vfVCpXOsNELN5InjBx5fulcU8nzvz8CWqyUZ8TrClxi1zeFp8ybl7iFrMxDG8Vy9xJJkWlVF2AxmBI0A7bO3OXCKvcXQlwhwzcWYoO+30se+AgBdWfICHWsEAaGqi1o6UZ69e84VbBhgmUd8hamBvOMcywYJKtsq8jnV4tGHi2QzeoXBMNOlZSyoQGPGEoDz03wpcTZMwtwtn3B905dEJre5nuT6mJzSAYPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=q2UfHAcx3eg8mK2p/b6yVNL3+Rk7Eqtf9UXwu02KWBY=;
 b=Y0fqRzXggLvHNVc4lRmryQKDZ+Oo0L+jsti9hJPE3hALNJNBJVkro6HNxJK5ZUtHKZAJgrW4PgTgzET0EuxbxsIW7yAoPzdLc+n+9e5Z9Uj3yNJa36HBIZDktmNLZ1TbqHYgyhmaIZSCAqLm//ZOTaK3dWhpOCVv3tkYkjATIiIvqHYEqqR48R6MicGtFsl2hJlkAa9Xz5N0C3hjFzvWKef9gEvPmWVm0QWjgqfCmWaQIyULruYzzjnl9gpYcTz5D7JZdMnwoeuzziI3bQhDd0sv9hMJQiWplUrt+EQgt5BVheHkkeocQquuF7qc8RQJKqAqWvT3QDCTg84x3GK7WQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=q2UfHAcx3eg8mK2p/b6yVNL3+Rk7Eqtf9UXwu02KWBY=;
 b=fG9K21PjBK6OtgIQ8UQRLxAwEef9LzJj22+ng8p95DqcPSO4ZjvlZd96rDG0Snhxuwf5lKgVP97wMSgpc9L2grisyPX0v62gzpoJE+WEQ7HwfKzr8h4RB+6Rrqi/eBMHo6I8Biw7ZVgls+Wawnsx9mnmk2laSsyswTrAqvybAT4=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN6PR10MB1314.namprd10.prod.outlook.com
 (2603:10b6:404:45::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.23; Tue, 2 Mar
 2021 18:03:48 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:03:48 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 053/117] loader/bsd: Check for NULL arg up-front
Date: Tue,  2 Mar 2021 19:01:00 +0100
Message-Id: <20210302180204.23887-53-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:03:23 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 51d1b725-ebeb-4538-2439-08d8dda578dc
X-MS-TrafficTypeDiagnostic: BN6PR10MB1314:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN6PR10MB13143A5DD376A727ACDEA7A5E3999@BN6PR10MB1314.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:7219;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: ZagYTyPwh2qRMH33ma9EkbVvKjyaXdMRInnw1urz0s+jw5F+i6nTp9q1CYcvsoWgsPe2gKFcIds5f/GbytaAo8SWrjjODrcG6mKrosc5Upx2q7sviVnpOAmKwjJ8i7awAGcAVQPOEe4OVP3UcP3awMveGHAdEpn9YJiGCpsAC7X5Rr3GbMdiwj4XMxRI/l9d8G1mfpVDW3AZWxscHjaZM6NioIzA8tz38HCniuAbxq33e5xtHyZaytwLgv8LFLnLA5DkV+3ucveb5kHE8UYb1G9Y3cbx9qgZ1krJvzXvEzfJJV8pbZjW/T4WZScFLRApu1dl9PFrIuS4PDXoYwIm8esvyOc37Ta/imL10Lx0jQ8A7IiGyO5s6+ZEeNjeD8raw+dgF/BLn8I0RFVx5v4HosbWAS66Dp+kxZpu3pdfqaol1C8f6KPbcxzYsgBKKFaf7M3qIB7PgW/3b40/Bj3IqggLOEWO2TrKOOPWw0cBUOp7y6B96jpoWj0yR+5JNKkNN/I6k5cJDCDaNSKSssnQiA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(136003)(366004)(376002)(39860400002)(396003)(346002)(6666004)(86362001)(6512007)(66946007)(478600001)(83380400001)(5660300002)(36756003)(66556008)(1076003)(6506007)(6486002)(2906002)(44832011)(316002)(8936002)(186003)(52116002)(6916009)(26005)(16526019)(8676002)(2616005)(66476007)(956004);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?AH//hHRs/RZHQ3fOKbmhkgzOfPVUOSnnDk5zO9QbXVNLSzw6nLqj0sTzJlw9?=
 =?us-ascii?Q?mpaj6mzU3ZZNufpglgOkSrUB0s4SE1jOcyH5bW8dkhajlkT9fGcBpBdwvGZM?=
 =?us-ascii?Q?QSqHLoWMgF0kz40BP+9ws8thpCCQHJzU3rfhROkK+MB5VONLo+5b/ewk/Fjg?=
 =?us-ascii?Q?SpwnXEHnLfqQMyeCtACrWiYgY9Z5IIf8gXw1HKKAbpRjMzsHW1DBo/Oli/iy?=
 =?us-ascii?Q?3jLCqnD8MKogHva2W7rw1lTlsvDsOPWBer1A2YlZGuaMGKvTgCgkoViDtFHn?=
 =?us-ascii?Q?ohD2rOxAADVDN7bR384A+Kmr+vDHJ4141wC2ZFZ/StrgRWUPsgJQkd5F6lZ/?=
 =?us-ascii?Q?hmzC8z96COwL8LkMledpNgNwvZXYnLQ1B0pin0OR01aaY5x9IRes/NXF1S6u?=
 =?us-ascii?Q?hjdeo6np4i7NnDLdYW065dHYD9hVT+Xc33CLzncpP+QC8Aqhs/Qr4vZxKT/O?=
 =?us-ascii?Q?GL2TcJJcJTNRLKGLboZdLvp/wpkXfzXaLwpHfAvelxaV3gwfRZ/eyhWI2Yj4?=
 =?us-ascii?Q?8y0UXJIUxgO/tqwNIct3MmK73+1WzPxgwA+IpD1JD48fe0B7kQJ7pxiVkIu9?=
 =?us-ascii?Q?hODwnXt1mHeeVsIhxiYKDOurYTPNQGHjGpGJRnxGBRxg4v7/HyeOrKtXPZgx?=
 =?us-ascii?Q?UCbOj8LaTDIw3to1GrXcg8mnSr6rYAA8AVwD9XhHRdO+/PUFJYpDN8BUpIIx?=
 =?us-ascii?Q?gU80kLcisrAe/c5AhF2hHu7UEDFpifE8F96QpgXQ/0zplj7H8MZVtrelh5dP?=
 =?us-ascii?Q?b9U/DsqXi/WRyRM71lso2MWErwl33q3QFguncTcStzxrT0S2TbzcK/pFb3xM?=
 =?us-ascii?Q?p7FwAwpcrB/4dPiCjV3x0YWa7Xg8+WLVarw6coOEfF90TuMKT2lPGHXzlsB9?=
 =?us-ascii?Q?Dqc4ttR7Vim7c8PfUl7MFk7bGnw9fntSx3uUH56jOIgkOgYnyr/NBFY5v043?=
 =?us-ascii?Q?GL9xBVF3UDCMaR79KC5caNuU6QslDgfeZ32h+OzhQyoYe92vaHb3xYQ1MMAe?=
 =?us-ascii?Q?OziPQ7LvHcQUNqC4KeDy7bqckmES0l99K4sCQRo7oQnw4qHtP0VYHE971j4v?=
 =?us-ascii?Q?/PcCjPbTOKtY22tYpRuhUtR3YLG46xjKnTTw2qcPQT+GSG9jCTEeTy1pMZ12?=
 =?us-ascii?Q?drtBswPB6AF6nJtJcOGqg3VOVH7XiuOItB6TI/dzXDLgQkWiQNRB9UQGwA7s?=
 =?us-ascii?Q?tMshKReEacrTfibTNTKiYIc/IB+ujssraMoDY6/OgOGhqCs8vk4hcpGXJtBG?=
 =?us-ascii?Q?z6L+9dqn4SRhJVFQVicsffnecVgs6unyHEdDHj7+RQdwkSZuZHbHRi4H1xsU?=
 =?us-ascii?Q?HCGqhz+uuEEG5UUNjpsQzs29?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 51d1b725-ebeb-4538-2439-08d8dda578dc
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:03:24.1089 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8JiLfjwTfwP/9GraPnvagk7kEKYomzXZOqCvnZ17jtq8qHDPvAhsjagqPYZFik2eVHSYVAEcCXqNeCYK/l8X9Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN6PR10MB1314
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxscore=0 phishscore=0
 malwarescore=0 spamscore=0 mlxlogscore=999 suspectscore=0 bulkscore=0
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
X-List-Received-Date: Tue, 02 Mar 2021 18:04:01 -0000

From: Darren Kenny <darren.kenny@oracle.com>

The code in the next block suggests that it is possible for .set to be
true but .arg may still be NULL.

This code assumes that it is never NULL, yet later is testing if it is
NULL - that is inconsistent.

So we should check first if .arg is not NULL, and remove this check that
is being flagged by Coverity since it is no longer required.

Fixes: CID 292471

Signed-off-by: Darren Kenny <darren.kenny@oracle.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/loader/i386/bsd.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/grub-core/loader/i386/bsd.c b/grub-core/loader/i386/bsd.c
index f5bf7f89e..d89ff0a7a 100644
--- a/grub-core/loader/i386/bsd.c
+++ b/grub-core/loader/i386/bsd.c
@@ -1605,7 +1605,7 @@ grub_cmd_openbsd (grub_extcmd_context_t ctxt, int argc, char *argv[])
   kernel_type = KERNEL_TYPE_OPENBSD;
   bootflags = grub_bsd_parse_flags (ctxt->state, openbsd_flags);
 
-  if (ctxt->state[OPENBSD_ROOT_ARG].set)
+  if (ctxt->state[OPENBSD_ROOT_ARG].set && ctxt->state[OPENBSD_ROOT_ARG].arg != NULL)
     {
       const char *arg = ctxt->state[OPENBSD_ROOT_ARG].arg;
       unsigned type, unit, part;
@@ -1622,7 +1622,7 @@ grub_cmd_openbsd (grub_extcmd_context_t ctxt, int argc, char *argv[])
 			   "unknown disk type name");
 
       unit = grub_strtoul (arg, &arg, 10);
-      if (! (arg && *arg >= 'a' && *arg <= 'z'))
+      if (! (*arg >= 'a' && *arg <= 'z'))
 	return grub_error (GRUB_ERR_BAD_ARGUMENT,
 			   "only device specifications of form "
 			   "<type><number><lowercase letter> are supported");
-- 
2.11.0


