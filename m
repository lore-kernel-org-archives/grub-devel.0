Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C137CCF3975
	for <grub-devel@archiver.kernel.org>; Thu, 19 Sep 2024 22:29:50 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1srPeS-00037I-0p; Thu, 19 Sep 2024 18:29:28 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.philipson@oracle.com>)
 id 1srPeF-00035u-KC
 for grub-devel@gnu.org; Thu, 19 Sep 2024 18:29:15 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.philipson@oracle.com>)
 id 1srPe8-00017P-OE
 for grub-devel@gnu.org; Thu, 19 Sep 2024 18:29:14 -0400
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 48JLMa38006980;
 Thu, 19 Sep 2024 22:29:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 message-id:date:subject:to:cc:references:from:in-reply-to
 :content-type:content-transfer-encoding:mime-version; s=
 corp-2023-11-20; bh=/+4QAOzXdla8Cmz8jT83d4fYORxtRgJnymJsL4zGo9M=; b=
 Axae1aJELRhFq8e8G0oGDmKoGymh1Hvhbk3qGPrR2fqTT8FEbFch8DjiBuTOv0iA
 kLnIxne9c14XdXykReL7eoKBWKYDv4eBYY4KKKASjRCMFKNScQhgiahi5JG1ZP9Y
 hLLfhf0lbWQ6Y5OrTgCtEav7zk3df0N4F5o3M4xoFwRYA6G8esc2tHY3LfJIUUWH
 CxZjy4vsRZAYvQwOrfDn+wB+IgC922DUke1oV2kPvKnsKvTDOpf/GSgreGTLFcx1
 bMqDV3g7dy0Pn3Dka/1TytocyGZAz7duzk251Jx9TbjsJoGRvHFk9V1D/zYFiYz7
 necqEvb2IDj/FSTfP0BAZg==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 41n3pdw07p-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 19 Sep 2024 22:29:02 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 48JMKiDF008108; Thu, 19 Sep 2024 22:29:02 GMT
Received: from nam10-bn7-obe.outbound.protection.outlook.com
 (mail-bn7nam10lp2049.outbound.protection.outlook.com [104.47.70.49])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 41nyfffxbg-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 19 Sep 2024 22:29:02 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KZFX03dziPXqlg5lVmqzibf6vm+2VNflf7DqSkuZDagjQ7uoQMjl/5E6V7eIxDzVi8rWPDG7eNICO2+d6OO4fFyFTMdFnLAK0nhB9eqSrcldJpM4KUA6oqzn/b3sya3d9nLFOiYBCl+tivG8QdFmvHIi2mye7817FArhoAcxzgNLMx/tlnrcKhEqMVA5Hu1vM8fNk6KuB/Zf4yPZ6nLWfr99eS2V+nx4gyySTGns0UivR463LgbGHSlLGGVpU0SGoMg3WECYMmqOYr2Rhcn7FmrRSYatJH6EPcVT8DwrVsoal4aw9wI1bd3PFbc20BYmghLmxgMWg+ATAn/U3g4eqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/+4QAOzXdla8Cmz8jT83d4fYORxtRgJnymJsL4zGo9M=;
 b=sKqIZa/VlW43REj+TdaXi0W1G2u0ZhQ1DXeIoMYKc2HqGbZmIyF5H/2LZfy1ssYqUGWedvBB6Gb2TQ/OdUBZkHU8VdTAQWIF3NoaOhyBaMGQk2zvngTvh9V44OKhFk13eVNMsGyL5GRM71bkgUp+t6hq9aOYKt2jTvmUQm5gt141MKj+vjYyZhuOtOtCpMHwRxSKWDTUJp2ERcaHuRUyUWjQgDyAsY0I5Jr4ml/3jxkkVa+F5/gBa2KtpSeu8TvfTW3pHxxdrC7+UjbF24WbV4GgDuUFBURsK0Cz0IlqOf928vamPwgOTqjr4t9ypYU5+lqpqAh6kPEm8NZaOqqibA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/+4QAOzXdla8Cmz8jT83d4fYORxtRgJnymJsL4zGo9M=;
 b=EuGcb53mAQdjqCv673JK/luia06p9atdDsWFyr6h1cbcA0Y7qyuGzUfEGj1TlFwTNUyA661evTGqCnijRs4DbJdt6FY48aozaDZdefSVsyxNR4yXnAhl+TAj3Kv94hkd1eFPtobyrzAt7rge7W38vRkYJZiDSAUJ5c68ByTclJs=
Received: from DS0PR10MB7224.namprd10.prod.outlook.com (2603:10b6:8:f5::14) by
 LV3PR10MB7939.namprd10.prod.outlook.com (2603:10b6:408:219::8) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.8005.7; Thu, 19 Sep 2024 22:29:00 +0000
Received: from DS0PR10MB7224.namprd10.prod.outlook.com
 ([fe80::c57:383f:cfb2:47f8]) by DS0PR10MB7224.namprd10.prod.outlook.com
 ([fe80::c57:383f:cfb2:47f8%7]) with mapi id 15.20.7982.012; Thu, 19 Sep 2024
 22:29:00 +0000
Message-ID: <541c6134-fe93-4e19-9381-d7066448f385@oracle.com>
Date: Thu, 19 Sep 2024 15:28:58 -0700
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 07/24] mmap: Add grub_mmap_get_lowest() and
 grub_mmap_get_highest()
To: Sergii Dmytruk <sergii.dmytruk@3mdeb.com>,
 The development of GNU GRUB <grub-devel@gnu.org>
References: <cover.1724676214.git.sergii.dmytruk@3mdeb.com>
 <53b0bed98ecce34d8b5a4dadb6b4fbf769dd5d36.1724676214.git.sergii.dmytruk@3mdeb.com>
 <ce831709-19c3-4b9d-a89a-0f6019559e41@oracle.com> <ZuykWzLX1xtgv6fv@MjU3Nj>
Content-Language: en-US
In-Reply-To: <ZuykWzLX1xtgv6fv@MjU3Nj>
X-ClientProxiedBy: PH7P222CA0008.NAMP222.PROD.OUTLOOK.COM
 (2603:10b6:510:33a::35) To DS0PR10MB7224.namprd10.prod.outlook.com
 (2603:10b6:8:f5::14)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR10MB7224:EE_|LV3PR10MB7939:EE_
X-MS-Office365-Filtering-Correlation-Id: d29d4f39-eab9-4fd6-a409-08dcd8fa7546
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?Rm14SmRHWFRMQndVWnp6c0NBN1Fvdlp6R0EyeFE2Z3VxeGNFVzRQNkZzMElk?=
 =?utf-8?B?TVN4czl1eDhRVEFkUFpEWmNOcytKdk05QUx2NnhFbFFMcXpGNUo4U2dHUDlr?=
 =?utf-8?B?L3JDRjlrL1UrRFlJZ0EvOW1zbkozcndhTFYxYThHTXZFZkFJcUd3MDl5UWxZ?=
 =?utf-8?B?cy9YUEQ5SE05SmRiaXAzcEdOakw3UUJGbjFGeWFFZWVDMGNtOEtoZEJPU1NK?=
 =?utf-8?B?YTEzeEZoSm1GTnV1dGRlVlRTUHhDck5kR3FCUE1DRE44bU9UdThXNjhNekFn?=
 =?utf-8?B?ZDVNWWJ6QXJsdEV4M21JZWJZRFRZMVdzVG8wOENVMTZPNEZUcHJ2M0dDVnor?=
 =?utf-8?B?VGJVbFdIMjlYWFRtZm43OWNCMG9lMnd3OHRodmFTbkdNUTZWdEU0N0lXMllz?=
 =?utf-8?B?V09YWlUyUkZBQStrT2tKVjlZQVBUSXlPSVBLMUVhUURSSlpRUDFYRjhpRGpM?=
 =?utf-8?B?aWVFb0RmU0pGNUFuWWIrWC9PMUJJZHp3OUU3ZEVCaFVjUTdCZDRKTXJZWTE1?=
 =?utf-8?B?TkQ4Wk1aRUNqaXRSWUVocXROclZrNHNyMFpNbUxpdzFDVkd0LzNqQTJsaGU3?=
 =?utf-8?B?K0NBOVZ2WUl0VmxLNzVyU3FjT1Q5SjVmYWV5c09tQUxhdis5eEpjSDZ5UjlD?=
 =?utf-8?B?Y2VrMlhncXd6SUFBTXUyUVFuNVFNazI3ZU9lUzRPVUtZZ1dlTEt3NFpUenFW?=
 =?utf-8?B?ZkRhYm95WTh4TENZY2dQc3ZDQUFYZ1M1UWZZWmtkYnBxSkV0SkJZMmxpaDc0?=
 =?utf-8?B?bnU2RHpuNUl4YnZkc004SDlTOFRHVWxCb2NMQmhCWkNtdTFEYktPN3FacmF1?=
 =?utf-8?B?bHdlNWlSSldoNGJPaHZXeDBOODkxc2ZRRXVUU0Y3M2JrY240S0NNejR5M2RL?=
 =?utf-8?B?RXhaNjl1NGg1b1NGWUUzU1NDTnR2S0c5WWhSaVRkUEx1WU9LRExpSFh2QWky?=
 =?utf-8?B?d3V0aHcrTVo3M216L01jMTJ6dHdNdGhjSHorQjM5NkE3THZ0YlprMGk3eFho?=
 =?utf-8?B?RXM1WUd5L3BZdWJuNkZYZHJQVFlVblNGUjQrU1hySVF4ZE55N2g5T0lRNnJG?=
 =?utf-8?B?YUpKMVVVUExjL2RmVVJoRHNpWGVyR2lOSU95Q0toVmY1eDBmYmFtL3lSOUtP?=
 =?utf-8?B?ei82ek9pdjNaOUN0ekxBaW9tY3FLMmw4Z0hTQVZFZ2FJRHVOQnhZUXhtSWdD?=
 =?utf-8?B?OEl4OFVkYkMrbXhIRjNRTVZaTndvRndvSkRzNW1GMnpwU0F5bHpJcUdDSjJV?=
 =?utf-8?B?ejRRQ0Mrd3FsWFdobkYwYVpkSmNFbWtDbUZVV0JlUlVaNnVDTDEzSU16a1hB?=
 =?utf-8?B?cXptV0Vsalg1YmE0ZkJPSzNqekVESWkvYjNhZm1FZ0ZQclR0aUtLaUhwdTFD?=
 =?utf-8?B?cUZJTkw1TGt6dkxKV1Bwb0pVL0VuMWdMRDlUUVRHRlpSL2huNDVacmpRQXFL?=
 =?utf-8?B?WW9WL1k5WTRidFR2TGMyajdyeC9JbzVqSUZGeHg3Z0FaRDg4YkhBeGJNR2Nr?=
 =?utf-8?B?TlV6MkdvYUMzTU8vdTlUbFR0ZEI1OWNjb2Z0NDZkVDBTajcvVFVwOXNJRGxP?=
 =?utf-8?B?UGhHeVF3My9lQTRQUUZsNitwWVhwZTNrM3dZazNYeVpteE1zOGQ3cEdVL0g5?=
 =?utf-8?B?ZEpuUVQvQkVmaGc4SGNwclNieCtWUkEzWTA1dUpuUnNLLzU0UWZ1SDhheXJv?=
 =?utf-8?B?OVRJYUREWUFWYVlTZUs4UU5qOWVhSkhoaVJCSEN1eHJyYUlESDEzTENpVmVU?=
 =?utf-8?B?WGY3amFDaGNJR1RXRWtQcG5lMnNreUxQSXA3UGxqWm5mS0I2VUtpdmdndnY1?=
 =?utf-8?B?U2ZpNHoya1hibERGQTJLUT09?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR10MB7224.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TUpSRmh0bkZPbGlTYlVPSXlFY1hEdWVyQjZINHJDU0Jtb2JwdVY1OTBlcmtV?=
 =?utf-8?B?SnNzODQzZFhEc1BuOHlwb3NheTFCNUNpWENGZWJWVkJzVUhBeUxGZnhhcGZl?=
 =?utf-8?B?aVpuQlNiZVhEdm8wQ1ByYkdjMVd1MGNKVUxhb0tsN0lwMnYzUmVVM3dvRUt4?=
 =?utf-8?B?aTRYYTR3RnU4SnlPRzJybHhVYUVLWWR6U1h6dlVoWU5pdGdUNE55elAyZWVM?=
 =?utf-8?B?U2d1SGhjeGhxS0wvMHVDWkxpSTBvd3JOSHdYTUNZa1JuSDJacHM0YzZGU3J3?=
 =?utf-8?B?L3hDZDJ0NVJIU0dnaXFVYTZMd0E5T0IxQTY0K1pjbkl2bFZUdEpmWDRPVkJY?=
 =?utf-8?B?VTliVDByYXVrWjZEcnpXT1N4eXJPWHJDeG0xTHd4d2RpaVF0ZkdnSGVETC9k?=
 =?utf-8?B?SDNVSEtIajJkVmZoaWlKdjZzQm92bzJ2MFB0L2tYWHFsKytJUlRrT1hqYlE2?=
 =?utf-8?B?MXpvK1VGZFFYNzlvUjU0UTRoWmNxZklaSlNaVVVXTzVjaXFJNkRYNlF4NGVU?=
 =?utf-8?B?TmdQR2RNVW9XY3pXelZVd3JKcHdEU1VndUNKK1NFNWF3dzJqT2Q3Y0xUcStw?=
 =?utf-8?B?NSsyMUZsbGkvMHFiMHBhcVk2S1E3QjAvKzh0aDBrTnZGa1hGdzdUV01abnVD?=
 =?utf-8?B?Wi9iQkw4OGJLVm9aSXY2S1dEd09NbGZIN0JkTlAvTzNpd29ZNnlvNDZkcEZV?=
 =?utf-8?B?aWdTcWdjV2R4d0lHM3ZGUGJWOG1FR2RKQ1Z2MHZVQWNCd1czWWQ2QlpTSkNI?=
 =?utf-8?B?ZjdUVGRjdkZMVWlKVHAzNWhpT3M2TFI5N3c4NXI1VnBDeHN3ckk1STB2SkZq?=
 =?utf-8?B?L0hoSkxkWmMzK3loOHI4OUx5SnMrWHFySTl1OWpTWHhRZkp4RkJMWEdnRloy?=
 =?utf-8?B?U0N0VWx3cG55L0xtZkFieWYzOWpCNklHQVVwVXZ6OHVNaEFvd1o1OVR3T1RG?=
 =?utf-8?B?bDB3QUhWTmcyTnYrV2ZMZDJYVWZSQ1FSQlNVbUl5U2FNM3RJN3h4dlNlV1d5?=
 =?utf-8?B?b0psemZzZGpJVU5WMjZGQ2dLVTRVSDlNTmppZDVLa2dQckJHb2pkRFRsUW5h?=
 =?utf-8?B?bXNWVEIrdEU1MUQ4ZjVxOEFycjZydjU1SThqYlYyTW5xd1psWEhsdFZ5Vzd5?=
 =?utf-8?B?VytLK2xDMVlLanhrdlYwQXczRVdEejdYVTRuWUQ5cGhVTWwraU1TM1l2S0Qr?=
 =?utf-8?B?UkNNbGM2eGFiQVpsSVRrNzVrdkdhajVmV2lZUUZZWEE5TFJ4RjBLRUFjb0hj?=
 =?utf-8?B?Y0srZzlsYUE1WjFZWGg4amQ0MW13Y2pNdU1OYTBTcmdBck1FSTVha0tFVThX?=
 =?utf-8?B?akg3UWdrYUV4VTgwNzBtVVBrckNvdHpnQ0NRN1l4OWdyYlNEY1gyK1dvbGF0?=
 =?utf-8?B?bkNqSHNra3IxNHBmVGpURVhXSG9Vc2hHSjVsSnJPV2dMRFd3ZDVZSjVqaktk?=
 =?utf-8?B?MnlKc2MrNjIxNDV5bnY5R2JSV1UvWUhEcVZnM1podXNDclkySE0vcy9SL0kw?=
 =?utf-8?B?VURwc1hvMHgvbmhkRUtpQU1GdG9UV3lONnVESDJQNktnQUdaV01IM2l2R1lE?=
 =?utf-8?B?eEN3bEpNWnBpNVcyc2t2djhYRTEvRmwvVmxuV1dGSGRkMy9KMEV0ZDNmc1ln?=
 =?utf-8?B?a1VpU1JtQm9CWWdteVpLUldtK0pNQnZCcEtOWlVDcm1UMXc3RVZHL1BIWEdo?=
 =?utf-8?B?OUNTMWFQNCtROFl5STFtR0V6OXJHT1dVelJmWitGNHIyYUxCdHBWUzdSczFV?=
 =?utf-8?B?MWIrVlVlRGRLVVorR0U2YkhlcWRZQ21XYzB6dnNiVkpIVExodmd4MXVCUklP?=
 =?utf-8?B?aHlXWkE2aHlGUUxTVkZYRzVseEdLck5BaHdPaWFVWS9vcG9qNk5zRWhRT3ZP?=
 =?utf-8?B?N3hmdmR4K1VIY2c0RzNoeGZvQUJrOHR3RFdMbVZLQng0MzRIdXhmK3N1TDBo?=
 =?utf-8?B?QkozVDlZbGpMZkVyaGNCeXYxVnMvR0VJYU1UTzh5UXdwTHpEblorNGFGNmNj?=
 =?utf-8?B?RDdNTkY0WS9KdEFNcnNZd01PbDVXUVhvYklqQ0V2TW1pYjF5T2t3Rkx2SGVI?=
 =?utf-8?B?SkV5aVJmSXVHUWc0UzZSUGdncGNreElORTIxdUk3dWc5TE1pTzVCMDJ1eU8z?=
 =?utf-8?B?ZzIxU0Uxa29sdkNCelZWVU1FRjhMUW5ZREtQWlFQa3E5SU5HVHh0a0cxdTRH?=
 =?utf-8?B?aHc9PQ==?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: SMlZYtsuDTnMeAX/eD0YiXjvcNtGo1xmQV/MZXAvYasWZOrMcj8MPK2vydJ1yUYwd2H/tR045NILJW3gsxXxTmL7Z3djR8gioTOqFYShS/VIcz6L6y5BJrL3jIUjBSiqy14hMFuGdF2moQ75jwp+omF2iLrE0h71aZb37jpSTogjZ2wKikYRAgpTQApxfjNYq3fJNzXi5ycJU3qy2e3TGD0gMpXN65OBYfDFevg/hP3FWm66yawMvu3qliUipAvYgAh8jkDM9KCXcR2uKC5SJC8lptKuYHSDMt0uw/cSYc7jLtWc+Kq7/DQ21aUlV7z5phBkptaCjZMfzMPDFtaWhnuYL4VHy2eH/hUsiTmroHc5JzyI+Vdhog7BMfeF+8esh64cVLNoLAAR31qlW4mGmO3PVe0cPWSA0k5XshP1JREfHxEsk9iDsYkJ0B+5SK3zTNf+ya/0wNtpkVjaLL9NGaZw59MsQiOfnD3s6s/vOJjeX147xgc9ciOvtMULADPgSqgVg/z6qP/KjCdJYdy6iadiGqbGAqbfkzOnT+WbYPweiVA9150hrfLYPupIp6nulF/FrdGEFDdLvMG2d7L9QbpIc+gvVQ3Aid7GqKMcm8E=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d29d4f39-eab9-4fd6-a409-08dcd8fa7546
X-MS-Exchange-CrossTenant-AuthSource: DS0PR10MB7224.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 19 Sep 2024 22:29:00.2174 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: U50lt4O1DdV5N6DgeWrpbrBOBTF1eHVER06z0tmDHLgLS8kLMnMn6gHYaf5UCsSZDzuBOUiazMh6oyYM/jTQRJ8Bqvp2ed2Hz2HxcgPH4Lw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR10MB7939
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.60.29
 definitions=2024-09-19_22,2024-09-19_01,2024-09-02_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxlogscore=999
 malwarescore=0 suspectscore=0 mlxscore=0 phishscore=0 bulkscore=0
 spamscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2408220000 definitions=main-2409190150
X-Proofpoint-GUID: zIy8wuEdQRrYAS8xgHIapWMcS34NlbUM
X-Proofpoint-ORIG-GUID: zIy8wuEdQRrYAS8xgHIapWMcS34NlbUM
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=ross.philipson@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, T_SPF_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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

T24gOS8xOS8yNCAzOjIzIFBNLCBTZXJnaWkgRG15dHJ1ayB3cm90ZToKPiBTZW50IDAtNyBhbmQg
cGFydCBvZiAxMSBzZXBhcmF0ZWx5IHRha2luZyBhbGwgdGhlIGNvbW1lbnRzIGludG8gYWNjb3Vu
dDoKPiAKPiAgICAgIGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9hcmNoaXZlL2h0bWwvZ3J1Yi1kZXZl
bC8yMDI0LTA5L21zZzAwMTk0Lmh0bWwKCkdyZWF0IHRoYW5rcy4gSSB3aWxsIGxvb2sgdGhlbSBv
dmVyLCB0aGFua3MgZm9yIGRvaW5nIHRoYXQuIFRoaXMgc2hvdWxkIAptYWtlIHRoZW0gZWFzeSB0
byBnZXQgaW4uCgpSb3NzCgo+IAo+IFJlZ2FyZHMsCj4gU2VyZ2lpCj4gCj4gT24gVHVlLCBTZXAg
MTcsIDIwMjQgYXQgMTE6MDY6NTFBTSAtMDcwMCwgUm9zcyBQaGlsaXBzb24gdmlhIEdydWItZGV2
ZWwgd3JvdGU6Cj4+IE9uIDgvMjYvMjQgNTo0NCBBTSwgU2VyZ2lpIERteXRydWsgd3JvdGU6Cj4+
PiBGcm9tOiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgo+Pj4KPj4+IFRo
ZSBmdW5jdGlvbnMgY2FsY3VsYXRlIGxvd2VzdCBhbmQgaGlnaGVzdCBhdmFpbGFibGUgUkFNCj4+
PiBhZGRyZXNzZXMgcmVzcGVjdGl2ZWx5Lgo+Pj4KPj4+IEJvdGggZnVuY3Rpb25zIGFyZSBuZWVk
ZWQgdG8gY2FsY3VsYXRlIFBNUiBib3VuZGFyaWVzIGZvcgo+Pj4gSW50ZWwgVFhUIHNlY3VyZSBs
YXVuY2hlciBpbnRyb2R1Y2VkIGJ5IHN1YnNlcXVlbnQgcGF0Y2hlcy4KPj4KPj4gQWZ0ZXIgZGlz
Y3Vzc2luZyB0aGlzIHdlIHRoaW5rIHRoZSBiZXN0IGNvdXJzZSBvZiBhY3Rpb24gaXMgdG8gc3Vi
bWl0IHRoZQo+PiBmaXJzdCA3IHBhdGNoZXMgc3RhbmRhbG9uZSAoYWxzbyBzZWUgbXkgcmVzcG9u
c2UgdG8gcGF0Y2ggMTEgdGhhdCBpcwo+PiBjb21pbmcpLiBGb3IgdGhpcyBwYXRjaCBJIHdvdWxk
IGp1c3QgcmVtb3ZlIHRoZSBsYXN0IHNlbnRlbmNlIGFib3V0IFRYVCBzbwo+PiBpdCBpcyBub3Qg
dGllZCB0byB0aGUgRFJUTSB3b3JrLgo+Pgo+PiBUaGVuIHlvdSBjYW4gc3VibWl0IHRoaXMgc2V0
ICh3aXRoIHRoZSBjb3VwbGUgb2YgdGhlIGNoYW5nZXMgSSBzdWdnZXN0ZWQKPj4gZWFybGllcikg
YW5kIHdlIGNhbiBtb3JlIGVhc2lseSBnZXQgdGhpcyBwYXJ0IGluLgo+Pgo+PiBUaGFua3MKPj4g
Um9zcwo+Pgo+Pj4KPj4+IFNpZ25lZC1vZmYtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVy
QG9yYWNsZS5jb20+Cj4+PiAtLS0KPj4+ICAgIGdydWItY29yZS9tbWFwL21tYXAuYyB8IDgzICsr
KysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysKPj4+ICAgIGluY2x1ZGUv
Z3J1Yi9tZW1vcnkuaCB8ICAzICsrCj4+PiAgICAyIGZpbGVzIGNoYW5nZWQsIDg2IGluc2VydGlv
bnMoKykKPj4+Cj4+PiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL21tYXAvbW1hcC5jIGIvZ3J1Yi1j
b3JlL21tYXAvbW1hcC5jCj4+PiBpbmRleCBjOGM4MzEyYzUuLjgwZDZjNjBiOCAxMDA2NDQKPj4+
IC0tLSBhL2dydWItY29yZS9tbWFwL21tYXAuYwo+Pj4gKysrIGIvZ3J1Yi1jb3JlL21tYXAvbW1h
cC5jCj4+PiBAQCAtMjYsNiArMjYsNyBAQAo+Pj4gICAgI2luY2x1ZGUgPGdydWIvY29tbWFuZC5o
Pgo+Pj4gICAgI2luY2x1ZGUgPGdydWIvZGwuaD4KPj4+ICAgICNpbmNsdWRlIDxncnViL2kxOG4u
aD4KPj4+ICsjaW5jbHVkZSA8Z3J1Yi9zYWZlbWF0aC5oPgo+Pj4gICAgR1JVQl9NT0RfTElDRU5T
RSAoIkdQTHYzKyIpOwo+Pj4gQEAgLTM0Myw2ICszNDQsODggQEAgZ3J1Yl9tbWFwX3VucmVnaXN0
ZXIgKGludCBoYW5kbGUpCj4+PiAgICAjZW5kaWYgLyogISBHUlVCX01NQVBfUkVHSVNURVJfQllf
RklSTVdBUkUgKi8KPj4+ICt0eXBlZGVmIHN0cnVjdAo+Pj4gK3sKPj4+ICsgIGdydWJfdWludDY0
X3QgYWRkcjsKPj4+ICsgIGdydWJfdWludDY0X3QgbGltaXQ7Cj4+PiArfSBhZGRyX2xpbWl0X3Q7
Cj4+PiArCj4+PiArLyogSGVscGVyIGZvciBncnViX21tYXBfZ2V0X2xvd2VzdCgpLiAqLwo+Pj4g
K3N0YXRpYyBpbnQKPj4+ICtsb3dlc3RfaG9vayAoZ3J1Yl91aW50NjRfdCBhZGRyLCBncnViX3Vp
bnQ2NF90IHNpemUsIGdydWJfbWVtb3J5X3R5cGVfdCB0eXBlLAo+Pj4gKyAgICAgICAgICAgICB2
b2lkICpkYXRhKQo+Pj4gK3sKPj4+ICsgIGFkZHJfbGltaXRfdCAqYWwgPSBkYXRhOwo+Pj4gKyAg
Z3J1Yl91aW50NjRfdCBlbmQ7Cj4+PiArCj4+PiArICBpZiAodHlwZSAhPSBHUlVCX01FTU9SWV9B
VkFJTEFCTEUpCj4+PiArICAgIHJldHVybiAwOwo+Pj4gKwo+Pj4gKyAgaWYgKGdydWJfYWRkIChh
ZGRyLCBzaXplLCAmZW5kKSkKPj4+ICsgICAgcmV0dXJuIDA7Cj4+PiArCj4+PiArICBpZiAoYWRk
ciA+PSBhbC0+bGltaXQpCj4+PiArICAgIGFsLT5hZGRyID0gZ3J1Yl9taW4gKGFsLT5hZGRyLCBh
ZGRyKTsKPj4+ICsKPj4+ICsgIGlmICgoYWRkciA8IGFsLT5saW1pdCkgJiYgKGVuZCA+IGFsLT5s
aW1pdCkpCj4+PiArICAgIGFsLT5hZGRyID0gYWwtPmxpbWl0Owo+Pj4gKwo+Pj4gKyAgcmV0dXJu
IDA7Cj4+PiArfQo+Pj4gKwo+Pj4gKy8qCj4+PiArICogVGhpcyBmdW5jdGlvbiBjYWxjdWxhdGVz
IGxvd2VzdCBhdmFpbGFibGUgUkFNIGFkZHJlc3MgdGhhdCBpcyBhdCBvciBhYm92ZQo+Pj4gKyAq
IHRoZSBwYXNzZWQgbGltaXQuICBJZiBubyBSQU0gZXhpc3RzIGFib3ZlIHRoZSBsaW1pdCwgfjAg
aXMgcmV0dXJuZWQuCj4+PiArICovCj4+PiArZ3J1Yl91aW50NjRfdAo+Pj4gK2dydWJfbW1hcF9n
ZXRfbG93ZXN0IChncnViX3VpbnQ2NF90IGxpbWl0KQo+Pj4gK3sKPj4+ICsgIGFkZHJfbGltaXRf
dCBhbCA9IHt+MCwgbGltaXR9Owo+Pj4gKwo+Pj4gKyAgZ3J1Yl9tbWFwX2l0ZXJhdGUgKGxvd2Vz
dF9ob29rLCAmYWwpOwo+Pj4gKwo+Pj4gKyAgcmV0dXJuIGFsLmFkZHI7Cj4+PiArfQo+Pj4gKwo+
Pj4gKy8qIEhlbHBlciBmb3IgZ3J1Yl9tbWFwX2dldF9oaWdoZXN0KCkuICovCj4+PiArc3RhdGlj
IGludAo+Pj4gK2hpZ2hlc3RfaG9vayAoZ3J1Yl91aW50NjRfdCBhZGRyLCBncnViX3VpbnQ2NF90
IHNpemUsIGdydWJfbWVtb3J5X3R5cGVfdCB0eXBlLAo+Pj4gKyAgICAgICAgICAgICAgdm9pZCAq
ZGF0YSkKPj4+ICt7Cj4+PiArICBhZGRyX2xpbWl0X3QgKmFsID0gZGF0YTsKPj4+ICsgIGdydWJf
dWludDY0X3QgZW5kOwo+Pj4gKwo+Pj4gKyAgaWYgKHR5cGUgIT0gR1JVQl9NRU1PUllfQVZBSUxB
QkxFKQo+Pj4gKyAgICByZXR1cm4gMDsKPj4+ICsKPj4+ICsgIGlmIChncnViX2FkZCAoYWRkciwg
c2l6ZSwgJmVuZCkpCj4+PiArICAgIHJldHVybiAwOwo+Pj4gKwo+Pj4gKyAgaWYgKGVuZCA8IGFs
LT5saW1pdCkKPj4+ICsgICAgYWwtPmFkZHIgPSBncnViX21heCAoYWwtPmFkZHIsIGVuZCk7Cj4+
PiArCj4+PiArICBpZiAoKGFkZHIgPCBhbC0+bGltaXQpICYmIChlbmQgPj0gYWwtPmxpbWl0KSkK
Pj4+ICsgICAgYWwtPmFkZHIgPSBhbC0+bGltaXQ7Cj4+PiArCj4+PiArICByZXR1cm4gMDsKPj4+
ICt9Cj4+PiArCj4+PiArLyoKPj4+ICsgKiBUaGlzIGZ1bmN0aW9uIGNhbGN1bGF0ZXMgaGlnaGVz
dCBhdmFpbGFibGUgUkFNIGFkZHJlc3MgdGhhdCBpcyBiZWxvdyB0aGUKPj4+ICsgKiBwYXNzZWQg
bGltaXQuICBSZXR1cm5lZCBhZGRyZXNzIGlzIGVpdGhlciBvbmUgYnl0ZSBhZnRlciBsYXN0IGJ5
dGUgb2YgUkFNIG9yCj4+PiArICogZXF1YWwgdG8gbGltaXQsIHdoaWNoZXZlciBpcyBsb3dlci4g
IElmIG5vIFJBTSBleGlzdHMgYmVsb3cgbGltaXQsIDAgaXMKPj4+ICsgKiByZXR1cm5lZC4KPj4+
ICsgKi8KPj4+ICtncnViX3VpbnQ2NF90Cj4+PiArZ3J1Yl9tbWFwX2dldF9oaWdoZXN0IChncnVi
X3VpbnQ2NF90IGxpbWl0KQo+Pj4gK3sKPj4+ICsgIGFkZHJfbGltaXRfdCBhbCA9IHswLCBsaW1p
dH07Cj4+PiArCj4+PiArICBncnViX21tYXBfaXRlcmF0ZSAoaGlnaGVzdF9ob29rLCAmYWwpOwo+
Pj4gKwo+Pj4gKyAgcmV0dXJuIGFsLmFkZHI7Cj4+PiArfQo+Pj4gKwo+Pj4gICAgI2RlZmluZSBD
SFVOS19TSVpFCTB4NDAwCj4+PiAgICBzdHJ1Y3QgYmFkcmFtX2VudHJ5IHsKPj4+IGRpZmYgLS1n
aXQgYS9pbmNsdWRlL2dydWIvbWVtb3J5LmggYi9pbmNsdWRlL2dydWIvbWVtb3J5LmgKPj4+IGlu
ZGV4IDZkYTExNGExYi4uOGYyMmY3NTI1IDEwMDY0NAo+Pj4gLS0tIGEvaW5jbHVkZS9ncnViL21l
bW9yeS5oCj4+PiArKysgYi9pbmNsdWRlL2dydWIvbWVtb3J5LmgKPj4+IEBAIC02OSw2ICs2OSw5
IEBAIHZvaWQgKmdydWJfbW1hcF9tYWxpZ25fYW5kX3JlZ2lzdGVyIChncnViX3VpbnQ2NF90IGFs
aWduLCBncnViX3VpbnQ2NF90IHNpemUsCj4+PiAgICB2b2lkIGdydWJfbW1hcF9mcmVlX2FuZF91
bnJlZ2lzdGVyIChpbnQgaGFuZGxlKTsKPj4+ICtleHRlcm4gZ3J1Yl91aW50NjRfdCBncnViX21t
YXBfZ2V0X2xvd2VzdCAoZ3J1Yl91aW50NjRfdCBsaW1pdCk7Cj4+PiArZXh0ZXJuIGdydWJfdWlu
dDY0X3QgZ3J1Yl9tbWFwX2dldF9oaWdoZXN0IChncnViX3VpbnQ2NF90IGxpbWl0KTsKPj4+ICsK
Pj4+ICAgICNpZm5kZWYgR1JVQl9NTUFQX1JFR0lTVEVSX0JZX0ZJUk1XQVJFCj4+PiAgICBzdHJ1
Y3QgZ3J1Yl9tbWFwX3JlZ2lvbgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpo
dHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
