Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5429EC021AD
	for <grub-devel@archiver.kernel.org>; Tue, 18 Feb 2025 18:04:18 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tkRx0-0006Ff-LC; Tue, 18 Feb 2025 13:04:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRwl-0005K6-TV
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:03:52 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRwk-00059n-7V
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:03:51 -0500
Received: from pps.filterd (m0333521.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51IGMcgX014034
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:03:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=EyjkhqS5OshtNACbaG
 duPHPZcVMUXP70m4TrEfogfmg=; b=F1eJs/4XPeOATEF4yFoiaWkcrZgi2S6Hj4
 Iy/kk01xG/SThoHo8iN0opLuaOSop4geBhBEnkA2taj3X6cFdqRmVv4QenQ2Lal8
 8bf7x4cGpQEW3uNSMXrZ2h2k6Kt1Zc9bmEG24MvcksoaFwoI+cb0Hv8GgpZorK/5
 ot9Ra7eEe7VukeVu/lXosm04DiF2Yhxody7HQzp/LGD/rZ8SJdM4LkrT/RcR927O
 8ilwXSK+P8GivSc1d2uVXu0/lR6KttQNVvI5bMjhhJDYR0TUD2nWA1gS0KftMIwh
 5esR/+74uBBU/yKRO/raL2+1BT3w/tz7DeSpHHOp4kx8IJV5vQxQ==
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 44thuaf5sj-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:03:38 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 51IHqg6g028490
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:03:37 GMT
Received: from nam10-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam10lp2043.outbound.protection.outlook.com [104.47.58.43])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 44thc95x59-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:03:37 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sfpDuqVmyhBfmdew5CKYv+aQHEsKqc9pyMC8atJrvxcp1TgFPBHXEuXz8vOmUl8ScsjUGCSAVL741xs3Aq+UnNSlRESiykMv5I8Ttgk4ekOShASPu3Lz8arm//dLDcRs2BJNmOKO1+CmDoNcWf6Yghld4xg63W+ylrP7oC3VMe8qiwYkWTom2ViNajq5epNOaKinEW08i9i2MSPMq1TO91y2fEib7GDjo29q4EoRa1gRQ5FwrG5Ziif4vLeJPxQgBtFpWnJ0logphZa+HdorTuHfcSfuDPUJfIgA475hPEw6FxlAn5zZCblZNWVp5M9/t1dSgCWn/viNLzECDJwLmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EyjkhqS5OshtNACbaGduPHPZcVMUXP70m4TrEfogfmg=;
 b=dRRs2m1SaYaNaD7mOU5SxLG1wTavVSeorjXB71JtROUVpAtCzMRt+3cB2jZFeIMZi4+jIoe+yM95lRUdLQEVplmXniJxPGynXQ9iUepN8XVCzO7zonQz0FxzvwrZeLFOjiaXmzVr+hZyCV40CHvTFO+6Emn4AW4M+WUZ7BNtNgU0CDFtGrlF/hiGaEawyMo719XMggEPiRnRvVYnXfHuZY6CB0Dl8kEVmw24AEcLPymDVmIVaLh1KLSrJQD0HyTArhcfznDeq/65UL1dezdLEVxP6ptBF340mitUx9sSjPBjO9skOhuTPpxT06ijGXjZfvPSxhrHUMK1nbYqcynC/Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EyjkhqS5OshtNACbaGduPHPZcVMUXP70m4TrEfogfmg=;
 b=Cc3RdN5df1l/uMX8KJjQHnfY6gpDOasCBnY/KlMlJVhy2PtklusGwnfV0AVJc7rfQ8rXD9e9MUgw3OWxBtl8/tY7uFn2XH2KQO2CBUWYLBSQaKbJ5HKgK+uvxyDMtsakZYMpb9xghtxhvhLshB3HdXp40Sq39mCCGBITt/Z0BL4=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by SN7PR10MB6452.namprd10.prod.outlook.com (2603:10b6:806:2a3::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8445.16; Tue, 18 Feb
 2025 18:03:35 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8445.019; Tue, 18 Feb 2025
 18:03:35 +0000
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 40/73] gettext: Remove variables hooks on module
 unload
Date: Tue, 18 Feb 2025 19:00:46 +0100
Message-Id: <20250218180119.16617-40-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
X-ClientProxiedBy: WA1P291CA0010.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:19::10) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|SN7PR10MB6452:EE_
X-MS-Office365-Filtering-Correlation-Id: c0ff5fef-b72e-4c3b-6c51-08dd50468ffe
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|376014|1800799024;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?eAO55V+piqXGaxwAK3eo5+XxmApCv3nS7AO03xTLaxRfaT8ropJczAAqZ3D5?=
 =?us-ascii?Q?6NblBO/QZ8mIoxwMXvs/7+eusxGUPx9w5TBQ6WQfW+9jf5ryx3vB4XB2BaT1?=
 =?us-ascii?Q?qCjUdWJPS8xsNslBbt8Z4ECmsM2EK7Cy1xkqkh7z4p0ciOmKOjLX4GCQEoiP?=
 =?us-ascii?Q?PWw5WJHwu+jcvtAG/LeZnCK4JLlnEUXL7ujHsf2Erd77w4YO+Zd82QF2lsIy?=
 =?us-ascii?Q?VlS2fZiQIvRCXVc1BxTff0/qqoBsGDOXT9j5yQwOSlHlx7BQFodpCqTF8XAu?=
 =?us-ascii?Q?M79xWuLxRPI0j1kGY2V2t+jJr7Dk+B9rBjr58Dujq29DZCtZwT3azZJ/k6v2?=
 =?us-ascii?Q?Cz7UbQgj8DvVmgmkIAkB1riOm1QC6Q43u2TiPNTOOOnJmNVZ9ST2uo05khKR?=
 =?us-ascii?Q?bCvae6PIdGHTknxnK1S4HPh7nkcE1xvwaYI7jenq03DGECq0QIfYCzDheswE?=
 =?us-ascii?Q?EPwImiSZCbwLrXRh7GhPx8yjNSgT2VnQEtJxGwMGkv3EJyHdPjvJFTwW/shI?=
 =?us-ascii?Q?hItwxtOredg++A4TSQ1opzThb0Ht23MHvKrThWn2k46DluobKmlSPUjirEoe?=
 =?us-ascii?Q?aFWlSif1MhhmY1dAXs5o9dxC7T4EhtDhDq98/9vpNymYS7TyTwBGG0ebbJ8U?=
 =?us-ascii?Q?nhKzBEgBasVot+XpvA3wzSngp4vds6GTYxexOzd1CM//mzQJ0FclVS3Urn1B?=
 =?us-ascii?Q?XqpoOSZk5/YJsk9hTO+XkU3hwXJ5vAtqrs58HhbC+47G1zGuOjRJlbvawM+2?=
 =?us-ascii?Q?ALheHgF6wW9qtns+zFVXRaB0T9RVMjHV+Hpk0nQmb7/TF4NTv2eDQ35dUesS?=
 =?us-ascii?Q?6XqZ+U+Oxsr3T2RdEKaPu4JhuFiZ1tJROtx/jbbuERfKfbO5EZ/3UyNXutlm?=
 =?us-ascii?Q?gK8TUeAstK6XTbv4CCjqLCJt2+l9npZhvT9AAnyCINRdv/VfhdJC2zaTtTzQ?=
 =?us-ascii?Q?YZ0qrqdVCcHDWOabeSJxCbUOONLmp3wwxs7KWbZhpO1jsKjPpqt+JtgE4dBY?=
 =?us-ascii?Q?cczH/qBpxszCcu1scOY3fiXqjkQyWX9OBS+PSNbYDWdVhe0ETWPrS36NAW1L?=
 =?us-ascii?Q?/cLKwigwO9M+d5XHS0x40rW1PdxLI3XNOpB78K7I9QUPFAAVR2MtnZMo0Bwo?=
 =?us-ascii?Q?dMRgqCrHIz/gDQDPqb321wG/uD9zurZafU+8csneD81JODYvxjF6T/hoX2XJ?=
 =?us-ascii?Q?UH2WKc8IecFua7qPuH/31qZIL8RH63kAfP9hXSoSyGoB+j6c0iEgAi72Mrz/?=
 =?us-ascii?Q?mVjiK5OIaJpnbJfWIz+hBAfl7+Xf53NJJuEZ+Huguhq/G2fGlaUh6Paas/Xo?=
 =?us-ascii?Q?4DjMTXcmeUVx/A32evSa5ri/++T6z3AM6S46KuxYDWQpBEkqh6vSyYKIRKsD?=
 =?us-ascii?Q?3ue3AcoqrCJh+fxi3m3Nh3eCEM/Q?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?TsuAFZLqChNhlUbf0P6LS4ZE1ziy+tReqmeR91ywQ04++QbfNUOXxEsf4LBz?=
 =?us-ascii?Q?s0ORDznHvSkyXrMEHsTfEfQ5QonEKV+f5W2LWw6oZ40fPMaQ5J11Gq7y9gsI?=
 =?us-ascii?Q?kYbHIdWn/cTbsX4xBnZAGG+7fW7YyalsOnWRjwSidgZ6v1V3sKR6KpdrvSdQ?=
 =?us-ascii?Q?FVdFCqPUBMHAmACIaOZXdxAJa+lPlZCQNOjDUNvTRhoNvkKB42GX9dR2VwzT?=
 =?us-ascii?Q?UHR88ewA2/yviBHUSAjrdFwos4rY6ErVwyrozARfI5gmCauYZcFrjXgwsaql?=
 =?us-ascii?Q?HEYVYSJtBcITY24ZC1w21DL4TKyoUnJW8MRB1oDRNUaZMALURdREijTNXo6m?=
 =?us-ascii?Q?tY//1eGOjQZlLivonhjXi4dsaUyYqPLz9HziF6Oz9qwUG7PfqPn10JRgoyMm?=
 =?us-ascii?Q?ot0L55v5JIej5po/8j/Hlqb1HvtZjA3Q2ANebGaoBoNVlc64LUc4c451I8Wr?=
 =?us-ascii?Q?vY6bdrUGZUh87fIYnVFHIB0pfwm8ejBYWe5stT3pVfyMqzbo78MQPp62lwvU?=
 =?us-ascii?Q?OhpGSkvA+GLvDxT/gNg0OdbNZdgVFsmhMP2iX3uqgLnv7/iGAOLpBh0qAZHW?=
 =?us-ascii?Q?GizL46673UFi+kQ3Akf+qwjRoITedVJe3YzYlshJYEGlPetmsHEmTpCWRy1l?=
 =?us-ascii?Q?phBAA9h7emr0AuIzj8mWRePtul5TBPwgmkXVuCYWspRMxfTG2iaAZTTdheVk?=
 =?us-ascii?Q?IlthVxgakdZd0cNR1vABGqOqBYuzsGPbisKjdZwnzPgjpAYCmvv0RcU8KbUm?=
 =?us-ascii?Q?J/6/6mIsOxTqJR9VvZAgllaXXzOyWP1snAtPcza+ccKv6/76Y2TZZll9ERnj?=
 =?us-ascii?Q?Je4++AhH0sT0MuPTqpCKbUspyekAt7fC/w3TOVQV/7NKgQYwTnVa/M7l279L?=
 =?us-ascii?Q?RGs8JJOE2/wbvqQRca/rF+0Huy2FXchxhvmKXPvSe904UzvzcFbP+g0mlwEp?=
 =?us-ascii?Q?tPPaMqtzNagtwzxUy6YnA+UuPIYBW+ANVLjF4e9r2S2KeDgWREmFnMWmh/ps?=
 =?us-ascii?Q?VVa2gCELvfRx49mBD6ZdHD++qB5IbUGWKVCnUsBnJc4PCPFJSPWXxboH4Fz6?=
 =?us-ascii?Q?UYOIFgi1fGK92X9r/RpHDR42U6XqAnR4sSV06c9ezTDyY+Rrc21oW8k+skYr?=
 =?us-ascii?Q?v6lUW4yRnJUScWVT08O7LIBiKLndA+m2ozEHWjgHYqJksJtx7ocdSQrc3hIs?=
 =?us-ascii?Q?fWUrqpde0gO8VRubM9KLiJZKnik21mWckTKEeQYbsmplY+UHWJMrMLeX/KRd?=
 =?us-ascii?Q?st0oCX9uXUogWnY4rAP6F2u4SFPVFs/201SpMUjNu1/PVEo6crrop9grb0mO?=
 =?us-ascii?Q?OZICpWCrwAMwDDN57mexs7RoOpQT6W93xJ36ULW+DWFnvPFIn6E0m/L+LjSQ?=
 =?us-ascii?Q?SOs4YFILagnkITXcT5gH9lvobmJ/wrynGFX17lh79SggCGYkEtQW1riGYgpI?=
 =?us-ascii?Q?CqHyFqemvdqIQWoBuIi6t7K+zcqr7dg7jxucAmGjl5/lxDLGyy5NIKFG8IED?=
 =?us-ascii?Q?OftYyrNexIHHrrXViEZcYWv+6vYrumZOTKa+1pCV8XDKOQauCL2+vjk6pyre?=
 =?us-ascii?Q?FQCukpXI6aGEgMswE9yZlYPq0hO08n3r6WeLTumYrwgydeT1mtHC416dh69P?=
 =?us-ascii?Q?OA=3D=3D?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: DLNAdi8GQoPaezcO7eKDMT1c/DtVG1OGt3iJ1m8qQrGNy2DIf3xwoEWBPIue97fowgD9jEI66sGpM0d0+Rdvy0WAUvskje8ldRUj42jLxQQzBFQD+Ttwji8LQOaEBov67CA8qd9+prOLfvYPiWLgH0odj+Rk7iWXqLax2rS/aaLillWiIaqlq2CFfXBHHpTHS//DJFYqH2BgGmTq+AFfHEvzZNnQ+zzNj13iDOakjeciHMyhHSnew/zCJdmKPcpxR94fLGJIVH3rPw5ElB+uIbsK5ERptir/tw0pv+WyN5cON5LVOR9sLEdDGfggdkvxsQOF5M+pC1O9Vy5Eu3/Zbb6j9AvmunBzhz1uTDrxqw2tdXOvC4hobXIfPDrqPBuNgGraWEV4jSjDvhCdWWEWDuuTIeA4jaG9+XEV59kry2naeZz6qnnwgSO71sHeDXxLh6wppXlprEK5RNTxW9m/sRjajKqhUOSkgat1P3n3FRBxlboIBcDJbjspgkBZlaq6jHTsfVLWFDN5L2dyKxXkxVbgNWDsjUboWFoV6BDZ7AqK70Q2Sl2PjHfdaFkP/VipdK6BY3Y+WXNgFfjL4z42cqsFAGUJDiL5omk0axW5l7Q=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c0ff5fef-b72e-4c3b-6c51-08dd50468ffe
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Feb 2025 18:03:35.0989 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: m/tf5Hc8kiYS2pL6jALpZjaT/O18Pb/FFd9DNb9tNYunlquA94j0G90R7Tvoxq/NbZPRhEtRf0dgkBY9C4OSQw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR10MB6452
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-18_08,2025-02-18_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 mlxlogscore=999
 suspectscore=0 phishscore=0 mlxscore=0 bulkscore=0 malwarescore=0
 adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2501170000 definitions=main-2502180127
X-Proofpoint-GUID: itfczdPbCaezpCnLtYtrDVQtGjeoDfKz
X-Proofpoint-ORIG-GUID: itfczdPbCaezpCnLtYtrDVQtGjeoDfKz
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

RnJvbTogQiBIb3JuIDxiQGhvcm4udWs+CgpUaGUgZ2V0dGV4dCBtb2R1bGUgZG9lcyBub3QgZW50
aXJlbHkgY2xlYW51cCBhZnRlciBpdHNlbGYgaW4KaXRzIEdSVUJfTU9EX0ZJTkkoKSBsZWF2aW5n
IGEgZmV3IHZhcmlhYmxlcyBob29rcyBpbiBwbGFjZS4KSXQgaXMgbm90IHBvc3NpYmxlIHRvIHVu
bG9hZCBnZXR0ZXh0IG1vZHVsZSBiZWNhdXNlIG5vcm1hbAptb2R1bGUgZGVwZW5kcyBvbiBpdC4g
VGhvdWdoIGZpeCB0aGUgaXNzdWVzIGZvciBjb21wbGV0ZW5lc3MuCgpGaXhlczogQ1ZFLTIwMjUt
MDYyMgoKUmVwb3J0ZWQtYnk6IEIgSG9ybiA8YkBob3JuLnVrPgpTaWduZWQtb2ZmLWJ5OiBCIEhv
cm4gPGJAaG9ybi51az4KUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9y
YWNsZS5jb20+Ci0tLQogZ3J1Yi1jb3JlL2dldHRleHQvZ2V0dGV4dC5jIHwgNCArKysrCiAxIGZp
bGUgY2hhbmdlZCwgNCBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2dldHRl
eHQvZ2V0dGV4dC5jIGIvZ3J1Yi1jb3JlL2dldHRleHQvZ2V0dGV4dC5jCmluZGV4IDdhMWMxNGU0
Zi4uZTRmNGY4ZWU2IDEwMDY0NAotLS0gYS9ncnViLWNvcmUvZ2V0dGV4dC9nZXR0ZXh0LmMKKysr
IGIvZ3J1Yi1jb3JlL2dldHRleHQvZ2V0dGV4dC5jCkBAIC01MzUsNiArNTM1LDEwIEBAIEdSVUJf
TU9EX0lOSVQgKGdldHRleHQpCiAKIEdSVUJfTU9EX0ZJTkkgKGdldHRleHQpCiB7CisgIGdydWJf
cmVnaXN0ZXJfdmFyaWFibGVfaG9vayAoImxvY2FsZV9kaXIiLCBOVUxMLCBOVUxMKTsKKyAgZ3J1
Yl9yZWdpc3Rlcl92YXJpYWJsZV9ob29rICgic2Vjb25kYXJ5X2xvY2FsZV9kaXIiLCBOVUxMLCBO
VUxMKTsKKyAgZ3J1Yl9yZWdpc3Rlcl92YXJpYWJsZV9ob29rICgibGFuZyIsIE5VTEwsIE5VTEwp
OworCiAgIGdydWJfZ2V0dGV4dF9kZWxldGVfbGlzdCAoJm1haW5fY29udGV4dCk7CiAgIGdydWJf
Z2V0dGV4dF9kZWxldGVfbGlzdCAoJnNlY29uZGFyeV9jb250ZXh0KTsKIAotLSAKMi4xMS4wCgoK
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
