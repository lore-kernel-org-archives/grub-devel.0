Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9Om-0006OH-KP
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:34378)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9Oh-0006E5-33
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:27 -0500
Received: from userp2120.oracle.com ([156.151.31.85]:41646)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9OQ-0000FN-2Y
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:26 -0500
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
 by userp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122HwuCi176920
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=9A1/U7C+YabkifdZdnHJYQs3IJvPEe3fdWfnyfF2NPs=;
 b=KdkO4DWYQvfpmNrdjtdz4PSQuCrybQ9vB78bYcAEy0FBB5v2mucpavzfwafMpzFpQ63D
 r26YBOEqzwHrq8vbaHEjEa65Rl2A8x13uAAYGXCTnAi4j5rOykNpSY1NTKhgRRQBKD+6
 0GYO1kw4Ixrf36ZqHgUe4ljs0DvdDf6uCATTbTccdfClVOFBCr5i/TGnRX0SlzwaF8PE
 e7V/KtGHmJjldEXnjwDVsbEHaR1JQ5YzBgQxUW7IRJb8BwOMOABNePC5bpNpWmjduYnZ
 5LZfH/WSsi89Hebvmd8Adf+y+ptiLrHiHrLXWLVQirzhoZChnsmnP0sVX4gdOB+HYo1F fA== 
Received: from aserp3030.oracle.com (aserp3030.oracle.com [141.146.126.71])
 by userp2120.oracle.com with ESMTP id 36yeqn0jyx-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:08 +0000
Received: from pps.filterd (aserp3030.oracle.com [127.0.0.1])
 by aserp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I54oM150973
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:07 GMT
Received: from nam12-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam12lp2174.outbound.protection.outlook.com [104.47.55.174])
 by aserp3030.oracle.com with ESMTP id 36yynpgqde-2
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:07 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=Vsnnhd71gyXpJTXV3hlDYEBP/eSD9ipR/NiaSzhlh9h5wxLy1EmeugksoZQVZkMJfHuZXRumeP1TQTcCSXmI94LAaug5+ciL74Wl2aBXOaBAlYCeGn6J/THhkkQx7tBU08UzSPep57P3dyrChhH5NTqJpYueuqierhzKhA3fppmC6cof3RCxryMgmYAGdUMXsQr9xZS9O7D9qLIQ6VsIWKcT6qCuhuqyl35R25d5n3x6usX7v6j86dYEibWM6s5c/sONJBfygnR8pt8F+FGDbBiWFLJIv1YvvSuAhDqV+AL3xqTbXcZ9vgDUV75mwJ7R347eWkCFCekhdi1iEtkttw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9A1/U7C+YabkifdZdnHJYQs3IJvPEe3fdWfnyfF2NPs=;
 b=MhzAJKdsMm5QqoQ6NKXnuCVCYUk/m3ub1m6iO2l/ZIdxc2xiUlpgoj61aLS8pEjBA8n7U/xECxr71VyTpK0d15KOTUD6p+Atfmzn/wiMQhdb/Apoz8pOCRQg1d+SDtxhYDw+ibHMOqyuP0FW1ho/DVcEb2VfJHCD3mux1biBEFipXQI8NrhU3JL156gJG8+2V1BhsVXrETLD3fi292DXML+lAGEelwinne+7HticF+krl9a5lQYeHovwC1Wj9vO+ZCZZvGiYXHGV9QDPnstUrrypBS1ocjm2MedDSKAqm1sAfQ/PYgVbqoXhw3DJ/NOo6WQ2rF8coCrm2qJ//EkyHw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9A1/U7C+YabkifdZdnHJYQs3IJvPEe3fdWfnyfF2NPs=;
 b=G3GHPJ5lgbUNk8CWrUbZ2kAXge1NmTqeD5HdOrFsGSLWfsI40P/rmVGrYLjE59HFS4h/PncwHRrJOTWuRhXASdoZaNrsVlN6oHAUOIp5JGr7Qpe9rbWOKy6r8yATFfwAU1gKZA4M18iQD6q0ncuFQS5ii4GG5L26MCTgqqykZG4=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN6PR1001MB2225.namprd10.prod.outlook.com
 (2603:10b6:405:2d::30) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.19; Tue, 2 Mar
 2021 18:04:57 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:04:57 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 080/117] fs/nilfs2: Don't search children if provided
 number is too large
Date: Tue,  2 Mar 2021 19:01:27 +0100
Message-Id: <20210302180204.23887-80-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:03:48 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: d5267e17-6042-4771-0450-08d8dda587d9
X-MS-TrafficTypeDiagnostic: BN6PR1001MB2225:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN6PR1001MB2225714CFC5253C95D4DBA8CE3999@BN6PR1001MB2225.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:403;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: S5F4iPXk6fXHab/v8RgpJ0TE8pvpWXZ2wy88+F7GzXskm8mrzIsnEF8WehIrHVpc4NSRMp4f2OubM8+SWuxPdQjIsdZ9yAhsoQbwu5Swm7thp3EEoIE45ktKoUa/mMaP6vMRQGau3EF+rXd5ueANk/5SZ4gTGDoL2W7M7M5mkGXwX1mf7dA7ssEKgezD8bnom3WeeqNMSgGA7lEr9joYntTR3ReqfA94fQqNHX2Hdys3T07XQzZquEugVNUDvr75BDkdYkq6edW4PNb+ZzcSkzqPIn63qmlcRVYg3HsyJEwpT8MDxQvFYnsQadXEbF1tNNEjQ+GTSyrCK0nfgRBhKHnd0ECJuGoa/ODWL5ZdiFT0UEMmKsM6JYIVVKBHe39DHPBeTlOi5Dj7PULas09nGR4szVg6ELeo8Yz6G63dYVtAyvABuV0Oi63nHGvHO3jyPofVUjfSIXUIWpaPpqWp5vSspelDSZojylUXQXn7T+eH0UzuyV0BzB7h/OzUmHykyBJEKRX7zqLI4F7DBiIzvA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(136003)(376002)(346002)(366004)(396003)(39860400002)(316002)(8936002)(6916009)(5660300002)(36756003)(2906002)(6512007)(44832011)(8676002)(6666004)(26005)(186003)(478600001)(16526019)(2616005)(1076003)(52116002)(66946007)(86362001)(6486002)(66476007)(6506007)(66556008)(956004)(83380400001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?gXEMCluiBdidshYpvYuvG4ifYMCFD1qBnXTOr90BYlT0mqYToYxL7A/7whh2?=
 =?us-ascii?Q?cOvK1PE7I3PmxPhEcOVQVsThnGOb1Ucq7dqMEgj+TBaAPXXw6FnJ3NWSavLv?=
 =?us-ascii?Q?Xq+ndgy5/BZZa4ZVChhb8MhQ+xzqQn8NbAvIQM3bpjCetz3F+PxPOe72Nthy?=
 =?us-ascii?Q?E+6vETHFXNrFIVSCpUQz/Y8aFRLx3eKNhO9FPdy0di74Em0BS2Ac3ursaauU?=
 =?us-ascii?Q?nqn9SjgEbWEJXHBj3R0LFiVK5NzZs0FkHMY8wqb1rMsfLQ89RYzWllcn0dyD?=
 =?us-ascii?Q?S2ljo14b+wVJ/NcXERMzwlPn82U9j/U3bbOGG4YNP+zB0LjLQvBo+ZNZHrG9?=
 =?us-ascii?Q?TP5o6dbx73zgdPLlL7MkREAkMj6iWTJZxsdRXmg+0RssGiq83hagBWeOHeBN?=
 =?us-ascii?Q?j6wTBWkuEJbjoO4YGeXaqtScVYRSLFBXo22aOZQggnarS4S8nhgPi+3iICrV?=
 =?us-ascii?Q?qVnk/mKmn3d37f/sfK6nPi/V6ib49UqeSyHZlX2q46NCMY6HWTkuBAiaPRc7?=
 =?us-ascii?Q?4Df5bE0wf8tpG8RKZvstwLz80fWolr/Z4ghed1Xy5E3/2F9L0pCtHPjBKYTX?=
 =?us-ascii?Q?9M4ClTnhX4p42tDpC0xF+5r9pw38qxyuxr7hXu1RlfwBlyxEWKRIIy1+RJ+j?=
 =?us-ascii?Q?iIkWOXnFv78iVPI5MJcyF9YECNRfyowZDeMd5BHP12y2Fqd3MsXEyFbkeHu8?=
 =?us-ascii?Q?fJFTYdjMdIWQdA7HRno53Nf5WSZfXzBF8MugUNCJ9qZwEI7s3fiZhnP4UA3H?=
 =?us-ascii?Q?2YVadTTRtTqgl2YXr9V3ePo6zLhklpiAab31fNL1UXDBuvl8c7qWcAkrJRuy?=
 =?us-ascii?Q?lUJZInD9JX3te4gqiaxQISlyiEGtm2e/4xDQ8BZOuPmq+K50BvXsvham3FHZ?=
 =?us-ascii?Q?iXlDuhm6B9FlQeykPHSmtHwinqDBhP9+GFkpQRyBrgFEep0gcucvpVCnJQb7?=
 =?us-ascii?Q?f9saIzHjPBExPzb1iB2fnpgZSkwiS9VhmWIohYhgsRHe/QsVsruzeJ1ws/VB?=
 =?us-ascii?Q?9cRTuK+/ABH2agcZKy79TbWezoqkZBYk4Yn4HvHJ6q61YfqNXE4+9EARruWD?=
 =?us-ascii?Q?R3U/yNNxYSk+rsiMNhPsTW+avY05Iiq9W9qorZIBvPx/ZM2l+Xfvt/4WytaU?=
 =?us-ascii?Q?0s9hqA7lDyZ6UTXcO7lsuoEFruHSMOIOwu0NFQSsA4HjAzQ9bA6gTZKUyhKc?=
 =?us-ascii?Q?Nsf+xis+Y9iST7zMlbCM+PXqivytC3M4ipaCuGzPxIJKP5WQnx7aI8vX41Qy?=
 =?us-ascii?Q?dz/XQow507vVgXNXsO4bXKiPZvjcygCmfBWtsTRdQ30VysXJTMng5yDExFpt?=
 =?us-ascii?Q?kEI5lEUJx24J6m9A3ts1hVWD?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d5267e17-6042-4771-0450-08d8dda587d9
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:03:49.2673 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: geEcr1437T6dSiaZFNe7W6p75fF6X8gPn2yccDNRzSEPkmkCvjQIP8Mo1HxzFeG7qEFFe5MERL2OAlHsABu/Mw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN6PR1001MB2225
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxscore=0 spamscore=0
 bulkscore=0 suspectscore=0 mlxlogscore=979 phishscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2009150000
 definitions=main-2103020141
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
X-List-Received-Date: Tue, 02 Mar 2021 18:05:27 -0000

From: Daniel Axtens <dja@axtens.net>

NILFS2 reads the number of children a node has from the node. Unfortunately,
that's not trustworthy. Check if it's beyond what the filesystem permits and
reject it if so.

This blocks some OOB reads. I'm not sure how controllable the read is and what
could be done with invalidly read data later on.

Signed-off-by: Daniel Axtens <dja@axtens.net>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/fs/nilfs2.c | 38 +++++++++++++++++++++++---------------
 1 file changed, 23 insertions(+), 15 deletions(-)

diff --git a/grub-core/fs/nilfs2.c b/grub-core/fs/nilfs2.c
index 20053caf5..7963b4ef5 100644
--- a/grub-core/fs/nilfs2.c
+++ b/grub-core/fs/nilfs2.c
@@ -416,14 +416,34 @@ grub_nilfs2_btree_node_get_key (struct grub_nilfs2_btree_node *node,
 }
 
 static inline int
-grub_nilfs2_btree_node_lookup (struct grub_nilfs2_btree_node *node,
+grub_nilfs2_btree_node_nchildren_max (struct grub_nilfs2_data *data,
+				      struct grub_nilfs2_btree_node *node)
+{
+  int node_children_max = ((NILFS2_BLOCK_SIZE (data) -
+			    sizeof (struct grub_nilfs2_btree_node) -
+			    NILFS_BTREE_NODE_EXTRA_PAD_SIZE) /
+			   (sizeof (grub_uint64_t) + sizeof (grub_uint64_t)));
+
+  return (node->bn_flags & NILFS_BTREE_NODE_ROOT) ? 3 : node_children_max;
+}
+
+static inline int
+grub_nilfs2_btree_node_lookup (struct grub_nilfs2_data *data,
+			       struct grub_nilfs2_btree_node *node,
 			       grub_uint64_t key, int *indexp)
 {
   grub_uint64_t nkey;
   int index, low, high, s;
 
   low = 0;
+
   high = grub_le_to_cpu16 (node->bn_nchildren) - 1;
+  if (high >= grub_nilfs2_btree_node_nchildren_max (data, node))
+    {
+      grub_error (GRUB_ERR_BAD_FS, "too many children");
+      return 0;
+    }
+
   index = 0;
   s = 0;
   while (low <= high)
@@ -459,18 +479,6 @@ grub_nilfs2_btree_node_lookup (struct grub_nilfs2_btree_node *node,
   return s == 0;
 }
 
-static inline int
-grub_nilfs2_btree_node_nchildren_max (struct grub_nilfs2_data *data,
-				      struct grub_nilfs2_btree_node *node)
-{
-  int node_children_max = ((NILFS2_BLOCK_SIZE (data) -
-			    sizeof (struct grub_nilfs2_btree_node) -
-			    NILFS_BTREE_NODE_EXTRA_PAD_SIZE) /
-			   (sizeof (grub_uint64_t) + sizeof (grub_uint64_t)));
-
-  return (node->bn_flags & NILFS_BTREE_NODE_ROOT) ? 3 : node_children_max;
-}
-
 static inline grub_uint64_t *
 grub_nilfs2_btree_node_dptrs (struct grub_nilfs2_data *data,
 			      struct grub_nilfs2_btree_node *node)
@@ -517,7 +525,7 @@ grub_nilfs2_btree_lookup (struct grub_nilfs2_data *data,
   node = grub_nilfs2_btree_get_root (inode);
   level = grub_nilfs2_btree_get_level (node);
 
-  found = grub_nilfs2_btree_node_lookup (node, key, &index);
+  found = grub_nilfs2_btree_node_lookup (data, node, key, &index);
   ptr = grub_nilfs2_btree_node_get_ptr (data, node, index);
   if (need_translate)
     ptr = grub_nilfs2_dat_translate (data, ptr);
@@ -538,7 +546,7 @@ grub_nilfs2_btree_lookup (struct grub_nilfs2_data *data,
 	}
 
       if (!found)
-	found = grub_nilfs2_btree_node_lookup (node, key, &index);
+	found = grub_nilfs2_btree_node_lookup (data, node, key, &index);
       else
 	index = 0;
 
-- 
2.11.0


