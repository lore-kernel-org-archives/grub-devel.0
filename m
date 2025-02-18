Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9DDC0C021AF
	for <grub-devel@archiver.kernel.org>; Tue, 18 Feb 2025 18:06:08 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tkRyI-0003k8-Uc; Tue, 18 Feb 2025 13:05:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRy4-0002zo-Hy
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:05:14 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRy2-0005lx-MZ
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:05:12 -0500
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51IGMXuH010320
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:05:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=kE0G/3PTC0qi3Qz0kr
 YnVoSNHeCwjLVY/AmXhjZe5Y8=; b=HAwDJ5Ql7feMAwspwCbCrwfnarQ81GUPsz
 /xxTdprlNn2NFVsnfXDaE7tKb5nDzzYJlofh8AXR/2GsWw60s1Ndwf7+kUmktW1W
 m8acehU81bzBqbByZXDlWPgUrhcO7XHeTGSzGsAUAh/os4tCYALBgtZ49+TlPZ0M
 pT+Zraj/IU/dDutV+1HRw3Ye+FOAqxIPCzQCRSS2wHS6eCafdcteQuGp6Fri2lJE
 5f55Xuo0zPMidPtSWcBYBffr0h17bx0XKXI9DMIMIS8BJxoQOj0M0ztwwddqPoOs
 fRENXUflC1CnRp/fkbi5tERAQf1C7gRYnQuJlw91oxA3Cubmh79g==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 44tjhsf7mb-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:05:09 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 51IHBYhV037825
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:05:08 GMT
Received: from nam10-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam10lp2041.outbound.protection.outlook.com [104.47.58.41])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 44thc9cdwj-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:05:08 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jwReL/L3WiVsEDowFhBbOrRZUL8BQVrTy6eOGorCPJnZziXwBYv2tQUHpQ4S1S3W7KjfuuawZUjfjC0hzQXCN1vY8dHWamUrTOUoAWI9rI6OmjbWco5AbBLqH3ThaWSdY2nJrgBNFzkKCO+zpJDKbktvyx6xhdw8OXsXyW9PM1MJcAKsxE6mvntL/Hw4YrN48OtByC8dItuITMnRo6G0s/M/Fpr8ykRR3PuVYX4UOI8thYo19MxuZ5Dabom5M18GoBlf/H5P4jGcj9BhwRcL17Tve7A6W9D/2eXUtdEiygzEo2qrFSSl3IQzDkmXQ7cBEPMG8MX/OAR40qDJCiHqvg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kE0G/3PTC0qi3Qz0krYnVoSNHeCwjLVY/AmXhjZe5Y8=;
 b=TgJLNqhaZlQ8/+P//ufPoveGJRGDZOEiJlAYlJFKLujopqpY125SSqKIuOuzYW8IMRYQlekr2u9KXpYTKHF12yESCaQuy0mSX84wMEMBKrZ7FItTuLOILU2I4qF2bMgSj3Vy6HoQlfHRhkqj0veaQlked5LVySvZ74h238wo9tsTyc0+b2kzflOaTTdBuud/Ztfpm2KddveUQSS668oMWiC1fqowLp7NHEG7ePqxYjkyoxu5MMDhNrv/9AYO0GkPFenGKQFK1ZtMpNkdiReAtPKHdlDOyshfAwM+2ZVDXPwlbPIHRy2BsXfs9cmSs3ov+BQAvWv18nAfpn6vMv2MhQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kE0G/3PTC0qi3Qz0krYnVoSNHeCwjLVY/AmXhjZe5Y8=;
 b=dq4lL+tC4l5nynwGWurIFJt+DLRwc7ogx752SDVfiKoPfY3WvAMpfUNoRJOjVcP/9srGN+ojogjr7kSi9+hhYhDABAxOhfrRhEO12s4quIft5i3eQnA8bPhJXZMa9VLpmMLe5Ged0PKxHy7L01paQFXyV5ZNFc2lgf5aG+A8MD8=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by CY5PR10MB6094.namprd10.prod.outlook.com (2603:10b6:930:39::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8445.18; Tue, 18 Feb
 2025 18:05:03 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8445.019; Tue, 18 Feb 2025
 18:05:03 +0000
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 67/73] misc: Ensure consistent overflow error messages
Date: Tue, 18 Feb 2025 19:01:13 +0100
Message-Id: <20250218180119.16617-67-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
X-ClientProxiedBy: WA2P291CA0007.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1e::10) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|CY5PR10MB6094:EE_
X-MS-Office365-Filtering-Correlation-Id: cda305d5-e72e-44cf-48d6-08dd5046c49f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|376014|1800799024;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?KDovzn9FK5CTsyDdwzeLlsDzfMmaz0UuWl7vW/28EhVvU+AsTdYqnZsF2ImU?=
 =?us-ascii?Q?vXE8VAoS9Vzhv+fyrn2eF8yDribgUjTqiIHiL8captboZc2JjJcd2VeK3CcE?=
 =?us-ascii?Q?DotGmH7A9P6DqCKmybY+zFbspZBtBaCno5W9unkbHDTyN0Q6VU2a0lFWrxaR?=
 =?us-ascii?Q?NclmNcgLzANjrPlIwtnaT0fn5O/+1jKShywiP/f/hI7vok0H65rSMkh+JIs1?=
 =?us-ascii?Q?OL5Yv7e5ezeMCAxwcG6wAXzKH7SBP7vCwR0grRCobBNQr623SQrkUFKpgj8E?=
 =?us-ascii?Q?VHMKwTDRXSfUarExzTORieLqTzdwAxGFkhWT9fPpn1dyMpU/u8BQAZrCkayT?=
 =?us-ascii?Q?6XzFOPRhLoNU7nZeI+BXYq050j90P6LdWsnj5TKczPAfr0KDO9lisMVdxP5p?=
 =?us-ascii?Q?XMswbvurORLTb8U5pIgqZu+FHreQ62JHqT6ckpIgaXvi2K962wjNHW0svDut?=
 =?us-ascii?Q?wC7Vi+g/wLvqgcw/cZJis175dQeRg5j0IGdYq2uHrQTz4vDPTE+fksP/GC6Z?=
 =?us-ascii?Q?Otv/IzBAZdjdAP02ySBuUNsPC1mpX6/kJirL9gxdIOSwCYqeRYydbD1zBmFM?=
 =?us-ascii?Q?oIs+o7qRuAzeVoOu9u/Ql27/l3GMnd1A8/UC4yH30SIITF0LBT/6kHNcDEXI?=
 =?us-ascii?Q?46gT9vNM0BJw6Pqfw6bc8d0WWEoL1S4hT3tGSOU/4pGghcr/Jf7Mvnnxjh9B?=
 =?us-ascii?Q?4I2om9GBNDjeVsL6OE64GPz7tMk55/YCW5XPPISmm5H4f76IzJrM0HujQh92?=
 =?us-ascii?Q?/N2zkPK3VjkCq3Ak3l7sfUVACbEbzboHyMUUywk6wvLY7DzOCkRFjuNv7g9c?=
 =?us-ascii?Q?TYFoGpg/Q2eEPn8ZLwqTNi3KXKfayo0VRxjktiTdO0Q6zYNyKMT8Au+UhlT2?=
 =?us-ascii?Q?l84ddJaMOuX4qTDV3ROJaQYFzZrVZgjoKKHzLZuCoLq3fIkAviOeE/Ug+CaH?=
 =?us-ascii?Q?9vpy/Cblu8UTtnWyHFvS1QBy6fUT6cyZbNlmGKCG/y3QfcPpIeFUVlwXR6WZ?=
 =?us-ascii?Q?vThQ8rCLYQ4b8dkhdhggyLYp4/i8rUyJibDVz190UH6WQ/Es0tbguk7sY7ji?=
 =?us-ascii?Q?dnx7eGTqgeY3w4uY+jwkRaFQf5INsWqteR3+ZfUiF5PNcW2sxfRdwxCBPmeV?=
 =?us-ascii?Q?//fLsYnnxxa3eMg/545waB7OuRMBfEtmqWPuz+uSxcNZalB5YndgY0rQo3lE?=
 =?us-ascii?Q?oiOSSup0VUvC0UJm/VCy3By1I8r0ZWzeKmHJPmhaWF7RZBDO9QhCw26qqGMj?=
 =?us-ascii?Q?hoG2VmYkECyjtap5QvBeEjwly382RWMFXzP8NqBreRg7VByeTQxBjvaDbdJo?=
 =?us-ascii?Q?ClIBXXNrRsKOU6MVDZvP5fPJExy4E+mAX2FYoAKxDe8HkLo8wfQJPe2vbsKj?=
 =?us-ascii?Q?uCMF3XqsAbJ3ZxpwHHcgmXj2qPS/?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?GDqVu1k6OyRXlBSiIUPmZS1U2H1tjTyhQQ5eftj1FXYrrbIGYuEedRXiK42i?=
 =?us-ascii?Q?foOh7/M+2k5cqmcqCCng+6NJxxKRCJy+6sAAOdZDIwpq1iZGLGIfQcJ5pPix?=
 =?us-ascii?Q?tAfpuPVkOskfxjxq6Bw6rhPaWdqR/pf20wD5iJ4cfsFYmJr/c6DUybn3zYSb?=
 =?us-ascii?Q?NEvb8V3MjqUxy0gRh9Z2aXByEnI09Ihw2hzCdbEtllEvR+SzbMlbgvIBsX87?=
 =?us-ascii?Q?7cEMrGrS1P3EZqv6k3dH6+5udIaol4Gesiv3uK/PCu/kazOhveBo9L8LD++1?=
 =?us-ascii?Q?SqK3ES+GYbd3GfNqowvV8Xxtd7EQmreLyuUJ1lzQxiaz/ivJlGnJTAIdxlDZ?=
 =?us-ascii?Q?+TOUOMaq/Ait3V1Y3DHJ1JbhOOi297DCxz87fHTyOyyBkRciSFHRZwK/rwI+?=
 =?us-ascii?Q?6ay2BJeQr3r7wng7m/E3GvVic2sEcqHO1a7IcQHiWQ2mT2WHC60+MfCfqDue?=
 =?us-ascii?Q?96hcfsQ97VFY4Auw2O6r7Vi/jGkkP7rQfGeVm11b8w3y6xxfHuWZtC8Z9bqT?=
 =?us-ascii?Q?u8jzLwx3DM/IZCCn6vOIyF51PdCfeMcrjyAjeDcJkpKoKPkVZ3ILLfxifuw2?=
 =?us-ascii?Q?1uPaiSbDsUjhvDY+k8eib3IS79yuTvVuPcTFXIxzYj8Ayw6bBEB9z/yCHh9y?=
 =?us-ascii?Q?kQlBLG1avZs7mOn5eo7fQcW7U0WCDtOxJGbaSFbjKSQ1Dz/aEYRZZ4tDto17?=
 =?us-ascii?Q?pfij2XSge3PdEHcXkX8grUCLr8grrmSLCnCkh7YKyvu1DIVtX92DcglDlJEb?=
 =?us-ascii?Q?C8fKBCrkOFafTfNutQ5y57Fj+E27PmNYhDbUTmbnT9/2fZ4Qrm2AWZQzDjEl?=
 =?us-ascii?Q?pRdbc1EQxy0cUJvv+woV00s4k3gwwUh1bluJ95JJbbiOZHC41/85JbPWP4GD?=
 =?us-ascii?Q?i2vg3qDfC1iBWju4LHmqjMiZuO++KH/KFwX7TV5Ks/go0UlTPOvDXapJUxSk?=
 =?us-ascii?Q?zs+IE6ipVlW/VuPzLlGbgeTV+QsmyBbHNAr4OvSVqROMwdP/jZ1EJxQSrvUE?=
 =?us-ascii?Q?cdvTtK6KsW20MVe9+8Cd90t0YSrzdJ83+XSDe7nf1e4vHUFhbDhSmpewBOqK?=
 =?us-ascii?Q?B0QR2zgsLKeH/UuBZAUZyoOpDsxYDX4wy5/x389mlQ80XgGOE9AFvwxWNhGx?=
 =?us-ascii?Q?vd3qCoocpoYCwpPMU0FrVUIZuhhTUbuFL9AP6ar8XC82WZdlPXC2hKF3QNu0?=
 =?us-ascii?Q?8MK4jEUoZsNzMFYV7a4VwULhgIcZ2FUha+ljOoeFzTiBy7hUeIJuWFP+vFo+?=
 =?us-ascii?Q?471fBG2uR/fQFdOmTx5R5vlBa/JWsEnJez5+0GU19/Z1AFj+UVCeatvggaVq?=
 =?us-ascii?Q?u530jgiAHCuR2ldZucG2xqEIaqPtzt/jPbYkcG81hKiTpsPovTRbumQ3LYTQ?=
 =?us-ascii?Q?s3YCwQAq76LKhxsJguRLWHaVq4JhWuBvs2982rcxW7L7HzjZAutc8dkl9EA1?=
 =?us-ascii?Q?92seJf+EjSXkRCNnWx2yU86iCPOREkQ1yZj6L1+sIFamrYd3Uj32fLc0M7YJ?=
 =?us-ascii?Q?FQoBwszcNYKjuFWZx0rYPmsajyGyshm2eNotyUvIvy99tnBu49n8DPE/E9Vx?=
 =?us-ascii?Q?ngs0ISuigrlUIsmUqF1G+PdPps07t+dFF7KvdT0yQqTNTEc9/9CZN15UaiVX?=
 =?us-ascii?Q?1Q=3D=3D?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: 9jM1tx67JwkRSmjPXfVHi6jNB9yRA3DPHChcD4o1AMpR1aBPaZB1MayVrYMAeJ3w1Oe8mE+Qb4u3ZWC7ojbSPFnf+/GNPAKRJwsostxHwFUhCmg/PbF6DWSrmTncHs4BqRV9hxh6UsrIT2VzshtA2Oj+abE46m5/AJaA4glUvGKw8N/E7h+xlYQn8dwR1+4vHiyfQjfpTJzBX3pse5lyL9GSi3+Z2Zua8XJz1Be9Daz4uWXqA51PLBoInsGKGocu3RliWh1oH0m4ZmtkEZq62D+9dn+Fb5jynqbVGd7cgAJsHgN+Fp5Ugk/rPbwoxbYM/VDaXtjBrh6pcgnDk1iMhRJBzSpO3lPonx/m3LRX6SDoQ9Ddxrcx5QQ9Up12p7hEaOxyGfgKa1tHP/frQ9Oaa5A/SZt75kkATPD4Tnfcfq46Fl1Rc7S4FMO9XBBe2OZX0RhVpLzsNvcEoTA93gyoN1nHC9vSQ0kWuoUUEOeRcB/gD9lAyl4igD8dcpKksdvw+RM2UMWqR9emKiBQCCWo79xAEHZxkcVSFV2s26THPzXAXr/dWR51NQAiqfwdyq2678O1kKewFKMdrrcoclfJt/upTiGzDK+MfoluMSJP5Bk=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cda305d5-e72e-44cf-48d6-08dd5046c49f
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Feb 2025 18:05:03.3989 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0EvU/BU2/PwDgRgQeVyDnVxyL0xsKpOshee6JDCmyb7Jx2O5eVRIJJ4EuXpp7FxiUP4nwwRPeOos0iCs24WXOQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR10MB6094
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-18_08,2025-02-18_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 mlxscore=0 adultscore=0
 spamscore=0 mlxlogscore=999 phishscore=0 suspectscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2501170000
 definitions=main-2502180127
X-Proofpoint-GUID: 7r2ZOLKtVmmFUXxt9NF8ypEBZWRDA6jA
X-Proofpoint-ORIG-GUID: 7r2ZOLKtVmmFUXxt9NF8ypEBZWRDA6jA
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

RnJvbTogTGlkb25nIENoZW4gPGxpZG9uZy5jaGVuQG9yYWNsZS5jb20+CgpVcGRhdGUgdGhlIG92
ZXJmbG93IGVycm9yIG1lc3NhZ2VzIHRvIG1ha2UgdGhlbSBjb25zaXN0ZW50CmFjcm9zcyB0aGUg
R1JVQiBjb2RlLgoKU2lnbmVkLW9mZi1ieTogTGlkb25nIENoZW4gPGxpZG9uZy5jaGVuQG9yYWNs
ZS5jb20+ClJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29t
PgotLS0KIGdydWItY29yZS9mcy9udGZzLmMgICAgICAgICAgIHwgMiArLQogZ3J1Yi1jb3JlL2Zz
L250ZnNjb21wLmMgICAgICAgfCAyICstCiBncnViLWNvcmUvdmlkZW8vcmVhZGVycy9wbmcuYyB8
IDIgKy0KIDMgZmlsZXMgY2hhbmdlZCwgMyBpbnNlcnRpb25zKCspLCAzIGRlbGV0aW9ucygtKQoK
ZGlmZiAtLWdpdCBhL2dydWItY29yZS9mcy9udGZzLmMgYi9ncnViLWNvcmUvZnMvbnRmcy5jCmlu
ZGV4IGUwMDM0OWIxZC4uOTYwODMzYTM0IDEwMDY0NAotLS0gYS9ncnViLWNvcmUvZnMvbnRmcy5j
CisrKyBiL2dydWItY29yZS9mcy9udGZzLmMKQEAgLTU3NCw3ICs1NzQsNyBAQCByZXRyeToKIAkg
ICAgICBnb3RvIHJldHJ5OwogCSAgICB9CiAJfQotICAgICAgcmV0dXJuIGdydWJfZXJyb3IgKEdS
VUJfRVJSX0JBRF9GUywgInJ1biBsaXN0IG92ZXJmbG93biIpOworICAgICAgcmV0dXJuIGdydWJf
ZXJyb3IgKEdSVUJfRVJSX0JBRF9GUywgInJ1biBsaXN0IG92ZXJmbG93Iik7CiAgICAgfQogICBj
dHgtPmN1cnJfdmNuID0gY3R4LT5uZXh0X3ZjbjsKICAgY3R4LT5uZXh0X3ZjbiArPSByZWFkX3J1
bl9kYXRhIChydW4sIGMxLCAwKTsJLyogbGVuZ3RoIG9mIGN1cnJlbnQgVkNOICovCmRpZmYgLS1n
aXQgYS9ncnViLWNvcmUvZnMvbnRmc2NvbXAuYyBiL2dydWItY29yZS9mcy9udGZzY29tcC5jCmlu
ZGV4IGYxNjhhMzE4ZS4uYjY4YmY1ZTQwIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvZnMvbnRmc2Nv
bXAuYworKysgYi9ncnViLWNvcmUvZnMvbnRmc2NvbXAuYwpAQCAtMzAsNyArMzAsNyBAQCBzdGF0
aWMgZ3J1Yl9lcnJfdAogZGVjb21wX25leHR2Y24gKHN0cnVjdCBncnViX250ZnNfY29tcCAqY2Mp
CiB7CiAgIGlmIChjYy0+Y29tcF9oZWFkID49IGNjLT5jb21wX3RhaWwpCi0gICAgcmV0dXJuIGdy
dWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9GUywgImNvbXByZXNzaW9uIGJsb2NrIG92ZXJmbG93biIp
OworICAgIHJldHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9CQURfRlMsICJjb21wcmVzc2lvbiBi
bG9jayBvdmVyZmxvdyIpOwogICBpZiAoZ3J1Yl9kaXNrX3JlYWQKICAgICAgIChjYy0+ZGlzaywK
ICAgICAgICAoY2MtPmNvbXBfdGFibGVbY2MtPmNvbXBfaGVhZF0ubmV4dF9sY24gLQpkaWZmIC0t
Z2l0IGEvZ3J1Yi1jb3JlL3ZpZGVvL3JlYWRlcnMvcG5nLmMgYi9ncnViLWNvcmUvdmlkZW8vcmVh
ZGVycy9wbmcuYwppbmRleCAzMTYzZTk3YmYuLmFhNzUyNGI3ZCAxMDA2NDQKLS0tIGEvZ3J1Yi1j
b3JlL3ZpZGVvL3JlYWRlcnMvcG5nLmMKKysrIGIvZ3J1Yi1jb3JlL3ZpZGVvL3JlYWRlcnMvcG5n
LmMKQEAgLTYyNiw3ICs2MjYsNyBAQCBzdGF0aWMgZ3J1Yl9lcnJfdAogZ3J1Yl9wbmdfb3V0cHV0
X2J5dGUgKHN0cnVjdCBncnViX3BuZ19kYXRhICpkYXRhLCBncnViX3VpbnQ4X3QgbikKIHsKICAg
aWYgKC0tZGF0YS0+cmF3X2J5dGVzIDwgMCkKLSAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9F
UlJfQkFEX0ZJTEVfVFlQRSwgImltYWdlIHNpemUgb3ZlcmZsb3duIik7CisgICAgcmV0dXJuIGdy
dWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9GSUxFX1RZUEUsICJpbWFnZSBzaXplIG92ZXJmbG93Iik7
CiAKICAgaWYgKGRhdGEtPmN1cl9jb2x1bW4gPT0gMCkKICAgICB7Ci0tIAoyLjExLjAKCgpfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1h
aWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxt
YW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
