Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 719D3CF9C5F
	for <grub-devel@archiver.kernel.org>; Fri, 20 Sep 2024 20:16:03 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1srk2k-0006n3-VU; Fri, 20 Sep 2024 16:15:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.philipson@oracle.com>)
 id 1srk2a-0006mG-Cj
 for grub-devel@gnu.org; Fri, 20 Sep 2024 16:15:47 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.philipson@oracle.com>)
 id 1srk2Y-0002hM-KR
 for grub-devel@gnu.org; Fri, 20 Sep 2024 16:15:44 -0400
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 48KItYTw031861;
 Fri, 20 Sep 2024 20:15:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 message-id:date:subject:to:cc:references:from:in-reply-to
 :content-type:content-transfer-encoding:mime-version; s=
 corp-2023-11-20; bh=K/f5pvEZcAVEdKFu1vCRm5JnC3qZU5jnhF0zrjTPpMk=; b=
 PrIRX5jX2ZwiRwUhb0DfL+kTG3BmDr0tWtQY9SZ5MQkXAJA3GFl9kZt3EwabHal/
 tMhil5YovUUnOpqap/0fWhheI8Tn3gu16g7EcSgG0+Uf+S0K3OKXOGrOp4HKK1Y6
 4atkUSax+elcCgzg2o+inyGd1OWKzBYcByrP1Ohy6oQn8J0ozC8eUSBkAJaIWjVE
 8+KsTz53rBZcqmUtUe6F0Wg+QnKb2jwxW9vGsx3TGzx3m/g3fNH7AXBvQ/aigdmr
 psDHrLW4r3DT7+jNuffaOhPeC9WQdG/gXskokjiMEpeg8BBkEDjGZ51IC8NYlIKm
 wYdNHm7aFNLUfWHCzJU4kw==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 41n3n3qpxj-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 20 Sep 2024 20:15:38 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 48KJYE23008308; Fri, 20 Sep 2024 20:15:34 GMT
Received: from nam11-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam11lp2174.outbound.protection.outlook.com [104.47.58.174])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 41nyfgmstt-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 20 Sep 2024 20:15:34 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NZmOATpIX1uz1RKHI1QlzaaDlge0nECZKYznYYVGNVfg+SP3ZdEVOemLMQYxUU+MF0NTQBjoLRp6JVtY+iRrSPYH5eTZM0uyRKbSxZEbtdrkeKdrKLK/Ys+jrpE5OAseU+KY9JWv/aqkdN1I4IFjmdpwzfzEcYiwD0HemrIeNfmgGttcg3++TMPZLIfKjRpS0tmALRdEzpKRLao38FBGT/svk65YzslcgfL1bzVDu0DFvOeAXiQ/tLSrPp4d7RCmfjJUbkghSEYhY5t1dfQex586T7SoxGK9+x+r/+nQoDpcwygNXWzlaEc0RZhC4CcZIBzl+ap5Mkwl0iba7ZqZLA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=K/f5pvEZcAVEdKFu1vCRm5JnC3qZU5jnhF0zrjTPpMk=;
 b=pt1dpKm2FqkmPKfhj9+dFOQGIyumLMb01P2JSxBPtCP4xiI5CYBdMk4pN6tNjC0mraqAx3BC2sq0gbsjMbiceo4FvMsjM/ka+oaTWGP8SjQUICBur1zLxMtJjqNnDfeHMjzJUnHaylcUYrBkWjH56Jd019X3U9GVFctwgN/OKEevhn/Jt6YcpSi8UfNu/V5w/0cDAlWy49hGwA860XeRA8HXFg2XblbSMSu+HNXvqxrHEesCZF7dfXJA8rMuNgC2dpmGZa44aH9YoAq6H0MEvyoT+hrFiGyBh2XOZYdgxQy/+BGyojm866du8+yjSsPZyUGhylrXSuDseRttzgiWFw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=K/f5pvEZcAVEdKFu1vCRm5JnC3qZU5jnhF0zrjTPpMk=;
 b=H2zIr/XSHj0PeLi66VGEl2TGRxseT3NvesZ+zTYp/ItCOF9iO7+pS9144ovPaXBzRlu0mSSmGALZepjbGDJHEjo1q3UeCX4ndjf0n9tiRgAFLW3dPLqSxPNjgoyK40ENQKoDgaZ7An5o8IiDmvHDSEoan9agLrBt2X8Omr2OycQ=
Received: from DS0PR10MB7224.namprd10.prod.outlook.com (2603:10b6:8:f5::14) by
 MN2PR10MB4255.namprd10.prod.outlook.com (2603:10b6:208:1d2::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8005.10; Fri, 20 Sep
 2024 20:15:33 +0000
Received: from DS0PR10MB7224.namprd10.prod.outlook.com
 ([fe80::c57:383f:cfb2:47f8]) by DS0PR10MB7224.namprd10.prod.outlook.com
 ([fe80::c57:383f:cfb2:47f8%7]) with mapi id 15.20.7982.012; Fri, 20 Sep 2024
 20:15:32 +0000
Message-ID: <fcb50cd2-a13e-427f-b06f-2ff4f942c506@oracle.com>
Date: Fri, 20 Sep 2024 13:15:28 -0700
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/8] i386/msr: Rename grub_msr_read() and
 grub_msr_write()
To: Sergii Dmytruk <sergii.dmytruk@3mdeb.com>, grub-devel@gnu.org
References: <cover.1726782837.git.sergii.dmytruk@3mdeb.com>
 <62838f1d2a6c8741a92749a0c3d5946068602e1c.1726782837.git.sergii.dmytruk@3mdeb.com>
Content-Language: en-US
In-Reply-To: <62838f1d2a6c8741a92749a0c3d5946068602e1c.1726782837.git.sergii.dmytruk@3mdeb.com>
X-ClientProxiedBy: BL1PR13CA0005.namprd13.prod.outlook.com
 (2603:10b6:208:256::10) To DS0PR10MB7224.namprd10.prod.outlook.com
 (2603:10b6:8:f5::14)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR10MB7224:EE_|MN2PR10MB4255:EE_
X-MS-Office365-Filtering-Correlation-Id: 3db93f5d-57e4-4715-5b9b-08dcd9b0fad2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?VlQ5WFhBbWdKRHBtc0hlTjdBL1YyS1pCT3IrV2NibWJpSEFwdkZrK1hsWVpB?=
 =?utf-8?B?M1Fnbk91R25vUGtheTI1ZEZMa3pZbHNtMnU0WTRBVytWTm1GZHZoUkQ2N21u?=
 =?utf-8?B?S1MxYjU2U0tDOXhnRXJtTEN2eXBDdUlBaWZtQkFtcVZYZFN0YitVdE5GdVZ2?=
 =?utf-8?B?dmZtUnNsQkZRdzg4WFRtRmpEVFJIOFdwZ0k1L2swRDQ2OHJxeXVjeFhFU2tH?=
 =?utf-8?B?THFhNjRISWxlTTVOUGt4RldCWks1NW4rUXNsQTJiKzRNTytIRDRlZEZJbzg3?=
 =?utf-8?B?amltT2w3bVIwRGdtUE9KbUZQZUVBU04wQllQUHlPUDBsb0hwOFhaZlMvU29i?=
 =?utf-8?B?UG1SK1FQWWhlYlN4UHRPWWpRYVIxSXEzcmFHWlJOaVVYcUVRcU1IQkF3NzND?=
 =?utf-8?B?VmpmNy9UV1cyb2srS3JKOENGVWRMcjEwYnJLKzZ1a0xHcTJSbXRkTExrR1RW?=
 =?utf-8?B?Nlc1cDNxeUZpUjFmMmdnWjE0SSsvY0tlRUlXNUk4ZngrVG53UEVrQ1ZlZUcx?=
 =?utf-8?B?RzFObno5RlUrd0gxK1A1RXliTkRGbXh0K0FBa29CZ3hwZUJyZHJIRkZPSnZk?=
 =?utf-8?B?QUZ6ZWFINFlkcFlMQzlIWjV6aU5LZkF3ejNCaXEwNkVVTFhYSmlDWmZhdVpp?=
 =?utf-8?B?d3ZnY041bUE4Y3hKVklmbkg1WWRxdkw0VVFPNnhkRmRONUVaYUN0a1Arc2VI?=
 =?utf-8?B?emo5U3R1OEM1WG1kRWllTi96WXcwSW9KTm5saWhDSXJIeDdiekgxK0o4ZndT?=
 =?utf-8?B?em1GZjV6TTI1SnJUUG1Kckhja0o3ampmZ0tzbEFFZW9vMEtpQXRYck5HdnRl?=
 =?utf-8?B?U08zN0JkSUtxM01MRUhBRTIvMVhBeCs0Q2JvNDBJa2pQVFNHRDdWRkN0MkJK?=
 =?utf-8?B?SnREYzFuSFU2ZVNkTGRUdDhEbXZEWncyWURQZEJKVWNyNnFMYmFnZnpYM1Nm?=
 =?utf-8?B?Ujd0eG5jUnpzNndNU1BtY3BVOVhsdjF5WGVEcHNOcmJPRElab0ZTT2V1cGI0?=
 =?utf-8?B?eW1ZclhoSE9Gc0trMlVKandVS0ZHVVJ5LzlrODVnbW5CWkdtUFpnYUw3TTBB?=
 =?utf-8?B?Qk5hTGpCUnNNOSszQ2w1UkZkQ1JYakZzSlNhQlprMHZOR29LeFByRlpreFU4?=
 =?utf-8?B?SjdUeGtMdDBrZ2VseHFqd04vK25UVUxpSXo0TkZvT3BPNkpZS21kK2lCREo1?=
 =?utf-8?B?YzZiZkRySXdhK0NpYVlvZWwzZ0RLbnVoaXUrQkNuM3ZFVFhGdmt4c3FObTE2?=
 =?utf-8?B?cDdQdCtkWFlrUEJzbTN3YUtzQjhuR2x1dWNNOHp2bXlnVGtiNGhIeHRTS2pr?=
 =?utf-8?B?Q1VKS3FSc2I5UzlmQ2RLdWx3WHo1WStEZ3ViUzJvNFhjYWxUeC9yTTgwbXUw?=
 =?utf-8?B?Y2pKdXBrR004Wm5kanVaL2JDdWpuN3V4QSsvcUN6VWoveWQxWTlwZTZrV00w?=
 =?utf-8?B?bHRvVjRDc1lmMk5LcDNRQnFya1gyM09haVI3aTkzV2pTaTh2djZVZ1pId24x?=
 =?utf-8?B?TmdoSWlYc3NMSlhTSCtjUGhFTEN1UVcvMXpmb1NKYU1POTdUaXFWSXlYemRP?=
 =?utf-8?B?UU9BWmJhRGNPQkZzYmRQMWlHRmt1ZEN0bmJBUm8zcXRGUkowb1BmdjAxYjJ4?=
 =?utf-8?B?V2Q4dHM2NzVIMHc1b09pMytkbG1YcENTNGpwZ0RzSGsyS2ROZVNWK2hwSzJT?=
 =?utf-8?B?SldFS29PbGt3dm1GWlZQNmdBY1JlUFlHUzIvdHFrTWZRVDBvRUpyUnJIenFj?=
 =?utf-8?B?dnlCMWgzbFB6c0R4alhKeVFRa3R6SHFVano3UzdlUlJ4dndFQXRZL2tuakxJ?=
 =?utf-8?B?QUV4Q1lJNEpQd29oU2lWQT09?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR10MB7224.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?M250ZUk2cEpBVzVVMndkSG1oMVROeDJ2ZDN3VGtrMS85Nzdsd0pueWRuWVYy?=
 =?utf-8?B?bkdyRWZ3TDdyNHU2dkkxY09tVi9EVmhyYnBCeFlsbG4vdUg4a0p0TEQzVXdz?=
 =?utf-8?B?K2VjNE5xdzFiaDVZdHozNXdRSjdncEtySnhuVEp1cDMvMk9DSFAxNmN4cmZu?=
 =?utf-8?B?RTlRcmVmeUR3YkhGSkFZR29PcHljcjgzdm5zZDFIM1d3b1dQMGpTRnkwTFdS?=
 =?utf-8?B?V3NlVG1iWmJVMVNWczVyKzdKYnlXY0JmS09zZHVUa2xkNHJXbWoyVXhiSFgr?=
 =?utf-8?B?VE1nd3EvNU1qbnU4aVFjYUZyV3VOQXl4YmJZNVM5V3VYQ3FMTDBJR1NPUUhq?=
 =?utf-8?B?N2xKMGNxNWdWUnhKcTh0TTJobVE4dHBxaFdyZGF1YlVCTmxoZDZ3VGJyTVBm?=
 =?utf-8?B?MUczUTYzWHUxMEdVd2hBdDMyaVIwUzg0SXp4M013bk8wYjYwTkdYc2hXa240?=
 =?utf-8?B?N0tQMHRyM0plWVZ4U3NjVG5xbUxlcUphZGRMdlFrMGN3OVhsZ3YyQ3BYOXM3?=
 =?utf-8?B?VE1mVEF6OERka2FhUTZOYkpPd05Tc3YrdlFKM3dFTVRtOEVjOEJ1clVPaGs5?=
 =?utf-8?B?UWlZN3Y1aWRiNUpBK2dHOXhtRXNuTXhTUFZIWHM2djlwRHJrUHlQakZLYUIy?=
 =?utf-8?B?QUlBbWZYbWRDYVErcGR3L29CYkViSlFVTlFValR0UWt6amdseGVhWGhqT0Zo?=
 =?utf-8?B?YUx3OEJRTUZrUlhvMHdTODREYjBSRU5aMExDK2NiUW0xdmhCSzR4UUhtVVMv?=
 =?utf-8?B?SllDV3ZhY2JhUUJLdHVBUTAwNFJubWF1N0FTSDErOUcrZzU4T1FHUGlDK0lB?=
 =?utf-8?B?TGg5OUNPLytKbys4TGxNTVp4ZnBlWnp3WlM1UDcwRmdTc05jT0ZicWZXb25p?=
 =?utf-8?B?TWdyY3d0Y1lmYzNDWHdNV1NsY3dVbVpMUCtQY0N3dkpFSkNGaTM4SjhYSFll?=
 =?utf-8?B?MThtSkdmTU1tb003SmdIUEtReHU1ZGxmTU02NzlGV2hha0NJL2wwTjMycWow?=
 =?utf-8?B?eGxHcHlrcitCUGNjQXIzdlNhWWJoYmdTZXNFdU8wQTBoVU9FL1NZVG1SdG1O?=
 =?utf-8?B?bStsbk9TWnJaOWwybGwzdlNPb1FBNHpweWRKTVhic1RVWEtOQm4zYjhuZ2c3?=
 =?utf-8?B?TE1MLzJJaThkMFpVcmJFeGkybDhoYnFKZG04YzRBVjV4SlhLYU4wa2dPb2lv?=
 =?utf-8?B?cE1YMVliNi9pR1plSVNDUGRyZldyNlVEbU56TGR5bEY1THF1ZGJJTHRTMS9Y?=
 =?utf-8?B?QmExVHB0anZOYTVKcUVHMWtDU1Y2SU00VGcwMnNzZjBYeXpLcEpCMnEvUUI2?=
 =?utf-8?B?eG84N2ZUVnhtMTF1MkNLUGdSY2RJNk00aWtwV3l1VWNJcGhlSG0vYnV0VUFC?=
 =?utf-8?B?d0F0RzFIdzdSMnNmU1VwakltU0hHWVZ5N1dwbVlSWG9weGZoUi9hc0kzWVVy?=
 =?utf-8?B?QTBQeTlsK1h5MUVQRDYxNGdGSVVBRGt1dHN0NlBESlRqS3dYZTBScHRsZlVw?=
 =?utf-8?B?MXVka1FLUnJNZFNDMXk3QkNZNGlTQ0MybytseWtKb0dMWXVJbUpsOVVlQVRN?=
 =?utf-8?B?SDhKbUZLTUVQak5jZUVSNU03RVd1UkQ5Zkp2eFphU3Jza05DajF5UXdrYlhK?=
 =?utf-8?B?MmM0Z3JUU1dQNWE2S3RsZEZVc0trNEZJZUIrdXBZMVZGM3d0Szk3RlpVN2RB?=
 =?utf-8?B?SGIreWdXLzRONnMveEttZ1VJQjEvU24vMVdNdXJQYW9jc2ZpU2IrVmE3U3pj?=
 =?utf-8?B?b3IzVmVxT0hqV21VK0RpWWlxdUJ5SXk5V1RQYjA4VkU3V1lQc3pod1Z2aG1S?=
 =?utf-8?B?NjhBdHdRT3VIUFZwb3E3aU5vY0xSNThiQjAxZmdwVzkzeXRNRERaY29wMnJ2?=
 =?utf-8?B?dmY5a1NLUlNuT1RBdTF1ZHYzYVp6dlZNeFhhRmhxMGdOUXpjeGdCdGpSa2JN?=
 =?utf-8?B?N1JEdXNHTlFmVVZwWEF1OGorU2RHajJRNlc5K0pSSk1lNUY2Rld3TnA5bkV6?=
 =?utf-8?B?S3MxSHMrM1NOa2l5QUZ4ZTRjR1pOVklzSHBicDlNbjgvVUFNNjNUQWYxVCtY?=
 =?utf-8?B?SVdCWkVPb0s0UEIybC9WSnZDanlMMlh4R2RuZUZ1RnEreDdMQmpadWVrWHdP?=
 =?utf-8?B?cDZCNGpyRmRhZU1mcVl2NnpDSDJEOEUwNm15QlRrRlZOQXVqV3hucGVQSUN6?=
 =?utf-8?B?MHc9PQ==?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: mdUN+WiYEx6ATitNSWyM61P4f/8WCOSzsUSDvQBD48nkDLhftuoHmIkLTt8ve3zw8ldWrZdFz2tVMTulNv1brXZG7L8nluAXZ6oBitH2pkElp9dUdGk3QVS5wZW5EtPwj33kkEPnLCZ6+g+MLeFPjAcHJKXanqBQfICA3xZ/C0c4Kc4h21AODWaMcGte2Y99qxrc7r1HyNDLOUojydNhYuUCdmC8BwwxfPVIQcoyNIX0g0StcUCagmKr5MdITdw5emsBOj4Zlldea7xhOpEZuNl9KVY2mH/U99ony5/wPklIJuohjrUhI+x7XUgxWt6PT2HZ+gxl1ENyLWWkmlOQX3hYYSQjoea4hHYNbN6+k+2uZs6oNyhpH76l0fLi7WL/QuuurhUVzzqW/d+Aqa4p1nDe2zouF0/NTeIxHVJK4ZEaYnP823qBR/GrdtKhEuPEVPZBKKB680gxtwKVRGHDpgGdP1KOW1f8hopLLAIdXje1A6C9gYIrmsyRmWKGsAuFOxGImFrMoYdbZ6KpCVbnrs/BV3AqbmdgTxG7vn+N5mJLznQ6/W4eLQzaEE2ucO38OmVz6IzgNnrZbOwiDA86XVec3aJ5h5MGOX3AfiQloUY=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3db93f5d-57e4-4715-5b9b-08dcd9b0fad2
X-MS-Exchange-CrossTenant-AuthSource: DS0PR10MB7224.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 20 Sep 2024 20:15:32.6724 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Kn0WSgmgbvSJMB6Mnk5XeGnnafno8dLIhbYaTCCb/YKrEv+BvXg4R8pEcnELdqQpfBskieZ6rlKwsEbp8Jwq6Ur+ggrsPnl+LFgHMBzVg4M=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR10MB4255
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.60.29
 definitions=2024-09-20_09,2024-09-19_01,2024-09-02_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxlogscore=999
 malwarescore=0 suspectscore=0 mlxscore=0 phishscore=0 bulkscore=0
 spamscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2408220000 definitions=main-2409200146
X-Proofpoint-GUID: c2pF6On5Nh_S4ogJtV2cKwM1zSMLnJYj
X-Proofpoint-ORIG-GUID: c2pF6On5Nh_S4ogJtV2cKwM1zSMLnJYj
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
S2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgo+IAo+IFVzZSBtb3JlIG9idmlvdXMgbmFt
ZXMgd2hpY2ggbWF0Y2ggY29ycmVzcG9uZGluZyBpbnN0cnVjdGlvbnM6Cj4gICAqIGdydWJfbXNy
X3JlYWQoKSAgPT4gZ3J1Yl9yZG1zcigpCj4gICAqIGdydWJfbXNyX3dyaXRlKCkgPT4gZ3J1Yl93
cm1zcigpCj4gCj4gU2lnbmVkLW9mZi1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3Jh
Y2xlLmNvbT4KPiBTaWduZWQtb2ZmLWJ5OiBTZXJnaWkgRG15dHJ1ayA8c2VyZ2lpLmRteXRydWtA
M21kZWIuY29tPgoKUmV2aWV3ZWQtYnk6IFJvc3MgUGhpbGlwc29uIDxyb3NzLnBoaWxpcHNvbkBv
cmFjbGUuY29tPgoKPiAtLS0KPiAgIGdydWItY29yZS9jb21tYW5kcy9pMzg2L3JkbXNyLmMgfCAy
ICstCj4gICBncnViLWNvcmUvY29tbWFuZHMvaTM4Ni93cm1zci5jIHwgMiArLQo+ICAgaW5jbHVk
ZS9ncnViL2kzODYvbXNyLmggICAgICAgICB8IDQgKystLQo+ICAgMyBmaWxlcyBjaGFuZ2VkLCA0
IGluc2VydGlvbnMoKyksIDQgZGVsZXRpb25zKC0pCj4gCj4gZGlmZiAtLWdpdCBhL2dydWItY29y
ZS9jb21tYW5kcy9pMzg2L3JkbXNyLmMgYi9ncnViLWNvcmUvY29tbWFuZHMvaTM4Ni9yZG1zci5j
Cj4gaW5kZXggZmE0NjIyZjllLi44OWVjZTc2NTcgMTAwNjQ0Cj4gLS0tIGEvZ3J1Yi1jb3JlL2Nv
bW1hbmRzL2kzODYvcmRtc3IuYwo+ICsrKyBiL2dydWItY29yZS9jb21tYW5kcy9pMzg2L3JkbXNy
LmMKPiBAQCAtNzYsNyArNzYsNyBAQCBncnViX2NtZF9tc3JfcmVhZCAoZ3J1Yl9leHRjbWRfY29u
dGV4dF90IGN0eHQsIGludCBhcmdjLCBjaGFyICoqYXJndikKPiAgICAgaWYgKCpwdHIgIT0gJ1ww
JykKPiAgICAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFEX0FSR1VNRU5ULCBOXygi
aW52YWxpZCBhcmd1bWVudCIpKTsKPiAgIAo+IC0gIHZhbHVlID0gZ3J1Yl9tc3JfcmVhZCAoYWRk
cik7Cj4gKyAgdmFsdWUgPSBncnViX3JkbXNyIChhZGRyKTsKPiAgIAo+ICAgICBpZiAoY3R4dC0+
c3RhdGVbMF0uc2V0KQo+ICAgICAgIHsKPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2NvbW1hbmRz
L2kzODYvd3Jtc3IuYyBiL2dydWItY29yZS9jb21tYW5kcy9pMzg2L3dybXNyLmMKPiBpbmRleCA4
ZjM1MmYyMDUuLmNmNmJmNmM4ZiAxMDA2NDQKPiAtLS0gYS9ncnViLWNvcmUvY29tbWFuZHMvaTM4
Ni93cm1zci5jCj4gKysrIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2kzODYvd3Jtc3IuYwo+IEBAIC03
Nyw3ICs3Nyw3IEBAIGdydWJfY21kX21zcl93cml0ZSAoZ3J1Yl9jb21tYW5kX3QgY21kIF9fYXR0
cmlidXRlX18gKCh1bnVzZWQpKSwgaW50IGFyZ2MsIGNoYXIKPiAgICAgaWYgKCpwdHIgIT0gJ1ww
JykKPiAgICAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFEX0FSR1VNRU5ULCBOXygi
aW52YWxpZCBhcmd1bWVudCIpKTsKPiAgIAo+IC0gIGdydWJfbXNyX3dyaXRlIChhZGRyLCB2YWx1
ZSk7Cj4gKyAgZ3J1Yl93cm1zciAoYWRkciwgdmFsdWUpOwo+ICAgCj4gICAgIHJldHVybiBHUlVC
X0VSUl9OT05FOwo+ICAgfQo+IGRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvaTM4Ni9tc3IuaCBi
L2luY2x1ZGUvZ3J1Yi9pMzg2L21zci5oCj4gaW5kZXggN2I1MmI1ZDYxLi40ZmJhMWI4ZTAgMTAw
NjQ0Cj4gLS0tIGEvaW5jbHVkZS9ncnViL2kzODYvbXNyLmgKPiArKysgYi9pbmNsdWRlL2dydWIv
aTM4Ni9tc3IuaAo+IEBAIC0yNSw3ICsyNSw3IEBACj4gICAgKi8KPiAgIAo+ICAgc3RhdGljIGlu
bGluZSBncnViX3VpbnQ2NF90Cj4gLWdydWJfbXNyX3JlYWQgKGdydWJfdWludDMyX3QgbXNyX2lk
KQo+ICtncnViX3JkbXNyIChncnViX3VpbnQzMl90IG1zcl9pZCkKPiAgIHsKPiAgICAgZ3J1Yl91
aW50MzJfdCBsb3csIGhpZ2g7Cj4gICAKPiBAQCAtMzUsNyArMzUsNyBAQCBncnViX21zcl9yZWFk
IChncnViX3VpbnQzMl90IG1zcl9pZCkKPiAgIH0KPiAgIAo+ICAgc3RhdGljIGlubGluZSB2b2lk
Cj4gLWdydWJfbXNyX3dyaXRlKGdydWJfdWludDMyX3QgbXNyX2lkLCBncnViX3VpbnQ2NF90IG1z
cl92YWx1ZSkKPiArZ3J1Yl93cm1zciAoZ3J1Yl91aW50MzJfdCBtc3JfaWQsIGdydWJfdWludDY0
X3QgbXNyX3ZhbHVlKQo+ICAgewo+ICAgICBncnViX3VpbnQzMl90IGxvdyA9IG1zcl92YWx1ZSwg
aGlnaCA9IG1zcl92YWx1ZSA+PiAzMjsKPiAgIAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxA
Z251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVs
Cg==
