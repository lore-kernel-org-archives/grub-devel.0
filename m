Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9Oe-0006Bd-VR
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:34292)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9Ob-00065f-BS
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:21 -0500
Received: from userp2130.oracle.com ([156.151.31.86]:57130)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9OQ-0000Et-2l
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:21 -0500
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
 by userp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122Hxlee180726
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=Gqj7lVxL5rSgnWGfgu2JbB3wLACd2CfrjFZHiDEy65c=;
 b=aygAHJ8apNBA5NM5u06mvG4SkhSgs33RfzP4vgge35wSKuXQHgOcTFuiZYd5BtMBs77O
 SMvtJtQ4tudxc/fne3LABT++6IslDAHq4FWOy90NIOwiXNVkm/zI3j7AeqRnRQPljgQ1
 STm5/hNcxYEgtaxyx3WG1+Qk79AcLQbmVQ2EwQeGKyXcFSVPRAVme4br5qU2DbglF3Wk
 2GspG17MME66GpghyjakohdgeXp02VGwWqitVP03AjYsuW7e3SxJr1v9lggAn2gK8cKC
 ZbFvujB5MuQ0sJ3RzjYc/7lTz95aIKEceb/VdHeciJ7m/spTRRSxeQMb7+qbgmY17l0+ YA== 
Received: from userp3030.oracle.com (userp3030.oracle.com [156.151.31.80])
 by userp2130.oracle.com with ESMTP id 371hhc21sg-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:05 +0000
Received: from pps.filterd (userp3030.oracle.com [127.0.0.1])
 by userp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I50JE189474
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:05 GMT
Received: from nam02-cy1-obe.outbound.protection.outlook.com
 (mail-cys01nam02lp2054.outbound.protection.outlook.com [104.47.37.54])
 by userp3030.oracle.com with ESMTP id 37000xc1ka-4
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:04 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=dyMKHXl4rfMk/XoBOjRY1rHTuh5npQZrhFIUj7DR3ZjBhLv+xrtgmo3eLtM5K3Ih3qPiQUFxhwwgeEMBfq7kOWVStLs5lawhBAtBws5ym4yzKBnKqMyn0zOYxzCuLw3642mA5Kfqhy3uCwHyyA9CmvTxlL02oyS6aS5g4nUeFS7PwHFFLFW3BCN44qfujJRkWwSzrvv77mMDCdt/W0sG5xNN4t1DA/0SEpTPPDPuvH5Qy143tb3lryndWuJ2CEHAlI/HKuzPWQmaPEbQBww1GlqUvXmQS7kcpT8AMabx/Qktfn4oCcdDVCSDHauH8dNY7fDX9/WdPLcDPYtCVbCBuA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Gqj7lVxL5rSgnWGfgu2JbB3wLACd2CfrjFZHiDEy65c=;
 b=Sk1ANW6sWNxFawrDzGj3J415uEfW+M+scnbgYOU3TtYkIWUhPdfIaJF1efKWHFvdf7ZPNaLephFVTdrrPZFFpSnJLK/FfYLlITmpnX7q6o4EgBnItU7Dr4/4DwW+qwOnmmOyTtAKjTbREz+tle56DaOsDJBeYBhYPjvVDzKJPPrGwfLOW4aH+h9oiI/rj3kA4dcLt2PsaPBycKHIvPdt7mNHQkxN3Xk1NfktUMS5pt2NDvEeuacFugB6bdvhYYIk4QCpUYCRu5E0MLETrsnqB2cwd/S3HFtnww8+e9weVXX+jVWEO5xb1dMSw1JT8CJYM+JBd9cVkeNe+FLC1vUoPg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Gqj7lVxL5rSgnWGfgu2JbB3wLACd2CfrjFZHiDEy65c=;
 b=P/JlF/pQUB2WxRTSEVkL7G/l61eWs4mGVyRrl8bfcsAwbHd33vreE9pqzYAxLRL0YBMlMjHtTe+dPXyltDrfcpEazOK+yVevJaTVZCeMxLyAXhcziQp6AUoOdFbelq3fxxV9fqB4wHaYZ7vI9bPqYf9bIc3VdVbbjxCjNfNQMEs=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN6PR1001MB2225.namprd10.prod.outlook.com
 (2603:10b6:405:2d::30) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.19; Tue, 2 Mar
 2021 18:04:55 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:04:55 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 077/117] fs/jfs: Limit the extents that getblk() can
 consider
Date: Tue,  2 Mar 2021 19:01:24 +0100
Message-Id: <20210302180204.23887-77-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:03:45 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 5f79cec2-4790-4ac0-20a9-08d8dda585dc
X-MS-TrafficTypeDiagnostic: BN6PR1001MB2225:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN6PR1001MB22259C4A4900389766762461E3999@BN6PR1001MB2225.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:6108;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 5urDaYP+bRaDkW1xmKDw5cm7LybNWXeH1VL/cO042fv5gJMdG3/AtqRr+ZX4uZRVYNnOuzGVsSdRmRbH6g7/pawYOXDaAYpIt0ytIRjFyYF53kMcW2qkgT1pPfVDza+ITLHMIzj/Vqo3DXPPgrV9UYFQVo3NQKj27FCuYJGU6lQFCMZBWRVwX5anikE7aRLDGGyTyIJl8EzV49yag2z2nrGougt3YKI8N99y2h/hCjk4UnQryucLxVL3ghfVCo4IYFwvzBbeUxw0r2G7pnlkevPD+PyJnAqsjtzcCH+uPSGPJxyMqfU0QatdFS6njfy2pMijpnQ9UIodGimsmgQ819rQFFo4/kk6C0xHd7Hz7kH0kLOTd7i+AmbG1/7pR71Kjn/6KkR9IHUNJaueUJALfXN8sPHeIQdOBjbs3Ue6tr4HiLuq3FAqLEtcX3GI/DYM3HK7WXLZgrYeb8fuRYpppEsBgHwdy84dmk9TvKYrJgpc2PsvBSJLg1uggnbyGm2d2kKoY57hLB+ohvbGovnE/g==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(136003)(376002)(346002)(366004)(396003)(39860400002)(316002)(8936002)(6916009)(5660300002)(36756003)(2906002)(6512007)(44832011)(8676002)(6666004)(26005)(186003)(478600001)(16526019)(2616005)(1076003)(52116002)(66946007)(86362001)(6486002)(66476007)(6506007)(66556008)(956004)(83380400001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?wRcj8q/Ht3tL1UxRNvvsVYoX8jkPNwvY6tsVJS1uDdR+ADP8IDTx6UR4moN3?=
 =?us-ascii?Q?Xo1igeFfY5jnsMYr4jUlU996FA8Av+7D4ZoVdDxzUPRS1tgrJvlOeVZpNKSa?=
 =?us-ascii?Q?kCsBa0FIoWm9LbZZs0Fc7ZtO/ew1l3Z+mPP3VBxI5KPOibNOqqmLOGSgaFDe?=
 =?us-ascii?Q?P7sum46sENRvGSF8OnJ28v1f9aPxLz/diE4pxoqLG2EE6tR+npZODn8QqMSd?=
 =?us-ascii?Q?ANL4nO3VRshpoptVvpaAkg2vcUtXsN2O0l3JcyKi4aCb/cD1x6h8818aPdgv?=
 =?us-ascii?Q?3R6zz30+Nu9HZMeCaLLDjcLUrV9WBpM8BfjMWV151vCAOQatCqNy5ndc2DYM?=
 =?us-ascii?Q?KA0YdYVX8YiX3Usdu8Riws3xe34HDRbmgRetXSQ0Qbic1I5AVTte6qCx3Zsb?=
 =?us-ascii?Q?y+i8Q6CMD/0co3lnMDR4x6+QOSaX4jLBEHEFpp6f0XgQqOuqleuOy6kP8y1t?=
 =?us-ascii?Q?9bQReIoKZjK6Jeo4S3lYoheWJKHUJfTcDTdWY5zPVpqI7aDsn/ZLMU5cPevx?=
 =?us-ascii?Q?bPwYc1KRBUcN9ouRQgokFFm95fpaY0fvWJd4stroMjHpN9ghpG2wImNA5kI2?=
 =?us-ascii?Q?Yobi9LzHhzPd4Ujx/6CIRtNuJ8/YfTg7e4pcKgPGOMxIpdWMRNvl4RUSeB+F?=
 =?us-ascii?Q?B/57HKALnmO1hKM1p0aDmRb5CfjeZ7xgVAVCjm322hfmv36ICEpzEx0s27NJ?=
 =?us-ascii?Q?4eQ8QffTFOXn8j+bMwSi/enn0HYbPx6yIhvcoq8UdOmBFWGnf2XJU5jIGhsJ?=
 =?us-ascii?Q?0HcAcrOlCLemuFbfygRu1sbi2EHY8URFcrKDTIAyCIOnNBz4kkNzDE4G5mwv?=
 =?us-ascii?Q?lzNbdxjmOEikLHLEdNo5r25CVlGMma/D4easTLcs8M4/YBcPlSYuor1vJsKe?=
 =?us-ascii?Q?+OfTgOuSm7BgA0GNUi0Ce2dbWcTX5sY7CXwTmsshO6YKAdqCQD0HKZWxEcUi?=
 =?us-ascii?Q?X0L1GvNkhmNfY/aeIvd4zeIZmvRwynRpj37TXcni9Qdk6dxlbYwBF6bS8k01?=
 =?us-ascii?Q?R4W9uEuYDaWOJCsmPg7AnPRP+JojCqPBuWNQJZoKkvF51sxQ25e4/Bu/9tW4?=
 =?us-ascii?Q?/ZexuFwAJaALU0b51jjuad1RqzXtylOaY8treeiOIWA3p2rRHCMW8PQvPOv3?=
 =?us-ascii?Q?DJ/EBalTOiIfGrjVMvUntnV2y6xGEboFaC/3Loiaohyq5qqVIvP9yW8uBmWp?=
 =?us-ascii?Q?WyhIqMjWisCgAc9/tdMh9zGAGSpy0SrYEM2EW3C3JQKYBPPRcjLBWj+12pk+?=
 =?us-ascii?Q?RThLf1HqlXwfVlRMTnq0YnH9Pn2NTrAlTNcYLKf4aj8FKNOMhsOlHXW6jsVn?=
 =?us-ascii?Q?+RcXcr80uwj4Am7sYzUP6+oe?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5f79cec2-4790-4ac0-20a9-08d8dda585dc
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:03:45.9932 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lkuCgEXCW8B1epiFuP3GU+VR6w0JpuIYGti8tc/l5k9jbIEN8yrC1QXM3AVuaqy0fHPugv131fbR8DGEZxqRUg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN6PR1001MB2225
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxscore=0 phishscore=0
 malwarescore=0 spamscore=0 mlxlogscore=999 suspectscore=0 bulkscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2009150000
 definitions=main-2103020141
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
X-List-Received-Date: Tue, 02 Mar 2021 18:05:21 -0000

From: Daniel Axtens <dja@axtens.net>

getblk() implicitly trusts that treehead->count is an accurate count of
the number of extents. However, that value is read from disk and is not
trustworthy, leading to OOB reads and crashes. I am not sure to what
extent the data read from OOB can influence subsequent program execution.

Require callers to pass in the maximum number of extents for which
they have storage.

Signed-off-by: Daniel Axtens <dja@axtens.net>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/fs/jfs.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/grub-core/fs/jfs.c b/grub-core/fs/jfs.c
index e5bbda61c..804c42d31 100644
--- a/grub-core/fs/jfs.c
+++ b/grub-core/fs/jfs.c
@@ -261,13 +261,15 @@ static grub_err_t grub_jfs_lookup_symlink (struct grub_jfs_data *data, grub_uint
 static grub_int64_t
 getblk (struct grub_jfs_treehead *treehead,
 	struct grub_jfs_tree_extent *extents,
+	int max_extents,
 	struct grub_jfs_data *data,
 	grub_uint64_t blk)
 {
   int found = -1;
   int i;
 
-  for (i = 0; i < grub_le_to_cpu16 (treehead->count) - 2; i++)
+  for (i = 0; i < grub_le_to_cpu16 (treehead->count) - 2 &&
+	      i < max_extents; i++)
     {
       if (treehead->flags & GRUB_JFS_TREE_LEAF)
 	{
@@ -302,7 +304,7 @@ getblk (struct grub_jfs_treehead *treehead,
 			   << (grub_le_to_cpu16 (data->sblock.log2_blksz)
 			       - GRUB_DISK_SECTOR_BITS), 0,
 			   sizeof (*tree), (char *) tree))
-	ret = getblk (&tree->treehead, &tree->extents[0], data, blk);
+	ret = getblk (&tree->treehead, &tree->extents[0], 254, data, blk);
       grub_free (tree);
       return ret;
     }
@@ -316,7 +318,7 @@ static grub_int64_t
 grub_jfs_blkno (struct grub_jfs_data *data, struct grub_jfs_inode *inode,
 		grub_uint64_t blk)
 {
-  return getblk (&inode->file.tree, &inode->file.extents[0], data, blk);
+  return getblk (&inode->file.tree, &inode->file.extents[0], 16, data, blk);
 }
 
 
-- 
2.11.0


