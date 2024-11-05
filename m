Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E4BE7D2B941
	for <grub-devel@archiver.kernel.org>; Tue,  5 Nov 2024 15:44:56 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t8LjK-0000yI-EP; Tue, 05 Nov 2024 10:44:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1t8LjG-0000w7-G2
 for grub-devel@gnu.org; Tue, 05 Nov 2024 10:44:26 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1t8LjC-0005j1-8T
 for grub-devel@gnu.org; Tue, 05 Nov 2024 10:44:24 -0500
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 4A5DiWf6014282;
 Tue, 5 Nov 2024 15:44:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=RGbl0MYvZnEpRXFF7n
 GXr65to+nqLQyL8GUUUGHZBTI=; b=Sikh8csFSGjLboOHdDU91uKCs3hIxNPaXD
 JUQFvewWXBMYAljEJ4VKfOPWSWhZCgtJ+u0PYIg/OSqm7/ynYK4V9s8AHxW60T0F
 3bmWyQ1EIFRuxhsOT2NWvm/hms6Q36ZeFvBXyknuGwSReW0Io5s/qtqTQX+QWCwA
 YY2UTZdL7DqwJWNK2Pg2uYGHn9w/GIOVi2fI7dvYiuMTUEqri1aUOQ1zm6O9MTmL
 dlD672wGLusGcOUJxKurrXnyweuBEkWfQffNDJrNjs2GMzDgT3UZoBQEPMyZtD7Z
 fIQ66Q/jwHYKD45DrS/HKPSnRfECOT+BAdTQ/el0JAxEtpzdYDpA==
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 42nav25q35-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 05 Nov 2024 15:44:18 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 4A5F1P6D008430; Tue, 5 Nov 2024 15:44:17 GMT
Received: from nam10-bn7-obe.outbound.protection.outlook.com
 (mail-bn7nam10lp2049.outbound.protection.outlook.com [104.47.70.49])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 42nah79ymb-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 05 Nov 2024 15:44:17 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ps/JYOXl79o/8k5tVm0L1h4nP8EQqiqClbN80qQIzbUEYTK/X9jOndZjt3QCI9kE/tJ+Fuf5Z+rOufq4yZz3A0Tg6IJbiGIrOs+AafgxPHz7LLeTOZ8kGiPaLoXHE1aQufHNofN+SB1R5gCRmUNITTJPnyly6ukQrp3f4fdG9/6QBsKECeqIJdq4UILygCzSF6583ff9lz+fHv/QcE+kRGKmfEl9dWeIkLz0bzsGqLl0l1vIreCzzRF+naA6fdCiW9Ww1+sTTHjgIZ6DQETQaNzTf5NMXmmYjMqHdjoP1mTookkgAm7qhXF0tZbJ8nebCOeQQ9GxMXglee+goh2G3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RGbl0MYvZnEpRXFF7nGXr65to+nqLQyL8GUUUGHZBTI=;
 b=vr6Bjdg+j1NLdST00lVvOg8F4L5LZT9DNHK9HIxC0R7jpkPOGHiupoM/tDoNDE5XqUaLJUa+zF45J2lAM/TCZ5tuI5bvixjM5tyy4HfeaxtVk099gR4x+oUD8+7mNOca1MLp8b8n/lLSAkvCDoJJuBRxG7mnJUNX7U0cgHzLN7Me9DKZLdS3HaupIJgdz7goeP9eVJxpWDzZiP7w8YcrVBc/Pvst1tS9nMVlwxAwLlyr9ZS4rWb9vRB2GYRQ6qzHzwO2ErWl0tN+5MUT/eB15+WVH8598GCPhbhr/MEXdSALvmtNvPn+6MLyPyUXrmULU0F9Fjnb1ED7UNmjnkpIFg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RGbl0MYvZnEpRXFF7nGXr65to+nqLQyL8GUUUGHZBTI=;
 b=atbLY/vjygk1exvAkfK1T2GmBy3YPtQNRk2dI+dN/1iBFe6gPQ6DJrB8Tbv4zuvwVk2OV/pZ1ctHzzq9sKp7tI2n25hETf/4eqyN14sgoO+JThmx8CzuevBjJA2oyxnd6LixYnUr4aAeYirRMs2+DW5gGs3ketR0VhbD88/RPZI=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by DM6PR10MB4394.namprd10.prod.outlook.com (2603:10b6:5:221::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8137.19; Tue, 5 Nov
 2024 15:44:14 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%7]) with mapi id 15.20.8114.031; Tue, 5 Nov 2024
 15:44:14 +0000
Date: Tue, 5 Nov 2024 16:44:06 +0100
To: Gary Lin <glin@suse.com>
Subject: Re: [PATCH v21 33/33] docs: Document TPM2 key protector
Message-ID: <Zyo9RuKMovzZyQKD@tomti.i.net-space.pl>
References: <20241104073208.8692-1-glin@suse.com>
 <20241104073208.8692-34-glin@suse.com>
Content-Disposition: inline
In-Reply-To: <20241104073208.8692-34-glin@suse.com>
X-ClientProxiedBy: WA2P291CA0036.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1f::9) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|DM6PR10MB4394:EE_
X-MS-Office365-Filtering-Correlation-Id: e38cba20-fae2-4b37-51ce-08dcfdb0b2f5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|7416014|376014|366016|1800799024;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?5C4g+Q5Atp4vg/6rkKphjv4mhEAk2UchGucUwXM1Q2I9UrAplN+uMJqXj8rM?=
 =?us-ascii?Q?rOOJB69iEKggqXr5uN8+B9jAMFwMHjyPUaPDu7UF31uzDGSNX+FU88dt/v4K?=
 =?us-ascii?Q?GRjYmHKaLEUAykPu+ondAz/7v1myFxknBfZZ3hpyG1m16iRlAw8XOV8xeHuK?=
 =?us-ascii?Q?YTwao6HhEzaO/+bTY73+QRwYxWzNjBMINa/coAKHGta7u0bxrKQLOIKSVCjT?=
 =?us-ascii?Q?87DrIgELwkwkFArQsuxWzkqka+FVKmJ/YPkLHcIvw5ujp/ctBHrrwTK5zxBS?=
 =?us-ascii?Q?+QgiibuTPhmWoTudQm1kZ6XWLOWnN6Q5DdT98/Ea4fq3fTM+OOY+OVkMscjn?=
 =?us-ascii?Q?VAJkUl05T8UCdjJ2Z5dNEF+86OaZvJAxpNwdPQkFBAgtYTlTpX8xc0Qwe1FZ?=
 =?us-ascii?Q?CWM0CWjpbSQGyiwauh4vbmpR31N6rM+6+JxsjujB09Gwmqv3GV5z7mvgbhHE?=
 =?us-ascii?Q?HEfJNaaZaxzT6m9vEmrQYkvFokbgfI1WBYHmTjdHLcoHI17UxIXH+oEDfn+f?=
 =?us-ascii?Q?Yi5KcceoeYKj15MxG5/86ffFt56WGpoL72V+Jv+pRPdxREgb9+JSBB/m3KbS?=
 =?us-ascii?Q?g2VZunqSo2AeeefVcVFnr+K6m3k4LI6qB4NgbUMN55dmeSZp4cp+mfgE9lQo?=
 =?us-ascii?Q?QLxqjphldU/A6faQ9QCtUPczjH8OTUzMKFF/lcbhbhMoIzlobeluJCYC6Vf/?=
 =?us-ascii?Q?It7Ztd125/XeEvR5hsQKfxQLFIsj1JGKV8oE77hlf7M+QqZfKsS9iHAtaJYf?=
 =?us-ascii?Q?c5sf2pctMIb3wcnLwGtmOFD8mv14AXOQEzAwAlDxJpkuikyaqUPKXF9yXscD?=
 =?us-ascii?Q?JYheK2ZttNJ4jpABvJSgFHM7fFVmNaULLqOIMuZEfQTUdd1vs2zUs6VRfQQM?=
 =?us-ascii?Q?JBsOdDThjJAjyfZjrg+i5nAUmx4BTU3usXWq9o8ugkIVfKmoZu98qyNXWtV4?=
 =?us-ascii?Q?QleC6sPgDSzMrqYFVJVC4wM/PEOGUUToj3jyCTSn4VmZAo5bd7dh7WOMUCFP?=
 =?us-ascii?Q?aMk45NQbAMulInrHDLerCzXVO0dHPubm/5/D/iaNb+AQfEcvSLqLWqVs7ow5?=
 =?us-ascii?Q?+QA4SX4RvB8jSBuuLuum0JNNaTMMNnSTTv+inGKGOCA3EFphvssBumTGRE3o?=
 =?us-ascii?Q?TnPJ/9Dq8Skjag6gy2LiLxCIK6iyekvFi6AuPFU8kI5s/oadbOtVat8O++VU?=
 =?us-ascii?Q?BtzErmOAS7W/fo4oRat3SeEkh2XsTsRil0YpiyIuPOPLVg231yQwl/Nr14lh?=
 =?us-ascii?Q?6P6y5cVjt/nBfg3VrdRdKALXNEvl34SGGPOH8Ee3LDWWVEp7kA/Xr+BNiGT+?=
 =?us-ascii?Q?MutNQz3FCfMIbOJn+pCOIOs+?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(376014)(366016)(1800799024); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?yvyEGv+7wyms0jLnQvb+R96QfvGVBp+kwtQLyX8QzlO2FdOUd3j48lYZ8xl0?=
 =?us-ascii?Q?ihIpelEIzAeX1ulEa62c8IPvVCNCEtI8KkSYwmFqpPIBU5C60WStXwr8L+qL?=
 =?us-ascii?Q?ZleTZw4bYP46HhXIdGL4ggq3bTyV84Q7dC5nbhQx36NG1oGdqgGTGXvnWqY9?=
 =?us-ascii?Q?us7Yz4K/pv9jgfTZqHY4xcXaL0uTDISjHEMK2CKL7+iNMPqpQxBil60L/xBP?=
 =?us-ascii?Q?x2QY5VVVfnEGmpyPP4TOr1EWKdit5RxsALH8Vljjf3BajHBniQJ1lP392+sD?=
 =?us-ascii?Q?LY02J4u/lU6+2TbDyD7CqKNBDVp+YbksXzZjSXMbnsU5yjC5fK8x7DgWDB4q?=
 =?us-ascii?Q?i8UTgiA4v2SSRxMD/2gQniLiZA8XcJMCfm7ftT9mL461xX5B2cIDzYLzlB+h?=
 =?us-ascii?Q?eAvySTE6pe4Dpe3XtGpWvmgS36HDLSryFYA1k8VYEj1S7pOlkS7G1TyhVMkA?=
 =?us-ascii?Q?dK3D2WT/Mdcj3xhVGESPjuPTHn38BpwYLQ67WPeOstHF4/zgAQeWhtSqTkty?=
 =?us-ascii?Q?tl+AFREq2AlQZA85t0W6bSpPLPKfc5UJL2FyznDLdEzQoC+dnNKoI/lFwdbM?=
 =?us-ascii?Q?fKpgWZUPKF26RuipHETXUOVLKlTxm5d/+0nnigM4RhtxsaNuZ12nymyqbM+J?=
 =?us-ascii?Q?+qq936pJilH5eFdboQOWOnFzYDFJKlJX5gNm3SVTG5thHlq0QNcqvsOLr768?=
 =?us-ascii?Q?uKZSGW8k/Hv9d9CrnyPdPM4y6G9xohL91zkKtnGMALSzNcFO+FYcKult+vvA?=
 =?us-ascii?Q?tHkHyuiJbF9j6R3FNr0ZdvPPNujGKuh2bRmbGFEAZH92LYBXS3GdRLZEW3Ic?=
 =?us-ascii?Q?ku9b1z+HzcSe0nEwGBElIWTMAAK9yPwOt27Mmi3FelvJeoEbG+NasYYcdpAB?=
 =?us-ascii?Q?Gu8c9f6APlm4snmJlYy4jQKvDLXFIKbOgQD3IE/dqAKDwdQZQXNfZGP/h4o1?=
 =?us-ascii?Q?TdrA9+9/jIQSPKckl2TpbmTr/L28trvjtvAMDr1amC73/7mviRZAlHBfpWl7?=
 =?us-ascii?Q?vDSe+ErJvycsAqi485J2Iw/q0H/nQX3beKMHnAJiaDTd+FXmLBiAfvGnrtqn?=
 =?us-ascii?Q?bJjdTsHBDxx9S50cJ72tyCNaDFlwoy8YLIHcl1pQIy03Ga7pDVjWTjV6xmlP?=
 =?us-ascii?Q?XYB71dsahvby9CGaTqqBufGz51MSQ7ZYpGUvqdURCL2aS1uyV9cm9of3eqjG?=
 =?us-ascii?Q?bid5UJ4onQxzOP9ZpqVrA28/+jMKWuzo519FFat5yfROEP6R39HkYxCSY8k3?=
 =?us-ascii?Q?Q8DcFebRr+Y3OkzIzjAB6PzBbfti/xUJMQ0SDVnJZK/QRru6W4p1MDbrBM+x?=
 =?us-ascii?Q?0BJpznsjXGTxHFdjSqulHux4NVA6aaH3MveiiFDlT4/su7+WMejeHe/6OZZ7?=
 =?us-ascii?Q?GqG0irLoklf9meHSk5jtzdd0K8+JybJez/mpQCw+QgbPRDGJ9D2mfMNWhpaP?=
 =?us-ascii?Q?J1LA0CviSuf4lQxvH7lwNCD+mFHcf8x9zeKhRlCwE51AhhdUHIBzToGospwh?=
 =?us-ascii?Q?HhBd4HZG81GNalqogMxiXyNvhYHcYbYSeird4XZU3otP95F+4uSB344LtHKJ?=
 =?us-ascii?Q?QTu9uqxy/Pu4Mfk1QG01sQ2U2487AZkToyuDuaPh?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: f9afoi2RLyS+kmfsXz4sEDCbJ1qYNdbwr+JIZIj/GHZ/3/WKK1bTQdW7zlsRv12VS9uG+qmfYQF6+9VPFoRa9koBM7UN9KC9x+0CF2ZBGSTz0Q9GEMdIv3dzepqBH8XaZpHPeUPYUkorAXEwL0ytugXXtVj7rbt0afo4/WdbfZSB4MPt+8UI4ylfxWogA/qiENVTifYXy80htC8NEXB7K+1Kdw+fXXuMNOTXUMB51WSlGYtdoVcnplS5I4T1f54T8mF2Nbhi+KRCpcyuCuBKCMtszYZflvLi5UOClzeu+bCWRRWPz0t63HSU8PXoDT0USHRaCUntd+lZPC2H6KOyRl4HSk0Ijh0hlv0VPvkSswp7diy+jECxyHSCh/h8xBRRcxlU2FxJBfoVGfbdqMPGZdhqaz85ZxvdJ6YyvtZ/feKtpfmErPFOp9MSMTv4zjMwYvuXatLu3jrTdaB0x2dlxLzpXg7d7VanvOZ4OUbLmyrpmMDOecse7a58Tnn3GoJOrnwdlBwt17gALHzy2XQFhedSouNZ6hkLNt/A73mb2oIEj8D+3nJH6EAIE+j4G5V6eQ8zKvsdVa6Go+Ci2lV7v0ZlR3BSm0sdoERf+G7QrSQ=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e38cba20-fae2-4b37-51ce-08dcfdb0b2f5
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Nov 2024 15:44:14.0568 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: AyHpLO4wQYxzsILgn1mhAvmHpfzboqs27fPTXTDh82O2AsETyDTO/yYwQi82B4LGFVgPIye6h7PJ5gj6DuTBTg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR10MB4394
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.62.30
 definitions=2024-11-05_06,2024-11-05_01,2024-09-30_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 bulkscore=0 spamscore=0
 adultscore=0 phishscore=0 suspectscore=0 malwarescore=0 mlxscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2409260000
 definitions=main-2411050122
X-Proofpoint-GUID: HTd4jV1TxH2leHjYGTH8gHXfO_zzmm1a
X-Proofpoint-ORIG-GUID: HTd4jV1TxH2leHjYGTH8gHXfO_zzmm1a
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

T24gTW9uLCBOb3YgMDQsIDIwMjQgYXQgMDM6MzI6MDZQTSArMDgwMCwgR2FyeSBMaW4gd3JvdGU6
Cj4gVXBkYXRlIHRoZSB1c2VyIG1hbnVhbCB0byBhZGRyZXNzIFRQTTIga2V5IHByb3RlY3RvciBp
bmNsdWRpbmcgdGhlIHR3bwo+IHJlbGF0ZWQgY29tbWFuZHMsIHRwbTJfa2V5X3Byb3RlY3Rvcl9p
bml0IGFuZCB0cG0yX2tleV9wcm90ZWN0b3JfY2xlYXIsCj4gYW5kIHRoZSB1c2VyLXNwYWNlIHV0
aWxpdHk6IGdydWItcHJvdGVjdC4KPgo+IFNpZ25lZC1vZmYtYnk6IEdhcnkgTGluIDxnbGluQHN1
c2UuY29tPgo+IC0tLQo+ICBkb2NzL2dydWIudGV4aSB8IDUxMiArKysrKysrKysrKysrKysrKysr
KysrKysrKysrKysrKysrKysrKysrKysrKysrKysrCj4gIDEgZmlsZSBjaGFuZ2VkLCA1MTIgaW5z
ZXJ0aW9ucygrKQo+Cj4gZGlmZiAtLWdpdCBhL2RvY3MvZ3J1Yi50ZXhpIGIvZG9jcy9ncnViLnRl
eGkKPiBpbmRleCBmZGQ0OWQ2MmUuLjY0ZjEwZWUzNCAxMDA2NDQKPiAtLS0gYS9kb2NzL2dydWIu
dGV4aQo+ICsrKyBiL2RvY3MvZ3J1Yi50ZXhpCgpbLi4uXQoKPiArQG5vZGUgSW52b2tpbmcgZ3J1
Yi1wcm90ZWN0Cj4gK0BzZWN0aW9uIEludm9raW5nIGdydWItcHJvdGVjdAo+ICsKPiArVGhlIHBy
b2dyYW0gQGNvbW1hbmR7Z3J1Yi1wcm90ZWN0fSBwcm90ZWN0cyBhIGRpc2sgZW5jcnlwdGlvbiBr
ZXkgd2l0aAo+ICthIHNwZWNpZmllZCBrZXkgcHJvdGVjdG9yLgo+ICsKPiArQHRhYmxlIEBvcHRp
b24KPiArQGl0ZW0gLS1oZWxwCj4gK1ByaW50IGEgc3VtbWFyeSBvZiB0aGUgY29tbWFuZC1saW5l
IG9wdGlvbnMgYW5kIGV4aXQuCj4gKwo+ICtAaXRlbSAtLXZlcnNpb24KPiArUHJpbnQgdGhlIHZl
cnNpb24gbnVtYmVyIG9mIEdSVUIgYW5kIGV4aXQuCj4gKwo+ICtAaXRlbSAtYSBhZGR8cmVtb3Zl
Cj4gK0BpdGVteCAtLWFjdGlvbj1hZGR8cmVtb3ZlCj4gK0FkZCBvciByZW1vdmUgYSBrZXkgcHJv
dGVjdG9yIHRvIG9yIGZyb20gYSBrZXkuCj4gKwo+ICtAaXRlbSAtcAoKcy8tcC8tcCBAdmFye3By
b3RlY3Rvcn0vCgpQbGVhc2UgZml4IHRoaXMgbWlub3IgaXNzdWUgYW5kIGlzc3VlcyBtZW50aW9u
ZWQgYnkgU3RlZmFuLiBJZiB5b3UgZG8gdGhhdApmZWVsIGZyZWUgdG8gYWRkIFJldmlld2VkLWJ5
OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPi4KCkRhbmllbAoKX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWls
aW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2dydWItZGV2ZWwK
