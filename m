Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6DD65C021AA
	for <grub-devel@archiver.kernel.org>; Tue, 18 Feb 2025 18:06:07 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tkRxT-0008P0-DY; Tue, 18 Feb 2025 13:04:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRxE-0007Ol-M1
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:04:21 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRxC-0005Mm-Pc
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:04:20 -0500
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51IGMZco023809
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:04:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=J1R+vNLEGrJLIND0ma
 oJTLhtiP4IIOrohfcAMBFemrg=; b=nj4oJRF1OIaqKOLYZQkODOs3x/tMRt8YpH
 pqGDZoR6cGxlPO5frSYqZueLpTliEsDk8T/3KxCyqaqeWXypn8mEf6WQnq8FCbXN
 NL8LcgJzk+1SRejHMAaMvzjkjgVt4Z+ZzRYys78iGIDA2IsS01Dnsl9uiPfm9IHP
 qceupFXNszymFYSHnk8hXxxb9Z29kW2oSaEDQjKJZ5wkR6XtPD4uMleVGXLNZcrW
 E7ZlGOE0TpXpgX0UGR9SwSrCPPIn8UykMel6FFJvf3nIpcLMdJZNWm7RYFe769tA
 AQepd1xggtqM4SRrtumaubHcetMQaAI4NY3npXaHSfAvSnfchVXA==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 44thbcf5n8-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:04:17 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 51IHrQJJ038762
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:04:17 GMT
Received: from nam12-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam12lp2177.outbound.protection.outlook.com [104.47.59.177])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 44thcankfs-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:04:17 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=m3UEt7YeyWnTLAc4Un2hT0A1aCIlyfOy2/EplNh0yaP3o1d7iorBWRbJw4fHnm7S6D4wbtBB6S92CVDZQ2LOViHd0PbSPR1Rka89aUiskara0dJVIYrPO5XQcn7kncWnhDPk9310zCkrauL/l7XdYURqE/XiTvab2pW9trIO7scPV9LglzF5hZQNJgdImHgjltZtPR8LbZJ43PBlo64bZejO8ar2ZZ+FAscOCV3IMrwj2e2O4I1UwX2yqTHyw/hSPjWIraLa6JHRb7MO+9KcxjdodSuJEP9pXNBNcfKp8nEOVpatWT/5z5HmRmW+OIh8qCw8zy3AIaZucZZ2TzGf6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=J1R+vNLEGrJLIND0maoJTLhtiP4IIOrohfcAMBFemrg=;
 b=h4YG2LEBmX631FxJuldTOqc3KGZm3G2/gLxTNMnC3TpFkfrjBt8GF+SVMZLfYL9r76Eltvt3gsK8aX4iuU3N5V+aExMwUsswH7tGhSbiovwMY6ynwo9LgIze/XDZRSurBqKzAvryol/On0uZ7FQGexEIAAQQ9dCADrv5rGkPb1NXUuEkPhdIuONEZbaV4NoIOA4WrAXUw1tiG0i+eSt8WzvnlXHFaNVsFHwXl2a0HsVR79kdroIFTc3TrRypYCCecCDVwyZlNiL5ffFgGVZPcSrZb8bDKepalL4VDKqCnrUIj/M4aHWAXa9JPdR4pWdGqvqOS/1hjmUnF1li4zHiNw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=J1R+vNLEGrJLIND0maoJTLhtiP4IIOrohfcAMBFemrg=;
 b=KJbuLx1NakphnVT5xA0xQKXPQZ9G0/7w4f5uMYilGLTOuS4jwMFT+3iKQUFyjY4ce55rB8s2juD1ua0eaQqKeZOXzifTgu/wY/xk3p13vgPZZ/unl2cLNuE+Ae/bDVHZrg9Mgx9Q01EhbC0pTP/VeaAvIvGRmdXoPpJIh3J98gg=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by PH0PR10MB5845.namprd10.prod.outlook.com (2603:10b6:510:14b::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8445.16; Tue, 18 Feb
 2025 18:04:14 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8445.019; Tue, 18 Feb 2025
 18:04:14 +0000
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 52/73] disk: Check if returned pointer for allocated
 memory is NULL
Date: Tue, 18 Feb 2025 19:00:58 +0100
Message-Id: <20250218180119.16617-52-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
X-ClientProxiedBy: WA2P291CA0034.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1f::7) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|PH0PR10MB5845:EE_
X-MS-Office365-Filtering-Correlation-Id: bb344572-9dc8-4dab-1f0b-08dd5046a7aa
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?jo2b4LHWxm/LIDTG1KebouwdJ/QZMphfCIZ9ehkCu1H2iKzHAt+47JeB71oU?=
 =?us-ascii?Q?oVH6EoLmvw3Hd1QD2j7b6N9OJuLGlfEJHdnSLgcf+gVhPCSlq4A8DkoZ/44x?=
 =?us-ascii?Q?plcjJhV3XUCC3jXf+qnDFKhqEhUHgMcAHWHGCMNnXNJMcVyPXXWdOS3dozxK?=
 =?us-ascii?Q?X7r0ZOYmCN/gNe5ulr0tJauT55W3Ydv9bBU07Kx8+Nt2hit7rREtruyYOCYx?=
 =?us-ascii?Q?QabG4hofqFkBEEBBdrMY6riu4CoeQbbGqUKy45YcYpbRixTa0Xkt5JvqvKGA?=
 =?us-ascii?Q?3Nv0XE89qk15KDD8RFsP5UOM/Wh6UT30eLSWlddJaiYPjaeqEX+b8jjg+2uW?=
 =?us-ascii?Q?7oyX56VJYBj0sVVeQ2h4XfKI7aKSc/ioeV7/d1GbN0d9g93UL4EZVzsSnPVK?=
 =?us-ascii?Q?F5Q3xbQvi3VeHqh3JF32ch7B+/2bvDCpdg44TbD2/iau+FsPeoPNKwE8Txoo?=
 =?us-ascii?Q?dgTZtWwKDaSXEPxRyHYib471423WOyuMA4HrjfXEv0g7TE8/A4H1/GBGMahY?=
 =?us-ascii?Q?w7KlaLkD+sGtaxVmbZwAQ07K412iQJdJW4i4hoiznzmbzSVBgS1lCe3Rw2/0?=
 =?us-ascii?Q?q9ogsjWqh+UQIx0QyxnU7eenfDrcC8NZ3RIMTNKuS8qbHx3Q878YONyRNKzx?=
 =?us-ascii?Q?tVrDlvGTT/0Hh+MCdmPE5p9WaVS2ETG068M8QcQFVcE59OSkpy00Qviac004?=
 =?us-ascii?Q?MMpav7WSwE5Z6I2YF0zd6J6W/mOfhUokr9Bcfhn6K4Xw9OKOhnT0GF0KY3Ld?=
 =?us-ascii?Q?GtEJpxzNfF9BUdyvTJlj/YUifds4N6OdURTlJxtaTMMAGxOhDXgNzliivLEc?=
 =?us-ascii?Q?K3OLe4uWRL03ZP7vgkiu0ZIHkTDc+QaLp+P5SPKEeWpXxt4B01r00MzvSl7k?=
 =?us-ascii?Q?80RCrsMeKYQzMMx+/HnbByypH9ffMZAv5ZBUOC0Kkd6BpRM8o1hs/x1JBIOP?=
 =?us-ascii?Q?1Vhik6wHfOcZQsr6jbrPJmBKbKko8Zn1588CW0ifMd6vj0RJzADyrNI+14Py?=
 =?us-ascii?Q?OWXXEcLHYpbT/9sFJ2oxQnQBBZVmg2KBJPDt6w5Ftu1CVn8X3xKe3W8G+pb9?=
 =?us-ascii?Q?KJIzVdNsIB3EzjG75l69Z/O2O5uiEXWc+dM2fmBQ9kj7UHyOWDuTZjb0n13B?=
 =?us-ascii?Q?pIkDV1RCuucz873vNwQ64vbu5vkGP3ZgHz7H8mIrUfpOMTg7fjP0SMKniuDa?=
 =?us-ascii?Q?aISgFw/vh5k/mSluMjX2kONOiP57Jkelr3gxMSciRaKhPyBNPLr/6UEvNrIl?=
 =?us-ascii?Q?Sjwy3kLfyDX1gha2ptIPrUib791tmq0lnVKImQRl9wPDeSmX/i9x9/C8pA7D?=
 =?us-ascii?Q?HRvOGViz9m4O7qZp/4dKMhyjupMy0DsjJB1709IrrG9PV8+soqYETybxl2HL?=
 =?us-ascii?Q?VCKltiisk9urdbo4ED702eXjKIzH?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?tlC6rr90nqodTNYeiFyM9He+7OK/3/QJcadRBYb6U9lrbO/7qKOLVNwpsaOM?=
 =?us-ascii?Q?cinZRyEpCRf4DhE+1jBU0cKULUnEIlipcF3wH7X4mc0fz0ISvH//GXQAGb+0?=
 =?us-ascii?Q?GhkcLRrtkE02xlq8ffEOUIXeY+Ssmk38n7sHSeiUTrMEPWfbQQyublRHkCDC?=
 =?us-ascii?Q?Z0Bw9omEiEit/kCiESKj/prmIAzog2E23UO0TUPsfToxqZmacgAG7og6SLTB?=
 =?us-ascii?Q?UWAaqA+zhBYkR/MGm/Un4hr6sFrkUcqQIMAuwt9HzC41s4cYEO/txjKrtc94?=
 =?us-ascii?Q?edFUgLTC4F+CcuEzqzDOS0D+mt+YvMYdwfItK/qxAyA3kJZH0eJ45d5buMQY?=
 =?us-ascii?Q?nPCru5amYMwY9fESIGkth8OApEx9Tiy9NTlMqMEFLpUaDEA0BlU1dI3KERXT?=
 =?us-ascii?Q?Wqgphc4LWD8k30rfezbl3FbkX3ZBiI2ELz+N6uiirX2ucnHE2t/CKaHG6mYT?=
 =?us-ascii?Q?0qum/xe1Ed197WGKNlzo2on4D2SWHswEPTHfZIPkLyjpywIL5L9xmVER78JT?=
 =?us-ascii?Q?2jIm77Xe/B+kwMBUqie4tr2J72LPFR4eKjiYkK5j1kX2XNkN+QnUPzg8qbKT?=
 =?us-ascii?Q?fKthHUUzi5B7wqguv6c+UsWhI53XD68f9A+a97Bb4Ho5t7Eyn+Qo9sX8f/Rk?=
 =?us-ascii?Q?b6ztnP/YVS/8BNxb2XSsHMnXdaXrQSRngBq53AnjJTGtFFR3PT0utILCp8DR?=
 =?us-ascii?Q?H9JQFfpPow/DcipBOSZI+1mIpXvgfDOPRX41BAMvasqlCK4UEa71gWRwD1NT?=
 =?us-ascii?Q?LU8eihEMLGqIhm3yy3saFxK+QHVeaGHGLaFryVyd4ZYLdp9W/ekbiipwQrtY?=
 =?us-ascii?Q?2NfHpq104NOD3fMZpmaQdDuo0SAwFBH8vCvI6U1DT6WtSRKdLoEVBrk+zyUz?=
 =?us-ascii?Q?emeLJ3HzHE4aRvyL22yU8tEQFZjReJ39L12jlgHK3f1NltSGPDZm9xaMP8Mj?=
 =?us-ascii?Q?rR/7XozB3stCMiNeHyRX/7cOEjulul7+t7Z3D+AU+kb+50IFoaJUmJwFrfqu?=
 =?us-ascii?Q?Xeu8AfHrcqu7ThT5osHT/acxlFG2HGsxJmbCWFH0Ao2G6zkz7y1VpEjbvFXa?=
 =?us-ascii?Q?z9xuvyrVnsV4KdeSMxUxp/52R7D+23pBJvJ8rEWszQE16AswfJfFnz9OueyT?=
 =?us-ascii?Q?yY2XVrn53VSEs5RM0VphHeAoIMPyutfZ+RT4OdwTwCqKGonLplgSB31dmVXT?=
 =?us-ascii?Q?8BsUEYweoxeuzL8eeTswVhSE+/6k1bQh/CZcXM424E8skFXz3FvfqEHBTUPH?=
 =?us-ascii?Q?a+E1p0vBqWdKKUwMb8vMNZNRCOx/lShJBo50eqt+On1vZ0bIZ9h+GvHgHY67?=
 =?us-ascii?Q?dXqwFZ+5axMphqqQM689FZ/QLqEapWWMyN12ZiOjThiUhafvzZJAwQR2bxiA?=
 =?us-ascii?Q?zjUXGu1WxiqB7kpV7aG4fZBiuF0k/fGi6dsgfGD8SmQAxadelaQ5fSeE9HvT?=
 =?us-ascii?Q?tqcJmwuL4ARMdMc5i+gJ9Qeu2zTzLn68+2bm1rKNcRswS+jX3Dwi7MHgtI2b?=
 =?us-ascii?Q?EhBPydtOMfFlvCbfBi+Ai3W38wUsns9QV6rlLixnaYNOfbaic7Qxdu78WeOG?=
 =?us-ascii?Q?EmhB8YO9SuAAUAz52GrVSUSok9lYtylZimTQpHzaSeJw65BAwtuAAH5zbelM?=
 =?us-ascii?Q?jg=3D=3D?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: P+hYJV8IIc07MSl+igq+mc59Qp+Nb0AceWyCyuoJ7tsMfQPLuXBF1uSD68S/tqFW6RwP4p3xTDb45QEZejsqbAQBkHzB7+GB9+8oBAlwvG00hk31cnuryrekoJ9ChsCj7Zl3o2OMrtCDLfFfWbudYo6F0ciCPDseMeWl5Fwr1CErDC1i7fBhnLjMv1H23+KPAVoTwfmW6U9eGn9OOcYulagIK2qnL+tt3dnnluwwZKo7J9I+RQ6uuLv+zqMRxEZ9nWLKFFPGivrmMglIPr2L1Crct7fK8DfPveRSKJqkx4i76+ILk9vT0Te6vwFvLkD6ZVS9IbsdmpY+3AMvl+ahwPTZRBSaIYSm1hoajhq5O8Nm+T9qCHffr5Y4LfQZryCQzDJM3qZvzVyMZZLt2ZmKJztQhmahuii53MIQBZq2ceuHwWpuiWBkY2xgtVyTrouDo8GFZLfY7diHTg290gh3XatTXfu9srHOYTeBKlDj93znAkKBmDsUDY/gJ1S+D4onP6ByUwsTKp0LlW/Y5OJvklt2YWt8TH4Yj+Skaz+ZprJdd4Z2xAbD0duOWODil+Wf63XbBe091XMs3Bg72LX8ac95hWqgi9E/PP+1X8DaQGU=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bb344572-9dc8-4dab-1f0b-08dd5046a7aa
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Feb 2025 18:04:14.8159 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: u1lpwo73BlE4m13MI94Hm9V1/zR/EYPrv63E8evu83RxuQeS0a62FLs6xq+3KZduoB6nyD39pvubhnXPZWj4Gw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR10MB5845
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-18_08,2025-02-18_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 mlxlogscore=999
 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0 spamscore=0
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2501170000 definitions=main-2502180127
X-Proofpoint-GUID: gXBiCaNd5VPTZ5LO0GHNKex-kE3KIo5n
X-Proofpoint-ORIG-GUID: gXBiCaNd5VPTZ5LO0GHNKex-kE3KIo5n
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

RnJvbTogQWxlYyBCcm93biA8YWxlYy5yLmJyb3duQG9yYWNsZS5jb20+CgpXaGVuIHVzaW5nIGdy
dWJfbWFsbG9jKCksIGdydWJfemFsbG9jKCkgb3IgZ3J1Yl9jYWxsb2MoKSwgdGhlc2UgZnVuY3Rp
b25zIGNhbgpmYWlsIGlmIHdlIGFyZSBvdXQgb2YgbWVtb3J5LiBBZnRlciBhbGxvY2F0aW5nIG1l
bW9yeSB3ZSBzaG91bGQgY2hlY2sgaWYgdGhlc2UKZnVuY3Rpb25zIHJldHVybmVkIE5VTEwgYW5k
IGhhbmRsZSB0aGlzIGVycm9yIGlmIHRoZXkgZGlkLgoKT24gdGhlIG9jY2FzaW9uIG1ha2UgYSBO
VUxMIGNoZWNrIGluIEFUQSBjb2RlIG1vcmUgb2J2aW91cy4KClNpZ25lZC1vZmYtYnk6IEFsZWMg
QnJvd24gPGFsZWMuci5icm93bkBvcmFjbGUuY29tPgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVy
IDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KLS0tCiBncnViLWNvcmUvZGlzay9hdGEuYyAgICAg
ICAgICAgICB8ICA0ICsrLS0KIGdydWItY29yZS9kaXNrL2llZWUxMjc1L29iZGlzay5jIHwgIDYg
KysrKysrCiBncnViLWNvcmUvZGlzay9sZG0uYyAgICAgICAgICAgICB8ICA2ICsrKysrKwogZ3J1
Yi1jb3JlL2Rpc2svbHZtLmMgICAgICAgICAgICAgfCAxNCArKysrKysrKysrKysrKwogZ3J1Yi1j
b3JlL2Rpc2svbWVtZGlzay5jICAgICAgICAgfCAgMiArKwogNSBmaWxlcyBjaGFuZ2VkLCAzMCBp
bnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9kaXNr
L2F0YS5jIGIvZ3J1Yi1jb3JlL2Rpc2svYXRhLmMKaW5kZXggN2I2YWM3YmZjLi5hMjQzM2UyOWUg
MTAwNjQ0Ci0tLSBhL2dydWItY29yZS9kaXNrL2F0YS5jCisrKyBiL2dydWItY29yZS9kaXNrL2F0
YS5jCkBAIC0xMTIsMTAgKzExMiwxMCBAQCBncnViX2F0YV9pZGVudGlmeSAoc3RydWN0IGdydWJf
YXRhICpkZXYpCiAgICAgcmV0dXJuIGdydWJfYXRhcGlfaWRlbnRpZnkgKGRldik7CiAKICAgaW5m
bzY0ID0gZ3J1Yl9tYWxsb2MgKEdSVUJfRElTS19TRUNUT1JfU0laRSk7CisgIGlmIChpbmZvNjQg
PT0gTlVMTCkKKyAgICByZXR1cm4gZ3J1Yl9lcnJubzsKICAgaW5mbzMyID0gKGdydWJfdWludDMy
X3QgKikgaW5mbzY0OwogICBpbmZvMTYgPSAoZ3J1Yl91aW50MTZfdCAqKSBpbmZvNjQ7Ci0gIGlm
ICghIGluZm8xNikKLSAgICByZXR1cm4gZ3J1Yl9lcnJubzsKIAogICBncnViX21lbXNldCAoJnBh
cm1zLCAwLCBzaXplb2YgKHBhcm1zKSk7CiAgIHBhcm1zLmJ1ZmZlciA9IGluZm8xNjsKZGlmZiAt
LWdpdCBhL2dydWItY29yZS9kaXNrL2llZWUxMjc1L29iZGlzay5jIGIvZ3J1Yi1jb3JlL2Rpc2sv
aWVlZTEyNzUvb2JkaXNrLmMKaW5kZXggOWQ0YzQyNjY1Li5mY2MzOWUwYTIgMTAwNjQ0Ci0tLSBh
L2dydWItY29yZS9kaXNrL2llZWUxMjc1L29iZGlzay5jCisrKyBiL2dydWItY29yZS9kaXNrL2ll
ZWUxMjc1L29iZGlzay5jCkBAIC00MjMsNiArNDIzLDEyIEBAIGNhbm9uaWNhbGlzZV9kaXNrIChj
b25zdCBjaGFyICpkZXZuYW1lKQogCX0KIAogICAgICAgcmVhbF9jYW5vbiA9IGdydWJfbWFsbG9j
IChyZWFsX3VuaXRfc3RyX2xlbik7CisgICAgICBpZiAocmVhbF9jYW5vbiA9PSBOVUxMKQorCXsK
KwkgIGdydWJfZnJlZSAocGFyZW50KTsKKwkgIGdydWJfcHJpbnRfZXJyb3IgKCk7CisJICByZXR1
cm4gTlVMTDsKKwl9CiAKICAgICAgIGdydWJfc25wcmludGYgKHJlYWxfY2Fub24sIHJlYWxfdW5p
dF9zdHJfbGVuLCAiJXMvZGlza0AlcyIsCiAgICAgICAgICAgICAgICAgICAgICBvcC0+bmFtZSwg
cmVhbF91bml0X2FkZHJlc3MpOwpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2Rpc2svbGRtLmMgYi9n
cnViLWNvcmUvZGlzay9sZG0uYwppbmRleCA0MTAxYjE1ZDguLjA0OGUyOWNkMCAxMDA2NDQKLS0t
IGEvZ3J1Yi1jb3JlL2Rpc2svbGRtLmMKKysrIGIvZ3J1Yi1jb3JlL2Rpc2svbGRtLmMKQEAgLTI5
Miw2ICsyOTIsMTIgQEAgbWFrZV92ZyAoZ3J1Yl9kaXNrX3QgZGlzaywKIAkgICAgfQogCiAJICBw
di0+aWQudXVpZCA9IGdydWJfbWFsbG9jIChzeik7CisJICBpZiAocHYtPmlkLnV1aWQgPT0gTlVM
TCkKKwkgICAgeworCSAgICAgIGdydWJfZnJlZSAocHYtPmludGVybmFsX2lkKTsKKwkgICAgICBn
cnViX2ZyZWUgKHB2KTsKKwkgICAgICBnb3RvIGZhaWwyOworCSAgICB9CiAJICBncnViX21lbWNw
eSAocHYtPmlkLnV1aWQsIHB0ciArIDEsIHB2LT5pZC51dWlkbGVuKTsKIAkgIHB2LT5pZC51dWlk
W3B2LT5pZC51dWlkbGVuXSA9IDA7CiAKZGlmZiAtLWdpdCBhL2dydWItY29yZS9kaXNrL2x2bS5j
IGIvZ3J1Yi1jb3JlL2Rpc2svbHZtLmMKaW5kZXggYjUzYzNiNzVlLi5kNWFmODU0ODIgMTAwNjQ0
Ci0tLSBhL2dydWItY29yZS9kaXNrL2x2bS5jCisrKyBiL2dydWItY29yZS9kaXNrL2x2bS5jCkBA
IC0zNzAsNiArMzcwLDggQEAgZ3J1Yl9sdm1fZGV0ZWN0IChncnViX2Rpc2tfdCBkaXNrLAogCQli
cmVhazsKIAogCSAgICAgIHB2ID0gZ3J1Yl96YWxsb2MgKHNpemVvZiAoKnB2KSk7CisJICAgICAg
aWYgKHB2ID09IE5VTEwpCisJCWdvdG8gZmFpbDQ7CiAJICAgICAgcSA9IHA7CiAJICAgICAgd2hp
bGUgKCpxICE9ICcgJyAmJiBxIDwgbWRhX2VuZCkKIAkJcSsrOwpAQCAtMzc5LDYgKzM4MSw4IEBA
IGdydWJfbHZtX2RldGVjdCAoZ3J1Yl9kaXNrX3QgZGlzaywKIAogCSAgICAgIHMgPSBxIC0gcDsK
IAkgICAgICBwdi0+bmFtZSA9IGdydWJfbWFsbG9jIChzICsgMSk7CisJICAgICAgaWYgKHB2LT5u
YW1lID09IE5VTEwpCisJCWdvdG8gcHZzX2ZhaWxfbm9uYW1lOwogCSAgICAgIGdydWJfbWVtY3B5
IChwdi0+bmFtZSwgcCwgcyk7CiAJICAgICAgcHYtPm5hbWVbc10gPSAnXDAnOwogCkBAIC00NTEs
NiArNDU1LDggQEAgZ3J1Yl9sdm1fZGV0ZWN0IChncnViX2Rpc2tfdCBkaXNrLAogCQlicmVhazsK
IAogCSAgICAgIGx2ID0gZ3J1Yl96YWxsb2MgKHNpemVvZiAoKmx2KSk7CisJICAgICAgaWYgKGx2
ID09IE5VTEwpCisJCWdvdG8gZmFpbDQ7CiAKIAkgICAgICBxID0gcDsKIAkgICAgICB3aGlsZSAo
KnEgIT0gJyAnICYmIHEgPCBtZGFfZW5kKQpAQCAtNTQ1LDYgKzU1MSw4IEBAIGdydWJfbHZtX2Rl
dGVjdCAoZ3J1Yl9kaXNrX3QgZGlzaywKIAkJICBnb3RvIGx2c19mYWlsOwogCQl9CiAJICAgICAg
bHYtPnNlZ21lbnRzID0gZ3J1Yl9jYWxsb2MgKGx2LT5zZWdtZW50X2NvdW50LCBzaXplb2YgKCpz
ZWcpKTsKKwkgICAgICBpZiAobHYtPnNlZ21lbnRzID09IE5VTEwpCisJCWdvdG8gbHZzX2ZhaWw7
CiAJICAgICAgc2VnID0gbHYtPnNlZ21lbnRzOwogCiAJICAgICAgZm9yIChpID0gMDsgaSA8IGx2
LT5zZWdtZW50X2NvdW50OyBpKyspCkBAIC02MTIsNiArNjIwLDggQEAgZ3J1Yl9sdm1fZGV0ZWN0
IChncnViX2Rpc2tfdCBkaXNrLAogCiAJCSAgICAgIHNlZy0+bm9kZXMgPSBncnViX2NhbGxvYyAo
c2VnLT5ub2RlX2NvdW50LAogCQkJCQkJc2l6ZW9mICgqc3RyaXBlKSk7CisJCSAgICAgIGlmIChz
ZWctPm5vZGVzID09IE5VTEwpCisJCQlnb3RvIGx2c19zZWdtZW50X2ZhaWw7CiAJCSAgICAgIHN0
cmlwZSA9IHNlZy0+bm9kZXM7CiAKIAkJICAgICAgcCA9IGdydWJfc3Ryc3RyIChwLCAic3RyaXBl
cyA9IFsiKTsKQEAgLTY3Miw2ICs2ODIsOCBAQCBncnViX2x2bV9kZXRlY3QgKGdydWJfZGlza190
IGRpc2ssCiAJCQl9CiAKIAkJICAgICAgc2VnLT5ub2RlcyA9IGdydWJfY2FsbG9jIChzZWctPm5v
ZGVfY291bnQsIHNpemVvZiAoc2VnLT5ub2Rlc1swXSkpOworCQkgICAgICBpZiAoc2VnLT5ub2Rl
cyA9PSBOVUxMKQorCQkJZ290byBsdnNfc2VnbWVudF9mYWlsOwogCiAJCSAgICAgIHAgPSBncnVi
X3N0cnN0ciAocCwgIm1pcnJvcnMgPSBbIik7CiAJCSAgICAgIGlmIChwID09IE5VTEwpCkBAIC03
NjAsNiArNzcyLDggQEAgZ3J1Yl9sdm1fZGV0ZWN0IChncnViX2Rpc2tfdCBkaXNrLAogCQkJfQog
CiAJCSAgICAgIHNlZy0+bm9kZXMgPSBncnViX2NhbGxvYyAoc2VnLT5ub2RlX2NvdW50LCBzaXpl
b2YgKHNlZy0+bm9kZXNbMF0pKTsKKwkJICAgICAgaWYgKHNlZy0+bm9kZXMgPT0gTlVMTCkKKwkJ
CWdvdG8gbHZzX3NlZ21lbnRfZmFpbDsKIAogCQkgICAgICBwID0gZ3J1Yl9zdHJzdHIgKHAsICJy
YWlkcyA9IFsiKTsKIAkJICAgICAgaWYgKHAgPT0gTlVMTCkKZGlmZiAtLWdpdCBhL2dydWItY29y
ZS9kaXNrL21lbWRpc2suYyBiL2dydWItY29yZS9kaXNrL21lbWRpc2suYwppbmRleCAzNmRlM2Jm
YWIuLjJkN2FmYWVhMyAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2Rpc2svbWVtZGlzay5jCisrKyBi
L2dydWItY29yZS9kaXNrL21lbWRpc2suYwpAQCAtMTAzLDYgKzEwMyw4IEBAIEdSVUJfTU9EX0lO
SVQobWVtZGlzaykKIAkgICAgcmV0dXJuOwogCSAgfQogCW1lbWRpc2tfYWRkciA9IGdydWJfbWFs
bG9jIChtZW1kaXNrX3NpemUpOworCWlmIChtZW1kaXNrX2FkZHIgPT0gTlVMTCkKKwkgIHJldHVy
bjsKIAogCWdydWJfZHByaW50ZiAoIm1lbWRpc2siLCAiQ29weWluZyBtZW1kaXNrIGltYWdlIHRv
IGR5bmFtaWMgbWVtb3J5XG4iKTsKIAlncnViX21lbW1vdmUgKG1lbWRpc2tfYWRkciwgbWVtZGlz
a19vcmlnX2FkZHIsIG1lbWRpc2tfc2l6ZSk7Ci0tIAoyLjExLjAKCgpfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApH
cnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8v
Z3J1Yi1kZXZlbAo=
