Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0EC1BC19776
	for <grub-devel@archiver.kernel.org>; Fri, 28 Feb 2025 13:34:28 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1to0Uj-0007Uu-BX; Fri, 28 Feb 2025 08:33:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1to0Uh-0007S2-3u
 for grub-devel@gnu.org; Fri, 28 Feb 2025 08:33:35 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1to0Ue-0003Iq-A7
 for grub-devel@gnu.org; Fri, 28 Feb 2025 08:33:34 -0500
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51SCfvhn008136;
 Fri, 28 Feb 2025 13:33:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 corp-2023-11-20; bh=Qdet+YUiI9+Oo9Qsf+jFqRGEjb/dm5RdUjvEP77a2U0=; b=
 TkU5cimF9I1MDNzdAbmODLG7FvwGYyF7TLoEEB+LbjHliYHzonEgAUiar1dOLayz
 XoJovQNi2YsvA6O11ATvBDomc4Rxt9V/MV/Q5y3v595xuVtkNI1JlWl+EN2GNA7L
 oe2e9IYOP2qcgQlukV7CwVrGLcbOzXasLYyZBIRkP3m0Sba/3twTZMMyaiid753V
 n6py5g6x6ZDZ3nW4XemQAYN9FHMr/ZbMh92VyvQ73WCYqJBJtamuoT7JbPmUBSmC
 wkZcZM92gB/p21E2Ch4FJTbruaHlL9wqntcKf7IuMTruKzVrwGMYDLDT+7NZznow
 ExP1PxcRIHYJBk/R6+Qp9A==
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 451pse5j25-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 28 Feb 2025 13:33:27 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 51SDDiGC010028; Fri, 28 Feb 2025 13:33:26 GMT
Received: from nam10-bn7-obe.outbound.protection.outlook.com
 (mail-bn7nam10lp2043.outbound.protection.outlook.com [104.47.70.43])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 44y51dauje-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 28 Feb 2025 13:33:26 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FJbf15QlQbusNTgUEQG1VnIyCa/Io0x3fvs9l/xcjkO+fjj+RsPsH5gLIGeDF41ilqZsLA2kyDGILfCIFnjiTQpSaEGIIeRBPjod6fw44qb+3n8QPdaClkt1AZUATpFgaXqDPYUD9vahrnPrXEvhzXx+4/TWJ8BEbvcps5yfXvarpe8wM0OJ19Ni8K8gDDCztJB1s3UMc/o5+YB3sLNiF94D4Mx+STtNMCng2oOdJk+6vtsDpXO9GFzScD1V3eQj9iBviZvu1vhcLP8ae7u1pvnAv8bKGHiQL3qDSearDEnG6CzC6xBaM1h+qIbcuVP2mEuy3kQSGynhhLYQi2Rwqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Qdet+YUiI9+Oo9Qsf+jFqRGEjb/dm5RdUjvEP77a2U0=;
 b=MGLnEaJ5nfuJpjrwX/xY2GYcpup+fXvLITF/OCFO9OVI2suLBDdIL78RvTll+3xa0sc+DSVI2khDbYevfHG0a+/DpInGDVz7ZuaTlb5LuYsGv119yBCXvnv+Erk/OlPcaxQtJkwFkImfqCj13+gSPsw77yhSGmm+PngWmebCPRsW5v0fzDNE0a9TesSEM5DkTuxd5OUaJOzs/oowMLGbJLRxRiaDZIMxM6hL4+7qqIrGHjox7v71XU0Jjsk22Heu0Hvm0RnP8/BF6A9lp8wemaODHtXojZWegZUNnZwhPHUXXYNEa8iRl971uUsqjjkPdCMECDQ30rSvcJ41fzaCVw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Qdet+YUiI9+Oo9Qsf+jFqRGEjb/dm5RdUjvEP77a2U0=;
 b=ZOHZBumrHSwW/xwG5PlmdXfeVoSGEI3/CmegmUYuMh9p5JdgD+PUFdgAveYuYVFKPPVDk/D9D5ZBdY2GkZuwcjbmIqdKzTvkMa0uCoS5ISVpnu+uPt9EMKVAqCP6jHH/XRquxoQsLwdR1AJJIkjsFQx7Aa9AT+7AzIiMYRr7fsY=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by CO1PR10MB4468.namprd10.prod.outlook.com (2603:10b6:303:6c::24)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8489.22; Fri, 28 Feb
 2025 13:33:24 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8489.021; Fri, 28 Feb 2025
 13:33:23 +0000
Date: Fri, 28 Feb 2025 14:33:18 +0100
To: Andrew Hamilton <adhamilt@gmail.com>, Daniel Axtens <dja@axtens.net>,
 Lidong Chen <lidong.chen@oracle.com>, Nils Langius <nils@langius.de>
Subject: Re: Feedback Request: Implement Fuzzers and Add to OSS-Fuzz
Message-ID: <Z8G7Hp/FZ+fAqO/l@tomti.i.net-space.pl>
References: <CA+04=DYOL31h7ymS7ZmJEhH1bep7JykuF3=+Sisqq0cNnTjx_g@mail.gmail.com>
Content-Disposition: inline
In-Reply-To: <CA+04=DYOL31h7ymS7ZmJEhH1bep7JykuF3=+Sisqq0cNnTjx_g@mail.gmail.com>
X-ClientProxiedBy: WA2P291CA0029.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1f::29) To SJ0PR10MB4607.namprd10.prod.outlook.com
 (2603:10b6:a03:2dc::16)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|CO1PR10MB4468:EE_
X-MS-Office365-Filtering-Correlation-Id: d56b8d32-152b-45c1-97bd-08dd57fc792d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|376014;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?UnFESkJCUk1Ud2JIdXRvV3R3c3ZpVlJ4OTZWblNMeHI2dGZaS1AvY1lHT2ZX?=
 =?utf-8?B?SnAvbEJwOWpXOWc1eHRJcDQyVDJodDV3ZURzV0s4SDBMMmJZditzUGJzenV2?=
 =?utf-8?B?b0Z4MDgwQkZYeHJaanRJMDBnSXZNenhjWkJURk5OWVFhL1V3NnBzTXhPMkVS?=
 =?utf-8?B?VG5CRkxUMnJVMFFkMk5kTVZnTTR6czhEYXZvaG1xMGRmdlhzdVdvaWtPQml6?=
 =?utf-8?B?Y2pZbEV0REpwaEUvZURXYVp2RUEvOXpZWGpGaDl5RjBKMHdUY2J5YzdsRCtL?=
 =?utf-8?B?Y3g3L0pVd2pPc2h3VHBXcEtONjVrVkZTTExGRUlkc2k0bFU4QTd0WnM2WGpK?=
 =?utf-8?B?Tzh0MUJ4MWI3bVZYY1cxcTk3bnFsUmorK3JuRmtrSlF3RlkwOWxwa096L0tn?=
 =?utf-8?B?UWpKaHdFcmJ6bUNXTVJlbXhHZm9TNXdkWUZuSXZmT0RhdlRkb2lHeHlYWHZj?=
 =?utf-8?B?R24vOTZuU1Y3ZWE5Q09uMGdmRi9FK0M1WW9MV1Badms0RGpTVHJBTEljUDNi?=
 =?utf-8?B?UHROSGZzOE9xSThvMUFWdmNzZlVMbFFFNFBmRzc2NHhWbVJwc1A4eVJBRkk0?=
 =?utf-8?B?OXBPL2I2dGN0Y0k4dGxxUlNqUEJiYlhjSGl4Z2QxYUVrQ0JyQzFrUm5xUDhF?=
 =?utf-8?B?UFErYnlPUWRDMUJPK2FLN0tYSDIyalNXQ1J6WCsxV3ZCUVdxUmczcVZyajFz?=
 =?utf-8?B?d1A1U0ErdXFwcGs3eU9LbHVRKzYwa2hNUnZuM3FwN3BnRmdmeUNwUTBrS3pa?=
 =?utf-8?B?R1hKTWZCeVhaWDBwVnNYREF3SXlKYmdCeDFYaE1lZzJpYzNoS0t5eFZvYllk?=
 =?utf-8?B?NWdlcFR2aThNeXpwUk5ZZUNmUUNWYU5FMW1JZnFtRjZ6c2lOWFNMcjEvN2pr?=
 =?utf-8?B?TnVuejEzZC8xY2dEdE8vdXQySmFXbHJUVk90Q2dvRjN3cVNJVUsrWnFMbDhk?=
 =?utf-8?B?VmszK3RPUkozUHVnZEhtY0pqeWxSSXUwTWVyZXV4a0h2VklFSHZOMTFVV1l4?=
 =?utf-8?B?L05LaEYvSWFzbFhnVitsbGdVZW5NUUxZNjg4Z0pXSmJvdXVWazdiRlQ0SzND?=
 =?utf-8?B?SFlYbm1pMklEekZXU29pVHFhVDFWUk9OSHhmQktHM0Z1TFVFK2xrWkNCT3Rn?=
 =?utf-8?B?bkdGbHk5WTZHRktySlhwS2ViWGJmUXJrenJYM3pGMnFqd2toQllHR0N5SFR5?=
 =?utf-8?B?QkVpTUhaVzA3Qk1wMnQyMytSZUNpekZUMW1sM24xU1o5ZHBlRkRiY3ErcUth?=
 =?utf-8?B?S2hwd1gzTjJOZnA1WjB0bkpRR1diTCt2Z2ZFK0VFazlETzY0bjBMY241WHZy?=
 =?utf-8?B?ZStLSTM5VTJhRENYSnQ2bUJ6Nk9DZ1FLekRjNnJnKytpeGZid2FhNmRwSjdh?=
 =?utf-8?B?bDc4emtIcmQ2ejcvUkZWWnZOTUh4UmJTNThOK2daVlRPTVBZVGYvSVVBaGFK?=
 =?utf-8?B?dDFjMFZCUEFIWC9SS2l3a0RKQ1ZrOUE3WXZPWStzTjVRdUlXTS9hMVFDaGxv?=
 =?utf-8?B?bWlrQTU4V3R0MFBWeGpBQkdIc2VTR1NlN1MzbldLOXlCT1p0TThHMVI2Y1cw?=
 =?utf-8?B?NzQ1TzROTzdhRjNEcmd1Y1pVdVpPMGJCWnI4SmtrbENaa1lKMUhwVm5qcGJx?=
 =?utf-8?B?UGtZYWZxcGw0eFhKcjByR1F1ZWRCQUI5ZGd0dGVQSk1veU94L2hLMkY5MXh3?=
 =?utf-8?B?Z05ObFIza09KcFpFL0VDK0pPeDBmSzdRVE13UmtDOWtRSllOMTFKbzBCWUtu?=
 =?utf-8?B?YTBzU2o3aC9zWUtDb0tmZHkwMGJORndZNTN6Ly9YWDBWMWFibkVDbkRxNkRT?=
 =?utf-8?B?UW1jS2xDUjRERXlpSXJQdz09?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RUdYT3U0YUdaZTI2OGZGeE1DdjB4WEp1QXhlMVZJeTViWXJoc01BOTltb0lE?=
 =?utf-8?B?ck9WeVA2YmVyUnI2VWVXNDlFTk92UTV5YzFUTGFpUDN6cGlDMGlaWldlZ1JY?=
 =?utf-8?B?MEZLUllmRjQrdnRiZmZVQ2tucW0wNm1JNDc4am56NkU3OG5zdkpuaXJtbEo4?=
 =?utf-8?B?UklzNXZPa0lhYm5RMUVJRWsrUXphZnkwZzNwd3Nld1VzaUdTOStmUVh5Mmwz?=
 =?utf-8?B?dWRtZ1ZhWld6Vk9XQmFXb3p2Zi8rdWt1VmN3Qy9PY0tvdDQxbHVpMHozK3hj?=
 =?utf-8?B?ckx5ZDZKZDBJeWNVYXB1dk0vdWIvaUdUQitpUVo0SFEycVEycHowOTJjbkxx?=
 =?utf-8?B?Q1NXNzYvUmxtaFRCaU5vUnVHNHUybkRnL0xqYXNtZDNTbUVTVGhRd3duOUFr?=
 =?utf-8?B?TkdOQkFVaGlYT2tpMHQvSWpPUTExS0Mxazk3SUpKeGFtN1NpSUozQ3Z5UUt6?=
 =?utf-8?B?c0twVHpXRTlkUU5nQ0xyeUFSaUNGdjBCQ1QrVTFaL0I0dFU3VWRMMTNaUEsr?=
 =?utf-8?B?SmcxZ1FDL3N4Mzdndi9CWHJXekRCSXVRM3IzQ0JmUEFneUtUbVpTUWo3ZVRs?=
 =?utf-8?B?NVd3S2pMV0Z0R1doWVlkbUhvSWN2WksrU2swVEYvOU1lODNNS25iYjlYYkNX?=
 =?utf-8?B?Q3hWQ1pxejFSMlE1TVlSVE92aU9IUnlzU09ULzYzRnRmTjBtMjRpMlhkd2RK?=
 =?utf-8?B?Vko1cGc1YXRXanFoL0J4SVZESVlBSUkwMk9jci9YUFBHQ0YzdTBPWlJtUWwv?=
 =?utf-8?B?WWQvTGd3Q2dCSk5DcTNmSzhTWThmRGovbnZ6OGpiNzhpTUNNMTVzZDM3Wkc4?=
 =?utf-8?B?ZnFWcmw3N1lIeUt1WXpTZ2ZRTm1JU09pNWpWaEs1RWpPa05CWDRTSFJsSmhU?=
 =?utf-8?B?RjZUR0YxYTZCNk53YjFJenBhakFBdkNJcUpPQzhzcWE1NzlsMVpJTTZwMWQ4?=
 =?utf-8?B?YVg2SXNrVE9rWXdYRUJ3OExHOThtQzV0N09YUVRSR3orc2J6MklUMnlRbkUv?=
 =?utf-8?B?Y1daeVFtZzFCSmZNWnJEWUdsMU16bmdNOE80WDR6eFBoZzI4RlVMRktrL0FW?=
 =?utf-8?B?eG5lM0FNLzc5VGdsamd5VTYydGFFT0x6VjZjMHpZVHNoYmhkQmhvazE3MEND?=
 =?utf-8?B?WUlBMnFtL3A3dks2WnJVVXRTSnM0MHNjWFZOTk5WSjVRUWlyZmFOcTlobTl3?=
 =?utf-8?B?MHNjY2ZuQ1pVR0oySjh2OW9oNnYrTUhhUTIyMi80K3h1YU12djIxU0pDakJR?=
 =?utf-8?B?aG5XQ2hyT2VwWTIyNk81NldvV1MxR1BSelg5SXBrak5hdHdDb2U0UjJvc1da?=
 =?utf-8?B?aURLS0NTWFB5ZEpid3FzQkxmOWJUVWpCTEJnazE5SXg3R0RtZVV5SXAzeEFv?=
 =?utf-8?B?WStNbTc2MTRsNVFMaG9TTjRQQUl6dktOZm1naUlqSmlLbHFrTFJ2N0oyTCta?=
 =?utf-8?B?UTVOMElyTS9zN3RiOTZhamJac0VJd1JlbEx1UEdYZDlEVUVaVzNxYTRnVGVn?=
 =?utf-8?B?aFVRTFdiK3hVV0ZNd0I3QUlzQXNtQ2czNjNLdnI2VkEzK29zcUNJd042clJJ?=
 =?utf-8?B?dEpHQXRKQzlWUDV6N29ydUpXNVBzTmp2OE9PbnppNVlYUCtlMzdrZGxNdnYv?=
 =?utf-8?B?R1d3Ymw2MzFlU1F5T2tQL0MyUkFCSmY3Y3FsaG9rRkpOOUJpMFRUbFJiVEMw?=
 =?utf-8?B?eUQvZmJITWt3dzRmbkowWURMNFd5b0wyNHV6YzBHNkJUdzJ6bGdORmQxenUz?=
 =?utf-8?B?V3dYMzBwUFZ0MkNCYW92ZnJ4bnlROEFYdTA4TWVsaWZuNVc2SVJZRDc0SEFo?=
 =?utf-8?B?QlNXNWRNanhrVWVVV0FzZ3lYcm9sMTVHUXFUd2M3TzBJUm9BVkZ3SmJjeDZ3?=
 =?utf-8?B?d2paam1udzVRY3VkKzlhRHd3NDUyazRYUHJYdkkrK0J1MmlaMUZuNHZJa2h0?=
 =?utf-8?B?eWV2UC9EQzJyS0dPMWg3WGNPRlROOSt0TC9pdm4zVUhwZE9HWkpRbkZ1MG80?=
 =?utf-8?B?YWhLbThQSi9MWkZuWHI3cFBEVEVVWVNVYjVyeHFwMnJnSjR1THg0UVpZTVRI?=
 =?utf-8?B?L0ttbWZ1dXRYaXcrTm02dHJYNllZTjM4alJJRm85UGw2MFlhQWsyNmVJYTl1?=
 =?utf-8?Q?/7M68/4mD2UWid+V30bv9eI07?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: KDnEBEtti9aQSe3hgKm3852RInTHRbGdk2RIk4aRXYIDENSEsiSg3lxl03JkUoXTzcSBbL4Mq/J2JUAUlXVirBhmRWocalLS0gxciqtyDQSku0SRTanSnMYphAS6+V1GLVX3cv/S9z6yBmT6nz6y2U3JyA4LK2+kGpIfwXOO90FsOeid7e4oHYSTzz4d0/oipKq24OkPV2yeXs/ilOLqDVVodGlpd0Wp03QsK51gBOQdrl1VFA3T68bDN+fqaDTK3DTA9k1b1ubQIesKD3VPuWAI/lIrj/jskoN/QyoyfL+Bp8ZFq/HVHmOVJM4ecTDwOBjYGjVnkjX1MEcBz92lbmPSm1yBKITvh1LCRlYpKoBNAZNytsdSHueZ0ENmbOcg/0XQATAbCuuVrvuy/1fc9PrbBm4vFE2geWcAi0AUvNojufXa08Bq6W4+frVnsFCQ0pERD8IdaUmsQ8LdQr3lHFUqerjYwxTqnUbetyR2k2UaAqPknt2PEcscubVH6IYNOm81Y9D4ngIYHb7mY0cwmZEa2JOUznvWdkH8pfAagCjroG5rweZ8wDFxF5YXdlMD848MrF2IlKSx+NUINyempYYhfDbTwL8DQFikESoQZtU=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d56b8d32-152b-45c1-97bd-08dd57fc792d
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR10MB4607.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Feb 2025 13:33:23.9035 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ofhJ+PR1d6z13lWf9Qaw9Fzbuw7OVvtDmdS94YO+jZ5iSm8AaUBgxJWPONm4qs5BrW6ArWhuuJ7Ja1oWQe1SNg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR10MB4468
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-28_03,2025-02-27_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 adultscore=0
 mlxlogscore=999 bulkscore=0 suspectscore=0 malwarescore=0 spamscore=0
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2502100000 definitions=main-2502280098
X-Proofpoint-ORIG-GUID: ViJwZ4AX0mSTqsL4zhRDR2a3l9Zbd_fs
X-Proofpoint-GUID: ViJwZ4AX0mSTqsL4zhRDR2a3l9Zbd_fs
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
 The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

QWRkaW5nIERhbmllbCBBeHRlbnMsIExpZG9uZyBhbmQgTmlscy4uLgoKT24gVGh1LCBGZWIgMjcs
IDIwMjUgYXQgMDE6MjI6MTVQTSAtMDUwMCwgQW5kcmV3IEhhbWlsdG9uIHdyb3RlOgo+IEhlbGxv
LAo+Cj4gSeKAmW0gbG9va2luZyBmb3IgZmVlZGJhY2sgb24gd2hldGhlciB0aGVyZSB3b3VsZCBi
ZSBwcm9qZWN0IGludGVyZXN0IC8gc3VwcG9ydAo+IG9uIG1lIGNyZWF0aW5nIGFuIGluaXRpYWwg
ZnV6eiB0ZXN0IHN1aXRlIGZvciBzb21lIGNvcmUgR1JVQiBmdW5jdGlvbnMgYW5kIHRoZW4KPiBp
bnRlZ3JhdGluZyB0aGVzZSBmdXp6ZXJzIGludG8gdGhlIE9TUy1GdXp6IHByb2plY3QgdGhhdCB3
b3VsZCBydW4gdGhlbSBhbmQKPiBhdXRvbWF0ZSBidWcgcmVwb3J0aW5nIHRvIHByb2plY3Qgb3du
ZXJzIC8gbWFpbnRhaW5lcnMgb24gc29tZSBwcmVkZWZpbmVkCj4gcGVyaW9kaWMgYmFzaXMuCj4g
aHR0cHM6Ly9naXRodWIuY29tL2dvb2dsZS9vc3MtZnV6ego+Cj4gRnV6emluZyBoZWxwcyBmaW5k
IHByb2dyYW0gY29ycmVjdG5lc3MgaXNzdWVzIGxpa2Ugb3V0IG9mIGJvdW5kcyBhY2Nlc3Nlcywg
dXNlCj4gYWZ0ZXIgZnJlZSwgY3Jhc2hlcywgZXRjLiB0aGF0IGNhbiBzb21ldGltZXMgYmUgdXNl
ZCBmb3IgbWFsaWNpb3VzIHB1cnBvc2VzLsKgCj4KPiBUbyBnZXQgYSBzZW5zZSBvZiB3aGF0IGEg
ZnV6emVyIHN1aXRlIGxvb2tzIGxpa2UgeW91IGNvdWxkIHJlZmVyZW5jZSBhbgo+IGV4aXN0aW5n
IHByb2plY3QgaW50ZWdyYXRlZCBpbnRvIG9zcy1mdXp6IGxpa2UgR05VVExTOgo+IGh0dHBzOi8v
Z2l0bGFiLmNvbS9nbnV0bHMvZ251dGxzLy0vdHJlZS9tYXN0ZXIvZnV6ej9yZWZfdHlwZT1oZWFk
cwo+Cj4gVGhlcmUgaXMgc29tZSBwcm9qZWN0IHNldHVwIGFzIHdlbGwgaW4gdGhlIG9zcy1mdXp6
IHJlcG8gc2ltaWxhciB0bzoKPiBodHRwczovL2dpdGh1Yi5jb20vZ29vZ2xlL29zcy1mdXp6L3Ry
ZWUvbWFzdGVyL3Byb2plY3RzL2dudXRscwo+Cj4gSWYgdGhlcmUgaXMgZmF2b3JhYmxlIGZlZWRi
YWNrIEkgd291bGQgcGVyZm9ybSB0aGUgZm9sbG93aW5nIGdlbmVyYWwgc3RlcHM6Cj4gMS4gSWRl
bnRpZnkgY29yZSBHUlVCIGZ1bmN0aW9ucyB0byBmdXp6IGZpcnN0IChsaWtlbHkgdGhvc2UgdXNh
YmxlIGluIGxvY2tkb3duCj4gYW5kIHNlZW4gYXMgbW9zdCBsaWtlbHkgdG8gYmUgd2lkZWx5IHVz
ZWQgYXQgZmlyc3QsIGFuZCB0aGF0IGFyZSBzZWVuIGFzIGEKPiBwb3NzaWJsZSBzb3VyY2Ugb2Yg
dW50cnVzdGVkIGlucHV0KS4KPiAyLiBJbiBhIHByaXZhdGUgZm9yayBvZiBHUlVCICh3aXRoIGNv
cmUgR1JVQiBtYWludGFpbmVycyBpbnZpdGVkKToKPiDCoCBhLiBHZXQgYSBmdXp6IHRhcmdldCBh
ZGRlZCB0byB0aGUgYnVpbGQgc3lzdGVtLgo+IMKgIGIuIEltcGxlbWVudCBmdXp6ZXJzIGZvciB0
aGUgY29yZSBmZWF0dXJlcy4KPiDCoCBjLiBGaXggaXNzdWVzIGlkZW50aWZpZWQgYnkgdGhlIGZ1
enplcnMsIGlmIGFueS4KPiDCoCBkLsKgQ3JlYXRlIGRvY3MgYXJvdW5kIGhvdyB0byBidWlsZCB0
aGUgZnV6emVycywgcnVuIHRoZW0sIGFuZCBsb2NhbGx5Cj4gdHJvdWJsZXNob290IGlzc3Vlcwo+
IMKgIMKgZS7CoFN1Ym1pdCBwYXRjaGVzIHRvIHRoZSBtYWludGFpbmVycyBhbmQgKGlmIG5vdCBz
ZW5zaXRpdmUgZHVlIHRvIHVuY292ZXJlZAo+IHZ1bG5lcmFiaWxpdGllcykgdG8gdGhpcyBtYWls
aW5nIGxpc3QgZm9yIHJldmlldy4KPiDCoCDCoGYuIFdpdGggbWFpbnRhaW5lcnMgc3VwcG9ydCwg
Z2V0IHRoZSBmdXp6ZXJzIG1lcmdlZCB0byBHUlVCIG1haW5saW5lLgo+IDMuIE9wZW4gYSBuZXcg
cHJvamVjdCByZXF1ZXN0IGluIHRoZSBvc3MtZnV6eiByZXBvIGZvbGxvd2luZyB0aGVpcgo+IGRv
Y3VtZW50YXRpb246Cj4gwqAgwqAgwqBhLsKgaHR0cHM6Ly9naXRodWIuY29tL2dvb2dsZS9vc3Mt
ZnV6ei9ibG9iL21hc3Rlci9kb2NzL2dldHRpbmctc3RhcnRlZC9hY2NlcHRpbmdfbmV3X3Byb2pl
Y3RzLm1kCj4gwqAgwqAgwqBiLsKgaHR0cHM6Ly9nb29nbGUuZ2l0aHViLmlvL29zcy1mdXp6L2dl
dHRpbmctc3RhcnRlZC9uZXctcHJvamVjdC1ndWlkZS8KPiA0LiBJZiB0aGUgcHJvamVjdCBhcHBy
b3ZlcyBJ4oCZZCBiZSB3aWxsaW5nIHRvIHNlcnZlIGFzIHRoZSBtYWludGFpbmVyIG9mIHRoZQo+
IGZ1enppbmcgYW5kIG9zcy1mdXp6IGNvbXBvbmVudHMgdG8gZW5zdXJlIGJ1aWxkIGZhaWx1cmVz
IGFyZSBjb3JyZWN0ZWQgYW5kCj4gbmV3bHkgaWRlbnRpZmllZCBpc3N1ZXMgYXJlIHdvcmtlZCBh
bmQgdHJpYWdlZC4KPiA1LiBPdmVyIHRpbWUgd2UgY2FuIHdvcmsgdG8gaW1wcm92ZSBjb2RlIGNv
dmVyYWdlIHZpYSB0aGUgZnV6emVycy4KPgo+Cj4gUHJvczoKPiAxLiBJbmNyZWFzZSB0aGUgY29k
ZSByb2J1c3RuZXNzCj4gMi4gUXVpY2tseSBmaW5kIHJvYnVzdG5lc3MgaXNzdWVzIGNhdXNlZCBi
eSBmdXR1cmUgY2hhbmdlcwo+IENvbnM6Cj4gMS4gUmVxdWlyZXMgdXAgZnJvbnQgZGV2ZWxvcG1l
bnQgdG8gZ2V0IGdvaW5nLSBJ4oCZbSBoYXBweSB0byBkbyBhcyBtdWNoIG9mIHRoaXMKPiBhcyBJ
IGNhbiBidXQgaXQgd2lsbCByZXF1aXJlIHN1cHBvcnQgZnJvbSB0aGUgYnVzeSBwcm9qZWN0IG1h
aW50YWluZXJzIGZvcgo+IHJldmlld3MgYW5kIHN1Y2gKPiAyLiBSZXF1aXJlcyBzdGF5aW5nIG9u
IHRvcCBvZiBuZXcgZnV6eiBmYWlsdXJlcyBwcmlvciB0byB0aGUgb3NzLWZ1enoKPiBkaXNjbG9z
dXJlIGRlYWRsaW5lIChJ4oCZbSBoYXBweSB0byBzdXBwb3J0IHRoaXMgYXMgbXVjaCBhcyBJIGNh
bikgLSByZWbCoAo+IGh0dHBzOi8vZ29vZ2xlLmdpdGh1Yi5pby9vc3MtZnV6ei9nZXR0aW5nLXN0
YXJ0ZWQvYnVnLWRpc2Nsb3N1cmUtZ3VpZGVsaW5lcy8KPgo+IFBsZWFzZSBsZXQgbWUga25vdyB5
b3VyIHRob3VnaHRzLgoKSSB0aGluayB0aGlzIGlzIGdvb2QgaWRlYSEKCk1heSBJIGFzayB5b3Ug
dG8gd29yayB3aXRoIERhbmllbCBBeHRlbnMsIExpZG9uZyBhbmQgTmlscyBvbiB0aGlzPwpUaGV5
IHdlcmUgb3IgYXJlIGxvb2tpbmcgYXQgdGhlIEdSVUIgZnV6emluZy4gU28sIGl0IHdvdWxkIGJl
IGdvb2QKam9pbiB0aGUgZm9yY2VzLiBJIHRoaW5rIGl0IHdvdWxkIGJlIG5pY2UgdG8gc2V0dXAg
YSBjYWxsIHdoZW4gYWxsCm9mIHlvdSBhcmUgT0sgdG8gd29yayBvbiB0aGUgcHJvamVjdC4uLgoK
RGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpH
cnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5n
bnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
