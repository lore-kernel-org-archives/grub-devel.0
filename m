Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4E680C87FCB
	for <grub-devel@archiver.kernel.org>; Mon,  4 Aug 2025 18:20:15 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uizlh-00080I-KH; Mon, 04 Aug 2025 14:18:41 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uiyFJ-0007mD-Kp
 for grub-devel@gnu.org; Mon, 04 Aug 2025 12:41:09 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uiyFH-0005Vv-QH
 for grub-devel@gnu.org; Mon, 04 Aug 2025 12:41:09 -0400
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 574D7TTK016126;
 Mon, 4 Aug 2025 16:40:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2025-04-25; bh=cuq5j+BL/ISSUYuJEk
 YmhrSUFainkTbZJTOcMD1jIEQ=; b=Ak6/iTeJRX5iXp7Us6PYnq9ZTj/FZ5n6vM
 jrFVoHSitb829mR1e9GIoE5vp7HLaQJ26aMPY+cRVjIW5LDvWNOSI79KaFF7ezU7
 iVUcbgFw1S5zDCZuHgIeJTQpf+AWxrV+dCJQY740hTGA2p8r0eSNAHukMeJe6XgF
 8R8IYWSZC7/dYkEpCnhV6R3dnj6tqXr3ALCxEsIBlrjsIDOFwR+/SFfWrAoIiBGw
 YSvndmjDDiKEZwicRajQaLDf1KDSUopoKJ+szUyn15FTeGYFeVilf5HiRlpPYPTp
 oY48waayCP7flX/q28eO4TrbRvwqAIwsdWN5Zzf0Az0qACbl/6kg==
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 489994k2k7-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 04 Aug 2025 16:40:49 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 574GR9SV014848; Mon, 4 Aug 2025 16:40:48 GMT
Received: from nam11-co1-obe.outbound.protection.outlook.com
 (mail-co1nam11on2073.outbound.protection.outlook.com [40.107.220.73])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 48a7q0w7q8-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 04 Aug 2025 16:40:47 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=F/4Rdx0H+lE5OeGG8Squ8EOFURuC+9heC4ra0cg5y0cpLlwzyYAdF83IKDPem1r60ySCOWQvfUXwQuIp43+HVdkkDhIX2z8yiXQXBl0QakYBcBy/I2sW0PLHmIWaBYmYO8Lxbb4UIiTeuQAJdVCd0EyNZ4xWCzZUhly0HOGPAR5EW6pvJCQ9JKldbLQ7DNYU3wlfqmVRpJl/w0jmOGgokcLmXnb0H7SgY1Kig0nnFD8/yystwL3rYoEBs1abcNbUekXBoNRQOqBA9WOkevbKYfjjjwpVdt8URtUnntjpL95b+/+gY6FnSzo660clZxuv9/ZXPyGRPh3z5W7HHI2Kqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cuq5j+BL/ISSUYuJEkYmhrSUFainkTbZJTOcMD1jIEQ=;
 b=Ae/WeYGvSPfgbFwL0/DZQ70+qGZFnCyg1SMEclMf1oMBHwBWL4RSRHMFLto531Q0uZY0B/daAU4uS7aGxkdCbB/7rAWkqQYYLZUpJG88dslTrfqgcsJvtUeR7P3o4+s20lLf/40XBT366gorNgkRkwOpZLjmMbtnmMBok12MEXq3VE5ayvnoBgkd+opWxsumFpE5DhiRHIXKUrqDMjOrIT52srDrcSNzpeeNNidnqjtbMcQ7GVwU1ph98RUONl+8o5MVIVMYRHgoKF6irgmSbcOw3KykVLqIdLHE+1FVsJXHy9mb3EWa6CjpxzuIlKjnFzzNT3Scsh96EnktekN2Bg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cuq5j+BL/ISSUYuJEkYmhrSUFainkTbZJTOcMD1jIEQ=;
 b=BvlO8Y5Cd2YZctlnocDOLHtt3x6X6xLc6ZPIG/M8UrZsXgHy+h+6MEFZXjTxyWf59fmwZFWw1nWXtQQ7xOzg+gnr/akMMQfGnKd0Ut2443AoLC+6SmwvJEihINDVQsPz9cPF3LwhlTb7aUKrIpV6lSioa5a1BCbVoumwwDfDvgg=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by CH3PR10MB8216.namprd10.prod.outlook.com (2603:10b6:610:1f5::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8989.21; Mon, 4 Aug
 2025 16:40:45 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b%4]) with mapi id 15.20.8989.018; Mon, 4 Aug 2025
 16:40:45 +0000
Date: Mon, 4 Aug 2025 18:40:34 +0200
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Subject: Re: [PATCH v5 1/5] kern/misc: Implement grub_strtok()
Message-ID: <aJDigmQQFibiMmop@tomti.i.net-space.pl>
References: <20250727015436.250101-1-alec.r.brown@oracle.com>
 <20250727015436.250101-2-alec.r.brown@oracle.com>
 <CAEaD8JPZJ7+Dz0YWU-sqAPmTubTpRTYVyyi_7ti-BZsoAYvn2g@mail.gmail.com>
Content-Disposition: inline
In-Reply-To: <CAEaD8JPZJ7+Dz0YWU-sqAPmTubTpRTYVyyi_7ti-BZsoAYvn2g@mail.gmail.com>
X-ClientProxiedBy: WA1P291CA0020.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:19::24) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|CH3PR10MB8216:EE_
X-MS-Office365-Filtering-Correlation-Id: 8aa20dd2-ebc4-45e7-0e1e-08ddd375a8c9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?W4ZY4fcxnNkia1428AqilAfwmZsv6ihuFxuZ5qJFD1Zmc4cQn3JKzlNJKmSk?=
 =?us-ascii?Q?5Rkbe9i6tHwNNnSvnBpqySso1nbCaan7A5gn3CvcKcI68fkwHtHmjo7OYaoj?=
 =?us-ascii?Q?kqeSJQxOk9HugVTpR4UcPC0qYtvuKgrnDZZjjUBvaIq4lbod9vV5IG61wQox?=
 =?us-ascii?Q?7Jn3RvIbOOsz6vwt1NP8mwjDORIEDGalFI3UwQ1Om7JSZhI40ApBpifw2nxq?=
 =?us-ascii?Q?TeeCnE/A9C+DJiNzXndScieek1P5DWb6M5DgcKNwGC4C2Be0tEvOBCn4hPBJ?=
 =?us-ascii?Q?5WI6p8mD5vy89i1B2yIlc5gmz4kWCscHlyfEHiiPCl7gP+QZS8sQPzTbYSmJ?=
 =?us-ascii?Q?trO1LwcmQcg/zcSlyeWzGkGM367TxMyMdYxgfzXLmGNmurlpt8OZSd8hSai/?=
 =?us-ascii?Q?8lCUrjbMSHX9tWL3r/v7V5T3zcjP22NmzmaZRfOwpbe/9oBU0h9GEAbpS9Sx?=
 =?us-ascii?Q?YFeWln9UNxs/6hgtcs6AAiT10x5s8clNxAnG5+AHfXvWQLnOLQgCuQlc4+C4?=
 =?us-ascii?Q?FPF4mC3SOTvRrWx54JNlfoSISXsVCfhjGZucJ+ghhU149n3hu7kvK2+vngtV?=
 =?us-ascii?Q?WTKWj7dbjL356W6HgmBEM+Ndxmo9CuDMudMKoVuzmbo25PHPS6TN6g96ewhT?=
 =?us-ascii?Q?RI7qvWEtYwUrHeb0oLIbgySdE1/+P8OLpkh5K2EYcZo8sjJocuJwb2Hri5OP?=
 =?us-ascii?Q?8NYthfhUN22JDZNWCdZojImEcEb2uOuY7h0lcDTHFby3Lm/iROkQDzjj/1pB?=
 =?us-ascii?Q?nhi6Wm49RwYvQtdTwd/1d7Ai2uKhKMKpxT1e5kn8lMR/iYrvlrp0iBk7w1BK?=
 =?us-ascii?Q?xdA7qbN0q53Ij/Vt8P3l4WbZT3+MskfYMX4U7fFtx/cHFgIB8sXl4m2k6KHv?=
 =?us-ascii?Q?Z4dwkZ9QViAAo/N18COcMDvc3ZZvFMXWaAnrSiSPshdzJPcMa+fO7OATK/5f?=
 =?us-ascii?Q?bMAZbTybb4gsJRXzRlQL3wx+Y/SN93G61ZTQH7Q5oP2UjbShj9m7qZWp/Uex?=
 =?us-ascii?Q?a5cu4+F9ZzeA/CblvtpYcXnoaTTe9ThukV19ts3vCyEc0+xb/U+YCkEGKyxH?=
 =?us-ascii?Q?KL8n/QrFmhobRLFP5z1+yuX8Ehzs+lzSoaIHpqIt7+2RtyYTIcEQz4H1OAAB?=
 =?us-ascii?Q?zLVNBncN3gVnzL90NQ2bU9wf57DBR/oboQsAMWMxmVNEtBFqT0qGfXf1bTn9?=
 =?us-ascii?Q?w0etEmoTgd5E6wndIgo8/FKXc/Die04810K3a3ICYpUcmuvmTkyVYuIYj8QF?=
 =?us-ascii?Q?OB768vchT05H1rf+56yLIAZFUfoiYq5PLK2x/BefkXMySVaymuKM34u9yoyS?=
 =?us-ascii?Q?3yu2MX5Oyv48OLAUuYcG7c4NglosaMYpsZq6sJBiedDQkVUKRvRyGRt9+5xq?=
 =?us-ascii?Q?ZO2SWVE0vmtLCcbTcDkoh+T7DuD6diPG9JEgR9k4RzhAKPN+Dw=3D=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?qsyNQE1oxYXF5yTls4aL7vJPIFEk9WftFnlAvfEdXnOIQAtJ6fB6bT3CSpUr?=
 =?us-ascii?Q?wb0Bjpfd6Krn/4xcq83jYhu/3f2xfbV2LaaAFff5SsBU2jbhvlRnP0WLq2we?=
 =?us-ascii?Q?2z7aW+XKCEs42mIkm8fYCN3/XewUbz01lSVJmDg7tSTIm9jb2XIJ29IPANwy?=
 =?us-ascii?Q?Y6w9jBxLax3quM1cvDhR3Fe1Ifs9nSCX5dvBvBcVUPJra2q2sX83I/KiNppB?=
 =?us-ascii?Q?ZQ/Lc9XYnXu3Dg3qzNTeszz+75LMViG2j81fLi1nsEoYEW0eSfyzM3xO90ea?=
 =?us-ascii?Q?okEFfiZ2OASafcRCF2YoycjQ6gXdIvvB8DrHBqwRhy8c/YG7vXdAeDN4jXo1?=
 =?us-ascii?Q?ykzKYOaZwkJnGsCQq2POgtQf9iysBvmKUPtVywsflC18HDbILmH+gIJxqRz4?=
 =?us-ascii?Q?pxZH8CI7wSj7PfSyV0FAzHi8p/w5ea3Koa95g936+a4g7mzz0F4PCUYDf/Nd?=
 =?us-ascii?Q?K62n+p1hz8zyvHmI01dICu+POeQHLI8Rj1HE6cEneHOBh1VAp4t2Z+RWTiiP?=
 =?us-ascii?Q?b5n+qaMD0OI4zTis9t9JgLDbWz86Dt/9JZ/WAOm6hiarqWgldLyGLLirSnRa?=
 =?us-ascii?Q?1+erbFfgVkR2Eyybd8vx/3MAbQNO2ug73bqefVAdxTAI9y7VWRLpc/7Nlq++?=
 =?us-ascii?Q?S9PxtjXNi0SWHyhKLh2MMDCfwnCnebd6GSapuh/bK6TKOLM+hRP5r9HjTD33?=
 =?us-ascii?Q?J3d5d3gTJAQ/5x7mjHfriVFkt7xph5/hk/lNatkieZYstJVgTxM/iLIjMkyG?=
 =?us-ascii?Q?+QcQXURGWP61aVgyq1h+2KqCJmmEnX38kW14YqV2J8GK5e6Oncl/JVHZO26N?=
 =?us-ascii?Q?mUKhXP7v/F4eynWuQqB4u29yN0I7k1Q5lUkpGDxraizNOIh1fOR+PIsQLJhH?=
 =?us-ascii?Q?FY3cHtfo5t9ejXYyqZxSj/6hqLESA6LlduQOrAU1KlEQweLXjpmEgdZvAVZQ?=
 =?us-ascii?Q?vJSPusO8wvXRJsNummFG8glyuAd5UrgL1NdH0RoFCy6vrh/2gVHPln7z2qG4?=
 =?us-ascii?Q?TFrI3zS0Y4ZweSTb88KVK7DPFCQ7s/Smf1Fy/ELKS3rntOu6xbXWr9ZRk0f1?=
 =?us-ascii?Q?Zl/du0/BxBib+3RpXRuYrFMys7uXFEBi//+NnriJ3huqs1uByoAyB7VnzXDI?=
 =?us-ascii?Q?ecUk++g6s4/8YjhnlsIlI8eDfc3/qfue3XEFdq+7uCPBg5CV3/2iQopvuZrU?=
 =?us-ascii?Q?KPuQiE+4xQUnydrBKFUOK5VkxVvwD+R27ab4DWEmOfyo8wcV6FdTs8Zwa3tv?=
 =?us-ascii?Q?xV/Oh5hBgR9MxEdgVUYY5Bs/j+4k/w69O+p3NCkuPubICi10FXOp9Ah5ox0E?=
 =?us-ascii?Q?DCp6u4wVKQBukGVEE+CDVSaaKXeUDmk3siY98I3ZtezKJbbF/+17UKfj9UlG?=
 =?us-ascii?Q?+TfC/DLMTb7c4j6qLAtgI+ecxlq9xfCQCjxAOx5K9rYT3XdTf3BY6WHF3SX1?=
 =?us-ascii?Q?FbAJS/KTRgxE0QBes0PqOpoCLcNphgPYnTI5TeQp5JO3OSZYZZJPteAB6M3M?=
 =?us-ascii?Q?RW+b9hkWJLIFhCGMTtyo5FKvMlBS8cGy/Ge5n6tPB1OeVSOqBE9+q4cz809K?=
 =?us-ascii?Q?Y6WeWHcjsr2DMKWOD+foKOerUy8Gm76Ldh6R7Exm?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: vHtQqiR4GDEw0kgxyNwLU4Mn3KA52YlQ5A7IwEsfymf3B3MGO0VmbICjmdr5pjP4MO07mc2AMm2f1o4CW8W968FU1OZMixQo3EMgbYAHUhPQXcWzJMBJ1laP2AtXLdSp07RmvC3iZmy1/n9kYKn9cWAqHbincZGG2qMPdSaEywU0IDLH2wXDbayh8w6soBtqAOSs/5FAJ2ViG/b+jFAQ/pXsK4F/lhds3xwKKX9CPLZGXo4ws7YTePcZkKiBiIzTCk7qMHE5w0mCQ1bOQZ6ZyxYSRBpS57W/o4hdUC9MkRu+KtMbEODdpqgZvbK0YFAn6I192RmIVSXf4mJPb/rcCKTvbnYgjyL9Ki0N1IwB9EHy1vdfsKrYfaM2HfyXrqQYQHqerFeXUODGpQ77xHmN4p4glITvncf+Wq1BoA6R9kTya1/c80hf3CMOXtyuzh9GfmYX4hKKvABAU00Y4ppyipcJYRStLpbFAkAST3pSJnD5RY3Cn1pN3haZSF0LxmeJOCf8qg3MZsMGnW4uuw111gfm3z93C4+fR3YoHTS2/9i7V9YwO+S7JBtZ2u0AoKr9ZNlYYbVejQndx8OMATUpBBz/lvpijNWuy5VOcDAz7OU=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8aa20dd2-ebc4-45e7-0e1e-08ddd375a8c9
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Aug 2025 16:40:45.5897 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zIw6rVf9hxuzlWzMGjKFQCOMJd19KB9Ktp0SjuwTg6Dq0/S+w9lhaW23Bu2IKmq3Z0ZbzA9toinTy6nibAsZcQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR10MB8216
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-08-04_06,2025-08-04_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 suspectscore=0
 spamscore=0 phishscore=0 mlxlogscore=927 mlxscore=0 bulkscore=0
 adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2505160000 definitions=main-2508040092
X-Proofpoint-ORIG-GUID: cqcFg2VqJspFC24pw7qTuM3xgEJK2tEs
X-Authority-Analysis: v=2.4 cv=HY4UTjE8 c=1 sm=1 tr=0 ts=6890e291 b=1 cx=c_pps
 a=qoll8+KPOyaMroiJ2sR5sw==:117
 a=qoll8+KPOyaMroiJ2sR5sw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=wKuvFiaSGQ0qltdbU6+NXLB8nM8=:19
 a=Ol13hO9ccFRV9qXi2t6ftBPywas=:19 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=2OwXVqhp2XgA:10 a=GoEa3M9JfhUA:10 a=YJVqpqqC_Uy2UmL8xOgA:9
 a=CjuIK1q_8ugA:10 cc=ntf awl=host:12066
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwODA0MDA5MiBTYWx0ZWRfXxVFjMKempKAt
 YyJJ9A2svxJJ0EDckCBHxXeu+8XpP4VJC01vCpN67NTgZGbL2E9c6nYvys41UrLUpnfJHcZMX8X
 KswE4/kBD6SYpzJpbqAGSFSxnlbAsio2WqRrlMUIV9Gf0D3SGW8wqAGQBfZTdP58bU0Dl2Igj4z
 0lZTKQUF6fRP3bPqDXqvyyxXb5sbkjWjiEu/gjD2bVVm777D7W9txKBuf5RmGmZEVWV4nKAJ8uu
 SAe6MQH3LjB4N1fTr1b4kHv1eI1E4CUSqdl6W3QFIhiI0yhm8lgY4jRUFvmqsIRahCq4XlcZ5M/
 +eVKlQ02hBiPDEBKwnSNRLUA21WDBG8a2KEg05g+uQ8In+aYvPL4WPyVHc7UGAusHTOa8P0SAM2
 5VZU47kvrDdtcYNUBdgYGjNL/+MTRz3Pr0UE7x4kj2lEBa6imm5gBcgvt/0MOutBHRnTefUL
X-Proofpoint-GUID: cqcFg2VqJspFC24pw7qTuM3xgEJK2tEs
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 Alec Brown <alec.r.brown@oracle.com>,
 The development of GRUB 2 <grub-devel@gnu.org>, christopher.obbard@linaro.org,
 Jan Setje-Eilers <jan.setjeeilers@oracle.com>,
 Mate Kukri <mate.kukri@canonical.com>, Peter Jones <pjones@redhat.com>,
 Leo Sandoval <lsandova@redhat.com>, Marta Lewandowska <mlewando@redhat.com>,
 Ross Philipson <ross.philipson@oracle.com>, 93sam@debian.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gRnJpLCBBdWcgMDEsIDIwMjUgYXQgMDQ6NTE6NTRQTSArMDMwMCwgVmxhZGltaXIgJ3BoY29k
ZXInIFNlcmJpbmVua28gd3JvdGU6Cj4gUGxlYXNlIGRvbid0IHB1dCBpdCBpbnRvIGtlcm5lbCB1
bmxlc3MgaXQncyB1c2VkIGJ5IHRoZSBrZXJuZWwuIGxpYi8gd291bGQgYmUgYQo+IGJldHRlciBm
aXQKCldob2xlIGZhbWlseSBvZiBncnViX3N0ciooKSBmdW5jdGlvbnMgbGl2ZSBpbiBncnViLWNv
cmUva2Vybi9taXNjLmMuIFNvLApJIGFtIG5vdCBzdXJlIHdoeSB3ZSBzaG91bGQgbWFrZSBhbiBl
eGNlcHRpb24gaGVyZS4gQWRkaXRpb25hbGx5LCB3ZSBkbwpub3QgY2FyZSBhYm91dCB0aGUgR1JV
QiBrZXJuZWwgc2l6ZSBhcyB3ZSBkaWQgaW4gdGhlIHBhc3QuIFNvLCBkdWUgdG8KdGhlc2UgcmVh
c29ucyBJIHdvdWxkIHN0aWNrIHdpdGggZ3J1Yi1jb3JlL2tlcm4vbWlzYy5jIGZvciBncnViX3N0
cnRvaygpCmFuZCBncnViX3N0cnRva19yKCkuCgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWIt
ZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnVi
LWRldmVsCg==
