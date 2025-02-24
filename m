Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0FBC5C021A4
	for <grub-devel@archiver.kernel.org>; Mon, 24 Feb 2025 19:20:04 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tmdzh-00088D-M0; Mon, 24 Feb 2025 14:19:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.philipson@oracle.com>)
 id 1tmdzf-00087p-1f
 for grub-devel@gnu.org; Mon, 24 Feb 2025 14:19:55 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.philipson@oracle.com>)
 id 1tmdzc-0007dM-Q1
 for grub-devel@gnu.org; Mon, 24 Feb 2025 14:19:54 -0500
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51OIfbJO023330;
 Mon, 24 Feb 2025 19:19:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 corp-2023-11-20; bh=E3j+It22sw9cJ50pJkqnB4kOONeKWGn6me++NzYl2gI=; b=
 d83NPRv6WusqvotI/GOZCJMfM6eh2hT5lm1N1/0rjAYaVdNETgTOtA67JqaFvPdL
 aHEyUFF1SQ0CbduefiPHzenekpmSsmb+e7cymyya5aD565Os+m3d2x56G/rIcK1T
 mdaq0q2Hxa09rR9t1taWDmKOkCIll+o4ikD8tkUllkN4urSNpYJ3HVS/qGsAyZji
 xyyA37CN80quLyzz1ZMYcBxzFZ3YGjYSLXGaqVKLy5fPq6dYCoPv4e/x6mOKSnLQ
 63I632IrtWHQ0559I0ZdL1266nKD0Tvv7Fv4xCxLGQbydSuNuy5zYyd3t2hgsVdx
 JHg5CvuU0Bn3M9YQh2PgeA==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 44y5c2beek-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 24 Feb 2025 19:19:42 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 51OJ0apJ025310; Mon, 24 Feb 2025 19:19:41 GMT
Received: from nam04-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam04lp2044.outbound.protection.outlook.com [104.47.73.44])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 44y51en6bs-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 24 Feb 2025 19:19:41 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OmaVlJLRJemf7OtL/TubJvmgC7KAFDtA33jO6ExRtvNenxNBiNs/SF5fUD2zZwj3giYNuFRIEcEiYpCOS7lGZzVzeuF6yGvBqSTBk2wsiNn0GIG8zAEyT8mXbSZjrtsp2OD++BfrmJtAPr8s6CW2Z8QUuCL58hM0YDXDUA0JPNPPHWFq2a1m19lIeoffXwbntttdmd4NgHxbCRk7/o5/khcWcfCjKfOWWiby3fepO8nGDSET2Ud/YRxkACeda1vCP25j2bIPygxLlq95upNBQ2OSY8YxzFvbx+K/FrOsYq1if1I9/yEgAi3854PkH4i17okK6QQUZAZV+YqJgcUB2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=E3j+It22sw9cJ50pJkqnB4kOONeKWGn6me++NzYl2gI=;
 b=RDVJfTG0fxdyh/aJ/Xr9Wlplt3nJu8B2DhgctsJxZik5JTc9rIf2BUJ39tRLLPK08e0ue79ll0scP0J2OmvfS6MX/eiyC4E+eqbuifrBKBCY4gO02GsQUo4jnrdm1GirrrpTCk7F0imefUJRkGhXStWQUWBg+Vu9xGBV8+gDsbIF5VlE9bgcwLeQiWkPXOHsas/WONYJiJXuRFjV553WNZSWPHkvM2NrKm7wpsR3xIVo4Nn1hj355us4/kIZSUyY/4pDCrJdoXnAiB6WwXQehdgYfeNFf6z6Jy7KUJCM4y/M65vnswE/q+2rwyVVIzXe6gFJZsvfJ5DmGYOWp5nSoQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=E3j+It22sw9cJ50pJkqnB4kOONeKWGn6me++NzYl2gI=;
 b=htWXsXMbaFYvMylcxdXCxVrOJcPJ1iFFgecMw1be6/YJIVYBv/6DMltHhov4ri8hdk6s3EcJwjr/k9C41uEugafDL5zXMq+/kwamOlu6nJwYh3kclyC8IU2MdPSBvJJ6HGfgq9m8el+n5PzHZfqvHHeAtrlcmXB1S/ZIeTd1m3U=
Received: from DS0PR10MB7224.namprd10.prod.outlook.com (2603:10b6:8:f5::14) by
 CH0PR10MB5129.namprd10.prod.outlook.com (2603:10b6:610:d8::12) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.8466.21; Mon, 24 Feb 2025 19:19:35 +0000
Received: from DS0PR10MB7224.namprd10.prod.outlook.com
 ([fe80::c57:383f:cfb2:47f8]) by DS0PR10MB7224.namprd10.prod.outlook.com
 ([fe80::c57:383f:cfb2:47f8%4]) with mapi id 15.20.8466.016; Mon, 24 Feb 2025
 19:19:35 +0000
Message-ID: <86a2fbcb-d73f-45a3-89c1-2f43fe3c5683@oracle.com>
Date: Mon, 24 Feb 2025 11:19:33 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/3] blsuki: Check for mounted /boot in emu
To: Alec Brown <alec.r.brown@oracle.com>, grub-devel@gnu.org
References: <20250214164045.1238572-1-alec.r.brown@oracle.com>
 <20250214164045.1238572-3-alec.r.brown@oracle.com>
Content-Language: en-US
In-Reply-To: <20250214164045.1238572-3-alec.r.brown@oracle.com>
X-ClientProxiedBy: BYAPR08CA0041.namprd08.prod.outlook.com
 (2603:10b6:a03:117::18) To DS0PR10MB7224.namprd10.prod.outlook.com
 (2603:10b6:8:f5::14)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR10MB7224:EE_|CH0PR10MB5129:EE_
X-MS-Office365-Filtering-Correlation-Id: c78d4dab-ab3b-4c36-0f80-08dd55082c87
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?VVA3MW55OG8zWnppbW41YSsxOTlSTzhla0paOFg5cWpnR29JV3FTaUY2Wlo0?=
 =?utf-8?B?K2hIQkcyaDNPS0VCZElTT2p6b3M5bXZRb0xLQWxoQWRkVXBqRUExektDUlhs?=
 =?utf-8?B?ZlBzK1c1bDhOTnNvSWhGd3M2UTFrNHhnRVUzZEN0bnRWNm1EandETnFuZ2Yw?=
 =?utf-8?B?dFVJRnVvc3lCK1RvT3FDY1VZVXE2QVlLa2lyRFFxQjVWYzB3dElISUE5TWow?=
 =?utf-8?B?NXVKMDhXTTl0Nk1QcUp2WXVkS3lCTWNvS3dsTGJ6RlkyWHorR2N5TklxUzJp?=
 =?utf-8?B?L1pHSnBIZnZhRGpIZ2dWZmhNUEo5V2N2QVBjVlFJTmFCamRWd243MEVTRVNP?=
 =?utf-8?B?M2pPSXNrcThQd0RmTWhrRDJidEtzWXJQVldVVTZ0K0xUUUZITFlyMXdTR1FS?=
 =?utf-8?B?S2MzRXZBU0J6NkdQZkJ5ZlZLT3lnOTRESU4zTlBDTEFPaTAvVTRMVDFud3VY?=
 =?utf-8?B?bGN6WENZQ1NWbWdCa21LZE9zQnRkd0pqRG9ja0cycmRVRC95QWV1VnNRbm5o?=
 =?utf-8?B?c2NrbnB3U01oa3JEUGxDdytUdmR6MjNkM2g4TlMwWHpNckVFbmhCYzY2aWI5?=
 =?utf-8?B?dlRPZ0J2YW5JT3hkSFRiQ2JTMDBjY3lobXUveTlkZWlnRTU2WTJyWjczdnYx?=
 =?utf-8?B?MkczYmNHbXVEeEQyMkpXV3hKQk1Jc1pzUlRMSlp5SkhVeGFDOHZRWU9OMTIv?=
 =?utf-8?B?VWZYc3F1cmxWbnFhKzJvTWhtVzRUVDNzTVQxN29VS2M1QXhEazFTbXBaNGJK?=
 =?utf-8?B?L0RIaWMvdjE1Z09VaWg1NkJ4blAwYW1Mb28ybmVSSEZmWFBocW1rM01SNUp4?=
 =?utf-8?B?ZWxxK1o3L05wN3lmRGUxUS9BTTkrOXJQYzRhUlBPczYyZGtiRnI1SHhiVDhL?=
 =?utf-8?B?emRNWXVmWE1XN0IwTGtaMkJZbUhpdTE1YmEzOFM4ZWx3dC95bkw2ZzlnZUNw?=
 =?utf-8?B?bno4OGZydEdyYmw3dVNXQzZOT0svNFFqV1FRcVZjM2xYMjhMWklLalNUZXpW?=
 =?utf-8?B?b2Rab3M0VlBnS0VYTHlaNDdVWlNMYm9oUFVDc2VCUGgzUEhyRzgvcjFVSVRW?=
 =?utf-8?B?ZzF3bUhsKzdmQjJwSGI5OVB4RUkwRlZuQ3Y3WFdaNFJQUDI0NG9abzZxSHpo?=
 =?utf-8?B?MXNnUDNJYis1S1U0VW9qUzRUK1Y4dUh3STl4cEYxOE13UWJwSFVWZXdla3VZ?=
 =?utf-8?B?UFpxTXhPREZhQnNSTVdoTGFxQW5TWTBTZ1l6Lyt0WGg1Q3VRY2laQURPdHdD?=
 =?utf-8?B?MmI3dTViSlRscGdGOHFZcW81bi9vRnlMZEtXMHZhNTg5TlJ6aVpIa01mZ2tx?=
 =?utf-8?B?TlBxa2VUNWxKRHFxZVlUTTBoa3I0TmttL1h1bzdjeFhOZFpmaW5LZnFHTjl4?=
 =?utf-8?B?QkVQV1NiR1dzMmNJd2FSdGltL2ZrNFAzK0lOa1EwekFGdjh6RXRiaFB3VmZn?=
 =?utf-8?B?a0VubEVWUXEvaXlrMFpsWDhuTlFBK0tncHZlQlJTaHVYRjMzU0V0TkVGUEEx?=
 =?utf-8?B?NytyeVdyYlZ3WERFOWlyaXlUOFdWVVhFd0ZkYlJNbmRRSitwZEhXZHNLVlpV?=
 =?utf-8?B?cTE4c3NOQlNSaTZzZ2I3VGt3VFZSczM0SjB6Tnk5ZVBUUVlMK2tZaHoyRHdp?=
 =?utf-8?B?SHMzSHVKd0VlQzNUQ1dNUVpySWFGZkVaZEd4c3hIQkV3ZHdyTVFjek0rdit0?=
 =?utf-8?B?ZDFqTXJRekxCaFdLRWpSOE53UmMramlMUWJIQlM2c3hYWm55L0RuYUN6TnZ1?=
 =?utf-8?B?d0FHNG16a3BIZ1JMbHMvQTVTWlpQMmttKzNOYmRtWXdYSCtSQk40UTVYbEhh?=
 =?utf-8?B?UDEyOHJBdGx1T0tUc1UwblIvUUtid3JWdWNPY2FuT2pKWTE1NEZpYXVKYUxr?=
 =?utf-8?Q?XkcdnBHL7ZIEP?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR10MB7224.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MDJnczI5MjQ4ekFxRzI3TUFqVlhacjB6QVpyOVNKcEhEQWtuMm85VFR6M3ha?=
 =?utf-8?B?dGxyRTdvalE1RE56d1pvOUJFTm5mVFFkVUdocytGeXdHY1htNlE2WmZ0NGtB?=
 =?utf-8?B?L0hqVlNyYm5qYWwvQzlXK2tTMTM1QjJFNU9QWkVvdHpUWmJMc3lYd0Ywbit1?=
 =?utf-8?B?bHR4bGVrMXBybWorbHg1Mko0bGdFbDZDTER0R2hlSFRFdGYzd29UQnQ3Mzdn?=
 =?utf-8?B?WDExRXM0RWI1ak5Fb293cStkMncvZmFZY044ekVOSWU3Ky9BaXhidVh6ZG50?=
 =?utf-8?B?SU8ySC9SQkhpeDg2SndIb09meklPbG1wOTBnaXp2STVPd1pUTUVBR3dKZVVj?=
 =?utf-8?B?RGV6eVNrV20zelRoVjU0dUlnekRMRlpjUFQrZUhIUlhvc3VNV0ZkKzc1TmY5?=
 =?utf-8?B?WWtuRkZ4U1FkbWJITS9Qb1pzQ2MvclNTREFhMjBWOCtVRitSeld2SVRmNmxB?=
 =?utf-8?B?dDdsQnlzZk8yUGcwWFY2WkRTbmRyUlE3MmpkSFpGTzRXUzN1azRGQ3VwVjd4?=
 =?utf-8?B?V29wYllVWWdOcW0zM3NFWDcvWE1MYWFOSFl6NXNqS3lCZGtNbFZzdGs5cnNV?=
 =?utf-8?B?SklhL2FZYXR2RW1IN1lRTFAzYnBReklpVkZFQjdaZ3N4NnFsU0tEUEhId0VR?=
 =?utf-8?B?S0xyRjUwa3pnallDeldJNEdCMC9YaHh6YjBNcjcvV09FanI3UU1HK21ldjZo?=
 =?utf-8?B?MkNkVmpuWEgrcFRoZFEwZ3QrYU9KSzI3TmRvSDRRc2RzR1BoMGlzNjRILzU4?=
 =?utf-8?B?c3h2WFZDWDBIMGlpb3hqcmJjVGRaOU1VeWlBOXRLekhkR0RPK2h6cW9neUZv?=
 =?utf-8?B?aWwxOWw1QStyZ1ZxNDY1dG9Wa2FTeWYyQkM4c0JuY1N1MmlQOTZMdnJjNjE1?=
 =?utf-8?B?NjllSjhwMGorYTVyM2p0SjNqR21LSG12RVB1S3VyWmtocis2TGhnbDh3WG9P?=
 =?utf-8?B?RjdJOTFTNGEvSGtkRTY0ZVdldGV3RW96a1E3ZUxFaHE0czZVNDhScG9wcGRC?=
 =?utf-8?B?UXQwZGNRY2xmcExzSFUvUXFqMXZ3bjFSWlN0VXhpcCtNV3EvTkFEVy9tR1RQ?=
 =?utf-8?B?L0FwMGZLeC9wa1lidXVNdGxFR3V6QVNnTW9tVThEYXJWdDhkZmFxcitteHQ5?=
 =?utf-8?B?a1BpZDRmWTZLb25oTW1tRnBoV2EzeGVZZUd0YjVVRGtLODNGODdmbFlBcGl5?=
 =?utf-8?B?ZzAwb1BqU3ZLWG5BN2V6aExqbUhyakpWbDJCNkNvRDd6Q3lRYk1NT1E1QVRi?=
 =?utf-8?B?UEZxVjIwQXBhVkJ2RXJHRkxYK3NUOWRUMUVGK2V0U1pBKzNRM240RERyYm9K?=
 =?utf-8?B?L2hKOU5mTWhieDBhZ3Rrak9NRVJpbG0xTGdjV1FudzA4SDFaRnRITlBKMTl5?=
 =?utf-8?B?MEhOMnJoSGZWbEZ6ZmtZU0hFblFoOWpXOVVoakc0KzNMc01iTzA0NElQcm5z?=
 =?utf-8?B?R3FpMnNCcllMSDJUWmlFcElra1BHL2pYWGRuaTQxS1E5endWWkd4d1FyQWpB?=
 =?utf-8?B?QWREQmlIb2JhRkY0d29IOFlIelA4RlhHZEkyUUhJZFBqWjI1L2NHOFlVNkNq?=
 =?utf-8?B?TWdIckErOTlwWldlMHZmYVdTK1Y2ZERuM3hveU5qRUFxT1g3UDF2UVB3ZzFh?=
 =?utf-8?B?c0VERVdJS3ZadmJlb0VDNFJ1VnBuOXVRRk1mclM2RnZHMEhMUTQ0RS9yOXg3?=
 =?utf-8?B?dzl6OWpFcWwzWHZrNkZrTWZlaEY2WGdVanZqeGxhcjN6Slc4cXdZR1hnYVF0?=
 =?utf-8?B?N3hRT2loMjQ0VkIzZkVjSU9KbnZkQko4Z3lubWJUSnM1TjdnY0FmT0xYVXN2?=
 =?utf-8?B?ejF4TXEvZ1pnKzM5M0NJYVJiTjNxOG1jOHFoTmxnSVNpYnZ2TnJodUlza1ZE?=
 =?utf-8?B?Y0FDS3JMWFpPOE5uMnh4M280bTZSOTdSVU1tOEdyM1hscDZtQXpqQ2NDZmtV?=
 =?utf-8?B?RWRIWW9sL29SUE1tZjVsT01yRHhwK2xmNTJUb0hPY2owWXdRNThEYTNRYkxk?=
 =?utf-8?B?SE9nUkNmNC9UMGdMa3N2OFZyeXZKUmxhMXdTUGJkQUxyWm5aWnRuRE42ZmZI?=
 =?utf-8?B?K3BOTFViQzFBYmM2Y0FZd3RJcWxuQUpiYXlBTlRqelBjYlg3eUpuTFQ3SFdQ?=
 =?utf-8?B?Z296SER4bFlaZ1M1RW5ZZ2hldTdnMUVCWmZLZmdCR3ZFd0JNWHJJcHZ0V3lG?=
 =?utf-8?B?OXc9PQ==?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: Z9apK/3CApcg/Edan4D2Xf4yeZf/u/4yBQM2o9ufs13Az7ncDFo8P3eAzahLGzfBf/AIuLuOEM/AcEtnASvBEDjs9im7BxmKxSGHeFXHgEOtNA9mPOR4uFdD+auiU8IN1mphyUp5rqduTiza6m9duiKZMjOhdbiE2l7Hn0XyeD2fHfrHvf6xGYS91Z98LOkT47jYDHJfiJNWrDdSNjdPlnPjidgTpnE0XLK5vSGCYh7BOTSJ2eZqtcp9hrx8Y/h1LajhclR5d5kj26KxTtRGdNZcxjej7Dwr1eAl4ednIFQIthf0OqlqM2P5i6/nHg2oSnCsMAAQcC0+LHae06lcFBHcS/iePRXiK+67m3xnFdxwCq8hK3l6LgudtEgR7s53HdfSvOjkL4pfc9k6gCwUw+RFrR7cFdLpKrLl4HsBB579Z23baHyQOfFBKrKaoiYcwJPNCuTdPwzfnxS4UfVCUtgnkY/bUd+TYt+FuqLIh81G0RxzFr35gvLCJ3TvXB9QTYm5/6raYLCpA1b9ZP6WAnh6rTDYc10Lk7wfQkktWTb6gR6q0TxdKX/HncGBU1DLdGgy4ahW1FVOZ4goZ8fLjd47AcOEg3xtojd9EjA0VjM=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c78d4dab-ab3b-4c36-0f80-08dd55082c87
X-MS-Exchange-CrossTenant-AuthSource: DS0PR10MB7224.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Feb 2025 19:19:35.3311 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gVCOUyzOvVOfdfCnj94t3Vl1aTfaSqJLh1/xa15vidnocDs+J8CFBGfdMwLcS85yEeBuuN+nuT8wRJNgqkwyKIWfz+kWc5mZFgWdrTIY43o=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR10MB5129
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-24_09,2025-02-24_02,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 spamscore=0 mlxlogscore=999
 phishscore=0 mlxscore=0 suspectscore=0 adultscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2502100000
 definitions=main-2502240124
X-Proofpoint-ORIG-GUID: 2noHpfRF9ZPoZ0OcAttTX4uiR2BMHII7
X-Proofpoint-GUID: 2noHpfRF9ZPoZ0OcAttTX4uiR2BMHII7
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=ross.philipson@oracle.com; helo=mx0b-00069f02.pphosted.com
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
From: Ross Philipson via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: ross.philipson@oracle.com, christopher.obbard@linaro.org,
 daniel.kiper@oracle.com, jan.setjeeilers@oracle.com, mate.kukri@canonical.com,
 pjones@redhat.com, 93sam@debian.org, phcoder@gmail.com
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gMi8xNC8yNSA4OjQwIEFNLCBBbGVjIEJyb3duIHdyb3RlOgo+IElycml0YXRpbmdseSwgQkxT
IGRlZmluZXMgcGF0aHMgcmVsYXRpdmVzIHRvIHRoZSBtb3VudHBvaW50IG9mIHRoZQo+IGZpbGVz
eXN0ZW0gd2hpY2ggY29udGFpbnMgaXRzIHNuaXBwZXRzLCBub3QgLyBvciBhbnkgb3RoZXIgZml4
ZWQKPiBsb2NhdGlvbi4gIFNvIGdydWIyLWVtdSBuZWVkcyB0byBrbm93IHdoZXRoZXIgL2Jvb3Qg
aXMgYSBzZXBhcmF0ZQo+IGZpbGVzeXNlbSBmcm9tIC8gYW5kIGNvbmRpdGlvbmFsbHkgcHJlcGVu
ZCBhIHBhdGguCj4gCj4gU2lnbmVkLW9mZi1ieTogUm9iYmllIEhhcndvb2QgPHJoYXJ3b29kQHJl
ZGhhdC5jb20+Cj4gU2lnbmVkLW9mZi1ieTogQWxlYyBCcm93biA8YWxlYy5yLmJyb3duQG9yYWNs
ZS5jb20+Cj4gLS0tCj4gICBncnViLWNvcmUvTWFrZWZpbGUuY29yZS5kZWYgICAgIHwgIDQgKysr
Cj4gICBncnViLWNvcmUvY29tbWFuZHMvYmxzdWtpLmMgICAgIHwgNTAgKysrKysrKysrKysrKysr
KysrKysrKysrKysrKystLS0tCj4gICBncnViLWNvcmUvb3NkZXAvbGludXgvZ2V0cm9vdC5jIHwg
IDggKysrKysrCj4gICBncnViLWNvcmUvb3NkZXAvdW5peC9nZXRyb290LmMgIHwgMTAgKysrKysr
Kwo+ICAgaW5jbHVkZS9ncnViL2VtdS9taXNjLmggICAgICAgICB8ICAyICstCj4gICA1IGZpbGVz
IGNoYW5nZWQsIDY4IGluc2VydGlvbnMoKyksIDYgZGVsZXRpb25zKC0pCj4gCj4gZGlmZiAtLWdp
dCBhL2dydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZiBiL2dydWItY29yZS9NYWtlZmlsZS5jb3Jl
LmRlZgo+IGluZGV4IDJjZjRlOTcwOC4uMWY4NjExMWFkIDEwMDY0NAo+IC0tLSBhL2dydWItY29y
ZS9NYWtlZmlsZS5jb3JlLmRlZgo+ICsrKyBiL2dydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZgo+
IEBAIC0zNjcsNiArMzY3LDEwIEBAIGtlcm5lbCA9IHsKPiAgICAgZW11ID0ga2Vybi9lbXUvY2Fj
aGVfcy5TOwo+ICAgICBlbXUgPSBrZXJuL2VtdS9ob3N0ZGlzay5jOwo+ICAgICBlbXUgPSBvc2Rl
cC91bml4L2hvc3RkaXNrLmM7Cj4gKyAgZW11ID0gb3NkZXAvcmVscGF0aC5jOwo+ICsgIGVtdSA9
IG9zZGVwL2dldHJvb3QuYzsKPiArICBlbXUgPSBvc2RlcC91bml4L2dldHJvb3QuYzsKPiArICBl
bXUgPSBvc2RlcC9kZXZtYXBwZXIvZ2V0cm9vdC5jOwo+ICAgICBlbXUgPSBvc2RlcC9leGVjLmM7
Cj4gICAgIGV4dHJhX2Rpc3QgPSBvc2RlcC91bml4L2V4ZWMuYzsKPiAgICAgZW11ID0gb3NkZXAv
ZGV2bWFwcGVyL2hvc3RkaXNrLmM7Cj4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9jb21tYW5kcy9i
bHN1a2kuYyBiL2dydWItY29yZS9jb21tYW5kcy9ibHN1a2kuYwo+IGluZGV4IDUyMDNlNDcwNy4u
OGEzYzU4MThmIDEwMDY0NAo+IC0tLSBhL2dydWItY29yZS9jb21tYW5kcy9ibHN1a2kuYwo+ICsr
KyBiL2dydWItY29yZS9jb21tYW5kcy9ibHN1a2kuYwo+IEBAIC0zMiwxMCArMzIsMTYgQEAKPiAg
ICNpbmNsdWRlIDxncnViL2xpYi9lbnZibGsuaD4KPiAgICNpbmNsdWRlIDxncnViL2xpYi92ZXJj
bXAuaD4KPiAgIAo+ICsjaWZkZWYgR1JVQl9NQUNISU5FX0VNVQo+ICsjaW5jbHVkZSA8Z3J1Yi9l
bXUvbWlzYy5oPgo+ICsjZGVmaW5lIEdSVUJfQk9PVF9ERVZJQ0UgIi9ib290Igo+ICsjZWxzZQo+
ICsjZGVmaW5lIEdSVUJfQk9PVF9ERVZJQ0UgIi8iCj4gKyNlbmRpZgo+ICsKPiAgIEdSVUJfTU9E
X0xJQ0VOU0UgKCJHUEx2MysiKTsKPiAgIAo+ICAgI2RlZmluZSBHUlVCX0JMU19DT05GSUdfUEFU
SCAiL2xvYWRlci9lbnRyaWVzLyIKPiAtI2RlZmluZSBHUlVCX0JPT1RfREVWSUNFICIvIgo+ICAg
Cj4gICBzdGF0aWMgY29uc3Qgc3RydWN0IGdydWJfYXJnX29wdGlvbiBvcHRbXSA9Cj4gICAgIHsK
PiBAQCAtNTQsOCArNjAsNDEgQEAgc3RydWN0IGtleXZhbAo+ICAgCj4gICBzdGF0aWMgZ3J1Yl9i
bHN1a2lfZW50cnlfdCAqZW50cmllcyA9IE5VTEw7Cj4gICAKPiArLyoKPiArICogQ2FjaGUgcHJv
YmluZyBpbiBmcm9iX2Jvb3RfZGV2aWNlKCkuICBVc2VkIGZvciBsaW51eCBlbnRyeSBhbHNvLgo+
ICsgKiBBbHdheXMgdHJ1ZSBpbiBub24tZW11LCBtZWFuaW5nIHRvIHByZWZpeCB0aGluZ3Mgd2l0
aCBHUlVCX0JPT1RfREVWSUNFLgo+ICsgKi8KPiArc3RhdGljIGludCBzZXBhcmF0ZV9ib290ID0g
LTE7Cj4gKwo+ICAgI2RlZmluZSBGT1JfQkxTVUtJX0VOVFJJRVModmFyKSBGT1JfTElTVF9FTEVN
RU5UUyAodmFyLCBlbnRyaWVzKQo+ICAgCj4gKy8qCj4gKyAqIEJMUyBhcHBlYXJzIHRvIG1ha2Ug
cGF0aHMgcmVsYXRpdmUgdG8gdGhlIGZpbGVzeXN0ZW0gdGhhdCBzbmlwcGV0cyBhcmUKPiArICog
b24sIG5vdCAvLiAgQXR0ZW1wdCB0byBjb3BlLgo+ICsgKi8KPiArc3RhdGljIGNoYXIgKmZyb2Jf
Ym9vdF9kZXZpY2UgKGNoYXIgKnRtcCkKCkkgbGlrZSB0aGUgbmFtZSBhbmQgYWxsIGJ1dCBmb3Ig
cHJvZHVjdGlvbiwgbWF5YmUgd2UgY2FuIGNvbWUgdXAgd2l0aCAKc29tZXRoaW5nIG90aGVyIHRo
YW4gImZyb2IiIGxpa2UgYmxzdWtpX3VwZGF0ZV9ib290X2RldmljZSAoKS4uLgoKT3RoZXJ3aXNl
IHRoaXMgcGF0Y2ggbG9va3MgZmluZSB0byBtZS4KClJvc3MKCj4gK3sKPiArI2lmZGVmIEdSVUJf
TUFDSElORV9FTVUKPiArICBjaGFyICpyZXQ7Cj4gKwo+ICsgIGlmIChzZXBhcmF0ZV9ib290ICE9
IC0xKQo+ICsgICAgZ290byBwcm9iZWQ7Cj4gKwo+ICsgIHNlcGFyYXRlX2Jvb3QgPSAwOwo+ICsK
PiArICByZXQgPSBncnViX21ha2Vfc3lzdGVtX3BhdGhfcmVsYXRpdmVfdG9faXRzX3Jvb3QgKEdS
VUJfQk9PVF9ERVZJQ0UpOwo+ICsKPiArICBpZiAocmV0ICE9IE5VTEwpCj4gKyAgICBzZXBhcmF0
ZV9ib290ID0gMTsKPiArCj4gKyBwcm9iZWQ6Cj4gKyAgaWYgKCFzZXBhcmF0ZV9ib290KQo+ICsg
ICAgcmV0dXJuIGdydWJfc3RwY3B5ICh0bXAsICIgIik7Cj4gKyNlbmRpZgo+ICsKPiArICByZXR1
cm4gZ3J1Yl9zdHBjcHkgKHRtcCwgIiAiIEdSVUJfQk9PVF9ERVZJQ0UpOwo+ICt9Cj4gKwo+ICAg
c3RhdGljIGludAo+ICAgYmxzdWtpX2FkZF9rZXl2YWwgKGdydWJfYmxzdWtpX2VudHJ5X3QgKmVu
dHJ5LCBjaGFyICprZXksIGNoYXIgKnZhbCkKPiAgIHsKPiBAQCAtNjgyLDcgKzcyMSw3IEBAIGNy
ZWF0ZV9lbnRyeSAoZ3J1Yl9ibHN1a2lfZW50cnlfdCAqZW50cnkpCj4gICAgICAgICBmb3IgKGkg
PSAwOyBlYXJseV9pbml0cmRzICE9IE5VTEwgJiYgZWFybHlfaW5pdHJkc1tpXSAhPSBOVUxMOyBp
KyspCj4gICAJewo+ICAgCSAgZ3J1Yl9kcHJpbnRmICgiYmxzdWtpIiwgImFkZGluZyBlYXJseSBp
bml0cmQgJXNcbiIsIGVhcmx5X2luaXRyZHNbaV0pOwo+IC0JICB0bXAgPSBncnViX3N0cGNweSAo
dG1wLCAiICIgR1JVQl9CT09UX0RFVklDRSk7Cj4gKwkgIHRtcCA9IGZyb2JfYm9vdF9kZXZpY2Ug
KHRtcCk7Cj4gICAJICB0bXAgPSBncnViX3N0cGNweSAodG1wLCBpbml0cmRfcHJlZml4KTsKPiAg
IAkgIHRtcCA9IGdydWJfc3RwY3B5ICh0bXAsIGVhcmx5X2luaXRyZHNbaV0pOwo+ICAgCSAgZ3J1
Yl9mcmVlIChlYXJseV9pbml0cmRzW2ldKTsKPiBAQCAtNjkxLDcgKzczMCw3IEBAIGNyZWF0ZV9l
bnRyeSAoZ3J1Yl9ibHN1a2lfZW50cnlfdCAqZW50cnkpCj4gICAgICAgICBmb3IgKGkgPSAwOyBp
bml0cmRzICE9IE5VTEwgJiYgaW5pdHJkc1tpXSAhPSBOVUxMOyBpKyspCj4gICAJewo+ICAgCSAg
Z3J1Yl9kcHJpbnRmICgiYmxzdWtpIiwgImFkZGluZyBpbml0cmQgJXNcbiIsIGluaXRyZHNbaV0p
Owo+IC0JICB0bXAgPSBncnViX3N0cGNweSAodG1wLCAiICIgR1JVQl9CT09UX0RFVklDRSk7Cj4g
KwkgIHRtcCA9IGZyb2JfYm9vdF9kZXZpY2UgKHRtcCk7Cj4gICAJICB0bXAgPSBncnViX3N0cGNw
eSAodG1wLCBpbml0cmRzW2ldKTsKPiAgIAl9Cj4gICAgICAgICB0bXAgPSBncnViX3N0cGNweSAo
dG1wLCAiXG4iKTsKPiBAQCAtNzM0LDcgKzc3Myw3IEBAIGNyZWF0ZV9lbnRyeSAoZ3J1Yl9ibHN1
a2lfZW50cnlfdCAqZW50cnkpCj4gICAgICAgICAgIH0KPiAgICAgICAgIHRtcCA9IGR0Owo+ICAg
ICAgICAgdG1wID0gZ3J1Yl9zdHBjcHkgKGR0LCAiZGV2aWNldHJlZSIpOwo+IC0gICAgICB0bXAg
PSBncnViX3N0cGNweSAodG1wLCAiICIgR1JVQl9CT09UX0RFVklDRSk7Cj4gKyAgICAgIHRtcCA9
IGZyb2JfYm9vdF9kZXZpY2UgKHRtcCk7Cj4gICAgICAgICBpZiAoYWRkX2R0X3ByZWZpeCA9PSB0
cnVlKQo+ICAgICAgICAgICB0bXAgPSBncnViX3N0cGNweSAodG1wLCBwcmVmaXgpOwo+ICAgICAg
ICAgdG1wID0gZ3J1Yl9zdHBjcHkgKHRtcCwgZGV2aWNldHJlZSk7Cj4gQEAgLTc1Myw3ICs3OTIs
OCBAQCBjcmVhdGVfZW50cnkgKGdydWJfYmxzdWtpX2VudHJ5X3QgKmVudHJ5KQo+ICAgCQkJImxp
bnV4ICVzJXMlcyVzXG4iCj4gICAJCQkiJXMlcyIsCj4gICAJCQlzYXZlZGVmYXVsdCA/ICJzYXZl
ZGVmYXVsdFxuIiA6ICIiLAo+IC0JCQlHUlVCX0JPT1RfREVWSUNFLCBjbGludXgsIG9wdGlvbnMg
PyAiICIgOiAiIiwgb3B0aW9ucyA/IG9wdGlvbnMgOiAiIiwKPiArCQkJc2VwYXJhdGVfYm9vdCA/
IEdSVUJfQk9PVF9ERVZJQ0UgOiAiIiwKPiArCQkJY2xpbnV4LCBvcHRpb25zID8gIiAiIDogIiIs
IG9wdGlvbnMgPyBvcHRpb25zIDogIiIsCj4gICAJCQlpbml0cmQgPyBpbml0cmQgOiAiIiwgZHQg
PyBkdCA6ICIiKTsKPiAgIAo+ICAgICBncnViX25vcm1hbF9hZGRfbWVudV9lbnRyeSAoYXJnYywg
YXJndiwgY2xhc3NlcywgaWQsIHVzZXJzLCBob3RrZXksIE5VTEwsIHNyYywgMCwgZW50cnkpOwo+
IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvb3NkZXAvbGludXgvZ2V0cm9vdC5jIGIvZ3J1Yi1jb3Jl
L29zZGVwL2xpbnV4L2dldHJvb3QuYwo+IGluZGV4IDdkZDc3NWQyYS4uMzdmNzE1NDY5IDEwMDY0
NAo+IC0tLSBhL2dydWItY29yZS9vc2RlcC9saW51eC9nZXRyb290LmMKPiArKysgYi9ncnViLWNv
cmUvb3NkZXAvbGludXgvZ2V0cm9vdC5jCj4gQEAgLTEzMSw2ICsxMzEsNyBAQCBzdHJ1Y3QgbW91
bnRpbmZvX2VudHJ5Cj4gICAgIGNoYXIgZnN0eXBlW0VTQ0FQRURfUEFUSF9NQVggKyAxXSwgZGV2
aWNlW0VTQ0FQRURfUEFUSF9NQVggKyAxXTsKPiAgIH07Cj4gICAKPiArI2lmZGVmIEdSVUJfVVRJ
TAo+ICAgc3RhdGljIGNoYXIgKioKPiAgIGdydWJfdXRpbF9yYWlkX2dldG1lbWJlcnMgKGNvbnN0
IGNoYXIgKm5hbWUsIGludCBib290YWJsZSkKPiAgIHsKPiBAQCAtMTkxLDYgKzE5Miw3IEBAIGdy
dWJfdXRpbF9yYWlkX2dldG1lbWJlcnMgKGNvbnN0IGNoYXIgKm5hbWUsIGludCBib290YWJsZSkK
PiAgIAo+ICAgICByZXR1cm4gZGV2aWNlbGlzdDsKPiAgIH0KPiArI2VuZGlmCj4gICAKPiAgIC8q
IFN0YXR0aW5nIHNvbWV0aGluZyBvbiBhIGJ0cmZzIGZpbGVzeXN0ZW0gYWx3YXlzIHJldHVybnMg
YSB2aXJ0dWFsIGRldmljZQo+ICAgICAgbWFqb3IvbWlub3IgcGFpciByYXRoZXIgdGhhbiB0aGUg
cmVhbCB1bmRlcmx5aW5nIGRldmljZSwgYmVjYXVzZSBidHJmcwo+IEBAIC01NzYsNiArNTc4LDcg
QEAgb3V0Ogo+ICAgICByZXR1cm4gcmV0Owo+ICAgfQo+ICAgCj4gKyNpZmRlZiBHUlVCX1VUSUwK
PiAgIHN0YXRpYyBjaGFyICoKPiAgIGdldF9tZGFkbV91dWlkIChjb25zdCBjaGFyICpvc19kZXYp
Cj4gICB7Cj4gQEAgLTYzMyw2ICs2MzYsNyBAQCBvdXQ6Cj4gICAKPiAgICAgcmV0dXJuIG5hbWU7
Cj4gICB9Cj4gKyNlbmRpZgo+ICAgCj4gICBzdGF0aWMgaW50Cj4gICBncnViX3V0aWxfaXNfaW1z
bSAoY29uc3QgY2hhciAqb3NfZGV2KQo+IEBAIC05NjUsNiArOTY5LDcgQEAgZ3J1Yl91dGlsX3Bh
cnRfdG9fZGlzayAoY29uc3QgY2hhciAqb3NfZGV2LCBzdHJ1Y3Qgc3RhdCAqc3QsCj4gICAgIHJl
dHVybiBwYXRoOwo+ICAgfQo+ICAgCj4gKyNpZmRlZiBHUlVCX1VUSUwKPiAgIHN0YXRpYyBjaGFy
ICoKPiAgIGdydWJfdXRpbF9nZXRfcmFpZF9ncnViX2RldiAoY29uc3QgY2hhciAqb3NfZGV2KQo+
ICAgewo+IEBAIC0xMDY3LDYgKzEwNzIsNyBAQCBncnViX3V0aWxfZ2V0X3JhaWRfZ3J1Yl9kZXYg
KGNvbnN0IGNoYXIgKm9zX2RldikKPiAgICAgfQo+ICAgICByZXR1cm4gZ3J1Yl9kZXY7Cj4gICB9
Cj4gKyNlbmRpZgo+ICAgCj4gICBlbnVtIGdydWJfZGV2X2Fic3RyYWN0aW9uX3R5cGVzCj4gICBn
cnViX3V0aWxfZ2V0X2Rldl9hYnN0cmFjdGlvbl9vcyAoY29uc3QgY2hhciAqb3NfZGV2KQo+IEBA
IC0xMDgzLDYgKzEwODksNyBAQCBncnViX3V0aWxfZ2V0X2Rldl9hYnN0cmFjdGlvbl9vcyAoY29u
c3QgY2hhciAqb3NfZGV2KQo+ICAgICByZXR1cm4gR1JVQl9ERVZfQUJTVFJBQ1RJT05fTk9ORTsK
PiAgIH0KPiAgIAo+ICsjaWZkZWYgR1JVQl9VVElMCj4gICBpbnQKPiAgIGdydWJfdXRpbF9wdWxs
X2RldmljZV9vcyAoY29uc3QgY2hhciAqb3NfZGV2LAo+ICAgCQkJICBlbnVtIGdydWJfZGV2X2Fi
c3RyYWN0aW9uX3R5cGVzIGFiKQo+IEBAIC0xMTM5LDYgKzExNDYsNyBAQCBncnViX3V0aWxfZ2V0
X2dydWJfZGV2X29zIChjb25zdCBjaGFyICpvc19kZXYpCj4gICAKPiAgICAgcmV0dXJuIGdydWJf
ZGV2Owo+ICAgfQo+ICsjZW5kaWYKPiAgIAo+ICAgY2hhciAqCj4gICBncnViX21ha2Vfc3lzdGVt
X3BhdGhfcmVsYXRpdmVfdG9faXRzX3Jvb3Rfb3MgKGNvbnN0IGNoYXIgKnBhdGgpCj4gZGlmZiAt
LWdpdCBhL2dydWItY29yZS9vc2RlcC91bml4L2dldHJvb3QuYyBiL2dydWItY29yZS9vc2RlcC91
bml4L2dldHJvb3QuYwo+IGluZGV4IGNkZTgyMWViOS4uY2UzZjhlNTA1IDEwMDY0NAo+IC0tLSBh
L2dydWItY29yZS9vc2RlcC91bml4L2dldHJvb3QuYwo+ICsrKyBiL2dydWItY29yZS9vc2RlcC91
bml4L2dldHJvb3QuYwo+IEBAIC0xNyw2ICsxNywxNCBAQAo+ICAgICovCj4gICAKPiAgICNpbmNs
dWRlIDxjb25maWcuaD4KPiArI3VuZGVmIF9HTF9JTkxJTkVfSEVBREVSX0JFR0lOCj4gKyN1bmRl
ZiBfR0xfSU5MSU5FX0hFQURFUl9FTkQKPiArI3VuZGVmIF9HTF9HTlVDX1BSRVJFUQo+ICsjdW5k
ZWYgX0dMX0FUVFJJQlVURV9DT0xECj4gKyN1bmRlZiBfR0xfQVRUUklCVVRFX0NPTlNUCj4gKyN1
bmRlZiBfR0xfQVRUUklCVVRFX0RFQUxMT0MKPiArI3VuZGVmIF9HTF9BVFRSSUJVVEVfRkFMTFRI
Uk9VR0gKPiArI3VuZGVmIF9HTF9BVFRSSUJVVEVfTUFMTE9DCj4gICAjaW5jbHVkZSA8Y29uZmln
LXV0aWwuaD4KPiAgIAo+ICAgI2luY2x1ZGUgPHN5cy9zdGF0Lmg+Cj4gQEAgLTU2Nyw2ICs1NzUs
NyBAQCBncnViX2d1ZXNzX3Jvb3RfZGV2aWNlcyAoY29uc3QgY2hhciAqZGlyX2luKQo+ICAgCj4g
ICAjZW5kaWYKPiAgIAo+ICsjaWZkZWYgR1JVQl9VVElMCj4gICB2b2lkCj4gICBncnViX3V0aWxf
cHVsbF9sdm1fYnlfY29tbWFuZCAoY29uc3QgY2hhciAqb3NfZGV2KQo+ICAgewo+IEBAIC02NjMs
NiArNjcyLDcgQEAgb3V0Ogo+ICAgICBmcmVlIChidWYpOwo+ICAgICBmcmVlICh2Z2lkKTsKPiAg
IH0KPiArI2VuZGlmCj4gICAKPiAgIC8qIFpGUyBoYXMgc2ltaWxhciBwcm9ibGVtcyB0byB0aG9z
ZSBvZiBidHJmcyAoc2VlIGFib3ZlKS4gICovCj4gICB2b2lkCj4gZGlmZiAtLWdpdCBhL2luY2x1
ZGUvZ3J1Yi9lbXUvbWlzYy5oIGIvaW5jbHVkZS9ncnViL2VtdS9taXNjLmgKPiBpbmRleCAwMTA1
Njk1NGIuLmJmYzFjYTU4YiAxMDA2NDQKPiAtLS0gYS9pbmNsdWRlL2dydWIvZW11L21pc2MuaAo+
ICsrKyBiL2luY2x1ZGUvZ3J1Yi9lbXUvbWlzYy5oCj4gQEAgLTM5LDcgKzM5LDcgQEAgdm9pZCBn
cnViX2ZpbmlfYWxsICh2b2lkKTsKPiAgIHZvaWQgZ3J1Yl9maW5kX3pwb29sX2Zyb21fZGlyIChj
b25zdCBjaGFyICpkaXIsCj4gICAJCQkgICAgICAgY2hhciAqKnBvb2xuYW1lLCBjaGFyICoqcG9v
bGZzKTsKPiAgIAo+IC1jaGFyICpncnViX21ha2Vfc3lzdGVtX3BhdGhfcmVsYXRpdmVfdG9faXRz
X3Jvb3QgKGNvbnN0IGNoYXIgKnBhdGgpCj4gK2NoYXIgKiBFWFBPUlRfRlVOQyhncnViX21ha2Vf
c3lzdGVtX3BhdGhfcmVsYXRpdmVfdG9faXRzX3Jvb3QpIChjb25zdCBjaGFyICpwYXRoKQo+ICAg
IFdBUk5fVU5VU0VEX1JFU1VMVDsKPiAgIGludAo+ICAgZ3J1Yl91dGlsX2RldmljZV9pc19tYXBw
ZWQgKGNvbnN0IGNoYXIgKmRldik7CgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3Jn
Cmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
