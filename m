Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CA93BCA0EFA
	for <grub-devel@archiver.kernel.org>; Mon, 25 Aug 2025 14:44:01 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uqYPj-0001PI-LD; Mon, 25 Aug 2025 10:43:15 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uqYPf-0001NK-Re
 for grub-devel@gnu.org; Mon, 25 Aug 2025 10:43:12 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uqYPZ-0002ty-6a
 for grub-devel@gnu.org; Mon, 25 Aug 2025 10:43:11 -0400
Received: from pps.filterd (m0333521.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 57PClLn9025858;
 Mon, 25 Aug 2025 14:42:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2025-04-25; bh=M6C9Quwv6468onGb3I
 kNT/9YNsiyRVeLWVqiwMItbko=; b=ZILpgCxcRxf4fqgwc0MrdKWmXlnJyN2zGA
 J4a8qehmG/rimFyxxk+H1GIlaYqFcXXzkJ6AkzKdkX6p5V98FvItUsjR9Ttca70f
 2S88BOUQ4tTHtUowUh/4RJU69eJe9sehwoWDyA6IbOVIirU5NnSDB0eKEKQfXi7q
 bqoIHVfJeX2lhzjqSICeivlNgnFBQleiQx+8zX14Jho9NYIqkDWkHTXfrQbnRLET
 j+ZaVixhKtOOyfvGY9OajDOdO3esY7g5FflKNownCmfhawrjkeMO3IJ2rY1TBuOz
 B8ndkl9b3knaQvcCGLXI5lnXLNAGQBKcuEXQsfuj85WG+rxzyxGQ==
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 48q4jajd6f-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 25 Aug 2025 14:42:59 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 57PEFamT005001; Mon, 25 Aug 2025 14:42:58 GMT
Received: from nam10-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam10on2085.outbound.protection.outlook.com [40.107.93.85])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 48qj88ja12-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 25 Aug 2025 14:42:58 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bl5WFfj1UfJcPqJXPRmkJh9gz1tUumBTMXvMye7HheQSpZC78sxWeeYCq3a0wOgaCacT0ihEiXldlKYHjivCTTDKxCTYTVrwj+2V5pwkjMnsQfyNB4IFY5dNk3su/jNACMpKE+Zw9O6HeI9yF5IcAhGyV5ASl+x9/fbBWO7Nak6/oUR+WUKnNoLi3rTJ7GM2rGtC2PvCEeeiUcTY64anr3ZGzTD7rTxLIC32IrO6H75gVT2oJO8u4cdXpxK/3wPVssbAGiwkxUjxCxuqUawiSDwb2thc3aqrj7npEfHLrvP+EOKAtXanQ1DgAeW8lxpJGGCUadxbcmTYbQayM9dMSQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=M6C9Quwv6468onGb3IkNT/9YNsiyRVeLWVqiwMItbko=;
 b=jCdzBi7njeBCaLjX3zPHzMcN/iNo8OAE4SooYEnJB2OGg/FA5E1LqcJt8LUKFZXfMHZc88oGgsO44YQQSU4X86NI8Nf59eT08UglWhN+cRwjC4VPMwzGfSGC9EIGlHVezpgDSgZRTT9QMyr7e8VgbKAiF/OKDcbx/X7BMIZvb761/E0eL0t6AmVaHAlcDSO5A0/IjPzmWUjazKGv+x17YtoEf2SThNQT/ddPLiG7Nr9J8grm978SS/676W/ddkib17EVnjPQ0n4kG9yOhTf65s5mpcInLxJm7U3pXBLizuEK9KLNG4Zewf5JKEGceO4QCeWOKBDy9MJjU9yfGgr06A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=M6C9Quwv6468onGb3IkNT/9YNsiyRVeLWVqiwMItbko=;
 b=xj0dTq7J5bBaayVQmR1PivIe4hb0wiB9/BrSUctmZ9D3t8zRgofIyMtwf8DDwg6+gfBE66EiEQKPVze2sA6g7g7laCtaNBaNAqXiY03YI72RbUt8wDdesDT1AXFd5AZJ1QoUrsVT0JoCh7oB7K8kwBBMHwgYgqdnwwK9TIBWp90=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by PH0PR10MB5594.namprd10.prod.outlook.com (2603:10b6:510:f6::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9031.24; Mon, 25 Aug
 2025 14:42:55 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b%4]) with mapi id 15.20.9031.023; Mon, 25 Aug 2025
 14:42:55 +0000
Date: Mon, 25 Aug 2025 16:42:50 +0200
To: Andrew Hamilton <adhamilt@gmail.com>
Subject: Re: [PATCH 0/2] Document grub-protect Dependency and Cleanup
Message-ID: <aKx2apZzecszIMuG@tomti.i.net-space.pl>
References: <20250823230918.157344-1-adhamilt@gmail.com>
Content-Disposition: inline
In-Reply-To: <20250823230918.157344-1-adhamilt@gmail.com>
X-ClientProxiedBy: WA2P291CA0001.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1e::20) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|PH0PR10MB5594:EE_
X-MS-Office365-Filtering-Correlation-Id: bbd1bd80-15f6-476e-4cda-08dde3e5ad9f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?oY861X71MBSU6+WVf8sr9SPr+ISlDu2C2AV2R3RrYm6sPU6oM6m98DHUW3w8?=
 =?us-ascii?Q?++GtC8Sh9R2BCX2zwr8ekOWSm3ZDYVHoA3jvZgaK1NAZImw2ZVXj0V9LF8fA?=
 =?us-ascii?Q?Tva0qcUvcOUTjRI7KMzpiCtNm5aBc4JVFch3FvPoWOTXw/p/Njj4KB5XpgLM?=
 =?us-ascii?Q?Bvs4J2GNkpwwI3e8we6B9txW1nvoeVC+hFB/ddzJyN3IGE+YqL7stb+Yo74G?=
 =?us-ascii?Q?p7x/PPbVAe1A5xddnRHNl1/GDBo7lThgfZa02+3ktvajhysM8WzqCHVXgglr?=
 =?us-ascii?Q?V2x6H3i77Pt/roQbeNutdkhmDVJa528KM9TJR1M9yQSdRmRhGhm/0wiKqDsi?=
 =?us-ascii?Q?EiJx17nosVmPUlECz3tbYO6dC260qfToxpcETmKPu6HtFuQ0zg1gPdPZHnzf?=
 =?us-ascii?Q?Bs5qs9kk46tp/jElslF52MDTwz9nf+Y4EWtr/J8lTq+N6SobNFRLQbkzVmXP?=
 =?us-ascii?Q?mzTYjf/AM8/NXzJxvebA6bmqUmORuM6ChfGCaaGjSCM2xvJEIK++sGW083HK?=
 =?us-ascii?Q?tdpfo/qYFaacgfgWsLluyLdyxh71GnrImN2uDeAmv8mawuIt9DJ8XBb4fM9y?=
 =?us-ascii?Q?ejcrEv7bXlmFgayWCJcUIp8ubLXCN1Oicec59JJLRtaCCkl7ls/F6iYAhXEe?=
 =?us-ascii?Q?IWWsVFjI1PabbAnIPU3UTlfl3PFC6judvJoIImuj/hS2zNn3yt2B3MRT+G8v?=
 =?us-ascii?Q?+F+MxL4XhQpYM7lTVYsSZVfN3nhz7KFw3Fe0U3IgfsvCjcZOQhqDw+NVXtcV?=
 =?us-ascii?Q?vMEiasVFJEnMbeXxfZUNiA2qJ1Rz+2vY/jXP/NgJkMLtvJPGJbO8tbacjptR?=
 =?us-ascii?Q?NawHe48aUWA4Koh2pL4Uask4A5dmSxxtBDbddTXBQkhTCWyDZwDZI3KSnD2k?=
 =?us-ascii?Q?hEFx0Q0VvvXrSg2Ck9kP4ZqKYOAm+lYFCmYSJ78aQDGXPN90MfwIT3PU30M0?=
 =?us-ascii?Q?zp7j/MZioXfMUWsAiU3PtWW2smsB67Xum8ntaOgLTdm4zsNkosyThCvuym6S?=
 =?us-ascii?Q?pIyq29nRe7bwPzrPRC5y4VDWgDsro5JVpDq0IeEI0hX2d0h1ilMHhstLWeT2?=
 =?us-ascii?Q?ZiuMAhqq0U++miIFnYHXWMJU/EnfNhvGv1MdaKsUoQCRdGo2PkNDuxLAuXiG?=
 =?us-ascii?Q?F7Z+9/ClJfPrD/2Jy/wmV/Mkj0/591hTL5N/Wr/jf/V2UL7LkJ5jCOm41BVo?=
 =?us-ascii?Q?0Poclln2mbm1cQ7/rgheRhszESyypQR02ye2Uav5eZZj7QfbJbf6gc4h2Q29?=
 =?us-ascii?Q?Ccrx3mv9L71bGljMxIpPp8vuP5v0/uVzU3aVW6PW87NWSOqL8O5fcyYHPAa6?=
 =?us-ascii?Q?P3CcnoKwjaBX3senLlRYAcyRS11qpaY3W6bzhxDp4KFB4DdYkyRJBKLf1Tfb?=
 =?us-ascii?Q?zLSbxJdhFBtgMS7qH4CThFebm2S4vjYJTRjQ/p1XFPDvzArgoQ=3D=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?NBgtPjOJ6ggl5WnQpwgVNsgK795baGyiJQPgBIBAnukS0euCg4X1wvzgWtEt?=
 =?us-ascii?Q?lfWxjVitDapADQGS+Q1fI7pe9Ae9E9gGtsaPGhgz/0p6OsnT4LNt/MbcRIGC?=
 =?us-ascii?Q?jykczHJIGmJwOOT32S/jLNfXciEdE/jKfEQsz82q1Zq3dWS7PZYbLVmB8eP4?=
 =?us-ascii?Q?C+AkZC0O+lKnCzjRaLRb6/WUWxKrhP1sb0xeETbzdl3tqiREzWuxzIi+od9d?=
 =?us-ascii?Q?FKtW9Oemjx7oks1+mHq3EUmAlpb3XV6Q8ZQFpdZI8MxZdIftpF+SSjGd7y3/?=
 =?us-ascii?Q?vRNPxzs+t06vSDn70xqRNszMsXfMl9U46xyI6xt7PlaShNXtJ6Rj/cTPHYEU?=
 =?us-ascii?Q?+E9KpagXdNw89Akex/736fE4utoEP1y0ydSrkfdeZRgKNfZOGI9GgH3eJZgl?=
 =?us-ascii?Q?za6asxeGj4BUooFHKPInE8TANSUJfjK8zkHWp0cOohkEvf8oodzu4/n5vfD5?=
 =?us-ascii?Q?YK+zzpEzWR+4ywJweRaatCEoJCbhv31mgR0PeVErC06V1UwuEF8gm1wHHR5/?=
 =?us-ascii?Q?3yaS15jZ9UaSb2HfjBdf1cqch4lhHqbxymlpu3D3Ai3xoKBfo8UXHGqzdgHK?=
 =?us-ascii?Q?fMmp3HghfyoUCyUZuKbCMVJMipUfszaEL4KSJKK3LUzMmZsOrW4L3pB7Zm4Z?=
 =?us-ascii?Q?fCcFjTZJ/2U6YV3ymgshjkl5+NcXN/BXgBVTtWYMRTbDL0sOGERC3gekc95U?=
 =?us-ascii?Q?T+6rbI8mI1cyHJHDJJkGgWUepwdW2iFjGe/pkeW48ukbJAFN9yUUAFa0IK4c?=
 =?us-ascii?Q?vMMAz7OlGgrRZW2yuC/kh3XaA80k1eXXubuyqZUU0jeEcHMuj7KZzuShKBKA?=
 =?us-ascii?Q?OuOSwFskG7PWNfj2Nm+7R4W19wXG+CBcIdz3e/FtgKFnXvPo+hK4hdao+eGV?=
 =?us-ascii?Q?Y+BZdUHtcCcU3P3gfGDyHIhKKFIvWFBX2jf87zHZvavYN1SU4SxBBbgf5EmQ?=
 =?us-ascii?Q?SokVpZaohW0gPU1fkgf5lAzKvdgcKUA0zXKL8ZsUGw5vQgfeGAzF8Tphtw4F?=
 =?us-ascii?Q?pj/R+gY80r6gaZUzm7vqAwMGZjAXSXdyxrR199Oo5F+kUNeThTLluLgsob1t?=
 =?us-ascii?Q?Ua6Uxz4SNV47KD8xKBRNbZi/IfK/2Aurnj4PI/tUdvnWyBA9HsaG9+F9CXxH?=
 =?us-ascii?Q?NJlw+o/hF1rRLyfnD5OOXOv4cW+Ho2Xloe20ZZQ0pw6hEaHLC45lzMI37RVw?=
 =?us-ascii?Q?XI/HC004vSASDOi1g7NLets6aSCZ/12BwSSxFFBp7tccY9c/di4Y9/ieVZW+?=
 =?us-ascii?Q?DutsHngRzHlCsrQ7oRZxovD+v0Fp4mrw35M5b4NGklbRduJY8XL+HMH8wOLI?=
 =?us-ascii?Q?8TMff38fBA2PZLiqUu0//7qyWsj/F7/dawx92jNDS2ip8BL7ugBMJ1Fuwfuh?=
 =?us-ascii?Q?+AtNXG7L9NtLC/URgiBLJowpguo0YfqyuNcVKKeIlYOFW5asWKl07A6C/x2y?=
 =?us-ascii?Q?kpa1Q7DAuwnBmOdeFJVXQFFS4LnqDKfWFdGRFNo6T/7967ew1hXy0auvfgWZ?=
 =?us-ascii?Q?OEEGEKWuxi0+GWAhmOB9k8JaXRezJrkpz7sC5c3sMi8elVYENvcdXkhjTwrD?=
 =?us-ascii?Q?5BYcJyatneyRpRjQTWLMy783F5iNLq9hjUj7b6Fn?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: XhXiVmXDwXSPFsZj/eF/P47cXJQRTE6+ouApIoj44ZfMYyonjbY3q3hSs7hsQ3ItsEHZZPQh1F/U/q77++RSdXVFdfRA2SaEL+2VkVQcQTKXzp6J3/vmFoC5Wrqgxy6NjhwbWQa1TD4RVPmoNq/zj5QGDDBFEmrULhSX4ds8YP0inMT34h5YCbYWKRFeZdgGa7YQrBh5zbojzTshcCFfhlmSGfkNYvPBYyxjuIJ4ZGHK3nt0lw2EbeOhQrU3g4p7rVBl7eWPhCKGfIK2ARRCI1UmPb9PT3mLqoCdiCkKFvzO8YsqcjLPnCszIcmey6M27urOIaqIxZ2NzYImvy0TatE2z2IOoMO/Wdlsi664+ha6W8z8VlPypk7XwEvEbiFJ5Y1hr0j5GkIm9neYOUaZ2hGjI+Je1MYxROqn49wkH3uKT/xrRLbfeBPo2RnaXn9lHiNv1kLAtJ6DKz1JLJS/Ef4l5bhuZszWRA3MmbVEmCt0dqxTJgmyW2sPXwF8st3DXT/a3pOYUZfIClIJLGq6tht/hYE+zvnbFDyPM7KRcDLUcVSP0BixCWoNzofxWpDhOCAc1fqz89FvNvM9pPnxMGQ3GJ/pSGqbUEVlPiGs+Vs=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bbd1bd80-15f6-476e-4cda-08dde3e5ad9f
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 25 Aug 2025 14:42:55.8302 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FMDJ5r5XfE++HHam9JzMTTXZ/jA8+eJjne1V086UT5Y/KYYdjds0VY3CLlgnTRnJdZZzN8QFNg5Q0b6CGmURqw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR10MB5594
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-08-25_07,2025-08-20_03,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 suspectscore=0 spamscore=0
 phishscore=0 bulkscore=0 mlxscore=0 mlxlogscore=999 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2508110000
 definitions=main-2508250133
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwODIzMDAxOCBTYWx0ZWRfX6AexQkEyWcIj
 ymqQgqgL1uEFFiyJDuTUxRT5DdIOqni7C9Lj/AN3Cv33mz9imShd23SDXw00wk4HW8O/8AUg8Q1
 71oYsf+hyt83G/V4mWREA324dqpECt/+BN9+1kS9D3G81fy0ZtpsfeUI617o7z7disLlWMZzFuA
 eVHsvEZbeUz8DvsHd/xlWIoF1d9sh6oVTmFAZOPinDWGgk13ZWwIt3OkFsdDfhqDWtQnSy8x5nx
 4xiKtL2j2bOGWu+6CqTTixVk8kLInHSYQakr+o1rTc0I/wVeEMgknsVNcBr6mrlNXIIi9jBd32q
 8U6FL8giAuPgPq1Ky4dHZQY7A6ADuAoaeQlUL0DCnBp+5H1ZDsheD/9iJnE8E2M70NsfWj+6cGy
 FHCHx6/mkQ+ziN3zHd5gVx/pq43L4w==
X-Proofpoint-GUID: WiCWzM7WBV_uXFGq9GURnM42th0Dcp9v
X-Authority-Analysis: v=2.4 cv=IZWHWXqa c=1 sm=1 tr=0 ts=68ac7673 b=1 cx=c_pps
 a=zPCbziy225d3KhSqZt3L1A==:117
 a=zPCbziy225d3KhSqZt3L1A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=wKuvFiaSGQ0qltdbU6+NXLB8nM8=:19
 a=Ol13hO9ccFRV9qXi2t6ftBPywas=:19 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=2OwXVqhp2XgA:10 a=GoEa3M9JfhUA:10 a=yPCof4ZbAAAA:8 a=8MtKy9FCbhJrXYrbJTcA:9
 a=CjuIK1q_8ugA:10 cc=ntf awl=host:12069
X-Proofpoint-ORIG-GUID: WiCWzM7WBV_uXFGq9GURnM42th0Dcp9v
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gU2F0LCBBdWcgMjMsIDIwMjUgYXQgMDY6MDk6MTZQTSAtMDUwMCwgQW5kcmV3IEhhbWlsdG9u
IHdyb3RlOgo+IFVwZGF0ZSB0aGUgSU5TVEFMTCBmaWxlIHRvIG5vdGUgdGhhdCBMaWJ0YXNuMSAo
YW5kIHByb3ZpZGUgbmFtZSBvZgo+IHRoZSBuZWVkZWQgcGFja2FnZSBvbiBEZWJpYW4pIHRvIGJ1
aWxkIGdydWItcHJvdGVjdC4gQWxzbyBjbGVhbnVwCj4gdGhlIEJVR1MgZmlsZSB0byBqdXN0IHBv
aW50IHRvIHRoZSBidWcgdHJhY2tpbmcgc3lzdGVtLgo+Cj4gQW5kcmV3IEhhbWlsdG9uICgyKToK
PiAgIElOU1RBTEw6IERvY3VtZW50IExpYnRhc24xIE5lZWRlZCBmb3IgZ3J1Yi1wcm90ZWN0Cj4g
ICBCVUdTOiBVcGRhdGUgdG8gUG9pbnQgdG8gQnVnIFRyYWNraW5nIFN5c3RlbQoKRm9yIGJvdGgg
cGF0Y2hlcyBSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNv
bT4uLi4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8v
bGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
