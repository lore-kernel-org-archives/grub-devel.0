Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 68C03C3ABDD
	for <grub-devel@archiver.kernel.org>; Tue, 20 May 2025 16:35:02 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uHPv9-0002kC-M5; Tue, 20 May 2025 12:34:28 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uHPuq-0002hR-Rb
 for grub-devel@gnu.org; Tue, 20 May 2025 12:34:11 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uHPuk-0003Mv-Pe
 for grub-devel@gnu.org; Tue, 20 May 2025 12:34:06 -0400
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 54KGRUMV005424;
 Tue, 20 May 2025 16:34:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2025-04-25; bh=CXbL+GN3X9gb+p7L1/
 elhWfhQ3zNvnA2vxI7R71C4eg=; b=FylRu0lvwZGBNgZ8rQOXs6CvP3xwhnxiSP
 uubx9tZrs229hHgD3w4dIxyftEu2nIBWGX+4jsk6N78wDoWoSLW1KF8ztxRSc9cK
 YfM6BuDG+cjAkllNR2nAEA4IsDBIRyeRGyPVy3aFT2dx8f1xBTLVXAwelV3ctrOD
 j2edHAuvHYrkALNsNZLcqPKl4FFwjpp3wMms3SrGk9fwZZLXZ/YyBqLXLItKKVqj
 VfqMYu0g/kbB4MQ+X1L+wHjdO5jMn7QUpsiDw3Hi8WfZRwXFr6Ql0nstcqPQzF0E
 vpPRdOUO0HUoBpKYPhvelPan+tbbzoy8JkJJw2RvzhK93zl2c4Sw==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 46rw9180gt-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 20 May 2025 16:33:58 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 54KFYQGF015799; Tue, 20 May 2025 16:33:57 GMT
Received: from nam11-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam11on2044.outbound.protection.outlook.com [40.107.236.44])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 46pgw81b0k-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 20 May 2025 16:33:57 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HqLcgeNx2VZ+ZcYwD0OzIV87/opnJ095BJqk+iT5xqDrfdeIGoNLFdnNnx9/jfX+wzMHDUfE1OqlxTRh0GXMACdy7Jnwxvrfyz+QXMCHmgzXxM0xHcLS4KidyISKb4ynLrESxYW9iIEbLaQyfVC9m60EYVLp0VqqKZ/2atIrJzQGYpqd43WUadjFzIhCb5bE2CcHpbRQTz6XZBuO+itm8pOp7zEqlNg3BgraO7p6H7OukNLTUW675+//xispT9xN6J2D7rh/NP+oKhe8RRv55RgZeGugBBZdW2vubsEQudmYT/P3d3l1u+VWniYCQ/zPxvW8EtJWZAuXt6uj/K/4zA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CXbL+GN3X9gb+p7L1/elhWfhQ3zNvnA2vxI7R71C4eg=;
 b=zRarhZcVdSQi+DOCu2nH+uLjou1rEG7GMfzZgP+WdzfhShdvFpGrzOO5vSptM8YVnAde9tLdYYOEkHCsrMgq6DCYeJSsUaAZRXnedpW/rh2UsWk0uNxjzP3uAUM1co/PgSBDyst3OZyv54LUwv/SC1n9REx9IrFsLbLnWJfKEvJyCgEwNLrgAPlQqCh7jws8X+b0ftdJCpMnlvViZXsoFnGdmw18Nk9ywpBkD2iuUN1OMe6No6ZaeniLjIwZwF4S70aw7uirr+bmfTtus8gS8gDwp5ANEeOmy1P4gyYx/DMlt4InweUR39/BSnVlwlkloCGIz6wAvpgUNUseZLqwEA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CXbL+GN3X9gb+p7L1/elhWfhQ3zNvnA2vxI7R71C4eg=;
 b=mM4NUJD7KqjO09RDQ0SFogjiYEXeG1Shf1tFdvBMnWVqCea4FdZgnc3lLivM8SSL8qCQkNUxwn9BzqgOyvruvgjHu4P4euiuO85s/3drxe43ZjZ78YZzxSZVcaLeOFyrSGxmHBpSu4q7+OW+zPBmNvJUPTF5irvygUR7eXXoFPs=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by SA1PR10MB7699.namprd10.prod.outlook.com (2603:10b6:806:38f::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8746.31; Tue, 20 May
 2025 16:33:55 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b%4]) with mapi id 15.20.8746.030; Tue, 20 May 2025
 16:33:55 +0000
Date: Tue, 20 May 2025 18:33:50 +0200
To: Andrew Hamilton <adhamilt@gmail.com>
Subject: Re: [PATCH v2 4/4] fs/ntfs: Correct possible access violations and
 hangs
Message-ID: <aCyu7s1Ff2Q+GML3@tomti.i.net-space.pl>
References: <20250520020318.24602-1-adhamilt@gmail.com>
 <20250520020318.24602-5-adhamilt@gmail.com>
Content-Disposition: inline
In-Reply-To: <20250520020318.24602-5-adhamilt@gmail.com>
X-ClientProxiedBy: FR5P281CA0025.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:f1::20) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|SA1PR10MB7699:EE_
X-MS-Office365-Filtering-Correlation-Id: 2b981b31-9d07-42bd-a552-08dd97bc1cc9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014|7053199007;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?/4EK3BxjNLkpBhj1WgLEU3rIhLnPbebPWSr1hZbY2lTTPg4FFlOQO3hfAZXB?=
 =?us-ascii?Q?kfuXvuq7E/hLfIdUYMMQsYUcxZ66lDivL53Et0q4ms8qfDX6/MYyuTVakzyD?=
 =?us-ascii?Q?YEAUd9x/wnJW4X1z281dIh+8GXGWfOIAFw7DoPK9GBEsuzrQ2Rvg+75RVGgp?=
 =?us-ascii?Q?j2rZPd8mZm1aENI2i6lDsDRZS46YQFnVZUnQnJOZcqAfvt+cCfnKxD9Ub+4I?=
 =?us-ascii?Q?2FWRj89SgwEt7fyPlFn79M1oxgHLJaoefPx8a2am6JoAPVzGLAxoBvfGfK2O?=
 =?us-ascii?Q?P8skdSrRF74ZiPWqxvVG2m5SlRJuCTxXJNbWnV6cwVkOS60rGKcemH9umTPl?=
 =?us-ascii?Q?q+ta/IVt19XjmJymVOgr3ZJvH5/OvGRFEDUAf3rnCnOUC8kU82VPumv7yfZZ?=
 =?us-ascii?Q?ELFNUSxEdozPut3xs5j01t6vHtM4jsshx3yf4pT1DdDOeyEtvcVMxGnzfhQ5?=
 =?us-ascii?Q?EfXT4m9WAzytmfftqx9JIPOZbL6AYakfdwOsCo2Or2p/sOZUMUDM43iVe4ae?=
 =?us-ascii?Q?LTZgkd3OTUEYWL5FMCtHgilDQO0DCPDZ9bSmUOKoelNfz7FUkGMiv93EI7p+?=
 =?us-ascii?Q?PQRsDxcWyhTEjvvzmuPtCQTKD8Iv7pB0spN8keVq0q/+nDmhMgX0PolSL2mK?=
 =?us-ascii?Q?vnMIbilTpWG9EzHJmKdedbGq7dkOcbo9Bh1xN7Y8OutGyMz3349343i5oYgy?=
 =?us-ascii?Q?Wv9TMdNufyAQNoaVFjExKkHZKdboLFGwN0AsGYuQNt89pMoIqqClsP/rtwwj?=
 =?us-ascii?Q?8KTQkunxgPTmC0zA9Dx1f49zQepDmnjAiTYBx4Q9XdwGskrKYLUI6JYnuAR6?=
 =?us-ascii?Q?tUw1WYKpNDCHwG9elkRn1gXAhhi2QS87gd40uuEEaT5q80Y/h4xWPkxrUCA9?=
 =?us-ascii?Q?6SKRiSscWuVo7yqABbTP1Url+6Ityx6vil2PfkNj+Q44EvXgZZsOjBf152Mt?=
 =?us-ascii?Q?hGijR9jPgYyGIaQnmGZgJbs24H9ZF5uraY2gq6X+HFDy2m/2zVM9FL9izZyO?=
 =?us-ascii?Q?kJFOIkfGL+HdZPGu7iXV8Xhnv1ZGKd1f/fvUTD6CJxtPegdzVZ2ZEJ+NtRso?=
 =?us-ascii?Q?u+prI32HeiCANOEMFItsslrV5f78Ni8wFg+R8tIgfJKOxzHwxIxeLADQj6SG?=
 =?us-ascii?Q?wdX5AxOs8h8cyZEItoqrTcuJdaAoncgYUWChgB7sUOkNVs1G7iXF2mr8zhWe?=
 =?us-ascii?Q?fyQNNJ2C7zQBy+/c0qmsY+zcg0QSz6totp9Q1taA2ug1XVpnZLQazKSA8bQ4?=
 =?us-ascii?Q?DgjrT/+tY5ace107hVZiXuZPm1iiEb7AKmWZmNlwYjLj09mlO2gv3F1ttpau?=
 =?us-ascii?Q?1JevfH9OLl34ap7cp9eWnrxW65vIVpLA3TANeQd+qOw+wsKglG/VmotmTIGs?=
 =?us-ascii?Q?VzzW9CiST4T0Kqq00zxJFjoL4g/iQARydtNDvUjocc2JaiGLZw=3D=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014)(7053199007); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?iRMANOvp8R5vIFHB3EaCJ/BnJf6tW2/bukwRostZUb29xml/s663L0CUowLz?=
 =?us-ascii?Q?A3JNJemQj4Z6EsJeBc6UEf+ReQz6H1kfqNRp7la3lp+a9PT2PXRdQq4pxv8a?=
 =?us-ascii?Q?OQy1rZ5q9WWBMmnTlyC5HzHDxBwIlHutk/AuQQWugUfsVm9rHazk5+AjMDYl?=
 =?us-ascii?Q?fNasEMxtPHQA7nJhy7qqs1Um8oZWOBpCAjSbVPNeZ/OkNRi9+DvjQga4cXpd?=
 =?us-ascii?Q?QYgpb3UL0gTc6CS8iTrkDldRxPAJ1m1ZnChoKiwmVRmg7ShO+C1ns4NYwffZ?=
 =?us-ascii?Q?/qcteoy9NypWEJVzBu5ZuAwEr/SOW/e9ieujiKYHyJ2qwEofAMXavw7NVaN9?=
 =?us-ascii?Q?o1UoMjtPc9j64+JhBSOgmiKYk1zdqKv+JvgfEi2kFOMku+DR2Ppl9OId9W+b?=
 =?us-ascii?Q?HsmtyGBp9uhl+l81lY59XjHH+mn2j3DKHTp8pFEW4K9PkM9KvyFIgc3d7c5t?=
 =?us-ascii?Q?vBiZU6oGm0owulmqyCyg0DGBn1d+R4Sc8HDIH1WgXY+lu3YytMXSlGl3QwJL?=
 =?us-ascii?Q?NSzrWDSHAXdFIjYCoijHwxxnpUZjrcCrbTrln/s6OUnygdZeAgfbkLxVMEPm?=
 =?us-ascii?Q?y9rjzDnarFPS0qkjFyJCP8HT8D929FcyepuX3uLeD3kgFi/FrzlyqvddLaqd?=
 =?us-ascii?Q?5WtrAvCBNTBlPWlfRB7h/lAAclStDw6PX1qdv+MQ67H8ALK9YwW6AtJwXNMz?=
 =?us-ascii?Q?FGRD3hYCMK5Nl3zIYXn7RGG/coOKE7KCH4s3/LMIPruoMyf/nTjctGcUgO6g?=
 =?us-ascii?Q?7vazRmSgawyUW1TKqb8YfWPuhopRHWT3cChgWDEIfbyLGwyaT4I06YkcZicB?=
 =?us-ascii?Q?n0N/57EP4OdIva9WUIPFr4o3W1XW1PM5wuBxAw7SdEUJnqS3UQm0SVX/VMR1?=
 =?us-ascii?Q?zQQOnipzIi1GhGarSyk2FYuJq3yeti9g3FH4pp6TE8rNFInrIH5IvAlTxZ0b?=
 =?us-ascii?Q?6TlVQWPI6sq9QrfZ9FM1iq613TkDREffPmsRnWPu9zdt5pwynYc8liyCiGP/?=
 =?us-ascii?Q?qd/aSGfE7C81PIgZhLHhNe2dRBglBh2iXhqbJZ2bm3NUJHLymDo89I/j+1KB?=
 =?us-ascii?Q?wDPvdG+/oETGqyLXZOINbIqxMkz6znieaFYB+V4bc14dWnmoSdd/7kL5G8e9?=
 =?us-ascii?Q?gdnRqfM7oGcMNaWwlNVmlhSS2VKUUVrEqHWrtHP9QApceghmUqvXDXi7lmIN?=
 =?us-ascii?Q?dcZvFpMLyD3zwSgjwygHUGaKK8NGdfPNJQFk130r+6EQxjRXpXfHaVMqVPeF?=
 =?us-ascii?Q?fOJ1cwdXCeuJ9v3iHzSyfqHmDqklNtmpQX32pxPrrBWQMyADXDWzvuKnjPfL?=
 =?us-ascii?Q?1vwOPljiaCxsU2aKiWsqinFEGpjp47lc8HmvZojMI1Gya06GM3zilJl2qFR1?=
 =?us-ascii?Q?jjhTbki7wDTanrq4j29w4bilfmCgLUaR0Nrt/xkIr9W8VKvRXwwpDkLO4j/Y?=
 =?us-ascii?Q?gzQp32kcTedN7Wb3Oh7JAFa8KOW90LIJRpNXhIxdh9CekA3UZXnXJ63UdR7b?=
 =?us-ascii?Q?gzycATsXHkY8VNPEII2q3yeeyHW4ZlD7zIDxB+xr9Npc4njnPB241SoRlqJY?=
 =?us-ascii?Q?h3RRZsyPhW+i2leQyuwd0Vusp1ei0ExpuK3/s6hK?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: 0Td4e029x0FDYQmIBadSnUYB2Zfs3oWQTmN+bfnZefqAADRDYs0iqvAE3k4yqFUgEgtVyrsEKv2maHoCh0y9BhMOsasfCrB3wlgagtCiUQfRDE/YAlFApHm+ww8Prwl1WvO4xgi0+/QPkrZoLwcPTfXeZu0Z+BUUp8J92bpmT1cNgnUtaZ71oHJXcBOsEeLcnX9wSeDM31ZPSHQDRxG6RSsQ+8dZwvXjBBBJ2EapLa+/XrG0ng3VyfAcSQacCs1kuxbo5kfACdRvJzlj9XqaKay3Z8zbKtsOpVs3Ew3/pYwNxjKbVvXA86aCjbrQTs8Zq4xab7p9BG9lQoNCtEXOFKXlDw6aJIlt4emWORB2zTyW8pI/n37P5x03wRXd33Y6EAbRTmE63ciEiPADgEAa2st4Jto0zPtMtuh51lUjIhpphDp0meBfagpbSnlnLuhqczgY8JLGDSbCwFJ4ROJSvbNQWTpGpGw5Agca2A0xARBiH1ctyYFNTaS8z5J+Juvct1XRc88/W0QpZzEPjLL4disS9sdBquoH5eZIv7Oe63TkG0Ajdwajhme8p01TGuL0Kyx9CamXgWFI2uyPIaG7uxmee5NL65ZZPwDYeqw6HPU=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2b981b31-9d07-42bd-a552-08dd97bc1cc9
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 20 May 2025 16:33:55.1370 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: B0tCeuy3bb5UP/l9jFVmg6EKaD+a31+c77m1pwfCDjN5N+avNjx2wRXSekROUW+DOCiplQGxMXz2sp0kOAaMSA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR10MB7699
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.0.736,FMLib:17.12.80.40
 definitions=2025-05-20_06,2025-05-20_03,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 suspectscore=0
 bulkscore=0 mlxscore=0 spamscore=0 mlxlogscore=999 adultscore=0
 phishscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2505070000 definitions=main-2505200137
X-Authority-Analysis: v=2.4 cv=IrkecK/g c=1 sm=1 tr=0 ts=682caef7 cx=c_pps
 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:117 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:17
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=wKuvFiaSGQ0qltdbU6+NXLB8nM8=:19
 a=Ol13hO9ccFRV9qXi2t6ftBPywas=:19 a=xqWC_Br6kY4A:10
 a=kj9zAlcOel0A:10 a=dt9VzEwgFbYA:10 a=GoEa3M9JfhUA:10 a=pGLkceISAAAA:8
 a=lOgxuUY93JgUFqTp1BYA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-GUID: LXFLjDuYYis42JJmzE_5_-zDIr5pfVWr
X-Proofpoint-ORIG-GUID: LXFLjDuYYis42JJmzE_5_-zDIr5pfVWr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNTIwMDEzNiBTYWx0ZWRfXyeAbCehAjedk
 tziIl+SHUev4xs0HoVJBmK332j2CcCGt9LI1W8cj2bzOuPMVJ4CxserdvKOSfEYCv957iQafC81
 Er9l1cRWXt52Hg8dJaSq2DaHhG/YGeZbvH2OhnJjhXb2t1kPHOhMDgxv+uaw5Kg+JbDvfrOxTp3
 08ZBhzK6SGlBmdqJ/dAagHBKrz+8ikMhA3F3XCyd+70t4NeDxk+6dgfKrVq12LqJFpdiy/dJ4q/
 WpOL4KZrDTkBfmuTzMGOCfAKWwXvkPiftYHaUz0p/YgnbCr79HXc2M3BiK6Pn88gEh4tfMPNtY8
 4KhrtmJITdGbBhzY8YsFkUwNBcL/whLsohgsYbCIM4vyPL7T1GDvsfh/4FavTV0amsEpeW91rA0
 PoB+8wpg3aJ7ZB/2qmiVDW+DpWryalGH0mnCAWwxQ6il27KlMr5u8DUbQXoo9apepVphsOQL
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
 phcoder@gmail.com, development@efficientek.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SSB0aGluayB5b3Ugc2hvdWxkIGNoYW5nZSB0aGUgb3JkZXIgb2YgdGhpcyBwYXRjaCBhbmQgcGF0
Y2ggIzMuCgpPbiBNb24sIE1heSAxOSwgMjAyNSBhdCAwOTowMzoxOFBNIC0wNTAwLCBBbmRyZXcg
SGFtaWx0b24gd3JvdGU6Cj4gQ29ycmVjdCBzZXZlcmFsIG1lbW9yeSBhY2Nlc3MgdmlvbGF0aW9u
cyBhbmQgaGFuZ3MgZm91bmQgZHVyaW5nIGZ1enppbmcuCj4gVGhlIGlzc3VlcyBmaXhlZCBoZXJl
IGNvdWxkIG9jY3VyIGlmIGNlcnRhaW4gc3BlY2lmaWMgbWFsZm9ybWVkIE5URlMKPiBmaWxlIHN5
c3RlbXMgd2VyZSBwcmVzZW50ZWQgdG8gR1JVQi4gQ3VycmVudGx5LCBHUlVCIGRvZXMgbm90IGFs
bG93IE5URlMKPiBmaWxlIHN5c3RlbSBhY2Nlc3Mgd2hlbiBsb2NrZG93biBtb2RlIGlzIGVuZm9y
Y2VkLCBzbyB0aGVzZSBzaG91bGQgYmUgb2YKPiBtaW5pbWFsIGltcGFjdC4KPgo+IFRoZSBjaGFu
Z2VzIG1hZGUgaW4gdGhpcyBjb21taXQgZ2VuZXJhbGx5IGNvcnJlY3QgaXNzdWVzIHdoZXJlIHBv
aW50ZXJzCj4gaW50byBkYXRhIGJ1ZmZlcnMgd2VyZSBiZWluZyBjYWxjdWxhdGVkIHVzaW5nIGxl
bmd0aHMgcmVhZCBmcm9tIHRoZQo+IE5URlMgZmlsZSBzeXN0ZW0gd2l0aG91dCBzdWZmaWNpZW50
IGJvdW5kcyAvIHNhbml0eSBjaGVja2luZzsgYXR0ZW1wdGluZwo+IHRvIGl0ZXJhdGUgdGhyb3Vn
aCBhIGJ1ZmZlciB1c2luZyBhIGxlbmd0aCByZWFkIGZyb20gdGhlIE5URlMgZmlsZSBzeXN0ZW0K
PiB3aXRob3V0IGNvbmZpcm1pbmcgdGhlIGxlbmd0aCBpcyBsYXJnZXIgdGhhbiAwIChwb3NzaWJs
ZSBoYW5nIC8gaW5maW5pdGUKPiBsb29wKTsgb3IgYXR0ZW1wdGluZyB0byBhY2Nlc3MgZWxlbWVu
dHMgb2YgYSBzdHJ1Y3R1cmUgdG8gZnJlZSB0aGVtLCB3aGVuCj4gdGhlIHN0cnVjdHVyZSBwb2lu
dGVyIGlzIG51bGwuCgpzL251bGwvTlVMTC8KCklzIGl0IHBvc3NpYmxlIHRvIGdyb3VwIHRoZSBj
aGFuZ2VzIGxvZ2ljYWxseSBhbmQgcHV0IHRoZW0gaW4Kc2VwYXJhdGUgcGF0Y2hlcz8gVGhlIGxl
ZnRvdmVycyBjYW4gYmUgcHV0IGludG8gb25lIGxhc3QgcGF0Y2guCgo+IFNpZ25lZC1vZmYtYnk6
IEFuZHJldyBIYW1pbHRvbiA8YWRoYW1pbHRAZ21haWwuY29tPgo+IC0tLQo+ICBncnViLWNvcmUv
ZnMvbnRmcy5jIHwgOTUgKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKystLS0t
LS0tCj4gIDEgZmlsZSBjaGFuZ2VkLCA4MCBpbnNlcnRpb25zKCspLCAxNSBkZWxldGlvbnMoLSkK
Pgo+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvZnMvbnRmcy5jIGIvZ3J1Yi1jb3JlL2ZzL250ZnMu
Ywo+IGluZGV4IDBkMDg3YWNkOC4uNDVmZmYyNDAwIDEwMDY0NAo+IC0tLSBhL2dydWItY29yZS9m
cy9udGZzLmMKPiArKysgYi9ncnViLWNvcmUvZnMvbnRmcy5jCj4gQEAgLTI0Niw2ICsyNDYsNyBA
QCBmaXh1cCAoZ3J1Yl91aW50OF90ICpidWYsIGdydWJfc2l6ZV90IGxlbiwgY29uc3QgZ3J1Yl91
aW50OF90ICptYWdpYykKPiAgICBncnViX3VpbnQxNl90IHNzOwo+ICAgIGdydWJfdWludDhfdCAq
cHU7Cj4gICAgZ3J1Yl91aW50MTZfdCB1czsKPiArICBncnViX3VpbnQxNl90IHB1X29mZnNldDsK
Pgo+ICAgIENPTVBJTEVfVElNRV9BU1NFUlQgKCgxIDw8IEdSVUJfTlRGU19CTEtfU0hSKSA9PSBH
UlVCX0RJU0tfU0VDVE9SX1NJWkUpOwo+Cj4gQEAgLTI1NSw3ICsyNTYsMTAgQEAgZml4dXAgKGdy
dWJfdWludDhfdCAqYnVmLCBncnViX3NpemVfdCBsZW4sIGNvbnN0IGdydWJfdWludDhfdCAqbWFn
aWMpCj4gICAgc3MgPSB1MTZhdCAoYnVmLCA2KSAtIDE7Cj4gICAgaWYgKHNzICE9IGxlbikKPiAg
ICAgIHJldHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9CQURfRlMsICJzaXplIG5vdCBtYXRjaCIp
Owo+IC0gIHB1ID0gYnVmICsgdTE2YXQgKGJ1ZiwgNCk7Cj4gKyAgcHVfb2Zmc2V0ID0gdTE2YXQg
KGJ1ZiwgNCk7Cj4gKyAgaWYgKHB1X29mZnNldCA+PSAobGVuICogR1JVQl9ESVNLX1NFQ1RPUl9T
SVpFIC0gKDIgKiBzcykpKQo+ICsgICAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9G
UywgInB1IG9mZnNldCBzaXplIGluY29ycmVjdCIpOwo+ICsgIHB1ID0gYnVmICsgcHVfb2Zmc2V0
Owo+ICAgIHVzID0gdTE2YXQgKHB1LCAwKTsKPiAgICBidWYgLT0gMjsKPiAgICB3aGlsZSAoc3Mg
PiAwKQo+IEBAIC0zNzMsNiArMzc3LDcgQEAgZmluZF9hdHRyIChzdHJ1Y3QgZ3J1Yl9udGZzX2F0
dHIgKmF0LCBncnViX3VpbnQ4X3QgYXR0cikKPgo+ICAJICAgICAgbmV3X3BvcyA9ICZhdC0+ZW1m
dF9idWZbZmlyc3RfYXR0cl9vZmYgKGF0LT5lbWZ0X2J1ZildOwo+ICAJICAgICAgZW5kID0gJmF0
LT5lbWZ0X2J1ZltlbWZ0X2J1Zl9zaXplXTsKPiArCSAgICAgIGF0LT5lbmQgPSBlbmQ7Cj4KPiAg
CSAgICAgIHdoaWxlIChuZXdfcG9zICYmICpuZXdfcG9zICE9IDB4RkYpCj4gIAkJewo+IEBAIC0z
OTUsNyArNDAwLDggQEAgZmluZF9hdHRyIChzdHJ1Y3QgZ3J1Yl9udGZzX2F0dHIgKmF0LCBncnVi
X3VpbnQ4X3QgYXR0cikKPiAgICAgIH0KPiAgICBhdC0+YXR0cl9jdXIgPSBhdC0+YXR0cl9ueHQ7
Cj4gICAgbWZ0X2VuZCA9IGF0LT5tZnQtPmJ1ZiArIChhdC0+bWZ0LT5kYXRhLT5tZnRfc2l6ZSA8
PCBHUlVCX05URlNfQkxLX1NIUik7Cj4gLSAgd2hpbGUgKGF0LT5hdHRyX2N1ciA+PSBhdC0+bWZ0
LT5idWYgJiYgYXQtPmF0dHJfY3VyIDwgbWZ0X2VuZCAmJiAqYXQtPmF0dHJfY3VyICE9IDB4RkYp
Cj4gKyAgd2hpbGUgKGF0LT5hdHRyX2N1ciA+PSBhdC0+bWZ0LT5idWYgJiYgYXQtPmF0dHJfY3Vy
IDwgKG1mdF9lbmQgLSA0KQo+ICsgICAgICAgICAmJiAqYXQtPmF0dHJfY3VyICE9IDB4RkYpCj4g
ICAgICB7Cj4gICAgICAgIC8qIFdlIGNhbid0IHVzZSB2YWxpZGF0ZV9hdHRyaWJ1dGUgaGVyZSBi
ZWNhdXNlIHRoaXMgbG9naWMKPiAgICAgICAgICogc2VlbXMgdG8gYmUgdXNlZCBmb3IgYm90aCBw
YXJzaW5nIHRocm91Z2ggYXR0cmlidXRlcwo+IEBAIC00MTIsNyArNDE4LDcgQEAgZmluZF9hdHRy
IChzdHJ1Y3QgZ3J1Yl9udGZzX2F0dHIgKmF0LCBncnViX3VpbnQ4X3QgYXR0cikKPgo+ICAgICAg
ICBpZiAoKmF0LT5hdHRyX2N1ciA9PSBHUlVCX05URlNfQVRfQVRUUklCVVRFX0xJU1QpCj4gIAlh
dC0+YXR0cl9lbmQgPSBhdC0+YXR0cl9jdXI7Cj4gLSAgICAgIGlmICgoKmF0LT5hdHRyX2N1ciA9
PSBhdHRyKSB8fCAoYXR0ciA9PSAwKSkKPiArICAgICAgaWYgKCgqYXQtPmF0dHJfY3VyID09IGF0
dHIpIHx8IChhdHRyID09IDApIHx8IChuc2l6ZSA9PSAwKSkKPiAgCXJldHVybiBhdC0+YXR0cl9j
dXI7Cj4gICAgICAgIGF0LT5hdHRyX2N1ciA9IGF0LT5hdHRyX254dDsKPiAgICAgIH0KPiBAQCAt
NDQyLDEzICs0NDgsMjMgQEAgZmluZF9hdHRyIChzdHJ1Y3QgZ3J1Yl9udGZzX2F0dHIgKmF0LCBn
cnViX3VpbnQ4X3QgYXR0cikKPiAgCSAgICAgIHJldHVybiBOVUxMOwo+ICAJICAgIH0KPiAgCSAg
YXQtPmF0dHJfbnh0ID0gYXQtPmVkYXRfYnVmOwo+IC0JICBhdC0+YXR0cl9lbmQgPSBhdC0+ZWRh
dF9idWYgKyB1MzJhdCAocGEsIDB4MzApOwo+ICsJICBncnViX3VpbnQzMl90IGVkYXRfb2Zmc2V0
ID0gdTMyYXQgKHBhLCAweDMwKTsKPiArCSAgaWYgKGVkYXRfb2Zmc2V0ID49IG4pIHsKPiArCSAg
ICBncnViX2Vycm9yIChHUlVCX0VSUl9CQURfRlMsICJlZGF0IG9mZnNldCBpcyBvdXQgb2YgYm91
bmRzIik7Cj4gKwkgICAgcmV0dXJuIE5VTEw7Cj4gKwkgIH0KPiArCSAgYXQtPmF0dHJfZW5kID0g
YXQtPmVkYXRfYnVmICsgZWRhdF9vZmZzZXQ7Cj4gIAkgIHBhX2VuZCA9IGF0LT5lZGF0X2J1ZiAr
IG47Cj4gIAl9Cj4gICAgICAgIGVsc2UKPiAgCXsKPiAgCSAgYXQtPmF0dHJfbnh0ID0gYXQtPmF0
dHJfZW5kICsgcmVzX2F0dHJfZGF0YV9vZmYgKHBhKTsKPiAtCSAgYXQtPmF0dHJfZW5kID0gYXQt
PmF0dHJfZW5kICsgdTMyYXQgKHBhLCA0KTsKPiArCSAgZ3J1Yl91aW50MzJfdCBlZGF0X29mZnNl
dCA9IHUzMmF0IChwYSwgNCk7Cj4gKwkgIGlmICgoYXQtPmF0dHJfZW5kICsgZWRhdF9vZmZzZXQp
ID49IChhdC0+ZW5kKSkgewo+ICsJICAgIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9GUywgImVk
YXQgb2Zmc2V0IGlzIG91dCBvZiBib3VuZHMiKTsKPiArCSAgICByZXR1cm4gTlVMTDsKPiArCSAg
fQo+ICsJICBhdC0+YXR0cl9lbmQgPSBhdC0+YXR0cl9lbmQgKyBlZGF0X29mZnNldDsKPiAgCSAg
cGFfZW5kID0gYXQtPm1mdC0+YnVmICsgKGF0LT5tZnQtPmRhdGEtPm1mdF9zaXplIDw8IEdSVUJf
TlRGU19CTEtfU0hSKTsKPiAgCX0KPiAgICAgICAgYXQtPmZsYWdzIHw9IEdSVUJfTlRGU19BRl9B
TFNUOwo+IEBAIC00NzAsNyArNDg2LDcgQEAgZmluZF9hdHRyIChzdHJ1Y3QgZ3J1Yl9udGZzX2F0
dHIgKmF0LCBncnViX3VpbnQ4X3QgYXR0cikKPiAgCSAgICBhdC0+YXR0cl9ueHQgPSBOVUxMOwo+
ICAJfQo+Cj4gLSAgICAgIGlmIChhdC0+YXR0cl9ueHQgPj0gYXQtPmF0dHJfZW5kIHx8IGF0LT5h
dHRyX254dCA9PSBOVUxMKQo+ICsgICAgICBpZiAoKGF0LT5hdHRyX254dCArIEdSVUJfTlRGU19B
VFRSSUJVVEVfSEVBREVSX1NJWkUpID49IGF0LT5hdHRyX2VuZCB8fCBhdC0+YXR0cl9ueHQgPT0g
TlVMTCkKPiAgCXJldHVybiBOVUxMOwo+Cj4gICAgICAgIGlmICgoYXQtPmZsYWdzICYgR1JVQl9O
VEZTX0FGX01NRlQpICYmIChhdHRyID09IEdSVUJfTlRGU19BVF9EQVRBKSkKPiBAQCAtNTM3LDEz
ICs1NTMsMTYgQEAgbG9jYXRlX2F0dHIgKHN0cnVjdCBncnViX250ZnNfYXR0ciAqYXQsIHN0cnVj
dCBncnViX250ZnNfZmlsZSAqbWZ0LAo+ICAgICAgcmV0dXJuIE5VTEw7Cj4gICAgaWYgKChhdC0+
ZmxhZ3MgJiBHUlVCX05URlNfQUZfQUxTVCkgPT0gMCkKPiAgICAgIHsKPiArICAgICAgLyogVXNl
ZCB0byBtYWtlIHN1cmUgd2UncmUgbm90IHN0dWNrIGluIGEgbG9vcC4gKi8KPiArICAgICAgZ3J1
Yl91aW50OF90ICpsYXN0X3BhID0gTlVMTDsKCk1pc3NpbmcgZW1wdHkgbGluZS4uLgoKPiAgICAg
ICAgd2hpbGUgKDEpCj4gIAl7Cj4gIAkgIHBhID0gZmluZF9hdHRyIChhdCwgYXR0cik7Cj4gLQkg
IGlmIChwYSA9PSBOVUxMKQo+ICsJICBpZiAocGEgPT0gTlVMTCB8fCBwYSA9PSBsYXN0X3BhKQo+
ICAJICAgIGJyZWFrOwo+ICAJICBpZiAoYXQtPmZsYWdzICYgR1JVQl9OVEZTX0FGX0FMU1QpCj4g
IAkgICAgcmV0dXJuIHBhOwo+ICsJICBsYXN0X3BhID0gcGE7Cj4gIAl9Cj4gICAgICAgIGdydWJf
ZXJybm8gPSBHUlVCX0VSUl9OT05FOwo+ICAgICAgICBmcmVlX2F0dHIgKGF0KTsKPiBAQCAtNjM5
LDYgKzY1OCw3IEBAIHJlYWRfZGF0YSAoc3RydWN0IGdydWJfbnRmc19hdHRyICphdCwgZ3J1Yl91
aW50OF90ICpwYSwgZ3J1Yl91aW50OF90ICpkZXN0LAo+ICAJICAgZ3J1Yl9kaXNrX3JlYWRfaG9v
a190IHJlYWRfaG9vaywgdm9pZCAqcmVhZF9ob29rX2RhdGEpCj4gIHsKPiAgICBzdHJ1Y3QgZ3J1
Yl9udGZzX3Jsc3QgY2MsICpjdHg7Cj4gKyAgZ3J1Yl91aW50OF90ICplbmRfcHRyID0gKHBhICsg
bGVuKTsKPgo+ICAgIGlmIChsZW4gPT0gMCkKPiAgICAgIHJldHVybiAwOwo+IEBAIC02NzEsNyAr
NjkxLDEzIEBAIHJlYWRfZGF0YSAoc3RydWN0IGdydWJfbnRmc19hdHRyICphdCwgZ3J1Yl91aW50
OF90ICpwYSwgZ3J1Yl91aW50OF90ICpkZXN0LAo+ICAgICAgICByZXR1cm4gMDsKPiAgICAgIH0K
Pgo+IC0gIGN0eC0+Y3VyX3J1biA9IHBhICsgdTE2YXQgKHBhLCAweDIwKTsKPiArICBncnViX3Vp
bnQxNl90IHJ1bl9vZmZzZXQgPSB1MTZhdCAocGEsIDB4MjApOwoKUGxlYXNlIG1vdmUgdmFyaWFi
bGUgZGVmaW5pdGlvbiB0byBwcm9wZXIgcGxhY2UuLi4KCkRhbmllbAoKX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QK
R3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2dydWItZGV2ZWwK
