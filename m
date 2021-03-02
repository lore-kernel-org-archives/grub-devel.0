Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9P7-0006fO-3w
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:34358)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9Of-0006C6-3U
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:25 -0500
Received: from aserp2120.oracle.com ([141.146.126.78]:47334)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9OQ-0000FS-5D
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:24 -0500
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
 by aserp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I0OV4101984
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=y4rh2q54c9/ZsgAvj5//PlI3PK1D9FWHAd3wPRS93so=;
 b=opmlMuj8UYvuRwsRbr1jZMvv5EQqQLkn2Frdl3u6UrjwPGVlvKfSWG9pFQegl9lYmEvx
 wF1cwqZLRp3bGTwEmq7Ka4VzsyuXnBUI24ekKIvzXtft7rFYZJZAIdYrvyUaKeP44jM0
 GiQ2b9IPYCjLNzQf6SMfBKIowthL1HrW8VbVSG5+NRD+CcjFGg4t9OrSUl/pJAIZpZA+
 djf5Q0O+403zDuKknprierJtSCwgLjunUoj4WARmlrx/gKKdchw7FMWGEFxKTNI89/Ew
 SVnff9IfER3mLtmZuUH+jpl4BD3+fSYkFrb59MkGfmL7Mi0maWyhKFBRtG9yBYlaacEp aQ== 
Received: from aserp3030.oracle.com (aserp3030.oracle.com [141.146.126.71])
 by aserp2120.oracle.com with ESMTP id 36ye1m8kpx-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:08 +0000
Received: from pps.filterd (aserp3030.oracle.com [127.0.0.1])
 by aserp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I54oN150973
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:08 GMT
Received: from nam12-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam12lp2174.outbound.protection.outlook.com [104.47.55.174])
 by aserp3030.oracle.com with ESMTP id 36yynpgqde-3
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:08 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=C2R4hD6LeUuNTrWtir9IjiSarVn84zLIVuxk5utvg/hViX+wewJOIMSYNGqySA/BTFqjVrVVGpAQMaChj15zU++LS5BfOiy7OSSkRucsPBiSnqn+dUgeICdu5gn3jt/nnlhJKL9IdARcB1mFYfv7orjDdicCJXgCMWEVmTaZNwDMu9AbwwWwh5GWX2Ys3FlpjkdG88VW0vBRaByEBXeDdSswFWU2FUn8cyIQ/pboQ0DeK6G3Wo0joFanyMIFlgQ4+/1you0tb46UqsJ0CvuJPebhOxGqy8hGfso7a7LSr5rhTMBVJ13X1deNtkW+IvbuRgUZT7XfdTSIrf4gP6dyXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=y4rh2q54c9/ZsgAvj5//PlI3PK1D9FWHAd3wPRS93so=;
 b=TILlJrxgtrIQjgplCbhq7bWTi/Cor7Y5Y585R4ZaFPssdfd50t0sf44FKNAa9e5K/sbkVZX6s1Yj+hG6qQcGxrHt+/LYq8JcwRnCkommRv4KFgrre4wzXpb21Q4AYkh8SI6x59aVuytqKrUGK9fOuKqc9pPn5IxraUBSkkLBdTeStOd2VzjNEaKXJe6PVEDp3R7Nk8WS++76XCIJ1fW7tQSPPLrsALR4hbbRQLeAc5Vyv4t6rwY/p2vikMWwg/HJdh9sJZaqYcDq+gIeq0w+b4sU8RjFuxxPu12sPFXaMjWMyj/LlJ4pypPVbp+dBTwemqaGZljYORrqreo1GOLS6A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=y4rh2q54c9/ZsgAvj5//PlI3PK1D9FWHAd3wPRS93so=;
 b=mLSsYaI5uIqdqx82Ax09GDK5s3zD5zZV7kpfqfhCNs30eAdaeSH/12E0pQcQFsbvKaD9KM6lgUN9VJbMcKGz0fPF+za/pKwmmEAWKtibPX97wFrEBig/MtDqFKiJb9NDyp8RUu1wAn8ef0AFqkOApi7gLk5IlALcQAOHBlP8pEQ=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN6PR1001MB2225.namprd10.prod.outlook.com
 (2603:10b6:405:2d::30) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.19; Tue, 2 Mar
 2021 18:04:58 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:04:58 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 081/117] fs/nilfs2: Properly bail on errors in
 grub_nilfs2_btree_node_lookup()
Date: Tue,  2 Mar 2021 19:01:28 +0100
Message-Id: <20210302180204.23887-81-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:03:49 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 30a6d40c-c47e-4764-674e-08d8dda5885b
X-MS-TrafficTypeDiagnostic: BN6PR1001MB2225:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN6PR1001MB22255AA357B1CE9E6B1DDE5CE3999@BN6PR1001MB2225.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:499;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: fgtWmiumk2vi4KHXhf1+L7a1Uz9zYrkFbwZp/AKoDvF8B/agn2KVzApHNXLd28aTDn0+7Zwt0iC21AwGs0cuI5ZxIlCRPeJrQt7EWenMBFpmeLLRPNfV/IzphK6QJHOSV59ncAUAzp3iYBS2xtS1arkjuHap8bcEYiQ2Q3isS0+jw5MK+6Bl20I50LdFQb92TSHa4OOibs/rkKyKib8huz594grR9itSrqDBpVS7CdpoM9eL6BzCFO/1uvjhJMKzUFaqd7et9vcO2zyucwRYTd4jYHaLj9Hj6KkCadwk9zcn28hkPsjFzgEQi5aAq38AGKDJbrWmI4hOE+BA5qNfJGKDP4qgijtBwuVSOtgeBnSHIFLmtLyYJ9gYjoklSj+oqPbBom4L23uqfP4Me9seI4vUJsFZvaOJYLKe5l5GPmn4WZMBbPL5p7QA0TG1v8/8wInmPsqhx6xaczZiqZw42WXbEGIbf4f9Yv2JoRO0CHH+qo2b1gJeargE/5swLLMzjN7+x/vTpKNrHDLZAFYZBQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(136003)(376002)(346002)(366004)(396003)(39860400002)(316002)(8936002)(6916009)(5660300002)(36756003)(2906002)(6512007)(44832011)(8676002)(6666004)(26005)(186003)(478600001)(16526019)(2616005)(1076003)(52116002)(66946007)(86362001)(6486002)(66476007)(6506007)(66556008)(956004)(83380400001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?5VX8iaIWsFq4JupFWyfgA4gdeXb/lxTWHDBxYl7d7Omv5ZGlLOmuBZjfemD4?=
 =?us-ascii?Q?dmcIsQcN/Ba+43gPZy0l/5xmGFIP94LG2yQ/cH5fEUY2vyDAOxr6Pjq9fm0Z?=
 =?us-ascii?Q?REDpt7lJBhsZfFP95ZxgU5jwSdMPI+yWbAbcDvRjom9z6e/C319PhG5oUyCG?=
 =?us-ascii?Q?jKuW8TWOW120l/DujedE6PnJAWXUPV1FtvskLQ4Yi/iepJBeMVCqkl12n6S3?=
 =?us-ascii?Q?O/u61wwUWl8fvbrWFg/QWAS+WEH7d9RxjalcF0/Xh+cQJWbN5go4ik0JV5tu?=
 =?us-ascii?Q?MXZ1J07vX6E6XwDOpn0bIZo8Od0vlGNyhwOMGkO2E8y7OD3Atxb0eLSKMvHY?=
 =?us-ascii?Q?dZMQFYzU+caLxDOwUoKlMGYC502543ZW1Wh6VvLgPDLT60S8mV0ifFTdBvRH?=
 =?us-ascii?Q?Lt/o9/tPnvqY2k3/Teus1jX29QiYa4MRspPXmNbAacnlboXmahyWQ+hRJMR6?=
 =?us-ascii?Q?mu58E9iJrGhp2U1L+cOr/IN4+LBBfM7S8MuU1KqwXFxN1BFMePJ4tQdWeFVO?=
 =?us-ascii?Q?PmmEz2SxwAd06N8NYRKretvyAZbnnHBztkXlvryH4cEQxvNEKSPXvD58Mmam?=
 =?us-ascii?Q?0YpvKNFnJXjpzMoPR8qncYyrMX/BhdnEYqtxOm3SGRF8KZ8vLpQ0W5wZXChO?=
 =?us-ascii?Q?o4bOHVyAjM6pNRnm0DcgL6/QnJumg2zNDFwdiOJi/JntFGT7Uzfnvxsxv77w?=
 =?us-ascii?Q?7U7WGQvjLgQz30nrmcD7CmcZDMG3c9LkxDk+8G9b/FLrEdihv+/LP35kZV7E?=
 =?us-ascii?Q?gH/Z+pN5oIjV2cS4pOPdHvyG8KltwNmUBuAhim6k8xYODy1YF39WCQIvYukF?=
 =?us-ascii?Q?hFSJQVpbMDx+qQoD/PVXGz5vPf+btRV26Z5YqKmcHsuRu328HFU72F1ZJRRT?=
 =?us-ascii?Q?1mkcVwqHOcY59yT2k2/ttgyfqPunnJgGgX10ZekmopLXmYF3qp0WII0CGccS?=
 =?us-ascii?Q?4eNdSlNih5kZUKuZXRJpQhdvg6WpK2MzRYxxBLXihQhHgPbKHeiCpHFUfEvI?=
 =?us-ascii?Q?u0ZiemcOgyzb1z/xQgxEalj9CISDjSqNyM40TxAh4RXEcGMFCHexBy7Bp6Z1?=
 =?us-ascii?Q?R4ky26w6Tqn2RCdlVzInDRnLvczhOhiGHri3J9Zvzy+Qdoji7snM+OUklAk2?=
 =?us-ascii?Q?T6ZXNViGwE6VShSZTpWLF2XjtwkxfWgZjBnPyMrVIbEGKBLA6JzTC9Dly+E4?=
 =?us-ascii?Q?G+87N8QQZarhleHrupOlyfHDL3VGZVncfikJv8eghg2ESCqoTU3LU0vzEU+V?=
 =?us-ascii?Q?jYu9cGwsJ6zQDpVksAPJ/s1VwnHfDPYtiYmuXS7ZR9WgYRm66nOYoOIYJZ95?=
 =?us-ascii?Q?IURxIpwiivsbfhtiZHajFYQZ?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 30a6d40c-c47e-4764-674e-08d8dda5885b
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:03:50.1528 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xvBdFmGffHebo98dDuIBPp1Xwrmq6OSPRA/z9AsExAaBLQXT7TfzAsN6ryH/GqvzJN6dNie7/Ed3i6uzzQqdtg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN6PR1001MB2225
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxscore=0 spamscore=0
 bulkscore=0 suspectscore=0 mlxlogscore=990 phishscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2009150000
 definitions=main-2103020141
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
X-List-Received-Date: Tue, 02 Mar 2021 18:05:25 -0000

From: Daniel Axtens <dja@axtens.net>

We just introduced an error return in grub_nilfs2_btree_node_lookup().
Make sure the callers catch it.

At the same time, make sure that grub_nilfs2_btree_node_lookup() always
inits the index pointer passed to it.

Signed-off-by: Daniel Axtens <dja@axtens.net>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/fs/nilfs2.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/grub-core/fs/nilfs2.c b/grub-core/fs/nilfs2.c
index 7963b4ef5..9b76982b3 100644
--- a/grub-core/fs/nilfs2.c
+++ b/grub-core/fs/nilfs2.c
@@ -433,7 +433,7 @@ grub_nilfs2_btree_node_lookup (struct grub_nilfs2_data *data,
 			       grub_uint64_t key, int *indexp)
 {
   grub_uint64_t nkey;
-  int index, low, high, s;
+  int index = 0, low, high, s;
 
   low = 0;
 
@@ -441,10 +441,10 @@ grub_nilfs2_btree_node_lookup (struct grub_nilfs2_data *data,
   if (high >= grub_nilfs2_btree_node_nchildren_max (data, node))
     {
       grub_error (GRUB_ERR_BAD_FS, "too many children");
+      *indexp = index;
       return 0;
     }
 
-  index = 0;
   s = 0;
   while (low <= high)
     {
@@ -526,6 +526,10 @@ grub_nilfs2_btree_lookup (struct grub_nilfs2_data *data,
   level = grub_nilfs2_btree_get_level (node);
 
   found = grub_nilfs2_btree_node_lookup (data, node, key, &index);
+
+  if (grub_errno != GRUB_ERR_NONE)
+    goto fail;
+
   ptr = grub_nilfs2_btree_node_get_ptr (data, node, index);
   if (need_translate)
     ptr = grub_nilfs2_dat_translate (data, ptr);
@@ -550,7 +554,8 @@ grub_nilfs2_btree_lookup (struct grub_nilfs2_data *data,
       else
 	index = 0;
 
-      if (index < grub_nilfs2_btree_node_nchildren_max (data, node))
+      if (index < grub_nilfs2_btree_node_nchildren_max (data, node) &&
+	  grub_errno == GRUB_ERR_NONE)
 	{
 	  ptr = grub_nilfs2_btree_node_get_ptr (data, node, index);
 	  if (need_translate)
-- 
2.11.0


