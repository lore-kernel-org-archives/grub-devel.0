Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BA4FCCF9C72
	for <grub-devel@archiver.kernel.org>; Mon, 23 Sep 2024 16:57:16 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ssmMp-0004Kb-MJ; Mon, 23 Sep 2024 12:56:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.philipson@oracle.com>)
 id 1ssmMa-0004DP-ES
 for grub-devel@gnu.org; Mon, 23 Sep 2024 12:56:43 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.philipson@oracle.com>)
 id 1ssmMX-0004Cm-DB
 for grub-devel@gnu.org; Mon, 23 Sep 2024 12:56:39 -0400
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 48NFtbCk013131;
 Mon, 23 Sep 2024 16:56:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 message-id:date:subject:to:cc:references:from:in-reply-to
 :content-type:content-transfer-encoding:mime-version; s=
 corp-2023-11-20; bh=o4wW+6HX1b46Ds17elVWxzRdcpw0gtIzJlC/q2+fSPE=; b=
 A2v8nCrFwxDz3w5bvsC8iLKOZs5OE7LyzsrKmLosYTmjkm5ImhZ+4S3z2QFdybQU
 dZY4f9zfKHP0ZdWx2kz4P2Fx/bgdND3+1vNc3z5G2M5dHQ1/WWlZFw2G3qdSSe4B
 sKHW8SN4KlUMzVOfzSaqZAQhXkS8OakozyU/l2XI20YaHVz0g3yZTtf5zqBeoW3N
 ArN6OL/++wclJJ9n7Y/ZioeA/228+C/WxhaTlk89waxoucBgwnOOa0erDjgLL85c
 VUTCqE6FXx4eM6HldWoMxeL/xyWe8XqKUOBLGkLJzY5/teu3PxP1s6v7tdItKxVs
 23ReVll5xl+ulGkYlPNPrQ==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 41sp1ad8bj-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 23 Sep 2024 16:56:29 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 48NFXnmE004790; Mon, 23 Sep 2024 16:56:27 GMT
Received: from nam10-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam10lp2100.outbound.protection.outlook.com [104.47.58.100])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 41smk82t66-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 23 Sep 2024 16:56:27 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YPRiUFrucz7JAb99tVvc8mdpxmFLkonbiUf8cHQ0jCMDtfvE8Muo496pO4nD/y+qqtBcpLYkXtuA3TXgH6cetJFWNirNqAbhgdkZHkzDpzQIar4eeDuR6remxpLCE28i5lp+xDaT7/XPHPGBCzGEYMbCP9Es8CiUSznvaq9K0m8ajh8Hr/Qlc129yfMDI/pATZH81N1/4chKNK5bJgKrIaAeJqSfWvD31H54oNyC7qIAsDBpOUsOFTwl/UfxrTrkUzKcGgD6jKj9LQcF2syBHbuXy3GK3BAxH5C+ke64dztOA0Ggbw2DdCN0ZMPz5b8h2MC9VnsboZ6zSMgJCdSY7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=o4wW+6HX1b46Ds17elVWxzRdcpw0gtIzJlC/q2+fSPE=;
 b=Gpmy4KhxG9EAptopB8Roze766cSbSIi/j3jzPmCtiETbjlESxm3+yTpnWrmAGYA3zG0BQTXftADBk4rO0/CmhQc/6EJuqA196eYa9x98KkE38nK2S+zG+2vaoibSyGT+JI7c3dWAR2u434XaIP/xJYUlqUDqXPlc/tw9LmhAKeYikFCPBz2cMJj0TA+EklxTmBFrVN6lQh/I6nGzEPjnUE/UU9WcPm9hAa5U0AX6dpJg+DI/JUXV+RX3CU72JqfSjxRHGWLQYB76cIxv9V8j16UpQPrMax0wcFFNmblUmYHv1cK07scOcWUK1sM1aOJ+mayA9dgw6+woO3FvfoisWg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=o4wW+6HX1b46Ds17elVWxzRdcpw0gtIzJlC/q2+fSPE=;
 b=YztPrzPWRkleonJDpFKUXII3u7l7/H3wzb27agf1YDYaRS3NNA+ujfbaCNZQJxHxVXwrGLS7dVuTdRHiAbbXsWC6e1lunqES3uxaQRNCFYZTvViS2X+anSpHYhv8x7AZO0TmjRL7sWkhLITBBISSjm71dpYoqgOX5443k1LXx1U=
Received: from DS0PR10MB7224.namprd10.prod.outlook.com (2603:10b6:8:f5::14) by
 BN0PR10MB5032.namprd10.prod.outlook.com (2603:10b6:408:122::5) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.8005.13; Mon, 23 Sep 2024 16:56:25 +0000
Received: from DS0PR10MB7224.namprd10.prod.outlook.com
 ([fe80::c57:383f:cfb2:47f8]) by DS0PR10MB7224.namprd10.prod.outlook.com
 ([fe80::c57:383f:cfb2:47f8%7]) with mapi id 15.20.7982.012; Mon, 23 Sep 2024
 16:56:25 +0000
Message-ID: <7cd8078c-0831-47b6-86ac-3750935cdd3a@oracle.com>
Date: Mon, 23 Sep 2024 09:56:22 -0700
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 4/8] i386/memory: Rename PAGE_SHIFT to GRUB_PAGE_SHIFT
To: Sergii Dmytruk <sergii.dmytruk@3mdeb.com>, grub-devel@gnu.org
References: <cover.1727025231.git.sergii.dmytruk@3mdeb.com>
 <78cc3254d149128d74473ee6cf8c536329f36a49.1727025231.git.sergii.dmytruk@3mdeb.com>
Content-Language: en-US
In-Reply-To: <78cc3254d149128d74473ee6cf8c536329f36a49.1727025231.git.sergii.dmytruk@3mdeb.com>
X-ClientProxiedBy: BY5PR04CA0018.namprd04.prod.outlook.com
 (2603:10b6:a03:1d0::28) To DS0PR10MB7224.namprd10.prod.outlook.com
 (2603:10b6:8:f5::14)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR10MB7224:EE_|BN0PR10MB5032:EE_
X-MS-Office365-Filtering-Correlation-Id: b31e362d-e9e0-490b-975d-08dcdbf0a901
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|376014;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?WHQ5OVJ0YUpQZ1Z5bExjeXU3dUY2ak9mL1NyWklzS0ZDR2xKMXRpODdWSUcr?=
 =?utf-8?B?SCtwV0o0QnNSWE5peEIzNXRmNHowQjFPa2UxVW9pN2pwTzNDTFVKWkYzcWI1?=
 =?utf-8?B?RXhnbkh0WWtPNVRWTC96dklBTlJuSzFCb2tVc2RxQkpDVUZMTEk0MS9lcVk3?=
 =?utf-8?B?U0ZjL0k4cWVJR2NNVTdnZFpVbTdhK1BvWGd0NWQ3NnMwZDVMVU55clhDU3lR?=
 =?utf-8?B?cjFuWmRiSEpNdDFDekVOQnlYZWZQVlc0Vk9wZ0NXZGtpSkxoTWdEeDFPOEZ0?=
 =?utf-8?B?dUV2TXEveU0xRkRlMjdTUnNzTmFVazk0clhaTUNXaEU1M1RNellUMy9iaEgx?=
 =?utf-8?B?TFFha3lESldFb0xDM0dFODd2eTczRFd2UnNmK3crQW45WWVtbHNTdEs0RXh5?=
 =?utf-8?B?WUluclR0cGZTcWlYb2lBTDJtdi9YMjRxU3ZJOHlKYW1SOEF3dEp0QVdDRUR0?=
 =?utf-8?B?NzlDRU1WQm9xNjRHRnpzY3QzbHdnU2dQT2xFcElPcXVmanlWSklxV29SMDNZ?=
 =?utf-8?B?cHVrS2xaUEk4OVpmSDJpeFdZYkl2OUxuanlPQ3RUU0lZb3F1NTlpcVlzRnd2?=
 =?utf-8?B?MUFLaGRvQVk1ZDdJUEtBT1JPUVFpdVM5bTBZdmltMXcrc1l5VFc4NjRtdDBV?=
 =?utf-8?B?K3FTWWgvZHhEdC9MS3ZHMi90WnM0WHJoNDFvaHF2NkZiMS8xMTNERWo5Mm9q?=
 =?utf-8?B?bVFPdG1makZCcWlqOXZ2bzVLbGw2ZFdkbldwQmVoQng3T0Y5MmVRZ01yKzdu?=
 =?utf-8?B?Yml3V01CcVdneThIVVFXQlFYVXRLL2hjdDdwYXJ1K3hpSnAxWEJLN2xvRDZl?=
 =?utf-8?B?cE5Pb1ljSzdOOGd5VE5IMlNRU2RKMVFhY2krbjEwYjNoL0J2aXBVbW5CWW8x?=
 =?utf-8?B?VFlUeDJWcTArNHM3SFRiNFVnUWFmSFRRcjJyYlN5NHhwa1p3cHNvemkxZ1NM?=
 =?utf-8?B?Q2w5V28vcTVMYmUwMTFlRUJxd2lmR1haMjdiZ1NkNnJxOHk1dTNhckcrODVJ?=
 =?utf-8?B?ZDN2NXF2UUV6UmVDVVZvcWszcnhUc0l6OHNHbXFTSFhsQ0pLNHpZQzljRTNV?=
 =?utf-8?B?VlVFclBDMENPR2p3YU4vc3FrVGlnT29uRGlYZnd6elpleFlod0hoU1FQTTJH?=
 =?utf-8?B?UUJMSWdwTXZMalNqeWszb2RPTFExRUVjWitrVGUwcDhsNHhnSERsTTJJelYr?=
 =?utf-8?B?ZzJseENVMEpNbkMxb20ySEtwS0ZOUG1abFJVTU5JTlBXNkRSV1BVa0MrdWs3?=
 =?utf-8?B?bnc2VWh0T0pLSHVWakU3N0JjK1RoZnE2RTVqMitYWExPbHJNVmxERm1pZVhQ?=
 =?utf-8?B?dksxbnd0MHZsSEN4Zy81WS9QMTkvemZsVkJBWWxTdTdQdDlvL3F0RGRvbjgr?=
 =?utf-8?B?YUNxbzR2WjI5N1cyTmpFYUovNUphaEZ1b2hFL3EyaW4vOHFwdjhCVE10TVdl?=
 =?utf-8?B?MmV6T0VTa0dGaWtXdjBrMDJ4MDFHN0d5QWdWNTVrMUc0dUVoNklOdUxEeFF2?=
 =?utf-8?B?UnBKSHUyOVYrOVFZaTRJb0hpdjhzaURXalJsQ0gza2RoUHpSY2FLNXZQbDc3?=
 =?utf-8?B?dXhxazZJMXZ3cWVFRlIxQ1ZhKzdGMnFkeTRhNEgvQng3K2RmMnkxZGxqRkhF?=
 =?utf-8?B?Yzk5UzFOcU5LNDZ3NEpYUUJPVTc1VVhEVW5CMlZkdkgvTG9QcldMeWFSRk5r?=
 =?utf-8?B?QTluU21GV29qaXN1L3lwZmVNaCtoYUcyY2xUT1VJTDlrRDVuazRYYTNnPT0=?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR10MB7224.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NDZMeEdSb1FEUmpZaHV0MjJyWk4waU1PWnhHcTdZbXd4VlA2OFFoSGNwWUNz?=
 =?utf-8?B?ejVMUWJFcklGVVAxamJjQ3liUVdjL1NoblRwOGUzWlZ2OEVIUmhtNTYwdkRH?=
 =?utf-8?B?RVJVR0d0a0pwcjFmYUh2a3NuV0E2YXVoNUxra1lTQzRhUFBYdXhDOFlEakc3?=
 =?utf-8?B?bC9VdVNZWE9UN1hsZG9oMlRWTkZ5NGYrMjFHM2RPREdYd3BwRjE1RGV3cTJw?=
 =?utf-8?B?VUVwWXRtUkdzTXF6NmhKZXhTK1VGT3dmQkZGMHJmWEdKVE5YYTV1TG1ZeXhO?=
 =?utf-8?B?SnE1Zi9PbUp3WjFULzFpeTF2b2hLZThnejAva0ViU1l1ZEZmSWpmakVubys3?=
 =?utf-8?B?UjIyeGtmNzRzaGd2MldEbFRKS0pOQW5wMWJZSnY5RkYvRTl6bzhCZk8wcWpS?=
 =?utf-8?B?MTJRdUxrVFZXZTFkb3VCWFJtNnF1K1VQOHVYZndlbkVybWQxWFNEWjNVbkIz?=
 =?utf-8?B?T05VeW1HNWNuOWRLb0l2OFhFbjIraTJ1YytYbmJkQThoTXFxUlA2VEFROTlO?=
 =?utf-8?B?WVZ3Q3M0UHhvZG9NZEFXM2FOTkRIc0QrOElyOTNRanJLaFF2Y3ZEWDNLV1pr?=
 =?utf-8?B?WGU5UzdHaGg4NHZUekV2R0owT2ZBY3J4R0ZmRkY1Um90UVZjSThSVkNwUUtQ?=
 =?utf-8?B?eXJEUUxwSk1CYk5kN29uQ0NjTU9GT3dFMjAyU1BmMXBhUng0Ykt0R2c4YzBC?=
 =?utf-8?B?SklveHduUGJIWWRxUFg2dFc1S3hmalNLZjJ0YXg4RXprUGFlWUcvY0FrU3lT?=
 =?utf-8?B?S0ZzVEN5Ni96bUd1bU5TWUg5Y3JWN2M3ZG1NeTk0OG55K2NJWkNwaVJJdW45?=
 =?utf-8?B?SVZDS1NkT3RHSnR3TkpPQlJkV25HSTh1c3VaU1NUdWFEZjNRUGdPZWorZ2xF?=
 =?utf-8?B?SjZObThDMGlHVmNVMDJyQUUxb3VpcFRVcHJsZEl5L1JIVE1YVHhmUmdCRVRm?=
 =?utf-8?B?ZnhRdEE3M0diYnhHNjlURXJNdGJTUVRlRi9ORldtcW5ibVpNaHNZK1JIb0xK?=
 =?utf-8?B?MXBuMDRXUmhBY3EzcXpFOFhscVZieWpQK0JKeTNWS01YV2JET0N2STlSdDQ1?=
 =?utf-8?B?OUE2K25oaXBUMUEyZTVMcDZMdCt0NDc4ekhnQ3pldFFJYjBOTTVoZCt2Mlgv?=
 =?utf-8?B?QkJSSE04QkdEeE0yd2ZFbzVYNlB0TnJiWDZvOHorVVRYQS9iSCtvald2Nzdx?=
 =?utf-8?B?VEtwd3YwM0sxcHg3ZDdURkU1UEJYRnNyT1BIWmFKKzIyWWJMZWRvU0JRd00w?=
 =?utf-8?B?cVlMOVFac1RZRjJ6SUVFdCtGZTNtZXdMTkZid01JTkFHeHFZT1BLa1ZqVlJG?=
 =?utf-8?B?TWhyRldRaVBjN1QyYUFDbjJzT1VnR1VxRDh2MThnV0NCbFd1M0tSNDdqbVJn?=
 =?utf-8?B?RXRub1Zma3N1c3FCdHpRb2ExUlppQlZmclZ4ZURQZW55U3pqYUhiZzA1bmx0?=
 =?utf-8?B?blNXSHppeUx2ejgyUkwvZ2htSlJXSDFiR0krSHpvT2Z5SitIL2VmM3FxbE5p?=
 =?utf-8?B?bFo4dFhSVWRUc3J0UU5EN0o5M0J0QmtYZ2JtWnRIa2RJckdleDJVcmU0anYw?=
 =?utf-8?B?S09SMERqOGlyM3hIN294L0VtT1psa2ZtaWU0T0g0c0N6S1U2N3JjWG5pbFd0?=
 =?utf-8?B?SEpEei9jVStwRy9Fc3NGVmJxVjkydUlQSStOc1Z0c1lxZUlYU3k5Zm14YlJV?=
 =?utf-8?B?RFRSQmhJNDVINEFRdzNUVVhxL3ppQkd2MUJxUmNvWlZuQ1cvWG85ckZHdUJm?=
 =?utf-8?B?UENpb0FmbGxpQ0lLVVB6czdzbFNHdWMxeU5wdTdYTldvUkxoaGlLUS9PT1I0?=
 =?utf-8?B?ZzE4Z0J6bEd4dVdCaWkwaUVROTVYYlVlNGRCRDN5UnJpY0ttTlNaUlpGRy9O?=
 =?utf-8?B?L0JPRVZjbGlHTmlzK1ZRNExTRm1VcjRWQU1Rb0IxZHdidXdDM1dMeW0zQ1Fl?=
 =?utf-8?B?cVh1Q3phb0Q1bFUxSFFvRDJaZWUrSzFoQjNCcEdDMTJ2ZUNkTkRUTlQ4RlNz?=
 =?utf-8?B?dXVQdC9BaFJiS1JEZGt2enNmOUVJeTlqalRrVXlBdTdCRkY5eGU1TWsxNXQ3?=
 =?utf-8?B?eEgyTUp1Q2ZuTFliYVBrVnU0T1RUYzdrL1ZKaHA1aGplNDlSZDRsTERaNjFC?=
 =?utf-8?B?SXhjY0lDNjlkUVNvNW5iOWRRRFlLdmliMzBVT2hrb2h6UlcxL3JQY1dPUGMz?=
 =?utf-8?B?Snc9PQ==?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: FfyNSecl1OgTrlu8Y24k1PoXyTiXzlYzDkwjMWwgG+Ix/BekQTVlNylVZf+6icFTUA5vZ901qccv41cbsyRSs08Fn7t8Nz1OfiVvsbgmVjshucBlfyExDChaNH2CWiEBBO1k3elKyoEWLMf5AERhprFlLcgih+gCenAb6/kqZ3laLL6weUsHELtTLoqpUCRBsZ3mZke4/EOllVEZ5uNqycqdRCMQMAl9T7SW44gZ8IfiGlY6jiEzJjmO4MwiEARtGZ9NHZrlail/2K+QNc1C2FxN945nhf6qzTWEWPk2QaYXfi6CktFx8WlG5ItElvgx2ifYFpYXohNAUEeP537jBbJmCIGxLr4zzMpYisfC59vros1WpHG6ZjWaoVD74A7eAVtEVxdcoPofTo/evwMLBF6neb+dp06Z7zDORzwKJhmnGEnd+E9lvVLOavyCG3VYYhx7hEepIdzySSWuSVbOWlMoFwv1Wd9NeNNISVYMhT62sx6DOFU2sQ1lXvedVOAq22BHupzLAtzcMzMceGdUB1vPhtYCJ59PboZl9oJ5RswoFSFzUOUFXRrD7dK5bLbL3bt07KAuPrzcaluvFwuBFORDSXiPtVDatq2VF0w0X4M=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b31e362d-e9e0-490b-975d-08dcdbf0a901
X-MS-Exchange-CrossTenant-AuthSource: DS0PR10MB7224.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Sep 2024 16:56:25.6511 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZiMIh7ei0dYeiXwN+6Bij/KRkJ4iJu0GvLvB9Zk9gBZUTnY77u+N7mtVxErguLJsYVS0aGPGijfByzzu31dpZiZysPKBW8Lbna9AL40c6HQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN0PR10MB5032
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.60.29
 definitions=2024-09-23_13,2024-09-23_01,2024-09-02_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 phishscore=0 spamscore=0
 bulkscore=0 suspectscore=0 malwarescore=0 mlxscore=0 mlxlogscore=999
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2408220000
 definitions=main-2409230126
X-Proofpoint-ORIG-GUID: xI6NGRmhQBybFUYjdRUxWJVKRo_rFbv_
X-Proofpoint-GUID: xI6NGRmhQBybFUYjdRUxWJVKRo_rFbv_
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=ross.philipson@oracle.com; helo=mx0a-00069f02.pphosted.com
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
From: Ross Philipson via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: ross.philipson@oracle.com, trenchboot-devel@googlegroups.com
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gOS8yMi8yNCAxMDoxNyBBTSwgU2VyZ2lpIERteXRydWsgd3JvdGU6Cj4gRnJvbTogRGFuaWVs
IEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KPiAKPiBUaGlzIGZpeGVzIG5hbWluZyBp
bmNvbnNpc3RlbmN5IHRoYXQgZ29lcyBhZ2FpbnN0IGNvZGluZyBzdHlsZSBhcyB3ZWxsCj4gYXMg
aGVscHMgdG8gYXZvaWQgcG90ZW50aWFsIGNvbmZsaWN0cyBhbmQgY29uZnVzaW9uLgo+IAo+IFNp
Z25lZC1vZmYtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+Cj4gU2ln
bmVkLW9mZi1ieTogU2VyZ2lpIERteXRydWsgPHNlcmdpaS5kbXl0cnVrQDNtZGViLmNvbT4KClJl
dmlld2VkLWJ5OiBSb3NzIFBoaWxpcHNvbiA8cm9zcy5waGlsaXBzb25Ab3JhY2xlLmNvbT4KCj4g
LS0tCj4gICBncnViLWNvcmUvbGliL2kzODYveGVuL3JlbG9jYXRvci5TICAgfCAgNiArKystLS0K
PiAgIGdydWItY29yZS9saWIveDg2XzY0L3hlbi9yZWxvY2F0b3IuUyB8ICA0ICsrLS0KPiAgIGdy
dWItY29yZS9sb2FkZXIvaTM4Ni94ZW4uYyAgICAgICAgICB8IDI4ICsrKysrKysrKysrKysrLS0t
LS0tLS0tLS0tLS0KPiAgIGluY2x1ZGUvZ3J1Yi9pMzg2L21lbW9yeS5oICAgICAgICAgICB8ICAy
ICstCj4gICA0IGZpbGVzIGNoYW5nZWQsIDIwIGluc2VydGlvbnMoKyksIDIwIGRlbGV0aW9ucygt
KQo+IAo+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvbGliL2kzODYveGVuL3JlbG9jYXRvci5TIGIv
Z3J1Yi1jb3JlL2xpYi9pMzg2L3hlbi9yZWxvY2F0b3IuUwo+IGluZGV4IDk2ZTUxYjU5YS4uZGFi
NGQ4YWNlIDEwMDY0NAo+IC0tLSBhL2dydWItY29yZS9saWIvaTM4Ni94ZW4vcmVsb2NhdG9yLlMK
PiArKysgYi9ncnViLWNvcmUvbGliL2kzODYveGVuL3JlbG9jYXRvci5TCj4gQEAgLTc1LDEwICs3
NSwxMCBAQCBWQVJJQUJMRShncnViX3JlbG9jYXRvcl94ZW5fbWZuX2xpc3QpCj4gICAJLmxvbmcJ
MAo+ICAgCW1vdmwgICAgMCglZWF4LCAlZWJwLCA0KSwgJWVjeAkvKiBtZm4gKi8KPiAgIAltb3Zs
CSVlYnAsICVlYngKPiAtCXNobGwJJFBBR0VfU0hJRlQsICVlYngJLyogdmlydHVhbCBhZGRyZXNz
ICgxOjEgbWFwcGluZykgKi8KPiArCXNobGwJJEdSVUJfUEFHRV9TSElGVCwgJWVieAkvKiB2aXJ0
dWFsIGFkZHJlc3MgKDE6MSBtYXBwaW5nKSAqLwo+ICAgCW1vdmwgICAgJWVjeCwgJWVkeAo+IC0J
c2hsbCAgICAkUEFHRV9TSElGVCwgICVlY3gJLyogcHJlcGFyZSBwdGUgbG93IHBhcnQgKi8KPiAt
CXNocmwgICAgJCgzMiAtIFBBR0VfU0hJRlQpLCAgJWVkeAkvKiBwdGUgaGlnaCBwYXJ0ICovCj4g
KwlzaGxsICAgICRHUlVCX1BBR0VfU0hJRlQsICAlZWN4CS8qIHByZXBhcmUgcHRlIGxvdyBwYXJ0
ICovCj4gKwlzaHJsICAgICQoMzIgLSBHUlVCX1BBR0VfU0hJRlQpLCAgJWVkeAkvKiBwdGUgaGln
aCBwYXJ0ICovCj4gICAJb3JsICAgICAkKEdSVUJfUEFHRV9QUkVTRU5UIHwgR1JVQl9QQUdFX1VT
RVIpLCAlZWN4CS8qIHB0ZSBsb3cgKi8KPiAgIAltb3ZsICAgICRVVk1GX0lOVkxQRywgJWVzaQo+
ICAgCW1vdmwgICAgJF9fSFlQRVJWSVNPUl91cGRhdGVfdmFfbWFwcGluZywgJWVheAo+IGRpZmYg
LS1naXQgYS9ncnViLWNvcmUvbGliL3g4Nl82NC94ZW4vcmVsb2NhdG9yLlMgYi9ncnViLWNvcmUv
bGliL3g4Nl82NC94ZW4vcmVsb2NhdG9yLlMKPiBpbmRleCBmNTM2NGVkMGYuLjg1MmNkNDBhYSAx
MDA2NDQKPiAtLS0gYS9ncnViLWNvcmUvbGliL3g4Nl82NC94ZW4vcmVsb2NhdG9yLlMKPiArKysg
Yi9ncnViLWNvcmUvbGliL3g4Nl82NC94ZW4vcmVsb2NhdG9yLlMKPiBAQCAtNjAsOSArNjAsOSBA
QCBMT0NBTChjb250KToKPiAgIAlqegkzZgo+ICAgMjoKPiAgIAltb3ZxCSVyMTIsICVyZGkKPiAt
CXNobHEJJFBBR0VfU0hJRlQsICVyZGkJLyogdmlydHVhbCBhZGRyZXNzICgxOjEgbWFwcGluZykg
Ki8KPiArCXNobHEJJEdSVUJfUEFHRV9TSElGVCwgJXJkaQkvKiB2aXJ0dWFsIGFkZHJlc3MgKDE6
MSBtYXBwaW5nKSAqLwo+ICAgCW1vdnEgICAgKCVyYngsICVyMTIsIDgpLCAlcnNpCS8qIG1mbiAq
Lwo+IC0Jc2hscSAgICAkUEFHRV9TSElGVCwgICVyc2kKPiArCXNobHEgICAgJEdSVUJfUEFHRV9T
SElGVCwgICVyc2kKPiAgIAlvcnEgICAgICQoR1JVQl9QQUdFX1BSRVNFTlQgfCBHUlVCX1BBR0Vf
VVNFUiksICVyc2kJLyogQnVpbGQgcHRlICovCj4gICAJbW92cSAgICAkVVZNRl9JTlZMUEcsICVy
ZHgKPiAgIAltb3ZxICAgICVyY3gsICVyOQkvKiAlcmN4IGNsb2JiZXJlZCBieSBoeXBlcmNhbGwg
Ki8KPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xvYWRlci9pMzg2L3hlbi5jIGIvZ3J1Yi1jb3Jl
L2xvYWRlci9pMzg2L3hlbi5jCj4gaW5kZXggM2I4NTZlODQyLi41MjAzNjc3MzIgMTAwNjQ0Cj4g
LS0tIGEvZ3J1Yi1jb3JlL2xvYWRlci9pMzg2L3hlbi5jCj4gKysrIGIvZ3J1Yi1jb3JlL2xvYWRl
ci9pMzg2L3hlbi5jCj4gQEAgLTkyLDcgKzkyLDcgQEAgc3RhdGljIHN0cnVjdCB4ZW5fbG9hZGVy
X3N0YXRlIHhlbl9zdGF0ZTsKPiAgIAo+ICAgc3RhdGljIGdydWJfZGxfdCBteV9tb2Q7Cj4gICAK
PiAtI2RlZmluZSBQQUdFX1NJWkUgKDFVTCA8PCBQQUdFX1NISUZUKQo+ICsjZGVmaW5lIFBBR0Vf
U0laRSAoMVVMIDw8IEdSVUJfUEFHRV9TSElGVCkKPiAgICNkZWZpbmUgTUFYX01PRFVMRVMgKFBB
R0VfU0laRSAvIHNpemVvZiAoc3RydWN0IHhlbl9tdWx0aWJvb3RfbW9kX2xpc3QpKQo+ICAgI2Rl
ZmluZSBTVEFDS19TSVpFIDEwNDg1NzYKPiAgICNkZWZpbmUgQURESVRJT05BTF9TSVpFICgxIDw8
IDE5KQo+IEBAIC0xMDMsNyArMTAzLDcgQEAgc3RhdGljIGdydWJfZGxfdCBteV9tb2Q7Cj4gICBz
dGF0aWMgZ3J1Yl91aW50NjRfdAo+ICAgcGFnZTJvZmZzZXQgKGdydWJfdWludDY0X3QgcGFnZSkK
PiAgIHsKPiAtICByZXR1cm4gcGFnZSA8PCBQQUdFX1NISUZUOwo+ICsgIHJldHVybiBwYWdlIDw8
IEdSVUJfUEFHRV9TSElGVDsKPiAgIH0KPiAgIAo+ICAgc3RhdGljIGdydWJfZXJyX3QKPiBAQCAt
MTQyLDcgKzE0Miw3IEBAIGdldF9wZ3RhYmxlX3NpemUgKGdydWJfdWludDY0X3QgZnJvbSwgZ3J1
Yl91aW50NjRfdCB0bywgZ3J1Yl91aW50NjRfdCBwZm4pCj4gICAJICBjb250aW51ZTsKPiAgIAl9
Cj4gICAKPiAtICAgICAgYml0cyA9IFBBR0VfU0hJRlQgKyAoaSArIDEpICogTE9HX1BPSU5URVJT
X1BFUl9QQUdFOwo+ICsgICAgICBiaXRzID0gR1JVQl9QQUdFX1NISUZUICsgKGkgKyAxKSAqIExP
R19QT0lOVEVSU19QRVJfUEFHRTsKPiAgICAgICAgIG1hc2sgPSAoMVVMTCA8PCBiaXRzKSAtIDE7
Cj4gICAgICAgICBtYXAtPmx2bHNbaV0udmlydF9zdGFydCA9IG1hcC0+YXJlYS52aXJ0X3N0YXJ0
ICYgfm1hc2s7Cj4gICAgICAgICBtYXAtPmx2bHNbaV0udmlydF9lbmQgPSBtYXAtPmFyZWEudmly
dF9lbmQgfCBtYXNrOwo+IEBAIC0yNDcsMTEgKzI0NywxMSBAQCBnZW5lcmF0ZV9wYWdlX3RhYmxl
IChncnViX3hlbl9tZm5fdCAqbWZuX2xpc3QpCj4gICAJICAgICAgaWYgKGx2bC0+dmlydF9zdGFy
dCA+PSBlbmQgfHwgbHZsLT52aXJ0X2VuZCA8PSBzdGFydCkKPiAgIAkJY29udGludWU7Cj4gICAJ
ICAgICAgcF9zID0gKGdydWJfbWF4IChzdGFydCwgbHZsLT52aXJ0X3N0YXJ0KSAtIHN0YXJ0KSA+
Pgo+IC0JCSAgICAoUEFHRV9TSElGVCArIGwgKiBMT0dfUE9JTlRFUlNfUEVSX1BBR0UpOwo+ICsJ
CSAgICAoR1JVQl9QQUdFX1NISUZUICsgbCAqIExPR19QT0lOVEVSU19QRVJfUEFHRSk7Cj4gICAJ
ICAgICAgcF9lID0gKGdydWJfbWluIChlbmQsIGx2bC0+dmlydF9lbmQpIC0gc3RhcnQpID4+Cj4g
LQkJICAgIChQQUdFX1NISUZUICsgbCAqIExPR19QT0lOVEVSU19QRVJfUEFHRSk7Cj4gKwkJICAg
IChHUlVCX1BBR0VfU0hJRlQgKyBsICogTE9HX1BPSU5URVJTX1BFUl9QQUdFKTsKPiAgIAkgICAg
ICBwZm4gPSAoKGdydWJfbWF4IChzdGFydCwgbHZsLT52aXJ0X3N0YXJ0KSAtIGx2bC0+dmlydF9z
dGFydCkgPj4KPiAtCQkgICAgIChQQUdFX1NISUZUICsgbCAqIExPR19QT0lOVEVSU19QRVJfUEFH
RSkpICsgbHZsLT5wZm5fc3RhcnQ7Cj4gKwkJICAgICAoR1JVQl9QQUdFX1NISUZUICsgbCAqIExP
R19QT0lOVEVSU19QRVJfUEFHRSkpICsgbHZsLT5wZm5fc3RhcnQ7Cj4gICAJICAgICAgZ3J1Yl9k
cHJpbnRmICgieGVuIiwgIndyaXRlIHBhZ2UgdGFibGUgZW50cmllcyBsZXZlbCAlZCBwZyAlcCAi
Cj4gICAJCQkgICAgIm1hcHBpbmcgJWQvJWQgaW5kZXggJWx4LSVseCBwZm4gJWxseFxuIiwKPiAg
IAkJCSAgICBsLCBwZywgbTEsIG0yLCBwX3MsIHBfZSwgKHVuc2lnbmVkIGxvbmcgbG9uZykgcGZu
KTsKPiBAQCAtMzI5LDE2ICszMjksMTYgQEAgZ3J1Yl94ZW5fcDJtX2FsbG9jICh2b2lkKQo+ICAg
ICAgIHsKPiAgICAgICAgIGVyciA9IGdldF9wZ3RhYmxlX3NpemUgKHhlbl9zdGF0ZS54ZW5faW5m
LnAybV9iYXNlLAo+ICAgCQkJICAgICAgeGVuX3N0YXRlLnhlbl9pbmYucDJtX2Jhc2UgKyBwMm1z
aXplLAo+IC0JCQkgICAgICAoeGVuX3N0YXRlLm1heF9hZGRyICsgcDJtc2l6ZSkgPj4gUEFHRV9T
SElGVCk7Cj4gKwkJCSAgICAgICh4ZW5fc3RhdGUubWF4X2FkZHIgKyBwMm1zaXplKSA+PiBHUlVC
X1BBR0VfU0hJRlQpOwo+ICAgICAgICAgaWYgKGVycikKPiAgIAlyZXR1cm4gZXJyOwo+ICAgCj4g
LSAgICAgIG1hcC0+YXJlYS5wZm5fc3RhcnQgPSB4ZW5fc3RhdGUubWF4X2FkZHIgPj4gUEFHRV9T
SElGVDsKPiArICAgICAgbWFwLT5hcmVhLnBmbl9zdGFydCA9IHhlbl9zdGF0ZS5tYXhfYWRkciA+
PiBHUlVCX1BBR0VfU0hJRlQ7Cj4gICAgICAgICBwMm1hbGxvYyA9IHAybXNpemUgKyBwYWdlMm9m
ZnNldCAobWFwLT5hcmVhLm5fcHRfcGFnZXMpOwo+ICAgICAgICAgeGVuX3N0YXRlLm5fbWFwcGlu
Z3MrKzsKPiAgICAgICAgIHhlbl9zdGF0ZS5uZXh0X3N0YXJ0Lm1mbl9saXN0ID0geGVuX3N0YXRl
Lnhlbl9pbmYucDJtX2Jhc2U7Cj4gICAgICAgICB4ZW5fc3RhdGUubmV4dF9zdGFydC5maXJzdF9w
Mm1fcGZuID0gbWFwLT5hcmVhLnBmbl9zdGFydDsKPiAtICAgICAgeGVuX3N0YXRlLm5leHRfc3Rh
cnQubnJfcDJtX2ZyYW1lcyA9IHAybWFsbG9jID4+IFBBR0VfU0hJRlQ7Cj4gKyAgICAgIHhlbl9z
dGF0ZS5uZXh0X3N0YXJ0Lm5yX3AybV9mcmFtZXMgPSBwMm1hbGxvYyA+PiBHUlVCX1BBR0VfU0hJ
RlQ7Cj4gICAgICAgfQo+ICAgICBlbHNlCj4gICAgICAgewo+IEBAIC0zODEsNyArMzgxLDcgQEAg
Z3J1Yl94ZW5fc3BlY2lhbF9hbGxvYyAodm9pZCkKPiAgICAgeGVuX3N0YXRlLnZpcnRfc3RhcnRf
aW5mbyA9IGdldF92aXJ0dWFsX2N1cnJlbnRfYWRkcmVzcyAoY2gpOwo+ICAgICB4ZW5fc3RhdGUu
bWF4X2FkZHIgPQo+ICAgICAgIEFMSUdOX1VQICh4ZW5fc3RhdGUubWF4X2FkZHIgKyBzaXplb2Yg
KHhlbl9zdGF0ZS5uZXh0X3N0YXJ0KSwgUEFHRV9TSVpFKTsKPiAtICB4ZW5fc3RhdGUuY29uc29s
ZV9wZm4gPSB4ZW5fc3RhdGUubWF4X2FkZHIgPj4gUEFHRV9TSElGVDsKPiArICB4ZW5fc3RhdGUu
Y29uc29sZV9wZm4gPSB4ZW5fc3RhdGUubWF4X2FkZHIgPj4gR1JVQl9QQUdFX1NISUZUOwo+ICAg
ICB4ZW5fc3RhdGUubWF4X2FkZHIgKz0gMiAqIFBBR0VfU0laRTsKPiAgIAo+ICAgICB4ZW5fc3Rh
dGUubmV4dF9zdGFydC5ucl9wYWdlcyA9IGdydWJfeGVuX3N0YXJ0X3BhZ2VfYWRkci0+bnJfcGFn
ZXM7Cj4gQEAgLTQxMyw3ICs0MTMsNyBAQCBncnViX3hlbl9wdF9hbGxvYyAodm9pZCkKPiAgIAo+
ICAgICB4ZW5fc3RhdGUubmV4dF9zdGFydC5wdF9iYXNlID0KPiAgICAgICB4ZW5fc3RhdGUubWF4
X2FkZHIgKyB4ZW5fc3RhdGUueGVuX2luZi52aXJ0X2Jhc2U7Cj4gLSAgbnJfaW5mb19wYWdlcyA9
IHhlbl9zdGF0ZS5tYXhfYWRkciA+PiBQQUdFX1NISUZUOwo+ICsgIG5yX2luZm9fcGFnZXMgPSB4
ZW5fc3RhdGUubWF4X2FkZHIgPj4gR1JVQl9QQUdFX1NISUZUOwo+ICAgICBucl9uZWVkX3BhZ2Vz
ID0gbnJfaW5mb19wYWdlczsKPiAgIAo+ICAgICB3aGlsZSAoMSkKPiBAQCAtNDYxLDcgKzQ2MSw3
IEBAIGdydWJfeGVuX3B0X2FsbG9jICh2b2lkKQo+ICAgICAgIHhlbl9zdGF0ZS5tYXhfYWRkciAr
IFNUQUNLX1NJWkUgKyB4ZW5fc3RhdGUueGVuX2luZi52aXJ0X2Jhc2U7Cj4gICAgIHhlbl9zdGF0
ZS5uZXh0X3N0YXJ0Lm5yX3B0X2ZyYW1lcyA9IG5yX25lZWRfcGFnZXM7Cj4gICAgIHhlbl9zdGF0
ZS5tYXhfYWRkciA9IHRyeV92aXJ0X2VuZCAtIHhlbl9zdGF0ZS54ZW5faW5mLnZpcnRfYmFzZTsK
PiAtICB4ZW5fc3RhdGUucGd0YmxfZW5kID0geGVuX3N0YXRlLm1heF9hZGRyID4+IFBBR0VfU0hJ
RlQ7Cj4gKyAgeGVuX3N0YXRlLnBndGJsX2VuZCA9IHhlbl9zdGF0ZS5tYXhfYWRkciA+PiBHUlVC
X1BBR0VfU0hJRlQ7Cj4gICAgIHhlbl9zdGF0ZS5tYXBfcmVsb2MtPndoZXJlID0gKGdydWJfdWlu
dDY0X3QgKikgKChjaGFyICopIG1hcC0+d2hlcmUgKwo+ICAgCQkJCQlwYWdlMm9mZnNldCAobWFw
LT5hcmVhLm5fcHRfcGFnZXMpKTsKPiAgIAo+IEBAIC01MTUsNyArNTE1LDcgQEAgZ3J1Yl94ZW5f
Ym9vdCAodm9pZCkKPiAgICAgaWYgKGVycikKPiAgICAgICByZXR1cm4gZXJyOwo+ICAgCj4gLSAg
bnJfcGFnZXMgPSB4ZW5fc3RhdGUubWF4X2FkZHIgPj4gUEFHRV9TSElGVDsKPiArICBucl9wYWdl
cyA9IHhlbl9zdGF0ZS5tYXhfYWRkciA+PiBHUlVCX1BBR0VfU0hJRlQ7Cj4gICAKPiAgICAgZ3J1
Yl9kcHJpbnRmICgieGVuIiwgImJvb3RzdHJhcCBkb21haW4gJWxseCslbGx4XG4iLAo+ICAgCQko
dW5zaWduZWQgbG9uZyBsb25nKSB4ZW5fc3RhdGUueGVuX2luZi52aXJ0X2Jhc2UsCj4gQEAgLTgx
OCw3ICs4MTgsNyBAQCBncnViX2NtZF9pbml0cmQgKGdydWJfY29tbWFuZF90IGNtZCBfX2F0dHJp
YnV0ZV9fICgodW51c2VkKSksCj4gICAgIGlmICh4ZW5fc3RhdGUueGVuX2luZi51bm1hcHBlZF9p
bml0cmQpCj4gICAgICAgewo+ICAgICAgICAgeGVuX3N0YXRlLm5leHRfc3RhcnQuZmxhZ3MgfD0g
U0lGX01PRF9TVEFSVF9QRk47Cj4gLSAgICAgIHhlbl9zdGF0ZS5uZXh0X3N0YXJ0Lm1vZF9zdGFy
dCA9IHhlbl9zdGF0ZS5tYXhfYWRkciA+PiBQQUdFX1NISUZUOwo+ICsgICAgICB4ZW5fc3RhdGUu
bmV4dF9zdGFydC5tb2Rfc3RhcnQgPSB4ZW5fc3RhdGUubWF4X2FkZHIgPj4gR1JVQl9QQUdFX1NI
SUZUOwo+ICAgICAgIH0KPiAgICAgZWxzZQo+ICAgICAgIHhlbl9zdGF0ZS5uZXh0X3N0YXJ0Lm1v
ZF9zdGFydCA9Cj4gZGlmZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi9pMzg2L21lbW9yeS5oIGIvaW5j
bHVkZS9ncnViL2kzODYvbWVtb3J5LmgKPiBpbmRleCA1Y2I2MDdmYjQuLjdiZTU3ZDZkNyAxMDA2
NDQKPiAtLS0gYS9pbmNsdWRlL2dydWIvaTM4Ni9tZW1vcnkuaAo+ICsrKyBiL2luY2x1ZGUvZ3J1
Yi9pMzg2L21lbW9yeS5oCj4gQEAgLTIwLDcgKzIwLDcgQEAKPiAgICNpZm5kZWYgR1JVQl9NRU1P
UllfQ1BVX0hFQURFUgo+ICAgI2RlZmluZSBHUlVCX01FTU9SWV9DUFVfSEVBREVSCTEKPiAgIAo+
IC0jZGVmaW5lIFBBR0VfU0hJRlQJCTEyCj4gKyNkZWZpbmUgR1JVQl9QQUdFX1NISUZUCQkxMgo+
ICAgCj4gICAvKiBUaGUgZmxhZyBmb3IgcHJvdGVjdGVkIG1vZGUuICAqLwo+ICAgI2RlZmluZSBH
UlVCX01FTU9SWV9DUFVfQ1IwX1BFX09OCQkweDEKCgpfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVs
QGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZl
bAo=
