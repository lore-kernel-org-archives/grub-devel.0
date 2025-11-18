Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8351ECEE344
	for <grub-devel@archiver.kernel.org>; Tue, 18 Nov 2025 17:45:13 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vLPkz-00062u-6q; Tue, 18 Nov 2025 12:44:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1vLPku-0005yX-Fk
 for grub-devel@gnu.org; Tue, 18 Nov 2025 12:44:42 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1vLPks-0002xd-6o
 for grub-devel@gnu.org; Tue, 18 Nov 2025 12:44:40 -0500
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5AIHNNtu016822;
 Tue, 18 Nov 2025 17:44:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:message-id:mime-version:subject:to; s=
 corp-2025-04-25; bh=YTVnzC/aVFGerQ7dT8ZXrK4GmG/ccD8BhsREwWn+4cA=; b=
 Y3jxtBuFcsAI2nEE/m11kLfq22yKL/0JfIVN7lmrax0nJauw55qAabiVj4aQg+9o
 aTdG4jlM9s3wY0TRjpoIYD6rmWRiIiuvKxLzJyLdDRwysSuAAAzb+9c/lbfgJyBX
 FG/WUbkyFuAfsZ4Axjm5ZCaNs5ko/5Bc17r5ZjegzKdTd5p9MepLA2aA6gt0IECF
 +UWBQoXykqjRLtgxuF47QTMIH38Gi7WojdD6OEqGLj4/6nvx2jTHIoDECSa/CyrQ
 fceyrUUd4oxtZVUp58C3GeIqW2fgsaHdHdeiydH/tHQhthZkYNFp2egovTEg3Nt1
 IZxqN8XRazEGrYkLFcEWow==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4aej965a2f-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 18 Nov 2025 17:44:35 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 5AIGp6mr002638; Tue, 18 Nov 2025 17:44:34 GMT
Received: from dm5pr21cu001.outbound.protection.outlook.com
 (mail-centralusazon11011042.outbound.protection.outlook.com [52.101.62.42])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 4aefy9fjyj-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 18 Nov 2025 17:44:34 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KFmUe7qHwsAsMuBZHXt+lEcdpc3tgoxupy7WGDFMC1TWPgE6z8ohfhzsNHrX7wCrO4tEqs3sFDdghsfPl7AP63Vd3AvOBjLWUmw1LvfsEKAnGezaPjiVmjhvHTPwF/g8u8DIMJbmKfSf3immbc4bh1iKvdg9anwb6PJ/iuf+Nb7GpXExDkTduh1hKRVqvsYKqH2FXOR+AQEL15RVP5U80cWtmU/J4bj6IQbQfcB7Itf+rsOO02IHoQrVTTsXW586c3W80bZBsCsMkT/GE8dEBue9qvJuyCxmi++th2wVd3IU3cm1QjwygzTBjVnN89H33hzyBHBC4V8qqUmmSFb0kQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YTVnzC/aVFGerQ7dT8ZXrK4GmG/ccD8BhsREwWn+4cA=;
 b=RVoj6jQAMEgrYXeAXDgxQeJN4cXb9++Gpwy2MBaaLvDxMs49Bce9XF3J9YPileR2j/rtzHXJ8bz4BEoW+ftRFJhrnhPpk7McCKMZXLtcVcrh2+Pbe3Q2/UrNr2y4rzmUXYIaMStfdkfZ74esXd2DQleoHxPuZji5JAD3OEx1sxc8Hm6JXQcwGbwarjvWc+jnvncS5jfT68lWbtB1Fq53KVX5Rc7YV+CWvu3p0rW6SLZ0nPJ0raeUVWUix7j6aPRq4q9Olj/b+ngur4BrQKvghSuWmv2esMjWt5czphokPH5e7NPZgQzLpqkiFWaMQEX+AloDS9c5w2FvAHtEAxRNrA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YTVnzC/aVFGerQ7dT8ZXrK4GmG/ccD8BhsREwWn+4cA=;
 b=UXXD6q9uTFSog/SOhtrcmF/I5vjhoVoObgJEfBYndbzf7woG7/C5mU+48KyDws/yrOwR7GW2GeyOElGwoq0WTmACxp92sGDmm4i/1Bg/6Ldp63tla02U7eDwR1ggpFSz/i0YULv9iFvhL6FT8ZfkhVwZtp/zj/elZMEDugkmMW4=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by DS7PR10MB7228.namprd10.prod.outlook.com (2603:10b6:8:e3::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9320.17; Tue, 18 Nov
 2025 17:44:30 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b%5]) with mapi id 15.20.9343.009; Tue, 18 Nov 2025
 17:44:30 +0000
To: grub-devel@gnu.org, oss-security@lists.openwall.com
Subject: [SECURITY PATCH 1/8] commands/test: Fix error in recursion depth
 calculation
Date: Tue, 18 Nov 2025 18:44:08 +0100
Message-Id: <20251118174415.2769-1-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
X-ClientProxiedBy: WA2P291CA0034.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1f::7) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|DS7PR10MB7228:EE_
X-MS-Office365-Filtering-Correlation-Id: ad0ef1c0-76a1-49f6-3f30-08de26ca2088
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?UFkq39E5GWm1XjKLJuTRSqsN9Sx9aSqxtfoGoY/w46aT6IIxOvZiC9pR5QEq?=
 =?us-ascii?Q?Ru0v3JvBlMVHpKGOLioyJn7jdpoCe/o4MEsDUCErtEOvM9SUaaDqMRSl4Cn2?=
 =?us-ascii?Q?Dv75s9N04BdTtcbvJJH4BsiGKRBY6Ht8b79xbfx98hx9bkmosq8jRVMprgn8?=
 =?us-ascii?Q?5eFYXRUy5hqKNfoolzTUuxStxeJmmSmnOgi9vwXAXuWx9OWLRyIGNkN7w+Ci?=
 =?us-ascii?Q?PPHfHbPBoS/2otiFDoybSbnH6/3DrJlLiqCyvYBnftI7zPMmBZvzb2o4Yuah?=
 =?us-ascii?Q?rXptMQ3+4WfR6zVkjaD+KiOccwv0dZgYr4lZTVSwQTY6utroJhfCoeLkqetO?=
 =?us-ascii?Q?QYUeJXZ/mWYGgk5rxxpAAGz8Yuz13IyVG96L7+NMAR1Y1hmYTtyXFW9fl51n?=
 =?us-ascii?Q?IJur5upimSklVnxQZmVE1ZbWplyTP/BvXU6V0KtlDo37hUpCLMEHYtAZurKR?=
 =?us-ascii?Q?x7OIyPz7LfIlvyTkzrCDLid/afyVbWJLlj7aNYFJFQAz1x3feNjRTqJVXp6X?=
 =?us-ascii?Q?+h3PySdZJJaX5FED7wpQPdHm5hd3bLYjmc/sAgjYciDiHpcvDExEbtQTLRG6?=
 =?us-ascii?Q?RTRWKfmS1eH7OqpN0QH6x0OX0YgfKAyhuuo/cU8/CL0DRhavKI759O2Hpm7S?=
 =?us-ascii?Q?tFsn1PS8FyQYhQMHFW8+WbjvsqGtgkmLTBSUajHg2UE8M0tUnDGUuBqhyCGb?=
 =?us-ascii?Q?SbDrC+FpQ50hiUpoK/2xRsST7hHujRpAkJ/pRGkzMna01cBYkeoCQ45xQDkn?=
 =?us-ascii?Q?hV0k2CPxteAyJFGxEfvKfNnlI/IXzKM8VVoAOXJzapMZJksWGCyAAH3xXrqT?=
 =?us-ascii?Q?1cMEx4G6oGdD5aX3YhlOa56tuZxu+Wj15hwfJ/zOB+8FckugysEJDj/CCJH7?=
 =?us-ascii?Q?exCVUjAAkwXIwQXkIvBQfyyhdCwgA7GM0DEyx08Q6MNip9o1Jz+AoOIYH8VX?=
 =?us-ascii?Q?TOpyLaaLkl1l6bqyOum1ql69ER76nCEsY/aYtBicEpdE0Gz0qx6yNySQLEEW?=
 =?us-ascii?Q?kfEvjsUAuWMdwaGDEzaHmm+jRSmiERhUC2HG5ByENw/PWC98bUHUkQL/dsY4?=
 =?us-ascii?Q?aAC2GfJiWJJcodaf65qepy/K+1+7J8cYtp0a5hQoy/HMD2TeXjxfOFKp1/vC?=
 =?us-ascii?Q?BigiYOSgSajk1OiK79RMMUOCtJd9iIUQYfVdF4+ozZ2nEipQ3mMi1v8w3i6q?=
 =?us-ascii?Q?s83QuLuwV8okw5NxL/rLyEQkcvt6xMYIvAWUStzOUnGgtxublbdXJw4INuJx?=
 =?us-ascii?Q?YY3Hy6oe7lryhJN15ue0BLvpTEvl3F50j/V3PUL1pfZP3ObW9zRhie3vIWf3?=
 =?us-ascii?Q?iOjwKmqcVNmtANTfijJc996/A4xwY+3/iV1wVkSkD0bNp87pYpfBl4uK0I0l?=
 =?us-ascii?Q?30Nm+GWRb/cl2hLJ+JgZvRpuaExmBLC8mqnEnbNEiTDQ6PFnShoxMJg5UGnl?=
 =?us-ascii?Q?P9YfddxPN66zyquJa2OwrNFsTQdfUott?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Fqrs+VJp+25ZCpvVKljXYylHn982SVpmCCdBknc/KqnUsinVIHUY8g4Pc+uS?=
 =?us-ascii?Q?mCa992X7I2lqP/yUXAM8eBiawrZjF5xg+Lwf6O97UMKoF6e21+PmvGKsA1LZ?=
 =?us-ascii?Q?anyfQZ5lAuZ5Ig+CHC5WuB7B+3H6QEPMLze+ZqKWgV2zJ/iFF8n9+ukmoOH8?=
 =?us-ascii?Q?1cNj4SoK0RKdMYh68MigXqV5WnUPNPIK/pxarBr1hayv6OE22fKiRryjgGHG?=
 =?us-ascii?Q?iG7g6m2Bw0NCIfHzCl39ob+pZXTvvBvLHwjCQQKoWTnFpw+suw3LzDXO6C57?=
 =?us-ascii?Q?UT5LV5nIi0IOhYljS53G/1jm8X6iPulAvEBLjI0kns/FFO0Z+vtwTy+4dmEL?=
 =?us-ascii?Q?1xOVluxH777UrZ7UsIJKPaNH2BKeicat8naWNkRjvKoh1hwO4jJnMWkP6V9a?=
 =?us-ascii?Q?eB4BnS0qXXPdmUAhKjWDS5S+/TqJB7J8HDJ1DkHOYyRVrJdtyySdgY8jAwvq?=
 =?us-ascii?Q?cY5IxgPDZH4rq4rRslsSyXiPyD9SJnaP3CubuyqIZrjjSPj2TkI4EmDu7UbE?=
 =?us-ascii?Q?kXDOsFhp+T3ZDZ6Aj6X8loXKFDPI5WllAMHrJApVxSyUEjq1mVDBIQTNZLt/?=
 =?us-ascii?Q?Fols6aMhr9Sb4dr+Gp/TyeKDT9g5Ll59jbRXQUgL/0dPtQV2f6zeM26C60Kx?=
 =?us-ascii?Q?EnyTjYReTM5QEpA8Ac02+7cxySA2b+MogvqrKPCcEEm5AyonjtmF6s1QGDJl?=
 =?us-ascii?Q?k0aWxxJyqyrE7rJC8ael3gNwjwV9ePfvO/T0bR5p8tKAQxo+3bPoXT3MMfVL?=
 =?us-ascii?Q?t4mdxPtaohPnyEF1D/uuu3Yied4jnB7dlK5bVr6d6wt7EITuO8G/Cltt5hYz?=
 =?us-ascii?Q?NCZuDG8OcHKlV+YbPMt0dzsYzxEeXLJHryHMzldf0gKtj8xXoxONpxVtHXDr?=
 =?us-ascii?Q?xi4dG908I1ppyhi8zHu/baMoh7AsEzNUOc2HYLnMJ0KviPYgZeSjX9MeLdOH?=
 =?us-ascii?Q?okX7vSdCVtljqPZ+RmewOYWjNO57luGVy9sEQl3RnrftTUaUHv4bgDEWKiuE?=
 =?us-ascii?Q?fCu1n8h5kwA4cfu8gsPuyc8b63PNZYSPhF7JiWGsrRl9BZIBiW2ClKk232kg?=
 =?us-ascii?Q?ZdCadHFCGs9tRIas1Zm6ur8+PsimbB52tIBTUcPdkXX6pqSpn1kYrG+xV0V7?=
 =?us-ascii?Q?GEP9RgUQSNNXRiPbE2Qrn29HWBRgURNiAOKmJOxs7kdPKkp4Rjz3aEH26ub3?=
 =?us-ascii?Q?jOHdzUmZvzLCJ7EBq+yWl+b0EgKEN0NNIiJe8MWUksEAdfwfF5NZOzol3iYl?=
 =?us-ascii?Q?CIWyWqNQk7gsAhvdl1bO9NQwDJ7/aY9VT+bF/ZTkjtov2EyMnl72B9Lm7HcE?=
 =?us-ascii?Q?0QJJNOgAzUlkt+n6wTSUH72qZVIK+iu81gNCTzxYd4NdqRCgJOPmEypUac77?=
 =?us-ascii?Q?rVJCOG81sxgqhhVSZESFTowxltkDMBVXQGYVuuZyjbJE2Bx7wWQh1vD+c7xq?=
 =?us-ascii?Q?IkxhyXpcIvnQK6TpfvWjbPkT7C1DRMqYlO3etTU/5lPmpS9h1i/YwU2G27Ua?=
 =?us-ascii?Q?WlFT2TBuXzQXxl5gEuBVjjOCmUH6INItXsqiI9GOgDUCNx+2TRmXAAlhorQu?=
 =?us-ascii?Q?CTjZsORmwXsCheR9aIOVozXaTwjmI5KF43VjBkyr?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: JrH+bmt3/lq1rO2FM6KYOOtVKmkp0KsG2ixW357EsUKJWA56aPnJX7rJK6zcTNWiCM/9SwQWLcLiiD7+085Ij3aHXzThpQRcRyxhc5QP0uQX76naPZRaTO3eqtyChlp2ANSYwAQKqllijrM7bbCWaLjHMyNtSgRMRz+W0ndmnTmO2fCSN08Rkp6feHEUGc5mKjfabIpgPZgiej+LiPazdoKuAK1ZK8Qk1Be1O+wj5i73hKhAp4vLFNmu6TKC+ekuVe5W9q1d4iKCfoYpv90HDP/UnnlonUVDfi6KqcAERGwJlVgnJl/2kvR7sPrQB0yTGmTpfbHo2qQIGMhwqKR2TgXSTJDCgsV6p+BEYDeGK6QOYGu/kTwdydPZNc97dqjzjhOEVTK0OIIA4aMssGy2hNrynjcHbsFK+mnRjWV6Gpqdq0CGyyJCp6TbiguLUgaXnKh+bzhhczKi7svJLYaMEdWaKG2ix/2VYIuchLfXSbEFXVcOAsh1ENHQcW2C7dkizq/s9fGbo9BFuwgds02yz0QyGy8kS0aoANDO4N6ARWPSfaMNG0EPRh36rR8dqA0nk6yFSWV7rK0ipT9a1NRbDPdZd1IjQ302h5cS/CfpU6s=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ad0ef1c0-76a1-49f6-3f30-08de26ca2088
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Nov 2025 17:44:30.5520 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ssJp9M11eVKXLVa30WzUXfGfJUEEKK0KlblU4Vzg5pRHHpSIWg76yxVCL0qBySPC030xTNjQ9yi5++EMEBl99Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR10MB7228
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-11-18_02,2025-11-18_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 phishscore=0
 malwarescore=0 suspectscore=0 bulkscore=0 spamscore=0 mlxlogscore=999
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2510240000 definitions=main-2511180143
X-Authority-Analysis: v=2.4 cv=DYoaa/tW c=1 sm=1 tr=0 ts=691cb083 b=1 cx=c_pps
 a=WeWmnZmh0fydH62SvGsd2A==:117
 a=WeWmnZmh0fydH62SvGsd2A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=6UeiqGixMTsA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=yPCof4ZbAAAA:8
 a=RbfTlN00OY-I1KUSm4UA:9
X-Proofpoint-GUID: ZV_vTQa2Te9c5Am8DamO-lZDvyJoJEkr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMTE1MDAzMSBTYWx0ZWRfX9g7OodRmqWAz
 I6kq7N1CHvjC5ml8NFr8+8cqVR1LmsFLGx+7EXijLCmSkxLUfVWNmxfrx26e8usLKC1tiB624iK
 AJOFl5AUWSroBj10j/O1d153pmYsAZ9mwrMVps6Lj5eUvgWUoyCuWdX6zXJHhHbsxqZLd7GZVPN
 xowykoXxbhd3ssFH6DwkgnuRtnqGdlAZJnb858YvzoExtI+9QDki2PCJ1LE45jhgtP+4RZJjqMT
 4fTSozv3TJqZJFiz6LfHUe1dh17o3eg0bLf8pzPM0KU+BzccMKoS5+6J1JerXlChoAC/fGrFQ+j
 c6XvIcgfu0awOsG6llzUw75b3hL91c9huQn4OkE8u2YqynoYjnBWiPphaFCpsk+7MqDALlUijQP
 tTDUI9ZCq3bzNvmbdKE4SpZ5wGvBmw==
X-Proofpoint-ORIG-GUID: ZV_vTQa2Te9c5Am8DamO-lZDvyJoJEkr
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
From: Daniel Kiper via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>, alec.r.brown@oracle.com,
 glin@suse.com, mbenatto@redhat.com, mchang@suse.com, meissner@suse.com,
 tf@miray.de, volticks@gmail.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RnJvbTogVGhvbWFzIEZyYXVlbmRvcmZlciB8IE1pcmF5IFNvZnR3YXJlIDx0ZkBtaXJheS5kZT4K
ClRoZSBjb21taXQgYzY4YjdkMjM2IChjb21tYW5kcy90ZXN0OiBTdGFjayBvdmVyZmxvdyBkdWUg
dG8gdW5saW1pdGVkCnJlY3Vyc2lvbiBkZXB0aCkgYWRkZWQgcmVjdXJzaW9uIGRlcHRoIHRlc3Rz
IHRvIHRoZSB0ZXN0IGNvbW1hbmQuIEJ1dCBpbgp0aGUgZXJyb3IgY2FzZSBpdCBkZWNyZW1lbnRz
IHRoZSBwb2ludGVyIHRvIHRoZSBkZXB0aCB2YWx1ZSBpbnN0ZWFkIG9mCnRoZSB2YWx1ZSBpdHNl
bGYuIEZpeCBpdC4KCkZpeGVzOiBjNjhiN2QyMzYgKGNvbW1hbmRzL3Rlc3Q6IFN0YWNrIG92ZXJm
bG93IGR1ZSB0byB1bmxpbWl0ZWQgcmVjdXJzaW9uIGRlcHRoKQoKU2lnbmVkLW9mZi1ieTogVGhv
bWFzIEZyYXVlbmRvcmZlciB8IE1pcmF5IFNvZnR3YXJlIDx0ZkBtaXJheS5kZT4KUmV2aWV3ZWQt
Ynk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+Ci0tLQogZ3J1Yi1jb3Jl
L2NvbW1hbmRzL3Rlc3QuYyB8IDIgKy0KIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwg
MSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9jb21tYW5kcy90ZXN0LmMgYi9n
cnViLWNvcmUvY29tbWFuZHMvdGVzdC5jCmluZGV4IGI1ODVjM2Q3MC4uZWU0N2FiMjY0IDEwMDY0
NAotLS0gYS9ncnViLWNvcmUvY29tbWFuZHMvdGVzdC5jCisrKyBiL2dydWItY29yZS9jb21tYW5k
cy90ZXN0LmMKQEAgLTQwMyw3ICs0MDMsNyBAQCB0ZXN0X3BhcnNlIChjaGFyICoqYXJncywgaW50
ICphcmduLCBpbnQgYXJnYywgaW50ICpkZXB0aCkKIAkgIGlmICgrKygqZGVwdGgpID4gTUFYX1RF
U1RfUkVDVVJTSU9OX0RFUFRIKQogCSAgICB7CiAJICAgICAgZ3J1Yl9lcnJvciAoR1JVQl9FUlJf
T1VUX09GX1JBTkdFLCBOXygibWF4IHJlY3Vyc2lvbiBkZXB0aCBleGNlZWRlZCIpKTsKLQkgICAg
ICBkZXB0aC0tOworCSAgICAgICgqZGVwdGgpLS07CiAJICAgICAgcmV0dXJuIGN0eC5vciB8fCBj
dHguYW5kOwogCSAgICB9CiAKLS0gCjIuMTEuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxA
Z251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVs
Cg==
