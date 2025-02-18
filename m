Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 83BB4C021AA
	for <grub-devel@archiver.kernel.org>; Tue, 18 Feb 2025 18:02:19 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tkRv0-0008Jt-Lh; Tue, 18 Feb 2025 13:02:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRuy-0008Af-91
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:02:00 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRuw-0004sj-Dx
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:02:00 -0500
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51IGMa0e008578
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:01:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=1sZcdAqqHCXxw5rw49
 0eMbnYvRYd9XeoWTVZNnEwcRs=; b=WNfHhKjdGs44GHZJBDrYUNwuj0iaFitCpF
 RqTFf4ijAVBYryLDvNt+mS/B7RGStdW9uLHBKllb9rLMEuYRqVZdjQyaszUykzEA
 /bjLXviGJNfkmFwkUE2bxHFXZ71hXYRBtBEjviaX6QYMAolNukAmYOqqQiaH4z18
 v9R7Hmxb+CzejHFB5L6EV+Dd56IeM0TloiF0wtMGDSbDNUhkj1+vDadolUzvelz4
 qOTVnCHAmxxiAhhOUPjFryteX5rM8tBYC0adi8rV0Eo9py9fMXiBjZqJ+atlgXSG
 UszE4SW9qj8F2xM/nhKg7yWdiFqUlfzs1fZsx85JL1vCW2/II/kQ==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 44thh077tu-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:01:56 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 51IHrQHd038762
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:01:55 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2047.outbound.protection.outlook.com [104.47.55.47])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 44thcanfr7-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:01:55 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BfJe1MyeY8r3LP12F8MzMbsaXDXC6DldgGzkjCL8ByTUsPgeQ8tdTo+g6wiXWC4jcPu+pCWHYIYl4ErmEa5Ur/YSSCLVRhXX1ZfjJvdUexwlojVfVHxaQja1q4UtnhUbMeTjYu/UIurkssiTCVR2wkE+1N3jebMedlyVuA+hSl2EV+oKpTZgE4t+M2Swo7B3ctMlS/tAj1rZ2wi3myT1JGON83nt1dWgoTyMHuSZAcpaub0+dpSh1jE8rRo59lCehjaRR40KJwtsm2+9lo7pnzex+9RxAMrqD6298uD5aBK/xf3hYoo+84cxJ2PQC77tkGmPWC6lfWWTwFTIIGfL7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1sZcdAqqHCXxw5rw490eMbnYvRYd9XeoWTVZNnEwcRs=;
 b=JQ7OZ5RvgxvvPpAZ66vhgzmDBW96bNLD7IjtlZLhqn4/C2zGTPYjyW1aQeIcNInkffz8kjPXw13CS7bzUi5/0X/LxSvJQ/trfVGFWvCB5DopTPJajOmp6e1PxznnSua1Mxcl14pT+++t7DQx8L2UkAbKGZEHFpwGIIpdBRsKixMu/s/vED7DbjSQlP52zJRNBJDNGdkQv1jyLUSDpEl9lMEL8ZinTWAianSCLuLe4V2noHXL8YeDJ+X0QLkd9dvdYYd51kLB1pEHUW7o3lC25FjBn4NTGqnuzwhpj2ps83cn6k3ZVu/ZLu5G7KTNREIfyhDv2EvHRfL/jyXDm4D0Iw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1sZcdAqqHCXxw5rw490eMbnYvRYd9XeoWTVZNnEwcRs=;
 b=X3RO8DaRULDRf8S4baSfVBBVvTCoGOxeNTbpcajFMsdcY4Y6/Q6XpU6+z0NhvQZQjrMdIW8Yu1jgFWBDJMf45rjcinbRqCnh8g0a6JoYw5AxpdLOP4CqBrd+FxvezoD4e47t2RQHbRNVTAWFUB4H1pistt9I9RXtSmC1yZEhRSo=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by IA1PR10MB6267.namprd10.prod.outlook.com (2603:10b6:208:3a1::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8445.16; Tue, 18 Feb
 2025 18:01:52 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8445.019; Tue, 18 Feb 2025
 18:01:52 +0000
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 09/73] fs/iso9660: Fix invalid free
Date: Tue, 18 Feb 2025 19:00:15 +0100
Message-Id: <20250218180119.16617-9-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
X-ClientProxiedBy: WA2P291CA0044.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1f::20) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|IA1PR10MB6267:EE_
X-MS-Office365-Filtering-Correlation-Id: 520889b1-586d-45b6-fe68-08dd50465266
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?CB7uXvAzl01Kpz6M4WNckJgwTlU7Xa7bemstAZX9DsCpvDSuUKQkR0ZARF1V?=
 =?us-ascii?Q?6ChvF1J6IJDeN0kdIo2HXNf2K/peSm2Cd8GL0OaXyvT2FPGQn7JSU5e/ndNf?=
 =?us-ascii?Q?DdpL5KCxd1Gh5HV9JL5o9j4aVqbwLJdupss/UNO2grfnQ80fmgOFjeNf26t1?=
 =?us-ascii?Q?sHpn50D1LBMktCBUXyYe2J+nRL7SePCmv0IoOBgnTNeK2QGWOVy8qXuikHC6?=
 =?us-ascii?Q?UEzPfypr8RjY16SbGVg/JanKm4ju6IbS7NY9roc8kMP1MugVI66pkyn7A2TK?=
 =?us-ascii?Q?prlCNxqVy0ZAmnNr6HgK3Ltdresi7yi/aT8KIUc5zF+qzPlgRnHFuQ4/dS7S?=
 =?us-ascii?Q?hMoQzCqo/+e0jJxgEPmaaHOi+s4AGwIMHuY51pDsCnceo1o7/HJXZyEB8acP?=
 =?us-ascii?Q?CKIJ0Vx6J25XZ9ciVQ+xS2c36huEgywe7QDcP+71sf5pyG39TqnhM/t2ZJ91?=
 =?us-ascii?Q?zjpfwVmOPZH65Ihk37u9yC1pFVDhFFJqyAisNfvpoTnXTUKut/NvlKkwhSfB?=
 =?us-ascii?Q?S7vFljOG/Dqh+Ffm+fJZJ88ccO9nd3jjDLY9FrmKd01ATwfLlEGMEPUXFk7T?=
 =?us-ascii?Q?uhhdL5Ouba82tySF4dBdRcwxAZZwzr2HX/SbhmbmjtNtG4IJxoc2tlpoQ18h?=
 =?us-ascii?Q?US0aOxSrZYXamtbHDrDLTY2iqKtxIZ7vc7AeqDJBJSkI1NIMqeb3K5V2ZbFo?=
 =?us-ascii?Q?xsu/5ovW121Gi08fnfGxQ1MKgHUhRo6Lg3hTbTtmVkYivmZSlqt7ua/hP5KJ?=
 =?us-ascii?Q?ysOpyA5opUsPWc566WYBaTsOANsLYCxTZmgTCgrmh/QR3PnONvXFQ2fQu8R5?=
 =?us-ascii?Q?Zj27tNca4VN2bbx7DHSMf4+PSxFetaBU+kC2a4evr4ugAgBqENGMej3QkVor?=
 =?us-ascii?Q?hxqF2sIsARR7MaPqORd9b61j1s12uZCmOqDUIep1PdFmGlG9RhdwccX2BqI9?=
 =?us-ascii?Q?jkjReGRYk/gXujCzmOWNzXcfUDUQCupGUwb9nq8wHpCEULLP0+Zv9CUubY7/?=
 =?us-ascii?Q?SwMDAH4srii7UVB5e9tMDe6BQ8o4iEEIwpGSI2FaWp/qQf1XPnrm1Bwmw7gv?=
 =?us-ascii?Q?cF1lPMCgvEXgcQ/xasaCnQtHJBpaIP6hbbdhRGJ7vsOFIS290iFyrBETdlzr?=
 =?us-ascii?Q?vVyjO4wLK52/4q7P0E6IH2doaXuJbBFGTKmZ4/EdD1ocFxKz8pg8xbjlPv+v?=
 =?us-ascii?Q?6rQpQHTCpZeC+m3REsH6HGGjzdl2eyA9Cy3ewmCqCg+3r4CStYMpgxDdy7kQ?=
 =?us-ascii?Q?B0CneYuiBqBx/iCoURSXQdyiXU1QN1KcD9Lw6BRNThu0RpbyZbaMgs4eIqP8?=
 =?us-ascii?Q?TjgYdepwmNfQHhbuRvcFghgt7gEacCcnfJ179Osgw5IrbUIJbJMzFMweybIo?=
 =?us-ascii?Q?dSjIG94MEV7zlyqzR+BLR++3wheZ?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?x+jugC8NHmqQEfcmi0MAm/YQQvWWKJCX/cVrVEI+QjNujl13rVTbBis7Yalc?=
 =?us-ascii?Q?6vZEDWLSQto9B1dy6g6E12AvHBoLrINzM+svLo9wZ+oMEpov57qi1j706nF5?=
 =?us-ascii?Q?oHYg9REYejl3PHQsQ8arZj6f9M9aqPl2xwbbzV9hXS0U+MXeX84BfCqERQs6?=
 =?us-ascii?Q?7qrxvxXeECknGzOHyFBXNHo6IL3czBxcxw1vzZWw9vo3V1lbb0jaJXO5379z?=
 =?us-ascii?Q?5VC4Ly5e0zGPrisKhSwZ3WvOuvC/PfAoYj/jMaoVEYErM+BFuoI80osXhn5J?=
 =?us-ascii?Q?J2upLyuImMb+nw+T78NmAn8kI+wgex++Fa5QNTQAMQqE5yj6GEIs6/0QT3e/?=
 =?us-ascii?Q?7IvwBsXzu9Z6KhFHJ+pp3HxnKl6xd/IduAHthJ3jRLWsLIxpkmqB9CbIzTIV?=
 =?us-ascii?Q?cbrZkfHOnek0sCne7vaAxIfdWwwf3aNgRfWnEiEz1XzBJS0N1JSgLDne5CRf?=
 =?us-ascii?Q?0kjU7G5pHUyTC8sHUcjyQ4Fq/kgdFjD/8NtPi46mWKqMalLgAgPRNU2yfT3V?=
 =?us-ascii?Q?yp7T24E4s4ZwblG9DljRUcwGeYgamydA0mT5CHw498iO4RQaX2YEme6Bg+ZT?=
 =?us-ascii?Q?g9zbSbLZyGOTTz7fOSfnYN/16jcpiCRgO9ZllZ9HhA/7StLmxiQJHAgZ39fu?=
 =?us-ascii?Q?MjRDq+qP6HZ/pdDTD73tualPwlO4PdDFSwkNBXttxy2C3GUhFOpCchI7BbtM?=
 =?us-ascii?Q?XhsWFdYYSuevl/Jq5dDluoSen7k6BxJq+KYhuxRLBpcknbuGiiwVnTU8Q6qm?=
 =?us-ascii?Q?IHt+FTh72YLMjsAMMyy2nRBddZp4ESAajHemUuSSRHkEHseAaLCsUKzj0iT4?=
 =?us-ascii?Q?8R48b6E4j/19vWEsx+gYnsZ/RIRWzk9NiGyBMXFGvP3vHIJdbUo/dxIprFIs?=
 =?us-ascii?Q?rs6IKBH865TYXvMXeuF1d+yfgbbPux6UaeM7p8f71O1z/02GX0cb6lRiHT9j?=
 =?us-ascii?Q?yNqKYufy0/A15OcDes19SThRrgk60a4iMiUC+7sW+u8W5bOqFFuWaTPeNx0N?=
 =?us-ascii?Q?hu6mrQnC5y7Rhdw4YeCpp81HD2nlEhvOmCdFAOVLPoEbFmQyEaGqPiuPN9SF?=
 =?us-ascii?Q?JtCwnRGiHeU75cvyvzRVxhXl3Xvg0pXVK5ywqjEC/k8N8Y1fW7X2Owt5lFMd?=
 =?us-ascii?Q?lYw3BI8gbSQfSOic7OYm6nUF17qSRhhXj3/s/uEBNsbKeN6KiJFXWQWeK/k3?=
 =?us-ascii?Q?8EczJzN7m1WnJqEGZ5WW1eThKujLK9W8MF/NTFXzNVx7scICMPdbMYQH1DDm?=
 =?us-ascii?Q?y5xAksffaKkruoaGi+cJcbuJbQPdy0y8j7cG5sSgu20YVZD/FJopYiSwZADk?=
 =?us-ascii?Q?cIIn7Ie6NmM08GxF5mB14t965xl1T9XafI6NAZDMwS/lSA/k+qnK9hTPkDiW?=
 =?us-ascii?Q?dTFN7bcexayEWrF8823om75PRM/plVW/FUVLIzg69rUPOz9D1wK+5LNz7vdF?=
 =?us-ascii?Q?TPSyh81ri1OarcVBjmKgWxvT/AMseWV2iU8DaqQXocueWPDJJ3obPTr7n/e1?=
 =?us-ascii?Q?g+/XFPc8TkUclq21QeYKB4N1uCq3wVkAgiZhxqGSpVJVKYtCU76PcN2qTTNp?=
 =?us-ascii?Q?+ABsSdaZeTL/ju7AyFklxTekUXtcmlnsyYUEAjOF04wAG8E5M7X2q1Lh+PDd?=
 =?us-ascii?Q?SA=3D=3D?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: yPmf0aQfYLVIJTGoq8HJedX9mJ8aQfCZUNS/pJ+SWDIU9LJ4OVrB/Zk8rE3R22upW6x8fx/rAvlbZAkN8xM+AiLC71FE2shy0ajpYwTJ9yxNp6cSLw/orDzehQnPmoLmvqH9IB5oDlLL3G3zmkNqYLWX0Ug/xdh5QxVHVH9iFbh724kmcO6Gf2SE4OSiBVOmYTgXu6Ikw8X7m+aMc4+j8MHt8y64c0fS3dUTrAO8tHrA6/UYwMDcs3ORoJq/EnlYc5NRLGNrSlbfaf3rcDh4Dd60cnaxfLvW/d3LLZF6Pn9S3DtcTfeXQERR/U1mM29NsR+/RUewun9EOSGodcjKA0c5gn2Ow4qBCac7LF427YmLVkQv/PlLdKZ+vwlOkmBlvEgrhmjLko3Q13kgxjMZ5c/+VFPEg8uh57Skg4iLxNfwPYfxd7/nEd/voNzKTOKsbLqjKcFs/kosv6vLJKxsfHBrMVQ2YNPOoWWnlXiZgEbK7iFHlHZ4oNr4mdhP2p/P9rAfBNN1wTiahNglh6TXAnq/SQ1e72x2ehbplknp3RDzI3JYM/mKkDZfm/mejyWQggWMkDl1lUjZMJ66ZQ5YSmoGJLTdoZPOm+Qfc5V215I=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 520889b1-586d-45b6-fe68-08dd50465266
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Feb 2025 18:01:51.9203 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Qx8qcNdvfEWHNvcVv528ExBm6mxE8fRv4i/lZgHK36FqDrTjTTxOD1ly+xyF7BTz0no08FEbxYLxnWcE/8R6Ew==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR10MB6267
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-18_08,2025-02-18_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 mlxlogscore=999
 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0 spamscore=0
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2501170000 definitions=main-2502180127
X-Proofpoint-ORIG-GUID: vwh8pk4lxDE1WsW6FgliI1Q0gsp_LnP1
X-Proofpoint-GUID: vwh8pk4lxDE1WsW6FgliI1Q0gsp_LnP1
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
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
From: Daniel Kiper via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RnJvbTogTWljaGFlbCBDaGFuZyA8bWNoYW5nQHN1c2UuY29tPgoKVGhlIGN0eC0+ZmlsZW5hbWUg
Y2FuIHBvaW50IHRvIGVpdGhlciBhIHN0cmluZyBsaXRlcmFsIG9yIGEgZHluYW1pY2FsbHkKYWxs
b2NhdGVkIHN0cmluZy4gVGhlIGN0eC0+ZmlsZW5hbWVfYWxsb2MgZmllbGQgaXMgdXNlZCB0byBp
bmRpY2F0ZSB0aGUKdHlwZSBvZiBhbGxvY2F0aW9uLgoKQW4gaXNzdWUgaGFzIGJlZW4gaWRlbnRp
ZmllZCB3aGVyZSBjdHgtPmZpbGVuYW1lIGlzIHJlYXNzaWduZWQgdG8KYSBzdHJpbmcgbGl0ZXJh
bCBpbiBzdXNwX2l0ZXJhdGVfZGlyKCkgYnV0IGN0eC0+ZmlsZW5hbWVfYWxsb2MgaXMgbm90CmNv
cnJlY3RseSBoYW5kbGVkLiBUaGlzIG92ZXJzaWdodCBjYXVzZXMgYSBtZW1vcnkgbGVhayBhbmQg
YW4gaW52YWxpZApmcmVlIG9wZXJhdGlvbiBsYXRlci4KClRoZSBmaXggaW52b2x2ZXMgY2hlY2tp
bmcgY3R4LT5maWxlbmFtZV9hbGxvYywgZnJlZWluZyB0aGUgYWxsb2NhdGVkCnN0cmluZyBpZiBu
ZWNlc3NhcnkgYW5kIGNsZWFyaW5nIGN0eC0+ZmlsZW5hbWVfYWxsb2MgZm9yIHN0cmluZyBsaXRl
cmFscy4KClJlcG9ydGVkLWJ5OiBEYW5pZWwgQXh0ZW5zIDxkamFAYXh0ZW5zLm5ldD4KU2lnbmVk
LW9mZi1ieTogTWljaGFlbCBDaGFuZyA8bWNoYW5nQHN1c2UuY29tPgpSZXZpZXdlZC1ieTogRGFu
aWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KLS0tCiBncnViLWNvcmUvZnMvaXNv
OTY2MC5jIHwgMTQgKysrKysrKysrKysrLS0KIDEgZmlsZSBjaGFuZ2VkLCAxMiBpbnNlcnRpb25z
KCspLCAyIGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9mcy9pc285NjYwLmMg
Yi9ncnViLWNvcmUvZnMvaXNvOTY2MC5jCmluZGV4IDhkNDgwZTYwMi4uOGUzYzk1YzRmIDEwMDY0
NAotLS0gYS9ncnViLWNvcmUvZnMvaXNvOTY2MC5jCisrKyBiL2dydWItY29yZS9mcy9pc285NjYw
LmMKQEAgLTYyOCw5ICs2MjgsMTkgQEAgc3VzcF9pdGVyYXRlX2RpciAoc3RydWN0IGdydWJfaXNv
OTY2MF9zdXNwX2VudHJ5ICplbnRyeSwKIAkgZmlsZW5hbWUgdHlwZSBpcyBzdG9yZWQuICAqLwog
ICAgICAgLyogRklYTUU6IEZpeCB0aGlzIHNsaWdodGx5IGltcHJvcGVyIGNhc3QuICAqLwogICAg
ICAgaWYgKGVudHJ5LT5kYXRhWzBdICYgR1JVQl9JU085NjYwX1JSX0RPVCkKLQljdHgtPmZpbGVu
YW1lID0gKGNoYXIgKikgIi4iOworCXsKKwkgIGlmIChjdHgtPmZpbGVuYW1lX2FsbG9jKQorCSAg
ICBncnViX2ZyZWUgKGN0eC0+ZmlsZW5hbWUpOworCSAgY3R4LT5maWxlbmFtZV9hbGxvYyA9IDA7
CisJICBjdHgtPmZpbGVuYW1lID0gKGNoYXIgKikgIi4iOworCX0KICAgICAgIGVsc2UgaWYgKGVu
dHJ5LT5kYXRhWzBdICYgR1JVQl9JU085NjYwX1JSX0RPVERPVCkKLQljdHgtPmZpbGVuYW1lID0g
KGNoYXIgKikgIi4uIjsKKwl7CisJICBpZiAoY3R4LT5maWxlbmFtZV9hbGxvYykKKwkgICAgZ3J1
Yl9mcmVlIChjdHgtPmZpbGVuYW1lKTsKKwkgIGN0eC0+ZmlsZW5hbWVfYWxsb2MgPSAwOworCSAg
Y3R4LT5maWxlbmFtZSA9IChjaGFyICopICIuLiI7CisJfQogICAgICAgZWxzZSBpZiAoZW50cnkt
PmxlbiA+PSA1KQogCXsKIAkgIGdydWJfc2l6ZV90IG9mZiA9IDAsIGNzaXplID0gMTsKLS0gCjIu
MTEuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdy
dWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdu
dS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
