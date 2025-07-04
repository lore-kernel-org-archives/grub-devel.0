Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C24D5C8303D
	for <grub-devel@archiver.kernel.org>; Fri,  4 Jul 2025 13:54:40 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uXgru-0001kC-Lu; Fri, 04 Jul 2025 09:54:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uXgrs-0001jy-HL
 for grub-devel@gnu.org; Fri, 04 Jul 2025 09:54:20 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uXgrq-0001x6-Nz
 for grub-devel@gnu.org; Fri, 04 Jul 2025 09:54:20 -0400
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5649YvwY017053;
 Fri, 4 Jul 2025 13:53:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2025-04-25; bh=aKUkfYCXOCG1ktDCbX
 kmuOVtYFcCcq8x9Cn/U9ibXno=; b=fksgHWAWYrKZHGKkc+05+TTTBFnPvEXfj5
 bK3uE3NW3Y0y/uMDnjwM4dUQ6osURbqQ8fjdcK0Hn+PZz0INUO1G3A0YI9PPg5wW
 lFrpReIvWOeUJbCfEl9CN0DktlKRDIelNg+q2BfoHIlYk/ywFIUv30/zRBM3kPDs
 O4dVqr+SCVV5cLP8CUoxFgx91aw1sw2euxDOExy7SNYHJHRNC2LPQDnF8sEZnLGW
 49usl/Y/fEHfn+uxQpzEVi3GyE9nKYl/RFh1yi2kMrtEvDlIZOr2frKE/2N1Jlsy
 pxSvruyGJDHqmrktzeTnjyRPmnpKmNKl5iA8QDVAUys75BltdUVw==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 47j8xxauw4-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 04 Jul 2025 13:53:50 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 564D1YCc015142; Fri, 4 Jul 2025 13:53:49 GMT
Received: from nam12-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam12on2083.outbound.protection.outlook.com [40.107.244.83])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 47j6udkvyp-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 04 Jul 2025 13:53:49 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oTYEolbv32dBs0c19TEFRxLM65ge75NEfe4quDaPoWxBTLeFjAc9Ff+iJAnTUlYSX50ngCo3XMtF3xG2sEn7tqPAJxLiB7foXr510+LFBlMP8VrjhQl6o71Yavds5jm2PVLJSjEtncctZxh5Tuq1FSbQvPFGA/L+nWotjGLua64iHf1nVR4rO2y99M29EtIgAXq8BGKWOEKavtUEDT26cDfWJtw+owUGOO6yX3WRlV+z71hQA3qhjpMu3GWRcDXxgKFQfB8aSR5b3jiPgUXNXImxCdSkXV5jGglAxtxh11BMdqEx33LOLrSnYuSLvawM73/hXhKy0pA+H3b24Y28bQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aKUkfYCXOCG1ktDCbXkmuOVtYFcCcq8x9Cn/U9ibXno=;
 b=usmPvwjikUEPtUtWyWxfx7/8u0/gFV5/QVZf4MgyhP30ZmWpVkRyF3E8pk0kDnIJ/v+T0gg9pn4a4FN5/nnQcthtacz8Upy32xl+hDm7i2GWET3m8ykk+KR/HIuYim4AHmiWsEU51BYq5hm9s8VBdWjYQPjrUosvqxYuWcMZBr6vHAWSSM2dBDzvppXQsgcKZI62cvm8tDD4DuIz4WEbl4eCcBsSkKzm1ZHDZgEiGq5GIuFqsMGJOguVWu+N/HVXgpZbmxn/hAZqV5X85rpM4r4lAMCQYWCNtz9cidpOqBgpyGG4V3tC2Q3qlwPCJ+AvQgQC45zPPFaqV5eZt1jktA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aKUkfYCXOCG1ktDCbXkmuOVtYFcCcq8x9Cn/U9ibXno=;
 b=yDFfl6g3VY306slCMZsAZQDUFtbmZjHdrCUksiO3A8mgHnUnwWkF2JVUvBImWyqu+k2uqVzylagaeqmVDOGowij65G2gzhm2KF7HeC/9WM18zFjeBD0tG4ZQtvEeaPM2l6EbXOwqSVcqRsyO27MAyHBNfB7fKa8OEE6397Jw3Pg=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by DM3PR10MB7928.namprd10.prod.outlook.com (2603:10b6:0:44::7) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.8880.29; Fri, 4 Jul 2025 13:53:45 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b%5]) with mapi id 15.20.8901.021; Fri, 4 Jul 2025
 13:53:45 +0000
Date: Fri, 4 Jul 2025 15:53:41 +0200
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Subject: Re: [PATCH] dl: fix grub_dl_is_persistent() for EMU
Message-ID: <aGfc5d00otnnVpgX@tomti.i.net-space.pl>
References: <20250703060941.14883-1-glin@suse.com>
 <FFFC5932-C40D-4A79-8D8A-ACFB9B71B458@linux.ibm.com>
Content-Disposition: inline
In-Reply-To: <FFFC5932-C40D-4A79-8D8A-ACFB9B71B458@linux.ibm.com>
X-ClientProxiedBy: WA0P291CA0005.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1::13) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|DM3PR10MB7928:EE_
X-MS-Office365-Filtering-Correlation-Id: 8f107d05-b522-48b7-2634-08ddbb0231b7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014|7053199007;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?WQZyXgS/RNjWbsohCiRRgtLdHQeK9IIHP7DlejmJiRIxQap8nwEmcDr7+mS9?=
 =?us-ascii?Q?+jmJhKWsTrMXjItjCtarE4FHdGlESRvwSpZynFug7DpONaKp/Z9Mze1uaCLg?=
 =?us-ascii?Q?P+PvYaemdBj2vNYd3GA/dvYAYAf0laSDlkmQ/RJnUejy3lmRuebF589zcTNA?=
 =?us-ascii?Q?iRYrNbnBu31QNVPwL13wrYqKXdZYAHw0TN+ki8sLlPv3s5SbXOJJf0uO7jtL?=
 =?us-ascii?Q?YQYLcKyI6GmtjWvRo56Kvbn44l7q3jEndMvdM8QPSnheXKPBiUvc1EQGCv3r?=
 =?us-ascii?Q?gjd1Ski+6m1fhLJ4FBTfZ1NMS6z0Dy4YW7zNu2y0NAV+AFyJsgVlmqpdxATK?=
 =?us-ascii?Q?ZSyrQcaUHYNIiry7gzXE/eu/5/yRdguTh/oOiNbU35ZHgxHw8GNVcgWjILsN?=
 =?us-ascii?Q?savmP2DGhb1jMFKGOKPFogoxrioXF57oysP0glmmed/X0yIHHnk3xBMdTcUl?=
 =?us-ascii?Q?NTS8AtGtQg5iafM51hZBLgdZ2fsxT3SfqKvbsmNuEOA/sbsjZBXvle/Fwea3?=
 =?us-ascii?Q?+rdAet5TqO1ei+BGLs2hBHzvXF3CWxkYshv/7penEa2H5QNS0uVE4dYweFie?=
 =?us-ascii?Q?8+v+l8AxkuJEVhd9mBN/wgPLe0aa5hPN3bn4NPHXJNIyXQZWT+rDb/yA0oap?=
 =?us-ascii?Q?z10rK6wkXmNNh4KbxtYRWgIsTqE9AcrH9vvfxIlVpyJyJUwtWI0plM7zVh8A?=
 =?us-ascii?Q?XbaVNEb8xStT4D5rAXAJ02MsSAI8g53ul8PLzv7OLrbLWsBy0c/KR9+0j0aA?=
 =?us-ascii?Q?zecmxRsSAXtrVdRua4GQ6oavGJkd6uOx2FKaanCjkXVSXY6Mh7SPvi50/Ms+?=
 =?us-ascii?Q?z6Sm9WI3elDfoqaHXy83cuWrWH8BdH9DUdxPkVwJaFGWwDGhC4osdBfIphAO?=
 =?us-ascii?Q?vWFmBd/uAURQWmjUMfddIgOgokPr21KNYSnG/XVOSNZpY/7wV3okP42y5DBR?=
 =?us-ascii?Q?6cyFgVGdyY2aYDtMzOlRu3la+NkuCl9IO7jfok9pu1NEVJ04TYm6tw4bh6j5?=
 =?us-ascii?Q?dBRIM1f53as0PrDd+RwZkw5BBrevkBX8DQ5yqC7jK3ohZNpLT0UtSgjjudff?=
 =?us-ascii?Q?E80K6Pt4blPaRHWI2OmJuPFmD/BX+4SQQvSPYZ2K+chjKDMpf2gLkEWi7XBd?=
 =?us-ascii?Q?v68+8SHf2Vkk7WJcR/j/rOM4G/qjYOHyJlZBvj9CGKEwPNL9/hheZl+GYVL+?=
 =?us-ascii?Q?hUUnAXXP7a4N13tsKz5CvRmTAAAgUVIDio/5A64iU/6wMuOZu2Zv5tl0hXWh?=
 =?us-ascii?Q?s7TFVZVRaFoTvRaAvCi7efAUjG/KUspDX4GPMJBnULiJSDhqQQ58X0I78CiR?=
 =?us-ascii?Q?NpR+IycDqJNBbRVxOsVHu6LJhWMCZikYdRUJHwi3q43kpwIs0hkkNrJ2ZJef?=
 =?us-ascii?Q?4jVwh8Pno7ez8quLJNYfRB20Y9RUp8WeYyclR4jbyS8Vdg35tm+PomnaBDpb?=
 =?us-ascii?Q?PYkQDCKDk6M=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014)(7053199007); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?acmIXFKt7ZUQjtrIhcIIzG6G9lPboUWvaLdMRmYJVkMMvR3sI+Jg0JCC6dit?=
 =?us-ascii?Q?NXVlTvNHMgVrU3xUC5EYQ6H8SvMrrWVXQOcsLE3KYxdCL7LCYQ1MqOszap4m?=
 =?us-ascii?Q?hf4YIH7iWhTz894/Zaitagq2/eeechyHY5dMfGLLGCa/TkthHYHk51+kXX7F?=
 =?us-ascii?Q?qVsvQ/KRjevbvqZHffwsrMHcM9sfLnfEcqgdd/5gKhRS/PSuakfxdcO801F8?=
 =?us-ascii?Q?omQMDlnp8Rp1OUqoq9/ttpsBUSM3VTrY6TCqzpu8zArFEfGVzrwXWOA5t3rb?=
 =?us-ascii?Q?bYmPwy9uQOrhwBmF1WaYteCbXkrSijmGVJ7aohCvjpRbk87oRJH3dzwpCkuY?=
 =?us-ascii?Q?5zX6U081NQm5krl81JzHq7V7qiQQqrHFX9CzTUoc030YIq64UWHNuFtCB7T0?=
 =?us-ascii?Q?V5sSh3eahvPW3+Lbq5UKyd44A55y+Aq1RonTJS+8FG7ZVstQU/Pcq13nTmee?=
 =?us-ascii?Q?HbdGXDtxmFXK/cCbQ4dbNJdNeKfh84RR/foWxy0ord0xctsYiNOthzBUb58k?=
 =?us-ascii?Q?E5qQvcPmJXanvCVkVJvFpZDpNvAEi3EyxToJMw0lz/wR1cNjdteN6B2IDbdw?=
 =?us-ascii?Q?h9hAQ+YNWuuUNlTmeEANsv49PVLvSSEPEXwhHrn8gEmZf+gFl/SMJNqqEwV/?=
 =?us-ascii?Q?XCB05Odpiosly4S1TS+0dSauMtBUD/CVvHZ53cd7SRq5KkYB+4nvq8nVP7W1?=
 =?us-ascii?Q?tAZGOrw2mkIcPY7D+5txo/brAfpH3IaY0ETJ2ycr48pxpjSznMwbDh2SEv1H?=
 =?us-ascii?Q?69hH9/zZj9tmANXScCzYByiJJkbg0RVYRo0JbaJapFbQliuf0G2V1F1oWGOM?=
 =?us-ascii?Q?hA5ZULhMmBNEzWOoBBtUP/11K335fH9s5QQLyCrkMQthC4ImxDGLXlWE0Otq?=
 =?us-ascii?Q?bXMv7RXdC5qUPDb6loz8yvXGM6+M7dmgJ4OTf5ANCwwnebE/eCCTsb5kjhqZ?=
 =?us-ascii?Q?aUq8ScK3+jesjRQe/y6MgwPbmVar10l3xT453OEiAQRwM4umMidESLgtQeys?=
 =?us-ascii?Q?wPsjZjmkKHQI1/iIiqb7hy0nJ6dBZKTffm2d8IxG5DfTO/j3TkQG7EjzFKUI?=
 =?us-ascii?Q?zUdtd7nLAg3P3oWNMrcPvjAtR3PUvHxE22gRru+9iwx3i8z6xYAk/EWeDHqZ?=
 =?us-ascii?Q?pR+P/nEm1OYQFmae0iqP8fcoQ77wIrdVfoRrPUqbcoADhwgiXNDB1i1KE/jx?=
 =?us-ascii?Q?21PWFoKw74G5hHDJDlhaJ+zr2mbbbG/lbX9MwgvCtRRWUh8i6UERwS4eIvl1?=
 =?us-ascii?Q?vX9EcNtK3EqIAifuHw4mKIkiH9ZS5GCs9+RPXtA8jZc/5IYijAS4HZfXKjDy?=
 =?us-ascii?Q?/eoShnLzxe6hDDRnuBWH3qvITtnHKQUTSIybKXZhRI8S21rbtb2RGSwt/a2z?=
 =?us-ascii?Q?ib/Vp+VE6IKP0ERSxL1qbi4URP4t3S0kmM0CkohCPnPVNRsUf2GUOHptRU7s?=
 =?us-ascii?Q?E/MzATWKYPAaj0ApTcaKYpytD8nVmytYtCpPegZTO4FmH2mZMDnq6CYX6L7Q?=
 =?us-ascii?Q?kBaUnrhMnDAhXx0HY2mZo6kXbtvcez+CMfGibf/wPdxa9BiJ0TTC8LsbKBde?=
 =?us-ascii?Q?/KQQKv/xET947OJ1MzOve9hrUlQSsPj+5wUEvVEe?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: O6NYgjCb8nkCnQAzxqbBNQXZq09njohWDMteXNIhurZ3kEZmw4K/8dczFrWrShUdMA2QAnyGmDLMTYbHEmnB6g78tQLAc6IOppLbwZX3D8R0V1oNTxACOFE1SABmdiElaQ1IM100AnKjOCdvr7oiuywJchjyr8I2MqrUf2BseSuMYszdTfLk5huSzCOO7ocshsWykRWrSd6F1QinpLQxMe+MSkcJuqozjk5z8ZCkAXXc2z+YQhNnBdndECYWevgCmZvXPs/fzgEub0tkPBb8sH5LIT7zHFfkcTY+LTRs64CTxiq1MNg/TsorDdybcFPorxz7j1FotNkUk+hVdH0gq+cBJfgvklyPz95neF5l6ZIGirBw90lS3wZnDdk4SuA1Kbzbm4V/spzhzXRwauKqzxGkHIsDOghbyxJSO1R6n68i9KiPDxmiAYVTeGuuMNpSZMhgZLyVWp349mKuUUBXMIF1ELSS+3ueJyWMEmtF6WV/No/fsfOsYC6T1Ky2UK8pIIkUi4E9BK421v4jcwNEJkUItKU9Wdsrqj9BkFXsGtIcnWLRVbj5wf1Mp4EELVyuAwtfAiygK4lzr5lTonvjJ1x4651Zihkop3rhVTEhWLQ=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8f107d05-b522-48b7-2634-08ddbb0231b7
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Jul 2025 13:53:45.6478 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8uhMCca6T4u070Xp0TVQr1ErPrpztA1UXxvPmDFaTrnoUpjQUJoPSFgTg/xnlxXRddy0r5hdDE1XjKOYwvGbkg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PR10MB7928
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.7,FMLib:17.12.80.40
 definitions=2025-07-04_05,2025-07-04_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 phishscore=0
 suspectscore=0 mlxscore=0 bulkscore=0 adultscore=0 spamscore=0
 mlxlogscore=999 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2505160000 definitions=main-2507040106
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNzA0MDEwNSBTYWx0ZWRfX9pqDSzUn46wa
 BMfURtEmItfn+I/+OVCBybz+RTADgl6l2w0H8e8a8S+G4+PDxYwF58Y9frAYtONLl1TvWroYHt5
 6KJx1iz9nSPzszp4xHgtRA0C2NnvO9qMjsKABlARlRkfl+LCvkrrpHc109T/QfSolkLDl3M4C/s
 Uu9H97OwNl4H0kV13cxwmKse1PZ7D/xZD11mXEt8ouOx0Nyr7WjqZVERF8Z9q13HS0RX3ooWlBp
 e5v1GpGzxN+sdP4n1dNCmTJZFMdONExHhSmc3Bj8mZ5Qi67CU1kr6mjTtO6bHReBX72TZDRGTjZ
 z2KbrH3WUv5VtWvt3ms7tU/F/iJO5dpdorNMBGt+zMmK8dCn046hZ/lNL6+l+FQnGa1Hi3Be6Wp
 yizAzn1iRikbR0sHxnHx9o69r4SU2IVKgefbLYIDSNGUwxsm8BG7N4E9sfTGc2uMVcryssQn
X-Proofpoint-ORIG-GUID: TKsBTkAYrkf6p2AqzOQxFQH7bQl4eKt7
X-Proofpoint-GUID: TKsBTkAYrkf6p2AqzOQxFQH7bQl4eKt7
X-Authority-Analysis: v=2.4 cv=QfRmvtbv c=1 sm=1 tr=0 ts=6867dcee b=1 cx=c_pps
 a=WeWmnZmh0fydH62SvGsd2A==:117 a=WeWmnZmh0fydH62SvGsd2A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=wKuvFiaSGQ0qltdbU6+NXLB8nM8=:19
 a=Ol13hO9ccFRV9qXi2t6ftBPywas=:19 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=Wb1JkmetP80A:10 a=GoEa3M9JfhUA:10 a=VnNF1IyMAAAA:8 a=yPCof4ZbAAAA:8
 a=0JqCz5PZUoZcM8LaQ4IA:9 a=CjuIK1q_8ugA:10 a=Zen01eVHdtAA:10
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -25
X-Spam_score: -2.6
X-Spam_bar: --
X-Spam_report: (-2.6 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.218, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>, Gary Lin <glin@suse.com>,
 The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Axtens <dja@axtens.net>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVGh1LCBKdWwgMDMsIDIwMjUgYXQgMTI6NDE6MjZQTSArMDUzMCwgU3VkaGFrYXIgS3VwcHVz
YW15IHdyb3RlOgo+IFJldmlld2VkLWJ5OiBTdWRoYWthciBLdXBwdXNhbXkgPHN1ZGhha2FyQGxp
bnV4LmlibS5jb20+CgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3Jh
Y2xlLmNvbT4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBz
Oi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
