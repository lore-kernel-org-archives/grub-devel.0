Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BC30EC021B0
	for <grub-devel@archiver.kernel.org>; Tue, 18 Feb 2025 18:06:42 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tkRyZ-0004tb-QK; Tue, 18 Feb 2025 13:05:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRy3-0002ue-6k
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:05:12 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRy0-0005Y8-QC
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:05:10 -0500
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51IGMasl008568
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:04:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=d9E6umJxsEZIXKC4hR
 TSq/8E47o8lau8qcdm11byyUI=; b=YcWgjq7AfodKzxlPCf0I5tRZT+KTZ2dqBV
 H569NDr4QHQi98l84cCH6l7orJWsrIxFp3E12WuUEvVUDs52/W+W9hsH5jYO2oSd
 avtIbj6GauoSX+zH65Pwf3btWl774Tga6UhnDGXR65pTB+CxpkrVGtgyPCw8RHEQ
 Q21YnEdQg0nc5yKvT5Mv/A/nzBnN3eYUgslY/Q/6EKm8dCAjS1Z8rMW6QLk2IU/n
 KMoYxPrODP7YIU1OS0y6VLi/ouiKqRq9J9tbDPLQa17cbLx3FYEUFNjbijOhXgTa
 AwLMJCEqPAAIyRf1yVfaq4jomf0QR/0TRnyTg3M/bOHbryAs2zvA==
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 44thh0782w-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:04:57 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 51IGasGB002043
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:04:55 GMT
Received: from nam12-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam12lp2040.outbound.protection.outlook.com [104.47.66.40])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 44thcfnve1-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:04:55 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=i04UsaAoF1Q0hcNB0EnZcJSuMREGuZ+r3wTAINh5UsIxxDAPEzvXdKhfpiFbMWu30yfT8HhFMTd1Qw8dH/6y0sYNZUFiYLx24YjOYrUnoXY6JPo8KPVZu5XXAvn4jX3A3l50ZSaksgiloIG57cnEPQuetfi3+aKOEnVDl3CtS9dj0Q2sf640NPTmnEWRAdxM2uP2zG+d25DPropWX2uOyHOnpvsh/CG3hveJIMlHJ99NX6JnfV7wBi8NfSLDaGMiqIg0tKYAEflxxNnyUlBoLRojYgNvdehs9yGhSDeCqXlh6463bQTKnlxCDEYcYkSvb/O8BAkgy5O+SOGMS2soEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=d9E6umJxsEZIXKC4hRTSq/8E47o8lau8qcdm11byyUI=;
 b=R2A7KnT3kbvKoX4BICf9vc4v87KrCWXP0EFbT/+GljsGVnSbV9NyxBSJsWHqPvXZB+mcjbDTBRa/JW1kkjIO3WnOhXBDDyzqtdmPZBNqZFP4KXTs1Rhc1Kn+7NrqDj75Yy1KYDkZVOpPd8GmiV4ZLa/z0bsMioN7NnlA3huu63fBK77y2YbNBNc0vTOujB2k/uXe1hjC4fzFzYEp+Q4vgwL87jfzlIpHMYAiqc3uFZOe6dy0B5garAMieippn0tvUwlCaO5pMCdo/EKIvZeqUJW0Xek1/xrRRXQGkXC/I8IhybbWfy8OgPO4kfIhZeMg9U5l73hFMwBBRX04jnLLVw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=d9E6umJxsEZIXKC4hRTSq/8E47o8lau8qcdm11byyUI=;
 b=mamsQ6U0WxpzMhFYlfK7lBDzEthO5zWJ+zxUifG4IP2Qi2kH1Yrt/Q62RyfcUbs7BS7704SnXJF/jyh1r2NsWdVCbYUEArb+1K8ZQVAdy0wGXJkAPMcGFHC8j1q11yGpDm19c6vx8WWhtnLs2VdH6Dh6VoOdo7DbMDSPQme9cwc=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by PH0PR10MB5845.namprd10.prod.outlook.com (2603:10b6:510:14b::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8445.16; Tue, 18 Feb
 2025 18:04:50 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8445.019; Tue, 18 Feb 2025
 18:04:50 +0000
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 63/73] net: Check if returned pointer for allocated
 memory is NULL
Date: Tue, 18 Feb 2025 19:01:09 +0100
Message-Id: <20250218180119.16617-63-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
X-ClientProxiedBy: WA2P291CA0043.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1f::28) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|PH0PR10MB5845:EE_
X-MS-Office365-Filtering-Correlation-Id: d7c72659-da8a-41f4-8db0-08dd5046bd05
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?DKB2t6xC88FK6+xuIOK+x6cQVZ+bnwcNpnZQaAeGWvXjE+ppIvaT7FvHBLpb?=
 =?us-ascii?Q?23j9L7mq0gcJc+TEeNwIbLsQM92PVMdYKpmc6mk0BOsl3/itHx+hBGk3KJ+o?=
 =?us-ascii?Q?JxBU1m88EuLjwkd1m/HKv4wz5YzX5vvr0Jz2rv88VxkVZgWmIwnntk1mTswK?=
 =?us-ascii?Q?Dy/YdRB/dLglHL4BcojDOO2jc4Ujmvh1N1qsMPQmRJvnT8/BUD3E4MhcnoO+?=
 =?us-ascii?Q?vZ439AbvaI8a0rSUPRp5JJDELQbInzSFngN6oL7c7up2+ovHcaHIQapegvu9?=
 =?us-ascii?Q?DVWT29/GpHp52Rs9H7FGPySPAw/n/D44kAdOqDRydEaL1nDGpDlYPot/5STn?=
 =?us-ascii?Q?Ip8Scx0Stk9SoSzlvIkMlavfr6t80F5XASY/6Nnscd5AyCYzZ7iau4wuVOFR?=
 =?us-ascii?Q?6bIsmcVydMOs+EsiXuj5o7o6p+0LkZKK0CcoFIRb/vyn+PmmJX27y9r1tGBg?=
 =?us-ascii?Q?3YcFz9On5V+/cOql4HRPTfYOHbI49lC4aAMPodSidTqrTYfdP1Py16+hziED?=
 =?us-ascii?Q?cX3/O3O+OZvSWuUihNCRoU13AF+QrDO4cpQ5Xr9q2BFjKbqrhqOMN0kgcwDt?=
 =?us-ascii?Q?TcvTG+NcHvayLpiIJcRuDZlVrv998A9sfCWq9cJ/z01VlOk3zs4z8I1+QO6v?=
 =?us-ascii?Q?qrRnQ3EvY6xOhnGtcTEBh9e+Bqs7pxoHHG0neLVIgNrkdQzVFE9yLm5xMTmT?=
 =?us-ascii?Q?185CJph9apGyIYHrHhsreiVOrmHiGLAvJBEKTv4G8ohUEIQiA2i6lb7DC0uZ?=
 =?us-ascii?Q?Z0tfR9ryTjwKa/JMkScrisb+loAV3bxASHH8ybwlXlr1V5UwCw82b5PoI/pE?=
 =?us-ascii?Q?dk4G89pkhWkWH6shZptOU5mFz+vcqpI7Lv98xF/BmIGP6S+6vIXBdh2sXKrf?=
 =?us-ascii?Q?V+RF5HE7O5AcXpK7Git4gXb4SCCele6Q7ce1naqjsnQFw+V+9QqTOicFQEwN?=
 =?us-ascii?Q?8QrzFtOQhxM3tK8qLkUD/V3L8O+v7GVvpoA7xYPeIxw8epv6UR21OnmAU37g?=
 =?us-ascii?Q?XB9pQ/nAB/o5U9aB0pq92lhL8/TIZED0DARj+UHXQ2pE4jCK6ZLmiOh6uk0Q?=
 =?us-ascii?Q?PRNvbJE6dNZDMeRIX4D4jx/9Qp+94eyd9pH5nbka+/MqeIqIzYq/zRoZLvBU?=
 =?us-ascii?Q?9FsyhacAg/qzWXS0/5h0gfo6cj6sRdOjCyY3qyXm880YfkWrZmBNTWSkwU+7?=
 =?us-ascii?Q?fO3hQYjZe1TWpN6eF8yXNwKQeHRsRmjMWx2M7i4nWWggcCGo3Han30MnJkX3?=
 =?us-ascii?Q?t13OxPqhTmJln2ESS9+6CTIEbX7SmAUQiU5bqAUL6TJ2NXur+KXT4YlIEsfj?=
 =?us-ascii?Q?M+D3wcIWrfJOdcT5bCz10CjHCUSruY8Vflvx5G2rXcXpsbkmdWXNXRoDV0iW?=
 =?us-ascii?Q?Sblg+L+Fi9u7bhWNcl//241OaMl9?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?JaedJeGjNEwy6IuPkrXvFMV+iUmdMa5+ZcgeFVX8l189En15+73ZVQhxstjf?=
 =?us-ascii?Q?vYLOUiXEZfRm54NvUKLLgq3qKlZThAuBgW92JVy77xnXHg+D2O8GnyyTJX+t?=
 =?us-ascii?Q?b2mSEMDaroCP79M346ikgx2Dfasoe2v21/PuukBjizY7V7PWwWbfg7AodlEM?=
 =?us-ascii?Q?hqI3iS1yGHneHOMzgvMjPfmr8fbG9/0V9pI+Q+EoFhMDQCuuys6zcFYPOEVr?=
 =?us-ascii?Q?9HGhgi3oCYjRrlvIdUJS7Xv1QKIPyyfnigntlwLULycYnxKCFihB9M3Mn4Xk?=
 =?us-ascii?Q?4iYB7ENeNsASnuXlcjsbYtGsn4EBE0kOU6j/qGaMsvNNJvMJl5GMx67SLReb?=
 =?us-ascii?Q?as//myDVzI/pLcj2Wg/xOrTt9b0R+lWYVyLQkZ6p0qtlqxrjo0ro6iqnpz+I?=
 =?us-ascii?Q?B60FZy8+BtAcCqV8sJconKKbcIsCl8kSf3MWsLNbYLE+Y/EbmMoyr22j+wFq?=
 =?us-ascii?Q?iB4lI/RR+j9D+lAmr7CEx4Tq+LGHomzbZfn+NBMrfu6C0XiUt/kvDeLcFDI2?=
 =?us-ascii?Q?Ansv/+K/u1/n6l3cIuIsUT9+Xzn8p/ZF2m7PfHohwXRuC4LhFYi0YoeDJ+ce?=
 =?us-ascii?Q?rgRnL17so5FHBIm+gaszxQ41TYBYfJIE8qqVPbPVJlarVZUVuFwHFftEO0nb?=
 =?us-ascii?Q?ooQ8SvUexHodcphaT9Q5clUWa8bKjZ8i0+zMc6iqYC058WebUfg0zeU58TRJ?=
 =?us-ascii?Q?mlmjtCq8AUAzYuExlTpq8rc1RW6QNiYYR1Y08N9kRIxkkdTeb5A6MQMVJ9tF?=
 =?us-ascii?Q?Hf8syTWvKcf9iF/LLO/keVaxJ6/b3Wq3rM3GmDiTsa5MvCk1TAnGUbXvoFxJ?=
 =?us-ascii?Q?eP4nAmX8yRfn9ajKrAYut0x0OO4/gGqAqf2zWUBeByteHCwyT/CvF8qohccB?=
 =?us-ascii?Q?4KsqLAtYaqEGU6rtaf1CcjCRYPCV+dnf5XcMplZQn9IUsB/KCTQFd0bcvAIq?=
 =?us-ascii?Q?oTF30pWZqd65V6Cm4J0FdWaLcr9zYKwdXPQXaxhqKLtpwTMxb+hJT5jnQrrT?=
 =?us-ascii?Q?KvfiAU2jgH0ZsO6gAk73+M9qqcXSRaGQopKaCCgBIXvrK9LakVEQ8mwACeOV?=
 =?us-ascii?Q?ALqDHmIVsgpxSixR+bhzpYKl63fBZDxQ3K2txSbH+tiYObTAxCXeh2vVkjdz?=
 =?us-ascii?Q?5H0O0+c0U92ObXrgcEaUjzWp+lpmBypCXwL1wzu8TylfqBnLYVa1PRr5KlLl?=
 =?us-ascii?Q?7VccJ4IdwSsTg+6KceORVAYLphQW2i7+V+uHxcYljUU9xbClMVy+k7qHXDtE?=
 =?us-ascii?Q?UNE9EIkMrOxdjjAflLi6WXvVMbbS8RS2heC+5eOy7rABOMZIVXQHZ+7+OPkQ?=
 =?us-ascii?Q?ZLeHo80PGc1A9TisWo9bqjPcIWZQST4vK8l8iyy0b0dlMT/CJrzdXNOGmF2c?=
 =?us-ascii?Q?eNkeNetXkef+dTwjNuew1Wg7rdO4mx6J4YWCoJjsSLHKdiGM0muDkkVziggi?=
 =?us-ascii?Q?/l+y0r0dq/z1O2+AwxVa58/kXohC4SAHShDfNlxNFzCxLay7yzxw6p/VfQuO?=
 =?us-ascii?Q?MqqIMB7byclbGuaMHeYEbi4JCWkzRuA1jFNt2koP8L9usQnFVtlq2ie5xLUx?=
 =?us-ascii?Q?qT4pMLsRvQoOILgVZ0x5r3qAnvZM/TDmc33Dfw0/+Zv3CVJt9aqfHVxqkXQd?=
 =?us-ascii?Q?Mw=3D=3D?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: fAYwA3X4rvxZ3y7bnMFnlWk5WImZWgVYALWiBBZ2Y3oQy1wgINEQZpaX7ab2/gRtEeFGTYgmxhE77Pbwdu+2ccJciyfwUkAtAaAxcDXltS7EMRmTdHiRpii6o8HQigZ+BG9DfjIaKFskokY3nrJI6as45rhjELKUCbqYOgX5X3Ktj2nzAF504ExGTCEXr59Codmxg3F+CMmTPYoywbOq+OfZVmJN32oD3D5bslbC5qHoCFfjfNIsKHDHzvtAUmVhKzmbV51UH/7hPbozKuaK91jMHMlKl6BwtqcfIwmclRD+ezK/jHtRAzJABPhEJwFcx1ZHPYPO7qFPgFDaP79ts8wIKLFwGTlilRQTMI7bf0UCXJhJQOdp0Db3FXUSnCu6VQqExdePFcTAzYVz5YaZtIO8FVNwK9dNK/PgHlkZ+EwmhRnVyYvy69hKuVG29Id8lanq3j453C9NIyLj0n/1w7yCFP2358Cf5ms51Y0kjmzyyavipdkdcMExZ25QZb15APNS6lMJxUx4v9d58T+L08tXSt3JnvnFe7ElsqY6kjC4KjG/umXiunwO4KL+/w8TkXrBWFbdFqXq0ZOBFS0vtyL/HSGfISx+smiUzkTBlm8=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d7c72659-da8a-41f4-8db0-08dd5046bd05
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Feb 2025 18:04:50.6393 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2oSQITXCq9Fnq5/LJSsn5CyQkeiXdXMkHrYMblqc/gCkgXfvMH2ItuJ3D4+krRGQyyrku2m6W73didRJqpRUqw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR10MB5845
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-18_08,2025-02-18_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 adultscore=0
 phishscore=0 spamscore=0 suspectscore=0 mlxscore=0 bulkscore=0
 malwarescore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2501170000 definitions=main-2502180127
X-Proofpoint-ORIG-GUID: _2QLWl88EMm5Ee7_jlzKQ-YJhUKXKzZH
X-Proofpoint-GUID: _2QLWl88EMm5Ee7_jlzKQ-YJhUKXKzZH
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=0.001,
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RnJvbTogQWxlYyBCcm93biA8YWxlYy5yLmJyb3duQG9yYWNsZS5jb20+CgpXaGVuIHVzaW5nIGdy
dWJfbWFsbG9jKCksIHRoZSBmdW5jdGlvbiBjYW4gZmFpbCBpZiB3ZSBhcmUgb3V0IG9mIG1lbW9y
eS4KQWZ0ZXIgYWxsb2NhdGluZyBtZW1vcnkgd2Ugc2hvdWxkIGNoZWNrIGlmIHRoaXMgZnVuY3Rp
b24gcmV0dXJuZWQgTlVMTAphbmQgaGFuZGxlIHRoaXMgZXJyb3IgaWYgaXQgZGlkLgoKU2lnbmVk
LW9mZi1ieTogQWxlYyBCcm93biA8YWxlYy5yLmJyb3duQG9yYWNsZS5jb20+ClJldmlld2VkLWJ5
OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgotLS0KIGdydWItY29yZS9u
ZXQvbmV0LmMgfCA1ICsrKysrCiAxIGZpbGUgY2hhbmdlZCwgNSBpbnNlcnRpb25zKCspCgpkaWZm
IC0tZ2l0IGEvZ3J1Yi1jb3JlL25ldC9uZXQuYyBiL2dydWItY29yZS9uZXQvbmV0LmMKaW5kZXgg
MWFiZGMwOTdmLi42ZWEzM2QxY2QgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9uZXQvbmV0LmMKKysr
IGIvZ3J1Yi1jb3JlL25ldC9uZXQuYwpAQCAtMjI3LDYgKzIyNywxMSBAQCBncnViX25ldF9pcHY2
X2dldF9zbGFhYyAoc3RydWN0IGdydWJfbmV0X2NhcmQgKmNhcmQsCiAgICAgfQogCiAgIHNsYWFj
LT5uYW1lID0gZ3J1Yl9tYWxsb2MgKHN6KTsKKyAgaWYgKHNsYWFjLT5uYW1lID09IE5VTEwpCisg
ICAgeworICAgICAgZ3J1Yl9mcmVlIChzbGFhYyk7CisgICAgICByZXR1cm4gTlVMTDsKKyAgICB9
CiAgIHB0ciA9IGdydWJfc3RwY3B5IChzbGFhYy0+bmFtZSwgY2FyZC0+bmFtZSk7CiAgIGlmIChn
cnViX25ldF9od2FkZHJfY21wICgmY2FyZC0+ZGVmYXVsdF9hZGRyZXNzLCBod2FkZHIpICE9IDAp
CiAgICAgewotLSAKMi4xMS4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0
dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
