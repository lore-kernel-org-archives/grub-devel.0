Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 68CF6CF9C5F
	for <grub-devel@archiver.kernel.org>; Fri, 20 Sep 2024 20:35:42 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1srkLY-0006P4-34; Fri, 20 Sep 2024 16:35:20 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.philipson@oracle.com>)
 id 1srkLU-0006O1-U5
 for grub-devel@gnu.org; Fri, 20 Sep 2024 16:35:16 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.philipson@oracle.com>)
 id 1srkLS-0005BG-75
 for grub-devel@gnu.org; Fri, 20 Sep 2024 16:35:15 -0400
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 48KItXhB017071;
 Fri, 20 Sep 2024 20:35:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 message-id:date:subject:to:cc:references:from:in-reply-to
 :content-type:content-transfer-encoding:mime-version; s=
 corp-2023-11-20; bh=1ZTakuy5QcIwJf9//Xyqa3JxKCLB1+QMlLT6kQAIGNo=; b=
 gve+0O7klzoR7W85Iy0e8pceSJfQP0ds64WYIukXmatxHGEyt6ntFUUkIG/Hi0dw
 eFJnCzDlfZWX4ExB0URt/cGfuut/YNJRqg7NBful15JHcifzFNvWg9rCx0NhcNc7
 2ns+3utEW2i/EuUV3oK/MJm5MTupKnXHXCK8YXT7kIlkfAvQIm0ynZ35Xvbud/pa
 c+juS7VbuHe5fBB8yiSbXuyZUff+KR7zzX/BNou4OqAl2DlVxRiZV3c3hl1+bG+3
 318V2SM5eWi/G+nE1uU/vjpqmaFOGCA1hS+ke9PZI2MIWXTwZpTVOZ89SbLY53WE
 Q7lbCZoIIm76T7s7FWmlEA==
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 41n3sd7tpx-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 20 Sep 2024 20:35:04 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 48KJdEM8000758; Fri, 20 Sep 2024 20:35:02 GMT
Received: from nam11-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam11lp2176.outbound.protection.outlook.com [104.47.58.176])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 41nye0w40y-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 20 Sep 2024 20:35:02 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oRdRcSRQtbv7OAwU91ze5sAS6zWgWqeiTRRSr89j2cdlHzqBnxxaFsZf/waOHhLxV4h3o5NA/m+G8Mj2k+jPgMZFOJnSItBTdYW33BDa/3qFMfjkmKoIO2Jhep+ACfoyEbFSGUkawzSLO6QX+8In/DENHV2GmrHydzO1pMgF5aWak9qj6Rrv24TZY/CIS0PIgTnD44erHjLgbfJXE11QPAzF+qt+7I0/2Ffp5A5B1Qhexo8YrvvREtU8vccaLdnkfxHEtFCpREnrVBKERLl//I+VQlFrQObZ3/bd0V2QCOQytw8Txx5CIetLwbHYcsQuECmtKFYCD8rSm4XqzxS6xw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1ZTakuy5QcIwJf9//Xyqa3JxKCLB1+QMlLT6kQAIGNo=;
 b=VgD1YQf4AvGLUewDWH78yZOC2YgSNr/IQ+/JvZzyn5OxE79D4LB++YnujcEhNGlND7cx5X39Hn+5V4h3PkItzLt5Qqq1f9ZIYzYvIbOG+Mf7ybKq2OHMabR2LNoaQJZPE4N7RchBYM/kr+r/y+L6+N+uT1J8ctwtjYadHqz7cUilfwEt+uQKlTP59L18YSBejbp6xjecZX530cXMXYzCD1mmIRw7VUWBX34HANM0Es5xD+KzecRfRwKXMqSewsK1cSonMTfROp9zyRpWjRBSn22MiUiymcg+xhzKQd0oZmTI9vzchEF2YEqR7Nv1dGL7M3yrO+oeJrurwyYaay9Ybw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1ZTakuy5QcIwJf9//Xyqa3JxKCLB1+QMlLT6kQAIGNo=;
 b=MfR3bv70JRUhCQPuUAUkL0yTh4mKT0pS+0upWmLU6Y/JI4v3nPuA6IWgps76AAoTQB2Jbrv3P5IpCtFDtBirzroc3lF8dEEhgC1JC8Aygu/l3uaOvo3FhDx6G+WRA3t1RI9rW2eY/18lEvsGb/Uo7HzQ4yvGHDWDUxpctZ6KHjc=
Received: from DS0PR10MB7224.namprd10.prod.outlook.com (2603:10b6:8:f5::14) by
 CO6PR10MB5569.namprd10.prod.outlook.com (2603:10b6:303:144::5) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.8005.12; Fri, 20 Sep 2024 20:35:00 +0000
Received: from DS0PR10MB7224.namprd10.prod.outlook.com
 ([fe80::c57:383f:cfb2:47f8]) by DS0PR10MB7224.namprd10.prod.outlook.com
 ([fe80::c57:383f:cfb2:47f8%7]) with mapi id 15.20.7982.012; Fri, 20 Sep 2024
 20:35:00 +0000
Message-ID: <39bd79ac-32d2-4776-8527-0bd4d1c81d8f@oracle.com>
Date: Fri, 20 Sep 2024 13:34:51 -0700
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 7/8] mmap: Add grub_mmap_get_lowest() and
 grub_mmap_get_highest()
To: Sergii Dmytruk <sergii.dmytruk@3mdeb.com>, grub-devel@gnu.org
References: <cover.1726782837.git.sergii.dmytruk@3mdeb.com>
 <b9001cc430857d9fb8b86759d0e6ec54c5413277.1726782837.git.sergii.dmytruk@3mdeb.com>
Content-Language: en-US
In-Reply-To: <b9001cc430857d9fb8b86759d0e6ec54c5413277.1726782837.git.sergii.dmytruk@3mdeb.com>
X-ClientProxiedBy: LO4P265CA0031.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:2ae::7) To DS0PR10MB7224.namprd10.prod.outlook.com
 (2603:10b6:8:f5::14)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR10MB7224:EE_|CO6PR10MB5569:EE_
X-MS-Office365-Filtering-Correlation-Id: 9810ab32-4d8d-493c-b407-08dcd9b3b313
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|366016|1800799024;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?Rm1nSHZDZXZOejhNYWZiWm9rTEdPZWZoRGdjQ2xXZVEzLzNWbjA3dVg4WFNP?=
 =?utf-8?B?ZEc2Y292cDJjZUVXS2o1T0NIT3Y3NG0wbE1FaTA2MkZZNkRqaUcyZE5kUDBj?=
 =?utf-8?B?aEM4S09yVUg2bHJ6NlgvbDl5L1loNGVKSEJSdng2Z0VjdldRakdBbzk0V0lo?=
 =?utf-8?B?WFpmYzVYeGxFZjhmanZjbmtyMkluTFlzY29Bbyt1MUtSWTdCSjFKdHgwTU5Z?=
 =?utf-8?B?YXczc25ndE5RcjM3bk9Wa0hOd3cxellSYU1FZDRQaXFrQmw2bTM4R0NTaExT?=
 =?utf-8?B?QzVzcm9CYWhPWnpXdHBWaGErWEZHVEZPM0kyUjcveThXb0pkaDdhQjZpbW5z?=
 =?utf-8?B?VkpaMFkyVWtKalROajIvUjIyUjNzVjk4RnBKWldaTFl2WWdnWk9XanR4TkVW?=
 =?utf-8?B?SThpMXQ4M0dOelIzZTdCbERob3VIMTVnby9wSVdvb3lOWXh2K092eGFzV2Mx?=
 =?utf-8?B?MEV5SWVQOFBacW5hM2pCUUkwd01ucEhJcXVCUCszMzd1OTdDT3J4ZUlvdFpl?=
 =?utf-8?B?L1p0N2VZVG1Cejl5VUViMXY2c1MyZFNJZzIwRnQxOTBYU2VFVFpYbXFzYWlI?=
 =?utf-8?B?ckVxNGgraVVUM1BHUTFqRDdMdHhqVWJOa3NaTEx0cm42NEdML0dMMkdWYkdR?=
 =?utf-8?B?SEVvWEdPcEs5UjFTV25uUFRGUWJ6WDZOUWdwQnBONkVidURkV3kzYnR4SDZE?=
 =?utf-8?B?eXJ1empFWXFwWDdqM1Z6THhrTFozNFdxbHVVUnNrRFdSU1o1MFNEK3BqcDJq?=
 =?utf-8?B?NzNLazg1N3hkWU82SHNIbUxTc2s0TmduOFRURzZQcXRRM0lVb3h1VUtXcjYv?=
 =?utf-8?B?V2krZUU1NjVyMmU5NURzM2NkeFRkYi9MYnN1OUF5UXVYdVpMWVkvb2dzQVRn?=
 =?utf-8?B?djNoM0VGN01uL3FWR0RXbmtubzNvOXRNZlBDWTNZbm1kUHFyQ1g0clJKMHFz?=
 =?utf-8?B?bzRIVXc1Y0RaU3hyZkgzMm5VTmdrbm4rMFlCOS9rcnFNbUhMUFM5YkRNV1Jz?=
 =?utf-8?B?VldMUXZpYkluUk0yTHFSYXN2aUs4NDhtT0dTOHZTSzg0cVJYUW5mV1g4allX?=
 =?utf-8?B?KzM2N2VlRGhCczF4YjdPRTlYY1dBQ29Ud1ZQRDhTblAvb0NCZ1UwMno4Mmpw?=
 =?utf-8?B?SXNRdEVXdW5DdVRWZ3BGL0JTRWgzWWpDMS9GTS9PY2ZZWFEzcXhJY2w4QnVX?=
 =?utf-8?B?YzJ3RWJwSGhrUzFqSTlBdjJMYkUwMkVKRDI3bFF1clEwVmw1cGQwMUFSUU5t?=
 =?utf-8?B?andlZFUrMXhuL1hENnhGMUxLaitXRFUyakNkMnhOQUhhb0kreWVSVUdiVzRS?=
 =?utf-8?B?cjRnQW1sUVNZanp5dkhUVXhWdSt0aHFEa0l0OFdjQ0Zyd1FlQU5UTlVFbGxv?=
 =?utf-8?B?SXNYMjJncDMxZ1lCSWQwOE5nZ09JKzZvaEdOVjRhUEcreFNyOEZzMENhODJw?=
 =?utf-8?B?d0tWOE5ZNWZ3bmJHeXZIb0xScUJYaDlqZkNSUmZ6ZVZseHNxMUprNWtrMDlG?=
 =?utf-8?B?dk9VdGs4cU9kZlI5d0ZWb2J2cUxtQy9TVW1iUUJIUDhvU2ZhMmE3NkhDTjc1?=
 =?utf-8?B?ZFJmdGZpNjVRUGZmWitEUjNyQm5uVkpLeUloSDRsRFlBTGV1cDFsbHNtL284?=
 =?utf-8?B?RmJtcEYwMDM4NUs0a0hITWg1b0gxc2ZzUGRvWm5wN210T0JmbXdEaGZQcHpZ?=
 =?utf-8?B?dkVMYlVtWUNTSmlEenpqZFNzL3dpdzVFSjhyQjlJMm5EWG4vS2sxWXRRPT0=?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR10MB7224.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(1800799024); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WVcxUDExUFhlS1htNU1CVGhhUGJNUWtKTGZHZko1QTVNa1hiVEFrSXZ1UkNU?=
 =?utf-8?B?YSt1RnRDcGIvU24welVuTytLVXFrbUoybm1vK25aUUtVS0d5VmNDWHMveTgw?=
 =?utf-8?B?MmcvMFFuNThReGdPUmkvbVlNMGRDRVRJRW1vNXVYY2tPQzd3T25nS3lOeUNM?=
 =?utf-8?B?Y3dOb0tYNnErTVFpVmNva0dndDBocC9UVGFFM3RpVG9CN2RyZFBBZDJhNWl1?=
 =?utf-8?B?d21BWDExRTlFdWF4c3hTRzA5L1cvMSs2bEJPOUxQNlpGQVk3Sk1KanZJb0Ru?=
 =?utf-8?B?Q1VyWS82emQ4OTFrbG90SnlsZ3kvYVVneGZaQ0NXQTBVMXBQelJxNUFtczRD?=
 =?utf-8?B?RFFqMk9hWGNOdTZ6bHJEVHZTa0F6b0dBUkR4cWYyY2FGQTFFcFpQYzJRNjUw?=
 =?utf-8?B?NHN6SUp5ZmFzNk1PRXE0aWhFTWI1WndBT1J6QlV1ckxQamk1cVcxdjdNY3NJ?=
 =?utf-8?B?Q3h3R2UzcGhmbyswSVJVWUdFUUx3c01iY1MwbHh3RDdEQTQ2Y3EzNXpodEE0?=
 =?utf-8?B?MTlHa09KempoRlIvenk5VTh2ZUxTd2FKVitPbk1URTFITE5SSXg2NWk1VWNS?=
 =?utf-8?B?Qjd1TURUQ2g5NkdqeXJRZWJ1Z1E2YXRjMlJ6NXI1azJLMkE5bGFqb0NDWGsw?=
 =?utf-8?B?SDdMbXZGaFpmaVVVenFIaktUdExYMnUyRUJGdk1Sd2JNdEFMUUlXcEQ4bXdz?=
 =?utf-8?B?NmNOSmdjQVJuVEZFSjRZclZuN1B6cDUxOUl1VTlQaWZSdlRKUU9haktueWxp?=
 =?utf-8?B?R3pPQTVKT0VvNVE4U0JxNk5wcGtidHJuMFlqcUtYK2FYQkw2d1VaMXdNbUx1?=
 =?utf-8?B?TzhvbFJsb0pzMlBCQlIyQWQ5amwvOWRWTCtUQW5tUTllYkdpZHlYQWtJRXQw?=
 =?utf-8?B?OU54bVpZSkNjNTd6MkMvdENDYU1RTC9kZWpCWitKcEw4TDN4b0tYVEFoSWtC?=
 =?utf-8?B?cWRXbHFXRmRNTlRVMjlYeUV1dXlzYTd1STZOMHViSUQ5VEhIRDVvUmFGN1B4?=
 =?utf-8?B?bWZzci9sdElOajZ3ZXB4VUMwdWp4YWVyN1Y5RDRsQ2FsYlRSdVduUDRmZ01K?=
 =?utf-8?B?eDBEdzZpZ0V1TmRzeDdmMndQdW9OdEJYRStWbncvRlpBLzZjTXM5V2pTd0Nm?=
 =?utf-8?B?ZFhIdTFNRFFldjJ5bWJDTU1VSWxLR0JjMDJWenNVazVMY3gzNFVkeGFZK1U3?=
 =?utf-8?B?T0xVTGFYdjliRmEzeGY4bWhrajRRaEpIcXZuUnBIWjRSZkZ1am1TL0dVQmpq?=
 =?utf-8?B?UUY4YXE4Ynp4VEdYUFdzV3JpY1J5bC9paE1LUHU1SFNRMzdNRjFUL3J3dWc2?=
 =?utf-8?B?ZXhob3lZY3pqVElOSzN3TTA0b0dvWHJ1RElGZ3gwL2NpN3VlRFRzTlMzRUt3?=
 =?utf-8?B?QVVuQkF1V1o1YzhFWWFvQUZNVmVmRGhEbmtWSi9FZWplc09HK1U4RE94ay83?=
 =?utf-8?B?MnhJa1p0ZUVOMmtNSWN2Y2d1RlMxZ280M2J6WHBNYURYV2NrVXcvUytJMm5J?=
 =?utf-8?B?UWp2SDJYUWI2eDMzMVpKeWxiUk8wM1paZkhGdFZtbmxKQTNEenkwNFIzTnZ2?=
 =?utf-8?B?Y0JPSDljRXVpYlE3emRNNG1La3J6VGozQkNIRWIweGVoWUhLdjNlQ0N5QWY3?=
 =?utf-8?B?Qisrd3prb09TcXcrUXVZdnhUK2lnZDQ0UUlUaDJmMTBpOTBxQkpoMHA0SktP?=
 =?utf-8?B?bVZpbmUydjJyejl1Q3VzcExWMDFsWld3RmJmdHVJWnFxY2t6TnV0WFIyNFRl?=
 =?utf-8?B?ZVlPbmgzMkQ2R0h1U0FUVmJyalYvQ2dhN041UU9VMnFlaVlpdXd4SlpNMWNL?=
 =?utf-8?B?TzdlYVNZeUVwaXVzMU1XWnByRzR4dGpHeXduVTdBRTFWUTBXVlRyemx0NG4r?=
 =?utf-8?B?ODZVemRtSkVjNDVhUlJIYzhMTHJINmVoQkxNMXVwak8rdEgzQ1JXZTE5N21H?=
 =?utf-8?B?aTkxc2xiajdlbkUyWGMxWlptMXY1L2pDNlFla1dncGtnNGM5RVMvdEJMeUla?=
 =?utf-8?B?aVA3djBHMkxNQVJ5QVFNa2ZkK2ZxQ2cwbU5pSUZQdkVoSjV4TWI4dy96N1lX?=
 =?utf-8?B?S1ZFVU9teVJFeVJZRXQ3MGI0cmVCemZ2SG9ZWWMxVEZ3RFZoTlM1bEw4Q3lJ?=
 =?utf-8?B?aytWVG5Nd28wVnh6b0JpOWFYSHZ3eVp2MTArYVVnaVZLSjFCRVVHSS9jbVcw?=
 =?utf-8?B?SlE9PQ==?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: HuxTBg55XRN9jogt3HJgNCkQgjF5QQ+tAQ2+wXNiVFvKC7713pna4Vqxg6fClGuWsW6cTWXDmhVxO7+iEcYjnEJ06UV5cHd+zRntCX9JhZgRvBz6U5d8QBdHqRLTp0o4/c14eDfLLhkY/WqrOF/8NsmQXg96BPvYchHWsOdZFfFuU9NVAzRD6T31e8cm2N+zo1B9SSzdIfPV/9Vh2eqS/8pWtunMHPHJPlhTgcJjNAAZho0c1C4NQTrnGX6ccyCrvNJG2j/JOUuBOeZRi23LFH3RCym7lWct5DX+GgSVWbcMu0mYROZdB6ml75AThBAsL7KMe01ZrnzrL3F8OcutDAUQiVlDZtBP3PY6E10qAzAsotOxXAGj+zymqaPno28iwDAetBG3usahhSFy6XQ7VQzieDKqdOiBsQCwPyl1zhXhj0Nl9VcCxiYis4x3Xz6rKQv9u8BHtN96aEe6KFQzZFo5BZaEmXFTt3v7+RaT4HJ2bkZzbLwTWneQ5qED63y5qK4onGnATM+eIlBo9TVodIXyc0RCwaakf2XgOD7hVjvjROgL7tzK/WcMLQWEnYlAh88/g40BKTEiv56lzGVSyDC92pK+cJmVeHKvnIyQ4Kc=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9810ab32-4d8d-493c-b407-08dcd9b3b313
X-MS-Exchange-CrossTenant-AuthSource: DS0PR10MB7224.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 20 Sep 2024 20:35:00.7589 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8zpou9eHvqXFQZ5f2rK+32L0Ypn1iY3q1TOeY5bRtld6iFkJQVESzygGWllTZnKlABnHgerwDXbDMJu6zXWJC53ZTPACLrzJOeGKzrDyZKs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO6PR10MB5569
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.60.29
 definitions=2024-09-20_10,2024-09-19_01,2024-09-02_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 bulkscore=0 adultscore=0
 mlxlogscore=999 suspectscore=0 malwarescore=0 spamscore=0 mlxscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2408220000
 definitions=main-2409200149
X-Proofpoint-ORIG-GUID: MvJe0RNIkYxpK1UlqpvzG0L2-SpYlPpm
X-Proofpoint-GUID: MvJe0RNIkYxpK1UlqpvzG0L2-SpYlPpm
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=ross.philipson@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
From: Ross Philipson via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: ross.philipson@oracle.com, trenchboot-devel@googlegroups.com
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gOS8xOS8yNCAzOjAyIFBNLCBTZXJnaWkgRG15dHJ1ayB3cm90ZToKPiBGcm9tOiBEYW5pZWwg
S2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgo+IAo+IFRoZSBmdW5jdGlvbnMgY2FsY3Vs
YXRlIGxvd2VzdCBhbmQgaGlnaGVzdCBhdmFpbGFibGUgUkFNCj4gYWRkcmVzc2VzIHJlc3BlY3Rp
dmVseS4KCkl0IHNlZW1zIHRoYXQgdGhlIGZ1bmN0aW9ucyBkbyBhIGJpdCBtb3JlIHRoYW4gdGhp
cy4gVGhleSBmaW5kIHRoZSAKbG93ZXN0IGFuZCBoaWdoZXN0IHZhbHVlcyB3cnQgdG8gdGhlIGxp
bWl0IHlvdSBwYXNzIGluLiBJbiB0aGUgY2FzZSBvZiAKcGFzc2luZyBhIGxvdyBsaW1pdCBvZiAw
IGFuZCBhIGhpZ2ggbGltaXQgb2YgfjAsIGl0IHNlZW1zIHRoZSBhYm92ZSAKZnVuY3Rpb25hbGl0
eSB3b3VsZCBiZSBhY2hpZXZlZC4gVGhlIGNvbW1pdCBtZXNzYWdlIHNob3VsZCByZWZsZWN0IHRo
aXMuCgpUaGFua3MKUm9zcwoKPiAKPiBTaWduZWQtb2ZmLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmll
bC5raXBlckBvcmFjbGUuY29tPgo+IFNpZ25lZC1vZmYtYnk6IFNlcmdpaSBEbXl0cnVrIDxzZXJn
aWkuZG15dHJ1a0AzbWRlYi5jb20+Cj4gLS0tCj4gICBncnViLWNvcmUvbW1hcC9tbWFwLmMgfCA4
MyArKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrCj4gICBpbmNsdWRl
L2dydWIvbWVtb3J5LmggfCAgMyArKwo+ICAgMiBmaWxlcyBjaGFuZ2VkLCA4NiBpbnNlcnRpb25z
KCspCj4gCj4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9tbWFwL21tYXAuYyBiL2dydWItY29yZS9t
bWFwL21tYXAuYwo+IGluZGV4IGM4YzgzMTJjNS4uODBkNmM2MGI4IDEwMDY0NAo+IC0tLSBhL2dy
dWItY29yZS9tbWFwL21tYXAuYwo+ICsrKyBiL2dydWItY29yZS9tbWFwL21tYXAuYwo+IEBAIC0y
Niw2ICsyNiw3IEBACj4gICAjaW5jbHVkZSA8Z3J1Yi9jb21tYW5kLmg+Cj4gICAjaW5jbHVkZSA8
Z3J1Yi9kbC5oPgo+ICAgI2luY2x1ZGUgPGdydWIvaTE4bi5oPgo+ICsjaW5jbHVkZSA8Z3J1Yi9z
YWZlbWF0aC5oPgo+ICAgCj4gICBHUlVCX01PRF9MSUNFTlNFICgiR1BMdjMrIik7Cj4gICAKPiBA
QCAtMzQzLDYgKzM0NCw4OCBAQCBncnViX21tYXBfdW5yZWdpc3RlciAoaW50IGhhbmRsZSkKPiAg
IAo+ICAgI2VuZGlmIC8qICEgR1JVQl9NTUFQX1JFR0lTVEVSX0JZX0ZJUk1XQVJFICovCj4gICAK
PiArdHlwZWRlZiBzdHJ1Y3QKPiArewo+ICsgIGdydWJfdWludDY0X3QgYWRkcjsKPiArICBncnVi
X3VpbnQ2NF90IGxpbWl0Owo+ICt9IGFkZHJfbGltaXRfdDsKPiArCj4gKy8qIEhlbHBlciBmb3Ig
Z3J1Yl9tbWFwX2dldF9sb3dlc3QoKS4gKi8KPiArc3RhdGljIGludAo+ICtsb3dlc3RfaG9vayAo
Z3J1Yl91aW50NjRfdCBhZGRyLCBncnViX3VpbnQ2NF90IHNpemUsIGdydWJfbWVtb3J5X3R5cGVf
dCB0eXBlLAo+ICsgICAgICAgICAgICAgdm9pZCAqZGF0YSkKPiArewo+ICsgIGFkZHJfbGltaXRf
dCAqYWwgPSBkYXRhOwo+ICsgIGdydWJfdWludDY0X3QgZW5kOwo+ICsKPiArICBpZiAodHlwZSAh
PSBHUlVCX01FTU9SWV9BVkFJTEFCTEUpCj4gKyAgICByZXR1cm4gMDsKPiArCj4gKyAgaWYgKGdy
dWJfYWRkIChhZGRyLCBzaXplLCAmZW5kKSkKPiArICAgIHJldHVybiAwOwo+ICsKPiArICBpZiAo
YWRkciA+PSBhbC0+bGltaXQpCj4gKyAgICBhbC0+YWRkciA9IGdydWJfbWluIChhbC0+YWRkciwg
YWRkcik7Cj4gKwo+ICsgIGlmICgoYWRkciA8IGFsLT5saW1pdCkgJiYgKGVuZCA+IGFsLT5saW1p
dCkpCj4gKyAgICBhbC0+YWRkciA9IGFsLT5saW1pdDsKPiArCj4gKyAgcmV0dXJuIDA7Cj4gK30K
PiArCj4gKy8qCj4gKyAqIFRoaXMgZnVuY3Rpb24gY2FsY3VsYXRlcyBsb3dlc3QgYXZhaWxhYmxl
IFJBTSBhZGRyZXNzIHRoYXQgaXMgYXQgb3IgYWJvdmUKPiArICogdGhlIHBhc3NlZCBsaW1pdC4g
IElmIG5vIFJBTSBleGlzdHMgYWJvdmUgdGhlIGxpbWl0LCB+MCBpcyByZXR1cm5lZC4KPiArICov
Cj4gK2dydWJfdWludDY0X3QKPiArZ3J1Yl9tbWFwX2dldF9sb3dlc3QgKGdydWJfdWludDY0X3Qg
bGltaXQpCj4gK3sKPiArICBhZGRyX2xpbWl0X3QgYWwgPSB7fjAsIGxpbWl0fTsKPiArCj4gKyAg
Z3J1Yl9tbWFwX2l0ZXJhdGUgKGxvd2VzdF9ob29rLCAmYWwpOwo+ICsKPiArICByZXR1cm4gYWwu
YWRkcjsKPiArfQo+ICsKPiArLyogSGVscGVyIGZvciBncnViX21tYXBfZ2V0X2hpZ2hlc3QoKS4g
Ki8KPiArc3RhdGljIGludAo+ICtoaWdoZXN0X2hvb2sgKGdydWJfdWludDY0X3QgYWRkciwgZ3J1
Yl91aW50NjRfdCBzaXplLCBncnViX21lbW9yeV90eXBlX3QgdHlwZSwKPiArICAgICAgICAgICAg
ICB2b2lkICpkYXRhKQo+ICt7Cj4gKyAgYWRkcl9saW1pdF90ICphbCA9IGRhdGE7Cj4gKyAgZ3J1
Yl91aW50NjRfdCBlbmQ7Cj4gKwo+ICsgIGlmICh0eXBlICE9IEdSVUJfTUVNT1JZX0FWQUlMQUJM
RSkKPiArICAgIHJldHVybiAwOwo+ICsKPiArICBpZiAoZ3J1Yl9hZGQgKGFkZHIsIHNpemUsICZl
bmQpKQo+ICsgICAgcmV0dXJuIDA7Cj4gKwo+ICsgIGlmIChlbmQgPCBhbC0+bGltaXQpCj4gKyAg
ICBhbC0+YWRkciA9IGdydWJfbWF4IChhbC0+YWRkciwgZW5kKTsKPiArCj4gKyAgaWYgKChhZGRy
IDwgYWwtPmxpbWl0KSAmJiAoZW5kID49IGFsLT5saW1pdCkpCj4gKyAgICBhbC0+YWRkciA9IGFs
LT5saW1pdDsKPiArCj4gKyAgcmV0dXJuIDA7Cj4gK30KPiArCj4gKy8qCj4gKyAqIFRoaXMgZnVu
Y3Rpb24gY2FsY3VsYXRlcyBoaWdoZXN0IGF2YWlsYWJsZSBSQU0gYWRkcmVzcyB0aGF0IGlzIGJl
bG93IHRoZQo+ICsgKiBwYXNzZWQgbGltaXQuICBSZXR1cm5lZCBhZGRyZXNzIGlzIGVpdGhlciBv
bmUgYnl0ZSBhZnRlciBsYXN0IGJ5dGUgb2YgUkFNIG9yCj4gKyAqIGVxdWFsIHRvIGxpbWl0LCB3
aGljaGV2ZXIgaXMgbG93ZXIuICBJZiBubyBSQU0gZXhpc3RzIGJlbG93IGxpbWl0LCAwIGlzCj4g
KyAqIHJldHVybmVkLgo+ICsgKi8KPiArZ3J1Yl91aW50NjRfdAo+ICtncnViX21tYXBfZ2V0X2hp
Z2hlc3QgKGdydWJfdWludDY0X3QgbGltaXQpCj4gK3sKPiArICBhZGRyX2xpbWl0X3QgYWwgPSB7
MCwgbGltaXR9Owo+ICsKPiArICBncnViX21tYXBfaXRlcmF0ZSAoaGlnaGVzdF9ob29rLCAmYWwp
Owo+ICsKPiArICByZXR1cm4gYWwuYWRkcjsKPiArfQo+ICsKPiAgICNkZWZpbmUgQ0hVTktfU0la
RQkweDQwMAo+ICAgCj4gICBzdHJ1Y3QgYmFkcmFtX2VudHJ5IHsKPiBkaWZmIC0tZ2l0IGEvaW5j
bHVkZS9ncnViL21lbW9yeS5oIGIvaW5jbHVkZS9ncnViL21lbW9yeS5oCj4gaW5kZXggNmRhMTE0
YTFiLi44ZjIyZjc1MjUgMTAwNjQ0Cj4gLS0tIGEvaW5jbHVkZS9ncnViL21lbW9yeS5oCj4gKysr
IGIvaW5jbHVkZS9ncnViL21lbW9yeS5oCj4gQEAgLTY5LDYgKzY5LDkgQEAgdm9pZCAqZ3J1Yl9t
bWFwX21hbGlnbl9hbmRfcmVnaXN0ZXIgKGdydWJfdWludDY0X3QgYWxpZ24sIGdydWJfdWludDY0
X3Qgc2l6ZSwKPiAgIAo+ICAgdm9pZCBncnViX21tYXBfZnJlZV9hbmRfdW5yZWdpc3RlciAoaW50
IGhhbmRsZSk7Cj4gICAKPiArZXh0ZXJuIGdydWJfdWludDY0X3QgZ3J1Yl9tbWFwX2dldF9sb3dl
c3QgKGdydWJfdWludDY0X3QgbGltaXQpOwo+ICtleHRlcm4gZ3J1Yl91aW50NjRfdCBncnViX21t
YXBfZ2V0X2hpZ2hlc3QgKGdydWJfdWludDY0X3QgbGltaXQpOwo+ICsKPiAgICNpZm5kZWYgR1JV
Ql9NTUFQX1JFR0lTVEVSX0JZX0ZJUk1XQVJFCj4gICAKPiAgIHN0cnVjdCBncnViX21tYXBfcmVn
aW9uCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1
Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
