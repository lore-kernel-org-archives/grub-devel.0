Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id EDB35CF34BC
	for <grub-devel@archiver.kernel.org>; Thu,  3 Oct 2024 17:30:54 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1swPem-0005B0-SN; Thu, 03 Oct 2024 13:30:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.philipson@oracle.com>)
 id 1swPel-0005Ap-5D
 for grub-devel@gnu.org; Thu, 03 Oct 2024 13:30:27 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.philipson@oracle.com>)
 id 1swPej-0004ga-2d
 for grub-devel@gnu.org; Thu, 03 Oct 2024 13:30:26 -0400
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 493FMdVI006331;
 Thu, 3 Oct 2024 17:30:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 message-id:date:subject:to:cc:references:from:in-reply-to
 :content-type:content-transfer-encoding:mime-version; s=
 corp-2023-11-20; bh=Kr/tw/FWPj/4dTdeCOmxV7RqJYcCo0Mnu23jVvr/fgQ=; b=
 ndMNRss7qsJ/mJQzTC7UTULa+Su9z/t5hJ8sL5jPqdFRLD/vG5HaywPWrR7/L2dJ
 KVM8XBRj7XkEqc1Dm/GoRxhhlVRRZ2O2hv2/aq+Ggi5WowLYnynoUH/B2ehEfAST
 3MtSn9ppa820fdq5X6XLewaaJR7T8TfiQ/RHzxRQJpYSr9VMazr9QcJ6nfoZP68u
 CiN0Dfn5h2F+JQ9ekZc2qEZcEvDg40rUqS/TeZYuA5q2rtiiGkgBmvlGlgyy4opt
 ARJFDiS8O+fVwfXHomZ2c37Qc0C/TIbhpJJJNIvwP4ihYjfEJb6jzQek80j+Xzb7
 oT1OESLmRrXDsxcSnu/rfQ==
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 41x87dcp7t-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 03 Oct 2024 17:30:21 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 493G0K4i028437; Thu, 3 Oct 2024 17:30:20 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2046.outbound.protection.outlook.com [104.47.55.46])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 41x88aqt9u-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 03 Oct 2024 17:30:20 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OmrV3E5/7+AteDLrnmkludwhR8k01QW+X+tTUbr10+CM8AIDJT/URIe/Y97zZsWx7mzPmdoKAVqY6JLNabEsOdyNmm8Dbyu/qEYjEvB+CMNO48SYApF+YIl3kkZbmscCePxCXvaPN3Cl7hasA/KnV0FQahvoOr5POCjRJHiQYhcVJJ1VL2sHlD/527jfH/5MsszQYycRzwGWB0dRqVEylwdoR+QdMN5jshVBQ3nnBLkqUwhV6MYPcW+C9ILDSnwNbRu1eeR9EQvc8jGgM3bG1L3UOkrnFx2ZaVV6bxBkq2abS/SHw/LzknildvAJ06ApmNI6IxL4Bv2E4sCacxrgig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Kr/tw/FWPj/4dTdeCOmxV7RqJYcCo0Mnu23jVvr/fgQ=;
 b=Z6qb3pbVQ552RIs4c5/wq5KLCbgBDYqCAj8LlUAzK9jHbti4+jXpqlgRg0djvFIN2oFwVyewE3TbhvVg+vHwpa5G3ATaUeWCR/Sf4nLXqjHwiF24WMgcK14OmJ6g7jDVuakVRQDEMW40VDE/SpywNXu5sHUR48O93GZOx4FXQvCVZSBf3+2akRuEM6FbPF5J0y1YJUo3scY2KKeQEM4+SjyF3nrjgyETfcjKCMZ2/xeDgPSLVWff20prVarWOe/h18ipLZwlq/MlArKWm9vzEOD1yFwjnEzvZn46qJticKmnss2vB1RfvmaNp8C5MXq96YiRpVYdJp212bEGOl4t6w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Kr/tw/FWPj/4dTdeCOmxV7RqJYcCo0Mnu23jVvr/fgQ=;
 b=Qa5TvEt45erQ6fi4kbQQFcoaGVbly3u5Fy4DXTY7xQ84h0U0GbysdUJZ3j+bRJdJAWwiNUZF6S2W9qJ/HxnByivock9Vq5HA2xxI1PNIN3mPfzKGBHuGemIRcOaHGHAJvsQfCikFSoICrROGbM+wengbiprHRcQwBwTdlV58sp0=
Received: from DS0PR10MB7224.namprd10.prod.outlook.com (2603:10b6:8:f5::14) by
 CH3PR10MB7282.namprd10.prod.outlook.com (2603:10b6:610:12c::8) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.8026.18; Thu, 3 Oct 2024 17:30:17 +0000
Received: from DS0PR10MB7224.namprd10.prod.outlook.com
 ([fe80::c57:383f:cfb2:47f8]) by DS0PR10MB7224.namprd10.prod.outlook.com
 ([fe80::c57:383f:cfb2:47f8%7]) with mapi id 15.20.8026.016; Thu, 3 Oct 2024
 17:30:17 +0000
Message-ID: <cfb3746a-8469-4a93-90b9-c8d8cb18b222@oracle.com>
Date: Thu, 3 Oct 2024 10:30:15 -0700
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] lvm: allocate metadata buffer from raw contents
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <20241003072303.21914-1-mchang@suse.com>
Content-Language: en-US
In-Reply-To: <20241003072303.21914-1-mchang@suse.com>
X-ClientProxiedBy: SJ0PR13CA0066.namprd13.prod.outlook.com
 (2603:10b6:a03:2c4::11) To DS0PR10MB7224.namprd10.prod.outlook.com
 (2603:10b6:8:f5::14)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR10MB7224:EE_|CH3PR10MB7282:EE_
X-MS-Office365-Filtering-Correlation-Id: c35ffcf6-4394-4fef-3b32-08dce3d10c6c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|366016;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?Y1l3blhpS2QxNGZlNngzRE45Vm92anAwSDZ5ZnVVVVNyRzFTbnozSTBTYkov?=
 =?utf-8?B?QUxpelFBQzhtQ25FOEx6V0IyQmtsYnBoNnlTS2NkcDVwQkJkMFFtbWsvbE43?=
 =?utf-8?B?dTNrNWlyejc0ZWt5VFdFMzJ5ck5VU0NER0dSU2xrNTFyd212REFyek1mMU1q?=
 =?utf-8?B?SXcvd3lTeHlTQ0tQZm5WZENWREVUdmdGcXlrUVhveUxSRXF2ejI5STh5TU94?=
 =?utf-8?B?dUdvVFAwNTdPSHZmZk5vNGMvUDhVdHl6SHVhYlZFbHh1ZWdGakN1b3lYOTRq?=
 =?utf-8?B?Smx0TURsRlZOUTBPV2xEOWJOOThRQW4wY2NCSUxqSmd3ZUhuSjhmUmlxZ1Yz?=
 =?utf-8?B?NE8wRmpIdFNDbHE1WmZBTk5SQldLckFyM1U4S0FYcXdnSitNTGlQeEpDemtS?=
 =?utf-8?B?K2FDYkNFSkVYMitpaXlXOUhLa2NjL1l1anlGQVN5S0l2ZFRTTHZsU0NmY2pl?=
 =?utf-8?B?Mzh2T3pzN0hLcHZoTE5oY0dHRGhNSWgyVHUxUW8vdlhiUURha3M0elpJT3p6?=
 =?utf-8?B?MXNrWGJNdDRJaWpsUnJiQlBFUDRHTW8zdnlHL2JRdlRtdnRaNFl2WjR6RDhQ?=
 =?utf-8?B?dE9tZlhMRkt6dS9zVjFlOG5zbUIveGNINW9uTysza2ZIWWhLZDFrZzg1WWJR?=
 =?utf-8?B?TFphMXJzZUJtc2ZNVUd0QldGNUJsTG5hayttSXppeDJ3SFUxZE15SlRxaERE?=
 =?utf-8?B?aStQWmxMYldqUFlNaG1FeWt3RVJaQnFtaEpWVE1zMmpoRWt5aU11eE1ZYVlq?=
 =?utf-8?B?QnpIOHIwRUZ6SVZxeGNrRHBxQnUwVGdtb0dLRVJSTlhhM2ozZXp3S1VvZDBO?=
 =?utf-8?B?SFJIMDNVblFkcHpLQitlMDVDdUlNNnhPVHBtUzdMMGVhYUFGVTZtN09jTzF5?=
 =?utf-8?B?a2h2YlN0cjQ0cE91Qk1GMEVLd3BqTnZvbjRzMXE5VmNQRUE4ZFNKMkVtYkVC?=
 =?utf-8?B?MDA0T0REYk9mNEd0WDA4NFVzOGxSMjVEaFpzVXAyY1EvUWVnS2tTcTJyc202?=
 =?utf-8?B?U3lYbjl3aWFxRWU1RHJ4S1o5d0pQeUhqVTdwOTdPU0JCZmRQMVRuQlFzWFFQ?=
 =?utf-8?B?TUdqbUlXK0YvM3k2ZkZWRnNuZzBZZGxOdXhBM0ZYaUk3SCt2UjlOYXU0bmor?=
 =?utf-8?B?bDJuWWZFT3RjUkVQYUVISE80R2NKUmtHUWd1SlFldlFnMDZOcGpLalAxQklL?=
 =?utf-8?B?ZXpQcXNJY05xd2pFQ2VMeTd0S01Samw2WlpJWEtIdk9xVitJRVFucUtzT0xo?=
 =?utf-8?B?S2FuSDkrbnZEdkIxWXFtcnMwMTVCMTdkQTJoOE9Oc2dWVzJ0TFlCNVFwZ29O?=
 =?utf-8?B?SE45RVdpaFQzUW1yUUR1YkdqSVVORVBKaGpEN0FidTlCeVh4eHFMUmJnbmNq?=
 =?utf-8?B?bEVkd0loWTE0UE5VVHRYcjRaa2NhVHpqVFhxdXc3M3d5dVVoSlNFSVhvUlow?=
 =?utf-8?B?UlM0azRTWHY0YVFWUDZNVkFmRXAxZGh1SU5VZlJacEZSN2VJcHVEclluSHBO?=
 =?utf-8?B?MnBKWkpTL0FtSjFMK0JESzhQTGpDbS9FVGFTNUdYQ3pnazcweVM3WkdyaG5k?=
 =?utf-8?B?UU1MdUxZSGZidjBBYWgrWUJQaXFxR0R1eWRlMEtFQkdIRUlzekI1U1ZlUDRJ?=
 =?utf-8?B?RlRPNllrUHc4QXdGY2w0TUdlYkI4bmtuNjhOUzkySDdqajFmTHZwWkR0eWhz?=
 =?utf-8?B?UXg1Zzg3YzZwQ3F5WENKdDZPTk5EVFBqN2NJZXBqbmtVS1hkYXJmY29nPT0=?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR10MB7224.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RUlIVEpaTDBxL3N0M2I4TUN0TzhHZWwrd3lLaWpCTlpxN1lNbE84MEdheVQ5?=
 =?utf-8?B?N0xhbk43Wk0xRU4yMzJCc2FhNTBtSVhDbTQ0TkZvbUxvRWQ4Wms4dkxPYkRp?=
 =?utf-8?B?ZitBaVFMa3J5UDBacVFDK01kNitUWFA5Zzl0NDlMTUxLa0ozYXNSYTZXQWox?=
 =?utf-8?B?bXpqUGRFdERQZ1Z0Wk9DYnA1VUVwN3NKV1IwNCsvS0JTWFpsaXdnY1Vra1gw?=
 =?utf-8?B?bXQ0WjRoZkIrM1RHMGtRWmwzejRFdUthcnNDN2VNdjBVZVpBdUZKaHNpQjR2?=
 =?utf-8?B?WlZ3R0ZWdHEyVm1SQVRmMklHK3gyNGh1clhaVzhVK2JjZFR1eVlWUGM0Mk1v?=
 =?utf-8?B?K1lpTThpMWhNejJaSVV0VVhJSzlkM3pvWUR4TUduRWlUOHVrcGl1bWJvejVt?=
 =?utf-8?B?SjY2OC8vQ3ZVQTRQcHlIclZ4VjZVRXVzYVF3TW1BNVRxSER4TEVrcE1IbjUx?=
 =?utf-8?B?NHlMOG9QVnZ1T0lyQlcxMzB2bWZwR280eStTdVNjNGZaaWlHZnpSSWxXZWJG?=
 =?utf-8?B?QjU3dDA2UnhDeXYrbXhYVFdEcU80d0tlT0luYlFvVVlSVG9CWWxOMnJJSDhq?=
 =?utf-8?B?Yis1UWxPWHhUOW9NMjhxUHBnU3h0MEhqNy8zWjdwT0FQMWV1YmRFWisyMiti?=
 =?utf-8?B?VmhKUVFobzBtdU5Talh2Rnd1MEV0MXFveEgxNlFlajQ5U3ZzdWlUZmFjN1Nr?=
 =?utf-8?B?OW9ITVQ4MXN4bjB6ay9BYno0a2hsMXBLbks4TTVGWXgvZ1djclNPUXdtSEM3?=
 =?utf-8?B?MjEzb0ZpYVVEeVpuSWNIVDJQQThBdFg0RU5KMktBUzBhejBGdWxyQ2xIS0Y3?=
 =?utf-8?B?S0ZJajhnSDltZHduMmIvbEJTakROOFVqa0pPck4vNElJRlRvVlBZeEVjbmxm?=
 =?utf-8?B?cVJvaFdtL2xMbkc2YnB4TFZlUmpJMlloaCtQL24vMm93NzAwb3lnZ3Z2S2Jj?=
 =?utf-8?B?dUU3Ymd2MHJJQm9aNXZVaTVMYWh3cURmMFVSaFFiMndIb3FTd1ovd0dnZnJr?=
 =?utf-8?B?UXJTRlZpYVpVb25yZHZJRjV6RWRSZ3c2Sm9DSDV4di9DRHdoVHAzOUJObnNn?=
 =?utf-8?B?SDdqd0FFcFlvMVl0dFdzdlhnN2U2YnV6djVhdXM3ckFzMDJlZWNKZitYa0JV?=
 =?utf-8?B?VTJUSWJwTGRCVmpPUXJYdzdQYTJOS0R2N1FmaHdXQnB6N1FjVUxKeWRLVFpM?=
 =?utf-8?B?ZVpxM0xyOTZCTllWWUZiaW1oV0R1emxCNEZ5ek5aaEc5RklIRm8rMFZQU1c4?=
 =?utf-8?B?ZU9OdGFWZnQrTDRpNWFsakF2dC9nMk56WDFGdnlxQmdab202WDVLNHNsMXJ2?=
 =?utf-8?B?VDRPRTRnNFIyM2QxV2txRlJQQkwwY0phUmVWRFZZc3E5S1VUclBISE9qcjY3?=
 =?utf-8?B?MXI0VjlpMzFuWmRpZDkzOFhueTBDYklzZXNHUnQzeUdtVmhKTWVRdHBFNTdp?=
 =?utf-8?B?U3A1OWgva1pJeWk0V3NBazNOc3hMUmswbDVqZmpzemJmemVUOWQrOUJsais2?=
 =?utf-8?B?NmpsUDZXRTJiTVBCWnplRTd3QVNyaE1KZEplUk9nNVZGam52WjMxU2tRaUxW?=
 =?utf-8?B?K3JxL3J5V2h0ZUtBVS9JcVBIQUIwTW05Tmk4K05wbmE5STFlUlBZZFc1UVNn?=
 =?utf-8?B?RnpXdG1ndHR0dllhQ0tNaWRWOGVRYi9lY1RseFd1c2U1MkN4RzBpOWdWRlNh?=
 =?utf-8?B?TlVDZXN3RWxHa3IrOVpPN2txN1dsS1pmTTcvNjUyUGdWYU5EdGZaUjZBQjlP?=
 =?utf-8?B?UnhQRURNREx0Qm9Ed202NXdnL3RPRm1iMDQ5ejJWTk9mZHJpSm8vZG44Z0V3?=
 =?utf-8?B?MlBweTNUaDh3WmY1SGRvVXVYQzRKNG1CVGlKNlplaFN5V29oeWM1SitFa05Y?=
 =?utf-8?B?c2xPd2ZwanBOSGxuSURMdlhLek4yVCtsclkya1hZMlhRWTZhSUdDTG9ZZ21i?=
 =?utf-8?B?TTlwN3ZQQjEwc1pqcVBOeU50Ty92R2ZEdmFlencxRk1MckpzZHo1Ly9FUHJ5?=
 =?utf-8?B?a2t2c3FsUWkvWlk1OHRDQkdQNjhseTNxRXoyV052eHlVRm5tb1lRZksyMHF3?=
 =?utf-8?B?OStXZTlXNVR3UXhmdE10MVRVNkRVMmZpMGxaZW5kMnVndnBYaDkxcDJSbDFT?=
 =?utf-8?B?ekNqU1psZGlxbEh0YWtIUzU0blYxaUsyY3ViZ3grd25WcHBpUC9CQU5KaXJ4?=
 =?utf-8?B?aWc9PQ==?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: g1gvGDGIfRAdyLiA/sSr5r7Va2SlrwhrdW3WQQd9ZBSGEjPDm+V09ydf3oA9Uhm5v6nxhn4TMv8ySkcyiwGX0zw/RkA/xWhV47qXZHvl4Uwy0sz/pGGmiWzvdJsw2LMjh+jikga0SpWpAnw8Bxf7cqbt8jrr+iNFpm86/0mlkL7wFpleau3SeMYGakd0sLrC52zVd7mhmsGPVT2EbOsUeuOKAhgow5XV0AUytgIAMpsivm8bFJv8COhO57OloTzm3hsWixVoodYNr8FfnV0pEpsVjHKjsfQuJf68OZHtYPqs3fBbKOylKebWfaaPTZK1TLrBIlnHqgIItWz+Se2ajfNkscwnnOKc+KYd7rqq6hB0R/plukvUmSYkz3m4kJUGHQ9gqA7f/Op1KsHRhAtuh35KXGIZ0wdUfzUW4RLDJ7brZDWQJ1NwiJdMcOiuK41EAd/S7b9wKETW4LUpsBM+aFjRC/wXkJzs2MotLOOWJoY/w1Ap5WN1TJwfFyoa7qxWsSNWTedjnfX/80O20ADWFgDEigEvX3GSnBVHgkj12EHdDCTAbdQDsfCa1ia1T9qE80Ai9TeY72YGbY373xyjqql4r+QhMe87S+G84FX+VYI=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c35ffcf6-4394-4fef-3b32-08dce3d10c6c
X-MS-Exchange-CrossTenant-AuthSource: DS0PR10MB7224.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Oct 2024 17:30:17.8037 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: bbXV9IG1WckqxVX3BTy5vKLd8P4YW1ijQWL7/wjbrfE4VY1juPODlzPi6XQXxXsxJyOsS351T3aWVye2ygNlM50NrdfWRCGeCBm330uVxZU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR10MB7282
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.62.30
 definitions=2024-10-03_15,2024-10-03_01,2024-09-30_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxscore=0 malwarescore=0
 mlxlogscore=999 phishscore=0 suspectscore=0 spamscore=0 bulkscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2408220000
 definitions=main-2410030125
X-Proofpoint-GUID: CVHvgGoY_VmFfQ0PHZU6LjjSvaEZtcnd
X-Proofpoint-ORIG-GUID: CVHvgGoY_VmFfQ0PHZU6LjjSvaEZtcnd
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=ross.philipson@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Cc: ross.philipson@oracle.com, Michael Chang <mchang@suse.com>
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gMTAvMy8yNCAxMjoyMyBBTSwgTWljaGFlbCBDaGFuZyB2aWEgR3J1Yi1kZXZlbCB3cm90ZToK
PiBQcmV2aW91c2x5LCB0aGUgYnVmZmVyIGZvciBMVk0gbWV0YWRhdGEgcGFyc2luZyB3YXMgc2V0
IHRvIHR3aWNlIHRoZQo+IHNpemUgb2YgdGhlIG1ldGFkYXRhIGFyZWEsIHdoaWNoIGNhdXNlZCBl
eGNlc3NpdmUgbWVtb3J5IHVzZS4KPiAKPiBUaGlzIHBhdGNoIGNoYW5nZXMgdGhlIGFsbG9jYXRp
b24gdG8gcmVhZCB0aGUgYWN0dWFsIHJhdyBtZXRhZGF0YSBibG9ja3MKPiBkaXJlY3RseSBmcm9t
IHRoZSBtZXRhZGF0YSBhcmVhLiBJbnN0ZWFkIG9mIHVzaW5nIHR3aWNlIHRoZSBlbnRpcmUKPiBt
ZXRhZGF0YSBhcmVhIHNpemUsIHdlIG5vdyBhbGxvY2F0ZSBqdXN0IHdoYXTigJlzIG5lZWRlZCBm
b3IgdGhlIHJhdwo+IG1ldGFkYXRhLgo+IAo+IFRoaXMgY2hhbmdlIGVmZmVjdGl2ZWx5IHJlZHVj
ZXMgdGhlIGJ1ZmZlciBzaXplIHdoaWxlIHN0aWxsIHdvcmtpbmcKPiBjb3JyZWN0bHkuIEluIG15
IHRlc3Qgc3lzdGVtIG9uIG9wZW5TVVNFLCB0aGUgYnVmZmVyIHNpemUgZm9yIExWTQo+IG1ldGFk
YXRhIGRyb3BwZWQgZnJvbSAyLDA4OCw5NjAgYnl0ZXMgdG8gMSwxMTkgYnl0ZXMsIHdoaWNoIGlz
IGEgYmlnCgpMb29raW5nIGF0IHRoZSBkZXNjcmlwdGlvbiBoZXJlLCBJIGFtIG5vdCBzdXJlIEkg
dW5kZXJzdGFuZCB0aGVzZSAKbnVtYmVycy4gSG93IGRpZCBpdCBnbyBmcm9tIGFyb3VuZCBhIDJN
IGJ1ZmZlciB0byBhIHJvdWdobHkgMUsgb25lPyBJZiAKdGhhdCBpcyB0aGUgY2FzZSwgdGhleSB3
ZXJlIGFsbG9jYXRpbmcgd2F5IG1vcmUgdGhhbiAyeCB3aGF0IHdhcyBuZWVkZWQuCgpUaGFua3MK
Um9zcwoKPiBpbXByb3ZlbWVudC4KPiAKPiBTaWduZWQtb2ZmLWJ5OiBNaWNoYWVsIENoYW5nIDxt
Y2hhbmdAc3VzZS5jb20+Cj4gLS0tCj4gICBncnViLWNvcmUvZGlzay9sdm0uYyB8IDc5ICsrKysr
KysrKysrKysrKysrKysrKysrKy0tLS0tLS0tLS0tLS0tLS0tLS0tCj4gICAxIGZpbGUgY2hhbmdl
ZCwgNDMgaW5zZXJ0aW9ucygrKSwgMzYgZGVsZXRpb25zKC0pCj4gCj4gZGlmZiAtLWdpdCBhL2dy
dWItY29yZS9kaXNrL2x2bS5jIGIvZ3J1Yi1jb3JlL2Rpc2svbHZtLmMKPiBpbmRleCAwYzMyYzk1
ZjkuLmVhMjYwYjQ3ZSAxMDA2NDQKPiAtLS0gYS9ncnViLWNvcmUvZGlzay9sdm0uYwo+ICsrKyBi
L2dydWItY29yZS9kaXNrL2x2bS5jCj4gQEAgLTE0MCw5ICsxNDAsMTEgQEAgZ3J1Yl9sdm1fZGV0
ZWN0IChncnViX2Rpc2tfdCBkaXNrLAo+ICAgICBncnViX2Vycl90IGVycjsKPiAgICAgZ3J1Yl91
aW50NjRfdCBtZGFfb2Zmc2V0LCBtZGFfc2l6ZTsKPiAgICAgZ3J1Yl9zaXplX3QgcHRyOwo+ICsg
IGdydWJfdWludDY0X3QgbWRhX3Jhd19vZmZzZXQsIG1kYV9yYXdfc2l6ZTsKPiAgICAgY2hhciBi
dWZbR1JVQl9MVk1fTEFCRUxfU0laRV07Cj4gICAgIGNoYXIgdmdfaWRbR1JVQl9MVk1fSURfU1RS
TEVOKzFdOwo+ICAgICBjaGFyIHB2X2lkW0dSVUJfTFZNX0lEX1NUUkxFTisxXTsKPiArICBjaGFy
IG1kYWhfYnVmW3NpemVvZiAoc3RydWN0IGdydWJfbHZtX21kYV9oZWFkZXIpICsgc2l6ZW9mIChz
dHJ1Y3QgZ3J1Yl9sdm1fcmF3X2xvY24pXTsKPiAgICAgY2hhciAqbWV0YWRhdGFidWYsICptZGFf
ZW5kLCAqdmduYW1lOwo+ICAgICBjb25zdCBjaGFyICpwLCAqcTsKPiAgICAgc3RydWN0IGdydWJf
bHZtX2xhYmVsX2hlYWRlciAqbGggPSAoc3RydWN0IGdydWJfbHZtX2xhYmVsX2hlYWRlciAqKSBi
dWY7Cj4gQEAgLTIyMCwyMSArMjIyLDE1IEBAIGdydWJfbHZtX2RldGVjdCAoZ3J1Yl9kaXNrX3Qg
ZGlzaywKPiAgIAo+ICAgICBkbG9jbisrOwo+ICAgICBtZGFfb2Zmc2V0ID0gZ3J1Yl9sZV90b19j
cHU2NCAoZGxvY24tPm9mZnNldCk7Cj4gLSAgbWRhX3NpemUgPSBncnViX2xlX3RvX2NwdTY0IChk
bG9jbi0+c2l6ZSk7Cj4gICAKPiAgICAgLyogSXQncyBwb3NzaWJsZSB0byBoYXZlIG11bHRpcGxl
IGNvcGllcyBvZiBtZXRhZGF0YSBhcmVhcywgd2UganVzdCB1c2UgdGhlCj4gICAgICAgIGZpcnN0
IG9uZS4gICovCj4gLQo+IC0gIC8qIEFsbG9jYXRlIGJ1ZmZlciBzcGFjZSBmb3IgdGhlIGNpcmN1
bGFyIHdvcnN0LWNhc2Ugc2NlbmFyaW8uICovCj4gLSAgbWV0YWRhdGFidWYgPSBncnViX2NhbGxv
YyAoMiwgbWRhX3NpemUpOwo+IC0gIGlmICghIG1ldGFkYXRhYnVmKQo+ICsgIGVyciA9IGdydWJf
ZGlza19yZWFkIChkaXNrLCAwLCBtZGFfb2Zmc2V0LCBzaXplb2YgKG1kYWhfYnVmKSwgbWRhaF9i
dWYpOwo+ICsgIGlmIChlcnIpCj4gICAgICAgZ290byBmYWlsOwo+ICAgCj4gLSAgZXJyID0gZ3J1
Yl9kaXNrX3JlYWQgKGRpc2ssIDAsIG1kYV9vZmZzZXQsIG1kYV9zaXplLCBtZXRhZGF0YWJ1Zik7
Cj4gLSAgaWYgKGVycikKPiAtICAgIGdvdG8gZmFpbDI7Cj4gKyAgbWRhaCA9IChzdHJ1Y3QgZ3J1
Yl9sdm1fbWRhX2hlYWRlciAqKSBtZGFoX2J1ZjsKPiAgIAo+IC0gIG1kYWggPSAoc3RydWN0IGdy
dWJfbHZtX21kYV9oZWFkZXIgKikgbWV0YWRhdGFidWY7Cj4gICAgIGlmICgoZ3J1Yl9zdHJuY21w
ICgoY2hhciAqKW1kYWgtPm1hZ2ljLCBHUlVCX0xWTV9GTVRUX01BR0lDLAo+ICAgCQkgICAgIHNp
emVvZiAobWRhaC0+bWFnaWMpKSkKPiAgICAgICAgIHx8IChncnViX2xlX3RvX2NwdTMyIChtZGFo
LT52ZXJzaW9uKSAhPSBHUlVCX0xWTV9GTVRUX1ZFUlNJT04pKQo+IEBAIC0yNDQsNDIgKzI0MCw1
OCBAQCBncnViX2x2bV9kZXRlY3QgKGdydWJfZGlza190IGRpc2ssCj4gICAjaWZkZWYgR1JVQl9V
VElMCj4gICAgICAgICBncnViX3V0aWxfaW5mbyAoInVua25vd24gTFZNIG1ldGFkYXRhIGhlYWRl
ciIpOwo+ICAgI2VuZGlmCj4gLSAgICAgIGdvdG8gZmFpbDI7Cj4gKyAgICAgIGdvdG8gZmFpbDsK
PiAgICAgICB9Cj4gICAKPiAgICAgcmxvY24gPSBtZGFoLT5yYXdfbG9jbnM7Cj4gLSAgaWYgKGdy
dWJfbGVfdG9fY3B1NjQgKHJsb2NuLT5vZmZzZXQpID49IGdydWJfbGVfdG9fY3B1NjQgKG1kYV9z
aXplKSkKPiArCj4gKyAgbWRhX3NpemUgPSBncnViX2xlX3RvX2NwdTY0IChtZGFoLT5zaXplKTsK
PiArICBtZGFfcmF3X3NpemUgPSBncnViX2xlX3RvX2NwdTY0IChybG9jbi0+c2l6ZSk7Cj4gKyAg
bWRhX3Jhd19vZmZzZXQgPSBncnViX2xlX3RvX2NwdTY0IChybG9jbi0+b2Zmc2V0KTsKPiArCj4g
KyAgaWYgKG1kYV9yYXdfb2Zmc2V0ID49IG1kYV9zaXplKQo+ICAgICAgIHsKPiAgICNpZmRlZiBH
UlVCX1VUSUwKPiAgICAgICAgIGdydWJfdXRpbF9pbmZvICgibWV0YWRhdGEgb2Zmc2V0IGlzIGJl
eW9uZCBlbmQgb2YgbWV0YWRhdGEgYXJlYSIpOwo+ICAgI2VuZGlmCj4gLSAgICAgIGdvdG8gZmFp
bDI7Cj4gKyAgICAgIGdvdG8gZmFpbDsKPiAgICAgICB9Cj4gICAKPiAtICBpZiAoZ3J1Yl9sZV90
b19jcHU2NCAocmxvY24tPm9mZnNldCkgKyBncnViX2xlX3RvX2NwdTY0IChybG9jbi0+c2l6ZSkg
Pgo+IC0gICAgICBncnViX2xlX3RvX2NwdTY0IChtZGFoLT5zaXplKSkKPiArICBtZXRhZGF0YWJ1
ZiA9IGdydWJfbWFsbG9jIChtZGFfcmF3X3NpemUpOwo+ICsKPiArICBpZiAoISBtZXRhZGF0YWJ1
ZikKPiArICAgIGdvdG8gZmFpbDsKPiArCj4gKyAgaWYgKG1kYV9yYXdfb2Zmc2V0ICsgbWRhX3Jh
d19zaXplID4gbWRhX3NpemUpCj4gICAgICAgewo+IC0gICAgICBpZiAoMiAqIG1kYV9zaXplIDwg
R1JVQl9MVk1fTURBX0hFQURFUl9TSVpFIHx8Cj4gLSAgICAgICAgICAoZ3J1Yl9sZV90b19jcHU2
NCAocmxvY24tPm9mZnNldCkgKyBncnViX2xlX3RvX2NwdTY0IChybG9jbi0+c2l6ZSkgLQo+IC0J
ICAgZ3J1Yl9sZV90b19jcHU2NCAobWRhaC0+c2l6ZSkgPiBtZGFfc2l6ZSAtIEdSVUJfTFZNX01E
QV9IRUFERVJfU0laRSkpCj4gLQl7Cj4gLSNpZmRlZiBHUlVCX1VUSUwKPiAtCSAgZ3J1Yl91dGls
X2luZm8gKCJjYW5ub3QgY29weSBtZXRhZGF0YSB3cmFwIGluIGNpcmN1bGFyIGJ1ZmZlciIpOwo+
IC0jZW5kaWYKPiAtCSAgZ290byBmYWlsMjsKPiAtCX0KPiArICAgICAgZXJyID0gZ3J1Yl9kaXNr
X3JlYWQgKGRpc2ssIDAsCj4gKwkJCSAgICBtZGFfb2Zmc2V0ICsgbWRhX3Jhd19vZmZzZXQsCj4g
KwkJCSAgICBtZGFfc2l6ZSAtIG1kYV9yYXdfb2Zmc2V0LAo+ICsJCQkgICAgbWV0YWRhdGFidWYp
Owo+ICsgICAgICBpZiAoZXJyKQo+ICsJZ290byBmYWlsMjsKPiAgIAo+ICAgICAgICAgLyogTWV0
YWRhdGEgaXMgY2lyY3VsYXIuIENvcHkgdGhlIHdyYXAgaW4gcGxhY2UuICovCj4gLSAgICAgIGdy
dWJfbWVtY3B5IChtZXRhZGF0YWJ1ZiArIG1kYV9zaXplLAo+IC0JCSAgIG1ldGFkYXRhYnVmICsg
R1JVQl9MVk1fTURBX0hFQURFUl9TSVpFLAo+IC0JCSAgIGdydWJfbGVfdG9fY3B1NjQgKHJsb2Nu
LT5vZmZzZXQpICsKPiAtCQkgICBncnViX2xlX3RvX2NwdTY0IChybG9jbi0+c2l6ZSkgLQo+IC0J
CSAgIGdydWJfbGVfdG9fY3B1NjQgKG1kYWgtPnNpemUpKTsKPiArICAgICAgZXJyID0gZ3J1Yl9k
aXNrX3JlYWQgKGRpc2ssIDAsCj4gKwkJCSAgICBtZGFfb2Zmc2V0ICsgR1JVQl9MVk1fTURBX0hF
QURFUl9TSVpFLAo+ICsJCQkgICAgbWRhX3Jhd19vZmZzZXQgKyBtZGFfcmF3X3NpemUgLSBtZGFf
c2l6ZSwKPiArCQkJICAgIG1ldGFkYXRhYnVmICsgbWRhX3NpemUgLSBtZGFfcmF3X29mZnNldCk7
Cj4gKyAgICAgIGlmIChlcnIpCj4gKwlnb3RvIGZhaWwyOwo+ICsgICAgfQo+ICsgIGVsc2UKPiAr
ICAgIHsKPiArICAgICAgZXJyID0gZ3J1Yl9kaXNrX3JlYWQgKGRpc2ssIDAsCj4gKwkJCSAgICBt
ZGFfb2Zmc2V0ICsgbWRhX3Jhd19vZmZzZXQsCj4gKwkJCSAgICBtZGFfcmF3X3NpemUsCj4gKwkJ
CSAgICBtZXRhZGF0YWJ1Zik7Cj4gKyAgICAgIGlmIChlcnIpCj4gKwlnb3RvIGZhaWwyOwo+ICAg
ICAgIH0KPiAgIAo+IC0gIGlmIChncnViX2FkZCAoKGdydWJfc2l6ZV90KW1ldGFkYXRhYnVmLAo+
IC0JCShncnViX3NpemVfdClncnViX2xlX3RvX2NwdTY0IChybG9jbi0+b2Zmc2V0KSwKPiAtCQkm
cHRyKSkKPiArICBwID0gcSA9IG1ldGFkYXRhYnVmOwo+ICsKPiArICBpZiAoZ3J1Yl9hZGQgKChn
cnViX3NpemVfdCltZXRhZGF0YWJ1ZiwgKGdydWJfc2l6ZV90KW1kYV9yYXdfc2l6ZSwgJnB0cikp
Cj4gICAgICAgewo+ICAgIGVycm9yX3BhcnNpbmdfbWV0YWRhdGE6Cj4gICAjaWZkZWYgR1JVQl9V
VElMCj4gQEAgLTI4OCwxMSArMzAwLDYgQEAgZ3J1Yl9sdm1fZGV0ZWN0IChncnViX2Rpc2tfdCBk
aXNrLAo+ICAgICAgICAgZ290byBmYWlsMjsKPiAgICAgICB9Cj4gICAKPiAtICBwID0gcSA9IChj
aGFyICopcHRyOwo+IC0KPiAtICBpZiAoZ3J1Yl9hZGQgKHB0ciwgKGdydWJfc2l6ZV90KSBncnVi
X2xlX3RvX2NwdTY0IChybG9jbi0+c2l6ZSksICZwdHIpKQo+IC0gICAgZ290byBlcnJvcl9wYXJz
aW5nX21ldGFkYXRhOwo+IC0KPiAgICAgbWRhX2VuZCA9IChjaGFyICopcHRyOwo+ICAgCj4gICAg
IHdoaWxlICgqcSAhPSAnICcgJiYgcSA8IG1kYV9lbmQpCgoKX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1k
ZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWIt
ZGV2ZWwK
