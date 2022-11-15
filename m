Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ov0Gh-0001Uk-0Y
	for mharc-grub-devel@gnu.org; Tue, 15 Nov 2022 13:02:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1ov0Fn-00018U-Sp
 for grub-devel@gnu.org; Tue, 15 Nov 2022 13:01:56 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1ov0Fj-0007Mr-W8
 for grub-devel@gnu.org; Tue, 15 Nov 2022 13:01:46 -0500
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 2AFHEvKX003864
 for <grub-devel@gnu.org>; Tue, 15 Nov 2022 18:01:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2022-7-12;
 bh=BZcdAStMi8btpU+NP9qlU14h9VrQiyQkgUDGZ+AMf5g=;
 b=dmSyZjdDB+Gegi3zIwKnsUEKTSJ2w+JOoMuVGRcNJn5PDgTRZpzRdGaTLlDwKyaXT8z4
 XwAPAO2KiaZ31ChUJ8Lig5SS8wcDxBRmOTt1/Xspyc4W9XKChIdPhCxMvO6WPVIlY3ci
 Vj6rfMt4arxvCjzVv4gEijU/HX6Soq81exk3BysvqvqS7M8lC3EbN22wjQY4HUG7nbjB
 PbtzIWQKD+kXDkxKn82VeKK9TfkQe+l9PPZcOnCe3iMKjzndJtJV7Y6qq6jsvUBszwUn
 MSncpXTyvmFppRxIGeK47wwfbOE9LER+iXAxiS8U5i9+PAtDHUL2P7CfIh7iRg4FSI6D mw== 
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3kv3n12cb1-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 15 Nov 2022 18:01:42 +0000
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.5/8.17.1.5)
 with ESMTP id 2AFGgP8W010350
 for <grub-devel@gnu.org>; Tue, 15 Nov 2022 18:01:42 GMT
Received: from nam12-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam12lp2175.outbound.protection.outlook.com [104.47.59.175])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3kt1xce71v-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 15 Nov 2022 18:01:41 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=M6RrpV5dmQqBxNZxx0BdegMaWuXQKXAtlCGafJ7GO3pI1q+o9k2zD2BhYSs/zDENBBzFHcdbicX9hTh7nt5yNV/rmveXw3vUPtCBM14Y7kp8xClz2848mKPZFLQhQzH9WhIJn3zWGTntW4DjGiShavD1CvYj5pmD/kM3x3Mhuxd+kBhmvU2G46emC1v0BddPTBfbHXkjSID31xspKphWhSVI7qsL1Abj/mNVu+sLm4T2LqrD2XCeD+B8k+QcXFKNuzKSFywEiSaAKPqo7jSn5Wj4HNPJrArN04oJgB4EyxT3REBgdWi1klPnnzT/QGR/rJKcieki4qhbSJnZa5tHRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BZcdAStMi8btpU+NP9qlU14h9VrQiyQkgUDGZ+AMf5g=;
 b=POwEhMclszzXtbgTV8PJgz90qTWR0Bc6gXyrDbX3CB55TtO58Zf+VeN2jtEMgvmEXC7YxRpESYlRb4UdsLtw47sS7Y5XmdJtBXGKm/3q2dSBONDZAOF6gbxg63B/gEIo58DGysqER34bz4gkWw7foD8XnRAQ/tIdodPQSzAznPWDjvfIU7i2EQKUouLsJUxrButMgnN2KH+q7yTHQFo6QV5Z1cJR/gr8cnFfUk99vBu0KhrXPgoDl1z3QYdnfachb3V3CrveHnKE1xZXGfeSkbhs7/nlxMXR+7sAXlQBYKc0K92dje5jiYL0qs2k46dhn71qfMwPOrsdCL+EO63L4g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BZcdAStMi8btpU+NP9qlU14h9VrQiyQkgUDGZ+AMf5g=;
 b=Ekh2qCIbUlhii+WhKnua96zOsgskYtZh+2Q7hWnQoO8gtMH5lM6mDRGkTYVvQ4vqrGustG6LWRD5OZqskG0dMdxmkYyt+sx6Xu4JVTus1oXtQbnFFEz6NofTHdGscwrphldvV+U53157DAjTKpu2FvYHzTzQswr1axaj0r7TPkw=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by SJ0PR10MB5583.namprd10.prod.outlook.com (2603:10b6:a03:3df::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5813.17; Tue, 15 Nov
 2022 18:01:39 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::57f4:23ef:5614:96a0]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::57f4:23ef:5614:96a0%2]) with mapi id 15.20.5813.018; Tue, 15 Nov 2022
 18:01:39 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 07/13] font: Fix integer underflow in binary search
 of char index
Date: Tue, 15 Nov 2022 19:01:04 +0100
Message-Id: <20221115180110.26303-7-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Y3PTtCjpSbg2T9LZ@tomti.i.net-space.pl>
References: <Y3PTtCjpSbg2T9LZ@tomti.i.net-space.pl>
Content-Type: text/plain
X-ClientProxiedBy: BE1P281CA0045.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:22::14) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN0PR10MB4822:EE_|SJ0PR10MB5583:EE_
X-MS-Office365-Filtering-Correlation-Id: a742c403-7b89-4e1d-31af-08dac73371ce
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: f12G1uhf39WUKLwaZ3rf97xp0lU5i/WRvnvqMX9wBfJBal5x7EBJdBvSfeeiiC7CeNh/UOjjWh2qt+YU5DI9PEq3ZIOT6t5I5YTdcTfrMDIoYQ5ixBp0AxIiXGeO1l1ug0bibcacXAN1hI5lDX0Fmo/PrIlBUgTUli1tuoLNFYHCpxOLNyUcJ3OtnnxG2H0D1QrZtoQ0x6lKps84ZUcYWttOqVHgMDEK0fbK0Xsr0ZEsw3Y5lQ4nZUfCK33iJUlq5aBW+E+sI5O+BdyYSBJfxZTbeZIhp2ZjqpC1uhkSoYJccvo02w3Y2BbSb5A3nb14Nra3t1/9Yw0Z3NX6XOIHvR1DADxxafoYcFRMsbUSSfhZFT7O31/zHPHw8jwBFE6ZlAWI+N7o6cWorSM2KfVzwQDcbGuYHTAILbK3AmjrKc0Yxip7GRmXcBlnFcIZ/QXI5Wfzn2+VvlW74XxMVKdAC5jS4Ft33P3sLkanspHusT9OBCr6Ofdrh8umcsCQtFGQNzvBjgrK+bbBwO7Eyb+u2YsHDIlhqs9J8E0XgO7PQdWaDVJQemnjVfC8RirWdJprFt0lrb5pS5/giWCUSnvhMzGBG/u90bmwuiaDmV3h3ggRtbBmK+vHuovxjQnwsnRVGjdGQGxRA0JJau4FHBZpxik5tDrmDsndh+nCHSvNf8fIH4PAVbHP8pLM/U2S4HGAFw+Nud5YJ0MzB1Zl/0kduw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230022)(396003)(366004)(346002)(376002)(136003)(39860400002)(451199015)(2906002)(44832011)(66946007)(66476007)(66556008)(5660300002)(8936002)(8676002)(41300700001)(6666004)(6486002)(83380400001)(2616005)(36756003)(6512007)(26005)(316002)(6916009)(1076003)(186003)(478600001)(6506007)(86362001)(38100700002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?9lc78dA3M2By/r7U97XlRa93BBdEWyUpefrccmrf4dr0jfluaH7mxI0qk8o+?=
 =?us-ascii?Q?sEUDv9CiNZINaKzYj9Dd2gXV7QI9+dbGE28bUvKHiUGAZKE8cnY9sN3aagyg?=
 =?us-ascii?Q?xxXtMoNigOd5OFT5Lr1YEIiaoPnpONQ0nL+DZfifFv7MBLoJ4Ryq3Iz7coO9?=
 =?us-ascii?Q?TahYT+f3X4PaZ/I4+94qRu/KuHPRMZ/3L6qA025D1YJUDq42pCT75864nW4I?=
 =?us-ascii?Q?ThdUDzglVefRhsAR/tNqmenQkq+smzTzfZXZJyjfKbI18orrULLR26WQqcuw?=
 =?us-ascii?Q?cNLExh/H70IQV/C0g1Z7+wOpVE5Ivv838lKqtHPPVh6lwqqiKwze/ssvCdBm?=
 =?us-ascii?Q?ALPwkydIUzmAJaiUj4dLdaLi/gEGNtejrs35X8XhRLeKBW6vzG9S8u2ZaqMq?=
 =?us-ascii?Q?4eyH1vGhNjH6twfi17kAj4mAyW5xo+8pG8eSj2eJv7cNntOp9StsmgfxXaZ6?=
 =?us-ascii?Q?DEIYpO0r00HGeMGf3QQYURyFm4yydgJVp5LNs6BKAqq32zsWhHTW0DhKRZN9?=
 =?us-ascii?Q?pDbffp8VDdfzSj5nWzkFxTfQzgGv0rEMi6eoGS80oJCLqBPoBu5g5fmNi6TI?=
 =?us-ascii?Q?8Dfq/SgkW5Y7qHzxu3YdDrv1loCYlgwlII0orKqq5eby+WbG2+p7ekMCnRE/?=
 =?us-ascii?Q?PMT2muZaA21EBxYDnPslOnSOMxDphcECFg9uvNEOJ69NO1yemNNsV/IU+icU?=
 =?us-ascii?Q?IZ7dTfiFKXIWONe6GHRhioIVZmOoK1rmZeuOfIZ1ihmG65HsP0gdN5ePwZ77?=
 =?us-ascii?Q?+KwkzegvhzdpqoZncJVZ4accf57Lq+l10DEEpofOiPwteaPQsMsUwyYPQI+w?=
 =?us-ascii?Q?XBbkFw1DuwLpXREpVyuYzTertTvUA4bjanzC3t7g1Bnf9qtsnOmr+ygNhZ8v?=
 =?us-ascii?Q?UAsEfNy9a1jx/aiEREDuX/0gTrtiT41KsySDmu9DoquarK0MNBA2TjtCb4ZZ?=
 =?us-ascii?Q?xbhuyT1CjZHc2GwACO+wOfIfCT1VMdoOXBfqEc8hcfMU4EdntVQDvIkyZVOT?=
 =?us-ascii?Q?t1AEuP0PWCBy36DWHzd9OtudsEiHoW/N0//uavn2P0plM0oMkSfR/nUbqA2q?=
 =?us-ascii?Q?6pHzhuRhRbEc1rF+KKMgAgmeaeyFfRZoBFGl7+bbHf32fttajDSMDXBtiVue?=
 =?us-ascii?Q?DsOUm2hWqjc9k/N7WWYHzWghjtYa4ciJlRQX1vB++qkxZeMUooPSfRwZdhAL?=
 =?us-ascii?Q?gjtfUMC7JDUFYwbTzpm6RMwKEU7jlaq7qzuXdIqK2srbapuF4J+wKeaAASyx?=
 =?us-ascii?Q?Mif+Gt0hIBDkQ7qZSt7QXlCvujaZdy1CXIrTLhTGrIeAiAcDt32Zk8WfMMr4?=
 =?us-ascii?Q?X7JK1mAfqgIA14YQfqw02gBP9zknMTdyxf1aLX7prIQXz8/BClLPlBAf2QOy?=
 =?us-ascii?Q?3p8OJK80v5Txt4zsICoNQlgH9p2Ds2z8dLGDEwRasavw4UbRvuDIYnXJxL9e?=
 =?us-ascii?Q?f05yDzpdR3iUM1accP6k1E5AbO6OkKodr4YCfLvInT0VM46spwWePDhITnWV?=
 =?us-ascii?Q?uVUSxQfn5DDirsP35o8FTvcE+bCmtwQpwYFrpU89SWBK3D9PBPSuASDWczct?=
 =?us-ascii?Q?JjaycNHgII1jzAYQN0342Z2w5kdCtMrZPw1ERTYy?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: IQ8bda5pPOS6cp9muXg3/5GAWMhWoseoMWxtpGjGQHLcgvted5Fyk6ut5BDsO2awi4hBpGI38X1Tjd3Rzx7nCk9CNwTlqGKQqm5jqUUsAdfW1+iP5XQ0wLqP/Y3luVSvjgTOxPBs1/xh6Cwa/t6NQK8vre69qmn8MvSL79LqNQNMnCCs/alj9pNMdpKBSC+Q7g1Pj2l7XYF6u7uC4nra/sSepLwwWy3sHoMeA7eDM5+w3qutMemu6u9hVJU6twyR2eDZgfwhAJZsRPV+EhYclG/1YRfE0NB1cBlQvT64R4EpQ4U/UOamL2MMIym2qfZvRKEg8tQoMQhZK595+4GS+BmO/4keutw3qwIhUp4JYCZWj0mEZJfOqetgJGgac27Fb5ZYle09X5nL1d2P0bhxS64ecM+SHd9WUQH9mHkhhJWXvxMh0DkLsDBb6iY7DCVaYTDvIUMkXkUho9RkNYy2alfr8R3ZVN4VFOOL9RQoJhpgp+0DPY8aX/Uq2qfQ2Wb7paZ2of5KOH+Zy1CrJfXlAU79FGsHYDEELQ/lvXMDOE4xRDgNhEaN4lIz1aAD8jhbGhsmuxLxM3d210JM/N8ztnP/eomLtY+AxWiBgVFzNoM/neRXDhQ9a3OoXq/ksZTXS82pcWjAqlXcJFswFgvDjGXLzMP940Rh36Cf02lAMREijEiCE41ftrEBZnfVr/vXavGcnfraPoRCiBP/w/PhYdcoeFLWUEqijWHqjPTA0P+/ALSpd4Vy+maNAcOhv7Sj
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a742c403-7b89-4e1d-31af-08dac73371ce
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Nov 2022 18:01:39.3881 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3RPoQI/c8MqPPAG7w/n8A3erbyCVEiWADGERYaSTAvKJ4bLLa+k0DigildGFcG6Nzi2orHoKYN0tzfSJfB1IGg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR10MB5583
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.219,Aquarius:18.0.895,Hydra:6.0.545,FMLib:17.11.122.1
 definitions=2022-11-15_08,2022-11-15_03,2022-06-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 bulkscore=0 mlxscore=0
 phishscore=0 suspectscore=0 spamscore=0 adultscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2210170000
 definitions=main-2211150122
X-Proofpoint-GUID: 8RlN9IHBiM1OV7vPaHs_SDnuTPCFgS5_
X-Proofpoint-ORIG-GUID: 8RlN9IHBiM1OV7vPaHs_SDnuTPCFgS5_
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 15 Nov 2022 18:01:59 -0000

From: Zhang Boyang <zhangboyang.id@gmail.com>

If search target is less than all entries in font->index then "hi"
variable is set to -1, which translates to SIZE_MAX and leads to errors.

This patch fixes the problem by replacing the entire binary search code
with the libstdc++'s std::lower_bound() implementation.

Signed-off-by: Zhang Boyang <zhangboyang.id@gmail.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/font/font.c | 40 ++++++++++++++++++++++------------------
 1 file changed, 22 insertions(+), 18 deletions(-)

diff --git a/grub-core/font/font.c b/grub-core/font/font.c
index e4cb0d867..abd412a5e 100644
--- a/grub-core/font/font.c
+++ b/grub-core/font/font.c
@@ -688,12 +688,12 @@ read_be_int16 (grub_file_t file, grub_int16_t * value)
 static inline struct char_index_entry *
 find_glyph (const grub_font_t font, grub_uint32_t code)
 {
-  struct char_index_entry *table;
-  grub_size_t lo;
-  grub_size_t hi;
-  grub_size_t mid;
+  struct char_index_entry *table, *first, *end;
+  grub_size_t len;
 
   table = font->char_index;
+  if (table == NULL)
+    return NULL;
 
   /* Use BMP index if possible.  */
   if (code < 0x10000 && font->bmp_idx)
@@ -706,25 +706,29 @@ find_glyph (const grub_font_t font, grub_uint32_t code)
        */
     }
 
-  /* Do a binary search in `char_index', which is ordered by code point.  */
-  lo = 0;
-  hi = font->num_chars - 1;
+  /*
+   * Do a binary search in char_index which is ordered by code point.
+   * The code below is the same as libstdc++'s std::lower_bound().
+   */
+  first = table;
+  len = font->num_chars;
+  end = first + len;
 
-  if (!table)
-    return 0;
-
-  while (lo <= hi)
+  while (len > 0)
     {
-      mid = lo + (hi - lo) / 2;
-      if (code < table[mid].code)
-	hi = mid - 1;
-      else if (code > table[mid].code)
-	lo = mid + 1;
+      grub_size_t half = len >> 1;
+      struct char_index_entry *middle = first + half;
+
+      if (middle->code < code)
+	{
+	  first = middle + 1;
+	  len = len - half - 1;
+	}
       else
-	return &table[mid];
+	len = half;
     }
 
-  return 0;
+  return (first < end && first->code == code) ? first : NULL;
 }
 
 /* Get a glyph for the Unicode character CODE in FONT.  The glyph is loaded
-- 
2.11.0


