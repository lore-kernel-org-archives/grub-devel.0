Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 86F25C3ABCB
	for <grub-devel@archiver.kernel.org>; Mon, 16 Sep 2024 22:47:54 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sqKVL-00036d-4L; Mon, 16 Sep 2024 18:47:35 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.philipson@oracle.com>)
 id 1sqKVJ-00036Q-I3
 for grub-devel@gnu.org; Mon, 16 Sep 2024 18:47:33 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.philipson@oracle.com>)
 id 1sqKVH-0004QL-L1
 for grub-devel@gnu.org; Mon, 16 Sep 2024 18:47:33 -0400
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 48GKNTkV022218;
 Mon, 16 Sep 2024 22:47:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 message-id:date:subject:to:cc:references:from:in-reply-to
 :content-type:content-transfer-encoding:mime-version; s=
 corp-2023-11-20; bh=iSpQsKT4xAsOeIoKZM9wAySem2cA12bVeHXdXRj/1mY=; b=
 E0YeSkI+5tTAXtGuOeMMaZbZtswV0o0WZjlGHNMy7U6MvKfb/kXu5hJvZH90BNuM
 fzFAzyKMDiCiFkXidE49BGZwRfhojGYsJ5FGVRE/wUY/Z7i0gXlQ/gew0fYi6Cvx
 j5uzaH+fzYRWMjnbtyO6St/gEHE96wB5RoNh5x8nxODIxxGx68rJoPJpnna7gQvW
 BzL4aCHn9pkRTmJt/9JbeZO1rliF6DSzsNJ8W4123V+Ap/XZcw+d8G1PGCymCXYn
 3S3oIBpn7ohcBHCNjNMBXh/d3XdJ3jPpXUQr3X/c6cjfINsKBkuvDqJMVhfdNvde
 4bfIg7VtZ/aGaWk8BENTpQ==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 41n3pdmj18-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 16 Sep 2024 22:47:28 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 48GKt59m008134; Mon, 16 Sep 2024 22:47:27 GMT
Received: from nam11-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam11lp2171.outbound.protection.outlook.com [104.47.58.171])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 41nyfb7h1b-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 16 Sep 2024 22:47:27 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=peixb+5ST+CZAsp8KeeSIIs/UFG+AGCDGL8Lp0m9G9oDO2oEx+hJcjuxXJi1jJIynmpFTiv8MCxHbFOE5OAz+XhZbqSDs5Eqqe1OXpckfJNRIAEduY1P1Q7XAzc16UwypfjofPBrEiQiFq/Ajyb2kYqYsDm8QiqOxl2j1ZGdhwIGH31jyPClHUMMSvQzEusn5M11ggO8MGh0aRyuFBqLeELVabUbkaWzsg2Z7bUYwk6lKDXvxcc6qTrLmYz+BC2R7aX0ByBvW6lMJIrXoN7rnFIc/DNIyiSzZd9JDobN/90JlFykuN6jzryvOlwhjNSTZoNJVQZU9kdzVy4w1A4Sgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iSpQsKT4xAsOeIoKZM9wAySem2cA12bVeHXdXRj/1mY=;
 b=RYhzYQghtURXrjth4y1kjVAGXeERTwSXE0tloG++BOTfF4g2J89K+I/VxjpcR3/DIidga7idlxGVUb9m2P8VKV5S8GYqhEtdGmVtCMIAtLs9XMkMS6JPMKAGN5+6jXrG4cIebscHIhsYSFX2X3mE7VOLA6ipovn7anKGDuJJO1jbaSS6R90SboPOl0fnWESnvC4G/7x0fpEy3P301tJw52waSPMNL0TSJfFMGAviqtxsffJ+PBOgMRZ5gpY7Z55zHNhDawDO4CsROa5qbl3t34gVstg1m5iEXkr+3PeWko2LZi0COBK9ZWLAj/2X5RzruqUy5y8xXX6jQxKqa1/GWA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iSpQsKT4xAsOeIoKZM9wAySem2cA12bVeHXdXRj/1mY=;
 b=qizW09Uer9LPfMzINntvbrzLBTVVM/okitsCMJl0UXedtzXWiY5Me6GKMVXNk9VuelJAz19KfdClOrbyWJaC5T7WS5Xm9o14ISuFpOTUT85Bzi1XdyggXKr+Sas81IFQAFz/E8w4+k6B5cOwX/OQSJiqbJVMhRJfaaipni2Rxzk=
Received: from DS0PR10MB7224.namprd10.prod.outlook.com (2603:10b6:8:f5::14) by
 BN0PR10MB4918.namprd10.prod.outlook.com (2603:10b6:408:12e::9) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.7982.15; Mon, 16 Sep 2024 22:47:25 +0000
Received: from DS0PR10MB7224.namprd10.prod.outlook.com
 ([fe80::c57:383f:cfb2:47f8]) by DS0PR10MB7224.namprd10.prod.outlook.com
 ([fe80::c57:383f:cfb2:47f8%7]) with mapi id 15.20.7982.012; Mon, 16 Sep 2024
 22:47:25 +0000
Message-ID: <1127fad2-affe-4ec2-b305-aead67fe4d4c@oracle.com>
Date: Mon, 16 Sep 2024 15:47:23 -0700
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 03/24] i386/msr: Extract and improve MSR support detection
 code
To: Sergii Dmytruk <sergii.dmytruk@3mdeb.com>, grub-devel@gnu.org
References: <cover.1724676214.git.sergii.dmytruk@3mdeb.com>
 <1a672318b69bfd7f7ed5558441a453bcde63beb3.1724676214.git.sergii.dmytruk@3mdeb.com>
Content-Language: en-US
In-Reply-To: <1a672318b69bfd7f7ed5558441a453bcde63beb3.1724676214.git.sergii.dmytruk@3mdeb.com>
X-ClientProxiedBy: PH8PR15CA0022.namprd15.prod.outlook.com
 (2603:10b6:510:2d2::19) To DS0PR10MB7224.namprd10.prod.outlook.com
 (2603:10b6:8:f5::14)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR10MB7224:EE_|BN0PR10MB4918:EE_
X-MS-Office365-Filtering-Correlation-Id: 5bbc22fc-10d6-479e-fb4f-08dcd6a188da
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?blZqeXJpOFdPM2hDYUZqRHNIaDZVSVQ1VW0zNzB4NmtsVEt5b3hxL0gzT2Rk?=
 =?utf-8?B?MERMT3oxRjJwSS96c041Q1luOHVQQk1kdFJxdk5wN3RFcGs1Y1ZFd0ZSNEFV?=
 =?utf-8?B?ZVNiSHZtVXU3dXlWZ1A3RmxoMEpXeFNFaG51UXNDRTRiQW9xMm96VHgvdVVo?=
 =?utf-8?B?YkZoczVPaDZ4c0FNaEg5MHlxVkhxQmZHTFZSWXNXTGlENXJBNEI0RXFHUlBB?=
 =?utf-8?B?OGRVN2FXSEtmZnEwUGs5SHcySVhxeXBVTFlHNUNtbkpjTTFVSnlLc2wwbEpq?=
 =?utf-8?B?TEFVQjQra2Z3OHh6NXJ6dzlweENmajhINXdld1A2KzFNZ0J2d1BraVAvZ1R2?=
 =?utf-8?B?b3pTeVNJZ1k3ZjBHVXkzekxic1hDY2xpK0UzVlBkRXd3cDJyTE1FYmsyNFdj?=
 =?utf-8?B?K0RGS2JTZCsyNXlSMEVnUnk1M0hBSUVvVkpyOFlKTWo0MktUc2QxQ2dUSkt6?=
 =?utf-8?B?VEdhRGNEa1FGZjJySzMvV2Q4MERiZlpGcmZjV3RsTkd4bGFtSFBjSitnMnJP?=
 =?utf-8?B?YWxucFR0bkFvOFhsYzZpbHVITlZOZ0VQNk9mMk0ydHY0Njk0WEJDeXhxM09j?=
 =?utf-8?B?T01ZelZhK0xILy80T25xODQvZktGVGpTNGUvdW5KOFlOb1VTWlMzK2dCSE5W?=
 =?utf-8?B?MVhnZUpvYlYvV3dhTC9TSDh2SENTSFJTU2pMemJoZjBvOUJGSWJjTTIzbjNv?=
 =?utf-8?B?OXlrKzl4QUNiZW4rR1VsUVZlQUhlVGRvdnZINUluRFA1bTI5K3IyZjFuWTZG?=
 =?utf-8?B?L1RiY1hDbXZ2NVBVRHNxenpwbHpPUlFvOFE5VDJQOUxxWk04TUwveldwVWpQ?=
 =?utf-8?B?SnpsR0tsNVprZ3FHdUMwV3lwYnRkaUJKMC9VM1BucCtkTEo0UFBycDI5UHVu?=
 =?utf-8?B?SUpLSzVxUFJJM25aZENtMk8yVjhoNVVUTG9UMGxoamFwSUh3SHV1ZEJEVmt2?=
 =?utf-8?B?ZnRTWkZIbnc4bGwyTFhEbWRWNEJIeXM3TXE1bTFKQU5hcS96TEwybTZMeWVm?=
 =?utf-8?B?SmUwYjlBZmVOWWtqQzdFZlBoTXhwVldoWG1LWWFBelRYSkxlSHhwTmFNeDlo?=
 =?utf-8?B?bEJUM3VHV2grNGdDY3pNZkhTNHFha2dybkJQaC83QUV1VlZjTGhkV1FMNWRi?=
 =?utf-8?B?b1hMSjNHaG1zQmIyb2RweWxVV1BOeXdkV0tVUUVNU1psMG5TSFZjVVRReG5q?=
 =?utf-8?B?aXNqak01aTQ0NkM2M1k1Z1FJa1RIVmxpQ1hPKzlCNFNtVDd3Uis1ZGlsRStU?=
 =?utf-8?B?RlUxNlRZU2tpSURXc2pKV0JsVkFzV2JzU2ZpSk5SR1Y5NnVNczQvUTRJT3Vz?=
 =?utf-8?B?bThsU2QyMVlQL1RzWFNVbDhha0QxNm9rSUVOUzA2enlFRW5VYndSOEZFRkp0?=
 =?utf-8?B?UW5JSFNrekhGV0gwVXRET3ZacVpuMG4wZmZ2K1U0NVV3NWkrNzJTV1VvYXZI?=
 =?utf-8?B?WVFIUSswZ29JZnh6UTAvYW94MzMzR2dhWEZsczBDQ0p4R1dlcnBrdHpVTFIv?=
 =?utf-8?B?c0paMXJZL052ekJDTExjc1VEL3k1SVRudE4zOWNhVDdEcng3K0FHVjNieUVu?=
 =?utf-8?B?Z3VWeVJtYkV2MWlnem8rRk9OcHR4aURrZ3JsbnhQOVFYTDU3R01jTnpaaDZh?=
 =?utf-8?B?TVRaZm9id1NtVC9RQmZaOGp5ekkvc1FhbFNJYjRvZWpwOHRSUTRPZWhVVXZK?=
 =?utf-8?B?bFJ5c24yMzNBMXF6bFp2WlRyZ0hCUEpHMGhQbXZRTnFRUlpEaU5uem9PVkh3?=
 =?utf-8?B?NHhCSmhycUwrZ3haSHJCZVA5Zk9KOHBDcXVoemE1OWNkdWdiR1E4UzdCZU1j?=
 =?utf-8?B?S3l6dXVUNStEM2kramJXQT09?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR10MB7224.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eU5EbitmdDBKNE8wL3RCMjhTb29IMkc3VGUxN1VFZDllQ3h1SXdNRzVwV3dP?=
 =?utf-8?B?aTZteEsvWDk2dUg0cmtjRGxGNzN0QlU4RVhUckdLQ2JwbHFveDRoVGVaRFVR?=
 =?utf-8?B?SWY1V2xxd2pTcmpYT3I2VFJmem5ySWJTMWZqdmJkdVFBQXErNGYyVkZQNFhz?=
 =?utf-8?B?M0xkNWtZT0pGVU5sZ1ZpVEptLzYrTFV5aFpZRnN3UTN0WGVRQjUzQlNzYnNi?=
 =?utf-8?B?aXBvR2o2VGJJWi9sbHBlWDdIS2s1VWRucDJKQTNVNUNhenhWck1QWnFSUkdS?=
 =?utf-8?B?Mms5WGxUb0hOVnk3eitQMHZrek9tSGM4ZmFvVmFIMnNCbFU0T3o0dElzMk1i?=
 =?utf-8?B?K3NRM1l6OFdMV1pEbVA5UHBRUDRYb2I0UHVFN0JTa3VwUmx6a0pYZ1YxMHBM?=
 =?utf-8?B?TG1GWlF6UFZCM1M1VGg5QlhnQTRJUWdPWHZoQVAxL214Y2ordHJGVkFXWm85?=
 =?utf-8?B?eDVDTDJGdGJJc0xHTzVkTWhZSG9HVStPSXJnTTJNRXg4SmJwWjZ3dkd0aEZy?=
 =?utf-8?B?MGZEOUlJME44NENvMk5xbzVtRjd3TDZVenRSYnZBRzVTMlk5UERhd0ZaemZj?=
 =?utf-8?B?U1NMZkFMRjQ5NHoxR0Q0Q24vWFlQMXVHdlpXNmYrQngxcnB6VDEzQmxQaE9w?=
 =?utf-8?B?bjJ3dlJKeDBQb0Q3SUxzV2I3SUhDKzdPellxemxneTBVZm9mMW51elA1WWdG?=
 =?utf-8?B?SExMWXpBTFJGZDBOcXhpeGNwQUVZdUtra0JxeFhWdzlqaHpqcjBvNlVWK0JR?=
 =?utf-8?B?LzZHOWFjNk1SMWh5azhseDBwdkJDTzRKeEV6U1pxTk1yS2k0QndrN2E2QkRq?=
 =?utf-8?B?bTZqYm4xSFVocVFFVU85MGxLbFc2aFNjREhRREpyQ3lOVnMvdWIreTkzZ2ZG?=
 =?utf-8?B?UDBMdlJYQlRUeVg3MW8zL093cjZ6UVRPUU5TcnpsdU5PZXdyZUlHeW1iUFNi?=
 =?utf-8?B?WFkzS2pWaWRKVzlDemRRK2M2ZlNGOFdQeTRVdU1wb2ZKZUsrc0p2anpzdnBG?=
 =?utf-8?B?djg2OEo4bkxpTUZucEJQdW5tZWh4bWZEM1RYdFR6V3RqbVd2SWhwMTQwemZI?=
 =?utf-8?B?UGZ5V2RDanF2bENjMU1wNUFyUU9GeXphcVEwc2Q3RmZWekV3bFBQY2FXbktM?=
 =?utf-8?B?dWwvTTZWNkdQSS9RN3VQVmF5ejIraHJzQ0dRQktVekFRTVJLL2dieVlpRFNi?=
 =?utf-8?B?Z1Jpb09OUERJZTV6dFVyZitPOXRzOGo0UGlwQm4vbWRmbDNJNWZacmtQMVVC?=
 =?utf-8?B?VHIrWUFKNFBIZjEwSk9kZ1hCZnBjWHlxRkNwZmNReHVJaDRSS1lhVzNSSVJB?=
 =?utf-8?B?U0NqQWhnK2ZUOE1qYnZwVHJQNE1udjhnQjhsK1VhYk0rTTdDZDliOCtCNmtJ?=
 =?utf-8?B?bHZKM253andvZWJwdTJuanN2M0xnLzhrV1NxVFhxNEh1RXZHTFl0Smgwakt2?=
 =?utf-8?B?WlYycTByTTRtUUdmTGxoU3pNTUZKMlluS3NHL0ZLVDV0RHg1OXBqZmVPbmRY?=
 =?utf-8?B?aGNjeFVveUFLVHFHQ1RVcGk0b3V0am9Fc2NaT293YUhEZ2FxN2p4aE9DZitH?=
 =?utf-8?B?OXFSdW94NHFVK1QrZi9JeDdXY0Z2Y3BoQ0h3TEVNTzQyWUV2dTVLbGdmL2xB?=
 =?utf-8?B?bGxKODZxV3hSaCt6U1IyY3ErcUZGdEdFcFRPc2lqMlZsL0FTd29MZDU4Yklx?=
 =?utf-8?B?cGVyL1VJeXBPY0d6bzcxdjRLQ0ZqcVRBQUVvUjJ0bS9ubkkzVGhxOEVsNXlx?=
 =?utf-8?B?ZFBKbUZoMmtJYjVhMklIVVk3QVZzdklEZGplUnBlcWd5c2U5dys5YzJUQkRl?=
 =?utf-8?B?UFJOYlJYaGJwbGM3RFZkQkpzNVF4TWxCNWZHMDNhMUFvcTUyUE1XNUZKWFAx?=
 =?utf-8?B?Y3p0S1pSL1V0TUdPOTdXM0dQbmFGenR1bWtrTG9td2Z5QjZCZmIrSGJmcnBI?=
 =?utf-8?B?a25uazVZQUlYaXdmay9sSkxYVisrM016Yi9pREJYV1djaFRkeG5EdmhNdm5W?=
 =?utf-8?B?NldubkcvTVZVTUE5bVR3eWkzMUFQVm5GNnp3N2NYVXlyUmJxbjBGTXhZakpy?=
 =?utf-8?B?TkJVcFJralRySnFtQUdLZXkveHRVWEFrblp4OXZMSWJrZzBGR3V1OHdxYkF3?=
 =?utf-8?B?VTJjZTFlQmxMV2k4a0dkaG16ZzY1MDNBNGlZUlRSTkpRNG5BS2VNMWh0V1Zi?=
 =?utf-8?B?TlE9PQ==?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: FS+BOsxQM7+MfaO5BAfF2h1DlMqlFWdPCd8MQ4l8uC1CzpQZb0fTd/w+iPKA1ergPf6D0mQWGdw7Ta8lHrsu8GOg9+qhJP5LKUbSIhw8CnF/MwU9PrTBrWGdetAfhE1pxG56jeawS43KaZg0BwQ3ci28lc9jgYRxk8BQSzOpXYvlrG4NHvf0bOh7cHqFozPG/UObSjKC5wEQFy5jsHFoU3I9Vr/LcwmHL6Tdh/qhRXeboZp4qY6JacYrqfwupVvfBMQA/6jL1Yv4a5nxqIbgcAvggJsoUUpVHAyfc0/W3Ju9e1GPtfuuVv3IRn5Z54YTIdkmnl0qSDfsHu9ll7Ag1FkH118VwGzJCXsFLOHyFmwMBhsXbPjpQDwsrV1QHbiCWlOAaPhPsDRm49+wjVyMM5Sag4TR05p1KnTsJGZYb46ntv0LiTAh/xJqT4qk2uCrA6iroYz4aCFQ8QXaxC+bQQauhdnyb2SBcqPZ/QKvAoIq7ifLRjrj7Z9sR7fj4J7XcatmtHWtkSvfnNlpjZQTurfga4pgAOqnhJtl4Uij8TTjVMSqCCWapQxGw6oypTlywbSvf/gu/keAYjBRkZ/pS8kyVRlUZNHg0ArMup93iJo=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5bbc22fc-10d6-479e-fb4f-08dcd6a188da
X-MS-Exchange-CrossTenant-AuthSource: DS0PR10MB7224.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Sep 2024 22:47:25.5539 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +bOOOxhL9wJu6nPj4Tdh/YDzBU30GeGhwMySg8kjhLa1w+XJTF9I8bOv4jHF0msDzEMsieJacuMjCJU/hS6HiOtQCualrvUcoLVxD03wvu4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN0PR10MB4918
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1039,Hydra:6.0.680,FMLib:17.12.60.29
 definitions=2024-09-16_15,2024-09-16_01,2024-09-02_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxlogscore=999
 malwarescore=0 suspectscore=0 mlxscore=0 phishscore=0 bulkscore=0
 spamscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2408220000 definitions=main-2409160155
X-Proofpoint-GUID: 4MDbToSdDvfOO9R8KMde6IWJ0EE71HHS
X-Proofpoint-ORIG-GUID: 4MDbToSdDvfOO9R8KMde6IWJ0EE71HHS
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=ross.philipson@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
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

T24gOC8yNi8yNCA1OjQ0IEFNLCBTZXJnaWkgRG15dHJ1ayB3cm90ZToKPiBGcm9tOiBEYW5pZWwg
S2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgo+IAo+IEN1cnJlbnRseSByZG1zciBhbmQg
d3Jtc3IgY29tbWFuZHMgaGF2ZSBvd24gTVNSIHN1cHBvcnQgZGV0ZWN0aW9uIGNvZGUuCj4gVGhp
cyBjb2RlIGlzIHRoZSBzYW1lLiBTbywgaXQgaXMgZHVwbGljYXRlZC4gQWRkaXRpb25hbGx5LCB0
aGlzIGNvZGUKPiBjYW5ub3QgYmUgcmV1c2VkIGJ5IG90aGVycy4gSGVuY2UsIGV4dHJhY3QgdGhp
cyBjb2RlIHRvIGEgZnVuY3Rpb24gYW5kCj4gbWFrZSBpdCBwdWJsaWMuIEJ5IHRoZSB3YXksIGlt
cHJvdmUgYSBjb2RlIGEgYml0Lgo+IAo+IEFkZGl0aW9uYWxseSwgdXNlIEdSVUJfRVJSX0JBRF9E
RVZJQ0UgaW5zdGVhZCBvZiBHUlVCX0VSUl9CVUcgdG8gc2lnbmFsCj4gYW4gZXJyb3IgYmVjYXVz
ZSBlcnJvcnMgZW5jb3VudGVyZWQgYnkgdGhpcyBuZXcgcm91dGluZSBhcmUgbm90IGJ1Z3MuCgpT
YW1lIGhlcmUgLSB5b3Ugc2hvdWxkIGFkZCBhbiBTb0IgbGluZSBmb3IgeW91cnNlbGYuIFRoaXMg
YXBwbGllcyB0byAKc29tZSBvZiB0aGUgb3RoZXIgc3VibWl0dGVkIHBhdGNoZXMgYWxzby4KClJv
c3MKCj4gCj4gU2lnbmVkLW9mZi1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xl
LmNvbT4KPiAtLS0KPiAgIGdydWItY29yZS9jb21tYW5kcy9pMzg2L3JkbXNyLmMgfCAyMSArKysr
Ky0tLS0tLS0tLS0tLS0tLS0KPiAgIGdydWItY29yZS9jb21tYW5kcy9pMzg2L3dybXNyLmMgfCAy
MSArKysrKy0tLS0tLS0tLS0tLS0tLS0KPiAgIGluY2x1ZGUvZ3J1Yi9pMzg2L21zci5oICAgICAg
ICAgfCAyOSArKysrKysrKysrKysrKysrKysrKysrKysrKysrKwo+ICAgMyBmaWxlcyBjaGFuZ2Vk
LCAzOSBpbnNlcnRpb25zKCspLCAzMiBkZWxldGlvbnMoLSkKPiAKPiBkaWZmIC0tZ2l0IGEvZ3J1
Yi1jb3JlL2NvbW1hbmRzL2kzODYvcmRtc3IuYyBiL2dydWItY29yZS9jb21tYW5kcy9pMzg2L3Jk
bXNyLmMKPiBpbmRleCA4OWVjZTc2NTcuLjJlNDJmNjE5NyAxMDA2NDQKPiAtLS0gYS9ncnViLWNv
cmUvY29tbWFuZHMvaTM4Ni9yZG1zci5jCj4gKysrIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2kzODYv
cmRtc3IuYwo+IEBAIC00MiwyNyArNDIsMTYgQEAgc3RhdGljIGNvbnN0IHN0cnVjdCBncnViX2Fy
Z19vcHRpb24gb3B0aW9uc1tdID0KPiAgIHN0YXRpYyBncnViX2Vycl90Cj4gICBncnViX2NtZF9t
c3JfcmVhZCAoZ3J1Yl9leHRjbWRfY29udGV4dF90IGN0eHQsIGludCBhcmdjLCBjaGFyICoqYXJn
dikKPiAgIHsKPiAtICBncnViX3VpbnQzMl90IG1hbnVmYWN0dXJlclszXSwgbWF4X2NwdWlkLCBh
LCBiLCBjLCBmZWF0dXJlcywgYWRkcjsKPiArICBncnViX2Vycl90IGVycjsKPiArICBncnViX3Vp
bnQzMl90IGFkZHI7Cj4gICAgIGdydWJfdWludDY0X3QgdmFsdWU7Cj4gICAgIGNvbnN0IGNoYXIg
KnB0cjsKPiAgICAgY2hhciBidWZbc2l6ZW9mKCIxMTIyMzM0NDU1NjY3Nzg4IildOwo+ICAgCj4g
LSAgLyoKPiAtICAgKiBUaGUgQ1BVSUQgaW5zdHJ1Y3Rpb24gc2hvdWxkIGJlIHVzZWQgdG8gZGV0
ZXJtaW5lIHdoZXRoZXIgTVNScwo+IC0gICAqIGFyZSBzdXBwb3J0ZWQuIChDUFVJRC4wMUg6RURY
WzVdID0gMSkKPiAtICAgKi8KPiAtICBpZiAoISBncnViX2NwdV9pc19jcHVpZF9zdXBwb3J0ZWQg
KCkpCj4gLSAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQlVHLCBOXygidW5zdXBwb3J0
ZWQgaW5zdHJ1Y3Rpb24iKSk7Cj4gKyAgZXJyID0gZ3J1Yl9jcHVfaXNfbXNyX3N1cHBvcnRlZCAo
KTsKPiAgIAo+IC0gIGdydWJfY3B1aWQgKDAsIG1heF9jcHVpZCwgbWFudWZhY3R1cmVyWzBdLCBt
YW51ZmFjdHVyZXJbMl0sIG1hbnVmYWN0dXJlclsxXSk7Cj4gLQo+IC0gIGlmIChtYXhfY3B1aWQg
PCAxKQo+IC0gICAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JVRywgTl8oInVuc3VwcG9y
dGVkIGluc3RydWN0aW9uIikpOwo+IC0KPiAtICBncnViX2NwdWlkICgxLCBhLCBiLCBjLCBmZWF0
dXJlcyk7Cj4gLQo+IC0gIGlmICghKGZlYXR1cmVzICYgKDEgPDwgNSkpKQo+IC0gICAgcmV0dXJu
IGdydWJfZXJyb3IgKEdSVUJfRVJSX0JVRywgTl8oInVuc3VwcG9ydGVkIGluc3RydWN0aW9uIikp
Owo+ICsgIGlmIChlcnIgIT0gR1JVQl9FUlJfTk9ORSkKPiArICAgIHJldHVybiBncnViX2Vycm9y
IChlcnIsIE5fKCJSRE1TUiBpcyB1bnN1cHBvcnRlZCIpKTsKPiAgIAo+ICAgICBpZiAoYXJnYyAh
PSAxKQo+ICAgICAgIHJldHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9CQURfQVJHVU1FTlQsIE5f
KCJvbmUgYXJndW1lbnQgZXhwZWN0ZWQiKSk7Cj4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9jb21t
YW5kcy9pMzg2L3dybXNyLmMgYi9ncnViLWNvcmUvY29tbWFuZHMvaTM4Ni93cm1zci5jCj4gaW5k
ZXggY2Y2YmY2YzhmLi43ZmJlZGFlZDkgMTAwNjQ0Cj4gLS0tIGEvZ3J1Yi1jb3JlL2NvbW1hbmRz
L2kzODYvd3Jtc3IuYwo+ICsrKyBiL2dydWItY29yZS9jb21tYW5kcy9pMzg2L3dybXNyLmMKPiBA
QCAtMzYsMjYgKzM2LDE1IEBAIHN0YXRpYyBncnViX2NvbW1hbmRfdCBjbWRfd3JpdGU7Cj4gICBz
dGF0aWMgZ3J1Yl9lcnJfdAo+ICAgZ3J1Yl9jbWRfbXNyX3dyaXRlIChncnViX2NvbW1hbmRfdCBj
bWQgX19hdHRyaWJ1dGVfXyAoKHVudXNlZCkpLCBpbnQgYXJnYywgY2hhciAqKmFyZ3YpCj4gICB7
Cj4gLSAgZ3J1Yl91aW50MzJfdCBtYW51ZmFjdHVyZXJbM10sIG1heF9jcHVpZCwgYSwgYiwgYywg
ZmVhdHVyZXMsIGFkZHI7Cj4gKyAgZ3J1Yl9lcnJfdCBlcnI7Cj4gKyAgZ3J1Yl91aW50MzJfdCBh
ZGRyOwo+ICAgICBncnViX3VpbnQ2NF90IHZhbHVlOwo+ICAgICBjb25zdCBjaGFyICpwdHI7Cj4g
ICAKPiAtICAvKgo+IC0gICAqIFRoZSBDUFVJRCBpbnN0cnVjdGlvbiBzaG91bGQgYmUgdXNlZCB0
byBkZXRlcm1pbmUgd2hldGhlciBNU1JzCj4gLSAgICogYXJlIHN1cHBvcnRlZC4gKENQVUlELjAx
SDpFRFhbNV0gPSAxKQo+IC0gICAqLwo+IC0gIGlmICghZ3J1Yl9jcHVfaXNfY3B1aWRfc3VwcG9y
dGVkICgpKQo+IC0gICAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JVRywgTl8oInVuc3Vw
cG9ydGVkIGluc3RydWN0aW9uIikpOwo+ICsgIGVyciA9IGdydWJfY3B1X2lzX21zcl9zdXBwb3J0
ZWQgKCk7Cj4gICAKPiAtICBncnViX2NwdWlkICgwLCBtYXhfY3B1aWQsIG1hbnVmYWN0dXJlclsw
XSwgbWFudWZhY3R1cmVyWzJdLCBtYW51ZmFjdHVyZXJbMV0pOwo+IC0KPiAtICBpZiAobWF4X2Nw
dWlkIDwgMSkKPiAtICAgIHJldHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9CVUcsIE5fKCJ1bnN1
cHBvcnRlZCBpbnN0cnVjdGlvbiIpKTsKPiAtCj4gLSAgZ3J1Yl9jcHVpZCAoMSwgYSwgYiwgYywg
ZmVhdHVyZXMpOwo+IC0KPiAtICBpZiAoIShmZWF0dXJlcyAmICgxIDw8IDUpKSkKPiAtICAgIHJl
dHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9CVUcsIE5fKCJ1bnN1cHBvcnRlZCBpbnN0cnVjdGlv
biIpKTsKPiArICBpZiAoZXJyICE9IEdSVUJfRVJSX05PTkUpCj4gKyAgICByZXR1cm4gZ3J1Yl9l
cnJvciAoZXJyLCBOXygiV1JNU1IgaXMgdW5zdXBwb3J0ZWQiKSk7Cj4gICAKPiAgICAgaWYgKGFy
Z2MgIT0gMikKPiAgICAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFEX0FSR1VNRU5U
LCBOXygidHdvIGFyZ3VtZW50cyBleHBlY3RlZCIpKTsKPiBkaWZmIC0tZ2l0IGEvaW5jbHVkZS9n
cnViL2kzODYvbXNyLmggYi9pbmNsdWRlL2dydWIvaTM4Ni9tc3IuaAo+IGluZGV4IDRmYmExYjhl
MC4uMWU4MzhjMDIyIDEwMDY0NAo+IC0tLSBhL2luY2x1ZGUvZ3J1Yi9pMzg2L21zci5oCj4gKysr
IGIvaW5jbHVkZS9ncnViL2kzODYvbXNyLmgKPiBAQCAtMTksNiArMTksMzUgQEAKPiAgICNpZm5k
ZWYgR1JVQl9JMzg2X01TUl9ICj4gICAjZGVmaW5lIEdSVUJfSTM4Nl9NU1JfSCAxCj4gICAKPiAr
I2luY2x1ZGUgPGdydWIvZXJyLmg+Cj4gKyNpbmNsdWRlIDxncnViL2kzODYvY3B1aWQuaD4KPiAr
I2luY2x1ZGUgPGdydWIvdHlwZXMuaD4KPiArCj4gK3N0YXRpYyBpbmxpbmUgZ3J1Yl9lcnJfdAo+
ICtncnViX2NwdV9pc19tc3Jfc3VwcG9ydGVkICh2b2lkKQo+ICt7Cj4gKyAgZ3J1Yl91aW50MzJf
dCBlYXgsIGVieCwgZWN4LCBlZHg7Cj4gKwo+ICsgIC8qCj4gKyAgICogVGhlIENQVUlEIGluc3Ry
dWN0aW9uIHNob3VsZCBiZSB1c2VkIHRvIGRldGVybWluZSB3aGV0aGVyIE1TUnMKPiArICAgKiBh
cmUgc3VwcG9ydGVkLCBDUFVJRC4wMUg6RURYWzVdID0gMS4KPiArICAgKi8KPiArICBpZiAoIWdy
dWJfY3B1X2lzX2NwdWlkX3N1cHBvcnRlZCAoKSkKPiArICAgIHJldHVybiBHUlVCX0VSUl9CQURf
REVWSUNFOwo+ICsKPiArICBncnViX2NwdWlkICgwLCBlYXgsIGVieCwgZWN4LCBlZHgpOwo+ICsK
PiArICBpZiAoZWF4IDwgMSkKPiArICAgIHJldHVybiBHUlVCX0VSUl9CQURfREVWSUNFOwo+ICsK
PiArICBncnViX2NwdWlkICgxLCBlYXgsIGVieCwgZWN4LCBlZHgpOwo+ICsKPiArICBpZiAoIShl
ZHggJiAoMSA8PCA1KSkpCj4gKyAgICByZXR1cm4gR1JVQl9FUlJfQkFEX0RFVklDRTsKPiArCj4g
KyAgcmV0dXJuIEdSVUJfRVJSX05PTkU7Cj4gK30KPiArCj4gICAvKgo+ICAgICogVE9ETzogQWRk
IGEgZ2VuZXJhbCBwcm90ZWN0aW9uIGV4Y2VwdGlvbiBoYW5kbGVyLgo+ICAgICogICAgICAgQWNj
ZXNzaW5nIGEgcmVzZXJ2ZWQgb3IgdW5pbXBsZW1lbnRlZCBNU1IgYWRkcmVzcyByZXN1bHRzIGlu
IGEgR1AjLgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3Rz
LmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
