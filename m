Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id AFB98C35FFC
	for <grub-devel@archiver.kernel.org>; Tue, 25 Mar 2025 15:38:57 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tx6MM-00037L-38; Tue, 25 Mar 2025 11:38:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tx6MI-00036z-NO
 for grub-devel@gnu.org; Tue, 25 Mar 2025 11:38:31 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tx6MF-0003Sb-JT
 for grub-devel@gnu.org; Tue, 25 Mar 2025 11:38:30 -0400
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 52PBfmGV017682;
 Tue, 25 Mar 2025 15:38:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=y1T+McLkd9uVhjq1h2
 SI2ala+fFRPofBBlZnDN9H1lU=; b=cYEVnwc/4dndrq+OJIkDgNWGb+VpYHxdiI
 Vl6r4JuFIL086k6oOJGA+WzbR2qIysuvRkpq+wQswWXG08bjhY2/R1NtsFPdslFO
 GZjIQwO4DTdQKfGcijFLBHl5As9DfWXGrF5CBYulrW7b4EkzXnEC7nsEAMWzybUj
 bszyVVqkMdlJobFKyu7ukCJOiBt021o6mlOt2HYNU4CCgiAMaxQqBoF5DMJ8Upn6
 dMvNvYHjF43AhKFs+XZXSzm2/yqStIpuO+MvXtE4Tdc8YTJd1pLkG1qrdwJ/a1ji
 COW8wErfDfdHmckhRls1zYBjQAg02Q/7THyeFOgR+TGSCXOLMx8A==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 45hnrsffcn-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 25 Mar 2025 15:38:21 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 52PEw3ue022844; Tue, 25 Mar 2025 15:38:19 GMT
Received: from nam10-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam10lp2047.outbound.protection.outlook.com [104.47.58.47])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 45jjcdtppt-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 25 Mar 2025 15:38:19 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lLuebLelZlCRGM68QvXdVPZM3rl7jpZMLaeTpErSJYQd32IkdINkytgXBIgWZPLtNiwndR6QkAOSoj+YJBNeAQc29IMZjx3Z9GwqhkU48lijR8GoNp3Eq5otobLpTONSt1XxeuEG0JINoYw4OBrlKTdv30jHPAl7tl/0Sju23LMeC37c9g7LXMQMnmxFsGs3RRCx7KDfYI/rvfnuoEc9t8naEUoZYExJ7hxyDAuEv7hZadYpfmBHABoyGkm4097kASK6HGqKG1QN13AxQgfcXUYCItrM4jSmrstQA1l+CpBog3xwcyitiHCcblxiXowOeC1SrBeBbIi8VMxgIXrmJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=y1T+McLkd9uVhjq1h2SI2ala+fFRPofBBlZnDN9H1lU=;
 b=JqEmZYg0iIqwRKJeV8vmSidk4pZbdCdKDB1HlqO0ZQCc3OFzS+GojeH/keD6W/WP7p/ICB68uxs452jMXb+0NS0uKR+Y1OR7CTr2o6Kd2NNcrwj2AHhw15msE4+lES2QCLKK0wrELfc6ICrk2tqt5spAdeAFGkSOUa94kdnd/jWUjuuuNmcllZd0LfI6155Ao4YY1M1OYB0F++gdqq0/LF0pfUk5feSSz57aw2okYheG3PpbQWFlymh+ORMAL9R2z5pX8PGx+HDFmjUc8Hq+j2tv/negV3qkM+kMX0DIAUPjkp4eJFO6J8x94ni/VWgfp0lWU7VxBUArIkYv2DMhkg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=y1T+McLkd9uVhjq1h2SI2ala+fFRPofBBlZnDN9H1lU=;
 b=MH/qQIalQaFTbfPHjuv/Uo345wC9xs5yjrDICxp/TvXhup3IV9IVtP3N/u++XsBYcPBc0cPEk9sJPpY5s46LF9C9bADasAmWx7n3HM6IimZ+MHygs7RZErF4SHmAmG1JlUbNpAZYBIE6HxbiYvLm+dmnnGJwAib8PKlz+wIKthg=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by DM3PPF905D77450.namprd10.prod.outlook.com (2603:10b6:f:fc00::c37)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8534.42; Tue, 25 Mar
 2025 15:37:50 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%4]) with mapi id 15.20.8534.040; Tue, 25 Mar 2025
 15:37:49 +0000
Date: Tue, 25 Mar 2025 16:37:43 +0100
To: Gary Lin <glin@suse.com>
Subject: Re: [PATCH v3 05/10] tss2: Add TPM 2.0 NV index commands
Message-ID: <Z+LNx6k6hl28bPyq@tomti.i.net-space.pl>
References: <20250113030713.2119-1-glin@suse.com>
 <20250113030713.2119-6-glin@suse.com>
Content-Disposition: inline
In-Reply-To: <20250113030713.2119-6-glin@suse.com>
X-ClientProxiedBy: WA2P291CA0048.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1f::10) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|DM3PPF905D77450:EE_
X-MS-Office365-Filtering-Correlation-Id: 4f6438ac-8b51-4ef7-496b-08dd6bb2ffd6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|376014|7053199007;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?hYNZopmDlLbuy/p7vCevT7OQGbjHeMlQSaPrmWFBeJ2h4ebR4diE1OrH0GEx?=
 =?us-ascii?Q?nB3gb2hstPYq2mjBQ5TC6tQgWrZppl7XerNHrc7k/tK8vbQWemrg8KlniSwR?=
 =?us-ascii?Q?NKPRj5Zr7Sr4qc/w2yOQQJInwYtgfPi/YVQOXZcOYIbvDXr0S1EGdjahjJ46?=
 =?us-ascii?Q?rdcwp0U1XsUf8cU0M4b6GmzBbb1diudMT3cV0FTu6YKjSeEe46QCRxQLLWGA?=
 =?us-ascii?Q?pwQSi0pOi12z4qZeecL8X3rP9BSE+dSZyRCwXJhkVTVrWWafUEOGuRJSCLFq?=
 =?us-ascii?Q?n6qSYtENJSzX1Uoa9pbqNU9D/IEQ7c/PCqTeSysR5f4BSANfg4tpbDH1hh4/?=
 =?us-ascii?Q?6rzUCpbMdsXgy1BV6CuJcD58I4SNjKZcixzAyZXGqpTpG3oU+vQgXRAPYXJJ?=
 =?us-ascii?Q?vHNGmtTA7Hoo83v73rxaCUWrCEgrh+6h73qe2c4Pz1jSFXEor3lEdg80M/tc?=
 =?us-ascii?Q?4KcWNoPtBhaGiEyj4Xb4dERIoCP73toSg2AOVZSEhxM9AamnVOkEPRJOiGq/?=
 =?us-ascii?Q?GQeT7fL2Zgj0yy8yu6bNmkWRlOIj7C724BfkDnWwYgrg/kz3jyez8yKYbVUn?=
 =?us-ascii?Q?rCIcaEbmlvls7wvy2ib11sw/RIvJ3X9HuYV3fO4e4qgj48HB1VDN2tPYSuqH?=
 =?us-ascii?Q?/QhhK/Uxczn7KD1QxU6NpJoDKpVqwbf7ZdVtG0c1qVPNXDwpBtIGlGrAd0oZ?=
 =?us-ascii?Q?VnulyUKTrecWMT8yAXUIxKTKwxzFspxH1ion1skz9Vi52zuTcrsNaYiEGPUm?=
 =?us-ascii?Q?TlfxQGDn6WsoPv0g42B8tuYmKMh1B/w+UjXkBK2iQwsNTKSJjgIdU6wk21iL?=
 =?us-ascii?Q?/fk+Q3EaNO0XzQwCuds+NL2AiLS9uLIHKU4RLFb64xtigg17XOzXHwu6y+DI?=
 =?us-ascii?Q?sY0ov7Gxp2PbXn/CexXYzBXaVkCNZodGBFRVA/0FzvfWsPNu4WWDIqiOoYvO?=
 =?us-ascii?Q?jbL0zT5IJTxEnv0QyGOGq+QQEz1kQb/BpTFVDJPuN58EGJdbF/BueGNTGj9F?=
 =?us-ascii?Q?wQLnVof/Xmcj9YWdfaQD6AFvIFMtpM++jiuvWXZ6wfyAKlM89lm1PgeoaYuh?=
 =?us-ascii?Q?u7b8TcykOnbVmIRqRKFL+cBcO4A80rmMD7uvqFnxDvH6hL1tIV5FE5WX7Ihe?=
 =?us-ascii?Q?vJ8tyJP1/SgPVbBOXPVGi1I1IscREjgZEQHTO/xuLoEj0+J7n9tdeTwGg51S?=
 =?us-ascii?Q?L1+Tx8yk8xnCTu0EbViOEg/iF6TwW3qFmDCRwM7PVGzrJ6GMmPSno6ANU+cL?=
 =?us-ascii?Q?QQube/Nhun2RWcY6QkKGpeU3KW32+oGoUPqdfokC1+cx+//NYVO2XjJ2lzYg?=
 =?us-ascii?Q?hMoQOYPUvc7jly9GMzt+oT7vm94WXELCH6T6qwqE44oL0A=3D=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(7053199007); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Ug1PfZKXNj8S9z348BYJLimbDr6L2LPbz/37FNDisdynvvKiw631gT3Kftet?=
 =?us-ascii?Q?GaZAlqqNqOPYllNreV+Asb82xj+ulqR22rcY4L5QAhxp6tfLvI5bH0ggUNUQ?=
 =?us-ascii?Q?iEHg6QiBNNcGFIN6ksW1zVhCa+pCoJpbqHiVMx1cjjqH9UUvxoaCGqZ7vmHG?=
 =?us-ascii?Q?QyPREfTSamHsRIeLkMqJ6m1kfeXkMOKz4hY+IXv8KGWuVbq7+V8VB/Fx2Kvo?=
 =?us-ascii?Q?51zsBQ7t3MOPFRa3Uvkjlpaou3gTVP2dHAyj+T6r/1XGF70QKZSfynYub3Wq?=
 =?us-ascii?Q?8y0ClhtkwkGtB0icWbzIpbfgvgV6wMX5Zvqz3nHuk0OTx/4GLeMOcfuMJbJV?=
 =?us-ascii?Q?YVlf/RlEsaDzfzWCoTDzZ/1vL+Gt8aaxe+ft1JU79P3rRgj3kC4b7p+hpg2U?=
 =?us-ascii?Q?g7l53z7izJhoj4/50e01aEk5KFadaB6pWgN6n7n1KDS4zk6DP3nuyXUa2HXF?=
 =?us-ascii?Q?AiYGwK9qOu4kbugrBTIt6jpZyzTAvIIcDPAF9mYHYTZ+95VhX1KOA6+tZgJj?=
 =?us-ascii?Q?ioNtCW1Du4MCRL8IwiMqpBllO7QhvMNuHb9hbCaqk8Nn/v/YNEy687jaZVSG?=
 =?us-ascii?Q?5FwD5VsE6lwar0dRSrMuOVtosuhtm1luBITIQHTwcY7AGYxdedhUc5rx04QH?=
 =?us-ascii?Q?4RLEyVERyhJZkXEUa7bJ8b5g3tTQxs33IoJoLSDQywGIVSEAc6vhMAFCsP0+?=
 =?us-ascii?Q?J102dBLQY7ZqBeVhvlRBiIoV9QzaC+O6twSlEsvCKbCAklHJxnRpzawMuK2/?=
 =?us-ascii?Q?SqRhnxs7lS6ceyKqLdML907kDFyOKch1RURQL7f2Kriy3INs3SKjnQKHoJy/?=
 =?us-ascii?Q?qk4N9mGoSKUPKslx/HoYneFwOFIFg8kh1YM97UnwXrL3M0SFSNworbzNXLZs?=
 =?us-ascii?Q?bMUgCVZDq47ClnDriDAxWRmMduN68z5/mpIix9rcOGeXVWbnDhDBDKPeRHT0?=
 =?us-ascii?Q?YYbC6N2uyjjnn4MvAdO90nQcnClS893CrJNw5msswH6Iq3MdLIfBpbi4sMe6?=
 =?us-ascii?Q?U7g1BE65KT9tBx9Tr+CSOS9YKdpW0tHyI4/u3vSEVL1MT0qnUc5Vu9w7BvDD?=
 =?us-ascii?Q?2wR040XUIGQeNxZ/P38UD8DgleHhgwpI6Pb6YX6KsdxY70/6RL354155kjoe?=
 =?us-ascii?Q?TOBGctztTmAcSa8LZgp5nesm4RJXhI4Qp5dswFB2ypcFR4LtEXSfkcgpigC9?=
 =?us-ascii?Q?ZypXah+qVJ0d6XcMD76IyekQmSstYiiKc+RY/5VdNyPRUE232mF9NbfhRUbc?=
 =?us-ascii?Q?JRj3yDo48w02LAesCYmD0YiHN956IabQRItH2duv4rYjOSa/d28DO+eNBoWc?=
 =?us-ascii?Q?AeOtAXmqpwfhQ//NKRkIuDeZyXLRItalzxLF9si8Y/CVwd0oGU8kqBJtu7m/?=
 =?us-ascii?Q?nUHlgBpX618i8FWp9YzK3jkqpfsmSGMFL+gL6xfJsyEcWNDBLhefbgRL1G0S?=
 =?us-ascii?Q?ALPRvdzUMWEyam1R6dDL3FZuERKCFJ8rbYJtIEkGeG+m0nqWTzY5KeurIPd7?=
 =?us-ascii?Q?xeVRje64C/VIVWXFWJkBjlBjyqhNbtaWPbtFKwdmPv2Zj2cuWTr/DaC6JoAe?=
 =?us-ascii?Q?I70he6sijptAOTa3fsulF4ok6jt1DaJ49xh5vLxP?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: DOess+chiJeUrEUCb3FL80JKoX8qoz5Q26GbVYqurlyep3jKraw/5SsuhZ7IrRmMYoI+iwuFvfEkRHppbbQ9+J2acpGPPVdyBqAvjr/xi/7Ov4VpqMkrQMtOf1KdmWcEQVR/Yc3zJdAms+84LQTXO7s8Rx7L067uAU2GD/Xy12I1vKRyPMMSJFRHXM8+YH+0tKU8gP+h++dUoMo9XKFXkTPWbm7wqpyHBQY6WQTcOy6RANjWVzhS5YqobgrlPfhvGVRTJbuJSltXAaYU95lyV/lOAF9SR+FWhJa21WUjhzF/Nvb4nrv/NVR6BIQpx/A++XvMq7FBrdJMp3QzkDn5U2bOx7JYmJe3onHhMHwMDD3OcbxgH/qPM84uH0RhMB7TKpX+1t/W/iV/IA9r1DSRg2fuYSQyAit5dRcwE5VyWLDRkVmASVMPEHgycKgR+kInJ5Yv4YgW3br/Gf7/Blqa0rhR2/CtuGLtFkNVO8UgRyHKJr/cBPxsmp2+ncNiiFbaWMDP563JBK5wI0x6mkH6Yr1CK7cogx56DKYjVfUnQeEClHz779xksB0Zzd2p0cWw1I+HHAlPLuedjKBp+kce5ddjJi8dXRMfp9AZWaVHV3o=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4f6438ac-8b51-4ef7-496b-08dd6bb2ffd6
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 25 Mar 2025 15:37:49.8435 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +y+KA+D5xteTpAA80DP3/Jm1q2JivHrKnh9C/iez2jqWKGHe9cyyhyHJfAHP9joescnT3faZ3BJb3JPJfHCssA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PPF905D77450
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1093,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-03-25_06,2025-03-25_02,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 phishscore=0 suspectscore=0
 adultscore=0 malwarescore=0 spamscore=0 mlxlogscore=999 mlxscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2502280000
 definitions=main-2503250110
X-Proofpoint-GUID: X9msiUUxLj4ncotjnpHaJb_qbBA2xvxY
X-Proofpoint-ORIG-GUID: X9msiUUxLj4ncotjnpHaJb_qbBA2xvxY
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 The development of GNU GRUB <grub-devel@gnu.org>, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 jejb@linux.ibm.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gTW9uLCBKYW4gMTMsIDIwMjUgYXQgMTE6MDc6MDhBTSArMDgwMCwgR2FyeSBMaW4gd3JvdGU6
Cj4gVGhlIGZvbGxvd2luZyBUUE0gMi4wIGNvbW1hbmRzIGFyZSBpbnRyb2R1Y2VkIHRvIHRzczIg
dG8gYWNjZXNzIHRoZQo+IFRQTSBub24tdm9sYXRpbGUgbWVtb3J5IGFzc29jaWF0ZWQgd2l0aCB0
aGUgTlYgaW5kZXggaGFuZGxlcy4KPgo+IC0gVFBNMl9OVl9EZWZpbmVTcGFjZQo+IC0gVFBNMl9O
Vl9VbmRlZmluZVNwYWNlCj4gLSBUUE0yX05WX1JlYWRQdWJsaWMKPiAtIFRQTTJfTlZfUmVhZAo+
IC0gVFBNMl9OVl9Xcml0ZQo+Cj4gVGhlIHJlbGF0ZWQgbWFyc2hhbC91bm1hcnNoYWwgZnVuY3Rp
b25zIGFyZSBhbHNvIGludHJvZHVjZWQuCj4KPiBTaWduZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xp
bkBzdXNlLmNvbT4KPiBSZXZpZXdlZC1ieTogU3RlZmFuIEJlcmdlciA8c3RlZmFuYkBsaW51eC5p
Ym0uY29tPgoKUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5j
b20+IGV4Y2VwdCBvbmUgbml0IGJlbG93Li4uCgo+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvbGli
L3RzczIvdHNzMl9tdS5jIGIvZ3J1Yi1jb3JlL2xpYi90c3MyL3RzczJfbXUuYwo+IGluZGV4IDg2
MTM0Y2MwYS4uODE2ZTViMzdmIDEwMDY0NAo+IC0tLSBhL2dydWItY29yZS9saWIvdHNzMi90c3My
X211LmMKPiArKysgYi9ncnViLWNvcmUvbGliL3RzczIvdHNzMl9tdS5jCj4gQEAgLTE3LDYgKzE3
LDcgQEAKPiAgICogIGFsb25nIHdpdGggR1JVQi4gIElmIG5vdCwgc2VlIDxodHRwOi8vd3d3Lmdu
dS5vcmcvbGljZW5zZXMvPi4KPiAgICovCj4KPiArI2luY2x1ZGUgPGdydWIvbW0uaD4KCkkgYW0g
bm90IHN1cmUgd2h5IHlvdSBpbmNsdWRlIGdydWIvbW0uaC4uLgoKPiAgI2luY2x1ZGUgPGdydWIv
bWlzYy5oPgo+Cj4gICNpbmNsdWRlIDx0c3MyX211Lmg+CgpEYW5pZWwKCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0
CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5m
by9ncnViLWRldmVsCg==
