Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 728B4C282D0
	for <grub-devel@archiver.kernel.org>; Tue,  4 Mar 2025 13:08:46 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tpS08-0002lg-Ll; Tue, 04 Mar 2025 08:08:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tpRzn-0002kB-HU
 for grub-devel@gnu.org; Tue, 04 Mar 2025 08:07:53 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tpRzl-0005A8-4M
 for grub-devel@gnu.org; Tue, 04 Mar 2025 08:07:39 -0500
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 524Cala2025750;
 Tue, 4 Mar 2025 13:07:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=xZokzSpiOpU4ZmBki+
 ltlKPuFSOYjpytV66qQ4k9emk=; b=JXeKyyvlFDDzbTaj3GPbDlX8F8DidgRaQ+
 3yd/QRkJxKL6x9sauSH/YdEwgbBcRHAY310VSaFgcedfrOYiuxSe4fyGBP7+Giao
 qR++AiXCyNbn5dXag54woykgCv3LUoG6J57D6SkC99XveavLgjh4uzZHjkLBx3A4
 GwlkGwJkPlrfLmaWNLyUprm6VeLC0IrTXaVgCZDiUN2c9TT+z5YeSx2EnDiehkFV
 WnMoPwnD3G/XlFojhDQfDTLVzvcFayR2Q3GRu3a05xjq6t0RKe+oGT7VSygHRUdA
 j6HpIwmE/PTywHhY7CNgIjmhyV0GjsByndXcwZtCuvGZpY/JbvZQ==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 453u81w4n7-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 04 Mar 2025 13:07:30 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 524D52Zq010962; Tue, 4 Mar 2025 13:07:28 GMT
Received: from nam04-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam04lp2049.outbound.protection.outlook.com [104.47.74.49])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 453rpaeydg-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 04 Mar 2025 13:07:28 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GwlPeB6aCoewEyALySNJy6vVsHeXRxMBhRd9V0EQwO5uiip6eDrQ6GM4lbsPUjk82czX9ptbuNZLCs8h6/Gu6zwWLIkTIAbIuBCvUYPgwdUOgHBh8G2Mln6D2YXF5bCkCB1kjlfVxKwksnrwcJohta0GZ1S9VkQwaGvXginLI858r3qekQdCwL5ZR4HjJ6lvxcbxQg3aga6g0OHLj/zuycTC/Yotir58xu7u8d9SlPGSiqn/I/LJlppIVD0AsjYUGirX2ih13e4W6jVQ/w070OFlmYmLsNq7UI271kjq3AJobUFQdQlRHLcnyJmZ4u+Rs1w3A8GnDPPZ6JvUc5Ig6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xZokzSpiOpU4ZmBki+ltlKPuFSOYjpytV66qQ4k9emk=;
 b=yixxAGT41K+6sQypWVaS4QB89duMSPly6g9h0FBlx0bXgAa++lKtd2YJu+n0CAnhsRg/W/uilsYLQ1bZgI0jAbz859SCBCvx7JAU1Ru7kl8OnxTXJ1OctIyDv+noaQrevug8m6Bm8YJ3WEZ6kaRPQfvxROohdra/xYwcGVURvvjuEf/4aXgRiMx5xCGGVha6FibuitMb5sjjxIFBJ2SiYBtyT/5+lnnDUoKCZXDOXfYMBikvfzg91DGtcVwMTcjnFEp81KEes2TZ9eEXkjH2cesPMWkGHVzWoJw10fyyZtIFF4KxnpP3oFSYpDPoE/lEvv0ywBagVfRTLFrMZvBOWQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xZokzSpiOpU4ZmBki+ltlKPuFSOYjpytV66qQ4k9emk=;
 b=yXE4ujIcfX44VGkWeO7P9/Q8vRc98ow1A50bF0iSMou9lxFtxhl2tbI+vDBAUHO5rKsvajXfqrhlPMfqMLdNo3534G+V5qIl7+nN1/lAOgd6nPhm7R6hUhVrgMt56jDlZrAbwh4C/+gXyJpOe8wjZADDT3OliIOItJx2cpqm3bM=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by CH3PR10MB6689.namprd10.prod.outlook.com (2603:10b6:610:153::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8489.26; Tue, 4 Mar
 2025 13:07:27 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8489.028; Tue, 4 Mar 2025
 13:07:26 +0000
Date: Tue, 4 Mar 2025 14:07:22 +0100
To: Andrew Hamilton <adhamilt@gmail.com>
Subject: Re: [PATCH 0/2] docs: Update Documentation for Lockdown Changes
Message-ID: <Z8b7Cqdpjyg0VdNz@tomti.i.net-space.pl>
References: <20250228215524.45240-1-adhamilt@gmail.com>
Content-Disposition: inline
In-Reply-To: <20250228215524.45240-1-adhamilt@gmail.com>
X-ClientProxiedBy: WA1P291CA0020.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:19::24) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|CH3PR10MB6689:EE_
X-MS-Office365-Filtering-Correlation-Id: 4d442c62-b4c3-4be5-b56e-08dd5b1d830a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?/7JsjnaIEn9hS765shvYvBVYLD2k8xYJ5Bq9S8ZrKzPTpuLyqu4Y01V9rZL+?=
 =?us-ascii?Q?h2zhk5xGRZs7GMt621xbtN9gehH8cGDK4uLFDKekl3D5IIZ75NGDq6EsAtWp?=
 =?us-ascii?Q?J9/Wuzd+UWr6FQDdJY0cfNQscEnV1HHw/X7AgqTuKvfhVKlpv0qPxpz6Qs0x?=
 =?us-ascii?Q?i5X8rL0VUbluupIzoY9If35jwMz8f1C0MT0PPZsrAwu5MCcfMSDafyQsChdK?=
 =?us-ascii?Q?/BORwcZLcrkovk2AvEPgOnX03V/33TQmA8drv1/APdB1qX8/D09P4q6h8Svp?=
 =?us-ascii?Q?aZ+n+XgaqbproJkxTmHw314ylLr9HFgfQx6kz2ZZc5vTVpShUEq2oZP7zXm9?=
 =?us-ascii?Q?BU5UEO2voRl3w8PsxnB94FivmEwN3LwIc1iy16u+52oXaT88yZorupFztSRr?=
 =?us-ascii?Q?U0TK7qzLaE1TUG0ZVNq8VP3dnsZ1okvulzNn1XSc36YJtXqz+5Azy7HA3LrZ?=
 =?us-ascii?Q?zWgMP0pzxSIL2zPNuD50guoQTZPOMhFfshKNsvLUXZUWFCPsot3hsXURw9ym?=
 =?us-ascii?Q?b5JG2i2cIPmKCyUazkYpxIG9tEMZTzzG70f79hN1dnZWYIg4vItdTPsN4907?=
 =?us-ascii?Q?QyQus4YClbiYSPoQfhLhexbeGuUwDo24Vp7Exkfhv+J0avQt07bltho2Y1yu?=
 =?us-ascii?Q?5WKnO5DVQVzOSJmoWlfXTnNxTkSSAmb2z+2tnmWitR4RIPvJCCBFgSjDozcx?=
 =?us-ascii?Q?pTDChOOfRB6IqrsykwC2/hLW/QVteFdtKB/RBVhHju/paM7HbKJpX9oDmkCI?=
 =?us-ascii?Q?oFhgB3UkmfKC2rQOGATVNZDbRHGRdgWYS/3FXHTM05592ZN6HqGvVT8ySdn3?=
 =?us-ascii?Q?rKp6n+vYmCMnph/oKqKctmuJke6o032BRk8e3bCom3ahUlrpW4TzMIHUzdtL?=
 =?us-ascii?Q?BgYyx+ZtDqEC09d3quy77BkpkPzlsP98P6dP7IGAIy6pNb5kyWCuAh5PinG7?=
 =?us-ascii?Q?FfuR8CF82xh9cdVyCtVJ2V+Pgbw1yC2lW/KQmU1AWtlBrYGpxo16RaTcZ05Q?=
 =?us-ascii?Q?7GBQqWgyacD762zJwYSxt9FP6QgWLqpD5XleafsBsxSRUsTPdvn07O2l6Znd?=
 =?us-ascii?Q?mSNesDAys211MKFsdfOWgMGqLM7h9gyoorRuuNEap9AwvRuO+gUNBJgg/mdL?=
 =?us-ascii?Q?O69KrUtfgvKk+lqN1rJU5burjqCacRq3ksxoazkQpX3M/Nna83g5PG+LDyNF?=
 =?us-ascii?Q?ciYMLkBbuuoHM9GPPtkzNE7DxwQgpeafLOKHS2DlF1QNZ8h0SFiyG7u0+zYQ?=
 =?us-ascii?Q?0eQyk9fX7BrPUUJD3NwGy3vfFE7ZcElQkV6f/z3dSaY6s3Vilq4PX8CImIQG?=
 =?us-ascii?Q?Pk0lE22AKJLClFrq93M7F3CX2ej0NxqOCCDhRJVxS3YriC6zbcgdh0ydE5xT?=
 =?us-ascii?Q?mfdlhPJDF50YPj0z5Gtnv8IGhnzE?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?c6If697UNP/vFx2JIStJX3fVcatHvf+Qk6i2jdOx7iE41ZPCR6PKo4kjcu+L?=
 =?us-ascii?Q?prQ6ioonlNS6q3J04SNZ8C/lAsHYNS8pwRVhdg9/RxKfDm0gPoR0vbsCqOO9?=
 =?us-ascii?Q?ffGzQkeOxJVKf57XdUmsm969KJM7MV2ZdUs3bVLd6Hwg2Md+1yGLvpW65Lno?=
 =?us-ascii?Q?f4wz1Dht6FsJ/BL/AZMszhh/5tPSwSGxr2sy6gC5aYLc05k3TwVQjVLPsdvx?=
 =?us-ascii?Q?5vbTzucouEvaDTvPrMDFkMVMO2yQFeJDw9f+bi9wL/eDKc+NYScP4MnJhs/1?=
 =?us-ascii?Q?iULKm0z01wDGYaI9bWhHR/IlS2eNwnH3YJ8mJwQkA8MgMbGbOi1mdXphvvN7?=
 =?us-ascii?Q?MvRR+6JoKXkdrdzy4xGeAQ5cJWI2HFAK3RBIuWmXkdyHGMDu7YQM2AeTTpZs?=
 =?us-ascii?Q?q3I7UaS74Pt4hoDCN/GD4NNWXlRjjYFI4A7OEBxea83O1BFXTWHL7hSp7Qdo?=
 =?us-ascii?Q?f9oRi102KED8YnigWC8FeMQHxms8C5vJM/8/QWaFhCI3cEGfkkmKrO1Xuy2+?=
 =?us-ascii?Q?oPYajDSHdkVdJ6xh1PTBT8ft/z512CU4W7qw5opPdTtAscv4SF/wJg6Lr+BZ?=
 =?us-ascii?Q?IRb0KfDWgEvl+ryRCuqVCf4HXSkh2jIzCrj1XdufGSm7usROOQWZEkolc3qi?=
 =?us-ascii?Q?/dDyKhdycwJPDaPv2MbzVA00+vHMaidRmsWJ+Tx8WllQnaGjzeQhgz3Ue3Jw?=
 =?us-ascii?Q?0JTZHCtv6Wjzm3y3Gf/fFFGoRH9x47w9CLiawoBESGPy11FmCNxSzDJSm0jw?=
 =?us-ascii?Q?2NOB7ZbuS5t2QGhMM65aew3Ns+P1QikNn5oPCDxpsrPd/qs3cZnkbMsRabP/?=
 =?us-ascii?Q?RBulBsQiOGb0qFcPIXBdzoZmVl9m4rojCcJ7jWRU6KgHBj08Iv33WAhEG7Ql?=
 =?us-ascii?Q?SXsYAJ7dt5JLzU8qBV7X+G06ZjEyzScjIu3jYVRknfbob/H6/WLAb6z/lFm3?=
 =?us-ascii?Q?b4ZUdIFhL/+NKfga1Q52C8LdMYP6cO3pLyaWI5p0awnoTDimWThxoQtrUIUi?=
 =?us-ascii?Q?2GDW70FpzTu3kWtBAspqucmBPI+YfxgssDUwsOJKyJmg4vOUoDn4nC+JGPkI?=
 =?us-ascii?Q?7kgCDxYHnhCbLgdFURJTdeMim946Ai6OpKjk6tGuNPMLWxJeBgRikYql+783?=
 =?us-ascii?Q?J67NF/6xnc6ZLpFQLbb9JT+hSVKFVXmOPqfV5yPN2avVy1mN8AcMWspA+dON?=
 =?us-ascii?Q?0yM/vo5GsyFu+i2rb+BNu3jfImQFiJWIkNDpfR+ojKm69T/FN0oq18Qnr3SF?=
 =?us-ascii?Q?k9nBZYRyFCtjVqVaqzqSPCe6k42DbySAEybtS6ACq8RI4e3PSLO22UqZdUgj?=
 =?us-ascii?Q?0LX6/3qg1GrQ6xEVfABXEWkRpVshc7BWzPUIRjo4reJDGekoaaXhVJxOAKa+?=
 =?us-ascii?Q?5HzdX/260rqbIq+kyX5e7rAOXYkU3KNac0qgabdY/HzMgbD59FA2GvL+2AlF?=
 =?us-ascii?Q?9mUl5ojIN2TXTwPocxXEP/kkMyUJjmbh0NkA17rY741Noaz7wxTVaijNJ6wS?=
 =?us-ascii?Q?+HnfLlOeLlpaFL82J3oGGWM5gUVaTtwyXp/HV4mqRi9mHazo+ccFUu9HFdD/?=
 =?us-ascii?Q?Ty6wje5t3gliOKwi+k4UlpeTuQUG9w1GuIOnvBGj?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: dk6+Vapwh4zq8jEK8kIzzqVb8lmQcMoVrScCH/2N9WVM+kq6XE77/lzJ1y+5szbqG8FcJFbeZ3DZJ0KHJmymDL6DW4SSUUDEgb9fpKNim+xPpaQyGhuya/KiTc6kNVBya0zyZ9IkeZiz+Bs6sXw0Ug/7HiU32o2joqx27HUsRaLX9kLPqAFSb4LSaN4LVpXCQV8UQdyk6kV76bZ9uPrhS4WeLn4EogOuaS+14R5F+gdVQk2C2jZZGEKt/i6sTIDWa0X7JTt7AQhquAbnhDuaD449hVvlVEne+Db3HIS09VqyOwT1JEzULdR9oJkmSer4PzQ2rNJXZHXa3ZA3gs7h1kJF9LB/WrHVRtz/d/ckr8lECNEqiX36Aus2CVHtnbmtTLuOGkLLgvbcqA27EBbEGjLcIGQdvrj33gdMRhpwbBsT2qkD2QyWT//Klew3vZAsYgJB0Q3DHQ3VTRjfcSyxYhnXkalle1muVjLnWPV9F1Mw+kERFwQbvS2JG2aqiZHaO4hq1IAOTOaVNnHYkv0SovwkyTAEO8ek8AcuY8nWHYu0CQu724KqCwHJCyKYjzBUm+ztFiFACrdI2OxllsjLuSAx+9alZkCB9jb2RbEWu+s=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4d442c62-b4c3-4be5-b56e-08dd5b1d830a
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Mar 2025 13:07:26.9439 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3x1AEueE1Flwwxp/N9bsZqSMhJvocbw5CWO96BB3m/ItBbpGG8qgC3ghJpfwyUHhaxm61b/fNOaiihkwhGRuXw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR10MB6689
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1093,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-03-04_05,2025-03-03_04,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 adultscore=0 mlxscore=0
 spamscore=0 bulkscore=0 suspectscore=0 malwarescore=0 phishscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2502100000
 definitions=main-2503040107
X-Proofpoint-GUID: ub7bRBMeglWow73rqj8GUSsWdSUr9hV-
X-Proofpoint-ORIG-GUID: ub7bRBMeglWow73rqj8GUSsWdSUr9hV-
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gRnJpLCBGZWIgMjgsIDIwMjUgYXQgMDM6NTU6MjJQTSAtMDYwMCwgQW5kcmV3IEhhbWlsdG9u
IHdyb3RlOgo+IE1ha2Ugc29tZSB1cGRhdGVzIHRvIHRoZSBHUlVCIGRvY3VtZW50YXRpb24gYXJv
dW5kIHdoaWNoIGZpbGUgc3lzdGVtcwo+IGFyZSBhbGxvd2VkIC8gZGlzYWxsb3dlZCBpbiBsb2Nr
ZG93biwgYXMgd2VsbCBhcyBhZGRpdGlvbmFsIENvbW1hbmRzCj4gbm93IGJsb2NrZWQgaW4gbG9j
a2Rvd24gbW9kZS4KPgo+IEFuZHJldyBIYW1pbHRvbiAoMik6Cj4gICBkb2NzOiBEb2N1bWVudCBS
ZXN0cmljdGVkIEZpbGVzeXN0ZW1zIGluIExvY2tkb3duCj4gICBkb2NzOiBDYXB0dXJlIEFkZGl0
aW9uYWwgQ29tbWFuZHMgUmVzdHJpY3RlZCBieSBMb2NrZG93bgoKUmV2aWV3ZWQtYnk6IERhbmll
bCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+CgpEYW5pZWwKCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0
CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5m
by9ncnViLWRldmVsCg==
