Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 090ADCD37BD
	for <grub-devel@archiver.kernel.org>; Wed, 12 Nov 2025 20:21:34 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vJHKy-0002wJ-90; Wed, 12 Nov 2025 15:21:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1vJGks-0000CV-TP
 for grub-devel@gnu.org; Wed, 12 Nov 2025 14:43:47 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1vJGkq-0004sC-2Q
 for grub-devel@gnu.org; Wed, 12 Nov 2025 14:43:46 -0500
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5ACJgZdF022839;
 Wed, 12 Nov 2025 19:43:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2025-04-25; bh=WFqMTNx459IbWVBbg1
 TmjnkGeUQjLmsFLkqO2wGEFsk=; b=ABXPJ4g0PLva7Ch+PM7UDdgXfgPxu35eID
 jJma9DPOZR8e38IQIM784OSfv1z5eMJFRIcZT7FfYN+5oXhOyDeKjtjX2aBMRofJ
 qiVVmyBh+FxzDU4jWiRiePsZiEaq9JwKkqwIHHxHessEnVah7nXkqyx2Ny91ETlL
 Y64Se4JYofZt+LdtKQJLB/u2VqBz+yahYCfGxTGyXQQFeqo9mqA/uqSirR5mw8iz
 dT/u7xggI9sSmt3iSDsvpMWvQfvL0t8h72ivkJ9VtB8Br+k5AgOOA+of6RNtuThx
 WmdAJXTSKGWLZZX3WaTwc3PaPnzvbZb25XY7+DyEgINlpaMhIEwg==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4acxfvgau9-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 12 Nov 2025 19:43:40 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 5ACHtVO6009946; Wed, 12 Nov 2025 19:43:39 GMT
Received: from ph0pr06cu001.outbound.protection.outlook.com
 (mail-westus3azon11011058.outbound.protection.outlook.com [40.107.208.58])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 4a9vabpaeq-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 12 Nov 2025 19:43:39 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=T3frdFEbG7a+U6Wzjg1bhaOZUNZk8i9rA36LsKxlkWIVbXx4vKbqxY0TSVsZwFbIuw4pbHmY74r1udRJyaZK7W50oti6OT+LqipoO6FL+U84u9OKWG/hVT1NmcmHc5GhOCinNmt3neS5OoKz0e+c5BkKXZJ+EaACCGGXbEBoLL80MXdgnM1yWpMHpkfNWTw/j/bcvOD9PO7vT/BOEgEWY9w6WVDN72T43731+00pr9PQB5qfpmCvdc67uiHbg3MyhnwxBbhJeNVY4l9tQwzb5oehMg0fLR7gUlDzJI0AyjX5rVWHsxRvLfGGrsuXRqL6cf+KmfFNtFVzKLaq9k+60g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WFqMTNx459IbWVBbg1TmjnkGeUQjLmsFLkqO2wGEFsk=;
 b=jNjEqu69gsmfi+Ux60lXjzuoyvLX9UL9Honu61rdbQjacMf4hYrU5zHtPSgiA622ETL4WeIf/46xfcuMWpg9AAu7+skmFQUt0o2soKatNuosBDRnBp/lAOTQNMhqj35/lXl0fCevjaTLnmgb/rMoypCkojKcqzoPYSK4+wz/4ymeVXdzPIE2mMvTxGUz+liFE7D0H4eYdQX9vmLUp19uNYEvKyEXAWQPK61r3gxY1pH+/JlkqGY2N4g59Tu+MPqJ2rAnIvUxASPZXSDkw29vuiUOGSDFjN1dTzMvAMaMNUKvKFwlGiEOfoVihpzWM3Nd9dOoPZRT0HIS/eJ0De0S2w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WFqMTNx459IbWVBbg1TmjnkGeUQjLmsFLkqO2wGEFsk=;
 b=DeZSF7zRbVMArCFCQ4wb+HQ0eWFo1vtxuRP164cAyIkVAk3SftjgnjFMLb4NI1WsZfvjlYo57d/sn5pRfZW3RAkJzVDBugT9cHvnByBdXTx6+xtgDunKNLyo3dOO286UQY7eP2HPUE4Vy17VspJqtNUmguoZgOHrBd3/D8t/PYs=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by CH2PR10MB4389.namprd10.prod.outlook.com (2603:10b6:610:a9::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9320.16; Wed, 12 Nov
 2025 19:43:37 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b%5]) with mapi id 15.20.9320.013; Wed, 12 Nov 2025
 19:43:37 +0000
Date: Wed, 12 Nov 2025 20:43:33 +0100
To: Avnish Chouhan <avnish@linux.ibm.com>
Subject: Re: [PATCH 0/4] Adding missing grub_strdup()/strdup() failure checks
Message-ID: <aRTjZV/z3S3mOMVz@tomti.i.net-space.pl>
References: <20251110145722.55123-1-avnish@linux.ibm.com>
Content-Disposition: inline
In-Reply-To: <20251110145722.55123-1-avnish@linux.ibm.com>
X-ClientProxiedBy: WA2P291CA0042.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1f::14) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|CH2PR10MB4389:EE_
X-MS-Office365-Filtering-Correlation-Id: babf604a-97da-4a69-9a54-08de2223c5ca
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|366016;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?a93w82Yaf7UEeh7zPV9xz2NkASnKqNn3lsmxgObQ6s2Lb8ktN8Xi2iAXrZRX?=
 =?us-ascii?Q?OunuWP81wTDauaBpSsTerfQ16nJfjjrn3f3eqySj/9LM8nyGIEK7Jo04lysg?=
 =?us-ascii?Q?eFcB9+03iVD7sTXX+0Sq1BMXBfqbtJ83YKsmbwNQEKbVi761drYxPRN2gyXc?=
 =?us-ascii?Q?/yhC1ojaBhyHCB+Nv4Js3EkuRMQpQ85RuRP07vdlja19R5E+U834F/5F0Ncm?=
 =?us-ascii?Q?6tXxQld1SjuSNUkQ8wyTTgIvnN7Apgqau+vy1E28tOoKBeCw40lKGeS8+39P?=
 =?us-ascii?Q?taIAJcEeXgnHlwRzu4cAL9Zlw4Wp1FzOvAOKiSw2Auu3yDQCzrQzvSO8uoN5?=
 =?us-ascii?Q?X4nbklmqEfDpxcpwGKEjxH3tqfYtPSNJewGEjPdWA2jFQY7qN79SaC+FHbPD?=
 =?us-ascii?Q?3VWDKMWsoBDraIBxMH0xLD3TA8CYY2JVfCZy2sxOarsYAcY4OoyP/g4MjQKg?=
 =?us-ascii?Q?/q0QZCcGXFBZMKmMQ/s67j95YNAMgMnm5+jB2exQsb2IliQp2LSaVQWy7OTJ?=
 =?us-ascii?Q?zKO2TdqXqwqbcKQsJdjEcQteK4E1zq3ClFDnvFg4bo1SEHHEOFMBMzfs/9rM?=
 =?us-ascii?Q?gcedC+6pPNurIjQgS32pg4PmshG8VbGxhzN4qpVzT6anFU59X87Eb1+pNPdM?=
 =?us-ascii?Q?RY/wJj1Gm4ixSQBRh3Hn+rtxvrfkVNpTo3GpzSw611kiNO1CuVMerDbucwhU?=
 =?us-ascii?Q?8nuup14LnTDZ3hy2L2Z9fQ8P5zeMf4WQVSC1ytODis9H/vYZW7CMysQP1U5x?=
 =?us-ascii?Q?VrvNzzZQB8eiVINvlngUev/+GBciH3SZBKj/Jxi4YIxLgp8NgV9/a+F/m8ER?=
 =?us-ascii?Q?0GFoOVHXNBNop9+ssw375MIuOxjZ/L15s0hk7BdaK7FXYbrPT8U1ZfKU8Y2F?=
 =?us-ascii?Q?OhfWa6Q20psM+AZcbdm+lkJf11NLluOxZv50PPxHgITLsFMmA2ykwpv/6IuQ?=
 =?us-ascii?Q?/+++S3i3Kpbgp6CzNYhmsJ65U0liQFTZ1iJLNj81ykaH/CkGJeEuIaNbr7IL?=
 =?us-ascii?Q?CpuwgWtfFVpaSMVXwHJyZiCYkuOhrVw9aXVedxSc1bOM1wC3LH6L5XLS98nV?=
 =?us-ascii?Q?NbnYO4Pk78PB2hmU+EYli1aab0k2KxPIBXltJveL0HiJ2t/NohD/TyJqHgyd?=
 =?us-ascii?Q?5T3c6MZEjpFJpUp5hNpwpJhkMkVs6P3NNqRr4yaxCyoS74TMTsxoybdGn2Xg?=
 =?us-ascii?Q?w6hpQpCsWA7dsu05DxpirguWQyMRdqPOoasq4xovo1Zk6Rqacrdd6gTq5qUR?=
 =?us-ascii?Q?n0hApYiWusYz0qpfitKBHkW9ZWUCTfTS53QVdsSrAEYj4DchHTW/o2RuLPmK?=
 =?us-ascii?Q?c8vVwXR5aERYeVP7o95KW+RSIW+E6QK36cGw1Nq5yeUURGk8ADUkeo278AuS?=
 =?us-ascii?Q?2+nt5O2Y/C7okzepW2Afi+TYUXiKK1d6mG9CT6cl0iHmRFRXO8MxVF2B8Pdq?=
 =?us-ascii?Q?uTTX38Y+6HqTvweVO7ieVrVcblBNAhsl?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?GT91gPDTyTKkGRnGDnwiI4Wv7CujuvjPxCuMYIIqjUygbSs5JODQp1oTgzA6?=
 =?us-ascii?Q?RCFIuO9Ckn0MHhXubTu8sR26zskgF/BIIrh2vf8e9dqQwbtrIGnVAzKb/Zja?=
 =?us-ascii?Q?4MccjHT3jtoOIERMGpO/6c6jrEkP6pgIIZFTzGurnZQcKkv1hVGP5IFM/wHc?=
 =?us-ascii?Q?+xYub9G71wcO4L8TDAtpGjQ1WCGrU/VkhLXKhZfGGtR8TREdOO+PFuh54Aix?=
 =?us-ascii?Q?VqtTK3rHJORrECEBKgdPFs4mWLjWzIF7Pl4Vwg3ybmTYyzM08F3sPZ0ngQgX?=
 =?us-ascii?Q?A57vkgKa9j9IBDhQMAoOr5+edZSGSrDCD28u44F3kBVeuIySaFxsVea99k7/?=
 =?us-ascii?Q?J34AXaDobnhbxpnI0vXlDQsfWQD8GytCwpHjrGQB454AafIzb467XP4+p0vi?=
 =?us-ascii?Q?h6g3kztwbtVGV1PzZTiINwt/Z2UwAJVQSpJzR2v7iw0VpMIDFYLBiIylXV8L?=
 =?us-ascii?Q?PRg4EApkc+Yw9U9viThqatsSQZkkyLN8lkJwNoyyL3cSJBqIOFkZ53V2fix6?=
 =?us-ascii?Q?olJr2UVb5SFNwpP2Z5yQCkKc8bS5cJmztrUB31TTdk+pEjG0G9WEq7JPNqIg?=
 =?us-ascii?Q?oPlD1hqvL2yTK73d3pqVx0MNRFq6QtOB9TBbgfPTf3Zna7PklfesMTynUaq5?=
 =?us-ascii?Q?WrEEK5b2+cmwjjrLT8VyPbUfZsyyzEJfg54png67uQCmNGFkFU59Sbq9dB+W?=
 =?us-ascii?Q?/B/+42Y+8qMUQAGLO/vfH0r3h8K28dw58UiU2BDHHP1ZalIxRPwiB27LaygI?=
 =?us-ascii?Q?OE5CKtlIm4sAjMxB5f4t5mRzaJqNj+hBp9rViqQPPuCLgZWsLBMSgqds23YH?=
 =?us-ascii?Q?8Y/weUqoKElZPEI2RkO8WKScQnbxKU0AVko2E5GCSvhuuZlTEKkLA1BZBxuG?=
 =?us-ascii?Q?c7Ad8HOweb94CeAhmfs8Ewgi1z5TJIJ6xfqi9Zzpvf8HfXtuyIPXeO/y9S1k?=
 =?us-ascii?Q?bT6YbSoMoWjszROv6HtzgOoTdZH+0H3Kirx4WcFXUIrvmm1DuY2STnttTW2H?=
 =?us-ascii?Q?3HI1/Hks+EaGNWq6chQKgMO22LrWVKBlSugKeNKrKFKf35ZBvZwaPYABuVqh?=
 =?us-ascii?Q?K7iizp5TXGMsixJIgDLSvPieOZwX40R75tlUwCxgE2gG505NDxNeDvpE3zoN?=
 =?us-ascii?Q?hUy6Sd21r3F39F7zBxIxoPjyOioSPay2JVryJeDtRb6F2XdFj27p74IrNXRg?=
 =?us-ascii?Q?mRn3oKz8Vetpiw0DOn1fqXDsCsAzNo2quL8vQCNneF3VRw+epDZTXMRZ78u9?=
 =?us-ascii?Q?pr2/g1W2kfdFrEr9i9ZFbD9u/gh8Zq5eu6savLkIjHaUT07PiZKcnozrB8p2?=
 =?us-ascii?Q?6XZo0AxMeqaCJGnVwTHAvye7l66D1QFSCiDgn4OmS/kz0QFqtHrGTdFDX6Ld?=
 =?us-ascii?Q?bWIMKvjsCLY1g6UvwjjYYQh8mpgME4EadC4oRvdfK2/x1Dnz8aRCYVw4bb2t?=
 =?us-ascii?Q?2CnZNFYn3P0U5UmSj5eKJdsmebZpX2QN9TWOoPyNqBquD+3SertCAMT6SNks?=
 =?us-ascii?Q?LEkZP+Gc7VMknfgS2zKseUnSd9LHUkO7cMiRBoPGovLdqBj8A3z1JOHJqqYF?=
 =?us-ascii?Q?xCV1uLm1SxBcJByUbNU4bqpoK8NBoAEajVEf5wqw?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: ju+d+GrVifPeJT3LwDtikiRCTh+WeS/QNjte2gNDPuv00k4VSBBeCSObmm6hwuUyhDskzn8i67dy4P6ZahNOz+TSN3vfi6OR4yS60dCyJiijBsCg+IM7vJbRr5SOccH+XWdHOzqTrti3HOh6g6eWdALPHcRatn38i9nxQgaoJAMgzEFKqdXmAdIzRCpZ+W1eTvTektiTm1DJxuP/vXpna9bWju1V9W6wrZJBk3S2JeN6SKDFxS6jHdABtgEd8AzsVCS6d36aB2r8U0MJoMFi2U2ER5Ej5ESBjeaFz1LDtpZNHjnc0p/Oz2Q5VqRhERlyf/AQXyU6Ir+nX/FDWQ5SX3cHacRhpRdXDtTw1vqGVv+UyfQsCpyLo40BZ3694kmnh/u4LAlwSMJ9aIihYsDWnJuyapgjuRbwC4TfnV/J+aqwrK8CC6PN7avtZGGBDZZRG4WSoi91a4+mdxTxdZNkKsb1YF/8oWsVCTSjQoj+8OaFc+irU4mSx7htc4uR0MqQr3I1MrZbp0K2B9CGjueERaKSnkG+gLtGbcIYKajpYJSgnTNfCEG5dwd9AId958+ZJUbqx8F7XyHzlmifKtdgERNIdIdRDNQp5GmlFQXepf8=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: babf604a-97da-4a69-9a54-08de2223c5ca
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 12 Nov 2025 19:43:37.3098 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TqvanKg8/5AFyqh9VCz9DCuIa/ywBPi4TmTy3tYot/qvwLPh5anuDPMQ7VuQV3iCdj767rh0t6OQ6DSpwVZ85Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR10MB4389
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-11-12_06,2025-11-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 malwarescore=0 spamscore=0
 mlxscore=0 bulkscore=0 suspectscore=0 mlxlogscore=999 phishscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2510240000
 definitions=main-2511120159
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMTEyMDEzOSBTYWx0ZWRfX5q2k0SAdbO4c
 c6x1xOFR6SPIYrbLH9KEBMYw6aZNF4QbKiiilvnSPlu5LquKAMPHebNOrKEJwQRYN+YnI6/HqhK
 vWeCLoHy4lQgwdewnd+D165+CaMg8P5ukSrViXC8Tfj1+rB5LyljmS9McwjVNlNDt+Ai9F/cf7f
 dMYYZyCPKRLXnOv3j57kVWbVzb0DOc1MVdpWGZNk+hwk72UwXPmJxjlW5Rnu8cKkJ+8ol0aUsNc
 tiqlhVI3/1E1oNUyQpX1bsE7KNWLdQdR6+uin1dAxMX9NOq0qsQhp12dOO/MhexuM1/Xrb+0Vns
 LO2ZdJSLqSsT1G4tfNOl4aXA6aJwzFJjhlxd1lAzZ0smnD26EUMGIPWB1xTrux2UK1g0UY6G3Nm
 M7ddG/dZKQLeiwbkCSTdBQNBAVu0kA==
X-Proofpoint-ORIG-GUID: C-M5VfKK6FftNQNnqFjQ_Jtjhblzdv6c
X-Proofpoint-GUID: C-M5VfKK6FftNQNnqFjQ_Jtjhblzdv6c
X-Authority-Analysis: v=2.4 cv=FKYWBuos c=1 sm=1 tr=0 ts=6914e36c cx=c_pps
 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:117 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=6UeiqGixMTsA:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=yPCof4ZbAAAA:8 a=IXY7sNBRS9KsMrD_BwkA:9 a=CjuIK1q_8ugA:10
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

T24gTW9uLCBOb3YgMTAsIDIwMjUgYXQgMDg6Mjc6MThQTSArMDUzMCwgQXZuaXNoIENob3VoYW4g
d3JvdGU6Cj4gVGhpcyBwYXRjaCBzZXJpZXMgYWRkcyBhIGZhaWx1cmUgY2hlY2sgYWZ0ZXIgY2Fs
bGluZyBncnViX3N0cmR1cCgpL3N0cmR1cC4KPiBNaXNzaW5nIGEgZmFpbHVyZSBjaGVjayBhZnRl
ciBjYWxsaW5nIGdydWJfc3RyZHVwKCkgY2FuIGxlYWQgdG8gdW5kZWZpbmVkCj4gYmVoYXZpb3Iu
IElmIGl0IGZhaWxzIGFuZCByZXR1cm5zIE5VTEwsIHN1YnNlcXVlbnQgZGVyZWZlcmVuY2luZwo+
IG9yIHdyaXRpbmcgdG8gdGhlIHBvaW50ZXIgd2lsbCBsaWtlbHkgcmVzdWx0IGluIGEgcnVudGlt
ZSBlcnJvciBzdWNoIGFzCj4gYSBzZWdtZW50YXRpb24gZmF1bHQuCj4KPiBQYXRjaCAxLzQgKDAw
MDEtaWVlZTEyNzUtb3BlbmZ3LWFkZC1taXNzaW5nLWdydWJfc3RyZHVwLWZhaWx1cmUtY2hlYy5w
YXRjaCkKPiBQYXRjaCAyLzQgKDAwMDItc2NyaXB0LWV4ZWN1dGUtYWRkLW1pc3NpbmctZ3J1Yl9z
dHJkdXAtZmFpbHVyZS1jaGVjay5wYXRjaCkKPiBQYXRjaCAzLzQgKDAwMDMta2Vybi1taXBzLWFy
Yy1hZGQtbWlzc2luZy1ncnViX3N0cmR1cC1mYWlsdXJlLWNoZWNrLnBhdGNoKQo+IFBhdGNoIDQv
NCAoMDAwNC1vc2RlcC1saW51eC1nZXRyb290LWFkZC1taXNzaW5nLXN0cmR1cC1mYWlsdXJlLWNo
ZWNrLnBhdGNoKQo+Cj4gQXZuaXNoIENob3VoYW4gKDQpOgo+ICBpZWVlMTI3NS9vcGVuZnc6IGFk
ZCBtaXNzaW5nIGdydWJfc3RyZHVwIGZhaWx1cmUgY2hlY2tzCj4gIHNjcmlwdC9leGVjdXRlOiBh
ZGQgbWlzc2luZyBncnViX3N0cmR1cCBmYWlsdXJlIGNoZWNrCj4gIGtlcm4vbWlwcy9hcmM6IGFk
ZCBtaXNzaW5nIGdydWJfc3RyZHVwIGZhaWx1cmUgY2hlY2sKPiAgb3NkZXAvbGludXgvZ2V0cm9v
dDogYWRkIG1pc3Npbmcgc3RyZHVwIGZhaWx1cmUgY2hlY2tzCgpSZXZpZXdlZC1ieTogRGFuaWVs
IEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KClRoYW5rIHlvdSBmb3IgZml4aW5nIHRo
ZXNlIGlzc3VlcyEKCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0
dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
