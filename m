Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9NN-0004O5-3b
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:04:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:33558)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9NK-0004J7-Gq
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:04:02 -0500
Received: from userp2120.oracle.com ([156.151.31.85]:41066)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9NH-00005c-PX
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:04:02 -0500
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
 by userp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122HwpC8176871
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:03:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=MZT726V1nqmB1+0DQWoIgG4F1fa1zAmxfH9CO/Zg3vM=;
 b=h1GrA7ZGgXM8GnQNNXjR1d+/vA6HluNWgeM8O8iJe1UDDqU3lSYBPeAp4z3/7kk0A3LX
 Y+jBYcBUFxFTXVpEzXbk22boV9WySV2LyglmvXQbHP06BZ3Svd/dyZ+Y2l6YVr5XC4uG
 0P0Thd2aaqCHm7WkxDvmcNzXxWLmuQJjNK47D1chC8y375LFwJ/uKatOnYmywqgY/8r7
 9uYCE+o27lUl/3E8vN9bpVRpU+2sOZk1vJtQ836M7i1+pIQBlzRukq/PSQsSt8ZGJ73i
 emvBGE1FhJjV6IQ4rJxBpZLtzEkcjHhcblnyYDmuPq6JCZ9ai+McyasGOkQGvOXO+A6p 2w== 
Received: from userp3030.oracle.com (userp3030.oracle.com [156.151.31.80])
 by userp2120.oracle.com with ESMTP id 36yeqn0jv9-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:03:58 +0000
Received: from pps.filterd (userp3030.oracle.com [127.0.0.1])
 by userp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I0xcO172910
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:03:58 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2100.outbound.protection.outlook.com [104.47.55.100])
 by userp3030.oracle.com with ESMTP id 37000xc0du-3
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:03:57 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=kaG2v0g8Mu2gR07pmwSibVDuG1A4K+WNVUxeZanh40RLOa8tirwXEEgr1Oedjf5OMSRhI5koe+zLXIqW8MQpAmK47UDT0tC+tXqFDZXUBOzzTZ2kGvz9wozho3pczYsdxqgyuPhaN9SUMigmnwmfAoZR+8qY84OdNhsgxkdavRIg7U9Oh00klAW5N0elnsldRJATRFZ10LY2Y9PGQOXih88s6+qWfKitAUbiu7Y9CjbUmO7t4X7QaYAhNi734/fxXoEoopWlb23B9flj4/spz4Eohg57AMao5jdzc1QYSogXOM01T9Xmhl+wNtb/feePwGjkwocrdmrnIJpMi+jxTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MZT726V1nqmB1+0DQWoIgG4F1fa1zAmxfH9CO/Zg3vM=;
 b=LSBLH0X843Oqy9xpUYHzaNnJKdKYoxW7HcroGDozsfr0lrq+maTJtSkrStm0QtCdDjJ3oXz1SY7dPzFGdbc1bxMfjsSF1JcBBtTHJ7xhtIGdVOllPxd5BksGFEqbZF/GiiAfLtZNA9NiPzj/emYIDN3U7Qu4LGqndhLmm/KefjuO4SYOp8sa/6eQNT+VbVNIiDtBNcRGgVJDlCjLtBhEKTATPOTDdbDmtylBU2pK5t+dRQWQK4q98OqWDqa9tS07Z1VLgThdBaizAfaoZO2OMMlrQZQdBaxQzjbrQQtb5LWFyeyRxus8y3BGQmwZkavQO5ubQSmm4Z3Yx3q9JzBvRQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MZT726V1nqmB1+0DQWoIgG4F1fa1zAmxfH9CO/Zg3vM=;
 b=obctLofdhTql0QqF2O0NSa+jAIwwHnN7vg3erM/3u+R4jT9MMw0YII3IaCXZxR7zOj2kAjbXCz/S/ko0hDXNoQxI7GduBd/eSiOmEjZEQ/TUkcRhkpXM9VtLkw4do7pDscK2uq+Extl6dLW14JU67K6g/DWYeDW3K2M0sfe/ZPA=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN6PR10MB1314.namprd10.prod.outlook.com
 (2603:10b6:404:45::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.23; Tue, 2 Mar
 2021 18:03:49 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:03:49 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 054/117] loader/xnu: Fix memory leak
Date: Tue,  2 Mar 2021 19:01:01 +0100
Message-Id: <20210302180204.23887-54-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:03:24 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 2d4d96eb-7762-40e6-e73f-08d8dda57956
X-MS-TrafficTypeDiagnostic: BN6PR10MB1314:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN6PR10MB13149109A6780CF769F7F628E3999@BN6PR10MB1314.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:8273;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: zgJSCvaRlccmsMMuj/PMVWg/P2lL3t8uONzLinE/cFW1k8JZ8kfO1sxqA9w88/7IkLsdFGO5BCodGbt8BPYCSS1ypZQ2DS5p5p67ELbBsp7mj6MRtpF+m417moyqUAxAy379vIQfQWDDzIwCJxYxkKyUTv2XMFHNRWALAPiZOL5MHDSMIVRuA527OAywbh5sSl34OFvL3XO21kZSQpG0kdH+B4QxQncFD+S0l8x4Ohy+jt5EF+dGB6mzg3tLiTDZmGclBIBVsw3k/6a4hQi6v0DNDSvRLCSg10I6QQQ3vxdMkHO/VanSdQrq8qsuwfTvMrMD9HKF1/i6anZIY0nSWI5GJwzq9b5856bxEB14jYA1+Yq7gQv85w2kVEsiPZMKGSPbO2NPYfrwe8vRK/bVk3jiN4D31ztxljZ7XsrZByMVDoW7R3aQebTovIfGWT85b6u/vBbQX0WunEloa1IS46vA0icdxB17Jo0U7hT7yKVaBvWZcjJP8tb4eCvEtzZZT3+bbV6vvzmGpXuPzusgpg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(136003)(366004)(376002)(39860400002)(396003)(346002)(6666004)(86362001)(6512007)(66946007)(478600001)(4744005)(83380400001)(5660300002)(36756003)(66556008)(1076003)(6506007)(6486002)(2906002)(44832011)(316002)(8936002)(186003)(52116002)(6916009)(26005)(16526019)(8676002)(2616005)(66476007)(956004);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?M/d+2dF5KJQ3ZENp7JP5Tx0FX8hxqfIKebkWm1WARIoQTxMiJ0XAQ3HkkXRg?=
 =?us-ascii?Q?Z2Rn9YOtJGYRLb4HiZW4vuvN3DcoxX3PT9q/6KfxVj8MNvlEsBrFC/YQOvKp?=
 =?us-ascii?Q?ZKoa1lQw2hZE7utzWRIdHCX7uLmDZSYAk7GYYT0PiDTrOOa/gesMMBRpWxLP?=
 =?us-ascii?Q?nTGMb0hnxKC8r4b02uzUcveVsIE3riSgdSgAH5VZwqh2y/64HcCHKec/qdPY?=
 =?us-ascii?Q?ZC8gbB6lejWkcIw3DAHmhQYr2v04NLM6LTVSD9eF4TUIWC3TSYhmtpq2oe9s?=
 =?us-ascii?Q?5X+dvNvYFIZOMlo00OpJtvqe1V4bWaF3GIOtKlRs21Wh9CTkLHhXz5f9KQvV?=
 =?us-ascii?Q?v6IsFb3J1PrLyQTTX9DeEH+DPDD63Jo5wSOp1z/Zt/KP/BD6HGvXrpAr4WEN?=
 =?us-ascii?Q?y2CKADO2RhAQ2PnyoscVA4dxg8iUMYmoaji+i4QY9QWh9UHYeMdk363B2AfK?=
 =?us-ascii?Q?YeUXpDlaghnLKxjKEM0z1wDRw/6wfuqBm/XPdBjcLaV9xYvZkdfDWcNJF7oq?=
 =?us-ascii?Q?iFNcte5kIfs8buyOrvewX6cseB/WI6Yb8zRDJv9l3W7s0WOeChVfSKN+Oxak?=
 =?us-ascii?Q?42EshQAnksPYPGyU/ve5xsI8SswW39YkVzQCrwiRq/GWTdV9ki67nnmegGXK?=
 =?us-ascii?Q?y8ZJk4WSgSO6YlZShdQiRPiMmVhQWHlrzHm7QUxk2HbDUSFb2Q4BZxKE2/UZ?=
 =?us-ascii?Q?gtsKPCmq/kmbXp5aG6ANswhRpbC3k25fkb/70lW0vwrDpfQV9lsmqbU4IKEQ?=
 =?us-ascii?Q?o6HwUKO9cBK+cc9IMIhgyBrmxizKbylY2wtFrhPOPfMOrrH2sanAuut2TIzl?=
 =?us-ascii?Q?W2EaVFxuJcxAt9QzXYQY8yDL8Qr+38ISWJAY1ZcqWA6pxcBuWZEKCIIUn3IJ?=
 =?us-ascii?Q?YakV+GBPlaskAd5W3NOvzumwGv2EhmSux7bUQN5LC5ODCJGtNQfFK0g8kCKA?=
 =?us-ascii?Q?M+iRCh9B8jR5fn8x3tlLhXspl4HOtSyz1TMkWHm9WO9GSab4+OfdV6/o+2nk?=
 =?us-ascii?Q?u7F8O0tgMT5lPoKZy0WgO8NvNv34kTyrUZNx1xj/S1WmN4eXiS32JKJfjASR?=
 =?us-ascii?Q?CpVDrcM2F6Ias+VL+RLFLXMYbURSIbff8JxWd8xfaeynW/P8q7//sFbtvcPL?=
 =?us-ascii?Q?SBjoPUwH5/L9WV2vLRvb8EMqeKbY2Ghu2YI7d0qT8yE3o7uHCIpYkEALlaUz?=
 =?us-ascii?Q?ycuUW5pkKmovkowQ2nKFdDYaN513YiJDoQLTF9Wo9rIPMEdjonkLP/IZ1UGf?=
 =?us-ascii?Q?zG8SClESm71/K9CxCCSjNT40K2KAKRXLAXPzsSLVbyHbcFDG8/8M6B5nQMZI?=
 =?us-ascii?Q?Jb7g8XHAKhqM22ph8eoJ8HrX?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2d4d96eb-7762-40e6-e73f-08d8dda57956
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:03:25.0094 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: b7M6OryZqjq/nXe1gtEj0Mr7IjmU/y90F2UgoIuWV4aZRe/iGnsPaz2D+9bpiZ3zjzWijHFGfvriYuy8+5bHgw==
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
X-List-Received-Date: Tue, 02 Mar 2021 18:04:02 -0000

From: Darren Kenny <darren.kenny@oracle.com>

The code here is finished with the memory stored in name, but it only
frees it if there curvalue is valid, while it could actually free it
regardless.

The fix is a simple relocation of the grub_free() to before the test
of curvalue.

Fixes: CID 96646

Signed-off-by: Darren Kenny <darren.kenny@oracle.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/loader/xnu.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/grub-core/loader/xnu.c b/grub-core/loader/xnu.c
index 44fd5a979..eb1446251 100644
--- a/grub-core/loader/xnu.c
+++ b/grub-core/loader/xnu.c
@@ -1391,9 +1391,9 @@ grub_xnu_fill_devicetree (void)
     name[len] = 0;
 
     curvalue = grub_xnu_create_value (curkey, name);
-    if (!curvalue)
-      return grub_errno;
     grub_free (name);
+    if (!curvalue)
+      return grub_errno;
    
     data = grub_malloc (grub_strlen (var->value) + 1);
     if (!data)
-- 
2.11.0


