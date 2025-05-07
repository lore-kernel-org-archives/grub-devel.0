Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D75D7C3ABBF
	for <grub-devel@archiver.kernel.org>; Wed,  7 May 2025 22:44:48 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uCnUv-0001S1-Gw; Wed, 07 May 2025 18:44:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.philipson@oracle.com>)
 id 1uCnUm-0001QX-JM
 for grub-devel@gnu.org; Wed, 07 May 2025 18:44:08 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.philipson@oracle.com>)
 id 1uCnUk-0001IW-B2
 for grub-devel@gnu.org; Wed, 07 May 2025 18:44:08 -0400
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 547MNVs0015109;
 Wed, 7 May 2025 22:44:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 corp-2025-04-25; bh=MBZbv3CUfdhmZitERj5/fsy67B1xpFaK2V834WMhMPY=; b=
 gISbdCX9J5481nw6RSotVbOzd6C2BzD9mKXuO1s9hDjUXrdkjO+b8OXRKLeOuNjS
 bTkk3PTO/lX5MJuf2yM/y4DaGWT0uerld5vsWY2eURG+x8dXUyuv9gUJNaxva3Dn
 84aGlHb43wmpn+dsZGgn00amjDxqf5qB2y1a5K90uSRgGnAaZG2egFF77ENShqxh
 WlV6PbpMqxzy9iN0k/Lt+WLQPNiXNRjj+dwpsGHyHDsNY35LbFkQDYPrCtLO4/Dq
 ZUZSZAz3esrh5NmcNco4Ornn+tP1rklatpPEkxKMDFJYGyNJvkoNxtYnedqKMeMb
 Bsk3KEd7I2xS4aR+haUc7A==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 46gg8e810e-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 07 May 2025 22:44:02 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 547KJvmg035405; Wed, 7 May 2025 22:44:01 GMT
Received: from sj2pr03cu002.outbound.protection.outlook.com
 (mail-westusazlp17013074.outbound.protection.outlook.com [40.93.1.74])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 46d9kb0r6a-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 07 May 2025 22:44:01 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UTgdCAh6Qe7yqi+LQN8hpa4AsfCOEQj5HQa34Uc5YpraoNJ6doM+5lTmgWMCcZ2BRlgTHQkv3ByVPTgCP1jDd2fvkuPghfUhnjfyl3HSOAZ8+6pCJO2dCFKBie8f1GcWyS7ya5RvwIcW57rEYh9n7I1DDPgNl7sIXC2jyGatExUZcbMR231nwcH7hm8c/Agn0m/cLIK0NyQ/AC78VRZI6o8RsnpNBl/Sw8dF56xjqgXMN4SIy8mAfB6yJBtB2ELMm+6+O1TJIA03ni9F7Pnbr19/gC61vU4MXDnL0KqWM6EqtK68UPnmK68KjXmOwYWSIqu8jUEhMOhBsn2Jl27rlg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MBZbv3CUfdhmZitERj5/fsy67B1xpFaK2V834WMhMPY=;
 b=l/gFdgy9ZiGgQg4zbR1eqSChVsBiJTvIdiUABzoS9ozNcXjg9QS3E7hLuHNb4fQmRQnIq2WUKG3roXElV2O9bsLa3VCRgjekoxKsAvUUOwPK2hoq9nhMr2u+fbGNsY9gPaDafc6AdPfLEEFt8FTfDJYSxbMNNBfhEPbkfNu0Rn6tYgNEC8UOMAqHRKrZ8KrqBqc10Apy4CnPHmlo1ky3gvEHAgIsWFKKItocTbH/Od4hH5BkVZiELt5yugSpzoVlAnSToPsFjZ1iWRdW2hYPtdPCOOSiikjo1usszIRxcpgu5l8dmk7i1U6M89Ro/tqHrLmbKHZ/qrY7C7YTFFZvUg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MBZbv3CUfdhmZitERj5/fsy67B1xpFaK2V834WMhMPY=;
 b=nTATizvQvYPAEzQK1CNnASw4oz28lPZjKKN+SmDnCj57wHvp22dfAyI3B3sIiA6yJ4gANIK+emP0TdWjGb4lMiM/dP/nZZ+I8wjW5ceREKDfqpr/I5qvaCmjnkCgFfNM4N2jT/7+umnOMGDmeU3F7jo83YWzXn9n7RMXhfQamXk=
Received: from DS0PR10MB7224.namprd10.prod.outlook.com (2603:10b6:8:f5::14) by
 SA2PR10MB4729.namprd10.prod.outlook.com (2603:10b6:806:11c::9) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.8699.22; Wed, 7 May 2025 22:43:56 +0000
Received: from DS0PR10MB7224.namprd10.prod.outlook.com
 ([fe80::c57:383f:cfb2:47f8]) by DS0PR10MB7224.namprd10.prod.outlook.com
 ([fe80::c57:383f:cfb2:47f8%4]) with mapi id 15.20.8722.018; Wed, 7 May 2025
 22:43:56 +0000
Message-ID: <cf695e23-3aac-4e0a-be3a-35f33e4b0321@oracle.com>
Date: Wed, 7 May 2025 15:43:54 -0700
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/1] loader/efi/chainloader: Enhance error message of
 chainloader
To: The development of GNU GRUB <grub-devel@gnu.org>,
 khaliid caliy <khaliidcaliy@gmail.com>
References: <CADnyKV8JSoFbZwF-jdCrdJrQPPz6qwo9q9jt2YHt3MCS6KGMgg@mail.gmail.com>
Content-Language: en-US
In-Reply-To: <CADnyKV8JSoFbZwF-jdCrdJrQPPz6qwo9q9jt2YHt3MCS6KGMgg@mail.gmail.com>
X-ClientProxiedBy: PH8PR07CA0007.namprd07.prod.outlook.com
 (2603:10b6:510:2cd::23) To DS0PR10MB7224.namprd10.prod.outlook.com
 (2603:10b6:8:f5::14)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR10MB7224:EE_|SA2PR10MB4729:EE_
X-MS-Office365-Filtering-Correlation-Id: c9b5292b-4e80-4b99-4e5a-08dd8db8a643
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|366016;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?TENqeldiLzNYTGlFeGphaGlUSjNRRGpWVkFIYXBhMCtIV2JtK2R4QVFUWk13?=
 =?utf-8?B?bnhPRUFuRy9OQUgvTFJ2QXlPTGlhMFpRN3VFMVMyNmxaeW5qdEVYNHJSRVJW?=
 =?utf-8?B?YmxqL1NRcGRnRGIzcTdndGJnK281dkRoWGduTG4vZ2E1MklyZGVKTDVLZ0hI?=
 =?utf-8?B?cUtHRXBYYm1vbTE1SmpWVFdUZ1ZEWWdNOG93cTQ4emNzVHB1ZUNrak5WeHI4?=
 =?utf-8?B?ZWFYaDdKRE5HbFFBU0NmWCtPWDRuR1ZCQkQ1N2FNNVVzazRlUHlKaTIwNjMy?=
 =?utf-8?B?WjZ2QlBBSTNySDVncDV2anBSSTlBUjJwOEhYT0lQMXZlTEc0ZmNNVXFRWnhR?=
 =?utf-8?B?cDhMR05ObWxJUzZuRFovSVBucm04TytHc3NZY3E4NlJPTmtIeHZCWklCNi9h?=
 =?utf-8?B?MGxCRy85U3ArK1VwT2tIVE1GNkZRVGtYc1NUR1gyRS9jR0R4SS9SZFRPTHlm?=
 =?utf-8?B?cllEcVlzbFVuN0hPdG10WlRPNklsM0pNdC8ybGJ5ZUtLYnJCYzdmZUh5K1lo?=
 =?utf-8?B?S0crTHJqYXMxdkFSaGFKSEFhZ3dhcTgzcm13bXRLeG5xTWxDL3Y1UmFweFY0?=
 =?utf-8?B?czFQVHhJN3BEUGd4dGlKM3ZRUGJ3N2tHUnpKMVE5cFpENjVORmp2ZGl4WU5E?=
 =?utf-8?B?QzJSMVpqalBsaWpmUjNObk1YM0hUbjJ3YlFHWGlOVWUyZmxLUjA4RkpnUlJt?=
 =?utf-8?B?cjdIUFlUU1dHTitDUzJCdnR0aVNWNmVxcldqcUJVcEZaYXNsUmFucGc1RDcz?=
 =?utf-8?B?bmZ1ZS96S2I4VWFhT2d6THk5N0V2STRMVXRrZGp4N0ZCS0NHNCtiSkxvZ3d6?=
 =?utf-8?B?ZmliRnpuaElSeU1OSkxHdnZZUGEzMzBEa0R3dElyMEY0ZHV5NDJzQWdZTkVX?=
 =?utf-8?B?Um9qSGhvc1NBcmU0dEJFU2FsZENjQ3J0NWljd3ArMlFPODR2R05SVzVVYXd1?=
 =?utf-8?B?T0kvelhaM3VxQlBEdFJkdUdEUFUvUUFpVk5UODdPZ0FSKzQ2Yi9mcEdtVGVt?=
 =?utf-8?B?ckpyVHI5QlNvYng4ckNtdlBNa3hKYVNETmJ4ekRGMVI0ZUpaNmtsdXZBV3Vv?=
 =?utf-8?B?YVhCZGRVVmFmdmZDc005Q2RSZUZycUFIMWJzQ1E1Y2VEZFdycG1jaEYxajAy?=
 =?utf-8?B?dG5hdW5DZ0pyMEtSWHhrZkRjRnk2TzVUTDlGTGlVb2tUNFRCSTZOeHJJdXUy?=
 =?utf-8?B?S2M5dW16WVlTTkl1YiszWlBmUkRsV29nbWV3Q1Y5RDNNWW9DWEI3TlFuekgw?=
 =?utf-8?B?MTBIZjFZeWJockVJc2hBMWdKRnpBYXc1TE9VSmxaQm84bzFxVlM4RkhkZGxy?=
 =?utf-8?B?ZXdobVAxSGptVkx0Y3hXdFJ1YWlQNTdveThQNWJqOWs2S09La29JLzQxcTAx?=
 =?utf-8?B?OXhaOEJjenJTUzNVZDBURDlCcTloZ0hsYTZldm83ZE9hRy95VTdCbHN0Tjdl?=
 =?utf-8?B?aDU2VkdsYStQMEFMelFtcWRKeUZ4K05iRldkYUNPSnJFQk5JVllNVmc0ak94?=
 =?utf-8?B?WTNzZVozcGQrekhGMysrbE9QLzNueEFsUnJBRWxHS0RXMXUvdFZCd0VUVWNU?=
 =?utf-8?B?b1FpMlN3d05xWmNyU2dtdjJjZm9zS2hnNWs1VWNuMGo1SGxmaDdudkUyTWtv?=
 =?utf-8?B?SFRGS1hpc3pTN1hrM2lvZ3JpellnN2pqR0Fkb2hoZ0d3b3RFTWtvbzRmUGRH?=
 =?utf-8?B?WTk4enpYcDNHNlZ5S3lVSjJwQ3ZvVVpzdzBNNkhRekhqK1VqejlFQ1lDN2Fw?=
 =?utf-8?B?WGVEWDR0ZUxKTTR5YU5xZmJ5YjdVMWdGYlRmeXVvUGhMeVZGc3J4Y1d6VkVN?=
 =?utf-8?B?Ri9oaklFckl4VkxHQ2llVkh3ek9PalRSVDJFQXllaDJ1eEpUdmh6b0c0OG9w?=
 =?utf-8?B?aVk0WHVMREtCeWVFdmhTS1NiUGNYcUNwRTkyTDJyWlJiM1hSZWNyUENEZERx?=
 =?utf-8?Q?31LxEkUBmdo=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR10MB7224.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?L0c5QmxlSTNXM09GMkJvd1hrZC9oTEZTUWhQZGkzWWxiQXc0VHVpUnJJVzFT?=
 =?utf-8?B?VXlFTFpreXB4ai9YSDIzVno1NWttblRxR1UvMFgza1pKc1FqQnk2UTBEaWMr?=
 =?utf-8?B?T1B6Y0NuSmtkMjY4MVVsSlYxdzBPY3F5RVBlcnFHWDZjNC82by9iV2ZyZG4r?=
 =?utf-8?B?b1ZiNWJjWWVhc1lvZjBobDdISzVkem16b2NoQUhSQndOYmQvSUJoSXNZSUo4?=
 =?utf-8?B?TGJiZEJFUmJlNmpmcEo4dkt6REI4L2pRKzFrMmFscG9acGs2bmdFcWhrbWFN?=
 =?utf-8?B?ZDVNNXY5aURBUzk0a05vcml2bXBDV05tN2dWNzNGeG1YTHFGd1YxNEFMTTJx?=
 =?utf-8?B?K2wxTFhJNmJuR1V2Tmh4SElBUzlvT0hCa0dFdlNVY1N5MmFBcDBYZzNhTjRR?=
 =?utf-8?B?clkxS1BqRnQ1OUFQVFNySXZ5c3h3QS9TM1JxVk5oWkdua2c1WllXN0w5UWRo?=
 =?utf-8?B?eDJMc1QrbXo1bzlTNjZjRDhhaEsrbklNMVJlWjM3REx0dytFdVlUV1JBQTJK?=
 =?utf-8?B?a0NkbzdnUmJMOFF1dDJ0ZGNjMExlcEt6YWp3Ym5hcU5XL1hLUkVrcXZmQTgr?=
 =?utf-8?B?TFBDZDFWeGNQNUV6TXBiWHhXb2t6V1N3V3JRWEZUTHJ5KzhJU2J2SWdwWVVJ?=
 =?utf-8?B?azlXam1QR09WTzZUQkpKWm1aME1mY2E1VzA3SENYRXJUanUyeXlNK2k3eUEv?=
 =?utf-8?B?TUVaeWc5NEw5NTFZYjUramFvVm5HY291bklVNUI1QWVSVXl0aFlMYldnL2RZ?=
 =?utf-8?B?TGErMVV4OExvby9QQkpIY1JhUHFuUXBMTHZUWlZRbmxLMWNzT1pqL1BlWUtt?=
 =?utf-8?B?Y25jUWxRZVo2U1hWRFoxR3FIbWZNUmorNWozWlpIL3hpNFZUclpQc2hTbWZS?=
 =?utf-8?B?YUcyZjFFemF0MkVBQnFBOHEvbVJhM3hnTzB6aXRwS3pWdTJzRVk0ZHd0emZj?=
 =?utf-8?B?NlMrdUVlODNxQmlMOURueDA3ZndMRHo2eHQzcWlBZFNGTWg4Y1ZtR25BMVc4?=
 =?utf-8?B?dmNIakN3M3MzMUg4T2MycUFJSWlHVXpxOWhiRHVsZDBvaUNGWGd4bCs5RFEz?=
 =?utf-8?B?Qnk0T0haT0llUjVPaVlHL1JvK2VZb2tSUjVsNkVjSnVxQmMzc1crMlRwMk1s?=
 =?utf-8?B?bVJJdHh2QmxwdFdzZTkwYzV3b2piRjVHZVNIWVpYRm4xaWlmdjA0R0RzcnhY?=
 =?utf-8?B?VXFKWW9nTVh4azdNeU5taXBoTEhzN3hvU1diRGFyeVNaeHp6a2tsZko5NGxO?=
 =?utf-8?B?TkVpcWdiZTFMb0UzbFI5bUZ4SExqM0lLQVRGYmVXdXNwYmVzWUEvWXJSSGJq?=
 =?utf-8?B?bEgzVmpQT25UVTNyaDVmQzNNZkhHRXAvdzgzbUNGdmY2ZGtsT2M2Y0MrVEhw?=
 =?utf-8?B?a1Rub2RScTZsN2xvVUtLajN0SW5RQlk1a2lIR2F1UUMzSWkrZkxMeC9jQ25P?=
 =?utf-8?B?Yk9ET1l0SUtveERWMC83eU1xNW9sZ0xveFpjYkorb0ZjT2N6MkpZb04vTmlE?=
 =?utf-8?B?bDdyQnp3RGdOZENlbU1vbmZ1MHkzeTZPRlFWV3BQVGxQZnI5OVNyc3FPbVFT?=
 =?utf-8?B?SzVoNlZ1QkExTk4vQzFKZVNXNnpiOTJXbDhEMUh3TTg5Um9SNW0zTmRwMXor?=
 =?utf-8?B?b1J0dnJRMnZ1K1M4enErVkJSR0N6SUhTRTYzVStpTC9WZk83cmFRM0hiTzNZ?=
 =?utf-8?B?VFZHQjhvYlk1dUFBM2xlOGtWTUFzcXkxN09SKzErUkJPVGtVQTdWK1BSMzU2?=
 =?utf-8?B?VHduUW5paW91L0hHbk1weS8vT1N6dnZkdGcrWlZ5M1V0aGxsUFIwa1Iyc0Ja?=
 =?utf-8?B?dVFuaVI0UmhsZVRib05rV1JKcWptaEVESngwbTUwN2l4UjVzbDNQL0FlWlY3?=
 =?utf-8?B?YXE5Y00yTWFOSi8rblA5WWFOV0lrd2NjT3F6bnNxcTNEa3NGMFp5aVQrNldR?=
 =?utf-8?B?R01mL1ZFSEpBSUtYSEtXYUJZQlZyaWVnNndDcjQ0MnNJQW1JRVZoVWlUVHl5?=
 =?utf-8?B?SGlNb296QXd2bzFCWVpuTk14Y0tQOUFzYk9pUGFkQmNRSWhWMnA2a3NVSFBQ?=
 =?utf-8?B?aG9Jd2JrcFdORENnSWw5VWkzQUgvZzF6MGZnV1pIODVjckNhakRzU3hBTktQ?=
 =?utf-8?B?bDF2RVpkMS9rR3VRSTlzRUEzd0E1cmdRMlByNWYxVVdnejArSENpNTBicUJz?=
 =?utf-8?B?NGc9PQ==?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: OB1seIit/j56B0vfJ/0jdLXw/TvA98QGyrs8O0D7VZ7fVnk7gZPPB/w+vHxi+RZWgL2OCbjCwnVCdWQtP9cPESduZSWE9FP0w/N0ydDGpOGETzNrp62xbU0Squg1E55M5c5CyntOoqDmtUJ7i8DEXJIVLvYlQ7SMvWBRFKlHuDZCUpcM/3ECgJzwLIz51YubeRND1UWtliVmzQjNmQda4oTIdsAFvJwRUQkNp0RdxJ0iLUi3IQixmrCKrHonEyweBuwzBmPjKLlhBdjLMd+0NZZH3jHOo/V7hIjIBlZxQX1iuC9Z0/sDVcMco1vQHuTUMY7+g+L2oAI7WncJQzZ2odB3IY1SBUm0E7e8QJXxZOxppX1KVPNdMTNbNlxQdtpgUSmvVFmYhdFNqYMoLvW8k3ngf2s5/oiC5xeOwLScjztP5rDj3yEKxglB2w5CiHfH1pYM3nK3nHVRar/9SCSog2/gOk4GIhfF+Qjsz/V2CJpU6eIX0wtImooqE8B83WZg0McwUiZK8KTYdamtC3x9+hNfHDyc1rIVOPJNu7bMgPwF84nm2b4ueR9LVTNKORAmu77frFUGfreqBXXIOgCRkF7/vPGeqC/nv12Hti2Mo8c=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c9b5292b-4e80-4b99-4e5a-08dd8db8a643
X-MS-Exchange-CrossTenant-AuthSource: DS0PR10MB7224.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 May 2025 22:43:56.3361 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Kjh4VP8jVmfOeHT7tC2zYRGarqJv2LrAPfJ40jHTVwz4DfCTQuwjd0LWhQgSCXy3pyfRz5wlv3EqAPTxlu7Q80rPahi3RKBg9jriagkS6pY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR10MB4729
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.0.736,FMLib:17.12.80.40
 definitions=2025-05-07_07,2025-05-07_02,2025-02-21_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 phishscore=0
 malwarescore=0 spamscore=0 mlxlogscore=999 bulkscore=0 mlxscore=0
 suspectscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2504070000 definitions=main-2505070211
X-Authority-Analysis: v=2.4 cv=Q6TS452a c=1 sm=1 tr=0 ts=681be232 b=1 cx=c_pps
 a=WeWmnZmh0fydH62SvGsd2A==:117 a=WeWmnZmh0fydH62SvGsd2A==:17
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=wKuvFiaSGQ0qltdbU6+NXLB8nM8=:19
 a=Ol13hO9ccFRV9qXi2t6ftBPywas=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=dt9VzEwgFbYA:10 a=GoEa3M9JfhUA:10
 a=mDV3o1hIAAAA:8 a=oGarzEbC4vV0HoEXtrkA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: laTJ7F7RJhLNBZ6KYHnz0JyMDO1j27v3
X-Proofpoint-ORIG-GUID: laTJ7F7RJhLNBZ6KYHnz0JyMDO1j27v3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNTA3MDIxMSBTYWx0ZWRfXzZrTU8ZFFbEu
 TBmFnz3PLNpBp/MpLpCoKOmrncTbV2y2ZE2yhJmIHHii5z9ET2Lp/5lsCacPSW2SXckbgoD/IIV
 6dg6b4HD8kDp4X/NS1jDo7zfBRDbUR1FgtLUe26HvO/skDdxTcq30ydL+qRmYnBN2/nSHfMIXFz
 qpN5FLW2PLCYMSHVHjbHOq1phb99rLQIC0y0zjqzgfR7Sd3+gQOJgHlvFJZ4p8XqCpyqi4UiZtG
 U3gByipIvKfUrGkyVa+9tcstfYkTup30G10F3f5pInc+ejFfYpHxDbDPcnroasT9tgBvDd9LDZ9
 T/d1eWBSswYLP+u3SnCOeHp6eO2oqIva40Y9R2lFLudlVuxOquV9aysKpJs3vFXTtHs7bSwlAKS
 XCE/ja+jyd9rNV+qkzYCvydSMrcVNdWZb5hpSfpQ8rTOC1mNPXypkuAv7SC01qGgmbih/R4t
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=ross.philipson@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
From: Ross Philipson via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: ross.philipson@oracle.com
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gNS83LzI1IDk6MjEgQU0sIGtoYWxpaWQgY2FsaXkgd3JvdGU6Cj4gVGhpcyBwYXRjaCBhZGRy
ZXNzZXMgc29tZSB1bmRlc2NyaXB0aXZlIGVycm9yIG1lc3NhZ2VzIHRoYXQgZ3J1Ygo+IGNoYWlu
bG9hZGVyIGNvbW1hbmQgcmV0dXJucyB3aGVuIGlzc3VlIGVuY291bnRlcmVkLCBzcGVjaWZpY2Fs
bHkKPiBkdXJpbmcgdGhlIGxvYWRpbmcgb2YgdGhlIHVlZmkgaW1hZ2Ugb3Igc3RhcnRpbmcgdGhl
IGltYWdlLgo+IAo+IEFzIHBlciB1ZWZpIFVFRkkgc3BlY2lmaWNhdGlvbiAoMi4xMSkgYm9vdCBz
ZXJ2aWNlIGZ1bmN0aW9ucwo+IGBTdGFydEltYWdlKClgIGFuZCBgTG9hZEltYWdlYCByZXR1cm4g
ZXJyb3IgY29kZXMgdGhhdCBkZXNjcmliZSB0aGUKPiBpc3N1ZSBoYXBwZW5lZCwgd2hpY2ggdGhl
IGNvbW1hbmQgZGlkbid0IGNoZWNrIGFuZCBzdXBwcmVzc2VkIGl0LiBUaGUKPiBjdXJyZW50IGlt
cGxlbWVudGF0aW9uIG9mIHRoZSBjb21tYW5kIHByaW50cyBzb21lIGdlbmVyaWMgZXJyb3IKPiBt
ZXNzYWdlcyBsaWtlICJ1bmtub3duIGVycm9yIiwgImNhbm5vdCBsb2FkIGltYWdlIi4gV2hpY2gg
ZG9lc24ndCB0ZWxsCj4gbXVjaCBvZiB0aGUgbmF0dXJlIG9mIHRoZSBpc3N1ZSBhbmQgd2hhdCBo
YXBwZW5lZC4KPiAKPiBTbyBteSBwYXRjaCBhZGRyZXNzZXMgdGhlIGNvbW1hbmQgZXJyb3IgbWVz
c2FnZSBhbmQgcHJpbnRzIHRoZSBlcnJvcgo+IGJhc2VkIG9uIHRoZSByZXR1cm4gdmFsdWUgb2Yg
dGhlIGZ1bmN0aW9ucyBvciBlbHNlIHByaW50cyB0aGUgc3RhdHVzCj4gY29kZSByZXR1cm5lZCBi
eSB0aGUgZnVuY3Rpb25zLgo+IAo+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvbG9hZGVyL2VmaS9j
aGFpbmxvYWRlci5jCj4gYi9ncnViLWNvcmUvbG9hZGVyL2VmaS9jaGFpbmxvYWRlci5jCj4gaW5k
ZXggODY5MzA3YmYzLi5jMGVmMzc0ODkgMTAwNjQ0Cj4gLS0tIGEvZ3J1Yi1jb3JlL2xvYWRlci9l
ZmkvY2hhaW5sb2FkZXIuYwo+ICsrKyBiL2dydWItY29yZS9sb2FkZXIvZWZpL2NoYWlubG9hZGVy
LmMKPiBAQCAtOTEsNyArOTEsNyBAQCBncnViX2NoYWlubG9hZGVyX2Jvb3QgKHZvaWQgKmNvbnRl
eHQpCj4gICAgICAgICAgICAgfQo+ICAgICAgICAgfQo+ICAgICAgICBlbHNlCj4gLSAgICAgICBn
cnViX2Vycm9yIChHUlVCX0VSUl9CQURfT1MsICJ1bmtub3duIGVycm9yIik7Cj4gKyAgICAgICBn
cnViX2Vycm9yIChHUlVCX0VSUl9CQURfT1MsICJjYW5ub3Qgc3RhcnQgaW1hZ2UgMHglIgo+IFBS
SXhHUlVCX0VGSV9VSU5UTl9ULCBzdGF0dXMpOwo+ICAgICAgfQo+IAo+ICAgIGlmIChleGl0X2Rh
dGEpCj4gQEAgLTM0Niw4ICszNDYsMTIgQEAgZ3J1Yl9jbWRfY2hhaW5sb2FkZXIgKGdydWJfY29t
bWFuZF90IGNtZAo+IF9fYXR0cmlidXRlX18gKCh1bnVzZWQpKSwKPiAgICAgIHsKPiAgICAgICAg
aWYgKHN0YXR1cyA9PSBHUlVCX0VGSV9PVVRfT0ZfUkVTT1VSQ0VTKQo+ICAgICAgICAgZ3J1Yl9l
cnJvciAoR1JVQl9FUlJfT1VUX09GX01FTU9SWSwgIm91dCBvZiByZXNvdXJjZXMiKTsKPiArICAg
ICAgZWxzZSBpZiAoc3RhdHVzID09IEdSVUJfRUZJX1VOU1VQUE9SVEVEKQo+ICsgICAgICAgZ3J1
Yl9lcnJvcihHUlVCX0VSUl9CQURfT1MsICJpbWFnZSBpcyBub3Qgc3VwcG9ydGVkIik7Cj4gKyAg
ICAgIGVsc2UgaWYgKHN0YXR1cyA9PSBHUlVCX0VGSV9JTlZBTElEX1BBUkFNRVRFUikKPiArICAg
ICAgIGdydWJfZXJyb3IoR1JVQl9FUlJfQkFEX0FSR1VNRU5ULCAiaW52YWxpZCBhcmd1bWVudCIp
OwoKVGhlc2Ugc2VlbSBsaWtlIGNvbW1vbiBlcnJvcnMuIFRoZSBzYW1lIHRoaW5ncyBpcyBtb3N0
bHkgcmVwZWF0ZWQgaW4gdGhlIApvdGhlciBwYXRjaCB0b28uIE9uZSBpZGVhIGlzIHRvIG1ha2Ug
YSBHUlVCIGVycm9yIG1lc3NhZ2UgcHJpbnRlci4gTWF5YmUgCnVzZSBhIHZhX2xpc3QgaWYgdGhl
cmUgaXMgZXh0cmEgaW5mb3JtYXRpb24gdG8gdGFrZSBvbi4gQW4gZW1wdHkgbGlzdCAKd291bGQg
anVzdCBwcmludCBvdXQgYSBzaW1wbGUgc3RhbmRhcmQgbWVzc2FnZSBsaWtlIG1vc3Qgb2YgeW91
cnMgZG8uIApBbnl3YXkganVzdCBhIHRob3VnaHQsIG1heWJlIG5vdCB3b3J0aCBpdC4KClRoYW5r
cwpSb3NzCgo+ICAgICAgICBlbHNlCj4gLSAgICAgICBncnViX2Vycm9yIChHUlVCX0VSUl9CQURf
T1MsICJjYW5ub3QgbG9hZCBpbWFnZSIpOwo+ICsgICAgICAgZ3J1Yl9lcnJvciAoR1JVQl9FUlJf
QkFEX09TLCAiY2Fubm90IGxvYWQgaW1hZ2UgMHglIgo+IFBSSXhHUlVCX0VGSV9VSU5UTl9ULCBz
dGF0dXMpOwo+IAo+ICAgICAgICBnb3RvIGZhaWw7Cj4gICAgICB9Cj4gCj4gQ2hlY2tpbmcgZXJy
b3IgbWVzc2FnZXMgaXMgaW1wb3J0YW50IGFuZCBtYXkgc2F2ZSB0aW1lIGZvciB1c2VycyBvcgo+
IHByb2Zlc3Npb25hbHMuIFNvIHBsZWFzZSBsZXQgbWUga25vdyBmb3IgYW55IGltcHJvdmVtZW50
LCBhZGp1c3RtZW50Cj4gb3IgYW55IG90aGVyIGZlZWRiYWNrLgo+IAo+IFRoYW5rcyBiZXN0IHJl
Z2FyZHMga2hhYWxpZAo+IAo+IF9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fCj4gR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKPiBHcnViLWRldmVsQGdudS5vcmcK
PiBodHRwczovL3VybGRlZmVuc2UuY29tL3YzL19faHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxt
YW4vbGlzdGluZm8vZ3J1Yi1kZXZlbF9fOyEhQUNXVjVOOU0yUlY5OWhRIUpra1FUWDVicDVrT0R0
enp0VjZTUlJXcEkteWRZRjhVekFvX3JKNTVRS3FLUzR2TFFSYmlMbm5PSFprZ0xIRHBsdFk4VF93
QzFHRFlZQWVBeXdVUF85SUxRQSQKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcK
aHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
