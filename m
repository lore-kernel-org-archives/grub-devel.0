Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9Me-0002Lg-Ho
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:33170)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9Md-0002I1-4F
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:19 -0500
Received: from userp2120.oracle.com ([156.151.31.85]:40698)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9MZ-0008Pa-N2
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:18 -0500
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
 by userp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122HwuCZ176920
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:03:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=9mw6/RmOfsoLQ7d19VGVaUVfaIu5GRf2608g7gNsxcw=;
 b=uIr27M4af/oWIPSATEHAX+7hLGXzYS7fIVhuS8dPb3E9KPCIupJYcB1gwr1jfUh+Oaz+
 ZMTtdkSW9AGCJCw2uUJCEbtSm3BQiKRkyPHudhOb1YA/ViJoIZElpoS5ykSFLfX+tMNu
 LWyWmAigDFOYq8V4QeE1S/4dUAmpuDlZjb+175mIVIfOLJY+UxjuqENdTtgt59zPI2Kj
 VynOtzeE6YJTqdzIyCUZHkrfpNHbCAFq4/mCzjbpG3AZCzIueYDMiznYOwkKzf8KWp2N
 fo/BIn3tp4XW8dD8w7+WWCl6SCW5i23zHSYMl6QLRwTimu8BdW7cufQKVQdkpYkT0eI9 3Q== 
Received: from aserp3030.oracle.com (aserp3030.oracle.com [141.146.126.71])
 by userp2120.oracle.com with ESMTP id 36yeqn0jt3-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:03:14 +0000
Received: from pps.filterd (aserp3030.oracle.com [127.0.0.1])
 by aserp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I13DR135214
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:03:13 GMT
Received: from nam10-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam10lp2107.outbound.protection.outlook.com [104.47.58.107])
 by aserp3030.oracle.com with ESMTP id 36yynpgna0-3
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:03:13 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=A2yXxP7SIUH/AOPkGAUpVpZiG6nNx7/ZssJsGHUHYRt75zFXADvDkKjR4QccJQNtiNWLC7gfkaoeALMgwmTHMy36WChpbbnNhr+LKHCaTbixiX4wlCBC1mamlV71P8dAGp4kyXU+hdFB3BEd/a4shhHfW8dHZK7jl6AXXhnyKHnA7wzA53aH79cs7Cn7ARgS8ZNhvDfIZMBD1rG6fA/a6IvrjMh+US7bkacYF6llxFGlGhcdY0VejkQFBd+9jR2wxnq5m4O4kBb6LMLBy8u1sOcdgLNcyyq9GRmjIgwjY93IcMGhDHo7ZaTemyJqCdl6k0L2QC2XR/4SBixCHqYvQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9mw6/RmOfsoLQ7d19VGVaUVfaIu5GRf2608g7gNsxcw=;
 b=ayaH8jhcAxiKyhBblvWwOitZMQEelYyAaQudlTEZjn/BWv65Cdp1pxA5wN8GH0qE6SKhM7KYIzMNL45ZvKEkYQzmX5/Prr2AXxqZqC/HX8FvaPk/O/EHfZt/hvVj/6S9nFaVCjQgfej01DK6GO06aWqWiE487Jh9s3f7CjiyeVLirRZ3AztYh4TWZKAW89NGySXhhPygCFnaqYg5jP5tHTeVMQtrGhRywGjxQeigfk9hOdPpMtfscxTSDfluaqYvqxW+caeDzyrcu+IubvnwXFFbuCj9vhbYIt2aTAt+Kr3lcFcbn54YmuqTU0gcfbG3yDyvWKZWgs8AULQK8wCLqQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9mw6/RmOfsoLQ7d19VGVaUVfaIu5GRf2608g7gNsxcw=;
 b=uQmOFLnai+9PcgeryR5cjp72EB6nNCd7Xw+C0fjfAn8f/NZ9wY3JvR9e3u2waPT7w1TA/dDJGI61CUP05iZtm7bg7cx9hiqeqjbAVr6IuKUz2fWIjAeN4iYso8MZK4o3OtnIZ47PCu2tkYmUfXzG9LpYtEAXDBYaMbnp0F9LnyI=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN6PR10MB1380.namprd10.prod.outlook.com
 (2603:10b6:404:45::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.19; Tue, 2 Mar
 2021 18:03:11 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:03:11 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 036/117] zfs: Fix possible negative shift operation
Date: Tue,  2 Mar 2021 19:00:43 +0100
Message-Id: <20210302180204.23887-36-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:03:08 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 284d130b-c5e2-4010-40e2-08d8dda5701a
X-MS-TrafficTypeDiagnostic: BN6PR10MB1380:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN6PR10MB13800B8ED8FBAAC5A2BD8341E3999@BN6PR10MB1380.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:9508;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 46MHTijhuOG+H5m/dMj/Svio7xXwCyPjhBGrag3SaapxS5GyL0vYnsuLvIt5EtLpjSW1vw/p1QEjcIjQJRbbFn4zfmasBPURMAvlY8rivPPbL6q3aes2bQWBEPWiZHsJjTZy8FcdrP1D4/25bYMvxB88Oe290yEy2FcXmmK9oArjQZPULrDLqVqbPaVrT3ZVCVv/ezgaNn9ngDrbBbLMTfcrYiuEIfJ/F8iIoOHCmSbW4d+2Uv/PvRVodLf2a6/g5g31jrvBf/+cJFuHOilTW0d6TII0i89iCaN7MQ4m6zAmb5ZKFCVg/ZtwL8zfdTl71NqB2KxqNd66fN9tVi6VLpvTcmgUCvE+0P6AtKZCLwrg64g4gI6EDjM/sGOtew+1Lj5GxwU0cVa0qBDtmU/3RdprssIcGO1n0uVUaxu1JYkh+IV4oYaE/8XgF2gZwvHDdVF6p+k1mFyfCueh7IjDinIDfrtyIJxIwhSEE4dCRrCdqLhA6uQuf71KmLXQCIXL39MOSt4wHaI5DjfkcbZeZw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(346002)(396003)(376002)(136003)(39860400002)(366004)(956004)(6486002)(6666004)(2616005)(16526019)(86362001)(6512007)(186003)(83380400001)(6506007)(26005)(52116002)(44832011)(478600001)(6916009)(316002)(8676002)(66946007)(36756003)(1076003)(5660300002)(66556008)(66476007)(8936002)(2906002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?q5ARW8z+t8ANPPtsyR8y+NTwR8zZJVwjCmWZixXkpDnlls19/P/NS2fg9WLv?=
 =?us-ascii?Q?piSj29ReRkIaosybZHsuGhRLomCu1/dpxzJH54m8wIOH1+59fadC05ODl0hm?=
 =?us-ascii?Q?EjxqpgSwzPOfk26EJ7n5XykJ4GdWau3BvmmHXmQimZ9RTJPw+wAQAo9/BWWm?=
 =?us-ascii?Q?0l0ry3HaBWwGbO+kyWLF6OIfGL6uPtSdjEcKid0XAkObEyFlVVmfa78upMpx?=
 =?us-ascii?Q?NoAVIJctbxST7u7PUqQDkROHGzDOIZUsjuptGHUuqOBK43drUlfkzSSW1y/5?=
 =?us-ascii?Q?hn7FtW2je5iGRVPy9AeV0Qa9HzOXzo7DGSvsY2gl0Lew8iyAbv1G3cx+AEeg?=
 =?us-ascii?Q?kSCm6qvfDSGttcEO4Gx9K6O6b1/Nnsllg5U9F7s0aLcIp1r+DM76/oeaEZkL?=
 =?us-ascii?Q?NYR/J8qqfwdOYmMsSyhGsk3US+goOd70WmC4cwsqTLaLuXvxeAsAD8+i0Mt2?=
 =?us-ascii?Q?ZIP6LSnmA4cWT6DiVk8i1HLl+1tXNCeemVUe3EaQsT70WgtB9WzSG1XyuSih?=
 =?us-ascii?Q?6L8Tu+3ksMMV3UsVSDcYTt1Nx+F5galeU+PbvArMDDMgetMP9wTC6DHDDqRJ?=
 =?us-ascii?Q?5SCOtmAQv+IzXVXGSwsf9lKJ8tuyEcJrCEN+ywSEfqTr62gDBKbZSyjYgray?=
 =?us-ascii?Q?t2JzbpZvs4PycbbIofeIIhpOkfz777I9nKvq2IYLY4vLXmtHopf3vY5ggYHZ?=
 =?us-ascii?Q?7BqaEkNKwNadJJEg4JfQ+l9ahrh4Fjs+6/DjJKP5ZbsZkOgHkoSDgJ/XKmyP?=
 =?us-ascii?Q?PIHYsqRMhGlzIQtC8UgUs0UjWoaL9uTB6hz/lARMUZgnAk+wR+InE2Gv9/hs?=
 =?us-ascii?Q?JRvK5qDuN6dxwN3igClxyV67WMT7gR2k92uRV53K9oIys3qtD4m8HZcO/Cvd?=
 =?us-ascii?Q?VWJeJonIS8WG5E6ZmpD9mTMikk+4clpf4VayHKR3psUumvR1HRqWfS+twHdG?=
 =?us-ascii?Q?F/Mgm2rxpI7CpRX7Mph9Nq+f9yKgIFu9NtbyewE12JCVVNIJBhlyQQRXRTMP?=
 =?us-ascii?Q?bLDeFd+VG15CAYqcAvd8yyI07zYLYWpnCS+XATsRYkfKyTPlAb8mAk6XcAPa?=
 =?us-ascii?Q?5yv4sFNtdOfcdxqVev3bqvysX40TdBWufyhY4olAL5PMkf2tWOt3RgcMuAzg?=
 =?us-ascii?Q?bwFBvTAiYZCJgNycRJ5zxKmmdhbn0RRCRBmXenMDYmBRDhCFKCGUeuxaLhMe?=
 =?us-ascii?Q?IQa/Yy9haR/rk/6ufxjdKYF/KYfTB90TYQQGRcHnYWWmPy41GlO140PTf2RM?=
 =?us-ascii?Q?XH/Klp85RPLN4otdMG+r/J4y0QNUMMdUpYwbMdcYO1LNIHhtfSLIYVjp44FN?=
 =?us-ascii?Q?l56/ue00zxxwanGpgal93cIv?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 284d130b-c5e2-4010-40e2-08d8dda5701a
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:03:09.5414 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: O7g8fP4GYIDYmWuDaPx5TQ4zr04aA6byv6ygGwbMBjxmOkQbhet2NyXH1yrc3Ulkkkc6jnBuv4sYAIlo8I7zoQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN6PR10MB1380
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxscore=0 spamscore=0
 bulkscore=0 suspectscore=0 mlxlogscore=999 phishscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2009150000
 definitions=main-2103020140
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
 lowpriorityscore=0 clxscore=1015
 priorityscore=1501 mlxlogscore=999 suspectscore=0 malwarescore=0
 impostorscore=0 bulkscore=0 adultscore=0 mlxscore=0 phishscore=0
 spamscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2009150000 definitions=main-2103020140
Received-SPF: pass client-ip=156.151.31.85;
 envelope-from=daniel.kiper@oracle.com; helo=userp2120.oracle.com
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
X-List-Received-Date: Tue, 02 Mar 2021 18:03:19 -0000

From: Darren Kenny <darren.kenny@oracle.com>

While it is possible for the return value from zfs_log2() to be zero
(0), it is quite unlikely, given that the previous assignment to blksz
is shifted up by SPA_MINBLOCKSHIFT (9) before 9 is subtracted at the
assignment to epbs.

But, while unlikely during a normal operation, it may be that a carefully
crafted ZFS filesystem could result in a zero (0) value to the
dn_datalbkszsec field, which means that the shift left does nothing
and assigns zero (0) to blksz, resulting in a negative epbs value.

Fixes: CID 73608

Signed-off-by: Darren Kenny <darren.kenny@oracle.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/fs/zfs/zfs.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/grub-core/fs/zfs/zfs.c b/grub-core/fs/zfs/zfs.c
index b6e1e178d..695e6ea30 100644
--- a/grub-core/fs/zfs/zfs.c
+++ b/grub-core/fs/zfs/zfs.c
@@ -2670,6 +2670,11 @@ dnode_get (dnode_end_t * mdn, grub_uint64_t objnum, grub_uint8_t type,
   blksz = grub_zfs_to_cpu16 (mdn->dn.dn_datablkszsec, 
 			     mdn->endian) << SPA_MINBLOCKSHIFT;
   epbs = zfs_log2 (blksz) - DNODE_SHIFT;
+
+  /* While this should never happen, we should check that epbs is not negative. */
+  if (epbs < 0)
+    epbs = 0;
+
   blkid = objnum >> epbs;
   idx = objnum & ((1 << epbs) - 1);
 
-- 
2.11.0


