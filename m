Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 262D3C021AA
	for <grub-devel@archiver.kernel.org>; Tue, 18 Feb 2025 18:05:45 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tkRxW-0000F9-9e; Tue, 18 Feb 2025 13:04:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRxJ-0007oD-Rf
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:04:26 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRxI-0005Pm-1p
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:04:25 -0500
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51IGMVKA021180
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:04:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=X/V/9msFgyBpNzMLR8
 0Zv3Uljko023icN4oMEw3oEg0=; b=YTFWvCTp0aLdM0z7orHeB+UMFoxHMB2jVN
 sAvv7nTiCkW4SPnev9+ye4etROQUkaPuCB3ghaIT+NBZxAxkdbTrJdrKeh1w4kV/
 y+oOGUIa0Y6DfBefrj6OkaVYPwWXIEjSeG3rU5N/6u1hsPga3TVvwxcPksC9gk+Q
 7LIwefz5ENZ6vKTYQogMZY6WmYIav3IffgzVDufb5BNo2uEX+3RW08vrQ8rzMIvw
 S5bNmPGVj8auYTfhryGbQ3qSbN1kXQYbNRA9UxCucOYcG7NPnQXcCSSO/38P3GTE
 3gTBYm2bJNC7RV+Dixa0EU1GDvKrVeYjpFENgBG2plHetC7Un8Vw==
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 44vw5agbvu-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:04:23 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 51IGkefG028542
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:04:22 GMT
Received: from nam12-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam12lp2043.outbound.protection.outlook.com [104.47.66.43])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 44thc95y8f-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:04:22 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BDj99py1Fj8u4/1nq66HvuvmE97GMxT8zEL16U64OfMaoygptWIzDY2TkDcr5U/6jIaLqGA38bke4zF9ngm8g4fh0CMXNE/dZ1rsEXSoRT8x4sgrWhtiHTwrSfSyYCI+m7eLwOdTXJ3Uq2wpy87WVWPLib/qxb+Et9ZxsGy1HTCeZzibmJCH8xUMUm09SUw8nUu4wlRnq8JGve4zyJhJNWfm55388ZvIp0esqwB+0o823nathDi6GwDVVuBVE/bkBz3lliIZdCtV9RPBqIjYDKxbMwJye0+cNICITs7klbeTwQ4cMVdOZWsjzP9nLvj43K0jV+eDNj0YLcTfLzaPPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=X/V/9msFgyBpNzMLR80Zv3Uljko023icN4oMEw3oEg0=;
 b=OFHW1VnHRfHYOAITqFR+fuq7MlpwJW0yNvcyvSCJ+A6CUS9Y+yc3iKOYCy6fDqbXH0R4L6Dc2voKq+Yc0+OcWOQmAYxkZ8tGMQyAPExTzjI84LL2xNOgT2p0hpYyVbU5L4zier09u43ett5FK84zKAq4/yXzG/TdP7/pAj2O92k9l/cGMalGB0A98yHCrppUS3jl8lcgf/ZENL0RQEhZiOo3c+7zUpvMKSlHbswqyc2qj/s21VHuQ25Nc5a4CMVqj1lAQ84tuiR/0eHrAE/KOOREq2fgDullqJcYnrSU9IrREKz1nxzQY+brhfJ/2eC04fvZxhhj6dzxZj1y7IcKbg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=X/V/9msFgyBpNzMLR80Zv3Uljko023icN4oMEw3oEg0=;
 b=k6Hl7n4W/cWe4XugWWkhjrUYMcz0WKyJZy/XQ01lYYVwOvVYAhQVcQSnti9UYgx67wkDYN3bw/iG6oihqRLCA7TeVPmCpXQWIyj1o8s4HJsVMEX2Ac9jkbmVcDmkf8yu2X38tXVFyh+60ArAIl5rYCVjNxc+WWJMkFGny/b8CZ4=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by PH0PR10MB5845.namprd10.prod.outlook.com (2603:10b6:510:14b::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8445.16; Tue, 18 Feb
 2025 18:04:18 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8445.019; Tue, 18 Feb 2025
 18:04:18 +0000
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 53/73] disk/ieee1275/ofdisk: Call
 grub_ieee1275_close() when grub_malloc() fails
Date: Tue, 18 Feb 2025 19:00:59 +0100
Message-Id: <20250218180119.16617-53-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
X-ClientProxiedBy: WA0P291CA0019.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1::21) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|PH0PR10MB5845:EE_
X-MS-Office365-Filtering-Correlation-Id: f48bf4ac-da41-4364-8b2d-08dd5046a9a1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?CwO83hFeRyqrR1H8M++5QdYaBf4KMFcnwdgNvt95VO87yeR5aQuy8A2q86qq?=
 =?us-ascii?Q?cQ0X4s1K2JifvEdeiJWuLXsJf/KRKpkorvRHD6jDHHkS6Mp/5KcVTLt+HM4W?=
 =?us-ascii?Q?SZDOJjnqzjllHrud2d8lrq057rn8P7Uz49EEqGFAnchDiAg6IOEhSrJCZOqx?=
 =?us-ascii?Q?DlIE+P55Sopo41H4JqRssr3QEWJqu5kmzx6i9dL4tT8ipGjPUY9FRJSlsYti?=
 =?us-ascii?Q?+DME1i8IFwRDf/1DGw8CrXbt5DVHB6Ucni9e2Bz3+l/2jEjNJPvg/sc2n2X9?=
 =?us-ascii?Q?K9uMMeTQGVg99SwXA1PXWIKjN0kRBwWT2NbCWGSv85dy5Tpl1eJ5p7tRb/1a?=
 =?us-ascii?Q?aBHrdBhbNRykFxv6QJZfSNet3Ic6sQRdq38IUjkrpVZNVzALkRu0rfKjGE3Q?=
 =?us-ascii?Q?HkaZkEal3jKboBxzKeofwMYRbDCWYA1965Aw63yCG5/PhQL7KnfM8Bzorpsc?=
 =?us-ascii?Q?COwdWH+5cQCZ1g5mNLjkZHzM7D6EKLbRUiWK7vYj4D7gn/8ZsMes+OXUGMTL?=
 =?us-ascii?Q?xYAjalNUtoSRrIGmWszftRMs8S0zYefmoUTOD5eezzZmCTPe8pJSExMerk9d?=
 =?us-ascii?Q?Qtf2+VacpniqqL8c7lj4xdFJC/Ec9aq5Vbdfyu/R+M2SseDdvDDSVp9xIjMQ?=
 =?us-ascii?Q?Rs0qJWQCTFiyrJyTKLBtJznkKo8Uf4fasm0YRi66Ki7t5cT6HK6Dul261tkf?=
 =?us-ascii?Q?irPKtAWtTNw4THNGlGuvZX3Hk//4Eg8Ljaw9D526OYkY0vCALOHAQB5r6whO?=
 =?us-ascii?Q?PFDtpzTeXS1PPzb6mBRDNveOb5c/EiHu6dI2HPQPf5k6FNNXvvzlDIla/aJ0?=
 =?us-ascii?Q?D7suylLmcA918F6CHbhIVYBCKVfSD9oeRY++uBsDPetio00lg4v6gQEj5/vt?=
 =?us-ascii?Q?cd3cG6HWFGptd4mhKL5DEVSK2xUfLw6+fLe8cRi5hVQIq1QOks0tBEFleDyf?=
 =?us-ascii?Q?2/Z/RPYUhHRUv+jlM0J/2IR9kuqyxOtkZePJUnuKABGZegFhluMuOIXEQrfL?=
 =?us-ascii?Q?QdvfNKHtv85J5kJhcPcpzGxvMUG6AHPKqAkbiNlPBFsJYE3vNxfJt+f26KkP?=
 =?us-ascii?Q?0fNEFq+co829cT0waKc5pf4oqQyDUkhbq5OmBKgyz7e1HhUIh/uAd79L/P8o?=
 =?us-ascii?Q?qJ+TnqIh5zJqF0ebq4J7qHDRK+QZdPdrI05k0R6yjTOEQGlUQJOZD/nsuemH?=
 =?us-ascii?Q?j+w86xfZtEi1ZQ6tS+WI4Ea+SiZ/cFsHJSNIjzvo8pUY6aBGj15zzelccMpo?=
 =?us-ascii?Q?oZB2n22Ba1j0VVCs81s8kibJfsP4qBFf2WZDkzJrXVBadzTg8+bpN6oZUoVa?=
 =?us-ascii?Q?8h0DC79AR+uOh/HMBus8Yhcf7epTCcfW0uLDJK3FvUYAlwTbMjIj2WBZtOal?=
 =?us-ascii?Q?X64Qk2XGyXWrpMzpNtZEV1DQxXhk?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?TzmHMG4TOuwWfNREhRiLXXij28cj7zzWvjSA+N6A0r7l2Ic1dDLdqsxzi7ab?=
 =?us-ascii?Q?VnlyLgy42NNVXMr4fO1rbqZm5XRr5shgEjrbqXjgxHT8cBxBr/hmrSP/vyYc?=
 =?us-ascii?Q?goLeyZy3BU27hXbSrACxgFJDpSenWPLAoXl8DKnDvcId724hqCwWEj+o2Vu3?=
 =?us-ascii?Q?YiJjJfPf6O4bnjlpl1FYABjO8fWqThBehUmAxuMy6mtkn5AzwTTJGhoLmE+4?=
 =?us-ascii?Q?ygVuk71oqTgcnSuOwWzutUthR+2qPMEITf/sUmKYOUOU3aB+iiZyfLQn7CXO?=
 =?us-ascii?Q?UEE2ZY+NF3V+/g+hYDPOrPMs0MVGWaoSlqVYm2jcduCvYKps3cDrx9sq4Tq3?=
 =?us-ascii?Q?N232WScG3D5BOsoe4hWqnq1G+1sGK28yx9ET3wc9Yi0AbxhfyzVCcZuiULVK?=
 =?us-ascii?Q?dzRJN4aa7nyeNUnWcrDVz/RFTSJb7Wl+fshArU2p+5qH139j/Jiogkbh4xl+?=
 =?us-ascii?Q?GltpG9LEW1AbmyNTIxgdwX8HWI6tNFl4uvtglinV+yTeB1hI1lHnc89Dyl8g?=
 =?us-ascii?Q?rmfHn6DuhImXOYCBEk48joaVbmRXyQEMC1kVwFBp2TkALZA/QZffKD5XLgGW?=
 =?us-ascii?Q?v+j/Iq8uJLBxlWTbVZuvLLOYaH3JUQmjQgc6iZsE2HPA8LllmbGV+5HCHWH+?=
 =?us-ascii?Q?lzkRHozClRkr5yNrvqiJm3d1X97/KPoWmSnWMzQJqOK2Fe3xzq+mH7dSSNa9?=
 =?us-ascii?Q?OCP47WTjAWEnThc8MpVi7qRbHSLXTfKJMWV1AUtoLmAkXZd5RBPFseZC3xdf?=
 =?us-ascii?Q?0JxG+j0utzupw3mUxxlb4+6uS/Wc+hqoAf8YTl5toXSzxrPav+hMA9bpGC3y?=
 =?us-ascii?Q?We69tDAzSk23Pht3/luaLkBbcRXHYl538yVvqrUibE7+RbiRUlyh+ZwvDkIP?=
 =?us-ascii?Q?mOzlEsvh2zeT6ntgI3IAV45hPN8VQ+ZKdtnJO+ZUJk4b19LFZfuYvDxOr2GS?=
 =?us-ascii?Q?0uvYKAwzuDmkEnYuxziZDLa3r8cY+VemH5957TwCiTYVr3SJa25HLC5H4cJq?=
 =?us-ascii?Q?KFiroUsWS5A62WjMGSK4qkwlSSkJQ7KlQw4PIObYhsflyHvV1n+dFRZJfa+I?=
 =?us-ascii?Q?vjO/CPOnKcz+/bM8iz5///z7QgGaOBm6lMffpJUmKxfCLNNCLUC8o3zA4AYH?=
 =?us-ascii?Q?+bjOSp5XAT9m/Pl7HNfTRUq5QCgm7k8whiu3dLhX2MqCSLFUSKxcAxgV086F?=
 =?us-ascii?Q?E22q4YsHFBZE/MixHlRciB7o/ADiwDiwP3pSlWDFh3Yb3oFmmXXxpQY0u83/?=
 =?us-ascii?Q?4czU+NkMOi0gzlGlUm9a0pSWHtCYPdFfIjynECqT+msbOUX6mnjA4sxYIcBP?=
 =?us-ascii?Q?gH4B4KvWpx+TlNk0dJSc17ANtrEfkNp62sShvpJIko2/MZdyIA7QDP19jo3v?=
 =?us-ascii?Q?XgZ6JWBbGJ+BeR7E4BITtKaE49qkslTC47MHqdyAjVl9XoJ48RT97EBmJ61E?=
 =?us-ascii?Q?YnLzXa1Dslm5ogHpK51pYbU3kZU4OYT5oaunCcxkp1RliycyLVnOS7HcCU9t?=
 =?us-ascii?Q?DFGjMVTx1Ujw/MSTIy/8us2eAarDUnl8t+xJkiMro8ONNHxMxtzrPaJ+EMZe?=
 =?us-ascii?Q?7fgO7pCE309sokF/0KAskAeIYUosQMNlgJYhJAAT1gKLI6Wz9cOHEzbf7/ox?=
 =?us-ascii?Q?gQ=3D=3D?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: rqdZeFSCmrjwqET2F4LXMq11PAlVhd0wYDIeWjbmXebk2S8KDNqtYEVEwYaOBgWin702CrwCcNfpskZCoN2Ckduny6Z2voDyaIvvfxwI6uC4PBjbQq+2WOur7ZH4g/X3QwaeYcBg60U+dHejE5KDZYfBerlpb1P5yvUD71FKddVVK7YxXuhbcHbDZOGchDouljANwzOsDe+rdP4s/zvCP5blnmqdCs4VsQ4W6aesWO4a4EgK8cuslDysHI9R/Kb/wJ+39z38N/nDA2BxnrFeve/vqk4LpGrS8l3bf2beGzAqzWog6iyd29CAtbYNHoPwVewxLnDte0JS5URBYHvYGI7C+ysf2VW8dvJL0BrhoqNX2+COF57Wf+/2KRH4R2grKo0GL6jt6bALIcYJGNDu2bmrEMQVaTYxkTuCUJAxsRHIbwsHAXx0CJW9H63uAZhvgfb6y+fEiIpNC9kkAd+z5TYzTqeGw3WVDWeZPb35FCdnSbpTK9F8JTSBnD3Pl2G+zKSEsvjzM4nVuSld83JzC7Q5OarCf+pHF7HqWoxwP2rFhcpa+1pHLbOtpIFcQiSd+1KajIIRm66dLwm8b2LQ6qHvWMdimv5UBp/h4GqeSOo=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f48bf4ac-da41-4364-8b2d-08dd5046a9a1
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Feb 2025 18:04:18.1132 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1/j15cMvqysaUlD6APWRsgpbAFj9UvHmgxbYQAcYu8EbK2YAf1y6dFQV8cumQR4aCNeQAypHx7MFvLNTAguSjQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR10MB5845
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-18_08,2025-02-18_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 mlxlogscore=999
 suspectscore=0 phishscore=0 mlxscore=0 bulkscore=0 malwarescore=0
 adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2501170000 definitions=main-2502180127
X-Proofpoint-ORIG-GUID: 6EO1krEuStqXA4q0QfBChVih1JjKU5Zj
X-Proofpoint-GUID: 6EO1krEuStqXA4q0QfBChVih1JjKU5Zj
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

RnJvbTogQWxlYyBCcm93biA8YWxlYy5yLmJyb3duQG9yYWNsZS5jb20+CgpJbiB0aGUgZGV2X2l0
ZXJhdGUoKSBmdW5jdGlvbiBhIGhhbmRsZSBpcyBvcGVuZWQgYnV0IGlzbid0IGNsb3NlZCB3aGVu
CmdydWJfbWFsbG9jKCkgcmV0dXJucyBOVUxMLiBXZSBzaG91bGQgZml4IHRoaXMgYnkgY2xvc2lu
ZyBpdCBvbiBlcnJvci4KClNpZ25lZC1vZmYtYnk6IEFsZWMgQnJvd24gPGFsZWMuci5icm93bkBv
cmFjbGUuY29tPgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xl
LmNvbT4KLS0tCiBncnViLWNvcmUvZGlzay9pZWVlMTI3NS9vZmRpc2suYyB8IDUgKysrKy0KIDEg
ZmlsZSBjaGFuZ2VkLCA0IGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkKCmRpZmYgLS1naXQg
YS9ncnViLWNvcmUvZGlzay9pZWVlMTI3NS9vZmRpc2suYyBiL2dydWItY29yZS9kaXNrL2llZWUx
Mjc1L29mZGlzay5jCmluZGV4IDRjNWI4OWNiYy4uZGJjMGYxYWJhIDEwMDY0NAotLS0gYS9ncnVi
LWNvcmUvZGlzay9pZWVlMTI3NS9vZmRpc2suYworKysgYi9ncnViLWNvcmUvZGlzay9pZWVlMTI3
NS9vZmRpc2suYwpAQCAtMjY3LDcgKzI2NywxMCBAQCBkZXZfaXRlcmF0ZSAoY29uc3Qgc3RydWN0
IGdydWJfaWVlZTEyNzVfZGV2YWxpYXMgKmFsaWFzKQogCiAgICAgICBidWYgPSBncnViX21hbGxv
YyAoc3opOwogICAgICAgaWYgKCFidWYpCi0JcmV0dXJuOworCXsKKwkgIGdydWJfaWVlZTEyNzVf
Y2xvc2UgKGloYW5kbGUpOworCSAgcmV0dXJuOworCX0KICAgICAgIGJ1ZnB0ciA9IGdydWJfc3Rw
Y3B5IChidWYsIGFsaWFzLT5wYXRoKTsKIAogICAgICAgZm9yIChpID0gMDsgaSA8IGFyZ3MubmVu
dHJpZXM7IGkrKykKLS0gCjIuMTEuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9y
ZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
