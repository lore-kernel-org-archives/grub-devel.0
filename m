Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 074BBC021AF
	for <grub-devel@archiver.kernel.org>; Tue, 18 Feb 2025 18:04:18 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tkRws-0005tt-7C; Tue, 18 Feb 2025 13:03:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRwc-00051Y-32
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:03:44 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRwZ-00059d-7B
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:03:41 -0500
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51IGMY6X008512
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:03:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=BXBKV6HeLe3ODHarXM
 cu7FoHQnynbLlXBhjCrLq4dRg=; b=Pg4Gw3rm1MbhRroxQgetaXehahqC7guZLL
 fGHHqitsFGl3oRKQIv7/cYIhtGrHKHQ5xBuiMIOyiSQP++IpER6wblh2Uof8wZ9K
 /NeBFDizn79v1ga8+d08nQGeOLrUaroyv//OjHXUdDfDs2PGsoVcJKPIwwTHi7sv
 J65WCDg+VzETCXYHdftaBo4mi8m4WOK6wiHpA4PiZ2FYRuVRYWQ5gtAKjKnTn4Ex
 6N0yu8RX4iUfGOU7zSmHxYkRksvWWtGEH9GA1EcknDkPchICRvpv/PVw7V3c1guN
 izcI04vR4jR1T3QyXxf1h7BNKqzFgqs8gL4mILt4bmKUUTCR1nFA==
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 44thh077y8-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:03:36 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 51IGUKBf028437
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:03:35 GMT
Received: from nam10-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam10lp2045.outbound.protection.outlook.com [104.47.58.45])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 44thc95x3s-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:03:34 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=irO4qbsbi99GQobK6DuOBlIDAzUXBXXtNrNm6o/C6WG15inZtrOpP6YpSX9a5kixMydDewsiyos+cbvkeRC3NEmirGRGNu7adHveYxld0WVgvhLJ5K4NcqsrPOkhV+my7UTq0ss9tVQZdyVCARyhAIZ2QWshBWguyAgY700CPbhZs3TKIiObqwu45NlMsCpO0crvGI1POJATLRS7Xe/n07J1yCrCCxw4ZvwpYsauG42OrLSUIJpHXcDfQuXcV9i1uE4MoLt+Mjsai7O2aNQsr1NAtJPe3O083ufpAk2bpZK4zZfhDYt7GQcIID6n7G7Mf7alaBqNMcQGX0JyUg5FvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BXBKV6HeLe3ODHarXMcu7FoHQnynbLlXBhjCrLq4dRg=;
 b=hguGvWSiM5EpXPDUpShNIq/LVS5QSozQpItospDsouc6kA2EJrBNeKPv+1d0z43KWvhPsllmj9fMXzQlF9iWQiwI5SQY8LVhzGPRypGQE+mc0z+C6r+JwUjbGiaOE1zMlW6mMpFt7IDVP8nUBkI57xzeMOgawmVTW/gKKoW9qdeeXnF3/1Uv8U/Ojx3nEbYz5hv8B7r4tSjsOeCFuJtqPoD7RxpzK0PlCaRPg+XuP06jDq3scUxnMmEMuCyq7OS5BEZzE8/tEOF0tjxkJIxSsYbpGEc0LsfYoJg0pkr8/cX2WQsz/CwdAlpPSD2+o+6OGCxJItdd7XnGOj2tYybsKw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BXBKV6HeLe3ODHarXMcu7FoHQnynbLlXBhjCrLq4dRg=;
 b=eRmYXlN3WwDIpfh/+Wbeu5w/sVvBhufMGQXNbd6aQc/pPCBj0FaT2ijRVy1s+g3bEz1J+iI9odQn3j5J7NRQScItw2G86AFlvW6pl5lRE6V7iJAIMicFhUxMj1z+UrcD40KJyHiDKjp+YbMrUSiz6xC76L41iyiW0Kh1GLThZa8=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by SN7PR10MB6452.namprd10.prod.outlook.com (2603:10b6:806:2a3::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8445.16; Tue, 18 Feb
 2025 18:03:31 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8445.019; Tue, 18 Feb 2025
 18:03:31 +0000
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 39/73] normal: Remove variables hooks on module unload
Date: Tue, 18 Feb 2025 19:00:45 +0100
Message-Id: <20250218180119.16617-39-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
X-ClientProxiedBy: WA1P291CA0005.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:19::28) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|SN7PR10MB6452:EE_
X-MS-Office365-Filtering-Correlation-Id: 5ac10f77-23a1-40b3-0688-08dd50468dff
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|376014|1800799024;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?nf9UNdeh4r+nObeSizSXSJV5ZbiokLG/4eh7jmtsduj4q2H2AtMagtR2V2Hh?=
 =?us-ascii?Q?0b3FlvOjGva0l9j04+1JqHabpor95IS0pn4cR38a1NrY88iy5pj0UqYDUWBE?=
 =?us-ascii?Q?qlRFlb0VGvhhIU4fiLiWXasUIXwmTOV4SfqM2BBmJkfU0HFxqUhzpoYeLi8P?=
 =?us-ascii?Q?n4blkhhOFojZDLroD2iIsvPSpWQ2KDmb+hk4NOe+grdzTCPxQCrJxbS/HdnQ?=
 =?us-ascii?Q?+XCKtH2Q3hU8hU9enG0nkHTUpvRawPrrebk66mdae/fx92kJoub1YBknBS5E?=
 =?us-ascii?Q?wIW5F6LIRaW+j02SeiuRmBQTttgUrMan7xz2TEJwY1SRAIcPRkAn3Z8U+JZx?=
 =?us-ascii?Q?8H9ygLfN6arbyToTTxkFwlL0eo+MiZjhAqpmXP1Us2CiIh3bmCNDrttuj93y?=
 =?us-ascii?Q?V4SS4He44ZUmOCqwncxq4TZPUxlNtghQ+A6d5uNsFXU0D17JlJS8NUySmSoQ?=
 =?us-ascii?Q?kZe1pUWGHtjtQm42APThO/7vGws0lSk6VX+FDgYMpBgqKYOJkqnATCvHHdts?=
 =?us-ascii?Q?1p89fFFqlHeHKPEl/BYpa7RrEYYzO+5ZhEXLqTGmBetEUF0+eOD8Dx3K+gcC?=
 =?us-ascii?Q?xVDn6IqbBa+USIz35Bi32sKaGXr9Ce9UhCz3uytrh28qJWFdEyvLanib/f6s?=
 =?us-ascii?Q?S+hsxDY7lR9SG4f5MUmkmCHLn8yf2kgl16Xk6ziTzaXdSUpBFuX9WUeL9u1S?=
 =?us-ascii?Q?k9Oiddc7Qs8VNAjuaGgWCjNH7QSduzMBab5DnrcpmV84opWD8ZKwqu9p2SMl?=
 =?us-ascii?Q?wpldvCsWqqgT5OJ3UT1fN1ZX0F7A216PnOXyH6ptK3IOZY9f//0pah9D9j0F?=
 =?us-ascii?Q?RmlvddKl4ih7Eaf6HeR+a2T7b/Hiq319cLDxjdFAIjcVCq5J44Y6+kuq4dOZ?=
 =?us-ascii?Q?3YM3Dg6uvnHUF0y5QWYZHaOKh3UvUR5wh+9NgIjKHn5ut1bx9FJ7eHVZKvQH?=
 =?us-ascii?Q?DLtP5+2k2f4/4YVBx1OztggY54vtEOWNy1Wf+u4SJ9mMJM9M5xJDV4Ew34cK?=
 =?us-ascii?Q?yYfI9L40Ut8GHRbLhZ4K456Qd33bJy5xIcdBjCEwdrxO00p/4z+Z/+KRjD2O?=
 =?us-ascii?Q?oVqoxEnzexAw8JeXOQ9fB6GugdMfeIiS67IqdSIN2Fr5CPJqU0W9G3d8vuaw?=
 =?us-ascii?Q?so8LC2BzWjQdj5W8To2Nr3nIpSoQRzSF/ogy6FyZ126rwFXlNgIElDVET1DV?=
 =?us-ascii?Q?slZKXwZWYU+mspOUOh8fvCQIFNwU8HkXnBfB4L66jKWx2HKRh5VyAx+Z/qzI?=
 =?us-ascii?Q?1AugB+eRRR7b5K0SncJaC69HffXzdty7VrjL2SG5MZug+aZMTqb1WamRB/6P?=
 =?us-ascii?Q?AbOMBxxbuQkykb5zW5FFdbXxtTGWIgXN0T6ng3FCXxdLJvlV9jH5SkcVtFTe?=
 =?us-ascii?Q?s2tk86HoWWG5zg7un8z+bP1LKvUR?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?sA8alQ2Q28gEjS36+nnlK1SASSLmEYr0qcXeZE/HXY8uS5y4D0dnYHs0BrJ6?=
 =?us-ascii?Q?g5StbEAJ2h+TXCu35hWgm5M23ELpIDRRKMCrfQyvwY45eJr0vSrZdB15UwJj?=
 =?us-ascii?Q?4QtrTpR3RwWFTh3tbEBq/6IRNQx36HGkXqsTTNpDcyvyPHPKI5yaRnXynYti?=
 =?us-ascii?Q?Wfl0isS4thB1wkk+6nXAmahLJjKgaF4OmT+srr1aWhHewfHXrlqQfVw+ZOH+?=
 =?us-ascii?Q?6Mk2XGuPhYLAnApum4QhMw1FeJnNxUWurxyiZvgzvwajY+lFo3dcFchJptZd?=
 =?us-ascii?Q?p3jQq5Epv0loSKg/qiNAuWvEJ+i9MZaRFURcEOR45nEAf3wI7/ZuT5XV4EV3?=
 =?us-ascii?Q?9zXVjvwamsZMruog4EJl+o7Fna9fXQmzNzrARZcVfWYmdupEob7jV0sG9C+l?=
 =?us-ascii?Q?dxbh5FmdA05WUwHOso5FvnPKjBQEWR+yZmXBn70oMqiIP+9nXWX2oIUKMA9K?=
 =?us-ascii?Q?RVgpSffxHQlUC/ac+CXtDD62IhVaRTrPA/1ye0/BpZ22U4WERIQxgOjrJNYk?=
 =?us-ascii?Q?dDtbXVMd9Q276aEjNPfKvtpQi+7ImelN8jFVPYiY9I9p/fIi2iChTDSSGO2L?=
 =?us-ascii?Q?stjcCP5E2Hp1YKRaPRqJcFwcRzqtUbITJJE1NdlDtkOQHOTFZoT9bI5YClGH?=
 =?us-ascii?Q?22852S4Pjzw3cuPRkwePpNoPv2t7Kxw10vOk5Lp2iCVc7WBbzE2bt/p5UdX/?=
 =?us-ascii?Q?7cvgii+2ysHizJtIxuZXEQhfEtq8EHgSly8aq7NZAXS5SpaXiHfx6YBFp+f7?=
 =?us-ascii?Q?InmR/3ulzeMEuj4+5LwnEAthh1bRmZBRFkZVsOgBMRj3WVF5w2jDdVfdUEKq?=
 =?us-ascii?Q?OXJCgyZkmd+5gvJ+G5Kny61ZxfA2SGsFgHI3SaYtSl5qsPXZxoGjEHjlIl4Y?=
 =?us-ascii?Q?KcBZyQT9GXwgZ1YZeuOzrOYu135bUAo5alMubOqT6QpnZEizAm8H3I1VjBuG?=
 =?us-ascii?Q?EHxJAYBVbja642vEr8NF7WFSbK5d3wQKCmMo2U6v3Jh2D4koy1Fd87sgG31c?=
 =?us-ascii?Q?btcWx7jf3CRtLNDqHPaYmbf+8zNb4zoPNrTWMU/kF+6Wer9BP+5vWQxTC5fJ?=
 =?us-ascii?Q?vFoeKpSfTqNymcaW/HPdxbOdVweE7C7A7Y3pJcFkYqKIBtqvDGUPwdCcBZly?=
 =?us-ascii?Q?25zkSNsWzk3GpOUfMSWR6r34ILP+2VVLMDZtiv/3e1fFTw3IpFrESXKOOs/J?=
 =?us-ascii?Q?wtwNMs12u0rWl/s+4f9KlExzivfeKw8ZXham0n0Xuk2ZYGgwXAPAON56fxqL?=
 =?us-ascii?Q?eI0DY4VkGKkvV/XOZYK53lCMFcRYyE9eajFjtRcJF+wt9AiibP89WdJ8iKqm?=
 =?us-ascii?Q?YgG/wUx8LiTpZZ8tSao3pIkN7YxQCeNs0IBseucnHdL3BtZ24oBkax8Z8jRW?=
 =?us-ascii?Q?mVHnOpl5RuI02KZJmth7JvXefWAgoh4J0iRKjgE2zXDIJlUB57Uhn8mUuGlh?=
 =?us-ascii?Q?AzVGo6Ydbt7tDYZhrXP3puHYFU7It3ZO0vvPvAjsAibkKevzjqH3idudqElu?=
 =?us-ascii?Q?Vu6JfvuFsYABgtEFeFvLQ274guBAtlCCVouw7rvSMEzLB9Q2hykNFOPwIIyo?=
 =?us-ascii?Q?/11xllt3P39kVy8KWgn+McmYW8xrEFCMFirv66XDiXRx2pRwlzsk93JVBFAc?=
 =?us-ascii?Q?tQ=3D=3D?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: OWLqYdszrRG0XekRj5dKR3DaTiJ5MC5upiQH9JPlnqGRW3v/SRtAkWldpx4O3XmbAsVJykExFAA7v+vZ48e52uTuA0/Sz5R8TXoNo1rXCqPe/4jYI4BykynmtBuSNQBBGCAoivQukdacLKWnOw1H7y0KsfJiNb+vpoCmlu4/hy/6aJgwEl/TOgnPCDO3lHmfxyF8KYOmcJXbkgNnPWj3fRsMjxRN38+ZmufPB+H4iEEccemeJAPqwyzhVHdIq0BbP498+u6yuag1XEoiNvlxaBicMLAT3/zGh5CNrPCc1AXwpgJXVvwJ3ELdtiujALw/65L7NZWFy+tpQBf3PbW7B9XqeSUS8/y/lv+zPWXkf9UR5j20SNuB/t9UeMtHGDjneO7cdNyyrjei2WJ/3P/eI3mly4/8Tftsiu7R6wR45l2u1m00Z1oLvrxCQ+mhNN3AipAasJSaykHrlPN20MjdFSF1oWBHDtyv1IqUfZXpNb4mtUTfEvBvqd+UYDcCELUBMhmUgf9sEHqUZ04qc1YSUoyfHXVmFlhJiu+TajhjZCR80F4I4HEcgYrKJ6Ra9OWa0ku7+gZXElid5G9aLUufmwPi61dNURENgA+jeWQs2C8=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5ac10f77-23a1-40b3-0688-08dd50468dff
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Feb 2025 18:03:31.7499 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Ok8fYuk0+xjg8aLklge25g/zGxX4XLfvZvVmmKEbQDj/zK5ddQ8zoQktEXTdF7vasut9KaKFELc0ZawIDoUuUQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR10MB6452
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-18_08,2025-02-18_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 mlxlogscore=999
 suspectscore=0 phishscore=0 mlxscore=0 bulkscore=0 malwarescore=0
 adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2501170000 definitions=main-2502180127
X-Proofpoint-ORIG-GUID: vbds_4xCw5jsrccHBU1JLvM4fZ3OmRsS
X-Proofpoint-GUID: vbds_4xCw5jsrccHBU1JLvM4fZ3OmRsS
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

RnJvbTogQiBIb3JuIDxiQGhvcm4udWs+CgpUaGUgbm9ybWFsIG1vZHVsZSBkb2VzIG5vdCBlbnRp
cmVseSBjbGVhbnVwIGFmdGVyIGl0c2VsZiBpbgppdHMgR1JVQl9NT0RfRklOSSgpIGxlYXZpbmcg
YSBmZXcgdmFyaWFibGVzIGhvb2tzIGluIHBsYWNlLgpJdCBpcyBub3QgcG9zc2libGUgdG8gdW5s
b2FkIG5vcm1hbCBtb2R1bGUgbm93IGJ1dCBmaXggdGhlCmlzc3VlcyBmb3IgY29tcGxldGVuZXNz
LgoKT24gdGhlIG9jY2FzaW9uIHJlcGxhY2UgMHMgd2l0aCBOVUxMcyBmb3IgInBhZ2VyIiB2YXJp
YWJsZQpob29rcyB1bnJlZ2lzdGVyLgoKRml4ZXM6IENWRS0yMDI1LTA2MjIKClJlcG9ydGVkLWJ5
OiBCIEhvcm4gPGJAaG9ybi51az4KU2lnbmVkLW9mZi1ieTogQiBIb3JuIDxiQGhvcm4udWs+ClJl
dmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgotLS0KIGdy
dWItY29yZS9ub3JtYWwvbWFpbi5jIHwgNCArKystCiAxIGZpbGUgY2hhbmdlZCwgMyBpbnNlcnRp
b25zKCspLCAxIGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL25vcm1hbC9tYWlu
LmMgYi9ncnViLWNvcmUvbm9ybWFsL21haW4uYwppbmRleCA4MzhmNTdmYTUuLjA0ZDA1OGY1NSAx
MDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL25vcm1hbC9tYWluLmMKKysrIGIvZ3J1Yi1jb3JlL25vcm1h
bC9tYWluLmMKQEAgLTU4Niw3ICs1ODYsOSBAQCBHUlVCX01PRF9GSU5JKG5vcm1hbCkKICAgZ3J1
Yl94cHV0cyA9IGdydWJfeHB1dHNfc2F2ZWQ7CiAKICAgZ3J1Yl9zZXRfaGlzdG9yeSAoMCk7Ci0g
IGdydWJfcmVnaXN0ZXJfdmFyaWFibGVfaG9vayAoInBhZ2VyIiwgMCwgMCk7CisgIGdydWJfcmVn
aXN0ZXJfdmFyaWFibGVfaG9vayAoInBhZ2VyIiwgTlVMTCwgTlVMTCk7CisgIGdydWJfcmVnaXN0
ZXJfdmFyaWFibGVfaG9vayAoImNvbG9yX25vcm1hbCIsIE5VTEwsIE5VTEwpOworICBncnViX3Jl
Z2lzdGVyX3ZhcmlhYmxlX2hvb2sgKCJjb2xvcl9oaWdobGlnaHQiLCBOVUxMLCBOVUxMKTsKICAg
Z3J1Yl9mc19hdXRvbG9hZF9ob29rID0gMDsKICAgZ3J1Yl91bnJlZ2lzdGVyX2NvbW1hbmQgKGNt
ZF9jbGVhcik7CiB9Ci0tIAoyLjExLjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5v
cmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
