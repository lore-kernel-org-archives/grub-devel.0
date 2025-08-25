Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9029DCA0EFA
	for <grub-devel@archiver.kernel.org>; Mon, 25 Aug 2025 14:38:02 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uqYJg-00064L-Gt; Mon, 25 Aug 2025 10:37:00 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uqYJN-00060r-FL
 for grub-devel@gnu.org; Mon, 25 Aug 2025 10:36:44 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uqYJD-0002IE-IJ
 for grub-devel@gnu.org; Mon, 25 Aug 2025 10:36:39 -0400
Received: from pps.filterd (m0333521.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 57PDvbZo004743;
 Mon, 25 Aug 2025 14:36:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2025-04-25; bh=JzlSCkEawxMMSLJdnP
 paGhhtxtC/ksUr4ht4PoWGcBI=; b=HjP8JNK2lA12ay0oa/OyUWnl0F8KQOU6Gp
 VOYlNiPkPzOl17PONcdmgyoeoCgHUOVmipAqJElTfq7si3n0Q8/3myFihodZJk7i
 xcFm9yFQM/ew7qt4ygUBSMss8G34RB+Z4Th/49UIkM5xPvqZLvNQdXjo5DYp1Z4w
 PfbU08hkQDCowF0BAN/QggHXjdBsh1oDEHEYj30e8im41P95G5wlCIJlqOjnVJ6P
 +yFuojuXbFk3Snugy0qQxLaayI2yJWuW01nNStrnhrc6kUq6sI9M9b0q1ckJbhfV
 zpQ+CGUjVCq7uihdY03zMD8gzsJxzFZ+JyFduFrFG+gmZMr5x47Q==
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 48q4jajcm6-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 25 Aug 2025 14:36:24 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 57PDpUrl027303; Mon, 25 Aug 2025 14:36:23 GMT
Received: from nam02-dm3-obe.outbound.protection.outlook.com
 (mail-dm3nam02on2082.outbound.protection.outlook.com [40.107.95.82])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 48q4388exy-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 25 Aug 2025 14:36:23 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UZ4iekNCYS5rMtbMgPxk8t6PS8b8dYO0JYnJeVrnoTUa3DU91DO61rwiVGLof3jP8tyuhv2P1kMdYoxs7g4gLtjhlCMJGEoBLTY4cRfUFRJ3TZcG6IxCinXEuTuUIfgU9bdq3anEcbETi5UnLItgEtkCM1y6Vfcx12DJ3HJQQg6t67EU4skYQBCmqxAiv2WykywzYyulmDCd6YYhLhmDjHmSa50jMZOgjmEuOt96+HNTY551HiIKqHt1ptWkmKAulJr+afV5mSqjlocigrTVzEZd63VWESvvJdjyE0QSoZxjFwpiyupuRyyn9HZmeg/deSQyXUtrfJCyqwWoBWeWlg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JzlSCkEawxMMSLJdnPpaGhhtxtC/ksUr4ht4PoWGcBI=;
 b=HL6+boTlbIwhLNl01yfixpNmKB78lLuCVQpxJSDXf7+4dWqtMQ4Vz5A+imwxShv7Vt1iR4i3cFe9kF0b2VtOkVGK7Xvq6MX9FFno8vu1o4HmUgGgU7evboXg31Ff298MkL6aZO5y6WKJpHKxTffvyix/Uvbtw/h34wDd+SSgx2G7f4ENOBJIrTE+y2m0DAAc1gHgS1tqdU86cIEJbI1gI3VWSrz0GxlCiT18AsIBi8fNek3wmwP2y6fm37sCAqT+9QxUNPBcNtcbvGKg6+C9fG5JqsAmRMa8PUQVvNbo0gWYLETnYxK/mjwV5wqz/uf7r3BFWMZ0YNOF4wK4jri79A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JzlSCkEawxMMSLJdnPpaGhhtxtC/ksUr4ht4PoWGcBI=;
 b=EwRUAWPSX6DTyPyWuqCO8+YlJxoayftLSsI4qdjeRYOMEE+hgXhE3DIASxY9j84o7HTMjqZYSa7Z80Y+PdN4gJoGRT7LMADrVdsdcHCl3my0tRDpYAFQPmM7KFFJFvQZmUEFtF8X0cw+AxjGZ5msfBv7sVuVRkHVqg+o10LgYTw=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by CY5PR10MB6237.namprd10.prod.outlook.com (2603:10b6:930:43::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9052.22; Mon, 25 Aug
 2025 14:36:20 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b%4]) with mapi id 15.20.9031.023; Mon, 25 Aug 2025
 14:36:20 +0000
Date: Mon, 25 Aug 2025 16:36:15 +0200
To: Andrew Hamilton <adhamilt@gmail.com>
Subject: Re: [PATCH 1/1] po: Update Translations to Build with Gettext 0.26
Message-ID: <aKx037OReLjczvkj@tomti.i.net-space.pl>
References: <20250823034317.1509-1-adhamilt@gmail.com>
 <20250823034317.1509-2-adhamilt@gmail.com>
Content-Disposition: inline
In-Reply-To: <20250823034317.1509-2-adhamilt@gmail.com>
X-ClientProxiedBy: WA2P291CA0026.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1f::22) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|CY5PR10MB6237:EE_
X-MS-Office365-Filtering-Correlation-Id: ab1833ff-db39-4fca-bec4-08dde3e4c1e8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|366016|1800799024|7053199007;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?HPD3ko3iQyPUoevTadeDwPLedXodxoHQlFAwSqLUPJe1scRcF/zk7WJnHTr+?=
 =?us-ascii?Q?XCeqQTTcII6FfMTgkD71vv2qzJ5hcGk3Zz3HsMSPA810u6/1GOkInh98qY4M?=
 =?us-ascii?Q?Yywx/tZk261ABVz2nguB6W9otLcP6XTx7NF+tEJORPpkakp6f83jF0P7Ii9l?=
 =?us-ascii?Q?qyTXHHn+oV4PRHOI3r8EKYVW8+l/Lmk5DAERN0s5GGv0CgoYrOBDPwo8Zqhg?=
 =?us-ascii?Q?/EHVDVFEcU/99JeOowacpQHS7BC2HZoXQfG5FnXZ7/JY3obFpD7mcbZhP/ru?=
 =?us-ascii?Q?2QkMCoahxIl+i9hjf8DWe99r6/56rYX3mtOFLIBzuV3xr3POEewWwWxVjc6W?=
 =?us-ascii?Q?Moj3YdbCLBuWk0RqKRR+wYpIz7EMVny6yHdsGZriBUpHvcSA2ry/uOfMWrnb?=
 =?us-ascii?Q?e+8kNirWHFkImCpLeOgbNmHIO5WNpxmocdCctfdFmc2xGslgjAA1fAe/1ztJ?=
 =?us-ascii?Q?x0gvLS5Nx1Vdi2EdlIpIAPQeN5tRVP7qu4YICASrMthslmiNgP+qgGLccT7p?=
 =?us-ascii?Q?v+ko2clF1fBeM+XZ7ngdtmLSouVGpbVnXqKrUmqJdm3SV/2ywqPbdiup274z?=
 =?us-ascii?Q?vG7H+0XJvH6Mv7irxfsaDzZsH2AH7l4erWDQ8Xq+9shOHH9cXVyVwaexNfEN?=
 =?us-ascii?Q?sVZjXiEIuokdnvCiWTbxhwwqzLu45Dp1fJLCFeCzurZdEk8LBI9hX2UHOAui?=
 =?us-ascii?Q?b1VtvlMayG9GmCJ8agh7U8REwYZGxyrCfJpSx2QjZGR1d8LGb1nF/4klxuPK?=
 =?us-ascii?Q?B1a4SfiCmfttrdSClzjEZpMaDJLYt5vi/KNxw+Tckl37i4K0Bssfp32KB0CX?=
 =?us-ascii?Q?PHOZKIHwRNlr/wf1wbTrrcryLDK/hCYy2OfHgNAQUdxLrLtNWLwEOaozxFmG?=
 =?us-ascii?Q?6RfT1lGj9cxVjFHR0gCA9sW6nGp4hVEC2AEFWEq6Iohlnu34ztB+leu1Y1Jo?=
 =?us-ascii?Q?lWpnyCW2AWDNb3Z+bmpxHQIkL3jaYfDonCuPh2HKiP74UeFmskQxoQL/DQdP?=
 =?us-ascii?Q?mA3KDTuJ0ThK1TE7X+JbQcsVeuzayVXt3LzOhpkbWE0D+fykGMZ1OTTwBbhf?=
 =?us-ascii?Q?PcG+K6RnulTa17bVz1yDQ0Gwufm7FOsI/1KxTNwIyt4c66ZyOKEC/SF0d5jt?=
 =?us-ascii?Q?3w48jbGYSV0pGRVfKHYr9wLmTHvuMAqaUISXGUH0+LWapRh5Asg4pGh99WKv?=
 =?us-ascii?Q?0Zj5E8USPsHNpiF/kD7EF/uLyYHmPTWSXdD9rnmnWDyV13sD1CxQDobnGORK?=
 =?us-ascii?Q?4ExoLmYaXWU4sNbpPlEGV9PkAOgumiH1tyi0d0NpkFInR40ZEV9hQ+LMmsRu?=
 =?us-ascii?Q?4G5Da5o7pF/6wqlYD5taBWFVi3fDrzT7qy/xFXcOWHl/3/Ti5T/rCSAcSZ/G?=
 =?us-ascii?Q?REtmji8Y4yVARroQMS+qL1YYxgVTX3Fffm3JQnywAhH04E7aS5tqfu+QXdi6?=
 =?us-ascii?Q?k8UPo0e6JgY=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(1800799024)(7053199007); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?wVXpr5BeuzLZg3bP4trM8CA68e4Ig7sBjGX0nFAitoLnMB+KngP+ftdVHgI8?=
 =?us-ascii?Q?JvpeAKpSPdl9xheylzXHbcr87K/rLE/7tRz2RyagJLa5J786/YYmuCQxF9ey?=
 =?us-ascii?Q?7fhDCrZTsARA4UFIOjJo22tNL3yB8Ga69iUiuAqgF1lCy0OlsEggK3S9AYfx?=
 =?us-ascii?Q?Wep/PUEQ71SPbgvYC2Gxb4ad9KHKSMLKSnxmT1EVLmngaViOtpLJ0BqzrWEZ?=
 =?us-ascii?Q?+zkWAYbzIxspFfOY7c6AYodcoXhJf5TeZ0PnC6I0uOWheWwffRUMpNzt34eT?=
 =?us-ascii?Q?Na5u9XjcPKPw6zG08OtDLOXpVPdTbNbJ4Ndf6tvFfQnUbVG7VDx4VZUd/Ka8?=
 =?us-ascii?Q?QJeA6ohKTYQjjgVifTXKJVOQK4mM+4tKvG1Y5NypVokM3ALi1P3StnNl0IwK?=
 =?us-ascii?Q?DxVKb2kjxHSN+xnlg4Cs2bNbDb9d46R+ipETdC4l6vG6oY4Zxll5gPBapneG?=
 =?us-ascii?Q?2eF6sIzW63Q7rby3o1AzU/NvelQUPNiM7jyZFtf28tYgiPigSWf3Fo1wg45h?=
 =?us-ascii?Q?CFiyGewY7vuKBxfVdJKZCqynym+DkxT5UIUJjzsXdfQJs9e96jOJVKtTVwY7?=
 =?us-ascii?Q?TRbFhsoOdk5NoSZPB7/8U4llquMsOWD/sTBiDaGgE+uhTOJ1MVTlHn4zi797?=
 =?us-ascii?Q?bNlV+/outYHnxSv3bZ/VRsbT7lVqoD/bpzlhdxKSvpo6UMyNCr77sLGzvfKI?=
 =?us-ascii?Q?RBvNMSYepvSKi+iC2EFB322wLIxBJagL4J+DwJH3R8Y3Ou4e7+e+C0MsVzUQ?=
 =?us-ascii?Q?ZRs0p3kQN3gXjJfFw3bDV9LeBIf1PD00xAvDxf8T/2b+7AKgKFfiNUCGieN4?=
 =?us-ascii?Q?22NWPDw7QZkxzVRWCN96BBVOreYKXcEb7tR6ZHrO1dwHrdXAw1fg7dogftOx?=
 =?us-ascii?Q?kUPJvwAdi9zsZbj5Z5M5f/J3Lhn+aoWOkxtjmfmTHHow9/Q/rLlW7/O8//v/?=
 =?us-ascii?Q?O14gZN77wqPPWVLvfDZ2VE4MRwsp4buS19RFxI0voADBADLeElab95TtDkau?=
 =?us-ascii?Q?HfBsDS4dOuEkeK6jUteklenfbQvIuQfXFFslzrAso/x2mHKjHEpkPutYdP3F?=
 =?us-ascii?Q?fvId2P+1PuQvSSBCG49T2QdlWCSNBvvKNZvJcPBkAvLC6ectF/xh4LEg5mFs?=
 =?us-ascii?Q?UeR4T1lvYRsFtnf0FpkCgzhX/jigEgGysqwBKjP5isAPokC/YsHTAr2tSRbs?=
 =?us-ascii?Q?7pE+bwjoJqZhU7tOizvdVoiEZ86zYqILkKmm5rskFIinSURHAKeF2J2cRz2O?=
 =?us-ascii?Q?M3zxWVi+Jlr9w04uLkedep/uLMIrMM9KRnNHX+1NQXjBryR4JnUsBfkLkCfH?=
 =?us-ascii?Q?vrH8CLv/I3eeQlECcM7rIA40SnW4vKN4sEWyrb2CLnJcV9q3Gs2sbki3Hubd?=
 =?us-ascii?Q?5lYabVYCrZriG139Uu3aKzsRV/kD/EtVHKaZ9QxQrsMrLxP36UEEyCPF4ZZo?=
 =?us-ascii?Q?jCx95xgUSugunF1m0o1TqVn6Z5BkW0OnW7De79Z+5FPxxfmz0FNBucO8e/DD?=
 =?us-ascii?Q?zswqX3Qsug6BvZZ46zmb+waJfxEPdKOVrZMvXEbH9G13bYhYtrvadBUaIYY/?=
 =?us-ascii?Q?DvbTNaERkd5tkZYQ1rTmNw/pKP+Ha54oU/vIqOMp?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: MmJf4jM2TIiGRS/4CP+g7zERUV4PbI1xcE+KOQ39sEAzk/LW+Qx/RO/I8p3Aleo52983+0uFaWmxy7sXoqIyVmf8aS6ZGdQ/MA748AfyouFGBsieeg69gc0KNcv2mq0oOGBUP8te4A+0UKIcRPqbGTtzelAWHIYc0j8rsxizA9tJd75UnDSmMFJeTZOSbqJ4rtFU3tC7KPlSmU1RWH91VsuTE1qGpS0KDifkjj1VojGlIk32Mzka1/Pxy6VaZIfQIHHXg2NI83Ijg+J92807lLvumynhhOLZ0Y8FcVx3gxKeH72W3Q6EiuGUWorwSV0cCHjVe7PwMm0YaYRVrjgPhhfg3Ev325RDy1iCvUvugbRNy4cxNB6BgC57AoO2k5vm9CVMeVPlHzw3sRi//PZpxIGNHvoY5DEHliJbQ9iq2MEgU1/XOM2k96+WAk6FJ8OXhn7sde2zdZqUmwS/zMrjQLwUt9stqvuT6c5FZCRXt6URTnR6spgcgdJ5v7AS5s9+5gIx7uTC3Os2pgmPN4RcooiVqgNOQdWqFemxsT92Vz1Q2i/HvM9Z80rMJXXVa9vAG+rWs76oslpvxpmiTgVKD6FS/lHPnhh0lLzUYMqyfeQ=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ab1833ff-db39-4fca-bec4-08dde3e4c1e8
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 25 Aug 2025 14:36:20.4192 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9jgBvszdRQXe1A6hDqNtLb4q5b90OTqukhfXomQBPL83gl3jaYdSCPMbArc+r1yYf7NdnnAznCld/QrK+k+kKg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR10MB6237
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-08-25_07,2025-08-20_03,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 bulkscore=0 malwarescore=0
 adultscore=0 phishscore=0 suspectscore=0 mlxlogscore=999 mlxscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2508110000
 definitions=main-2508250132
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwODIzMDAxOCBTYWx0ZWRfX0I9GzGXDJn7z
 z7kz/aqRi1nP4RiieIIerT4z8IypNFakx865UD+LLKzF167pxKKxqA6QweGeqLkMPb2N++7SqQk
 acH1Mt9mpaBy8Nwbhy2+L5iszZN9cNimroI5o1ejPpL4mG3XJ7Lof7HkCaLQBlObzKRqWIX49PT
 Y/BCPEHJvhEYFeAcApg9us+A2AR8Se2lzJh2hCQ/GOA2cmfOtxSGY4vIJ6E7XIp2hm4fnhuXmZ0
 pu+Wy+JzuuEms52zsAVTrTYp7ZRAt7KQW9cJzQggOg9i4rQFmC/LutOlFPMuCo4QcI+JfcuZH0D
 8xPaKMuV7s2k7aeIOhYIziim92K50v3tRYoffTb5bahzJ4+tm1NZc3ttdofVJCkSG9jBeUpoeV9
 9OS276fE
X-Proofpoint-GUID: xi6meh3kxrOz1f-apKC1jnniOaZntQiE
X-Authority-Analysis: v=2.4 cv=IZWHWXqa c=1 sm=1 tr=0 ts=68ac74e8 cx=c_pps
 a=OOZaFjgC48PWsiFpTAqLcw==:117 a=OOZaFjgC48PWsiFpTAqLcw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=wKuvFiaSGQ0qltdbU6+NXLB8nM8=:19
 a=Ol13hO9ccFRV9qXi2t6ftBPywas=:19 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=2OwXVqhp2XgA:10 a=GoEa3M9JfhUA:10 a=mDV3o1hIAAAA:8 a=pGLkceISAAAA:8
 a=yPCof4ZbAAAA:8 a=oDeoqrtMxoMeE977gO0A:9 a=CjuIK1q_8ugA:10
X-Proofpoint-ORIG-GUID: xi6meh3kxrOz1f-apKC1jnniOaZntQiE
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org,
 savannah@wuthoehle.de
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gRnJpLCBBdWcgMjIsIDIwMjUgYXQgMTA6NDM6MTdQTSAtMDUwMCwgQW5kcmV3IEhhbWlsdG9u
IHdyb3RlOgo+IEdldHRleHQgMC4yNiB2YWxpZGF0ZXMgZm9ybWF0IHN0cmluZ3MuIEluIHNvbWUg
Y2FzZXMgYmVmb3JlCj4gdGhlIEdSVUIgYnVpbGQgcHJvY2VzcyB3YXMgY29udmVydGluZyBuZXds
aW5lcyBzZXF1ZW5jZXMgKFxuKQo+IHRvIChcPHRyYW5zbGF0ZWQgY2hhcmFjdGVyPikgd2hpY2gg
aXMgaW52YWxpZC4gVXBkYXRlIHRoZSBpbXBhY3RlZAo+IGxhbmd1YWdlIFNFRCBzY3JpcHQgZmls
ZXMgdG8gZW5zdXJlIG5ld2xpbmVzIHVzZSB0aGUgY29ycmVjdCBlc2NhcGUKPiBzZXF1ZW5jZS4K
Pgo+IFRoaXMgYXZvaWRzIGJ1aWxkIGVycm9ycyBzdWNoIGFzOgo+IGRlQGhlYnJldy5wbzo4MTky
OiAnbXNnc3RyJyBpcyBub3QgYSB2YWxpZCBTaGVsbCBwcmludGYgZm9ybWF0IHN0cmluZywKPiB1
bmxpa2UgJ21zZ2lkJy4gUmVhc29uOiBUaGlzIGVzY2FwZSBzZXF1ZW5jZSBpcyBpbnZhbGlkLgo+
Cj4gRml4ZXM6IGh0dHBzOi8vc2F2YW5uYWguZ251Lm9yZy9idWdzLz82NzM1Mwo+Cj4gU2lnbmVk
LW9mZi1ieTogQW5kcmV3IEhhbWlsdG9uIDxhZGhhbWlsdEBnbWFpbC5jb20+CgpSZXZpZXdlZC1i
eTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KCkRhbmllbAoKX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWls
aW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2dydWItZGV2ZWwK
