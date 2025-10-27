Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DC768CCF9EB
	for <grub-devel@archiver.kernel.org>; Mon, 27 Oct 2025 17:06:36 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vDQfa-0000rx-EX; Mon, 27 Oct 2025 13:06:12 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1vDQfB-0000ov-8N
 for grub-devel@gnu.org; Mon, 27 Oct 2025 13:05:46 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1vDQf2-0002RO-3O
 for grub-devel@gnu.org; Mon, 27 Oct 2025 13:05:44 -0400
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 59RDYKGg018598;
 Mon, 27 Oct 2025 17:05:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2025-04-25; bh=En0LkRQWh+Vm5rx+m7
 AFda8m4WRgXFVuYDLMraOSjnQ=; b=lUkJKDaMEkTUBa00kx4vXiqLoQawrVA7V0
 KKc6prx63fi6am6AikbqxQW+7idKi5n/eCMaECdp/Exdk98EYeDaCAjpGIxiM2js
 sHqvylVuj6YKLHWq8kW2OxWF6wo+YX8shs95fmmEdsXUzE/CSClNsg+TK78pG8mn
 tuzTO76rY2Hz5vzeI9egE1l2XuEOpBe6FFRH7ZcnIiegT6jeobcaJvwzBgN1KcCD
 5T7wQ/lYWvQiVVCxyOCFH3iTZwXMkjbpwtiVaWo+vCt1uN4jl5K3todjguiDLcni
 wCUcEsYNap2uXb7UCPYf4x0M5J2FDAfmZJqTmCZ8xdhJMuD8w6SA==
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4a0n4ym308-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 27 Oct 2025 17:05:32 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 59RGVnAr038712; Mon, 27 Oct 2025 17:05:31 GMT
Received: from ph7pr06cu001.outbound.protection.outlook.com
 (mail-westus3azon11010028.outbound.protection.outlook.com [52.101.201.28])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 4a0n072jh9-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 27 Oct 2025 17:05:31 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oZN9/BtCKP+gKnElU8UAH9jlZHG2Fw1yyEUkUDHPNDo1wMptaZ2Pa0QeLtR2nYPMbUg7bmrICKp5GZprVP+LTT4qDOOys8Gj8XhtXZtiwjjWhn4E59InFVv6uc3mp1S1OZ9GSGDK+NtjO43XjvgHglocCyiHotFklWlhi+UX/WCkjy+hUQvBjcdpphmiiyrN3ow+LGwd5wtLaseCRtg+ZMZzhBoUNFWLtgrx9/a1uqW9fONTsRwUCV9OmyaEagG5Y+xb3Zyt3l8PiDy+Z1msD0MHs1NQflXgujTa7CtciF454qVDZyhQXG0QV1NY5DtLeGcKQNDSsVQK/y06n+bTlA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=En0LkRQWh+Vm5rx+m7AFda8m4WRgXFVuYDLMraOSjnQ=;
 b=jxLqPfBfuY1+XuzZmsK84SqjhCHvWi9w+lDpYCnszPRhVHyd0GfZrDb8FVYyqObiAbcTgw2O+UrdBiF4RsoWI4VUW1FWPBP9opYUn5D1OWgiLV6H6xkh72xtdkkDrad0owT8Mr2WPIhHG1DBd7TyZ7eiRr5VVpzms70Pa+dcA2jM+m+nBnwRe0inNHamVE4W9UzEwFvqEhQuO2tR2VNHUQT1sm4TVT7dNbOqmCg+NOX0gQXWU0ld2dshfDVIJJmA1136YmQ4Oylwmw39LsJnSQGCuDgHSZxScWsLbDlbpE/fxwlh2Q7ir7B78Uu2Giw6UJWygtLF35SpU9jfVk7fmg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=En0LkRQWh+Vm5rx+m7AFda8m4WRgXFVuYDLMraOSjnQ=;
 b=ZkWGlZpnnW9wz8a2xLSBt+LBK2Nj1R6cNvcErNra5iYu/re6+0tYqaH67Y/tU/ZGMkVdMH3qZEE7IqEeh99+io48Ch3rUCk7hsVIMqnrfRLE2sXGtQ1HRQ6SJftnI7QW0HulAVwCwQ61sE3qT94imR9h1iU1IgfmtzP++45+xXE=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by SA2PR10MB4812.namprd10.prod.outlook.com (2603:10b6:806:115::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9253.18; Mon, 27 Oct
 2025 17:05:29 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b%5]) with mapi id 15.20.9253.018; Mon, 27 Oct 2025
 17:05:28 +0000
To: grub-devel@gnu.org
Subject: [PATCH 2/2] windows: Fix symbol table generation during module
 conversion from PE to ELF
Date: Mon, 27 Oct 2025 18:05:02 +0100
Message-Id: <20251027170502.18214-3-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20251027170502.18214-1-daniel.kiper@oracle.com>
References: <20251027170502.18214-1-daniel.kiper@oracle.com>
X-ClientProxiedBy: BE1P281CA0420.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:83::17) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|SA2PR10MB4812:EE_
X-MS-Office365-Filtering-Correlation-Id: e2608598-e8f2-4fa3-ce1c-08de157b0784
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|376014;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?nQMsxmF87pWdrT8u4YYp22Gyb2V19zLBtBzyYOI/NrIQLbDTBMdLkTkFUd6X?=
 =?us-ascii?Q?TvFPxWKoE5gqhKvppXJvvcgWF3C3F68L3ZlfoSLIPdXgVePSeGP+ju27UTVu?=
 =?us-ascii?Q?2brmov/a6eeULRYgDQRWiW1dKYhGWI+hb7xRmxlDQdg0j6sKRg3YhHqTbu/u?=
 =?us-ascii?Q?dGUzlMr83lnBk5vs9UftoRgtHt8FIJa4ZRD78IcQhp7oUV6l1JFDQtC7MdM3?=
 =?us-ascii?Q?z5vktlrfAyNBP9r0Lb2bP0H3ypD85Cg7OP1Cr431KUWVOssP3J6WjKz2btc8?=
 =?us-ascii?Q?hAk0HbNfCIblbOiviUbmDfr/dm/58sNqk7hvp9Cu00wbn8+ToerTFR+qWgRF?=
 =?us-ascii?Q?4+qcEdjtERcVeWdKCPZ3rGEHvKGRZRyTNGNnwx8Hz4798Rw55oOmNcBURhLp?=
 =?us-ascii?Q?GItNPRk+2h3cIRYY/HkiVSNIl/Vn/ozeX+DKmltVFWHQpgRt1An+rrgVnCzR?=
 =?us-ascii?Q?yT7a4iOMhNDjJdH7V/zOO6dXYquM3JASq9zZKuzTYdlfMTvf+yDWCfV/2BV6?=
 =?us-ascii?Q?6CNQ6K2wx386pYLs3AfyeaH5PWw+wpbsdlQNvfY0+UrMSoV8wzVCpJtoupw/?=
 =?us-ascii?Q?pT6ZzryvV2JYGPQFcjh59f7Td85ra825g9p4kbck2t/6+N2gLINw4OtWhsfW?=
 =?us-ascii?Q?DPLt1+3q3jKabGfuZl6g5dvfrtpncg9AsRPvx2qdA3ON3AJzbHV9MUM5tpIt?=
 =?us-ascii?Q?bNQP/EZPo7qqHsUHa27cK/414jwLuGSLM8CDeKa2QqcaclqQ/l3h5iiQPjMK?=
 =?us-ascii?Q?GJtR9yRxNGoasbeXMv9xb2PWee9y3OnJz/F9z5Ref/dtuHElxlKYx7bl5NwD?=
 =?us-ascii?Q?8IiWDoiOqWAb27eg6d5G5koJR5T3/0UYZP3Gwhklrv8txKpM18DkTJQ/EaKM?=
 =?us-ascii?Q?Q30l0KTHEPsXeOwx7yZiDd+IQfgHlBx5Bcx24n54XwMtUKQsyQ+gMPu0Q40S?=
 =?us-ascii?Q?0j5tUC/FuhPhvHMz9FFE1M6uBC40EUFZphtuLkPsLrGLV0Rzl3CaZJrjsV+D?=
 =?us-ascii?Q?e4MdEl+BkPL6W+9NhMXCeeK/1YcJST0HgDBeXfa5RyLGjAbsRDOPiDbGUrZ8?=
 =?us-ascii?Q?8gbFrN+MUX7QE6UayaJQ2xVKjn/AYTjv0gADLfhMxq9sxVroHITj3wPOkg68?=
 =?us-ascii?Q?HyjDsHBBv2Q1dbSQNqh5Daskku7iX1FdV0dJNTWFpQzAjVPycqtVfods6wGt?=
 =?us-ascii?Q?c7FopYD8CChJAGzot6fXB6Rp38dPcVEm8/sbHnm0rWfEZdZGMAwcq2rWNf9Z?=
 =?us-ascii?Q?hJriQD4dHSOqpcJUoeT6YY2HIRM56HkDCeDu398sfAPjNh6a7YDrMmux60rJ?=
 =?us-ascii?Q?jFZERUJwJMA3JElQd7CzA9s9ZIoSJAMXxGsDfcZRBjsTX4HfOzl9X9vtadwi?=
 =?us-ascii?Q?0JYk1sTA3p5KRDxjYvIeHHkEMF+I5R2pqry6dNA7UGzlqaGEKqIpzoMKhBCL?=
 =?us-ascii?Q?XsYXcR4WbbKeuChppgIKxBZVNiQEMGejLqEQkYFEiK96jwcSyBmi2g=3D=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?E8U4y5vdD1qXVPXjjOcgp+pz7rhP52UWbVQs2f/cs4lGeU7XThPw30NkUasm?=
 =?us-ascii?Q?pDPnrVkcZPm+44jEGWPbjCmAZ14O5igmYxsCOFm2aatYRhVpSkNrU6kcXbs2?=
 =?us-ascii?Q?cKgf9Oi2V7e+NV/aUCBPCtMsvAmDxawJ4Hyp209FygF/z8hWP+VGhOhicIx6?=
 =?us-ascii?Q?TYQdFB0Ky6iiVQRCXhUobVEllV8YvGsSyUaGipcocTK/z7ezlzAuzpSvfn8A?=
 =?us-ascii?Q?FK2SluhcurXmwoL3MveDHz8Dmw30AELkxKTGF1InFXSDWGrE5h7uVDMs9aZ8?=
 =?us-ascii?Q?subJfnXmBL3dzO/YKsEaG/Yz1dDlhHfkKLX7ry3qcggnX30DVkBKxDIoLJvO?=
 =?us-ascii?Q?1ldFQT6kr+RawsO5cUpuCxaLv5e4iuJorWV9diOIa81AwNHyP0GS8iQc2SZ2?=
 =?us-ascii?Q?cCim7k4IX6WxXaKhTRd4RsZRLUxU8mbEUaYNjcasFMWhrfiNixce9/8YHhAu?=
 =?us-ascii?Q?Gr8vYfA7VbBWQiJqRKXJQxQBA6M82vdpf/jdzbwvP2uKaPg3sF7VHJ0XxCpm?=
 =?us-ascii?Q?YTFzUoH7DiT3QJht914IjwFlvtqMi70vZan26B70inNwctUjltXYPNhX6gyI?=
 =?us-ascii?Q?KwLPqoXnHhop/r+4wTwHbzSMyU3fAqP15r7ZtQ7l5uhfF5IFEpavZt255JBA?=
 =?us-ascii?Q?gIwVAsEzl3rDcQnxWg19pDDkGQgv2U/N4VQ4x/UUsfSFR0ifLyYrfl++mCBk?=
 =?us-ascii?Q?5IqCwyBHqIkQ7ZPkWtmNDAFhcnTVtY0gbr+JZtAUy94GHssnghrghQYWhUDO?=
 =?us-ascii?Q?atTE6CdKTV1mv+dEHKnEu9z0C/6hev8iXMTmbstRC823wiZPSNvRAeAFirc7?=
 =?us-ascii?Q?zxdThwaykNAlRRrKis84yKXcWPFO5kHIjpOvPzVi8pXDNoEZ2czv/KDccOfk?=
 =?us-ascii?Q?TmFIoqYXR0QBra8pO5sv9FEr2bcwnUqQP1amd74ddsBoKVH+h9pP8h+yuuVu?=
 =?us-ascii?Q?jrzLa/HtF3dozDuQLIRgqapu1lVjNNXyPH1wlPpk0r2MhqQotgpocFUDz27R?=
 =?us-ascii?Q?1clEPTsR88H2TK+O65G3T7epNQhkig+LwffqtmU3HpbrHXONTANUEt21b9vL?=
 =?us-ascii?Q?NLiDSyjCWzzGb3cdtFTMgD3RXA0gaD9NVB8Z9jxREs+osnThrrqpoqv6MjUE?=
 =?us-ascii?Q?u7SPvJ1M4pqCw/IWw1wOKQ3SuMiTPUXVp3age1hJmvIw8NkJ6erD1wt1hOV1?=
 =?us-ascii?Q?InawMiyAhyZco7rGRP+a4NLeqTGiv5zpS0nWofYxWznoQX5aWBNcrIHMbgHt?=
 =?us-ascii?Q?ATO637hEcSQQtj+GQolDhiw6HxWhWeeSc2RZbnendLJ8NBieKflVMOwufPAA?=
 =?us-ascii?Q?KlRiS3NQ3qvXL6aJgnSvPPfgsGPuoExemt/Ix2E4R2bwa4cXpb2gojONaUeL?=
 =?us-ascii?Q?+xipnXcs/9eZaF1FmNpF0awUnHZlzCJHJ89x/qSNPyp6ZlWQ2a4jjwMj2Opu?=
 =?us-ascii?Q?/PZY3qH+v9Lq6MExr2N3GTvEkKbRv1aFBk3QJKSa//6d4NQYw5XDyqhuYIfd?=
 =?us-ascii?Q?dG5lNJ5GzGk9ym2gMVQFjyQp2GPmZGDBpAZ+UAPNIgbFBWEYwhiLhtECZFDU?=
 =?us-ascii?Q?VDOddfwz8EHEXP0ok/iYgBmj3CWvULEdll6RsC7r?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: wamtOwWqUCUcSrTj9+z9aEpP6jd2C9sV/rHbsnrK3/2nh3vQeLL8EpSkcYgoYQDApmEENrFWQEj4OIL+ohp8K9e3AwX05L9DdfUx6oOKIXCBW5fH40zK0XZmBpWLxB4wyjZ6I7Ggv6hdD7YNVZckRsQ/Zbj5MAnu1cxgeJLF1JydYYnRWynIsYJ2BsWmBwS6IpZETyuMbdbqSxfU0yN4tdakOGggum7Lpf4ou/ICJfwC7n5E4pzzbrkOw5vDyWouiDAqH/t4ynxl3137JbERx9lqO8OW763Ip4+FJMOVIQunGj1D5wlmpfPp7N2H5Ir28YeftfYgs2v/sApwFOqVkf0CrlXIivWzb3GxnruGvsKMc6m9EwM9JCkT1R2vtaze0iRgpAa0pm5GC3916iPDzXC9SniWgzepclo2RixaKtO3MaSqf3fnplRcu1yORCiWGZIaMFFmUYvVnRmgz4k5Rc0dy6zA98EoCbKEFb0Q5AaT5H2qABZz0nZGaqu+kmn/iSXQDVDK/VOcr/XThCon03uHAksz2e4FFc3yQ3FoGyJOz4KVfJCJM55XQhHRK5iIYkrlOSH1UyhvaqdPZLdDV2ZKoSNI+ZyyXQc5JuoacUY=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e2608598-e8f2-4fa3-ce1c-08de157b0784
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 27 Oct 2025 17:05:28.5735 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tkA1CskUqOdIWEi8uxa4lvATDjyUwh8eDt/ABA1fwh0pcdGLldZPf7Fv8H5I8amxsN6XUySQuO0S3vHtl+RNWw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR10MB4812
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-10-27_07,2025-10-22_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 phishscore=0 suspectscore=0
 malwarescore=0 adultscore=0 mlxscore=0 mlxlogscore=999 bulkscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2510020000
 definitions=main-2510270158
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMDI1MDAxMyBTYWx0ZWRfX+RNLr8gPQiOu
 VAumS5l60CkozsEdDj//eBUXUBl+P8LwRaAcJjVDfrjiyG/qhXF7fkSWoNf3DZrfoliPvYaZWn6
 McmuNF+EQS94PGKsav610yjbcZMGm4BSp4n1DAJ8GSKROnMRup9TC2gaO2wEtqVO6OcQTl3t6tf
 6YQyuTMBNZ7OQv8azPuQ4Mb8TwyTayh1VKeepEuncASE2e+O/0IGylcoWBKB8NaiqZPMMZbWUt5
 LuRe15E9CFfQ/Yy2ZMFCPoKbFG9ZBKjYetU0ghdLjhZ1TOyH3WFrV8L31eUHpisRz/iSqJVyc6T
 jfLVSVmC3plJCCKZ9MA66gUcOjvScUBtoiXK+bQOiYTaMtX93nXURxQhXebZtWQjM3LzsiUGySh
 ZqvydiWgWwgbD3ZNYBZoEOuLYdPfEQ==
X-Authority-Analysis: v=2.4 cv=Z9vh3XRA c=1 sm=1 tr=0 ts=68ffa65c cx=c_pps
 a=OOZaFjgC48PWsiFpTAqLcw==:117 a=OOZaFjgC48PWsiFpTAqLcw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=x6icFKpwvdMA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=glI-KUozAAAA:8 a=yPCof4ZbAAAA:8
 a=ST0fJXHPQlDtGy63JLkA:9 a=PQ1K0KHJAiAA:10 a=Z6YbHQy5vsMA:10
 a=pk27KbkvKqPTJX2DuAsW:22
X-Proofpoint-ORIG-GUID: 0NXJHoS_qDbH7EbsIk6taG8UB0pVZrYW
X-Proofpoint-GUID: 0NXJHoS_qDbH7EbsIk6taG8UB0pVZrYW
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>, alec.r.brown@oracle.com,
 phcoder@gmail.com, ross.philipson@oracle.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

QWNjb3JkaW5nIHRvIHRoZSBTeXN0ZW0gViBBcHBsaWNhdGlvbiBCaW5hcnkgSW50ZXJmYWNlIHNw
ZWNpZmljYXRpb24gWzFdCnRoZSBzZWN0aW9ucyBob2xkaW5nIGEgc3ltYm9sIHRhYmxlLCBTSFRf
U1lNVEFCIGFuZCBTSFRfRFlOU1lNLCBoYXZlIHRvCmhhdmUgc2hfaW5mbyBzZXQgdG8gIk9uZSBn
cmVhdGVyIHRoYW4gdGhlIHN5bWJvbCB0YWJsZSBpbmRleCBvZiB0aGUgbGFzdApsb2NhbCBzeW1i
b2wgKGJpbmRpbmcgU1RCX0xPQ0FMKSIuIEN1cnJlbnQgY29kZSBjb252ZXJ0aW5nIFBFIGltYWdl
cyB0bwpFTEYgZmlsZXMgZG9lcyBub3QgZG8gdGhhdCBhbmQgcmVhZGVsZiBjb21wbGFpbnMgaW4g
Zm9sbG93aW5nIHdheToKCiAgLi4uCgogIFNlY3Rpb24gSGVhZGVyczoKICAgIFtOcl0gTmFtZSAg
ICAgICAgICAgICAgVHlwZSAgICAgICAgICAgIEFkZHIgICAgIE9mZiAgICBTaXplICAgRVMgRmxn
IExrIEluZiBBbAogICAgWyAwXSAgICAgICAgICAgICAgICAgICBOVUxMICAgICAgICAgICAgMDAw
MDAwMDAgMDAwMDAwIDAwMDAwMCAwMCAgICAgIDAgICAwICAwCiAgICBbIDFdIC50ZXh0ICAgICAg
ICAgICAgIFBST0dCSVRTICAgICAgICAwMDAwMDAwMCAwMDAwMzQgMDAxNGQ0IDAwICBBWCAgMCAg
IDAgIDQKICAgIFsgMl0gLmRhdGEgICAgICAgICAgICAgUFJPR0JJVFMgICAgICAgIDAwMDAwMDAw
IDAwMTUwOCAwMDAwNDAgMDAgIFdBICAwICAgMCAzMgogICAgWyAzXSAucmRhdGEgICAgICAgICAg
ICBQUk9HQklUUyAgICAgICAgMDAwMDAwMDAgMDAxNTQ4IDAwMDZiOCAwMCAgIEEgIDAgICAwICA0
CiAgICBbIDRdIC5tb2R1bGVfbGljZW5zZSAgIFBST0dCSVRTICAgICAgICAwMDAwMDAwMCAwMDFj
MDAgMDAwMDEwIDAwICAgICAgMCAgIDAgIDQKICAgIFsgNV0gLmJzcyAgICAgICAgICAgICAgTk9C
SVRTICAgICAgICAgIDAwMDAwMDAwIDAwMDAwMCAwMDAwMDggMDAgIFdBICAwICAgMCAgNAogICAg
WyA2XSAubW9kZGVwcyAgICAgICAgICBQUk9HQklUUyAgICAgICAgMDAwMDAwMDAgMDAxYzEwIDAw
MDAxMCAwMCAgICAgIDAgICAwICA0CiAgICBbIDddIC5tb2RuYW1lICAgICAgICAgIFBST0dCSVRT
ICAgICAgICAwMDAwMDAwMCAwMDFjMjAgMDAwMDA4IDAwICAgICAgMCAgIDAgIDQKICAgIFsgOF0g
LnJlbC50ZXh0ICAgICAgICAgUkVMICAgICAgICAgICAgIDAwMDAwMDAwIDAwMWMyOCAwMDA4Yzgg
MDggICAgIDExICAgMSAgNAogICAgWyA5XSAucmVsLmRhdGEgICAgICAgICBSRUwgICAgICAgICAg
ICAgMDAwMDAwMDAgMDAyNGYwIDAwMDA0MCAwOCAgICAgMTEgICAyICA0CiAgICBbMTBdIC5yZWwu
cmRhdGEgICAgICAgIFJFTCAgICAgICAgICAgICAwMDAwMDAwMCAwMDI1MzAgMDAwMDcwIDA4ICAg
ICAxMSAgIDMgIDQKICAgIFsxMV0gLnN5bXRhYiAgICAgICAgICAgU1lNVEFCICAgICAgICAgIDAw
MDAwMDAwIDAwMjVhMCAwMDAxZDAgMTAgICAgIDEyICAgMCAgNAogICAgWzEyXSAuc3RydGFiICAg
ICAgICAgICBTVFJUQUIgICAgICAgICAgMDAwMDAwMDAgMDAyNzcwIDAwMDIzNyAwMCAgICAgIDAg
ICAwICAxCgogIC4uLgoKICBTeW1ib2wgdGFibGUgJy5zeW10YWInIGNvbnRhaW5zIDI5IGVudHJp
ZXM6CiAgICAgTnVtOiAgICBWYWx1ZSAgU2l6ZSBUeXBlICAgIEJpbmQgICBWaXMgICAgICBOZHgg
TmFtZQogICAgICAgMDogMDAwMDAwMDAgICAgIDAgTk9UWVBFICBMT0NBTCAgREVGQVVMVCAgVU5E
CiAgcmVhZGVsZjogV2FybmluZzogbG9jYWwgc3ltYm9sIDAgZm91bmQgYXQgaW5kZXggPj0gLnN5
bXRhYidzIHNoX2luZm8gdmFsdWUgb2YgMAogICAgICAgMTogMDAwMDE0NGEgICAgIDAgRlVOQyAg
ICBMT0NBTCAgREVGQVVMVCAgICAxIGdydWJfbW9kX2luaXQKICByZWFkZWxmOiBXYXJuaW5nOiBs
b2NhbCBzeW1ib2wgMSBmb3VuZCBhdCBpbmRleCA+PSAuc3ltdGFiJ3Mgc2hfaW5mbyB2YWx1ZSBv
ZiAwCiAgICAgICAyOiAwMDAwMTRhYSAgICAgMCBGVU5DICAgIExPQ0FMICBERUZBVUxUICAgIDEg
Z3J1Yl9tb2RfZmluaQogIHJlYWRlbGY6IFdhcm5pbmc6IGxvY2FsIHN5bWJvbCAyIGZvdW5kIGF0
IGluZGV4ID49IC5zeW10YWIncyBzaF9pbmZvIHZhbHVlIG9mIDAKICAgICAgIDM6IDAwMDAwMDAw
ICAgICAwIFNFQ1RJT04gTE9DQUwgIERFRkFVTFQgICAgMSAudGV4dAogIHJlYWRlbGY6IFdhcm5p
bmc6IGxvY2FsIHN5bWJvbCAzIGZvdW5kIGF0IGluZGV4ID49IC5zeW10YWIncyBzaF9pbmZvIHZh
bHVlIG9mIDAKICAgICAgIDQ6IDAwMDAwMDAwICAgICAwIFNFQ1RJT04gTE9DQUwgIERFRkFVTFQg
ICAgMiAuZGF0YQogIHJlYWRlbGY6IFdhcm5pbmc6IGxvY2FsIHN5bWJvbCA0IGZvdW5kIGF0IGlu
ZGV4ID49IC5zeW10YWIncyBzaF9pbmZvIHZhbHVlIG9mIDAKICAgICAgIDU6IDAwMDAwMDAwICAg
ICAwIFNFQ1RJT04gTE9DQUwgIERFRkFVTFQgICAgNSAuYnNzCiAgcmVhZGVsZjogV2FybmluZzog
bG9jYWwgc3ltYm9sIDUgZm91bmQgYXQgaW5kZXggPj0gLnN5bXRhYidzIHNoX2luZm8gdmFsdWUg
b2YgMAogICAgICAgNjogMDAwMDAwMDAgICAgIDAgU0VDVElPTiBMT0NBTCAgREVGQVVMVCAgICAz
IC5yZGF0YQogIHJlYWRlbGY6IFdhcm5pbmc6IGxvY2FsIHN5bWJvbCA2IGZvdW5kIGF0IGluZGV4
ID49IC5zeW10YWIncyBzaF9pbmZvIHZhbHVlIG9mIDAKICAgICAgIDc6IDAwMDAwMDAwICAgICAw
IE5PVFlQRSAgR0xPQkFMIERFRkFVTFQgIFVORCBncnViX2RtYV9nZXRfcGh5cwogICAgICAgODog
MDAwMDAwMDAgICAgIDAgTk9UWVBFICBHTE9CQUwgREVGQVVMVCAgVU5EIGdydWJfY3M1NTM2X3dy
aXRlX21zcgogICAgICAgOTogMDAwMDAwMDAgICAgIDAgTk9UWVBFICBHTE9CQUwgREVGQVVMVCAg
VU5EIGdydWJfZG1hX2ZyZWUKCiAgLi4uCgpMZXQncyBmaXggaXQuLi4KClsxXSBodHRwczovL3d3
dy5zY28uY29tL2RldmVsb3BlcnMvZ2FiaS8yMDEyLTEyLTMxL2NvbnRlbnRzLmh0bWwKClNpZ25l
ZC1vZmYtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+Ci0tLQogdXRp
bC9ncnViLXBlMmVsZi5jIHwgOCArKysrKystLQogMSBmaWxlIGNoYW5nZWQsIDYgaW5zZXJ0aW9u
cygrKSwgMiBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS91dGlsL2dydWItcGUyZWxmLmMgYi91
dGlsL2dydWItcGUyZWxmLmMKaW5kZXggNWQ4ZDljMWRlLi43YTNjNWEwNmUgMTAwNjQ0Ci0tLSBh
L3V0aWwvZ3J1Yi1wZTJlbGYuYworKysgYi91dGlsL2dydWItcGUyZWxmLmMKQEAgLTM2MCw3ICsz
NjAsNyBAQCB3cml0ZV9zeW1ib2xfdGFibGUgKEZJTEUqIGZwLCBjb25zdCBjaGFyICpuYW1lLCBj
aGFyICppbWFnZSwKICAgc3RydWN0IGdydWJfcGUzMl9zeW1ib2wgKnBlX3N5bXRhYjsKICAgY2hh
ciAqcGVfc3RydGFiOwogICBFbGZfU3ltICpzeW10YWI7Ci0gIGludCAqc3ltdGFiX21hcCwgbnVt
X3N5bXM7CisgIGludCAqc3ltdGFiX21hcCwgbnVtX3N5bXMsIGxhc3Rfc3RiX2xvY2FsID0gMDsK
ICAgaW50IGk7CiAKICAgcGVfc3ltdGFiID0gKHN0cnVjdCBncnViX3BlMzJfc3ltYm9sICopIChp
bWFnZSArIHBlX2NoZHItPnN5bXRhYl9vZmZzZXQpOwpAQCAtMzkxLDcgKzM5MSwxMCBAQCB3cml0
ZV9zeW1ib2xfdGFibGUgKEZJTEUqIGZwLCBjb25zdCBjaGFyICpuYW1lLCBjaGFyICppbWFnZSwK
ICAgICAgIGlmIChwZV9zeW10YWItPnN0b3JhZ2VfY2xhc3MgPT0gR1JVQl9QRTMyX1NZTV9DTEFT
U19FWFRFUk5BTCkKICAgICAgICAgYmluZCA9IFNUQl9HTE9CQUw7CiAgICAgICBlbHNlCi0gICAg
ICAgIGJpbmQgPSBTVEJfTE9DQUw7CisJeworCSAgYmluZCA9IFNUQl9MT0NBTDsKKwkgIGxhc3Rf
c3RiX2xvY2FsID0gbnVtX3N5bXM7CisJfQogCiAgICAgICBpZiAoKHBlX3N5bXRhYi0+dHlwZSAh
PSBHUlVCX1BFMzJfRFRfRlVOQ1RJT04pICYmIChwZV9zeW10YWItPm51bV9hdXgpKQogICAgICAg
ICB7CkBAIC00NDEsNiArNDQ0LDcgQEAgd3JpdGVfc3ltYm9sX3RhYmxlIChGSUxFKiBmcCwgY29u
c3QgY2hhciAqbmFtZSwgY2hhciAqaW1hZ2UsCiAgIHNoZHJbc3ltdGFiX3NlY3Rpb25dLnNoX3Np
emUgPSBudW1fc3ltcyAqIHNpemVvZiAoRWxmX1N5bSk7CiAgIHNoZHJbc3ltdGFiX3NlY3Rpb25d
LnNoX2VudHNpemUgPSBzaXplb2YgKEVsZl9TeW0pOwogICBzaGRyW3N5bXRhYl9zZWN0aW9uXS5z
aF9saW5rID0gc3RydGFiX3NlY3Rpb247CisgIHNoZHJbc3ltdGFiX3NlY3Rpb25dLnNoX2luZm8g
PSArK2xhc3Rfc3RiX2xvY2FsOwogICBzaGRyW3N5bXRhYl9zZWN0aW9uXS5zaF9hZGRyYWxpZ24g
PSA0OwogCiAgIGdydWJfdXRpbF93cml0ZV9pbWFnZV9hdCAoc3ltdGFiLCBzaGRyW3N5bXRhYl9z
ZWN0aW9uXS5zaF9zaXplLAotLSAKMi4xMS4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBn
bnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
