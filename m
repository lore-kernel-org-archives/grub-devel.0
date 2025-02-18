Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A2335C021AA
	for <grub-devel@archiver.kernel.org>; Tue, 18 Feb 2025 18:02:37 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tkRvM-0000gB-2P; Tue, 18 Feb 2025 13:02:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRvH-0000Se-Th
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:02:20 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRvF-0004wM-Fu
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:02:19 -0500
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51IGMWGt010305
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:02:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=H7Dqhh+IfpwMRxMkao
 5D5RnjxHcG1dsrU4t9IVuU6zs=; b=TudQi6PEESylY36fVKGRyzInwrhmHUYh4b
 s6MbpPjCA3PCiqchfUmD3qH1ues2NA37waHIe5y2NstSwNuQbDvi6J1TZOnYhsst
 TFDtrB5+gu23a2cNpGtYpjOpVoxMbyPSi6JmExv4A9MR6FQkVhLUiEUKmPCrhsvK
 C9I/cAG4KNmm6/WZkh8C2KzQdRPnfMmHidCcbuzaqFOKbVCfg2gnGU3MKpMRYinb
 8m+CyL7/ElNtk+etjvxmq1/Ino6oKqbs3sBkMO55iY6HnzgKwtfB9EVwwLU97EeL
 PLg+u5gxhffInwO57NDvqDHnDYRr2YXEZXqCIfWNRXjIH5SsJ7uw==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 44tjhsf7f3-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:02:16 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 51IGkVWO024801
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:02:15 GMT
Received: from nam11-co1-obe.outbound.protection.outlook.com
 (mail-co1nam11lp2173.outbound.protection.outlook.com [104.47.56.173])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 44thc9cjqu-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:02:15 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=i9y2cXBXv57bPychpwkRMKi5psI+Ah2zTCp3ALjM1uq9ajAE64f8IJLclij4tk0F8ed2/wsFEoAFYVv726+UW5KNuSwi6bfAeP6/c5wbCCdik478ueg4wVAxV3FmfQcSDqDQx/pEaebCPODj/dRDtJHLCari0f5Us4BnKbgeS+3IWQhCWSdmTqowDvpr20WUL7wCWFtu5croKpbnEpFRl62iBpPKfdVVzE66GNOnMdhP6P0+MKrwKumSxHxjtZEb59vu2D2kkOFzJvLRJI7Q8K/XImUJuSvisFSjntqSJPKmAJq+647WDpUJK/1/hG1Nx7xWHP0rxmfd0afUkGfUSw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=H7Dqhh+IfpwMRxMkao5D5RnjxHcG1dsrU4t9IVuU6zs=;
 b=wtfZI5nce/lnH1twpswF2Q+8+C1LwIRZAe2ZOiOAYbwihH+v++8BxfMNn2BBjZlKQ2/EzBLw400fWB94I47n3h++rfaiAo2YSRCC2fZAY2N3mgmSTbXOjtYw9vqAM0vlB5lpYJguMNS4jWLKfsIBOamOyvBF1AznsB62xeol+Mjs28+u/r/W4RFG5MiqzcF47RVMzIQC+IiSvAk2NsfJSaUOqz6Y1kgH27cr7nu4xcmZu/npP4RNW3DGChuYTQZKuRDJAJotNzA9Yipp1TZuzMyNozYmhZGcQvakqVyZ0JmioWUNztsPaHA+FtQ7r6eSZ55GWefYDXNLMdmhVcsWlw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=H7Dqhh+IfpwMRxMkao5D5RnjxHcG1dsrU4t9IVuU6zs=;
 b=MGsH7mzRr06cpM4Y0sfmwevmSBVmKU8/+UZfr8l+H5blTXeudNyKuS6uLu+eITBiP1Wzb7A8JrBtLDVUH+dsyIz/ELDdrROxJxyYYi4Mwu8jwcL1CPD/cxIMsOQ27oHzTD3LdbELlXam6GSvKW2vabGwqc9bvRe5vJMFD7Cfdqk=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by IA1PR10MB6267.namprd10.prod.outlook.com (2603:10b6:208:3a1::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8445.16; Tue, 18 Feb
 2025 18:02:11 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8445.019; Tue, 18 Feb 2025
 18:02:11 +0000
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 15/73] fs/ntfs: Fix out-of-bounds read
Date: Tue, 18 Feb 2025 19:00:21 +0100
Message-Id: <20250218180119.16617-15-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
X-ClientProxiedBy: WA1P291CA0018.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:19::25) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|IA1PR10MB6267:EE_
X-MS-Office365-Filtering-Correlation-Id: 9651c047-7734-4f5a-5ac5-08dd50465e06
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?P3XPXgqL+oFhU2BgBlYf3U9mRedUFTpoRVVaIyjPrjB3LEBEGILgXb3k1Vfb?=
 =?us-ascii?Q?TxGHF0gV02dXkGv5PZ3OllRyO22KBkcDsBR3z056mBaix1isZP30Kq395UB+?=
 =?us-ascii?Q?4OXhWEc6fVadGXeYdr4j0U730jgKGNq32oHQ7JPgR5OJ5sOCVk8QtoHvdlhM?=
 =?us-ascii?Q?fMasP7unxqn7alijkY7tKPbCTHsV/OkoKmR2yRsiNSBxUTT3PCYuBZwEEEn6?=
 =?us-ascii?Q?T27WxycoPJ/8wFsiu7USZ+djoYVJkFTKCIjN/UHkWUZRRF7Z7udu1LGGG9b7?=
 =?us-ascii?Q?JByQX+FTwtB6Pa/JYuzLkkquIM0gjqvR58WXA7ocNs1OfmPbD0ux8D9jjoTH?=
 =?us-ascii?Q?m4CAYd2qZ1Nl34rxgR4c4n3d+WVgwM1//HmF4IXAfPxt7Z/R1RHhzzK2slm/?=
 =?us-ascii?Q?MUkTtgARLAKu461l0Cx1ePrL8qJLImJ6aY6DHEBzl34U26+RTG24tZWYjlfF?=
 =?us-ascii?Q?a0TQQZcFTsl1Gfl3lhRFgXi+soVrgS7lo+xMlK5/7nBpKuvuVgZOSC/zX5Es?=
 =?us-ascii?Q?dyVbdD5IDE9uJqCuMq2khUDlGJft1gjdsZWliC4MAOV1x0FtFS9s2QxME56Y?=
 =?us-ascii?Q?gg3ty4mE6MukCX8zh0Q2lH1vh9W7QL6g2Minkp1KNwhDiNJObtIOa9jnD0qF?=
 =?us-ascii?Q?/2bcU0RiuPz0AfeKeF2Nsovjj5vnDN9KdbnzVQHihwfZpz+CRd4fG2kM+1IY?=
 =?us-ascii?Q?lDeGykoBBoxhL5mpSoTg5IfcEMxryppQzaiMb9WTETEbQhEfTo7xevVoPhuf?=
 =?us-ascii?Q?VPHHw43T6IiRNEFBBGOP3A1v4EiX556fXboFM8YLIEtpwcKUqNruLeVamCMo?=
 =?us-ascii?Q?k4QORWMQ5euyscbnygyZYO12RtnLxLgkuTkpsQV32lASgdDNz18eBshlK/uU?=
 =?us-ascii?Q?zcK1x6r2YMSqVwEF1i3OBshEu7Brj1L90gOJqW3+Bie97CmzuSXtU9S4mme7?=
 =?us-ascii?Q?mskQYbV9meohtGzqeE0wicQmPRUvvJRutTii6xWC5l1W5pebqxuBu/waUuif?=
 =?us-ascii?Q?WPgh7GFCDK1JNhTPtb+G1wxkrN1WP50JnnBiCFOy23z1sn7bFHAoO63WKxPP?=
 =?us-ascii?Q?xTUHo3hEVwENxP29UwlzZu7URukE/Gjj5YZ/Er/2clxl/w72awf9NNUfYFYs?=
 =?us-ascii?Q?+rMXj/d8IqkEkWq5owxlbRFUel9GvJpXri4AIs45N8LGnqsrmu4ErHEAkYvv?=
 =?us-ascii?Q?lnxx1kTlcGDEMAOicG5spfO9b5YpuiHnRqS8g3M6VfYXR6MRhlVEeW+o3WDe?=
 =?us-ascii?Q?XMDgPTKMm1X00HvNmxAoX2gvS40q38leSC5mJ121aKwuCAOlQn/hTMTE4FJt?=
 =?us-ascii?Q?35JL91eJPo7kh+n/1Q4djprcYlFddhSStO07wYuVSHdx5qO/e9KIFaC4gIWg?=
 =?us-ascii?Q?xbNhNBYe3tYYWBFnzIS1nx8BwnKd?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?CwKtZYWderl9hFJNUaFUky/ev5KTUuRnrCauTnjB2QWK0Y+41s2EC7RSD10e?=
 =?us-ascii?Q?oZnn5JR3j1KLglcDHLv0IQqkxjVoTJQCSF0s4ULLDhsN44eG+oZjoZSBBPTD?=
 =?us-ascii?Q?JHJ8mgjCQOixU2aV8AT05Yazco73fNKxEdKsJ97jadnyG6gsCtn5PH9a47sp?=
 =?us-ascii?Q?CQ9qpvJrIaad875am8ih8QLl5lo3mT2+SsO8Rzo7ve8VTEs4nyXjZGXJErOr?=
 =?us-ascii?Q?CBmVJahVtRHbEW0jkGqjG8ritJnIUdI/Og7EgxoT61oTX2O2DAAjbuLY72ww?=
 =?us-ascii?Q?foJBeHEKxea6ztmRn+QuhDQVVWszJuoMjlOnFgz9b7P8SKLWmrn01nzm4jVF?=
 =?us-ascii?Q?J1aktX1hkl1zfj8kW0eM9Jmc5YKje9xN5vtvFAmMVV9YXkq0f0090IEcoD1H?=
 =?us-ascii?Q?e83dE6t+LYzoOm9taAxCjlOJUQhSrzUUr3cxb18VE4yhZ/zaa7qqesDAcCzP?=
 =?us-ascii?Q?s4hzwmBpn2kd/C1MQ/Cdi8bLejiIZFM7OuJsHz4Lp4VzEeywewCApVLC7VrH?=
 =?us-ascii?Q?7yq8ugBMp0X+AvwFX3F+3xxrs8O/vGwwthvIR2qDwzdOS4kBhlZYHVZDJoYE?=
 =?us-ascii?Q?J7gHUuANeBH9P4MX3hYpBwhiE+GNQf+OVVXQhX4dtCqe9qbwBb5vHkgEdYjn?=
 =?us-ascii?Q?jaQhCO/3hsyYdbSj6RvE/fIxYq/42ypX2kVa7jEK2BXGF5kd9LpLT7x7XAGo?=
 =?us-ascii?Q?5R/gLUkJZeDk5S5jhI55+DTiKn20dTVkm+TRQ8ocBoUyuc6Ek7T5vXnwIchE?=
 =?us-ascii?Q?p2Xmm5bzwxgtc6c63+jrhoVX6kwIycJ0zg0/+7CkBQy+4DySeq0AI2SPe2jD?=
 =?us-ascii?Q?hD7aw9oRusRlGoR65Ropmqs1RvEV28DIW9TJO2l5Pa1QVPGGidn+B+r21OgI?=
 =?us-ascii?Q?+PKPbRYI2lmMLRlmc7GtG4VthHaUJVnsR2ApvBlLXVsMMMOzSvG8UIWdMgxO?=
 =?us-ascii?Q?nNZ3aZkwaMsyLhz6cRrkVoLU0GG/wVpaVnYpN3cDnaXCe0p84EDhRFCE7puj?=
 =?us-ascii?Q?s1tgSUWwoeatW3NU7Bdem1qnOqGdSpuXsAPQvHdWZ1gjQLLvpldwguhNT0EW?=
 =?us-ascii?Q?cO8nyr2sF9A/GEmOggs4F078s7xPB3rJqBJT6wEUI66DO6W2EGfiYi6kKczG?=
 =?us-ascii?Q?zCM28zQ8qUptiD3TqeVjGWOr7e9l2v+GpnnF2LaCS7yEQgSQ362dxS3HTued?=
 =?us-ascii?Q?JAB1UpzgpPkhJYOLOWqfBJ7a4Q3/TnpKO4/mrKDHIMwYtiRxr073W33sHAfn?=
 =?us-ascii?Q?rzujM6RzQO2lHivD6hT/7DqGsS7nIDuqzyu2MhxXVWs4NO94mf9wS9TiJSZn?=
 =?us-ascii?Q?ZgSOAr9mbAundQ9rTHDFoZZxZHezuFDnnAHejzkcy5J00twoIdbQt2LFRozU?=
 =?us-ascii?Q?v3MkUfiXH93Vk4/LalIRUMqXcPIXKWAxeziUPrCd9Mf3hI7BEk+e8MrDVo7K?=
 =?us-ascii?Q?hABWSWOKNPz0dabBj3sjXAXqZv95gLHBMLTXTK1yGnGaP8pUYSe6w9T0YWkS?=
 =?us-ascii?Q?+w+hicbVg8/OEQLMzV1kyHRE3DWh24sxbcF4vNATlxzczRfMM3pbsKKlM3ke?=
 =?us-ascii?Q?Jqya0JMI2wKROKhqxXZy15klsAFus0Sz9ADfUQlz7rC/y2P4I6vg+tctl9I2?=
 =?us-ascii?Q?5Q=3D=3D?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: 97TNJcKASOq+Mc8wytvknWbpR3XR/vNTn/YUn68j3uVTdxCXoAA0faAERSm22K0XxEQrAXPvegRnjjZAHaD4NK2pNxISA5mK2Db3dCOYLCPmosMdi5gzTxkzKCDujxQsV6cNJSYV6YlXH9C4AkLql8HkOWKlG6RtzBAyozi+Nzdo/yGxRIaEPEGwJ7lW27Yo7eaddHV0QPnJdsyJW6gMzkLAiGczmsFbKHqUmg5aBscrHPyb0LVUR+2DTe+Q2+rfpGdj1ntZZMyVywUiynnO/n8zZ6Rqw6+yYFrgazbxYPkOLk0gnYp9tIv4qncX8gxGI9mJwQlFlg8zxKPtzxpv1JalGQ7w0UVzcwPCCPL8jn1vPTyamcPHE8eRk2kdPMTQVDYLxNlu8GJprMqnv+oZzsks50UTUbJNf/F3z4ZYpHRqL0otnvm5A4LpM3riOXK/l4l9B/8/h3hNflHJhm0FuMdUfwMNxNF2a230xhKoNZFEeXZyVxWxDXFaAEaMKisMappwGnma7YhDJgHCl1cZyfdiYoQKMtwrb3BWsqtAKCg2TNX97s4WRJ/vQKhzW+Nv5ZNUbgiV+u/bcqMZ/+amDsm04TjyszIefDcdrEIZgo0=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9651c047-7734-4f5a-5ac5-08dd50465e06
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Feb 2025 18:02:11.2566 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3u35HB2d7S5fTzBHj3m6QKorTH/YVCTJ+Uw/Ag0KFoeNjGSiToWu3nFhd0hQhs26LHeR8pgGjHaDtUNUy2G7Nw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR10MB6267
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-18_08,2025-02-18_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 adultscore=0 spamscore=0
 mlxlogscore=999 phishscore=0 bulkscore=0 suspectscore=0 mlxscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2501170000
 definitions=main-2502180127
X-Proofpoint-GUID: j5IPioJh9_EcPNPGZ4vyoOHuSVEgRjz0
X-Proofpoint-ORIG-GUID: j5IPioJh9_EcPNPGZ4vyoOHuSVEgRjz0
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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

RnJvbTogTWljaGFlbCBDaGFuZyA8bWNoYW5nQHN1c2UuY29tPgoKV2hlbiBwYXJzaW5nIE5URlMg
ZmlsZSByZWNvcmRzIHRoZSBwcmVzZW5jZSBvZiB0aGUgMHhGRiBtYXJrZXIgaW5kaWNhdGVzCnRo
ZSBlbmQgb2YgdGhlIGF0dHJpYnV0ZSBsaXN0LiBUaGlzIHZhbHVlIHNpZ25pZmllcyB0aGF0IHRo
ZXJlIGFyZSBubwptb3JlIGF0dHJpYnV0ZXMgdG8gcHJvY2Vzcy4KCkhvd2V2ZXIsIHdoZW4gdGhl
IGVuZCBtYXJrZXIgaXMgbWlzc2luZyBkdWUgdG8gY29ycnVwdGVkIG1ldGFkYXRhIHRoZQpsb29w
IGNvbnRpbnVlcyB0byByZWFkIGJleW9uZCB0aGUgYXR0cmlidXRlIGxpc3QgcmVzdWx0aW5nIGlu
IG91dC1vZi1ib3VuZHMKcmVhZHMgYW5kIHBvdGVudGlhbGx5IGVudGVyaW5nIGFuIGluZmluaXRl
IGxvb3AuCgpUaGlzIHBhdGNoIGFkZHMgYSBjaGVjayB0byBwcm92aWRlIGEgc3RvcCBjb25kaXRp
b24gZm9yIHRoZSBsb29wIGVuc3VyaW5nCml0IHN0b3BzIGF0IHRoZSBlbmQgb2YgdGhlIGF0dHJp
YnV0ZSBsaXN0IG9yIGF0IHRoZSBlbmQgb2YgdGhlIE1hc3RlciBGaWxlClRhYmxlLiBUaGlzIGd1
YXJkcyBhZ2FpbnN0IG91dC1vZi1ib3VuZHMgcmVhZHMgYW5kIHByZXZlbnRzIGluZmluaXRlIGxv
b3BzLgoKUmVwb3J0ZWQtYnk6IERhbmllbCBBeHRlbnMgPGRqYUBheHRlbnMubmV0PgpTaWduZWQt
b2ZmLWJ5OiBNaWNoYWVsIENoYW5nIDxtY2hhbmdAc3VzZS5jb20+ClJldmlld2VkLWJ5OiBEYW5p
ZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgotLS0KIGdydWItY29yZS9mcy9udGZz
LmMgfCA1ICsrKystCiAxIGZpbGUgY2hhbmdlZCwgNCBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9u
KC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2ZzL250ZnMuYyBiL2dydWItY29yZS9mcy9udGZz
LmMKaW5kZXggZGU0MzVhYTE0Li44YTUzODQyNDcgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9mcy9u
dGZzLmMKKysrIGIvZ3J1Yi1jb3JlL2ZzL250ZnMuYwpAQCAtMTM5LDYgKzEzOSw4IEBAIGZyZWVf
YXR0ciAoc3RydWN0IGdydWJfbnRmc19hdHRyICphdCkKIHN0YXRpYyBncnViX3VpbnQ4X3QgKgog
ZmluZF9hdHRyIChzdHJ1Y3QgZ3J1Yl9udGZzX2F0dHIgKmF0LCBncnViX3VpbnQ4X3QgYXR0cikK
IHsKKyAgZ3J1Yl91aW50OF90ICptZnRfZW5kOworCiAgIGlmIChhdC0+ZmxhZ3MgJiBHUlVCX05U
RlNfQUZfQUxTVCkKICAgICB7CiAgICAgcmV0cnk6CkBAIC0xOTEsNyArMTkzLDggQEAgZmluZF9h
dHRyIChzdHJ1Y3QgZ3J1Yl9udGZzX2F0dHIgKmF0LCBncnViX3VpbnQ4X3QgYXR0cikKICAgICAg
IHJldHVybiBOVUxMOwogICAgIH0KICAgYXQtPmF0dHJfY3VyID0gYXQtPmF0dHJfbnh0OwotICB3
aGlsZSAoKmF0LT5hdHRyX2N1ciAhPSAweEZGKQorICBtZnRfZW5kID0gYXQtPm1mdC0+YnVmICsg
KGF0LT5tZnQtPmRhdGEtPm1mdF9zaXplIDw8IEdSVUJfTlRGU19CTEtfU0hSKTsKKyAgd2hpbGUg
KGF0LT5hdHRyX2N1ciA8IG1mdF9lbmQgJiYgKmF0LT5hdHRyX2N1ciAhPSAweEZGKQogICAgIHsK
ICAgICAgIGF0LT5hdHRyX254dCArPSB1MTZhdCAoYXQtPmF0dHJfY3VyLCA0KTsKICAgICAgIGlm
ICgqYXQtPmF0dHJfY3VyID09IEdSVUJfTlRGU19BVF9BVFRSSUJVVEVfTElTVCkKLS0gCjIuMTEu
MAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWIt
ZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5v
cmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
