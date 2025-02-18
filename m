Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7B764C021AD
	for <grub-devel@archiver.kernel.org>; Tue, 18 Feb 2025 18:03:52 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tkRwj-00058C-Pv; Tue, 18 Feb 2025 13:03:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRwR-0004HY-2Q
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:03:32 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRwM-00058M-DR
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:03:30 -0500
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51IGMa9L031384
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:03:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=re1fOWXZPQmuyld8bf
 IU974F0EXC+qwU3ribTE1trGc=; b=arsd+lPtRw1QTNY2dcfo0B8DJLkcNt9tqP
 LOtpUxD2BZsTQxs1TAQmsfiFLW4v5uF5ovDKtM8ERXPa5oPkA9B2R766dgTdFvXl
 ktkDvGeQEfePRsSh7rQU9q2NVRr8yR3d860Z0SSnMujy8nH6OeA6s1rnJuCFHaE+
 xEh4JAW3ASwhPR+2SDEXkxP9u3QMQcHM3UvAqG+OIgS8yaU5oqy26areVsryiHe1
 EMno+9JNau4FeHPXFI//R2B/+GtnOsgYKAIR0bDrrqHC6gYRxiQdbSLtMiC33wSr
 hGMwGK1Ej+1dlKlfEyUZTtIB7Jwh8nl/XlsZxVKBplajeDqvF3fg==
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 44tqxh6upr-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:03:24 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 51IHB1en005326
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:03:24 GMT
Received: from nam10-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam10lp2042.outbound.protection.outlook.com [104.47.58.42])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 44thc94bne-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:03:24 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HmVpM4CNIeJAY3BTzjMV9gWkZbEleF4Wbf8S6dXkVGBQVSM63w0Wo4lgceUSCF5lyREpv/3PKT7Vf0+wI/zaidx4W5KUFW24R2Np0X/MXiwquMAwmTEGce1XdqWLtmOFqcVx9+uDctlqXHp8DloFI0QpYzo8P791ncxkNi5I7c9+r4AQNavaCfUCtee4yZkJavWHWT1rYW6+3za3pPcLjefb0pyl9Yw3o2xGMXOoNxnWOpXozxCbRETH57Rg5y7JWwL2a64M9CoYg3cE8/s9f5JaKcq1p7NmAFZeP1Z+XR4HXSUZbqh2tKU9EXhZjcHyJT5qMs8S+7SXDnr3EPy9DA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=re1fOWXZPQmuyld8bfIU974F0EXC+qwU3ribTE1trGc=;
 b=M2R/NwidgA9eFEWBWzaLZMzFOOEw174zhkJ+Hfr8AuLXJLTft1j2ZCii9eOpVuBn8TkBuwF9Tv7jLSpXjM2BD3g6Wk063iDpKJ3M1x/TN3iHiwcQPcLnpddH7kuFHpaJ/Z9FVcyNihEpv1RT3OmmJ4nfm/edfXNbnYGgz3RcoVgawDlybjRJKnHiJ14IwGJG/XtX5HcfJYj/H+og9cl+4TCsvgloE5t046PH44kwJO0YUlqZk+sDcGA9m2GtARCvur/ENKFprugtyTNdv+sC4YGK+WDJL3+I111Fk1ot/rZ9Xg/xRzpNxoCWG3dmFp5dLpPF4SxPJbMZLGhEs3hlgA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=re1fOWXZPQmuyld8bfIU974F0EXC+qwU3ribTE1trGc=;
 b=pChJQYmKIoNJjLUF8R8eydOmk6fGRPG/AMplf8ykObO+eoazYSNmDfnI84ltn1kQT1BzIOI/LsFbsAP/J60PxIe5jNCryu8xXv2ZCuIw/Urt+4d9o0J5j3HNN92TTy4i1jLJA/WrAmw2F5Slq3gNhBHJ/jAqQV6+tdgXkXCmB+0=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by SN7PR10MB6452.namprd10.prod.outlook.com (2603:10b6:806:2a3::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8445.16; Tue, 18 Feb
 2025 18:03:21 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8445.019; Tue, 18 Feb 2025
 18:03:21 +0000
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 36/73] commands/extcmd: Missing check for failed
 allocation
Date: Tue, 18 Feb 2025 19:00:42 +0100
Message-Id: <20250218180119.16617-36-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
X-ClientProxiedBy: WA2P291CA0038.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1f::8) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|SN7PR10MB6452:EE_
X-MS-Office365-Filtering-Correlation-Id: 62b92aa6-b8bc-43a0-90e6-08dd50468812
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|376014|1800799024;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?tEY9hyi1Xj3OIeLSQSxbfWihNY7sKb9EeGAjYu5IyOPDvwQSvQ4fh+ayNC7H?=
 =?us-ascii?Q?4lf5VgNonsZBtTg3wv4o9rGU/5hAmHcvd6KbYlW/moxKUDjJr5VBedbZ+B/L?=
 =?us-ascii?Q?PnVTYwDyRicos/YKwiCVgSfgIoUxQguiun9d5/NcA9lFTie2b/cXpxORfrx9?=
 =?us-ascii?Q?/LcFa8J96HYlSsT3o0NW/hWVtjfnOLEWJgZ89ZnG+i/kMq0a6ssEemU65ZX6?=
 =?us-ascii?Q?UbWhNdwiEMuUVQLeMHJ0D9v1gK8BQb7mqnsqEIMbTL8svo5RlALX5yO+hTkx?=
 =?us-ascii?Q?zSQdN7XUmKv3+BYFK60j++MX8NXKTEV3Pg7FUd/jbxy3Ql2saUfnynw3VB9m?=
 =?us-ascii?Q?jzUGJ4BaEu7f1iNqEbODpFxN+aeSg20Skk3tGwA1f756AzmFfounOTtTPLHf?=
 =?us-ascii?Q?x8wGNPF8g3VID1zfum3pSTvfbbEJTnBM2sUH5M+iRgLFSJmzGgi5PPBfVxSy?=
 =?us-ascii?Q?mmDToNP5j64isHL3n3vSF+nYY+fZA+shA+zmXLpzDxWxSFB9bu9qR10XsCb+?=
 =?us-ascii?Q?2TRNvRr247GhQhhFPRp8zEVQEoMnKL6IwS1arn+uRwrE6AM+nJjtpwr+4ARY?=
 =?us-ascii?Q?GFMnzLQQvUFli0zExnMJ+28+YljtbmK5teT9lBpMSwLVreKLz+1ncWUxOjC0?=
 =?us-ascii?Q?bI+ZOqvjRKkRWH6yjDzyGrVOxJbQMk4AY5Gk/FJk9KRgid0Ycoq9tELwp7RP?=
 =?us-ascii?Q?jyd+5Nphr8vgUDk9eXH03Mzw2+QJ7gBkPSDcnIDMBwMSPWUMnn828EWxtanx?=
 =?us-ascii?Q?UZ5hwgyte7FvqJJlvWMFcbtn5t7xzwO+j8WQrB8Ih8PivkGXsqtOuTmdbVPa?=
 =?us-ascii?Q?wU+DoL9dQG3hStqgBjn8Wa7kwXo8f7pxenPkPXF2+aXKEiwsWEANlxI+N1UX?=
 =?us-ascii?Q?yC+IKx9yXgwOdT+ef6p24fmmGuHofX0IuJn6C+u92xOpJumLUtr+qSdpFmfU?=
 =?us-ascii?Q?HlfkV4Rb0dz3mTaGCbzCP1KyZmJdHe2DqIMYdXA8YoHH7vBc4VgSwn4HCrw7?=
 =?us-ascii?Q?X5/09nS35W3cRMmFMDYL/rkQ1CN8HvDHC2dKqLerQngmRyV5y+Y6zVeju6G1?=
 =?us-ascii?Q?cHCa7pDnlGEMmKR5ewd4V6WMCMN6BL6vDN+nJBrSi8US/hOmncE+Yan5nq6N?=
 =?us-ascii?Q?73gGl/fFcwPuriohn6Ew49+4nPJAdS9xFVP67Y4O6y2dYEo6cz+r3aDaQQPY?=
 =?us-ascii?Q?WlTynw1ftwDzb7ycKG6IIO+vkAm6OZF2ZJgoa8mwRAmWYKn3lZGRSxepgUfz?=
 =?us-ascii?Q?rf5DBIvj6DiXOE+bhLGr8w49zFfc0AVsf7UjUrhNC8aRPo7OlpbQE+gMV6uI?=
 =?us-ascii?Q?Y/+8rb4t9iycne3KNGY1rseFSWTQeQkvclYPpXAdVR0WOh6y52SZI6Z8KcPC?=
 =?us-ascii?Q?yhG/lQzfhG7p/b3MnrfXMyRNliwE?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?eoT2TNXNjl6hC+XiOMHGXfTmO2bXvuARgBimmQtZaSwg5ZHEY1OTLuXYPVn+?=
 =?us-ascii?Q?5Fxipf8iaJcfcXrw7ffV5QkGFxGB6+VhgychoV6V6jHEi2rSL1tM/cTh2JX6?=
 =?us-ascii?Q?NHy2mZu65WPxTnaxsTr6K949i/pudDYJ/2yYC26KpxA+QloHS0WrnlfTZu7Y?=
 =?us-ascii?Q?kseryB7u9PBhg+brySnRzLpUqJfqWuF1Zxspk+T5esHpXhywUf8lkEuC0eUy?=
 =?us-ascii?Q?wZSJOUIbJybZFJPhVO/YINSN994liUi+NQ5InrrORAqf5s7FXp3U7IEUkGXB?=
 =?us-ascii?Q?iP+syVWC65KGbFuE/il/Q3vILcMx49w0cDzgpqSizZNno0TjAieJEyaVgqpw?=
 =?us-ascii?Q?JWzFkzCHARZu/3Pp7XTB2fU7MRCol7/1ZTRZ97pmNqVuL0FLx4zyEj0JYo7b?=
 =?us-ascii?Q?j2WvZrWXbetUXTq6XSGVfkgVPHigRG8F5fjQ0NFOCADx9YnJxZxi5rYQiYPg?=
 =?us-ascii?Q?PZOFWvG9I9I9uzdQSdo/bCBqcxxgOWZFRjOLK3tio+hcmCHeyhVBpxr8to28?=
 =?us-ascii?Q?xGaMFwqVp9NWQQIOPBUJIHHIrke82OGp+8z0/utMhN2TqOZLvLOFWQxT9Q6d?=
 =?us-ascii?Q?MJUB+yqLfahBNEc5cqy+Jxg7fkwkCXChsE0r5YNmZiB/KK85Pei0qUNfCmId?=
 =?us-ascii?Q?4KhNge+OswcGXL0YC+yXFWhjBiSDghEgSP0a3/GcLe0k/cIWH71f+wUHbYRb?=
 =?us-ascii?Q?+FLUTAsDkAa2xTagF3bJNOb4cpaisbI2JNjZkQ0xdsAIPRx0fNo5x6epn3er?=
 =?us-ascii?Q?/MKaUV0XeeEbxN1tl27RF8+VTPR9pkXfSEJpb7KP+Q9CLsSw1HlrC325KQ8G?=
 =?us-ascii?Q?Sgb3fX8wNHnryEvjJZZCFzYHcwBsWKrhMILkJ0C9fyPCcF+4EZlajV1rEVNy?=
 =?us-ascii?Q?w/63A74EDLEyXZe5WJfwIDn/THtA9BmBvF2Qlm/8b+y2yexPKYGM/ZG7+BUs?=
 =?us-ascii?Q?6rH/Y85AGdf+nAoXVe2p+fxyYEuUznKiQtcn7sQsQMuF1eE5v0luWyp4DZPd?=
 =?us-ascii?Q?x0lbKTv3CdVzycVrKiJW5qjvtAnfxcoSbcQXM1nWG7h8GLQXiF9Ck9EjKUX3?=
 =?us-ascii?Q?X0etKclOafj1l715Ai+8LCSQISBlWtGuRgw1wVfbf0MRKb5WWjfVrkgBhlaX?=
 =?us-ascii?Q?bsRV4ZcuD+DfsUIn5qvDtrioGfoV/6LYbY9Oiug2tw4ShX4mkz2X3WZaG6f3?=
 =?us-ascii?Q?Gq4mBL958rgWAo689Yg1zmxMYYP7bycRWekDRDb9dUPEA3tfB8kki/4P0w18?=
 =?us-ascii?Q?7yn6bPMEjWIyh6t/sPMKPMTNSvsV5VZKx0nzMJy2Z+WHqQeZBcUFvjEja/nt?=
 =?us-ascii?Q?fzF7U866rmmExYG4urffby+/mf44Vor2bSv+6YS0nPJxO2kk7RezVPiK6QDK?=
 =?us-ascii?Q?Nyvc81BM9akICvejZfZjsclfZxozvUyGDaio74ZhzqY83f9rNtuHwOjRk4x0?=
 =?us-ascii?Q?qQHUU1v9RSxa6JS2M7dkCQdHqYP1dNzYyMX/kKVVDX/O5FovdkAk9mK8V9A2?=
 =?us-ascii?Q?Kb7UJWAwdBci9tTCqjn2lHo7koVW7i4xxtJpl1YX4ZHFqWFtOQRNcNyVvWbb?=
 =?us-ascii?Q?HJCtgmsBAsoqDZlWoA4z4xPdu1L07jrA56WT8HD2yUaD3EwwQKah4wUV9lg9?=
 =?us-ascii?Q?oA=3D=3D?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: HZ4peSARye7lC8RDbnFxPTz2PDvoooG7Ro4oSO7gs6FWSYo4qcvpp7Po1X1dV3vZw/w08kfJpxUqC9aco8KDIEyl4szE7LEeehmMLq1TXeqARM5tMi4GYny6eEnf0uKdYLW/8Ha3rqNQl1bc0pp92p1lPwz1MZFNqpiMhevT4ow2SJIM/7O5JpQa6udqRkIi8U8iyk1tLafMyoHC3L9zZ8VpRipCiPE/nc2CUSrp7Pb8So3fQx5gz9Fo2XUAqbu4VrCajX6j85tzXFW+jsUt36zpkT/ozCdxbjPpxM4+JkGdZTJdNIfO1ebnFNoZyeRaKVQ3SKu3Xx80gbY1Y8O8ZEKCToRNfVBBx0uf7Fp4H04ei3Uvh2fM6OIyCAJfeKxtF1K8u8sNWydhPTL0/KwwLQKEpD2SGLaKx287Trb1xpE3BCMwB6RGb9i4OPcr3CmqExB+7ENDGNpFUrksFsqVO2QHwLyl0b06LLnRHSeOsGRkmZo89oRqfZ0f3zO/LjvnqBm6/HCckVn+Ayia9hlUdlJ0iyRbEFx1+rXFDoe+oWK+GST7PKFkpvILE3wrzSGXQxE/gKN+MgXUjazjhHf9tFMeaenp7XocLFY9UMV289g=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 62b92aa6-b8bc-43a0-90e6-08dd50468812
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Feb 2025 18:03:21.8133 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: icyZcmXVJmwT/SBF7qPePrxbi7OHttQsb/2Tnc/yhfbSrXp47ueygHfAEcPSFEMVRDwpGt/E66iWbaCBrZYTAw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR10MB6452
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-18_08,2025-02-18_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 phishscore=0
 adultscore=0 mlxscore=0 spamscore=0 mlxlogscore=999 bulkscore=0
 suspectscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2501170000 definitions=main-2502180127
X-Proofpoint-ORIG-GUID: zmI32kz2hZYVUR_NugkWTFVc2ui-QPDK
X-Proofpoint-GUID: zmI32kz2hZYVUR_NugkWTFVc2ui-QPDK
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_MSPIKE_H2=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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
From: Daniel Kiper via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RnJvbTogTGlkb25nIENoZW4gPGxpZG9uZy5jaGVuQG9yYWNsZS5jb20+CgpUaGUgZ3J1Yl9leHRj
bWRfZGlzcGF0Y2hlcigpIGNhbGxzIGdydWJfYXJnX2xpc3RfYWxsb2MoKSB0byBhbGxvY2F0ZQph
IGdydWJfYXJnX2xpc3Qgc3RydWN0IGJ1dCBpdCBkb2VzIG5vdCB2ZXJpZnkgdGhlIGFsbG9jYXRp
b24gd2FzIHN1Y2Nlc3NmdWwuCkluIGNhc2Ugb2YgZmFpbGVkIGFsbG9jYXRpb24gdGhlIE5VTEwg
c3RhdGUgcG9pbnRlciBjYW4gYmUgYWNjZXNzZWQgaW4KcGFyc2Vfb3B0aW9uKCkgdGhyb3VnaCBn
cnViX2FyZ19wYXJzZSgpIHdoaWNoIG1heSBsZWFkIHRvIGEgc2VjdXJpdHkgaXNzdWUuCgpGaXhl
czogQ1ZFLTIwMjQtNDU3NzUKClJlcG9ydGVkLWJ5OiBOaWxzIExhbmdpdXMgPG5pbHNAbGFuZ2l1
cy5kZT4KU2lnbmVkLW9mZi1ieTogTGlkb25nIENoZW4gPGxpZG9uZy5jaGVuQG9yYWNsZS5jb20+
ClJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgpSZXZp
ZXdlZC1ieTogQWxlYyBCcm93biA8YWxlYy5yLmJyb3duQG9yYWNsZS5jb20+Ci0tLQogZ3J1Yi1j
b3JlL2NvbW1hbmRzL2V4dGNtZC5jIHwgMyArKysKIDEgZmlsZSBjaGFuZ2VkLCAzIGluc2VydGlv
bnMoKykKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvY29tbWFuZHMvZXh0Y21kLmMgYi9ncnViLWNv
cmUvY29tbWFuZHMvZXh0Y21kLmMKaW5kZXggOTBhNWNhMjRhLi5jMjM2YmUxM2EgMTAwNjQ0Ci0t
LSBhL2dydWItY29yZS9jb21tYW5kcy9leHRjbWQuYworKysgYi9ncnViLWNvcmUvY29tbWFuZHMv
ZXh0Y21kLmMKQEAgLTQ5LDYgKzQ5LDkgQEAgZ3J1Yl9leHRjbWRfZGlzcGF0Y2hlciAoc3RydWN0
IGdydWJfY29tbWFuZCAqY21kLCBpbnQgYXJnYywgY2hhciAqKmFyZ3MsCiAgICAgfQogCiAgIHN0
YXRlID0gZ3J1Yl9hcmdfbGlzdF9hbGxvYyAoZXh0LCBhcmdjLCBhcmdzKTsKKyAgaWYgKHN0YXRl
ID09IE5VTEwpCisgICAgcmV0dXJuIGdydWJfZXJybm87CisKICAgaWYgKGdydWJfYXJnX3BhcnNl
IChleHQsIGFyZ2MsIGFyZ3MsIHN0YXRlLCAmbmV3X2FyZ3MsICZuZXdfYXJnYykpCiAgICAgewog
ICAgICAgY29udGV4dC5zdGF0ZSA9IHN0YXRlOwotLSAKMi4xMS4wCgoKX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QK
R3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2dydWItZGV2ZWwK
