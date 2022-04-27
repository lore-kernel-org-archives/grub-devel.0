Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1njfCV-0005sQ-Tk
	for mharc-grub-devel@gnu.org; Wed, 27 Apr 2022 06:47:16 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:33900)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <darren.kenny@oracle.com>)
 id 1njfCU-0005sC-3G
 for grub-devel@gnu.org; Wed, 27 Apr 2022 06:47:14 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32]:31026)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <darren.kenny@oracle.com>)
 id 1njfCQ-0001YB-4i
 for grub-devel@gnu.org; Wed, 27 Apr 2022 06:47:12 -0400
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.5/8.17.1.5) with ESMTP id 23R9UWlj032176;
 Wed, 27 Apr 2022 10:47:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : content-transfer-encoding : content-type :
 mime-version; s=corp-2021-07-09;
 bh=ocUDMiFmvnqgsu71AS7lqffZ3BM4w+ppjGUyOCT2JG8=;
 b=t5jO80VGe9kdyMhF+2572QBoar22mQzLNmoC6ve8+5z6Q2SpRCaSa8SVaW8yZrcZLg+6
 bDMN5KgPnzqnH80yma07h7wDGby2PCZCyKj8OCMHPpmkPbJ1ddzc1YpkoCBRvfwZF3bn
 RB2HgnUBSGuNvJQ3qnOCbsMPJhrJkBJSkJj2vOUsT0usZkSSoRx/M73v/Kt83p2jZ62J
 kAo0pIzMwX9OACK+4DZAgvXBlklbzUSsgqxb80lJeZNdrH+spgwgvRfKxTRGbQTfBPto
 d967EgBzfrogKcmxtk2BDCotD9rd6U8qQFX/iB6M1qpePk0G5wraFPaGWam0JwBv0Mi1 4w== 
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3fmb100bhp-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 27 Apr 2022 10:47:04 +0000
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.16.1.2/8.16.1.2)
 with SMTP id 23RAkY8i023297; Wed, 27 Apr 2022 10:47:02 GMT
Received: from nam12-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam12lp2175.outbound.protection.outlook.com [104.47.55.175])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com with ESMTP id
 3fp5ykmsbm-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 27 Apr 2022 10:47:02 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=I/yh0NamaNUJcxXAeh6zTwV68Vd9PFvIYh9AInplqGdd3TfEfDhpX20CxC1R/qN6GVb5GDZaJ3laLu6DvjwkB2GTwlyKszQPbpIBBTSUis6g6twXY90/KHJ9/vp7h+vTRJH6r9J0M5pXAFhu1LafHZyJC7iBwfngd8KL4JJX5oGAPta9DnWFTyx4coEqzsfV+mmwn5/KD6XyQJBTNonWlgjlEyRHP7GP8CFMRz7G9eu/1zUxaJ6FGWwk27YAGtjvF+o4HBjcvPzobn+c3aG3m6AdtmCCZBzmm2CnGSfFnnXhsSsTXG0YbwJj9islgHc7cbPF37/FlTAY+/jMEVgIzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ocUDMiFmvnqgsu71AS7lqffZ3BM4w+ppjGUyOCT2JG8=;
 b=iiW6aFi85a/096vnBMOWq8pM52PWFvJuE2F4zxQzEuDfdPKjwrTpIwkgcpmq0EaIq5CYFV9Wu+9wWO4FTQhHqBI0iZzEvqk0wu0WfozMjBYbj9AToeYDsk/Pvoyqb0027lYEEJoYsbdRykw/K/F3JIk8Q4sclSL/gE/d22sXF0SKQ6xFB5vZqsLNiz5JsjBK0V2p2Wm72kC1gflF14UrjfkqcyZWgl3DfKN1PIOCk176erWUsjnowMEWx/9xQ0kv93w0LuYSM6vH7Yc03MxwN4EoJYtQI49HyDFmrSsFNADyyydEDekhq/c8sZUwZBakTeoTkVh4ExrWS+KI3dD81g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ocUDMiFmvnqgsu71AS7lqffZ3BM4w+ppjGUyOCT2JG8=;
 b=wC7Kp03ziHf6oW+tCxjH0qlxmImPm4Mk+qPFSsGSU6zWSpxWlAgTokq4MClDtYf8Llf1y3hcxoRiWMA9x4DGPfA6G/AGjWFobgLZ5Vc6LfU/kW14aubIzxmEMTpFGTiYOdpJQGIywCFVFui+A9g3rGQMpatwQosMKTS34oXx+jo=
Received: from BLAPR10MB5138.namprd10.prod.outlook.com (2603:10b6:208:322::8)
 by BYAPR10MB3351.namprd10.prod.outlook.com (2603:10b6:a03:14d::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5186.15; Wed, 27 Apr
 2022 10:47:00 +0000
Received: from BLAPR10MB5138.namprd10.prod.outlook.com
 ([fe80::78a9:890d:ee22:111c]) by BLAPR10MB5138.namprd10.prod.outlook.com
 ([fe80::78a9:890d:ee22:111c%4]) with mapi id 15.20.5206.013; Wed, 27 Apr 2022
 10:47:00 +0000
From: Darren Kenny <darren.kenny@oracle.com>
To: grub-devel@gnu.org
Cc: Selva Ganesan <selvaganesan89@gmail.com>, daniel.kiper@oracle.com,
 darren.kenny@oracle.com
Subject: [PATCH 1/1] grub-mkimage: Creating aarch64 images from x86 host is
 broken
Date: Wed, 27 Apr 2022 10:46:48 +0000
Message-Id: <5ab774f418416f331a60d3059421d1334edcfb7f.1651056203.git.darren.kenny@oracle.com>
X-Mailer: git-send-email 2.27.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY5PR13CA0014.namprd13.prod.outlook.com
 (2603:10b6:a03:180::27) To BLAPR10MB5138.namprd10.prod.outlook.com
 (2603:10b6:208:322::8)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 9b63758a-97d3-43c5-4aff-08da283b41d2
X-MS-TrafficTypeDiagnostic: BYAPR10MB3351:EE_
X-Microsoft-Antispam-PRVS: <BYAPR10MB3351E2D30BC37663D504E638F4FA9@BYAPR10MB3351.namprd10.prod.outlook.com>
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: kWWf3OVN29kuflmR/n1xzfOW/csqyZFH/WVF7WSMCVw9gOMwk6ZXDQ8VeMC/sTvUj5PE3iyzqSCsZmb4uGjldNyvchMMcFuRqoTpa5dLLg4lpvThu5cp+dXTRLeAdNveT8/9sLhO9DjEvUjD9CK9jfCNOrJt0X5JuiIUwKYN7JsAiMRHZAGsw5C4+4flyECMs7ow5zZqt6etlDtzfT8XYfyuR4VHxhstzn7G6hTxrF3A0gBmYztSb+otzIJUG5yyEgl7cOuN6A64XQ26HUR2g4zNQxVQBQEBvbMvTsA6ah0ELDNFyUxdJWbi7ZETgSsTlP4RmDmhdvWHtSOLTwSM4An3E9FO6u9JL5xI9qhFl6gCs5iZhKCsMKsRMC1iVdzPADjcMEBB1mXZML8FUQWGvYQ6nor4ATyO/n2qfPRE5vKKas4HMhtlQpDRzTodnkndIPBrkqQi9aox+7QPoNtRnPmoGIe8z4dvjE5XFD7V9H5BuIrLjjW/txWxYb+vQMlnAYzsvRA1Dhz4d24CZTIbA/ZumJE+y5oKS5ZtqMmVxuXxyU02bC2VmA9Nk/QukPpaOyw2mQMB5EQINMKzGJukL/tQDozBPu3h43X7LN9jFSdZc64Sne1ov2pU+5pXDamYv4Mb2lQImEmF0BO0eX4iCMBO/D07U0WdzK8SUC1qFknM38FAUJ6L7qXYvdra+qkI9Eolyi26Zqg4L6DX/R1bPg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BLAPR10MB5138.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230001)(366004)(6512007)(5660300002)(52116002)(44832011)(66556008)(66476007)(4326008)(6666004)(66946007)(6486002)(2906002)(86362001)(316002)(8676002)(508600001)(2616005)(36756003)(107886003)(38100700002)(83380400001)(38350700002)(6916009)(186003)(6506007)(26005)(8936002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?waXm7aJFOY8tpGW+5Mc0+/elCuwOQzDNEhEO6Nodsce3YBTF8qyNmxar6l8U?=
 =?us-ascii?Q?A4zzyKV4okndbs8zl+k+p4dy3/UcEIgeii3b7/zGwaLkZ9N/bku3AbvOHNAZ?=
 =?us-ascii?Q?tbNyc5FhCfYj9CgL2v3RlHNOWPW1/H2YR2x8S7fAUVd7UlkKYRl8+LY+piex?=
 =?us-ascii?Q?3G8ZzoxentprCMTKbX8Plung3wyqXVI6bK3LgmdZGNbikzcQJ/pXuQRJuibG?=
 =?us-ascii?Q?mHBn6KEZEUFAEI35DpNWJemuQQsDNwIEG8lwV+S9TNVCM3Sybtqtu2dFZlvk?=
 =?us-ascii?Q?hoePQh3dSE/lVZf0TJLeHrJ2qbZQzCihl5lTr7UhKt+AMWl+VcojzrelwBuG?=
 =?us-ascii?Q?H5whZSTenkMMuyMKJk2TUuAESlaeFKunI/P7cZZFI7aYzn8wTLzHh5iQ6LMS?=
 =?us-ascii?Q?2niCwf45VsJfVm4d4yOauHSeHb9dPfN4N8TXS8GIDeJ5z1BxPSfZS3J/abYt?=
 =?us-ascii?Q?aNo4y0l3Wqc7VxcX4Vg+85PmQwOBbiVObuLRpLUFRoK1lYEW0sMu7WIST1Xm?=
 =?us-ascii?Q?2Jv0clyreQ76Uv07n/2m7c3jm15Y0mjpbgg0rIrqOCdrLKr+pDUrusu+gyd0?=
 =?us-ascii?Q?tWs80OOkfeb99cCVRHFldwS9ZtYgwnGidwInt9t1JmHZW6ME+KAi1b0xSsSZ?=
 =?us-ascii?Q?AHfCtcDKagc76MQhRvWyTtd/52ckgUGQA7Y5RZzF8W3B+CJ41s0i25WenHpC?=
 =?us-ascii?Q?ecHIh/8r5Z3Ge9pyczAcPfkX9HZVg/XOQ0jj7IVksxhLkKXqhY4LzvHZ1shK?=
 =?us-ascii?Q?3fZTwE5z++nfqJDbR2cN0jW3+gHvINGQVvSmahZHLExKz/uxBht6KdFrihsA?=
 =?us-ascii?Q?DPqLMOmTxwB7zkMEuTf7+IzZDGOcUgK60oX3f5Rx/eX+z5dmKjjW+SVUFejA?=
 =?us-ascii?Q?8aMYKJZeLpp1W/+rlRLkNYf4U1S33oLQ6I+9g69+zcHPZVwUArsYHUtSbp8i?=
 =?us-ascii?Q?2o4fbHNChxxjiN7PjX/FOvd94GBESEiA1ZlSt09CEzYygtmX0YWOmvn1cw+E?=
 =?us-ascii?Q?pjLzo0IxZWFuvOlpIAi5IliKfDcvgVkUvAsKL9s/2CvnMFf/RGg+GfiOo9BP?=
 =?us-ascii?Q?T7pxouVeji/nqaUd16MvrYudhQ8IjjADMrQzqxJTVJQFtddqk+T0NB0LoitL?=
 =?us-ascii?Q?2RoU7PlyZWDHusuSc1MCQM4LRQwGU0VdapX1bzBo4N66j1ryH91+hpbidlpZ?=
 =?us-ascii?Q?3DCiq70dePfASQhRh58+EWukkxQQSHA9PRM63tClLoz9SvJMfASIyu9sDNME?=
 =?us-ascii?Q?9TjoQtAZODPEapU5fk41vYsnvcVi+4he/ekZPzpPg0e3ei0h3ypHtJAd3aBh?=
 =?us-ascii?Q?psjj/KBK5sYjGpw8iI/EvPr+otbVe0OPKY67KZcG7I4SQnWxYQX4yyc7daEb?=
 =?us-ascii?Q?IdLfvxYDkLRU2AGz5P2nl6Xy4i1IxLhmn9kvaH/CL0iZINTvgPMBiuGlyeYA?=
 =?us-ascii?Q?65jpXK/CjovcZ4d9VTcriPE0TSgaD7UwSMoKuSQKQ7q5UFe58NLO0FHz+bEv?=
 =?us-ascii?Q?vKTRQrEvENrsiCmpHi4zFqaHvm9WuUYfnUTzX6QvPre/FHjoVnQtTI3Pl8gt?=
 =?us-ascii?Q?8PMzF20Bzrm6+Pqx9tHeZg+n0B84BFefFXyb5+0ANO5wXn8dFD1r+Z0BRP6k?=
 =?us-ascii?Q?wEmW+qQ+XDIg4dhADXdM/m4FYD7Eal73aw7YgE++tF6PdYw8srkQLWGCSX6l?=
 =?us-ascii?Q?Jzfy4syTgt60t8hOJBTM1917fZEk2U4GqYzhuAZ17EpAKTX3XmGvLo4zPkKb?=
 =?us-ascii?Q?oIxlc7ioDmdRc/h/zs0qJ6uE7M7ludY=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9b63758a-97d3-43c5-4aff-08da283b41d2
X-MS-Exchange-CrossTenant-AuthSource: BLAPR10MB5138.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 27 Apr 2022 10:47:00.1171 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: EVpUG8pLPuc2g6Tbfu/CTt93YKaM8duCRnk1VaElfs+P3KSsDipVYyF1nay7fdRuKosHLliGgJWENsillKWLTA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BYAPR10MB3351
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:6.0.486, 18.0.858
 definitions=2022-04-27_03:2022-04-27,
 2022-04-27 signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 mlxlogscore=999 mlxscore=0
 suspectscore=0 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2202240000
 definitions=main-2204270071
X-Proofpoint-ORIG-GUID: mOtDaMAksbCljTv9ur5_FqQoLzyNzCd6
X-Proofpoint-GUID: mOtDaMAksbCljTv9ur5_FqQoLzyNzCd6
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=darren.kenny@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Wed, 27 Apr 2022 10:47:14 -0000

A recent fix that made appears to have broken the ability to create an
aarch64 boot image on a x86-based host.

This was due to an overzealous testing of the architecture when building
grub-mkimage and removing the code that build an Arm image when not
built on Arm.

Fixes: 8541f319 ("grub-mkimage: Only check aarch64 relocations when built for aarch64")

Signed-off-by: Darren Kenny <darren.kenny@oracle.com>
Tested-by: Selva Ganesan <selvaganesan89@gmail.com>
---
 util/grub-mkimagexx.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/util/grub-mkimagexx.c b/util/grub-mkimagexx.c
index 1e29e255e8d2..a1927e786928 100644
--- a/util/grub-mkimagexx.c
+++ b/util/grub-mkimagexx.c
@@ -1631,7 +1631,7 @@ translate_relocation_pe (struct translate_context *ctx,
 	}
       break;
     case EM_AARCH64:
-#if defined(MKIMAGE_ELF64) && defined(__arm__)
+#if defined(MKIMAGE_ELF64)
       switch (ELF_R_TYPE (info))
 	{
 	case R_AARCH64_ABS64:
@@ -1667,8 +1667,7 @@ translate_relocation_pe (struct translate_context *ctx,
 			   (unsigned int) ELF_R_TYPE (info));
 	  break;
 	}
-#endif /* defined(MKIMAGE_ELF64) && define(__arm__) */
-      break;
+#endif /* defined(MKIMAGE_ELF64) */
       break;
 #if defined(MKIMAGE_ELF32)
     case EM_ARM:
-- 
2.27.0


