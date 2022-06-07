Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nycbe-0008DZ-W6
	for mharc-grub-devel@gnu.org; Tue, 07 Jun 2022 13:03:03 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37602)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nycbB-0007lX-3L
 for grub-devel@gnu.org; Tue, 07 Jun 2022 13:02:33 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32]:61106)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nycav-0005Qs-WB
 for grub-devel@gnu.org; Tue, 07 Jun 2022 13:02:31 -0400
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.5/8.17.1.5) with ESMTP id 257F99kv006877
 for <grub-devel@gnu.org>; Tue, 7 Jun 2022 17:02:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2021-07-09;
 bh=oarm4uAn1OZByTG0hWqQpjFYK4rYDzJmT394+ROVsf0=;
 b=RRFjGDHSYVJgrWfQQhQv5PbOtacQFLyhEApHK6yq3UjEOiCyEsLSSJzdXPAHGzjpYkWt
 oAt+F+yeyNOEjr4X6V7JzvTQw2wxaDMAUFl6qjXjwnhZ23FmHgqIQ/QnrOmJh4hyzCmv
 PCNAktDbOt94IrBDV3SDvNcJnSA9n+E80otkKP/g2ZopFvLuGmV12rkbo3McoLvzyez6
 wwA65tqtm8+iG3tyiBopLtDexinuMgHd9DW75QwFnosf32hv/Qi75WfialgqDpJaoWA+
 zI4TLlgTJrJkPJUpBZqiwaPcN/xMUVoq+F6FJKKhMiEAAcfaeoM4Uup/O9IC9SIKAqn1 bA== 
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3ghexebrtr-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 07 Jun 2022 17:02:16 +0000
Received: from pps.filterd
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.16.1.2/8.16.1.2)
 with SMTP id 257H0RFl012607
 for <grub-devel@gnu.org>; Tue, 7 Jun 2022 17:02:15 GMT
Received: from nam11-co1-obe.outbound.protection.outlook.com
 (mail-co1nam11lp2170.outbound.protection.outlook.com [104.47.56.170])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com with ESMTP id
 3gfwu2pxym-4
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 07 Jun 2022 17:02:15 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=BHbR1gSGvXf3W+Jd1wuZaAf8vdt/hIJXExM6IXnbo4dgskE6OZfgkna3OBmlvkesa0Ubx2XnHmh9mKZGIBbShyIeFAHemPxS3PuZoPWsdgmJseiGY526YFVsVqHjMrigevlvANgNB1mXqTfRLzkztYVO2LK1Is0FBl4EKxTa+cnebkhUg577kvtdGPzri6nP4Nq0XjkQQO8zDEP3SFD2ZGpbEIOmz0z5nfnjwb9gSZXe552u3ZFZKDEiKNqod/MHWWwHVJv0b68sQFmD1/5YUGB2DoOY9L38lROacqXTB6lmIC+ukoKqAIQaYIauZMV2d6QtZZn6TTannMgPd1RfaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oarm4uAn1OZByTG0hWqQpjFYK4rYDzJmT394+ROVsf0=;
 b=DfJXl0Su4n6LA8t2wT0RSUME3eJxW0rd47F3ytK8SAXQAVCZYHZlgo2Qg3bBv6vRd0FoHIc/1nwIuUpUJ+lk215F1/WDb4kgCU6/4HmC0W6TmB5tIHlbvp8k2+hRSosFEsAwRa1BvtVDmlHc0xOTrbNXT8oOq5D0c8J7fl/udnE38otRi6NpkqXj92DlugVNyMwABDFAnhEGVZdSgs4/liPTNowf8dvJaHn33UThSPTats7apfet1IStEjqdSE6X0jePNpSr2juWr5GudC7N3TCdOikRd9OAQQje1Ouu8g+4+y7Tyd4WBYBLjp5qAH7x+ZR32GDt+WfZcUNEdHw87Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oarm4uAn1OZByTG0hWqQpjFYK4rYDzJmT394+ROVsf0=;
 b=a1kGhT4/9qK3aCnHv/T8V2ghI3mfA6iV3Y5Iep3vnNuwi/le70x5A8Ofw3CVH7eFa72i02cZE1JGuhJt3poXxEpG5/vecAcPbEkSaI+mZ/zCKLwqzOR/oY0MN/W7dZeXF1O4KLoC4bKZM7bD6zKS+QMH+ywonB7Gm2vopLQHADs=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by SJ0PR10MB5787.namprd10.prod.outlook.com (2603:10b6:a03:3dd::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5314.12; Tue, 7 Jun
 2022 17:02:14 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::b83f:8a21:4959:6d3a]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::b83f:8a21:4959:6d3a%8]) with mapi id 15.20.5314.019; Tue, 7 Jun 2022
 17:02:14 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 14/30] video/readers/jpeg: Block int underflow ->
 wild pointer write
Date: Tue,  7 Jun 2022 19:01:23 +0200
Message-Id: <20220607170139.19968-14-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20220607170032.cnhkkxtnsvrzg6te@tomti.i.net-space.pl>
References: <20220607170032.cnhkkxtnsvrzg6te@tomti.i.net-space.pl>
Content-Type: text/plain
X-ClientProxiedBy: AS8P250CA0004.EURP250.PROD.OUTLOOK.COM
 (2603:10a6:20b:330::9) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: c7f86ace-1544-48d7-f733-08da48a77832
X-MS-TrafficTypeDiagnostic: SJ0PR10MB5787:EE_
X-Microsoft-Antispam-PRVS: <SJ0PR10MB578731F5CFB5DBD32DA6FD90E3A59@SJ0PR10MB5787.namprd10.prod.outlook.com>
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: MCibf31JhMOyupqQ2nU6NJfyTJk4hgQCXLVXlvZNg1e0L9QJviwbjyAPAm1aPkC6n7NqBfo14Orp5tl4YqVhcZRg8tpG91GU4W3tOUlcz1UXhX6IjxZxsfagTLnMSIdYNrKJANTKt8tHv1aRDvEEupBrCcusiY4vDunaZZL1VIwP0irfqjKuYZ5WEuf8a4lS0tkI/jN+BfzUQYYku+YO8i2l5IJtPhR7yUdQBQ5KLITjS4K42DIAPWrvOiz5VU+guh7ANZdmUshvZkNjhyHIMAlft0TDHKtxiidWdHHcYbsd4iKEYh0n0NbQxSIPJ0VHnUKQZIQ0Flp9kAN+72eyb4rVvWAwLUJQbzihOZ50R9lbWEb7AFqB0WGUZtGGyc2b0mT5oGH3bVqKqfRcPIvpx6Sv3Tee8BKIgt0T6cQ0FB1M0FoJa1cZN+FEmzHHZ0HSGWOd6Kbxg2AfYOlMZ553FFatZTSoFSCGsaeFtnYDee48lSdnS7UikaNW+ENv16IhRrPKdvDvi5rG4qHvYYkE6R5DbpYFOMljPO36qXpTHd0RbNRv2kuE+dKgWzY5erv6LJtP6MgZIfghMnb2V5rZ/X0dIRHRGN69oHRjheLNx71bFAGBJZ9pv7+zGEh67Ai/GSZD4VdXCcQ9YYdK+z9i4j3xX53g2qtKNq4vYRDW7LphDOxUd+pg8QVZmGUZkPagbiOWDGd2Vf6RWiYNVi0iMw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230001)(366004)(186003)(8936002)(8676002)(2906002)(36756003)(5660300002)(44832011)(38100700002)(38350700002)(66946007)(66476007)(66556008)(83380400001)(316002)(6666004)(86362001)(508600001)(6486002)(52116002)(6916009)(6506007)(6512007)(26005)(1076003)(2616005);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?LK8nztqPG1WeK014RPRfIZBYJiRbrviSy8qL4nJwL+hKUMarEaZdRX3SFUEA?=
 =?us-ascii?Q?TCAhZRjhUMNkkqRMZGC6ZsXNVwsMKMTb4ASYIRZ5q1BqJD8S9JpHtVjBhIxT?=
 =?us-ascii?Q?mTPPQrmlq+CXLH+thLD3NaGLRamgxQcL3K6DFbuQkIpliyuQTWctKatRmLgm?=
 =?us-ascii?Q?nEZLURMzpQQATph8X4TOB3QpkqWTlpw1WHxT0fr1d978rZCK+bQ7/h3r759A?=
 =?us-ascii?Q?JmBYzRB6yjF4AQAeJeOm4NaaKzK5wo58ItAfCuM4GpD1iMhEGfHRUkINAI32?=
 =?us-ascii?Q?EmjqtVE3LJL/u3d/luGTzO2K5qI0QNPP+RJhYvFmGVhqNcoSKucD8Mph/ZNw?=
 =?us-ascii?Q?4/Q2nILiNEAwq5osnPBUVdDwmKbQURIp3lO4uPURqbHKIpY2TCegS+Id+s24?=
 =?us-ascii?Q?7blXibIKg2fi+bmvYgtr5cC/GSOS5FDfWe2YSMCWs5ah237JFPGUnTZtN4k4?=
 =?us-ascii?Q?qC0gCE9N4C6Fq1blT9rejnSIBFHTBNAA5hVPbM4j+ayEoQDRB0KnHXHIeDqQ?=
 =?us-ascii?Q?O45Ic/tQsQWHhx4tlkBPEFLhTMPSpUxSaVqtQFLXpQbCAX++O7Yt+ziPgl7u?=
 =?us-ascii?Q?tiYN0tyXvGNRTmzUrBmtl00msx7pxA+pViOwWW3UYWAdLCNnyJS3/OIjmnS2?=
 =?us-ascii?Q?Hc0CViS/+MwOrB+9fhFOQeIqJ83xTXFnoFTdl0k5Q4ashw2bic68Yn6AJULy?=
 =?us-ascii?Q?GWXZKXkG8r7dUd0eDEVHLq0jVQUeCwe5JXYdDTZmqsOKoMBg+K1hyJUwGNci?=
 =?us-ascii?Q?C7lEwG+yeQLVOrRXy9yb2ypQGln+OE3nGdaZqjAsfUZQ156rv/hWAm+8C5s5?=
 =?us-ascii?Q?6iGaTgYHUh8wA00YD45r9CMKEmFvL86eYk7Kn9Ml0F0t2AvkvxXA6oykuGV9?=
 =?us-ascii?Q?ITvw945FxGEm+eMxalCIS64q0AEA5/H/TgdhsLNNVHZwxueSptRkZhLEC+dk?=
 =?us-ascii?Q?YX4WeuM+pe5atI8zlO0Wz5fm1g8nckGUYVnDIF9MHx3mXfJMO0Pu6cenDd/l?=
 =?us-ascii?Q?Jcea0YH5/BjMxpkbc7dtgCuSqX4QEEmYdPi8g2kh+HsLUca6sLRYc2RRA+4h?=
 =?us-ascii?Q?KO5QP3pkn1/lc4MUC/v5Rhc4IDuUkr/gwVrsL5NDm0HVWh8I4Bo7PqvnvJvs?=
 =?us-ascii?Q?Nr6GW2hH5M6cj5AMkvu+lQppLTCtIHQfITvq+dTJ4SS0YL6RPRAgPBmRK2Vq?=
 =?us-ascii?Q?4wDpAdBy9MzBuhwD5K94ZRMwCMeLv5eNzL/kLd3tqgypisb9EXK3Lcs/5cZc?=
 =?us-ascii?Q?MBf4RWuF/TcvOpv2hOE9enQ7AQgTanHvdEO+LjCUpVfZZidoVZnpgrGtX1eG?=
 =?us-ascii?Q?93drTg+wc2lXgHDmiKkNNPWvtcSFqbALMB3+GL/NXIGCNTKDarDnCuMBngg7?=
 =?us-ascii?Q?cT/IcYHUuOlipP3QjY5WLRhrm8LJ1Ju5Uk52VcjQysngfxBVHhrnco/ICjMS?=
 =?us-ascii?Q?ib1r841zYKeI6fH7kaWTp2VqadFCEZttlTegdGe+fmQcyy6oNh3DQ8/6US23?=
 =?us-ascii?Q?ot7Ors2lxpp1FmQLgkR3eoXim9ZygLKchJcIAQGT+4LUHJ3r1mRNiBAzoHs5?=
 =?us-ascii?Q?vnH3AsapfnIDebb1lixtBUO1mztM2qQqY82jYaOg5RL+eDgZe5qBasW9//wm?=
 =?us-ascii?Q?1mOmSeWC+Gn1rW2RqhpAMxkuPEUp+yvw+U4LIlpPeoRFf+LGRtbZIrhyCdYn?=
 =?us-ascii?Q?s9WHJAQL4rO23beSbTnyMnE+Sxjl3iC+gjElCyU1QXPJoDgmv+ZsrgeM1T1x?=
 =?us-ascii?Q?qAnMFi/T9wmiEx0Z96+zEVoiwckQ8Dg=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c7f86ace-1544-48d7-f733-08da48a77832
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Jun 2022 17:02:14.1409 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Bw1vrcYlVcSwy6efORnjHNKPxlI93TmV6Y46T8oOSsY+txS7BBvR2PkdpiV0t5TRsSbQ8Feolpu2HedC0K0DlQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR10MB5787
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:6.0.517, 18.0.874
 definitions=2022-06-07_07:2022-06-07,
 2022-06-07 signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 bulkscore=0 spamscore=0
 phishscore=0 mlxscore=0 adultscore=0 suspectscore=0 mlxlogscore=999
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2204290000
 definitions=main-2206070070
X-Proofpoint-GUID: chNSBV1q-Ra4fsUiV2sMjsxD_EtIV0bZ
X-Proofpoint-ORIG-GUID: chNSBV1q-Ra4fsUiV2sMjsxD_EtIV0bZ
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 07 Jun 2022 17:02:33 -0000

From: Daniel Axtens <dja@axtens.net>

Certain 1 px wide images caused a wild pointer write in
grub_jpeg_ycrcb_to_rgb(). This was caused because in grub_jpeg_decode_data(),
we have the following loop:

for (; data->r1 < nr1 && (!data->dri || rst);
     data->r1++, data->bitmap_ptr += (vb * data->image_width - hb * nc1) * 3)

We did not check if vb * width >= hb * nc1.

On a 64-bit platform, if that turns out to be negative, it will underflow,
be interpreted as unsigned 64-bit, then be added to the 64-bit pointer, so
we see data->bitmap_ptr jump, e.g.:

0x6180_0000_0480 to
0x6181_0000_0498
     ^
     ~--- carry has occurred and this pointer is now far away from
          any object.

On a 32-bit platform, it will decrement the pointer, creating a pointer
that won't crash but will overwrite random data.

Catch the underflow and error out.

Fixes: CVE-2021-3697

Signed-off-by: Daniel Axtens <dja@axtens.net>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/video/readers/jpeg.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/grub-core/video/readers/jpeg.c b/grub-core/video/readers/jpeg.c
index 579bbe8a4..09596fbf5 100644
--- a/grub-core/video/readers/jpeg.c
+++ b/grub-core/video/readers/jpeg.c
@@ -23,6 +23,7 @@
 #include <grub/mm.h>
 #include <grub/misc.h>
 #include <grub/bufio.h>
+#include <grub/safemath.h>
 
 GRUB_MOD_LICENSE ("GPLv3+");
 
@@ -699,6 +700,7 @@ static grub_err_t
 grub_jpeg_decode_data (struct grub_jpeg_data *data)
 {
   unsigned c1, vb, hb, nr1, nc1;
+  unsigned stride_a, stride_b, stride;
   int rst = data->dri;
   grub_err_t err = GRUB_ERR_NONE;
 
@@ -711,8 +713,14 @@ grub_jpeg_decode_data (struct grub_jpeg_data *data)
     return grub_error (GRUB_ERR_BAD_FILE_TYPE,
 		       "jpeg: attempted to decode data before start of stream");
 
+  if (grub_mul(vb, data->image_width, &stride_a) ||
+      grub_mul(hb, nc1, &stride_b) ||
+      grub_sub(stride_a, stride_b, &stride))
+    return grub_error (GRUB_ERR_BAD_FILE_TYPE,
+		       "jpeg: cannot decode image with these dimensions");
+
   for (; data->r1 < nr1 && (!data->dri || rst);
-       data->r1++, data->bitmap_ptr += (vb * data->image_width - hb * nc1) * 3)
+       data->r1++, data->bitmap_ptr += stride * 3)
     for (c1 = 0;  c1 < nc1 && (!data->dri || rst);
 	c1++, rst--, data->bitmap_ptr += hb * 3)
       {
-- 
2.11.0


