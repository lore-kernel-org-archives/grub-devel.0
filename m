Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DC2D5CF539E
	for <grub-devel@archiver.kernel.org>; Wed, 23 Oct 2024 15:09:24 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t3cyt-0006cl-TE; Wed, 23 Oct 2024 11:09:04 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1t3cym-0006X5-D8
 for grub-devel@gnu.org; Wed, 23 Oct 2024 11:08:58 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1t3cyk-0002aH-Aw
 for grub-devel@gnu.org; Wed, 23 Oct 2024 11:08:56 -0400
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 49NF0cru005847;
 Wed, 23 Oct 2024 15:08:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=bWyh4FrEvWwkDDzKkA
 is9DI4PimC4405QG2JsExcFn0=; b=dapXx1Td+ZkgZVLJmDTHlp1pFV5WdvT8Iz
 8XtqhW50f+wg8j2I3XBuOiF3k3kHLjeukh3jjAW8WSrcZSo5vo0KeFyPQ/gi+QHL
 iRH02QhxhvR0n2tRzbmfFzl6u64qUYRZgQt1Y8Ryff9FG2zH/FrcSg/cggiIXbMC
 F/cjETmHOOtBfo2bVyLJTPbW1pQKL7som0yMUNY4LCU9bL0vWHWQB4ph3pOGjPUI
 zMmMW/I/iDRhWkTZ3LBZz6FxvQi5sVRvn7brEbkveu328L09mrrhmBwv4lHKEF86
 w71XrymPF/UAG/0kOa5gVay2vIJHkphWD1qi7LgOOMyy/M4U71jg==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 42cqv3fhb1-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 23 Oct 2024 15:08:48 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 49NEamU8030925; Wed, 23 Oct 2024 15:08:47 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2041.outbound.protection.outlook.com [104.47.55.41])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 42emh1nbat-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 23 Oct 2024 15:08:47 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=t4Fza3zaMBYkTNj40tXVMiD4c+RmcRB5kIbZSgBI91EEFI+gdzN5QoBkB0ZQhxYLAjsqHhTgLOg/eZePOVAFTmixpDWcKAag3ZU2Ro43QOFL/tKKFzwtI2hjm7C6iMj6/RxzowFvGutwbQKpzJj1xWersWt/W5Kd+a71RngECrb5C2dr0jsahL8vggedfcniuYKVLGQYrkZtEY9mQLPFVWh7Egw3QngT94ALicb24bw+korX3aa1hkek2vtP8y2HVvg+lh3abZamZuw7f49K/CwOG6OWfxG/i8XobaZz2Ipl6NW3BBf9624Mh1gTW2Elwg20KueY14HOVWhLXRetrQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bWyh4FrEvWwkDDzKkAis9DI4PimC4405QG2JsExcFn0=;
 b=cWWNBXhTtgABMT81euifIOiDDdUe3+YmlJ2+4+ZikOE4HacN3SNej3zEHXaANH45OzLVZ8nTnlSz5w1jUdwIwhlyjL3JtE0IsyeDNEHFOOQ2xPK+8RLEwvwYONDp+r6X9YDzuazEeTg81FbCcJh7SM93XfyIs9+LAL0/CnZ7bhBbndsS4UhTR1Q00CSIa5jyD5mCdWqbOtSOEVcIRdse5Ai7ZKaJHTz5rXQmfU22DT71Eg4vw60DkXiC4gY0mXlhcMiTBBI5g0kcTgUB1Akp1FU1ncO+MDB4DapE87vmiYDz2596tRjSzzi9ihXuBpdd5WZcgg1MCX5UpKcxkaytbg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bWyh4FrEvWwkDDzKkAis9DI4PimC4405QG2JsExcFn0=;
 b=lKCxbWDMk8+FxTJyWIGOK3M3qMG2S88Jcuk7uhxhxuZLoHUmJ7aff9vOzZo0tGsoxM2W/voW5qiWNY7O5q8wxz935EMtF+Oag4wEc30dS8bf+tD4usZADngWbbv+d44eg0NbLM33O5XJN/lvwbvnpSFbav14u42ftiyQoO1CjXo=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by SN7PR10MB6618.namprd10.prod.outlook.com (2603:10b6:806:2ad::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8069.28; Wed, 23 Oct
 2024 15:08:42 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%7]) with mapi id 15.20.8093.018; Wed, 23 Oct 2024
 15:08:42 +0000
Date: Wed, 23 Oct 2024 17:08:34 +0200
To: Gary Lin <glin@suse.com>
Subject: Re: [PATCH v20 15/33] asn1_test: exclude a testcase when long and
 int are the same
Message-ID: <ZxkRcgaDRxkCOVvo@tomti.i.net-space.pl>
References: <20241021080712.14138-1-glin@suse.com>
 <20241021080712.14138-16-glin@suse.com>
Content-Disposition: inline
In-Reply-To: <20241021080712.14138-16-glin@suse.com>
X-ClientProxiedBy: WA2P291CA0027.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1f::18) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|SN7PR10MB6618:EE_
X-MS-Office365-Filtering-Correlation-Id: b112e57a-2440-4322-8c33-08dcf3749515
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|7416014|376014;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?ckSTIHDwJVdYr+IwUOc9S9cd2uQ6K7nwRgH1U+Dyu+tt6GbhQLKsP/U7lvpC?=
 =?us-ascii?Q?nrMf5erOKcezDQhJ2QtMuiHt8OujswJbwVSAAY9uNY/hk79GSyVfDCWBZUJd?=
 =?us-ascii?Q?1QI0Uzs1/EFP4Oey9LdOqha8voQTGi+2iSlBkdv3wTbB4qX8aMEOv847NBa7?=
 =?us-ascii?Q?De73RO/mzASTYDakwp94p2TGOCINeWlKYtlF1cDk1hklom+PjcQVSXXfUwXt?=
 =?us-ascii?Q?NhuTazS+aT993/6EYmY7p6fCNRJmeXX0y7v3jjcCMlJ09FjogDBRfNWjKgHH?=
 =?us-ascii?Q?o0DKhb2JkiKayBi37+2HYO8XfwhDQFfZsAF7LiQ+PwoFiES4LZYGytl1yf8r?=
 =?us-ascii?Q?De7scHvys75FHMG9a8/kmDc2er760V1qL2hPTnXdPQQ7nPFnXiulS/Wacct/?=
 =?us-ascii?Q?dDDdej27FhZ1lrd2YWgz3/k49yodn8go3Ggu+UXgAkEsQrecP6WCrOJmYK1+?=
 =?us-ascii?Q?R1+tB6XloQ9zzLqayi9WkB/lq29AH0Ja4F/nHTN5PK0IjYGHlFKnccSKLNcN?=
 =?us-ascii?Q?dmaVjuElnDA4SMSkqVssnwTmZAfHu6xlWK4NNn7RphgfVDTMHi6lAaYAXhHm?=
 =?us-ascii?Q?uLSCl8ckTWQBDP7IMkucq2V004PbdEI1IiKGpNYgJopJAnkKDvkn3A4EmVPi?=
 =?us-ascii?Q?tkbPaIEq1z12Q9INt6Y67vaq0HLYYd9fFqqaytdeJM3azuWQRigxgLkXB3ao?=
 =?us-ascii?Q?a9Nip/K/w2VCQAX6tmxnSabm2Lhx0fpht+yP4YIlfUxnV7IcvyMMMbcBR+Qq?=
 =?us-ascii?Q?jWPG2AlZ+pzx2Gcnq07SjN6qwg2UMqJ6lhvB1pMBpS4pabZTdfJME5jBGcSe?=
 =?us-ascii?Q?CdImPaQS7ae+pTd3W3hMFp1MJg7NheFjdlLs0TehiDjaYlVNyWxwC29kcrg+?=
 =?us-ascii?Q?E1MnkAm5r2Zs4FJaPS41wS4LjAC20Z3tx5gzIHJM53r9GibNJMzXp78/kAYc?=
 =?us-ascii?Q?M6adyV9jEeKNAcEqx0GsRzN4LOfEagaZiQ8Su6fOMhX82dMGnobn+aKY0AlL?=
 =?us-ascii?Q?geCnr+GZ8yoxCtoj/XNG1811xniZEJgyR3PiEqPrmj+kAWNMRKP1iEKBVVmM?=
 =?us-ascii?Q?QTEil//+h+l7tScG7sOLXaW75ctUkYguBD1PAB5pMZ+lgAmK7XK2wRZQdnA/?=
 =?us-ascii?Q?4HREUvekFuYfSYtSpvbPBVcH1XpS7sNei10+fGlFJGCaj/HZCQ0PW4DaP4Rn?=
 =?us-ascii?Q?cvPtWCZc6z/CDqTrA3dcQFhwwXaWl/tTTx1nKymppDORNj1jKsLL66etJ1we?=
 =?us-ascii?Q?4givg3ph+nKsfzxQqn1VwRK7Dkv61g+VtLuNrZlX/JFJIKr1Mj2vmcX0H54R?=
 =?us-ascii?Q?MV8oGHOo+KNSZ2zOwQcYuWYA?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(7416014)(376014); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?mk7u2+1rXZ2YQoUorvchKr5Q6kS1/SNoRiCymQiQsFFh91XVPVKNkprC0teI?=
 =?us-ascii?Q?IiGdJ3e4X28T2S98fwNoBosG2eVQHBXKLpudXUGBsI6pMeZNtoiA4aJDaro4?=
 =?us-ascii?Q?8ZvD/B13C3nppcsbmVyqXvgH+BzhwALWWCHR9nDAISGwtC4atkJfnIZMpEb3?=
 =?us-ascii?Q?CxmC8GsjZ66dBYOaVn6dRG8oZO0sxAKOJ9Fk0EwFTV5bRIm5AfdqNhx8wxFG?=
 =?us-ascii?Q?1LcsJMlZArILyuODxRcHN+LOYNL1cgKcIfdMwuQ2sly9p/5DK/T2oNH/Yfo2?=
 =?us-ascii?Q?Bri4ga9+pekBv0zupZhupETp0GlnI8PgkhEe422t85hZ7Z4xv9BV8S3CzM86?=
 =?us-ascii?Q?Rpz/UToKITx5nx/EaHZ5aftyynlNeRGPNs+3M5FHSyxW95AfCYahTb0IOE3r?=
 =?us-ascii?Q?OXbNaf5tAXJ6rF6mkfhuoZ11QLgCfOyb9ktI66AcwdXkHY2EjphpaobjXg4K?=
 =?us-ascii?Q?0BPcGknnO15kzX7w/HzQHq+YBjJXNT7fRFQEAdZ/yKhfTSD1dRFk3qNocox0?=
 =?us-ascii?Q?R6Se18S/4ZSUxYH6F96HkT/uCpQQs1AgGxxJ8v6Ss37e6HzES43m+GAO4Vk+?=
 =?us-ascii?Q?qrCgG8LqWOngLRh8Rc7DjXsOGVN2JnWA5Ov9oZ42JBheIyl5hxKSA5lcyirC?=
 =?us-ascii?Q?uQ+wh7+cN3BMIzFoRae//ZFTXsmhihKhb0Bdr5FQzpiVFjH1ydNBSbtAcRxC?=
 =?us-ascii?Q?zVeuISktkMBYw5T4vTIIUfogiQIJXvLTnPOOB4MTWzlRkjxx4DsZRBq+Kk7h?=
 =?us-ascii?Q?52gGyZZqxIxetCgkiv43IfEr0Lsw43p0CIaDo4odXciFvKjYyTgr+XYpY+mI?=
 =?us-ascii?Q?DsX8WGnShaRIao38LwCnXN5EB9fhwVnk/gl+Nd1myZB8jfco+S7JN0VbChpx?=
 =?us-ascii?Q?fxiatQnPJMd6WJVyAwTm67Nip5+VY9j81+I23tvB2yx6L3hlqDHa1KbblkLA?=
 =?us-ascii?Q?EzS8mkrYqvesYjyatKJMPGb58BZ42/3bPdqsHnQMZgceoqoV1vM7/Xtq2FYW?=
 =?us-ascii?Q?jc7nHgIPxMRryTy7pdbLwFCGF6oYD97K+v0xvn/hHxWc5ob3vdyJw3nEBSx2?=
 =?us-ascii?Q?4Kf9IacRmPBrXCvh9lHmF93MH4399pHPYZn5klGoALYeMUdm6VyqgBnnFP3r?=
 =?us-ascii?Q?e2Sn87D1KJhk1fmzo03saukeqNEJpkd0g/itYHvrT+g8bUE3mAiTZNSDfhhk?=
 =?us-ascii?Q?Ujnq6hm15HfF95Zk+MG/6pP9AoqzfH3qTBA+fe5MKcalAvXJ8ZQpsOoPlKEy?=
 =?us-ascii?Q?lSpmLz6bYTTybCNwMS7NZATBWHuds9eUIETJyz/k3pc9JMIvmcaExHTmu+LF?=
 =?us-ascii?Q?3MZ/F+NCtfHvNR62IdK7FpQqZULmE+a9Ep/f4H6JruIPktJfZDzkdZOChIni?=
 =?us-ascii?Q?TSXG2agvXAJ00GBfirP5VWcKzR9DaIFb269GFluOfEtLvW05TEX9ET6htxZ3?=
 =?us-ascii?Q?8O5FscbL0oiXFiO1n+O6y9++/9erHC07SDD4itTdLq+Z4J4kMoYLzuveFXSh?=
 =?us-ascii?Q?VqPOU4ByB3ahhh3AINcikpToFA4Y/d9h0gKx2fmvCjufNJYT7z7lmUJwbqYx?=
 =?us-ascii?Q?FDV9aQxDxtNE6Yjny2Gf0mxL+NIAQigkD0FOq+ja?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: nl2fdax3Osh0LmJ1YahR6EJ1kGjYm2z9wPduLNO6KDOqkfjjpiPRCGFe0D3GNt8OegijGDmXXnlDJW1Ksps6NaHHctjwjJSg9EcNZY43pZ8pvwhetvtDRPr3gpfDg9nkK7ox1H/kgEbidXMk8GL7MYPYIRrqG2b9WQt7yQrMqJABtdFDo0vMQcDJynq2wVuo4rg384Zftk7PC3/6KNovmCbDddWxkA5rISPfoT7nVzQXbpV9YLNY4Tf0+S0zUOpWwqz6Ll8GftMWcn9892vPtItwPDP9dI4WusXDJGa9pXDPDbqILuoqh+KY3cQXS2TMjqZSZAHrCrkqBZ3xc1ku0Bf8eYFeJEaH0kk1VCsVk/F9Y3rMo7tw8nVnhj3su5Sn27ySIbdM4yWsYmQgiYZfl7B8dN86zcpQyiFBEwMCLWK82/2w1hZIc0rD40bDYWdH4DJGUI4PQpnPtCHtY2uk0sDsDY7lRWroqulI0bY66PyGuYa2V3KfMmrrsIjHcX+AY8ca3nRi4tMh9h1NCWe43oNQmTkr0ir6arb13hcS3157BuDc9M10Zr2DWDcrs2lM8su3O8fnAZ1vAkZrHfPReBR7gH7OIhRyBgDDeki8F0U=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b112e57a-2440-4322-8c33-08dcf3749515
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Oct 2024 15:08:42.4340 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: axpEBIkxxLq5X26Ew6oxqHpgQ2cm2qNWGH1K800Wxbj79/9iYMBRHid4WksWsNjDz6Px72QnOnnWyrMWRtTQJA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR10MB6618
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.62.30
 definitions=2024-10-23_13,2024-10-23_01,2024-09-30_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxlogscore=999
 phishscore=0 suspectscore=0 mlxscore=0 spamscore=0 bulkscore=0
 malwarescore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2409260000 definitions=main-2410230093
X-Proofpoint-ORIG-GUID: ojtyJ66H6jxBXbGUFXVbSpQBeRZUJ3-f
X-Proofpoint-GUID: ojtyJ66H6jxBXbGUFXVbSpQBeRZUJ3-f
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 The development of GNU GRUB <grub-devel@gnu.org>,
 Hernan Gatta <hegatta@linux.microsoft.com>, Daniel Axtens <dja@axtens.net>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 Vladimir Serbinenko <phcoder@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gTW9uLCBPY3QgMjEsIDIwMjQgYXQgMDQ6MDY6NTNQTSArMDgwMCwgR2FyeSBMaW4gd3JvdGU6
Cj4gVGhlcmUgaXMgYSB0ZXN0Y2FzZSB0byB0ZXN0IHRoZSB2YWx1ZXMgbGFyZ2VyIHRoYW4gJ2lu
dCcgYnV0IHNtYWxsZXIKPiB0aGFuICdsb25nJy4gSG93ZXZlciwgZm9yIHNvbWUgYXJjaGl0ZWN0
dXJlcywgJ2xvbmcnIGFuZCAnaW50JyBhcmUgdGhlCj4gc2FtZSwgYW5kIHRoZSBjb21waWxlciBt
YXkgaXNzdWUgYSB3YXJuaW5nIGxpa2UgdGhpczoKPgo+IGdydWItY29yZS90ZXN0cy9hc24xL3Rl
c3RzL1Rlc3Rfb3ZlcmZsb3cuYzo0ODo1MDogZXJyb3I6IGxlZnQgc2hpZnQgb2YgbmVnYXRpdmUg
dmFsdWUgWy1XZXJyb3I9c2hpZnQtbmVnYXRpdmUtdmFsdWVdCj4gICAgICAgIHVuc2lnbmVkIGxv
bmcgbnVtID0gKChsb25nKSBHUlVCX1VJTlRfTUFYKSA8PCAyOwo+ICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgXn4KPgo+IFRvIGF2b2lkIHRoZSB1bm5l
Y2Vzc2FyeSBlcnJvciwgdGhlIHRlc3RjYXNlIGlzIG9wdGVkIG91dCB3aGVuCj4gR1JVQl9MT05H
X01BWCBpcyBub3QgbGFyZ2VyIHRoYW4gR1JVQl9JTlRfTUFYLgoKSSB3b3VsZCBzYXkgaW5zdGVh
ZDogVG8gYXZvaWQgdW5uZWNlc3NhcnkgZXJyb3IgdGhlIHRlc3RjYXNlIGlzCmVuYWJsZWQgb25s
eSB3aGVuIEdSVUJfTE9OR19NQVggaXMgbGFyZ2VyIHRoYW4gR1JVQl9JTlRfTUFYLgoKUGxlYXNl
IGZpeCBzaW1pbGFyIHNlbnRlbmNlIGJlbG93LgoKPiBTaWduZWQtb2ZmLWJ5OiBEYW5pZWwgQXh0
ZW5zIDxkamFAYXh0ZW5zLm5ldD4KPiBTaWduZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNl
LmNvbT4KCk90aGVyd2lzZSBSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJA
b3JhY2xlLmNvbT4uLi4KCj4gLS0tCj4gIC4uLmUtYS10ZXN0Y2FzZS13aGVuLWxvbmctYW5kLWlu
dC1hcmUtdC5wYXRjaCB8IDQ3ICsrKysrKysrKysrKysrKysrKysKPiAgMSBmaWxlIGNoYW5nZWQs
IDQ3IGluc2VydGlvbnMoKykKPiAgY3JlYXRlIG1vZGUgMTAwNjQ0IGdydWItY29yZS9saWIvbGli
dGFzbjEtcGF0Y2hlcy8wMDEzLWFzbjFfdGVzdC1leGNsdWRlLWEtdGVzdGNhc2Utd2hlbi1sb25n
LWFuZC1pbnQtYXJlLXQucGF0Y2gKPgo+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvbGliL2xpYnRh
c24xLXBhdGNoZXMvMDAxMy1hc24xX3Rlc3QtZXhjbHVkZS1hLXRlc3RjYXNlLXdoZW4tbG9uZy1h
bmQtaW50LWFyZS10LnBhdGNoIGIvZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS1wYXRjaGVzLzAwMTMt
YXNuMV90ZXN0LWV4Y2x1ZGUtYS10ZXN0Y2FzZS13aGVuLWxvbmctYW5kLWludC1hcmUtdC5wYXRj
aAo+IG5ldyBmaWxlIG1vZGUgMTAwNjQ0Cj4gaW5kZXggMDAwMDAwMDAwLi5lM2ZkZTc2MzkKPiAt
LS0gL2Rldi9udWxsCj4gKysrIGIvZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS1wYXRjaGVzLzAwMTMt
YXNuMV90ZXN0LWV4Y2x1ZGUtYS10ZXN0Y2FzZS13aGVuLWxvbmctYW5kLWludC1hcmUtdC5wYXRj
aAo+IEBAIC0wLDAgKzEsNDcgQEAKPiArRnJvbSA3MzdiZWYxMzc5NmY2ZGJlYjQxNzhkNDJiZGIx
ZjNlNDk2OTcxZDUyIE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQo+ICtGcm9tOiBHYXJ5IExpbiA8
Z2xpbkBzdXNlLmNvbT4KPiArRGF0ZTogTW9uLCA3IE9jdCAyMDI0IDExOjMzOjE5ICswODAwCj4g
K1N1YmplY3Q6IFtQQVRDSCAxMy8xM10gYXNuMV90ZXN0OiBleGNsdWRlIGEgdGVzdGNhc2Ugd2hl
biBsb25nIGFuZCBpbnQgYXJlIHRoZQo+ICsgc2FtZQo+ICsKPiArVGhlcmUgaXMgYSB0ZXN0Y2Fz
ZSB0byB0ZXN0IHRoZSB2YWx1ZXMgbGFyZ2VyIHRoYW4gJ2ludCcgYnV0IHNtYWxsZXIKPiArdGhh
biAnbG9uZycuIEhvd2V2ZXIsIGZvciBzb21lIGFyY2hpdGVjdHVyZXMsICdsb25nJyBhbmQgJ2lu
dCcgYXJlIHRoZQo+ICtzYW1lLCBhbmQgdGhlIGNvbXBpbGVyIG1heSBpc3N1ZSBhIHdhcm5pbmcg
bGlrZSB0aGlzOgo+ICsKPiArZ3J1Yi1jb3JlL3Rlc3RzL2FzbjEvdGVzdHMvVGVzdF9vdmVyZmxv
dy5jOjQ4OjUwOiBlcnJvcjogbGVmdCBzaGlmdCBvZiBuZWdhdGl2ZSB2YWx1ZSBbLVdlcnJvcj1z
aGlmdC1uZWdhdGl2ZS12YWx1ZV0KPiArICAgICAgIHVuc2lnbmVkIGxvbmcgbnVtID0gKChsb25n
KSBHUlVCX1VJTlRfTUFYKSA8PCAyOwo+ICsgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgIF5+Cj4gKwo+ICtUbyBhdm9pZCB0aGUgdW5uZWNlc3NhcnkgZXJy
b3IsIHRoZSB0ZXN0Y2FzZSBpcyBvcHRlZCBvdXQgd2hlbgo+ICtHUlVCX0xPTkdfTUFYIGlzIG5v
dCBsYXJnZXIgdGhhbiBHUlVCX0lOVF9NQVguCj4gKwo+ICtTaWduZWQtb2ZmLWJ5OiBEYW5pZWwg
QXh0ZW5zIDxkamFAYXh0ZW5zLm5ldD4KPiArU2lnbmVkLW9mZi1ieTogR2FyeSBMaW4gPGdsaW5A
c3VzZS5jb20+Cj4gKy0tLQo+ICsgZ3J1Yi1jb3JlL3Rlc3RzL2FzbjEvdGVzdHMvVGVzdF9vdmVy
Zmxvdy5jIHwgMyArKy0KPiArIDEgZmlsZSBjaGFuZ2VkLCAyIGluc2VydGlvbnMoKyksIDEgZGVs
ZXRpb24oLSkKPiArCj4gK2RpZmYgLS1naXQgYS9ncnViLWNvcmUvdGVzdHMvYXNuMS90ZXN0cy9U
ZXN0X292ZXJmbG93LmMgYi9ncnViLWNvcmUvdGVzdHMvYXNuMS90ZXN0cy9UZXN0X292ZXJmbG93
LmMKPiAraW5kZXggNjU4NDNhYmY2Li5mZGVmZjU2MzQgMTAwNjQ0Cj4gKy0tLSBhL2dydWItY29y
ZS90ZXN0cy9hc24xL3Rlc3RzL1Rlc3Rfb3ZlcmZsb3cuYwo+ICsrKysgYi9ncnViLWNvcmUvdGVz
dHMvYXNuMS90ZXN0cy9UZXN0X292ZXJmbG93LmMKPiArQEAgLTQzLDcgKzQzLDcgQEAgdGVzdF9v
dmVyZmxvdyAodm9pZCkKPiArCj4gKyAgIC8qIFRlc3QgdGhhdCB2YWx1ZXMgbGFyZ2VyIHRoYW4g
aW50IGJ1dCBzbWFsbGVyIHRoYW4gbG9uZyBhcmUKPiArICAgICAgcmVqZWN0ZWQuICBUaGlzIGxp
bWl0YXRpb24gd2FzIGludHJvZHVjZWQgd2l0aCBsaWJ0YXNuMSAyLjEyLiAqLwo+ICstICBpZiAo
R1JVQl9MT05HX01BWCA+IEdSVUJfSU5UX01BWCkKPiArKyNpZiAoR1JVQl9MT05HX01BWCA+IEdS
VUJfSU5UX01BWCkKPiArICAgICB7Cj4gKyAgICAgICB1bnNpZ25lZCBsb25nIG51bSA9ICgobG9u
ZykgR1JVQl9VSU5UX01BWCkgPDwgMjsKPiArICAgICAgIHVuc2lnbmVkIGNoYXIgZGVyWzIwXTsK
PiArQEAgLTYxLDYgKzYxLDcgQEAgdGVzdF9vdmVyZmxvdyAodm9pZCkKPiArIAkgIHJldHVybiAx
Owo+ICsgCX0KPiArICAgICB9Cj4gKysjZW5kaWYKPiArCj4gKyAgIC8qIFRlc3QgdGhhdCB2YWx1
ZXMgbGFyZ2VyIHRoYW4gd291bGQgZml0IGluIHRoZSBpbnB1dCBzdHJpbmcgYXJlCj4gKyAgICAg
IHJlamVjdGVkLiAgVGhpcyBwcm9ibGVtIHdhcyBmaXhlZCBpbiBsaWJ0YXNuMSAyLjEyLiAqLwoK
RGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpH
cnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5n
bnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
