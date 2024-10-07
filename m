Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 728E3CFB453
	for <grub-devel@archiver.kernel.org>; Mon,  7 Oct 2024 19:06:05 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sxt2j-0008SE-Cw; Mon, 07 Oct 2024 15:05:17 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.philipson@oracle.com>)
 id 1sxt2g-0008RV-Om
 for grub-devel@gnu.org; Mon, 07 Oct 2024 15:05:14 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.philipson@oracle.com>)
 id 1sxt2e-0002XI-I4
 for grub-devel@gnu.org; Mon, 07 Oct 2024 15:05:14 -0400
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 497FMewc022959;
 Mon, 7 Oct 2024 19:05:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 corp-2023-11-20; bh=ZViVR+/vMyed0j0xgIZ2R2TbczOC0VX3QpKksnDQDsM=; b=
 abocjiGXCmfIN9ghoFQgZS3HjTXlVd+ioXPEzgQPvpxXPD8r7sBBhQ+agW012sAq
 9ixzWgcPFhWzUVVPWSC3w7ksOSSQmzoxgPnW/Oa8yI5qUi9B2RGNuBI5o+ZI1qgv
 IBziaVcVPYnP61hTRnGcoVuQV0cgVhPDbQzkgBGcELkYg9xOQJg6reZnUWEVBFG8
 /6jIrnPizZ5z1DNjwke/egpwdmehcp4b/ce60GzgtoAE6qYVl74mfUplwSQ85jHG
 XyCorHQSUH92T3OdbW5ECCdtlJs0mMHzXUT59r/2ITaLQBY7HFNwGo09iKuHNq+G
 M3i6bxoMAsb9mafQdLHhyQ==
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 42303yc65x-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 07 Oct 2024 19:05:09 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 497J4ioj003010; Mon, 7 Oct 2024 19:05:08 GMT
Received: from nam10-bn7-obe.outbound.protection.outlook.com
 (mail-bn7nam10lp2046.outbound.protection.outlook.com [104.47.70.46])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 422uwcfjg0-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 07 Oct 2024 19:05:08 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tG1Kb3AyNoUliG+aH8sE4uOf5baMwBRlS2G3GhRy06gyAjYt1cNBn+hETGoO/QUotVw0r4ZfDN92o6ml2d4DKJtz2hj72oXrx23ZvTB7//qEzz/LihkI6+tROFEOLkgYa+2L7wkQsm/UJGJsoJ1SLT3Of+uzQEOV0BcpxIJ1ZlhI6NWigwghZer+6gf84Zne8ErxwC0tt0MyyL3UCT+itBjkPDFHNcYBwIoWdFotHzgfWY3C3gyc/yyYgPWWPMKGWRHWzZvpjT5mFgAX+v2KQkf9Nn+FqzSLzfi9F4CBio73A9niRgXh49yMQq4PbkZ3GTmNjMfZh58Jw3oJ+xtJXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZViVR+/vMyed0j0xgIZ2R2TbczOC0VX3QpKksnDQDsM=;
 b=vSL6nJ5Yd0O9ST87DhS4Sya6bYgVnAyA8t8XCTm3igvnS98QSohEmwFrOvMWaut0ZJmkjhcjAGD5MR+4Mbvs/VNiXZ70e7KC5qd5q9KZgzKdg/UvFsMWD+X5F9Gb8P/iX6Kgi0EN4lHTjJ5i88Rlg9osZV0djKtXdyiey0XhGUh34f1LLZyr1abLMvqLYL2EgVc2ZZ953y0nvEEKLZ3e1MnPLc2Nilgzs02u1S2AXYhUDBL2KyEsJBnKAWqWHD2loShr5Fjbk7ChV+chMjVxWMgaEqri8A5GEnymlOxApPrPyd85gc/Cg7fvBjm0Z3iHMmlENFb+4vxH+0YxwKilGw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZViVR+/vMyed0j0xgIZ2R2TbczOC0VX3QpKksnDQDsM=;
 b=D8G7TUldkoxgRAiSW4cLdW3U7negvmw+NU0Y2yFbfuNdMCu4bKWvTVmUTN58UttAx5d88//M/rieDA0B3eK3o0I6SzqlStGoe9FOLTVU4e1jC+v2iD5ohuXjBqSLFi86aTuOJf3Skxa0I0jNyCSEM646R1fUz9b/jVOssgrTuFQ=
Received: from DS0PR10MB7224.namprd10.prod.outlook.com (2603:10b6:8:f5::14) by
 SA2PR10MB4554.namprd10.prod.outlook.com (2603:10b6:806:111::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8026.22; Mon, 7 Oct
 2024 19:05:06 +0000
Received: from DS0PR10MB7224.namprd10.prod.outlook.com
 ([fe80::c57:383f:cfb2:47f8]) by DS0PR10MB7224.namprd10.prod.outlook.com
 ([fe80::c57:383f:cfb2:47f8%7]) with mapi id 15.20.8026.020; Mon, 7 Oct 2024
 19:05:06 +0000
Message-ID: <f66a07f9-2f1d-4f37-b499-8cbd497a3909@oracle.com>
Date: Mon, 7 Oct 2024 12:05:03 -0700
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 09/17] commands: Pass "\x[[:hex:]][[:hex:]]" straight
 through unmolested.
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Leo Sandoval <lsandova@redhat.com>
References: <20241007181808.1407978-1-lsandova@redhat.com>
 <20241007181808.1407978-10-lsandova@redhat.com>
Content-Language: en-US
In-Reply-To: <20241007181808.1407978-10-lsandova@redhat.com>
X-ClientProxiedBy: MN0PR02CA0008.namprd02.prod.outlook.com
 (2603:10b6:208:530::10) To DS0PR10MB7224.namprd10.prod.outlook.com
 (2603:10b6:8:f5::14)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR10MB7224:EE_|SA2PR10MB4554:EE_
X-MS-Office365-Filtering-Correlation-Id: 13e73747-1303-431f-265c-08dce702f4c3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?N29sV2VuL0t1VlVOOC9XNDB5TUo1Tmh0U0NZSC9CVVczZ0R1Ymp2S0l4cW5U?=
 =?utf-8?B?QlpxMVpzTXl3cStTaExHcUQvVFlMMU1xcjBRUEJneGxGUHNqSHNvS2syRWhK?=
 =?utf-8?B?T1N5Y3lVamtCYVdrYlpYTjdrVElrU2NydW4xWE9qWG82R1pmb3AxL3BXekRm?=
 =?utf-8?B?UlNOMjFXeWQ2Y3E1R25lZnJSenNXOUxMa2ZVaVNTOHJWTWhZRXpGS2JudDRq?=
 =?utf-8?B?WTBKZlAxTDRiWU5maFF5MldHVUdmOVFZWlVoNFJHdlZvR0pRZlhrZHVBTEFH?=
 =?utf-8?B?OWlpbjVvSkMwU0F0OTRIeXlYaFk2MGFvSDYrNjAzY0p6bUVmU3lUNFVwL2Zv?=
 =?utf-8?B?U3l0bjJDWTNjUW04dHNBSUJGTUJGbWExT0lOSGNaRFpQNDVua1FFbU1qUHF3?=
 =?utf-8?B?NFRUQ01pQUlUbnVZZWZNYU9WZ0l6QlZ1VEErVk5IT2YxZ3RoQXRkN1E2OGhr?=
 =?utf-8?B?QS8xR0lCMTQvV0swTVVDWllJalRTZkM5QUs0WGx6K3A0MzJPSmwrWlozS0ZV?=
 =?utf-8?B?ZHBlOHBPOHBYYVQyMmVEdW4xYVhGUXlvMkZ4YWljOFZYdUxWTWQwTXgxMmFW?=
 =?utf-8?B?ZUNyakZ0emZqOWk0ZnllRHBmZUxVUFM4UDlUTWluTmJzUk1hOTM5V3cvbXZh?=
 =?utf-8?B?dVFzSjdwWlNRcTNRZUVrVkJPS3J6WFBGY0c4MTk0SHkwajl5M05jcXdxYlVT?=
 =?utf-8?B?K0pjWGVDakJROW1mWUp5SC9PeHhMdmtpb0lUZy9ZQ1RxSzR5Z0g5UzJySEQv?=
 =?utf-8?B?MldMcXdNdFB5SmJzYkQybmZNVk8vNmxEM1NoQ01JZEcyZ3doZ2xQYmpKUzdU?=
 =?utf-8?B?M1hIcTA0VGxEenIyWmIvQXAxQi9MelhFTGlRK09hbHdSdlVicE1MZ2c5K3F2?=
 =?utf-8?B?SmFJeG1xL0NrcWl5TkozN0k5Y3EzS2UvYVpLcWgvcTBxMy9BV0RscDlyUEZq?=
 =?utf-8?B?TnhWRWRTaUVGTW5jVllGSWsrWFZUNkpNR1ZPMjhMWkNBdTBNUWVzdUQ5Y3FS?=
 =?utf-8?B?V3k3cGowTkZLc1JxazZvd200cFA3cURVRnVJdkthUm5FQklQRy8vWEpBR2Vu?=
 =?utf-8?B?ZFJPTVNMOThoSHBJUDlGMEIxb29LWWRRWGM4WHpYNkdNS1JpdDE3M0NwbWpW?=
 =?utf-8?B?WjBFaklMMndvLzRUUEV0M1pWN0JNejIvVjVVOWNmYVJsMzNZalJQdkJOczV4?=
 =?utf-8?B?dGJYYnRqeEZ5UW0wOEc0OGsyeGduckhWUDhSRWloVWpqZ1JRbUhhUGpiMmFs?=
 =?utf-8?B?S05RTDhISUcyM3NaU1VEcHVrcXZ0MU1KNTJrV1JGVTA5UlpRbEt5cXNyMUtI?=
 =?utf-8?B?c1NvS1dLcVZhTXBHMmY3akZsUGt5OEgzdjFNYWk0dUJBMmRLdzB6UVlVdC81?=
 =?utf-8?B?bWpiSmYxcEgzQUFsamNrWWxmdzZVdHRkQ1Vsbngwbk9LZDQzOHBuMDV2L1la?=
 =?utf-8?B?dkN1N0dkeG9GWlJ4T0xIei9tbTJkYXlkV09SMUNpaFNWdDFsWTFZSXZwTS85?=
 =?utf-8?B?cVdYeDcvc05ZM05ZeDJhdUU5RGJOeWtjQXUvTTlYSW94c01aazhIQTVPb3pV?=
 =?utf-8?B?VFp2cTFQVXBCOUh4THA4ZEhXRVRPVDQ3Mk9iM2Ywbzg2T3NRNHppUDc2SUlO?=
 =?utf-8?B?QWEybnNEaUZ6UFVEb05nc1h4ejVPdS9YaXVqbU1MNzVsQnplZE1ZcXFwVjBh?=
 =?utf-8?B?dXZOYk9McHZRdkFPaTJlYWtVUTdUc2pKcXRlRnl1SjI4eThCbzBxQjVBPT0=?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR10MB7224.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ellSMXdvazdYUVR1NGtNdGhrY29vS2xGSnptQU5hbGRaMUJZaFhyRG5tT2Zj?=
 =?utf-8?B?ZEJwT001NVhrUzFEdzg4Q0JHYnd1Nk1pRzRuQmdicy9vSTQvcHE0MnNwWHhK?=
 =?utf-8?B?NUZIbWdnOFNZVk9oNUpCZkV4WGlvZ3F0MkRyZjhzWXJVSndIUDB3eFVlczJ2?=
 =?utf-8?B?V1R5REtEWjMza1ZkS09sR1kyOEkwN0tYSXVHWHRiMHQ0cnE4bEtUTk1XOUQ3?=
 =?utf-8?B?MTQ1eHlMcnBuV1dQZ1FoRkdPVjJKaEpGUHRMOThTaE1hVnhHRHJRSHJaeEN4?=
 =?utf-8?B?bUgxd0wwQUNid0pSbHBGZ2lzVTVuejlLL2YweWJZZkZqY3hXcGt2eFFWNXZU?=
 =?utf-8?B?VnViSDRpSm9nZlBOMFFqemRoRUFNUGFwSytZWUtVdi85ZGwzeENaTEE5bWEw?=
 =?utf-8?B?UVVKSm9Sd1RUUEcrZDFEUnF0cm05WVhKOUVUYXl3SCtkSVdmUTBVYWx1bm93?=
 =?utf-8?B?MUVQRXRsOVc4ZlhXZTV4NWNpNWZUeWNkdWhpejlNeFdwc21lS24vZTcrYUVw?=
 =?utf-8?B?L2JwaEw0MVZaUVFBN2l6VzVkR3ZzSzJMTlNhUlQ1dmdsWHYxRG1MWXBRNFZZ?=
 =?utf-8?B?VjB1OFlPZm9MaG5mdXNwTEpiSUxaTUVaMFZhMmRGa3htRmcyb3grdEVzOFM1?=
 =?utf-8?B?OUpMS29sWGRONFNHSDNVWjNwNDFOQkU4NmM4T2MyZHVzLzNuUFhKYW9tSGc2?=
 =?utf-8?B?ODREem4vUUNQcUhaTUVSWUliUy9PU0RmZVZpU3BwUGdvRzd1Tm1LUjlpMC8v?=
 =?utf-8?B?bk5BbWg2UnRpZE5idjBZRzFxa2E3ZVM1T2ZidGhOKzU3YkRHb1hhMURpYTRC?=
 =?utf-8?B?bWx1K0lJTEsxblFndmtJeW91R1BtelNZcEhSdTBjSlZrRkZJek5MS2s2Z1Bs?=
 =?utf-8?B?VVlSbzI5YTdjWjNKdWVGOEpBTUlQdVlWcXBiTmZzYkd1bEtrS1Qxbzg2WTJo?=
 =?utf-8?B?bDlHVzIvZk5pbXBUREN3elhMTmpMRytyT0ZXSHJmK05Sbk96ZW9RT05VbGI4?=
 =?utf-8?B?cDBuKzNET09KVXgvVFlxSkVlNkdnQW1pV3RmSHVUd3hpQjJUQUJHN0cxYlNp?=
 =?utf-8?B?Nlp6OGl1NzEzc3NFWE4vSVc2ZklPREhIOUFKWDF6V2VYUXRtUXpnYmV6SG9P?=
 =?utf-8?B?SlJxSm5oejkyaWNTay8xTXFtREQxTkNZR0ZuVWJXWHpCN1dBTW1Rb2xYRGMz?=
 =?utf-8?B?U0VycGRtbG0vVk55NEFBNEMvcHU2N2s5MEVNVDYvR1JzUlNBazYzZUY2aXpq?=
 =?utf-8?B?czFXREVsRFNsY093eTZhcThVN2d0dnJ5QjRIUmV3eGRWbkpyWlpLQ2c2YzY0?=
 =?utf-8?B?M2orSC9HUXhJeCtuZlZYMVhuaXJmeUlsREtWS3R2WDJuL0J0YndCUjFUamI2?=
 =?utf-8?B?MjBwRUdtSnB6Nnh0RG5rdEkwckxwa1B4LytLcG1uZ2RBR0FPYnNReDFsb1c3?=
 =?utf-8?B?Rm42U29sOUFtRGtGaWlxZ1p0VURuSkdhWHk3NkdVT0ZtOHA2Z2JXc2dod0o3?=
 =?utf-8?B?VlE0Z3E3S2E5QnZ6VUFSTlB0NHRCQ0pjbU9WeE1pOU5SWFJncTRPRnEvbEZj?=
 =?utf-8?B?T0wxTHdqUkNjTzR4THdkdjZhaTN6UGxVZkNiSGZucWhNOXJBR1lWZW55WENi?=
 =?utf-8?B?UnIwVTlJQUYvVXd2WlMrTTdOTjBRTHNzRDhCUjRlSTduY3lrd2ZMK3paSFRv?=
 =?utf-8?B?WUk1eFIzZlgrc1VReVRLUnBSYUFUYnlvQ3ZObDY1OUZTb3lTMWRLMjZLS3A3?=
 =?utf-8?B?U2huS2ZONUlHM2UwczY0ekM4OXNTamlDWTNyYTBseDJTNnZqMGgxeEErak1Z?=
 =?utf-8?B?VGxQNnZTZkttNExFdEVyL1I4bHVraG9xZ2J6RUErTnBqWXVpUFR3QUNUanYr?=
 =?utf-8?B?MWJvRTNaYWZiM1dUYzN1N3dudWx6UzdpeUtzWlZWMnRmR3NxYUI0RVlyWnFz?=
 =?utf-8?B?S3dmNkhhZGxGR0NJWnU3ZFNCd1BJb1NNbTlHeHBXeGg0MmltUTAxb3k0RHVR?=
 =?utf-8?B?alN1SlhscVVucURvVndTWk5JUHhOMjVlVGFEWW5EOXpjK2ZGUU9ZaVh4aC9z?=
 =?utf-8?B?c1Y0MDZ1ekdGRnllTnNYdVlCeXJ4RjJ0b0JsZVVYc3hGL3lKbzh2VTBXNFVI?=
 =?utf-8?B?NXg1TXd6b3E0VHpiRW02MFI0NW0rTXBRUkV4M0p4RDg2NkFINVdmdGgxYlJy?=
 =?utf-8?B?bXc9PQ==?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: MC492E9w+WiTIgixpuTO/A/uHt32+fOXvY1to8sRN6q+rHi+F2hLcOkGPszAJagaq/tn6bZSg7F3yV1ok9AeDbsH4Zf34v8I9gRhKpBZvsZiD4hcGE3/X+PvzcDtsFHSBdmLUPFqCnXlB9vVOdr3Ko9zbB5qpd9uovnKigok8odgWKMWPiXVhEsj3nKg7WdarkXm9ykufz2ad+zpZC9DiaTxNlRTBHxVdFCnDXPh1r+Xk6kQ7pp/livE8DmkXvsUjNHq6OA+NLg9VWAGQneo8nU05wpgqZvg4e3TkgPPhpax3roqVfo2Rj4y9wEhbvmF/jdnnhkOBnjFthV53W45z4PUvc/mmkl/6+8fX+XMcsXwBoG3AGI6Iuq4DbYF/OMJf2YVmSmYN7dbGm2P7BsdZVPlcqVR+jWK9t3eB9/zSnIYh2FRAkC16BTNr/FToG5SWptvyYhTKE8R5Atf0oD7sbwxXZkw2LB/cnJDTC3rGlDs+IoTJLZICq5PD+uhkN0K8yvSyvEnT5oVndw0U55HgbufFW6ZFe7iIRj4TmkSWAUukG/ZezEDZuMsYkNb3Rr2y7ude0z1UWETUqtHpaA3NGLWO+I6o6qyY/CGu5EFNzo=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 13e73747-1303-431f-265c-08dce702f4c3
X-MS-Exchange-CrossTenant-AuthSource: DS0PR10MB7224.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Oct 2024 19:05:06.4008 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sSt7qq4dp4YnCvcL6pJdcf16ngC6XRXa2Q9OneBS/PB95/EnavqYbL4rnwzsKN9jHTx0mQLYyC24F7Rd4LLIB6IYWk67kEjjmBqiii7reGo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR10MB4554
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.62.30
 definitions=2024-10-07_12,2024-10-07_01,2024-09-30_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 phishscore=0 mlxscore=0
 malwarescore=0 bulkscore=0 mlxlogscore=999 suspectscore=0 adultscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2409260000
 definitions=main-2410070131
X-Proofpoint-ORIG-GUID: aOnfJ_jeYPjO5u7Vu6weQhDEn3kRAvMk
X-Proofpoint-GUID: aOnfJ_jeYPjO5u7Vu6weQhDEn3kRAvMk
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
Cc: ross.philipson@oracle.com
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gMTAvNy8yNCAxMToxOCBBTSwgTGVvIFNhbmRvdmFsIHdyb3RlOgo+IEZyb206IFBldGVyIEpv
bmVzIDxwam9uZXNAcmVkaGF0LmNvbT4KPiAKPiBEb24ndCBtdW5nZSByYXcgc3BhY2VzIHdoZW4g
d2UncmUgZG9pbmcgb3VyIGNtZGxpbmUgZXNjYXBpbmcgKCM5MjMzNzQpCj4gCj4gU2lnbmVkLW9m
Zi1ieTogUGV0ZXIgSm9uZXMgPHBqb25lc0ByZWRoYXQuY29tPgo+IC0tLQo+ICAgZ3J1Yi1jb3Jl
L2NvbW1hbmRzL3dpbGRjYXJkLmMgfCAxNiArKysrKysrKysrKystCj4gICBncnViLWNvcmUvbGli
L2NtZGxpbmUuYyAgICAgICB8IDI1ICsrKysrKysrKysrKysrKysrKy0tCj4gICBncnViLWNvcmUv
c2NyaXB0L2V4ZWN1dGUuYyAgICB8IDQzICsrKysrKysrKysrKysrKysrKysrKysrKysrKysrKy0t
LS0tCj4gICAzIGZpbGVzIGNoYW5nZWQsIDc1IGluc2VydGlvbnMoKyksIDkgZGVsZXRpb25zKC0p
Cj4gCj4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9jb21tYW5kcy93aWxkY2FyZC5jIGIvZ3J1Yi1j
b3JlL2NvbW1hbmRzL3dpbGRjYXJkLmMKPiBpbmRleCBlZDY1ODY1MDUuLjU0NTUyNDJjMyAxMDA2
NDQKPiAtLS0gYS9ncnViLWNvcmUvY29tbWFuZHMvd2lsZGNhcmQuYwo+ICsrKyBiL2dydWItY29y
ZS9jb21tYW5kcy93aWxkY2FyZC5jCj4gQEAgLTQ4OCw2ICs0ODgsMTIgQEAgY2hlY2tfZmlsZSAo
Y29uc3QgY2hhciAqZGlyLCBjb25zdCBjaGFyICpiYXNlbmFtZSkKPiAgICAgcmV0dXJuIGN0eC5m
b3VuZDsKPiAgIH0KPiAgIAo+ICtzdGF0aWMgaW50Cj4gK2lzX2hleChjaGFyIGMpCj4gK3sKPiAr
ICByZXR1cm4gKChjID49ICcwJyAmJiBjIDw9ICc5JykgfHwgKGMgPj0gJ2EnICYmIGMgPD0gJ2Yn
KSB8fCAoYyA+PSAnQScgJiYgYyA8PSAnRicpKTsKPiArfQo+ICsKCklzIHRoZXJlIGEgd2F5IHlv
dSBjYW4gaW5saW5lIGEgdmVyc2lvbiBvZiB0aGlzIGZ1bmN0aW9uIGluIHNvbWUgbGlicmFyeSAK
aGVhZGVyIHRvIGF2b2lkIGR1cGxpY2F0aW5nIGl0IGVsc2V3aGVyZT8gQWxzbyBpdCBzZWVtcyBs
aWtlIGEgZ2VuZXJhbGx5IAp1c2VmdWwgZnVuY3Rpb24uIEp1c3QgYSB0aG91Z2h0LgoKVGhhbmtz
ClJvc3MKCj4gICBzdGF0aWMgdm9pZAo+ICAgdW5lc2NhcGUgKGNoYXIgKm91dCwgY29uc3QgY2hh
ciAqaW4sIGNvbnN0IGNoYXIgKmVuZCkKPiAgIHsKPiBAQCAtNDk2LDcgKzUwMiwxNSBAQCB1bmVz
Y2FwZSAoY2hhciAqb3V0LCBjb25zdCBjaGFyICppbiwgY29uc3QgY2hhciAqZW5kKQo+ICAgCj4g
ICAgIGZvciAob3B0ciA9IG91dCwgaXB0ciA9IGluOyBpcHRyIDwgZW5kOykKPiAgICAgICB7Cj4g
LSAgICAgIGlmICgqaXB0ciA9PSAnXFwnICYmIGlwdHIgKyAxIDwgZW5kKQo+ICsgICAgICBpZiAo
KmlwdHIgPT0gJ1xcJyAmJiBpcHRyICsgMyA8IGVuZCAmJiBpcHRyWzFdID09ICd4JyAmJiBpc19o
ZXgoaXB0clsyXSkgJiYgaXNfaGV4KGlwdHJbM10pKQo+ICsJewo+ICsJICAqb3B0cisrID0gKmlw
dHIrKzsKPiArCSAgKm9wdHIrKyA9ICppcHRyKys7Cj4gKwkgICpvcHRyKysgPSAqaXB0cisrOwo+
ICsJICAqb3B0cisrID0gKmlwdHIrKzsKPiArCSAgY29udGludWU7Cj4gKwl9Cj4gKyAgICAgIGVs
c2UgaWYgKCppcHRyID09ICdcXCcgJiYgaXB0ciArIDEgPCBlbmQpCj4gICAJewo+ICAgCSAgKm9w
dHIrKyA9IGlwdHJbMV07Cj4gICAJICBpcHRyICs9IDI7Cj4gZGlmZiAtLWdpdCBhL2dydWItY29y
ZS9saWIvY21kbGluZS5jIGIvZ3J1Yi1jb3JlL2xpYi9jbWRsaW5lLmMKPiBpbmRleCBlZDBiMTQ5
ZGMuLjhlMjI5NGQ4ZiAxMDA2NDQKPiAtLS0gYS9ncnViLWNvcmUvbGliL2NtZGxpbmUuYwo+ICsr
KyBiL2dydWItY29yZS9saWIvY21kbGluZS5jCj4gQEAgLTIwLDYgKzIwLDEyIEBACj4gICAjaW5j
bHVkZSA8Z3J1Yi9saWIvY21kbGluZS5oPgo+ICAgI2luY2x1ZGUgPGdydWIvbWlzYy5oPgo+ICAg
Cj4gK3N0YXRpYyBpbnQKPiAraXNfaGV4KGNoYXIgYykKPiArewo+ICsgIHJldHVybiAoKGMgPj0g
JzAnICYmIGMgPD0gJzknKSB8fCAoYyA+PSAnYScgJiYgYyA8PSAnZicpIHx8IChjID49ICdBJyAm
JiBjIDw9ICdGJykpOwo+ICt9Cj4gKwo+ICAgc3RhdGljIHVuc2lnbmVkIGludCBjaGVja19hcmcg
KGNoYXIgKmMsIGludCAqaGFzX3NwYWNlKQo+ICAgewo+ICAgICBpbnQgc3BhY2UgPSAwOwo+IEBA
IC0yNyw3ICszMywxMyBAQCBzdGF0aWMgdW5zaWduZWQgaW50IGNoZWNrX2FyZyAoY2hhciAqYywg
aW50ICpoYXNfc3BhY2UpCj4gICAKPiAgICAgd2hpbGUgKCpjKQo+ICAgICAgIHsKPiAtICAgICAg
aWYgKCpjID09ICdcXCcgfHwgKmMgPT0gJ1wnJyB8fCAqYyA9PSAnIicpCj4gKyAgICAgIGlmICgq
YyA9PSAnXFwnICYmICooYysxKSA9PSAneCcgJiYgaXNfaGV4KCooYysyKSkgJiYgaXNfaGV4KCoo
YyszKSkpCj4gKwl7Cj4gKwkgIHNpemUgKz0gNDsKPiArCSAgYyArPSA0Owo+ICsJICBjb250aW51
ZTsKPiArCX0KPiArICAgICAgZWxzZSBpZiAoKmMgPT0gJ1xcJyB8fCAqYyA9PSAnXCcnIHx8ICpj
ID09ICciJykKPiAgIAlzaXplKys7Cj4gICAgICAgICBlbHNlIGlmICgqYyA9PSAnICcpCj4gICAJ
c3BhY2UgPSAxOwo+IEBAIC04Niw3ICs5OCwxNiBAQCBncnViX2NyZWF0ZV9sb2FkZXJfY21kbGlu
ZSAoaW50IGFyZ2MsIGNoYXIgKmFyZ3ZbXSwgY2hhciAqYnVmLAo+ICAgCj4gICAgICAgICB3aGls
ZSAoKmMpCj4gICAJewo+IC0JICBpZiAoKmMgPT0gJ1xcJyB8fCAqYyA9PSAnXCcnIHx8ICpjID09
ICciJykKPiArCSAgaWYgKCpjID09ICdcXCcgJiYgKihjKzEpID09ICd4JyAmJgo+ICsJCSAgIGlz
X2hleCgqKGMrMikpICYmIGlzX2hleCgqKGMrMykpKQo+ICsJICAgIHsKPiArCSAgICAgICpidWYr
KyA9ICpjKys7Cj4gKwkgICAgICAqYnVmKysgPSAqYysrOwo+ICsJICAgICAgKmJ1ZisrID0gKmMr
KzsKPiArCSAgICAgICpidWYrKyA9ICpjKys7Cj4gKwkgICAgICBjb250aW51ZTsKPiArCSAgICB9
Cj4gKwkgIGVsc2UgaWYgKCpjID09ICdcXCcgfHwgKmMgPT0gJ1wnJyB8fCAqYyA9PSAnIicpCj4g
ICAJICAgICpidWYrKyA9ICdcXCc7Cj4gICAKPiAgIAkgICpidWYrKyA9ICpjOwo+IGRpZmYgLS1n
aXQgYS9ncnViLWNvcmUvc2NyaXB0L2V4ZWN1dGUuYyBiL2dydWItY29yZS9zY3JpcHQvZXhlY3V0
ZS5jCj4gaW5kZXggZGFiOGZkMmFlLi5jMTliNGJmNzAgMTAwNjQ0Cj4gLS0tIGEvZ3J1Yi1jb3Jl
L3NjcmlwdC9leGVjdXRlLmMKPiArKysgYi9ncnViLWNvcmUvc2NyaXB0L2V4ZWN1dGUuYwo+IEBA
IC01Niw2ICs1NiwxMiBAQCBzdGF0aWMgc3RydWN0IGdydWJfc2NyaXB0X3Njb3BlICpzY29wZSA9
IDA7Cj4gICAvKiBXaWxkY2FyZCB0cmFuc2xhdG9yIGZvciBHUlVCIHNjcmlwdC4gICovCj4gICBz
dHJ1Y3QgZ3J1Yl9zY3JpcHRfd2lsZGNhcmRfdHJhbnNsYXRvciAqZ3J1Yl93aWxkY2FyZF90cmFu
c2xhdG9yOwo+ICAgCj4gK3N0YXRpYyBpbnQKPiAraXNfaGV4KGNoYXIgYykKPiArewo+ICsgIHJl
dHVybiAoKGMgPj0gJzAnICYmIGMgPD0gJzknKSB8fCAoYyA+PSAnYScgJiYgYyA8PSAnZicpIHx8
IChjID49ICdBJyAmJiBjIDw9ICdGJykpOwo+ICt9Cj4gKwo+ICAgc3RhdGljIGNoYXIqCj4gICB3
aWxkY2FyZF9lc2NhcGUgKGNvbnN0IGNoYXIgKnMpCj4gICB7Cj4gQEAgLTcyLDcgKzc4LDE1IEBA
IHdpbGRjYXJkX2VzY2FwZSAoY29uc3QgY2hhciAqcykKPiAgICAgaSA9IDA7Cj4gICAgIHdoaWxl
ICgoY2ggPSAqcysrKSkKPiAgICAgICB7Cj4gLSAgICAgIGlmIChjaCA9PSAnKicgfHwgY2ggPT0g
J1xcJyB8fCBjaCA9PSAnPycpCj4gKyAgICAgIGlmIChjaCA9PSAnXFwnICYmIHNbMF0gPT0gJ3gn
ICYmIGlzX2hleChzWzFdKSAmJiBpc19oZXgoc1syXSkpCj4gKwl7Cj4gKwkgIHBbaSsrXSA9IGNo
Owo+ICsJICBwW2krK10gPSAqcysrOwo+ICsJICBwW2krK10gPSAqcysrOwo+ICsJICBwW2krK10g
PSAqcysrOwo+ICsJICBjb250aW51ZTsKPiArCX0KPiArICAgICAgZWxzZSBpZiAoY2ggPT0gJyon
IHx8IGNoID09ICdcXCcgfHwgY2ggPT0gJz8nKQo+ICAgCXBbaSsrXSA9ICdcXCc7Cj4gICAgICAg
ICBwW2krK10gPSBjaDsKPiAgICAgICB9Cj4gQEAgLTk2LDcgKzExMCwxNCBAQCB3aWxkY2FyZF91
bmVzY2FwZSAoY29uc3QgY2hhciAqcykKPiAgICAgaSA9IDA7Cj4gICAgIHdoaWxlICgoY2ggPSAq
cysrKSkKPiAgICAgICB7Cj4gLSAgICAgIGlmIChjaCA9PSAnXFwnKQo+ICsgICAgICBpZiAoY2gg
PT0gJ1xcJyAmJiBzWzBdID09ICd4JyAmJiBpc19oZXgoc1sxXSkgJiYgaXNfaGV4KHNbMl0pKQo+
ICsJewo+ICsJICBwW2krK10gPSAnXFwnOwo+ICsJICBwW2krK10gPSAqcysrOwo+ICsJICBwW2kr
K10gPSAqcysrOwo+ICsJICBwW2krK10gPSAqcysrOwo+ICsJfQo+ICsgICAgICBlbHNlIGlmIChj
aCA9PSAnXFwnKQo+ICAgCXBbaSsrXSA9ICpzKys7Cj4gICAgICAgICBlbHNlCj4gICAJcFtpKytd
ID0gY2g7Cj4gQEAgLTM5OCwxMCArNDE5LDIwIEBAIHBhcnNlX3N0cmluZyAoY29uc3QgY2hhciAq
c3RyLAo+ICAgICAgIHN3aXRjaCAoKnB0cikKPiAgICAgICAgIHsKPiAgICAgICAgIGNhc2UgJ1xc
JzoKPiAtCWVzY2FwZWQgPSAhZXNjYXBlZDsKPiAtCWlmICghZXNjYXBlZCAmJiBwdXQpCj4gLQkg
ICoocHV0KyspID0gJ1xcJzsKPiAtCXB0cisrOwo+ICsJaWYgKCFlc2NhcGVkICYmIHB1dCAmJiAq
KHB0cisxKSA9PSAneCcgJiYgaXNfaGV4KCoocHRyKzIpKSAmJiBpc19oZXgoKihwdHIrMykpKQo+
ICsJICB7Cj4gKwkgICAgKihwdXQrKykgPSAqcHRyKys7Cj4gKwkgICAgKihwdXQrKykgPSAqcHRy
Kys7Cj4gKwkgICAgKihwdXQrKykgPSAqcHRyKys7Cj4gKwkgICAgKihwdXQrKykgPSAqcHRyKys7
Cj4gKwkgIH0KPiArCWVsc2UKPiArCSAgewo+ICsJICAgIGVzY2FwZWQgPSAhZXNjYXBlZDsKPiAr
CSAgICBpZiAoIWVzY2FwZWQgJiYgcHV0KQo+ICsJICAgICAgKihwdXQrKykgPSAnXFwnOwo+ICsJ
ICAgIHB0cisrOwo+ICsJICB9Cj4gICAJYnJlYWs7Cj4gICAgICAgICBjYXNlICckJzoKPiAgIAlp
ZiAoZXNjYXBlZCkKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9s
aXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
