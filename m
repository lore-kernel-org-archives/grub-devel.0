Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9NK-0004IK-BC
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:04:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:33502)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9NH-00049m-2G
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:59 -0500
Received: from userp2130.oracle.com ([156.151.31.86]:56050)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9N8-0008Uk-Io
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:58 -0500
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
 by userp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122HxahQ180619
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:03:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=W/zUznH6eQA5VvbNhm/Z85RKNHYat/z/7/4LyUOFRKU=;
 b=PzgFzzMLvv68vEG/iMxYwchvQBFkyoYw3PGUPhAE2vV/slhrsYePbX8rVfbev7FUl4Ij
 xhCH7uYK1TysVxInuxxpwgBpRCv2BoWApR7IiWXiBycghsv1osBaOXIJvEEiqqAuPI3J
 J50395eGbOI8Km3q6l6TH6pYcrKjCWik5yW9ARB38CcBEMuk9BL3AJylMuxjI6xPQsKb
 b3QrdSpVjWbmdpK/bLUvW/F2exsk1t229IpBwOD3NBUNocAWEmS6sdD7ot4N34Fq7CcT
 nhDp3YseXtAkuk2LAcHbCULY4LCFTYdNBbmlhS6ai02nW5JZH6tSq7q8sKWipCCYH9dt HQ== 
Received: from aserp3030.oracle.com (aserp3030.oracle.com [141.146.126.71])
 by userp2130.oracle.com with ESMTP id 371hhc21nx-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:03:49 +0000
Received: from pps.filterd (aserp3030.oracle.com [127.0.0.1])
 by aserp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I140q135404
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:03:48 GMT
Received: from nam02-bl2-obe.outbound.protection.outlook.com
 (mail-bl2nam02lp2055.outbound.protection.outlook.com [104.47.38.55])
 by aserp3030.oracle.com with ESMTP id 36yynpgnvr-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:03:48 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=W1tfw1OuvizX1n0K9TrGS74J7BxdDNg0Os2YnelMDda7vd3OYLdv4/yHlMPmaTmPXl6n5PvP/+Zzh2XBf7O1Xd9YQnAAqavMd032JPkNqc/3UFZjPJddLxf2CvcZJ5mXWh/jA75s05y7591z4b6M2qfRSjpV1cSpsSjGckgd1oZHTdWEumjoqBL3DXjCPFYlha3gOlypLn2t11wPj2BkzQs36lP7oXJVMgaYeRRyZYaO/FvXy40/c8gpvf5fsEUw443Vmyki452TkVYkl5/DW17lOoHu7De7+FxJ+JqJdnlPjIgeIxjTxNCizzrcABnneD/cwTJlYJFdXE523BQLSQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=W/zUznH6eQA5VvbNhm/Z85RKNHYat/z/7/4LyUOFRKU=;
 b=MLb0VtfHfrahZMVXKjgrFu45NKu3BnhzexIgQqEnmsx4nkn1ckxHtA9q77WP86KrjVI2Q04AwOroHPK5ilBTybIdcaDJn8fZTeZYq5T+vRP28jRgR7Ow4eMFaKZiS+EkjclHJXbh3YNuBd/QoV66lgRRkSne1NnNnTXCcrrvZE4D4bKgfE90DWFoVw7bvdNZFBCjQvb+qOA3d3cjTbCvC7RccT9X5Y0rBEChFlh7r0NRuvXhEbOmWMWs2mqJ3rYFjq8qQNmvz5KKmFLYI5T6jMAw7bNAQCygBbnlxJkUgDAq+xte95sIgjZqHyHaBHMMJjxJAjU0FYi7e2HJO3HS0A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=W/zUznH6eQA5VvbNhm/Z85RKNHYat/z/7/4LyUOFRKU=;
 b=rKLlK7sqZEq4BHXI0SuFkPGRwvAPn7foXohXcO0mHFzHgiKjP3dqDyHDLJRZ3y8E9DjqjgySmaDasoU2mv7RGU+nKIfjkPOPUTUqthghoxc611Krk0rbkcwyE80rjmpv01lqEuC90k1KpYt1VeB0wX3gZMK2dGnhAgRs4kxW5Lo=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN6PR10MB1937.namprd10.prod.outlook.com
 (2603:10b6:404:102::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.19; Tue, 2 Mar
 2021 18:03:46 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:03:46 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 049/117] video/fb/video_fb: Fix multiple integer
 overflows
Date: Tue,  2 Mar 2021 19:00:56 +0100
Message-Id: <20210302180204.23887-49-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:03:20 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: d8641a4d-64e2-47f6-614b-08d8dda576bf
X-MS-TrafficTypeDiagnostic: BN6PR10MB1937:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN6PR10MB1937C11093A55EDE0B8D06FDE3999@BN6PR10MB1937.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:169;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: qO002VTgm8grBwB0Dm/WONtgviNKIt8Q3cqySf74isdoeLv2jJWbsvjhtus1B3oJOG/iuyxZ9G0CE0HRCTpFxuvyQ8tkBq8tmFLWiRXSyrNZWsrwoJVzMdfG7UJlxm7CDe1u+NcZ+H4pWgT5WqOS4plUiVFp/vyXeYdpEgMFpU0TNfo5/4XbHoI+sT5k+y3XrKxKxKUfoLkbB01L91c+S6hAdozrRZPPya1+pg0DvbfkyrOz3WaZfDwz8Yw/0VO89nJI2K57JkHHZBqxqWNnUyC7a+hKe5a/6qHYnWJ9BMZqo6gL5uqCGj7CWNaLpImTzyswZtvuo54I6+HEpU3ECDkA6tkajeAXDs5f2ZM9Q5WEgGpFPSax9N8KWwXws7ZyUHTCN5YYUGPmZtevZ72AotyMYoqDwFf5wIKFbOeoi+L+Ffb+sNTJjOonEi5hWXjlNIb8YABG2TkwSVmNu+9A1/9Usemh8rVGggn0wYHiW122ixK1HIznUHVPKQ2FJk9nSC2Ru5voxpHwKAxCV5x1wA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(136003)(396003)(346002)(39860400002)(366004)(376002)(8936002)(5660300002)(6666004)(6506007)(186003)(66946007)(6486002)(66476007)(2616005)(83380400001)(66556008)(8676002)(6512007)(26005)(6916009)(1076003)(956004)(86362001)(44832011)(2906002)(16526019)(478600001)(36756003)(316002)(52116002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?eSEiO/mhj1Q3PGQx/gKtniFs7eLo2YH0SxNV/Ge3Lr8I2sS6dcWJcpUbVvCv?=
 =?us-ascii?Q?qnzPU5M+JXqESE0E36yeNbhXhK3xywk4/96XgYzPpwPl/Bvf4hBwwCrePyt+?=
 =?us-ascii?Q?G9RcBpOEcWKBE1zliYqAGDX/Ws/BV297yLxWt9/V2/H9qpez8H7Onjtyatoo?=
 =?us-ascii?Q?s+JyyODVawflunRqOnh0K2n2y8RR+eYRuf9HqsorIV1eaNH4lDBVROnAlau+?=
 =?us-ascii?Q?rv+I39sMuB/o8RNCrfE0BDrPGfaWr5JuJwjcBRluq9MD+52Z3rEO4TOsKZtA?=
 =?us-ascii?Q?3ujcT78S4zqAIioDRG7pAAd+OheoD44HTXAX2ZVlYNg89xb0jVSEshPj7rJs?=
 =?us-ascii?Q?AyyqRAWJjSBgzC+Y4eUw7by41RaSiUFtJVrgjvRKlwJ6NqRhGIaUEY1wEUZs?=
 =?us-ascii?Q?1jI7nLVYFto2Oyr/soq8sUHWdcmx63D36eQ15fVdjD7Uhvj3R+f0l79NuVDk?=
 =?us-ascii?Q?JteLYu2LbK/JVBUVf9rfeOvcNNDMLMgdosFr60LrI8UPaD/lz7pSGnZsW9zC?=
 =?us-ascii?Q?PwKvrCYoyp5ttqF1j2X2ZQLsrdgeY9bZX42Ivxyneo2K7+m7cos22+y0YST4?=
 =?us-ascii?Q?s0FYQIhfv4QiChdF/l4B+Rawf6LiaNLhtY35h0cz3+JPQCnjsi3S8GC8juW7?=
 =?us-ascii?Q?X7Ur43upkYYEpFFGKdnI9sr+u1EW+y5zcPJnAjmGKwkuY02v9660hdtSMOC7?=
 =?us-ascii?Q?+z6Tw6gPW4+yoe9EivB4xXOr9D2RX8yBJOtWMNIfv3lq3Tbr5fZQvaBdA4CU?=
 =?us-ascii?Q?/S8xUD21qZfd9Hu2W3nH+j2BlRQzkKJd41Qj176dFwO3hlprltjSXEyT6eZb?=
 =?us-ascii?Q?om95Q54xnQJlOWJZzcEsgErtiJ9TsxS52FEtCKeGqjP/xssX41MmKnDsGks2?=
 =?us-ascii?Q?wSYy/Pl1Z5El2+rvLT3JihUCEnVQdaEDhkhSJGMHv2QNgCxPqzJeCZB4R7Zx?=
 =?us-ascii?Q?ofJINSlifR+4yesrE+ycEmF6fxpB3sY9ItwEPfmW+ER4aKvp+JcAi+fb08Od?=
 =?us-ascii?Q?7Es0kcTvqPG2z+wUKZPJqIvQzkV795TFNmyaRAC5sH0zEJ8tHlft1O6KBTHX?=
 =?us-ascii?Q?qChIPYdxJ3eLqS+k+5eB1qAvewNrpTi4fLYRCewxw6vTXaXSx8xyZjdEz7gk?=
 =?us-ascii?Q?svpgbfdCg3fvJ7bKBPRKW82JM6GBayODqk3d3xdy2j2iZWJjlcMizSMUpQ94?=
 =?us-ascii?Q?moWsjraXc1Fw1CBRhp4oy7xVu9FmZvC/Wm526RpMEfhMAb+BPCuVNgtY24f6?=
 =?us-ascii?Q?48lioFzqtWD7vdZ0tx6QRpWTN5T3S3z+Czi/DZPI3J2h+bsyaIVkWKI92R0S?=
 =?us-ascii?Q?dpdHyMFMqostQbZLhzgWpHAG?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d8641a4d-64e2-47f6-614b-08d8dda576bf
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:03:20.5780 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ns3Xo9tffNEuUFyw+fIcaEl+Gn72YUTIpJ1nX8E+ENr0f5K8HmjTHrQSbgkHLSr9Bv2hA+bS50ULiI6CeDhp6Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN6PR10MB1937
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxscore=0 spamscore=0
 bulkscore=0 suspectscore=0 mlxlogscore=999 phishscore=0 malwarescore=0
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
X-List-Received-Date: Tue, 02 Mar 2021 18:03:59 -0000

From: Darren Kenny <darren.kenny@oracle.com>

The calculation of the unsigned 64-bit value is being generated by
multiplying 2, signed or unsigned, 32-bit integers which may overflow
before promotion to unsigned 64-bit. Fix all of them.

Fixes: CID 73703, CID 73767, CID 73833

Signed-off-by: Darren Kenny <darren.kenny@oracle.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/video/fb/video_fb.c | 52 ++++++++++++++++++++++++++++++-------------
 1 file changed, 36 insertions(+), 16 deletions(-)

diff --git a/grub-core/video/fb/video_fb.c b/grub-core/video/fb/video_fb.c
index 1a602c8b2..1c9a138dc 100644
--- a/grub-core/video/fb/video_fb.c
+++ b/grub-core/video/fb/video_fb.c
@@ -25,6 +25,7 @@
 #include <grub/fbutil.h>
 #include <grub/bitmap.h>
 #include <grub/dl.h>
+#include <grub/safemath.h>
 
 GRUB_MOD_LICENSE ("GPLv3+");
 
@@ -1417,15 +1418,23 @@ doublebuf_blit_update_screen (void)
 {
   if (framebuffer.current_dirty.first_line
       <= framebuffer.current_dirty.last_line)
-    grub_memcpy ((char *) framebuffer.pages[0]
-		 + framebuffer.current_dirty.first_line
-		 * framebuffer.back_target->mode_info.pitch,
-		 (char *) framebuffer.back_target->data
-		 + framebuffer.current_dirty.first_line
-		 * framebuffer.back_target->mode_info.pitch,
-		 framebuffer.back_target->mode_info.pitch
-		 * (framebuffer.current_dirty.last_line
-		    - framebuffer.current_dirty.first_line));
+    {
+      grub_size_t copy_size;
+
+      if (grub_sub (framebuffer.current_dirty.last_line,
+		    framebuffer.current_dirty.first_line, &copy_size) ||
+	  grub_mul (framebuffer.back_target->mode_info.pitch, copy_size, &copy_size))
+	{
+	  /* Shouldn't happen, but if it does we've a bug. */
+	  return GRUB_ERR_BUG;
+	}
+
+      grub_memcpy ((char *) framebuffer.pages[0] + framebuffer.current_dirty.first_line *
+		   framebuffer.back_target->mode_info.pitch,
+		   (char *) framebuffer.back_target->data + framebuffer.current_dirty.first_line *
+		   framebuffer.back_target->mode_info.pitch,
+		   copy_size);
+    }
   framebuffer.current_dirty.first_line
     = framebuffer.back_target->mode_info.height;
   framebuffer.current_dirty.last_line = 0;
@@ -1439,7 +1448,7 @@ grub_video_fb_doublebuf_blit_init (struct grub_video_fbrender_target **back,
 				   volatile void *framebuf)
 {
   grub_err_t err;
-  grub_size_t page_size = mode_info.pitch * mode_info.height;
+  grub_size_t page_size = (grub_size_t) mode_info.pitch * mode_info.height;
 
   framebuffer.offscreen_buffer = grub_zalloc (page_size);
   if (! framebuffer.offscreen_buffer)
@@ -1482,12 +1491,23 @@ doublebuf_pageflipping_update_screen (void)
     last_line = framebuffer.previous_dirty.last_line;
 
   if (first_line <= last_line)
-    grub_memcpy ((char *) framebuffer.pages[framebuffer.render_page]
-		 + first_line * framebuffer.back_target->mode_info.pitch,
-		 (char *) framebuffer.back_target->data
-		 + first_line * framebuffer.back_target->mode_info.pitch,
-		 framebuffer.back_target->mode_info.pitch
-		 * (last_line - first_line));
+    {
+      grub_size_t copy_size;
+
+      if (grub_sub (last_line, first_line, &copy_size) ||
+	  grub_mul (framebuffer.back_target->mode_info.pitch, copy_size, &copy_size))
+	{
+	  /* Shouldn't happen, but if it does we've a bug. */
+	  return GRUB_ERR_BUG;
+	}
+
+      grub_memcpy ((char *) framebuffer.pages[framebuffer.render_page] + first_line *
+		   framebuffer.back_target->mode_info.pitch,
+		   (char *) framebuffer.back_target->data + first_line *
+		   framebuffer.back_target->mode_info.pitch,
+		   copy_size);
+    }
+
   framebuffer.previous_dirty = framebuffer.current_dirty;
   framebuffer.current_dirty.first_line
     = framebuffer.back_target->mode_info.height;
-- 
2.11.0


