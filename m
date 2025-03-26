Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0EB66C36008
	for <grub-devel@archiver.kernel.org>; Wed, 26 Mar 2025 16:21:10 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1txTUR-0003pH-0g; Wed, 26 Mar 2025 12:20:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1txTUF-0003ka-8Q
 for grub-devel@gnu.org; Wed, 26 Mar 2025 12:20:15 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1txTUB-0003pC-Nw
 for grub-devel@gnu.org; Wed, 26 Mar 2025 12:20:13 -0400
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 52QEgmdd028537;
 Wed, 26 Mar 2025 16:20:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=ICq17dthH9Aw0xrNqt
 cYx9+QP43G2Bw7hqeQJPVAXTI=; b=HRhkMko+wNKoIGL+y89iC09M/B3bM8bY7t
 SyxuqLd2qfFF5oXy6TOdMyi/wyBnrimE8VOQK465Oo5n/nudu1+Ri/dMvfq7/o3/
 B6D1Rj7bQG6PVG2IfVNLJOVebfqAkRFt3aSh1+veJS4UT0KTgfe/lNAqdQj6UlFH
 0Vk5Sio8vWafmjDbeAzXUFgoWxcFMHHNeEszqbM8GeyLxrtTUlnxc/BwUMXrZ4Ak
 pVcN/IiQ5qv69T65zCTJya3qykMwkw1uMx1OxYfSlWXCv3EqiH+nWdKB7gNgfXNw
 iVpF2olr9J9BU/QDQ1bduVlzXH5lGCPBsPIsigw3ScMaZiWuWlPg==
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 45hn9c1vex-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 26 Mar 2025 16:20:09 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 52QGDNw9029858; Wed, 26 Mar 2025 16:20:08 GMT
Received: from nam12-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam12lp2175.outbound.protection.outlook.com [104.47.55.175])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 45jjc2kkw7-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 26 Mar 2025 16:20:08 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=H50zQDV2Lj+bC7yMQKuG8oW8Z1Um4Zgzfwn976YdvSNaqWBEg7t25qgA80i1UV0qc/sMEZXF2Z5iJjA8aZC3QrvNM3q31fdDVS9TGZYKQgrNb4Gc7XVcE2j8Q/kd1Uh99z6FUFxPTkem/QFYpvWJM/ftsv72V70c0dDjWpCoRq9ffrQ8N4Fl9MK39/dD/rmaR9VrtcdrjgNMIquP7Dtr6uhRnohKozthUxnchLO+bTpyJzO/gh0PXgqU8iBNPaUMCcjVm0VfmtbQVKmat9bPI9n3TMOyZXbpQZnFA3mFvEMEQhAVlDZR+7Psx6Fl/2DzxSKg40vYsDJvl+RpKyp2SQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ICq17dthH9Aw0xrNqtcYx9+QP43G2Bw7hqeQJPVAXTI=;
 b=oEQMFOxe5iygK55spI+oAdPBjVgJIfTaEkV455ybNMGVebQA7xMgPpA/jUBupVarbLQ4+RRkJDug7WOC38LQZavZ7Pdc4l+Q8J5X4GxMH45UdTtCIl2wWCAzJ/6GiYHPaQZ4t1FIV+qEraZru5KoSt78tgjf8QOzPYyYQMatUUJHT+wsDuY0kRas1/sbSrZ0iFfA9aYFHv0uDKWRxeFvLDjuidyGuD6Y6+olyziae7lVtexweXr+lbR9RQnVXCOsz3ZcOyMbOvQZw8YAjTUjgFll5CgEbmLE2ufHvPnbf4A2PYHGEQyEhW4o6eM5+00fOfh8MnkaAuBKrL5V46BPBA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ICq17dthH9Aw0xrNqtcYx9+QP43G2Bw7hqeQJPVAXTI=;
 b=DSw3OLQ3byqJsmhfJLoAOD7Pc2pGuz7GQDyEUVMiUiCMjeSOSnf1MSNoo2ezud+35cvGKNn9iLOfqCMCAjzfYovuJtDcJKuWU4nsVSk33EzRRn9lN8/+s2D9yQV7bCl5Br3eeGzBsWuOYqmC3vwDQnPd42lq/LwRgfQKd6kpFsQ=
Received: from SJ0PR10MB4607.namprd10.prod.outlook.com (2603:10b6:a03:2dc::16)
 by DM6PR10MB4347.namprd10.prod.outlook.com (2603:10b6:5:211::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8534.44; Wed, 26 Mar
 2025 16:20:06 +0000
Received: from SJ0PR10MB4607.namprd10.prod.outlook.com
 ([fe80::5292:e8fc:8ded:6a4b]) by SJ0PR10MB4607.namprd10.prod.outlook.com
 ([fe80::5292:e8fc:8ded:6a4b%3]) with mapi id 15.20.8534.043; Wed, 26 Mar 2025
 16:20:05 +0000
Date: Wed, 26 Mar 2025 17:19:59 +0100
To: Gary Lin <glin@suse.com>
Subject: Re: [PATCH v4 12/12] INSTALL: Document the packages needed for TPM2
 key protector tests
Message-ID: <Z+QpL7i6r1mYFn0T@tomti.i.net-space.pl>
References: <20250321075908.10523-1-glin@suse.com>
 <20250321075908.10523-13-glin@suse.com>
Content-Disposition: inline
In-Reply-To: <20250321075908.10523-13-glin@suse.com>
X-ClientProxiedBy: WA1P291CA0011.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:19::8) To SJ0PR10MB4607.namprd10.prod.outlook.com
 (2603:10b6:a03:2dc::16)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ0PR10MB4607:EE_|DM6PR10MB4347:EE_
X-MS-Office365-Filtering-Correlation-Id: 95dd4e6a-505b-4b8e-ae98-08dd6c8211d3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|366016|1800799024|7053199007;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?8Ghlx80c5tknsQd8VVa27IfEePZIbYvf1HXPAdLAbCcMI4oe/3DBWRT1A8Iq?=
 =?us-ascii?Q?hgh2rF8pf7YtPCEJWcj61D/f5Qkni6wMKkiI65WmetoaDkap584I8iaSJ455?=
 =?us-ascii?Q?v/VJkQvuHjC6VDOk/tse2x93wXses1p/lUfXLek6fWvR87ZZVrY9M/M5M2l+?=
 =?us-ascii?Q?uMdBJjNjowRrYIUIhcYuCg0JRD5hFumWOTE0SsI/uxI4yeoBcn0hhI74vxXq?=
 =?us-ascii?Q?yQd9SE+9BmEyU2VJH4SRTyfA6ix0O6X5YWt5WBHzltedMQX2ArFSDkAyqbdk?=
 =?us-ascii?Q?hj3rvfa5NJFCwN1Oq3nCdlZTbr/zaQ+w2hjKLexdEmH5UbLTTb+S31W98mmP?=
 =?us-ascii?Q?ze1O8H3ETftQ+OX61xgSPy3Q0qAuKFmX0h/gmX43mhw6EC/20su0Vtnq1xRt?=
 =?us-ascii?Q?sB+2iwMqky5j3tjSt9IT5TVtom41qKO/iNbNBewlO+eJUvMOZiCuGNcQSsWf?=
 =?us-ascii?Q?C6w1ygvnWQhwtyCzFu0JX7VVKV7IOQSY1qdNn1GKsvw8xKlP153GDeyt8sGz?=
 =?us-ascii?Q?sYeCMDovhHwBRnuf9ltzOl8sq9Rykbcc8LZCoFY7CRy5L90fImmrrUJ0xf1g?=
 =?us-ascii?Q?2alZ5bijELqYx2/QRZRXCcIoX79q3L+3H5WvdLUp+gUsECB9gc1A8k4m2H+B?=
 =?us-ascii?Q?DgxJtyFfLcxSatNyNOm3CmeFObA+SNB5OenfdsOf0EqEoI2KAuPr5KTgOtKy?=
 =?us-ascii?Q?ygo2RvBLkHYpytnhTQVOFMzbNA5/omOGOLyypPcHNpXKuji4pPFH41b7wQSh?=
 =?us-ascii?Q?s5P9U+FVTNyDZUmE/ecsYxoFNScgQ/pKYIqPFAivFAlj4fOvY/5/rUwP2Lhj?=
 =?us-ascii?Q?xytKVOqyQOhluJraiBuFabxd8/F86sxaPdtmWJ2roIXYX4zQMiNqOfwXV3Fn?=
 =?us-ascii?Q?k9lLcTswqUuQfPabpvH0qDlTkLNULi1ouVFuF9wXPg6CQfWBg4rcC8Yx4C5s?=
 =?us-ascii?Q?PYuhwh735r82Dd6AcYW1vmgN5v54vRvIslT9khpeIdTBYp4kl9IoaIxzQawk?=
 =?us-ascii?Q?g/tAzkOTalAEip3/N//Pr+ZpQXsRUJwziCgLg8iFYvUWQD6vHIBJdBNgab1K?=
 =?us-ascii?Q?IzuHkOxC1rnD8DBWkwg7Xg2XKj6nH19j34Y8q8UMhh1kpns0KdLUwtRWsupf?=
 =?us-ascii?Q?9nbdWD7TEyqYHN7HZddxS0HP5zRefxFaiXBAGHyrMcMb3nP85k3OHuCpv9qz?=
 =?us-ascii?Q?TAilZM++wCVZlJ49CLe3BvZDN+o9RayOe0NcqRx8ZksYl8eIZoer0465nyJx?=
 =?us-ascii?Q?kGHUix3lbyUm6ybFJalo1fQdDUQMOh8PaLzaWMI3EgiqOwlY0BYreYWk9r+w?=
 =?us-ascii?Q?gNVmgksNT64kBGp1j4o10W92lszBESqf1ovazGXxnNaxFu5xBWLXuseGwV4c?=
 =?us-ascii?Q?glztthvPIpB1DanTV3P4Fa6AG+g5T7hg0H6a4fmVGiBsVQ1ZgGaLLNL72N8q?=
 =?us-ascii?Q?b4sycCASW5A=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ0PR10MB4607.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(1800799024)(7053199007); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?K2z5YcBIitrludcW5Hv/X+jKftHdiF51wgepJjS4vxafYZAgbXYDXHPG4X0h?=
 =?us-ascii?Q?h24Z/PEpzlqmY5vgaf5UW10P/3bH/LciFKSZosdx3LyhajKbhW97YgKdNI/2?=
 =?us-ascii?Q?aGYN7QlfnKJG5w07K1gnYhDA5e7dh9wyFts1sudI6NNiSsf+5JG86VqVToGb?=
 =?us-ascii?Q?FFu4Umx/NQ5vNU53PpOHI7Of8M6wEy4kgUgmmK1z1no9mLR4Ge9yq/sjdjUg?=
 =?us-ascii?Q?7jxAA7PJOaThQmrpy0IBYgbV82ctF0PgovTRgrD1ZTID9J0+VjJogEcOZ6ee?=
 =?us-ascii?Q?IxnGbkSvoOOITB196dY2AN2WvHLFJlC7tOH9DobP2yb94Om7Ehcs1RIgYJ2S?=
 =?us-ascii?Q?/Haq2pOrNypzLHmvoMej8rCrQ7Eum8BTCxbTpW6ezO3i5oTk2KWyd7lkofQ2?=
 =?us-ascii?Q?/5v6ZhaJ8OpRvg+zGODo4v1tINkHmm44/UlABKdjcaM+zjvUfaWoH1N4EkBJ?=
 =?us-ascii?Q?eUsjNlk16Od5bshIJssjhbNT/stINLUHf5lmewn6uhmb3tXETlFd8DjScrt6?=
 =?us-ascii?Q?7dOzcfOMqX25UbNQLPpevrPoAw0ZEE4vTJPwDmooBXj15bqY0lqJOhH3RNBd?=
 =?us-ascii?Q?VnKu09k3AQPeQW2IWwxegz8vhepMJYngURP4FBX0aWh6Cu21LAxy1PCAYeLe?=
 =?us-ascii?Q?xN7hkhQLRWAGry907/gTGRw4QUiTOL2JpbEClxK6xPJd98vKlB1XR6tvVH4t?=
 =?us-ascii?Q?MEVCnB0mZ/fFyXfOSlF7F749gfpLBIzf9Jasi5zuhATw71H1DdjxiauFu3Sg?=
 =?us-ascii?Q?MZSLL1+cRs3je9l/x/zvHfySh0xcTNjJtKrIrUN3Z12Ujjwdm8CtzbBIW+1r?=
 =?us-ascii?Q?inSqIWdENXbA6KcSwn0/bG4iFBg15rQcnh2qcRqDtlz5Ek/GwcxFflSURLZi?=
 =?us-ascii?Q?CMf+qzMZs/+Bg3ZSIddHKcHmoqTqeqnntM7PfEoyRZ1HC9u3D0Ou2IJ2hvGG?=
 =?us-ascii?Q?uf21bNxMVS5c+LKDuagfy7BqybNX/+C93djbOWrtbot7tBSrPu0Uwfq8TE+R?=
 =?us-ascii?Q?VVW7UwlG6GSFaC75tbx0wcX4AUqvbpFL2WLFqLjN7uolUnwPJYZAkfn5ODDg?=
 =?us-ascii?Q?B3Vu+ajVFZovqjzVEbQoCKnzPLYnHcp3dXX/jyMYzn99WZICIasspjhSCfzH?=
 =?us-ascii?Q?ebmXmlrM8AJbvAvtycUH39J2DCB+LVTGs7i+8GiW/uRCVLocn3PGK1hEV2JT?=
 =?us-ascii?Q?fUUdiZksXb76+aPpkSf27ABhL+bsM1T/J53PeU/pO2srpDb7ycqUBdFf7yJc?=
 =?us-ascii?Q?QkHsjsSffVJ+UQ9QaS4ctmInOukIhcL9MaW7zecN6ZEQW2UG5LMb19pjpgBs?=
 =?us-ascii?Q?SVNbwDwQsRrcWSKyIBJOUDRCFZu7bU5m6UUJBxPfAdwZfgk3yXoHPta0V7pq?=
 =?us-ascii?Q?gsGQp4neIZQR29MrxeT02ptKXGZsLV4PrrXC7Hw9bMFBPCBqV3IrOxkUf34g?=
 =?us-ascii?Q?Z7uF31rQxFT78HPnPNY+dPGW/nl27yFMhasbDNdJu7g1xmBu1n+rUg85FnVd?=
 =?us-ascii?Q?XooeDU4Cd1R4TuZ48R9BoODJT/qoMjN9Z1N/xkttGa+AW//rxuy1IWLnbd1W?=
 =?us-ascii?Q?Xt/FEyl4LEyfdqmFF5Q3wR0p7/DkNOXeTKDZSnwt?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: 8xWoZKYkRIulGdEsJnvarwJzw1XBTC+siLgC25ExiBDfGuljiuMC2/hACEeZbU8vLLOPVFK0twUbSXhO+oNpecsWizF8UWTF42tKJQbc4GjtoyQSKD9kuse3GLLpvSOjP/WpngWEcUPD0SuIBR9tk5hK/eLjqwxQnzRfw2NtBQq/FZE0MlGCqEsZlrq6Dyyh/guvA7WdraPHMBQYxY0lX1/SD7XsrEtCuZWROIpiW+VvvIaOXE0kF4dJwB/UKuS5xPDKsl2pbNKoMPg2Z36MEAuy8Pm7lSIihTr5tCaFGYQXFBDvoY8KtP80KvV70UZlKJ7cZt1lpQ83/BiHvQJ4NrtQRpzTYo2gVhxi6vZhl3RjfhP9R+TWSwrHl4pFqzSLf64KJf+EC5e7jGIy+irr/o7dqcF+Hhct8+Q0ugFafjHf18e29wFvDgUIxTc3ONS1hUagVdSXzRChHJFdHOfFzGHT7l1LN1kp6xs5d5wV/+VyhRBS3PGkEpJXwL/wIzaWTV0GKBftGSEk4vP98ly9EL08RgO48flvxmiCrrm+XH8TM5vOROdyKdago1gODXb1qlcudMSb0XtfSxE4qtCZRlsQtZj2GB5O5OE331iuSjk=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 95dd4e6a-505b-4b8e-ae98-08dd6c8211d3
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR10MB4607.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 26 Mar 2025 16:20:05.8521 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BZiaqjWSa293kcHLisJVThJZb3M/W/gUMSNHQBKGIFX6j02WR+mLBdF+3NuywXyNa51LBOSqZsW/ltgZS+bHfg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR10MB4347
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1095,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-03-26_08,2025-03-26_02,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 spamscore=0 bulkscore=0
 suspectscore=0 mlxscore=0 mlxlogscore=999 malwarescore=0 adultscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2502280000
 definitions=main-2503260099
X-Proofpoint-GUID: Kp7nHHlZ6W8rAMIcpPJRpkc8OjsnPwPe
X-Proofpoint-ORIG-GUID: Kp7nHHlZ6W8rAMIcpPJRpkc8OjsnPwPe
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
 The development of GNU GRUB <grub-devel@gnu.org>, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 jejb@linux.ibm.com, Glenn Washburn <development@efficientek.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gRnJpLCBNYXIgMjEsIDIwMjUgYXQgMDM6NTk6MDhQTSArMDgwMCwgR2FyeSBMaW4gd3JvdGU6
Cj4gVGhlIFRQTTIga2V5IHByb3RlY3RvciB0ZXN0cyByZXF1aXJlIHR3byBleHRlcm5hbCBwYWNr
YWdlczogc3d0cG0tdG9vbHMKPiBhbmQgdHBtMi10b29scy4gQWRkIHRob3NlIHR3byBwYWNrYWdl
cyB0byB0aGUgSU5TVEFMTCBmaWxlIHRvIGluZm9ybQo+IHRoZSB1c2VyIHRvIGluc3RhbGwgdGhv
c2UgcGFja2FnZXMgYmVmb3JlIHN0YXJ0aW5nIHRoZSBUUE0yIGtleSBwcm90ZWN0b3IKPiB0ZXN0
cy4KPgo+IFNpZ25lZC1vZmYtYnk6IEdhcnkgTGluIDxnbGluQHN1c2UuY29tPgoKUmV2aWV3ZWQt
Ynk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+CgpEYW5pZWwKCl9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFp
bGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1h
bi9saXN0aW5mby9ncnViLWRldmVsCg==
