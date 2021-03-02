Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9NJ-0004Gt-S5
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:04:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:33492)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9NG-00048M-FL
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:58 -0500
Received: from aserp2120.oracle.com ([141.146.126.78]:46660)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9N7-0008US-GM
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:58 -0500
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
 by aserp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I0JfJ101958
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:03:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=g3l8STK/uJs2KFQavUuCWd+frdI//0imvGDkrkFraME=;
 b=suf/nugW49aLAqVmWjRStj3/MHhyCKqj3RoOXXRTLkDqWxEMrtc+XIpSmiM/R/hA4Jmy
 0qpF39aN26QwSIgSfgW9NElaLQmtjAcGbNnR9bhj6M7f8kwjugmiz7N/Htpv8wpBcZh9
 1A3jiyzug+qXPupO96QGgf3kXeJ8xsLNQBr5AhmwtLshKU5/Mv+HtlMAs9HnmKMwZ67e
 nkYCaW5cg/xdRm7rnCmHnTR4v6sB223UlV1BIvPjonnXafjbc2MTrZY+KGuKjEQUm2qX
 X89EsA2MDrW/NzvmRXwtF4opNlwl635s/PZ6sP1WXQnrx0qk4YzGfYu6SpHC550FuP2Z Aw== 
Received: from aserp3020.oracle.com (aserp3020.oracle.com [141.146.126.70])
 by aserp2120.oracle.com with ESMTP id 36ye1m8kjv-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:03:48 +0000
Received: from pps.filterd (aserp3020.oracle.com [127.0.0.1])
 by aserp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I11u8177161
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:03:48 GMT
Received: from nam02-sn1-obe.outbound.protection.outlook.com
 (mail-sn1nam02lp2053.outbound.protection.outlook.com [104.47.36.53])
 by aserp3020.oracle.com with ESMTP id 3700007x9x-8
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:03:47 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=XaGgcqt8rNUpBau+8UTlfTXP2f6QBx3hyRJT6IhNhg0V0ZCgzSGkK0Z0bWsJXYc+pcRA1L8zHbIz7jJadGjWAY6a273hZ2wv+i+kdUbVQGik8BpGW9x3zlBvDUUk7GhCdnPXluSPfQbI7BZq++vH2E1T2ZPBomlGu4YvVODIKc+t7ZYUELxSnAbxwU4p9yBEoxsHgpbnoQBXNT4sowKv2xlUzKEp9mlqaaBktK6CDcRh1KvtFO8QRVsqmmGYft9MvOXE+L5Wud4vNuFdxJNnrRknLrS35iiuGPVTVWJ2i3POu1sSs6IgpWdWAdybwwtVNbcgwwsQde7GUrEGOtF98g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=g3l8STK/uJs2KFQavUuCWd+frdI//0imvGDkrkFraME=;
 b=ZVMMuOvTAdblff9zGN1zdZV6Da0eThqtsmHnTwsiEBGl/vkS1EvyFkBJ7FNgNDpPuknaVzEtrlpK7p/Tt+lAhaCIO3sYiOGb0UCqcWFppgaqmuIFaOInNSisMNhJzeDIgKiHfuiHIYjPU7Xc0XeKo52IiLK4eVLDNd5kDzBkefp464qCoG5yj1YmnFLeH0rqEj89+U8H9dK9XT//Rk8sjTgqbBbsLh/gkpGMnTH16aiiC6S85epAdbFJJzJ7TmIVaDy9Tx/anpgcJWhtSNpMB61GIaQD8TCSDSX3A1bGL6v4/cjdA1sCb4ByjOVb4wRWwU5IGIiLiJ5aBjoaSZWlIw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=g3l8STK/uJs2KFQavUuCWd+frdI//0imvGDkrkFraME=;
 b=A51EijpIYpb6vjpRP5TrnynOjkVgeCYT4GVjaKwKJipqwXtEO0Z4GrQD+mnyhCpfUPo23pjTWgB/pkdadzK3i3yWM/cLYnmQRm4wKFXv2VEFeiOpqPhBDPP3IVqMZQGYc2dCu17Cgp59+iqxR36PjlaygRRnDWqVXNqkXWCqVOA=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN0PR10MB5192.namprd10.prod.outlook.com
 (2603:10b6:408:115::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.19; Tue, 2 Mar
 2021 18:03:46 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:03:46 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 048/117] video/fb/fbfill: Fix potential integer
 overflow
Date: Tue,  2 Mar 2021 19:00:55 +0100
Message-Id: <20210302180204.23887-48-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:03:19 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 2e826102-35ec-4de9-4bbe-08d8dda57646
X-MS-TrafficTypeDiagnostic: BN0PR10MB5192:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN0PR10MB51923A3EE6B41BC1E677113EE3999@BN0PR10MB5192.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:2512;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: zfEzvLO1VnUFGmn6lLPKf8Sowu/hoYShrIjqs1bWWiwIyliNYTy13OkF+V5kUTOsU/mfmkNrp2/7M4t3FEBMUMDC2aaBrjNw0Z0B7B21dJukuuopZQDfzITDmbLKVaCCEkCBkyNhNsvE6RVptfhSi9c1LexR9fgkxl6FZxThoBJiwhRQLuTh2RGttzKkHG7MejdvB+ueImtPgvaPbhEWWlFr4ed74jW0zcf28kiNr+m5nBo5VxiIwgkX1HCcyPKE3nUNSlp/fZzmLCP/cLHLsUvqXiDsUT1QCA448JTCVvvbv//jIy+c7VCsZk+9YwSw2uOvmb7K5/wX+F62wGbYyUfhZT1NftH6NANKGah1+UTfX4mHvtO1JDcuRubtdKZb5JMZEjxYDzE4PPTY0Mk5RxWjfXuv+HcsCT6XAdHhlqolBXHfE/sH/PIp0c47gRgSjae2P3TzTbNkNNv6uys7xRBUCnwJao2z9hK/7Df5PcUoq//nd6CoMXgAHCe96+E1MeKmfABdHKpYD6SL6EU19A==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(366004)(376002)(136003)(346002)(396003)(39860400002)(6486002)(478600001)(2616005)(44832011)(956004)(186003)(1076003)(16526019)(5660300002)(6666004)(26005)(36756003)(86362001)(8936002)(66556008)(2906002)(52116002)(6512007)(66946007)(83380400001)(6506007)(316002)(6916009)(8676002)(66476007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?TCheCHF6yWoXvjzpoV2j06puhg06wUtts27RWzNsgHC6ArBmzTrM96jH6kcX?=
 =?us-ascii?Q?9mTpoEUmaQl7jWP/zRBWrIpTy7Zlr/6z1Zjy4F0xcAxQLy2+V95BQxqHiZ23?=
 =?us-ascii?Q?GLpEEekar6GrMN8jBCGEbEVI0grod72Z4A150Kh1pjLKh2ECtW/HLYwZshGg?=
 =?us-ascii?Q?AM6NHBQjZGlG+4spoGsFFURVL46JwU6mqd6/LbQM697+H6XieA+IjfaitWdI?=
 =?us-ascii?Q?uzcqSwuOjLtWfREEcSyGYrp8q4BwPDMyPsJI75GIzd4Vv5TmCwSsHN5JnX2A?=
 =?us-ascii?Q?PJWZjyWEaIzGrFM5mTGn10TsX0xGR5tHraICvvmkRWUo5k8OIsTk3nUHoqsB?=
 =?us-ascii?Q?3dNWqp0f63z5v4v34oNyGJRTswTM2WhdZIEKN/Ctso2IyY6ojsw6esErJRdb?=
 =?us-ascii?Q?yRnAfi5L2ZvskChi4z4X2iSUsiIeJMjf1p0N+gRkqC+FAZa1CUulZlHsZ4bV?=
 =?us-ascii?Q?/aJj4v5c5d8c+LyQkBEuvLE8U/MbfC3Cj62I7YD1/ZnPmRSAhonKv6sTNxoC?=
 =?us-ascii?Q?opRa7c+XfdRizNHfMFK0B9FH0QezT0uodw/Y+AcqW1o4RVjAAQnnPRmk0bbs?=
 =?us-ascii?Q?loqOsds8SQB3f/lUY+Pw0RUi7gTTam7kLWWzTZMQzyLaCOGZSCzMjFUrXP2T?=
 =?us-ascii?Q?osjxpr3Zs8xV1l9I1PDItWDLoedgU8PK0G/c1/zRwXrpiRoCo3NMTJgSZyME?=
 =?us-ascii?Q?ZEU2WlePM4r8V4y7qGwQavWDteO3hyfoJu+UMWclM11KuP1hqKvEuUolx68m?=
 =?us-ascii?Q?tVCqDPM8ZdqPBoPaSoP9yEjUsHjM5ee2TJ+5Wtifwj8O49BZoDNFU3vvVSsy?=
 =?us-ascii?Q?dotIT+9RSQBV8/hxtzAvGjXibEGexKtp5YSdLLRbSZPrG6D4pXQ8n1/Hdskz?=
 =?us-ascii?Q?uPAlq3jhBKkYni0/7OkN3n5Bp4QoaNc4fV59+UjQBLJr4opeJkmJ7WD1ZuoZ?=
 =?us-ascii?Q?JJz2QnEtXIRtq+id1lPVJjlFQjvypSaBCEVCH1n2IlhXIXFl7ng39LkKH8fQ?=
 =?us-ascii?Q?WCDReMPy/hXZFhGISj2dJRfbKGAg1bR9/1rcdUP8qtv6dJjRF9Xc1g/7fiVT?=
 =?us-ascii?Q?cpBeHgqOMvBi2oGRYjhK5XOhM7WF0LG2+jihVUbV0QVdPPn6fA6AWKUHYqOH?=
 =?us-ascii?Q?AhwbdRmgwPubF9ykdHS3AWfzCLwCMcpUZpbY/fEBDGosRkWpiJCoV4WE/atx?=
 =?us-ascii?Q?L6Zgl0o/ziIcyXzWKjoJEfpZoDYwh2U9hQuZoxZyCp8TW1sn3Gt7xTypHYKe?=
 =?us-ascii?Q?/GoUez9MRqG8jD70c8cCOawqa6WDkJYxoPhtV63rPqtaaasaTh3FTNkkqESK?=
 =?us-ascii?Q?Zh25dDPR+CmbZAgreNjxFxal?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2e826102-35ec-4de9-4bbe-08d8dda57646
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:03:19.7655 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: EP/QwQ/ipBg2yDj9REXJuXrUojw7yYk63FkEjFn7jd+05yrwcc3TZlguHKXk89yFiji5dQMm4sj1G+dbXw7dfg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN0PR10MB5192
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxlogscore=999
 phishscore=0 bulkscore=0 mlxscore=0 spamscore=0 suspectscore=0
 malwarescore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2009150000 definitions=main-2103020140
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
X-List-Received-Date: Tue, 02 Mar 2021 18:03:58 -0000

From: Darren Kenny <darren.kenny@oracle.com>

The multiplication of 2 unsigned 32-bit integers may overflow before
promotion to unsigned 64-bit. We should ensure that the multiplication
is done with overflow detection. Additionally, use grub_sub() for
subtraction.

Fixes: CID 73640, CID 73697, CID 73702, CID 73823

Signed-off-by: Darren Kenny <darren.kenny@oracle.com>
Signed-off-by: Marco A Benatto <mbenatto@redhat.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/video/fb/fbfill.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/grub-core/video/fb/fbfill.c b/grub-core/video/fb/fbfill.c
index 11816d07a..a37acd1e2 100644
--- a/grub-core/video/fb/fbfill.c
+++ b/grub-core/video/fb/fbfill.c
@@ -31,6 +31,7 @@
 #include <grub/fbfill.h>
 #include <grub/fbutil.h>
 #include <grub/types.h>
+#include <grub/safemath.h>
 #include <grub/video.h>
 
 /* Generic filler that works for every supported mode.  */
@@ -61,7 +62,9 @@ grub_video_fbfill_direct32 (struct grub_video_fbblit_info *dst,
 
   /* Calculate the number of bytes to advance from the end of one line
      to the beginning of the next line.  */
-  rowskip = dst->mode_info->pitch - dst->mode_info->bytes_per_pixel * width;
+  if (grub_mul (dst->mode_info->bytes_per_pixel, width, &rowskip) ||
+      grub_sub (dst->mode_info->pitch, rowskip, &rowskip))
+    return;
 
   /* Get the start address.  */
   dstptr = grub_video_fb_get_video_ptr (dst, x, y);
@@ -98,7 +101,9 @@ grub_video_fbfill_direct24 (struct grub_video_fbblit_info *dst,
 #endif
   /* Calculate the number of bytes to advance from the end of one line
      to the beginning of the next line.  */
-  rowskip = dst->mode_info->pitch - dst->mode_info->bytes_per_pixel * width;
+  if (grub_mul (dst->mode_info->bytes_per_pixel, width, &rowskip) ||
+      grub_sub (dst->mode_info->pitch, rowskip, &rowskip))
+    return;
 
   /* Get the start address.  */
   dstptr = grub_video_fb_get_video_ptr (dst, x, y);
@@ -131,7 +136,9 @@ grub_video_fbfill_direct16 (struct grub_video_fbblit_info *dst,
 
   /* Calculate the number of bytes to advance from the end of one line
      to the beginning of the next line.  */
-  rowskip = (dst->mode_info->pitch - dst->mode_info->bytes_per_pixel * width);
+  if (grub_mul (dst->mode_info->bytes_per_pixel, width, &rowskip) ||
+      grub_sub (dst->mode_info->pitch, rowskip, &rowskip))
+    return;
 
   /* Get the start address.  */
   dstptr = grub_video_fb_get_video_ptr (dst, x, y);
@@ -161,7 +168,9 @@ grub_video_fbfill_direct8 (struct grub_video_fbblit_info *dst,
 
   /* Calculate the number of bytes to advance from the end of one line
      to the beginning of the next line.  */
-  rowskip = dst->mode_info->pitch - dst->mode_info->bytes_per_pixel * width;
+  if (grub_mul (dst->mode_info->bytes_per_pixel, width, &rowskip) ||
+      grub_sub (dst->mode_info->pitch, rowskip, &rowskip))
+    return;
 
   /* Get the start address.  */
   dstptr = grub_video_fb_get_video_ptr (dst, x, y);
-- 
2.11.0


