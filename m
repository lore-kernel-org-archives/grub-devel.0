Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BB52AC3600C
	for <grub-devel@archiver.kernel.org>; Thu,  3 Apr 2025 21:06:19 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u0Rl7-0003e6-6q; Thu, 03 Apr 2025 17:05:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <patrick.colp@oracle.com>)
 id 1u0Rl5-0003du-T2
 for grub-devel@gnu.org; Thu, 03 Apr 2025 17:05:55 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <patrick.colp@oracle.com>)
 id 1u0Rl4-0001To-27
 for grub-devel@gnu.org; Thu, 03 Apr 2025 17:05:55 -0400
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 533GJX5p005871
 for <grub-devel@gnu.org>; Thu, 3 Apr 2025 21:05:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=corp-2023-11-20; bh=7u8toZEmOccZRc9n
 DLOGCc/QchbsPwdXTEgDmXc7woY=; b=LfDgB7caXtQC+V1Hu1kd4RkVeG98FLKQ
 eB06cBD6bXTluVnZTDDPpPjnroYC0QtiuMY+UWNg8iLTp0Mruzefds1pW74/JiUe
 r2xH0vzVv9RPa8a2Jqpoo2ARc8PHcx4vbPWfvNk69YuFiqGim5XeBwRy2voU5UgT
 ucofSJJIs0e8PZNgbIXefcdxV5EGReT/dq1CWaqv5QbcC0gxKcTRoySPksC4cXxV
 b+z4nvg8Qcf0KP72Hh9i4z7N0DnvLOeZOzGqcgoaHiy+KSzNhTKAgo0chVf4PIkH
 LEMpEXPafLelDKr0PtaPhIcrGBExNnHsnAXrqSzMNgXnq5HQlNN0DA==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 45p7f0nrfe-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Thu, 03 Apr 2025 21:05:50 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 533JXsAS002563
 for <grub-devel@gnu.org>; Thu, 3 Apr 2025 21:05:49 GMT
Received: from nam10-bn7-obe.outbound.protection.outlook.com
 (mail-bn7nam10lp2047.outbound.protection.outlook.com [104.47.70.47])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 45pr8tshpg-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Thu, 03 Apr 2025 21:05:49 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gsHHf9fewmj4NYUx2wCeWkkFW/dvrMwiicb/PFbMvQgty0r0zEFhfgaWCwTXRLYouEeZj5CVMZrC2h1GME2QxVKZECGQInyUx7jy0+iu7lleL408SXY3JFQ/HgmYjhMq6valM81aY+PyK2w1eofOo2TzqC7A4osHoHd4298SXmGFYCo0w7CDxGMbR7QxBxf7QT+SCLAiJjykU2Nv8JVHPM8nzNciNZkI7Vg96VjSAJwcwQqHPXbEyjtB5m7P8hZ2NlqtyqE9ez7KOyAu6lcPLb9sfHxOVCbDVTIXJyiQN/NC1FsX5Yy7/a/S1LxIStEiDLafLt80fYiCy+ktr7GnDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7u8toZEmOccZRc9nDLOGCc/QchbsPwdXTEgDmXc7woY=;
 b=cohyQz50PNf3zglubnyyuN7bugPImR7jR51cRLi1XBq+lOecvjp2ifZdq9TNxmEThImVhSxSuu3vQD8PHjdJpEGf+Ke/ypMIvIHCUEL2JGaEPKDCQYOC0NYn+c3o7GarRrUoOHtIPliqRh2M/S22HhWAtwUWzERmZPbOBsBj9ms7EM5JfkPWvhFoXqqTf0/Giwx5FyasvlhT2WlQ8gOFaed8BZGjCZOCHeMKZM/r1Uxqnt21MSLBjE8rsiu0b085hjUx723GGRYMTD9jVuStM+e7gdXnTO6Jig5dUQjtf4GoHn2VzDfZFhJcFq/YxeAUQGzlnR9EpTFR64VuAWCN3w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7u8toZEmOccZRc9nDLOGCc/QchbsPwdXTEgDmXc7woY=;
 b=ZthcD7DCUJNR1/UYEl1jbq7rrJk8kmrqSqcDbWJbZSe2Y1YRp57Gc8sxJy39wTEgAPCTN212kIHjEHLy722WuUybhDKfv0wYe++NqeiwgA6oNzDxDMxnERZMv5udWlWkI8mWlpmaAnTYv+GI1BFs6K0ziCKtUH52zgyMkG5SIGw=
Received: from CO6PR10MB5412.namprd10.prod.outlook.com (2603:10b6:303:13c::19)
 by CY5PR10MB6239.namprd10.prod.outlook.com (2603:10b6:930:41::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8583.28; Thu, 3 Apr
 2025 21:05:46 +0000
Received: from CO6PR10MB5412.namprd10.prod.outlook.com
 ([fe80::522b:8ded:3ca1:18d5]) by CO6PR10MB5412.namprd10.prod.outlook.com
 ([fe80::522b:8ded:3ca1:18d5%6]) with mapi id 15.20.8583.038; Thu, 3 Apr 2025
 21:05:46 +0000
To: grub-devel@gnu.org
Subject: [PATCH v2 0/1] Update linux_kernel_params
Date: Thu,  3 Apr 2025 14:04:10 -0700
Message-ID: <20250403210545.203176-1-patrick.colp@oracle.com>
X-Mailer: git-send-email 2.43.5
X-ClientProxiedBy: MW4P223CA0001.NAMP223.PROD.OUTLOOK.COM
 (2603:10b6:303:80::6) To CO6PR10MB5412.namprd10.prod.outlook.com
 (2603:10b6:303:13c::19)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO6PR10MB5412:EE_|CY5PR10MB6239:EE_
X-MS-Office365-Filtering-Correlation-Id: d1fab1b0-b0bf-43e7-f35a-08dd72f34d9f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|376014|1800799024;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?VvDlEBQrrm8XCIgzWCW0aaMf/Q9rzT0H0HETYUxNq8Ttlc3mTTE5UrJJcz3y?=
 =?us-ascii?Q?yZSJyXSu+fHlPgqAm0oy95syTr9Skrbed8tNRSwWiXX6TzCC4w+zMpk0ew0b?=
 =?us-ascii?Q?jHqsYMQiQYh91Aui0Z2AaNa8SxkREDqMcL9X4LZYtroksyV6XFfITkQN6kss?=
 =?us-ascii?Q?PfD1EBQWQXH1QilmrO8BVtF6xeJZdh9qD4piYosQ/gf6DjVQXgRchPX2m7Kv?=
 =?us-ascii?Q?/jd40leuTaajnPtuJ+yzUcTHpadZPR+E1o5Fq8FAyYKsOnjQ9As5vQl6Ooeh?=
 =?us-ascii?Q?RKRu+6HRF4Gv64wR2jGiAQVL2T+TgRi4PWAW4WHCYTmSr0atDHtBkt/IR6Gf?=
 =?us-ascii?Q?oih8XFSZIcU7upfxsUjm7QJPTqGzOsPoo0ty0izbcHzpVWGbA3b6YTIWNofY?=
 =?us-ascii?Q?j0EYVwUyopxfWnmqi1efP4OQRgVG+rLY44k15RL3DAtNH7WlO9m2AYS6q73/?=
 =?us-ascii?Q?IWv7lE7fpxp8qAPAT2bLCORd2AYOxKHIO3CZ92Al245x4vMHTSpqU8YQLehB?=
 =?us-ascii?Q?7Q3DJf4g7f7A8OOLpgVyQaRfmSDLgukFeadCexwm50VoDfyNXaSAcW9DNZJN?=
 =?us-ascii?Q?ojlHzq5WdQyx7zYd3EAIrdzF8/LUOwpYBXrLtEZtJfnTXEosV7gZOjTFdoi8?=
 =?us-ascii?Q?KMd3H61saN7Gaw/Ps47BPt6RROydhgU1IoWAizvIuFg8cUpv7Eo5stHlUtY4?=
 =?us-ascii?Q?BggLlPpoM/sv2pAtSUBx1iez+6Sie/nvxiekFKF2GIYoU3TGwf1/95xUUGRv?=
 =?us-ascii?Q?wTvkYK2QOG3Yp85QrDn1Cc3SnzONKUh+ASClR8qLyORFzMvsY6M/V+TmgQtR?=
 =?us-ascii?Q?24mhWShd2Zn/MS4mOsUxfkg+QYE0RimcM9pGCeqh0jCxe9cfHC6etKmgVugR?=
 =?us-ascii?Q?xW6Tzw87P6Qq+r2hqf2LLqVsuSls44hMT2+dzY7t9Mbh6cM5ZHvGKn68SQbs?=
 =?us-ascii?Q?eJb7DouMRLT5LmSc5gq7HOvWXJJKSJdMB26cQV//E6RGq+oe3ZJIHQcsIUPy?=
 =?us-ascii?Q?OkjcegObtzY+QYZpfaA/2MvMNS/tUawrxolGY/w69517/2xs8QgSyQZq42v7?=
 =?us-ascii?Q?drSmOfPxgHjpt83qYfq/8H0MRPVhr/GNjNS8IlOkj5GNNEyJp2W4im2UI3Y0?=
 =?us-ascii?Q?B7Hb6MMBPa91Y/52wi3mqZA0uzVOPwPimjQ5ng6mav1WkWfDVgWm1sOv4dyH?=
 =?us-ascii?Q?498zSHczFbFGrLOCQYghiZ/gqhsE9p6R05+3GHKlllSjKhweOaWsgdpPKvwt?=
 =?us-ascii?Q?KxyXB8CzshwxkYxtDv8axF/hV+EshEG2lB9KNpOWJp8mw3IFbpQ+Hs+4yxz1?=
 =?us-ascii?Q?sSDeft789Q+ZbsS9ru8l80HElTY9Pzjs4zsoLYs7Yo80/CQ8lIIt8sjrW3jV?=
 =?us-ascii?Q?wPY2rl+Od9Cf7Rn7sBTrDHzNKuqZ?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO6PR10MB5412.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Dt4fcjU09JAeQ52ZOF76hz8RnBL45dV5/js2dO+zeseRB1KROB8szpy4Cv6x?=
 =?us-ascii?Q?kgroDlXoD4ivhZrqxB9j3HwxIULfb/gd9vGRyA+epplXZvzQ7sf6GXShged8?=
 =?us-ascii?Q?xDH4P9M2vEQ1zVjmNiOI1o7R/Jlmz+4nw2snhUUkQcPv4XaIunw/wDpj9w9B?=
 =?us-ascii?Q?vgSxlr48hdbQfgHfVDpu9wp+9e5iEX4vG/8Q2b9Za+iv4gRBpSaWO9DtXk7p?=
 =?us-ascii?Q?uH8OLFgH0KhlcYc/3X3EryCfz2ztabyXDNF7bPoCy4BZrkFNTRLUq8sUicDT?=
 =?us-ascii?Q?wvx7oqomQPTezw1m3d28keVfW7+InrAAhX6PfE5WWYxUQoTuH9fqXQ9kyty1?=
 =?us-ascii?Q?7fQnAFFzyYM49dO2aXbmf5zejqlz+x5OJW7isyfUAcQqRC9ObNIFyHdaBdUE?=
 =?us-ascii?Q?Iq7ILeQZIE7UN7xWxYqNYT0Qxrd6azQFi+yOpMEm+PSShYK27hepN6Y0jJT/?=
 =?us-ascii?Q?+bcK0YC1K7uxEzTsnD5N22BYhlSnXKE46SxsJxX6DZSVXighHmoMM6cq8h4i?=
 =?us-ascii?Q?ZnohMCO+qkyWYqEW/gWhXTPXea5E6uxpR0lsyFSGLsujfjPVEogpO8fdONnR?=
 =?us-ascii?Q?EDIzgPVW+rpZ9mYZ20DQ6kWfPbjh287FtQ6bVek3o2a7qf2EOIWgPjlzaDvm?=
 =?us-ascii?Q?1ROBr+/b+zf6YTQ00EEyliMM/ujV1HrfnRTxB2ycp6v2nU+I03rbMZyslNXu?=
 =?us-ascii?Q?gRHw8dCdutalsc5QS/KkDXaiO3Lw0qYJ1w9skMSwMgI/u40gBTim5vEIFZVZ?=
 =?us-ascii?Q?PndhaqXaDuYXvb3T5T7Ru2qvbhgPaGykw975hChipinkBJOZEyTtpK9ANIDS?=
 =?us-ascii?Q?v4uY66nWRG6gCpAiFiHzG0PVL/T712yj69/7FqT3cTx5mSAFlZLwzMUVaKXd?=
 =?us-ascii?Q?opYyimyF+R97XjsrUp2tkyn7xIUr00FsOdssOJrr2g2kZdba57ZLTDXwFPro?=
 =?us-ascii?Q?ASZo6gK6wQSon5aTf9Zgdw+ZnMw2ImxVcjR5ZrQwJglvFUxnqg0YHXefb4wy?=
 =?us-ascii?Q?u1SfPr7l2LkoDt24243hsP4OaDbarOoqZa+xM0S/W8Z1AVr7ehyz5MwnnHeX?=
 =?us-ascii?Q?cHmFwxkD1J1OqC7t/VRDxjRHLnvaup3t/tzck707/GY2pXbe4clKUWX51DI0?=
 =?us-ascii?Q?i8YJ9GGZ0cM4bZrP/5lgMjCIHqwFVZDKKdxLfbjRTk3q+LQbhpxivxVdtNz1?=
 =?us-ascii?Q?H9CdWdk8+ssrpdP6D0DxNJG5meB9I6IsEsjcx+1Tj0uB04Gc0AEuBBCuJ0Qg?=
 =?us-ascii?Q?+QwCup/wCjwQ6O8qA0NbKhT93liBfXZybwD8J6r+rOFAbMmdjhqqe0rwach1?=
 =?us-ascii?Q?qNbzoQVu/OR3D4G8MTTtTxh9ojSOcxYIJP+CKuhDakqNSYntI7B117c6E8iE?=
 =?us-ascii?Q?hj7HwmjGDbj2AaJVig4NSw0gfR6dvVuJMXJuPYlwQ9xUMxAP1qfA7YaokHQW?=
 =?us-ascii?Q?u/DlzjJ007iEhlxTemGM8GoyzZf5P9gC5zvzMRgNAZ81KA0PNZDq3QbdZzpc?=
 =?us-ascii?Q?lOaSuRWctNHrH7g9oE8zP2XICUYb0cbhfmxv38GZ09LHIK/H/89SQ4veEEMc?=
 =?us-ascii?Q?uQGjMYx+otwBgKDqiThIahjo9WxAk+jsG1gV3ekN?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: svRe7yJWRbxvcjaJIGZE0EqzMKXPsSmeBkPtTKzP6lJ+WrVFqOrpHn/XmKYpKfadbZPNv40qOPzQV0y2+sDhYBmjM55s6XIQWt+2tCY3PCId1vn872ni758PabE7MSzw3ri9bpu2D4UJm+Qxvm9BbRIP9d3lxkJavkgUwn0tM4pSLNBDFUude8SxmLHZ9xHsoXX+kRXrx6f1LSeZdwS0+T7elDFWCcYG062l/KD05vo82aIqF6xzIhsXSNx5gbmWmE8hLC629J+UX3oQR/SJ0YNZs7C9EkuYJyfUJHTEqirmzHCsOtTlAL/TG00b51Yl5e4JPiIItSQj2ywbyWof+Lg/9haN5CcuQB8S9ktSGdxA70+QfrKYT3g+WUEhmxkNwMa375gJhNINpwr6t9AKjkh+fGguTRXaQsCIlpbcoYaiFs1b8Sq/08IS+Fy+y7BI4XMtftnbI2c1qsDpyaxQzYQkylZVlZmL2JyQ5ixWQhP7/a7jXjm6aRzXpvX7FVpK5R6LDx6AWQf939oNaEqSgtfQaRXE8B367jV33glm5vwgJRqvjK3CwQDxyT2A7VBiHtDfB8dS1lsKvkUMzAY4l1pYqTvQYavcqpvoCBcQHPo=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d1fab1b0-b0bf-43e7-f35a-08dd72f34d9f
X-MS-Exchange-CrossTenant-AuthSource: CO6PR10MB5412.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Apr 2025 21:05:46.2495 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: p2ev+iTU/Ow4+7oHJMbJZJZLX0XpnQ6G/IFbBuTqE81RAk28eMbzdCSNcNaHoyRunThnoC+v1yJCn6joYHuZVw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR10MB6239
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1095,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-04-03_09,2025-04-03_03,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 adultscore=0
 mlxlogscore=999 mlxscore=0 phishscore=0 suspectscore=0 spamscore=0
 bulkscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2502280000 definitions=main-2504030111
X-Proofpoint-ORIG-GUID: duv_qaJ9bBaoiSxf6oPvOOXbYS2MTaUW
X-Proofpoint-GUID: duv_qaJ9bBaoiSxf6oPvOOXbYS2MTaUW
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=patrick.colp@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
From: Patrick Colp via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Patrick Colp <patrick.colp@oracle.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VXBkYXRlIGxpbnV4X2tlcm5lbF9wYXJhbXMgdG8gbWF0Y2ggdGhlIGxhdGVzdCB1cHN0cmVhbQoK
djI6Ci0gQ2hhbmdlZCBjb21taXQgbWVzc2FnZSB0byByZXBsYWNlIGAgd2l0aCAiCi0gRml4ZWQg
Zm9ybWF0dGluZyBvZiBtdWx0aS1saW5lIGNvbW1lbnRzCi0gVXBkYXRlZCBuYW1lcyBvZiBmaWVs
ZHMgaW4gZWZpX2luZm8gc3RydWN0cyB0byBtYXRjaCB1cHN0cmVhbQotIEFkanVzdGVkIGFsaWdu
bWVudCBvZiBpbmxpbmUgY29tbWVudHMgZGVzY3JpYmluZyBvZmZzZXRzIHRvIGJlIG1vcmUgdW5p
Zm9ybQoKClBhdHJpY2sgQ29scCAoMSk6CiAgaW5jbHVkZS9ncnViL2kzODYvbGludXg6IFVwZGF0
ZSBsaW51eF9rZXJuZWxfcGFyYW1zIHRvIG1hdGNoIHVwc3RyZWFtCgogZ3J1Yi1jb3JlL2xvYWRl
ci9pMzg2L2xpbnV4LmMgfCAyMTIgKysrKysrKy0tLS0tLS0KIGluY2x1ZGUvZ3J1Yi9pMzg2L2xp
bnV4LmggICAgIHwgNTA3ICsrKysrKysrKysrKysrKysrKysrKystLS0tLS0tLS0tLS0KIDIgZmls
ZXMgY2hhbmdlZCwgNDQwIGluc2VydGlvbnMoKyksIDI3OSBkZWxldGlvbnMoLSkKCi0tIAoyLjQz
LjUKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnVi
LWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUu
b3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
