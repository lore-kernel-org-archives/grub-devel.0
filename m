Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B24B5CFB452
	for <grub-devel@archiver.kernel.org>; Mon,  7 Oct 2024 18:51:13 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sxsob-0005uj-GL; Mon, 07 Oct 2024 14:50:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.philipson@oracle.com>)
 id 1sxsoT-0005uQ-Bm
 for grub-devel@gnu.org; Mon, 07 Oct 2024 14:50:33 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.philipson@oracle.com>)
 id 1sxsoQ-00015H-Ga
 for grub-devel@gnu.org; Mon, 07 Oct 2024 14:50:32 -0400
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 497FMeKl022964;
 Mon, 7 Oct 2024 18:50:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 corp-2023-11-20; bh=ZEI8rIrgjqx8C6R3Dxq4nOS+SsGGE6J7Lgg1J3v7qis=; b=
 aqZJ4TlR4Cnvawfum1MnTvGT1NqGW2MlSPvbROZvhDUXudJPgRn924G3mtJsaopk
 N5cZFbPDYXWDGksWuoslqv0Z2DnrPRU/yDlvg7pS+dBWjoueY+LyyICcn8cke1r6
 xydDvwd1gTJElSwu8AyeVmKNEozKwHlYN35LawTovgWgMUwDtTsAPvBSgCWEs5Ne
 +kJHgLULuB139LXIczHcMo1/76niFOUS88qEmcqlcWwkG9op65/NG+zDhFsyR+Vs
 KPdSZGO7LM8BoB7EBKlTpBWTF+nIt2LGyYFxWv+O9FK0tV/gFZmya41o8yTQOTI6
 2fcOwr53Kc8abfCEw+x/Uw==
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 42303yc4xv-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 07 Oct 2024 18:50:00 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 497IT3Hn001305; Mon, 7 Oct 2024 18:49:59 GMT
Received: from nam12-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam12lp2042.outbound.protection.outlook.com [104.47.66.42])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 422uw671wk-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 07 Oct 2024 18:49:59 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tFqtajFjN7EWC15fx3juYXx+NHGxbklKzKTKwVYJ6fXasv+grij9nDybas/5CJwKGjp8lEj5/mQPBZHLbgF7IA+C2bUOShic0FOifB7uvgbCbXK5Nbdusc4Imo/3R88FpXByFEA8EV/obWnisgDNOfx5AuQg+oYiWcuEqAWY+RezZuwo0BPcN56+SSMfQpts4xITE9Vays3zpMny0hTFiAwenYetZ0gjmtAJ0I+ckcXx1p57HCBBYJ5nBNewyvIR3Cn08CxF8QpxFFKWOYz85AYCBs8oaEgcth++jBB6BqzYNhqJPc2kQLoOgzfFvi9OU1WGUlI+k/8lswJWzOrT8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZEI8rIrgjqx8C6R3Dxq4nOS+SsGGE6J7Lgg1J3v7qis=;
 b=eXW/NjCUgtKpjxixKBdN3Cztzmpn4A+k0LDPDHfMopnTWgZvnpgyfuuFBg9zxesAi9rotuflfOWbxZ2AF+nI3pqltuflnJujH7nJAPguSiymLex7cHEUzgKsPkjbr0rb3y/Elwk3zSbUrBlaKfx4SS3t2/90TyfOSsk5MmOrHd2fgcLNd7pX1K2043IVxCp95wku4lP4ZEEBQ4YSlLir+HfFOJ69V5A4aAcYwV7r8I0N84gBRWHYvhdVgTer7WjvKwLe9RHqEYLOwZZSjPhYDq4/xWO4mV6n834JYjN8v8qJglW+m2zSfcGg4LOIIZwyNe3rKW5gQAsc5fBf744mwA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZEI8rIrgjqx8C6R3Dxq4nOS+SsGGE6J7Lgg1J3v7qis=;
 b=NHjirBBptUB18heD6yr0/VtyYjT56q5z1Oc7i2kNpmE0cFnPCpcziA0wFk52C9h8nl1XBu5oLKNQOMyHKs1w8DMDm4etMVPcZijAnAb/UCnrUnlUhQvpA6/j9/GHNN/ShHKZHrT2k4n5mVcTUAaY/dYom87c3SvhJN5rgKcIiq4=
Received: from DS0PR10MB7224.namprd10.prod.outlook.com (2603:10b6:8:f5::14) by
 CH0PR10MB4873.namprd10.prod.outlook.com (2603:10b6:610:c7::6) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.8026.22; Mon, 7 Oct 2024 18:49:56 +0000
Received: from DS0PR10MB7224.namprd10.prod.outlook.com
 ([fe80::c57:383f:cfb2:47f8]) by DS0PR10MB7224.namprd10.prod.outlook.com
 ([fe80::c57:383f:cfb2:47f8%7]) with mapi id 15.20.8026.020; Mon, 7 Oct 2024
 18:49:56 +0000
Message-ID: <7c49fd2b-cf2d-4d07-8158-2ee9d7335664@oracle.com>
Date: Mon, 7 Oct 2024 11:49:51 -0700
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] lvm: allocate metadata buffer from raw contents
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <20241003072303.21914-1-mchang@suse.com>
 <cfb3746a-8469-4a93-90b9-c8d8cb18b222@oracle.com>
 <jsljwkw7me6356tskgdvu7ip6sflr3fdmmmnehkaefd7jlf53u@5ljgvqkxzbbb>
Content-Language: en-US
In-Reply-To: <jsljwkw7me6356tskgdvu7ip6sflr3fdmmmnehkaefd7jlf53u@5ljgvqkxzbbb>
X-ClientProxiedBy: LO3P265CA0033.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:387::16) To DS0PR10MB7224.namprd10.prod.outlook.com
 (2603:10b6:8:f5::14)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR10MB7224:EE_|CH0PR10MB4873:EE_
X-MS-Office365-Filtering-Correlation-Id: cd351636-c6a2-4de8-08b7-08dce700d68a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|376014;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?VS9zVDFqUm1xOCtHYVU1NE1JdTY1SDFOVzEvc09uZm5qODRCWHgyKzFmTnYx?=
 =?utf-8?B?SGt3RDBQbTA3ZnJYdUxTcGZXcnM1S0tQSmhWMHI0cnE1U21VbVpnZmV1UVdi?=
 =?utf-8?B?MDRRdFB4ZGhLZWRrUFhBOE9Hb0pNU3l2eFpiVHZNS01MTDVtd2gra0g5aHFj?=
 =?utf-8?B?OUlwa3ZRNk43ZmxDcmlXZndlWXV5dnVuUFlrWUJRZ0dwR3lFemdXWDd5T3F1?=
 =?utf-8?B?T0h4WC9WMU56VDFVVnZhU3F2QzAzUklwRDE3ZWsyVWNDWXRFWnpzUU15SGo1?=
 =?utf-8?B?ZjdvdW5wYTBlL25jeHlxNHhSbE83WGF2WklmSzRPeE5NYmEyakcyQWwydVBK?=
 =?utf-8?B?UjZ4ZjRXZ0hOTXdFUmFyYWRZUU9oTUZyc2F0b0srbzZIdks3NExESWF4TVps?=
 =?utf-8?B?dGpMYWpTQzhCMDVRdUJuUTMxWjFIaDZtamczQXdUNERzcFNPdXdmdUUxaUl3?=
 =?utf-8?B?TFlzdEl4TDVwT0QzYnZmYjU4R3ZNd1RDdHczV2plc0JQNTUwVFN1TlZ1YnJn?=
 =?utf-8?B?VlozZFZlaDU0andoL2xuUDFLM2RoVDJVVjFNL2N0NVNpSUQ2eXNKcUlzcFVn?=
 =?utf-8?B?OElCTVhETjh3TlZtcnBQd3NCMGtxR0hCQkthWklMaGNFeHVTRElRT3o1SnhN?=
 =?utf-8?B?TjQ2Z1dMZXUvU2t1YXhoZWZ2ZkErZHhsMEZJZ3paWW9OWE1Bdk0zbTlxV0RT?=
 =?utf-8?B?WTBka1MxZkNIUSsyZ2hJcWkwc1VYeG94eDdMVldtWDVaRGdEams1ejIvRXEy?=
 =?utf-8?B?dzRESmlTM3k2dFAxUjJnVDdFSWFrczR2V1B3M05HQnRBNXc2NTFzSEFVaXls?=
 =?utf-8?B?c0xVNDRKVzEvMTN0Umlnc2tpNTJRcVVJR1haRmZYYjh1b3ZMTVQrQkxaQVFU?=
 =?utf-8?B?WnF2L2xhdEx4bURicU8va01VUWlJdVJjTjdEU3Q0cjJqZzdTcXk2eWZXU1dZ?=
 =?utf-8?B?aVpsajI0dng5R3FQL3IrdGl6c2xwYVRJUW1TWmN4VDNMUHBrNnZ3eGttMGZI?=
 =?utf-8?B?M3lyWGFKdUVtYXNpSFBsZDJRa25KYmxaYU4zTmFhNTRtV1g0aFFWNUlOdTgw?=
 =?utf-8?B?L09CSVVJZm1FbnNTelhGV0VXYUE5TjdNdTdha3B0Z3d2SUszbUx0YitjUm50?=
 =?utf-8?B?NlFXdGtzbHhiYjZNMTVzdmNwYlR2TG9qOVFJNUdSNUlWRW82dTdLUXVjV3Zr?=
 =?utf-8?B?TWEyZzZ4WUhuenVXVkZnc2RzNlJBVElQRjIrSkQzMUVqS1M1bmxNRGd6WU1F?=
 =?utf-8?B?Zys1SVBPQ0p6WncyTjN6TGxwTUxaZVhNeC9WaUcvWWtGMlB1aDhGMjc0bjAy?=
 =?utf-8?B?b1VWRUNuUkJYYUxYSjlrdjNOb0tsend6Qm5XeUpiVFpQeitYdkxDNVNUcVRL?=
 =?utf-8?B?a3RWRDIyQjBwRUxNcnR6NHFNRzVCSFFNV3d6MXRiTko1ZlFnUHZxd3RERkFk?=
 =?utf-8?B?NndFSEdJTXdIVmlwQUlpMjk1elRtcDN2bVJpcVlJOW1LUFdmR0k1aldvSW1u?=
 =?utf-8?B?dDFNQTBVL0ZpeXl4OUcyN0l1Z21DRUtMckloVkVxaFZmNVFHQTJUZjE5WUJZ?=
 =?utf-8?B?eTFraXI2Uk5Idzc1MzFmTnArV1Q5SW0zQ0xCWE5yYmVvaGQ3bGxUYzF0RU4r?=
 =?utf-8?B?VThoSWo3U0NYeW9HSU03M20wSFg3V0dFWjZYR0VKT2Z1clZNTXNoTENsQUlw?=
 =?utf-8?B?dW5VNE9KQVdKcDhsaHZXN3RraXNNa29NSWtvTDRXY0RSMitkcC9USXJ3PT0=?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR10MB7224.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?M1Fuc2drYm9FeDh3czN5QlVVQXRTN1BnM1dvMVFBMElQZ2ZTRWFSRERKSE9K?=
 =?utf-8?B?UTNZU3FKTTRpbmdrWHpDc21tQW94KzBvLys1NGxHVlpQR2J1eG1hcTlQZnhq?=
 =?utf-8?B?U0ErYk1YOWhKenFpczQ2TERRa0JPV3JLb1lSUkFmTEt3UnJ5T3QyS04wMFE4?=
 =?utf-8?B?K2RnYmRPQjNVMXJKOHF5OTU0TlIzOEtJS2J4ZlVHY1lxRkZRMHRyenpjWnpv?=
 =?utf-8?B?b056WjVYZTgxSFpGTUNSaHdCZzhIOUxFUFUxQ1EzOWdEbGNma0k2STIrdzhu?=
 =?utf-8?B?THJKKzI2SGtrQ1ZjYWIwbEg0UERqVUo3cm9uREhwTVNydWZyb0JTcTVSMitE?=
 =?utf-8?B?ZVpBOWt3dlA2RjNNRlN5b09Ec1U4VjdyMk5OU0VPYjlZVTE3MjVwYWJKb2pR?=
 =?utf-8?B?WkNXcE10NWRQb0VJWU1JNmovREhIWTQrM2xnN3RYSnQxN0Mwb1o2TUowVXVJ?=
 =?utf-8?B?QWVWNVFJMmVTYkh2eFM0cWZZNW41MGoxVzNPcG1JdVVXL095cEl3dGIyYnVt?=
 =?utf-8?B?Q1gyenFHL1Bzb25XLzNPYjdBRUZBV3kzSFpNSFZDTHFnZlF2SjVuVGhBRldP?=
 =?utf-8?B?dDNrQk1oUkRoeFBCU2VydlhMdkJEcGJ1SnpoQWhJdDB3Q3VRcE45MnRYOWxO?=
 =?utf-8?B?anVLK3ZhRGhOTHR4eXMxa3ZLUFMxMUptSGhSZlpITXlLOTg5U2d0WkdET1pD?=
 =?utf-8?B?d2tTRGNic1VaaWJTZGJvTmpwVnZMSnJFWmJpY0ptNGIrTzR2Qk53Z2xGaWV1?=
 =?utf-8?B?enBkUElPUzN4Y2owYzV6UFdQUnNEdmJzRHArZnhseEwwWmlaVVpXbWYvL1Rw?=
 =?utf-8?B?WGdMOHhhRWI1NnB2dmpDdWxsTFVodXAxbTZuOGhTaWdvb3lMc1dJM3BMbnFL?=
 =?utf-8?B?M29hY0I5ZkpZZWo3YlRsekRlUUhCS3FUQitXOXlOOE9JaUp4RUp4RFZ6QmRm?=
 =?utf-8?B?WWhXL0g3MGIzOGVOVW9hcXZKS1F6eVpQTHlnRFloOG45QTFiaFFwZ2x0Ujh4?=
 =?utf-8?B?bzc0ODJ6S05QWmo1WURBSWU2cVM3SmZiYUhVNjRneEE3NmQxNzFid3lhL0N0?=
 =?utf-8?B?MXMwT3hvR3M5d1FvV0dQSWtMK3F3MlNtVloydFQzN1doaGpyVUg0MmFaQXdm?=
 =?utf-8?B?YXV2a1hNNDlZRDRzV3lnYU9ZclVJMHZNd1lNb0dXUERLOVRMbEZJU0dwNVIw?=
 =?utf-8?B?K2p6UjFzTi9sRkdENjl3alo0RzZZQ3d2WkdqRDRXZlppODFBbjlBYUF5Szd0?=
 =?utf-8?B?L0IreVFzbGJMZnd5VnVnQmNoY3N6d1c1S2hNZHdmdXJuMFh1SlZPSm95azVm?=
 =?utf-8?B?bW8rVEJzb0I0ajBZbVNPYUlPWlJnZ001U3NXYW1nM0dNY29peVZLNFdSQTVH?=
 =?utf-8?B?eXg3T2xIOWNuelVvb1Rrd2x6RUJ6ODdZejVLOFJNR09PV1ltM3VmSHlTVDlB?=
 =?utf-8?B?WTFDM1FhU010L1VlNS8rM3ZwZ1V0dWNBZjcxOCtjeEh2Q2orTUt2bHJJSWtG?=
 =?utf-8?B?UXZHK0FvUkR4aWVlVEZDdUM5cHMrQzVFdFA4WUpzS1RSWmhYdEJBblQ0bXor?=
 =?utf-8?B?eHNsK0VvUGtKT3NBRmFrcGV0ckpWQkFjUGtPVkZtR1A2K0hHUVBZTUErRjRH?=
 =?utf-8?B?QkJtKzd4VkNsT1RncWJLOHV3andKR3ozNDRrZzk2NHlTU2lQSUtHNGlJZG41?=
 =?utf-8?B?anRGNGtTSk1zMFBNTnpzZ2hTZDJZc2poREQxQ3B4UjNxc2VQVGcveHFtQTY0?=
 =?utf-8?B?SGYxUS81Z3o4ZjQ3amlybnZoaDErbVRVWkJpTU1ET0NPcy9xcE1MTU1UNVBq?=
 =?utf-8?B?cThlNS9jSDdramNHWk1nTUJ3dGZFN20zVWJCSE1Ka0cxV3Npb253UjVjZURS?=
 =?utf-8?B?OEZrc291QnY2T2xNUkpLS1lzYnhDOTIwYWJxd3dyMG1LM2hoSkkyUC9URjVS?=
 =?utf-8?B?ZUJjb29PL2Jhb0lHdHAydW1mN3d4N29YYjVBN0x2MkgyczY5ZXlIdXphemgz?=
 =?utf-8?B?OGREWXAyVXdYTzZEWi9RNlEwUm1FblJCeHN6RGRRODVMakc2RlZQM21adGNQ?=
 =?utf-8?B?M1FEa1lldjlvRjFCQkJkTSs3Q0tjai8yTWV5NCsxaVhocUhUNi90OURrTFM4?=
 =?utf-8?B?OUtwSkJuRDUreDVNZXlSejVjRktocGQycjJGbTEzeUYyRDJ5L1R4QVpUVlJo?=
 =?utf-8?B?TGc9PQ==?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: c/flqnvEDV8U+icmJQ0EtElysQx7o3eGCMru2I3oHujc9zx+/OwxlOI/r6G7i48Ys5wiqcf09JoBQgNpLpwS2kDtN/aYFvvBtHEBHjaCRw7ExfRp2p8ZW6ZWQYWgf7VxAcVV8/GZnL27RSkNmKBaNmLZaVLFjNeKZH643wbxtiSoitaySmEQ5qRjZu0X0gUt/X3WFhC/4vZ5+KTFqVU/gog/IutVhV7hLV6nPPXFSXMquwPzySGWiJjaTzHohro1LiuJ+hbCrRlDIu0srvBUniSriEV4lnvaoO+mO5eqKOMZu957ZcuCRuuuANiUSMrlbLPypsSO8HMzYUQXDj71boipNJpCul86BVTyZVjaQCgqb5ljhHleaeHPEBWt6hYO1Bcb5xh2ZCnpOCLq1SXC858rHl+gauNVHOJ8M6mmjuvGENJuX+OTxBUEyS9nmrSSYwRveiG9Xxcm1H8Ihs0f7ecGSM9/3wuAx/ForJYG9V/gXQThzOqt3TziUK256oiAc7n0Uc7bIVxmK2kOV5oFH4m4cIy6hC4TgJJHTnW04vS8yixz6nYPTMgbiWIHNsmdOQ944sM9aGSxMXakTdE4dlDRBXUgP8/XxjO8ykNipW4=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cd351636-c6a2-4de8-08b7-08dce700d68a
X-MS-Exchange-CrossTenant-AuthSource: DS0PR10MB7224.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Oct 2024 18:49:56.7584 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ui8XIOyC3XhwSy1AlzQzrKaiBDkq80jsJ+sibo1KWpy0NP1z+cXzMrA3FDN0874zVhD2jjwkf4Je23qknts1ei9oa9MSEKvPeihEIFcReow=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR10MB4873
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.62.30
 definitions=2024-10-07_12,2024-10-07_01,2024-09-30_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 malwarescore=0
 mlxlogscore=999 mlxscore=0 suspectscore=0 adultscore=0 phishscore=0
 spamscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2409260000 definitions=main-2410070130
X-Proofpoint-ORIG-GUID: 9H372Ir6iyeikH7VGpaFgdzOVkv5OXmC
X-Proofpoint-GUID: 9H372Ir6iyeikH7VGpaFgdzOVkv5OXmC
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
Cc: ross.philipson@oracle.com, Michael Chang <mchang@suse.com>
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gMTAvMy8yNCA4OjQwIFBNLCBNaWNoYWVsIENoYW5nIHZpYSBHcnViLWRldmVsIHdyb3RlOgo+
IE9uIFRodSwgT2N0IDAzLCAyMDI0IGF0IDEwOjMwOjE1QU0gR01ULCByb3NzLnBoaWxpcHNvbkBv
cmFjbGUuY29tIHdyb3RlOgo+PiBPbiAxMC8zLzI0IDEyOjIzIEFNLCBNaWNoYWVsIENoYW5nIHZp
YSBHcnViLWRldmVsIHdyb3RlOgo+Pj4gUHJldmlvdXNseSwgdGhlIGJ1ZmZlciBmb3IgTFZNIG1l
dGFkYXRhIHBhcnNpbmcgd2FzIHNldCB0byB0d2ljZSB0aGUKPj4+IHNpemUgb2YgdGhlIG1ldGFk
YXRhIGFyZWEsIHdoaWNoIGNhdXNlZCBleGNlc3NpdmUgbWVtb3J5IHVzZS4KPj4+Cj4+PiBUaGlz
IHBhdGNoIGNoYW5nZXMgdGhlIGFsbG9jYXRpb24gdG8gcmVhZCB0aGUgYWN0dWFsIHJhdyBtZXRh
ZGF0YSBibG9ja3MKPj4+IGRpcmVjdGx5IGZyb20gdGhlIG1ldGFkYXRhIGFyZWEuIEluc3RlYWQg
b2YgdXNpbmcgdHdpY2UgdGhlIGVudGlyZQo+Pj4gbWV0YWRhdGEgYXJlYSBzaXplLCB3ZSBub3cg
YWxsb2NhdGUganVzdCB3aGF04oCZcyBuZWVkZWQgZm9yIHRoZSByYXcKPj4+IG1ldGFkYXRhLgo+
Pj4KPj4+IFRoaXMgY2hhbmdlIGVmZmVjdGl2ZWx5IHJlZHVjZXMgdGhlIGJ1ZmZlciBzaXplIHdo
aWxlIHN0aWxsIHdvcmtpbmcKPj4+IGNvcnJlY3RseS4gSW4gbXkgdGVzdCBzeXN0ZW0gb24gb3Bl
blNVU0UsIHRoZSBidWZmZXIgc2l6ZSBmb3IgTFZNCj4+PiBtZXRhZGF0YSBkcm9wcGVkIGZyb20g
MiwwODgsOTYwIGJ5dGVzIHRvIDEsMTE5IGJ5dGVzLCB3aGljaCBpcyBhIGJpZwo+Pgo+PiBMb29r
aW5nIGF0IHRoZSBkZXNjcmlwdGlvbiBoZXJlLCBJIGFtIG5vdCBzdXJlIEkgdW5kZXJzdGFuZCB0
aGVzZSBudW1iZXJzLgo+PiBIb3cgZGlkIGl0IGdvIGZyb20gYXJvdW5kIGEgMk0gYnVmZmVyIHRv
IGEgcm91Z2hseSAxSyBvbmU/IElmIHRoYXQgaXMgdGhlCj4+IGNhc2UsIHRoZXkgd2VyZSBhbGxv
Y2F0aW5nIHdheSBtb3JlIHRoYW4gMnggd2hhdCB3YXMgbmVlZGVkLgo+IAo+IFdlIGNhbiBkZXRl
cm1pbmUgdGhlIHNpemUgb2YgdGhlIExWTSBtZXRhZGF0YSBhcmVhIGJ5IHJ1bm5pbmcgdGhlIGNv
bW1hbmQ6Cj4gCj4gICAgcHZzIC1vIHB2X25hbWUscHZfbWRhX3NpemUKPiAKPiBBcyBhIHJlc3Vs
dCwgZ3J1YiB3aWxsIGFsbG9jYXRlIDIgKiBwdl9tZGFfc2l6ZSwgYW5kIHNpbmNlIDFNaUIgaXMg
YQo+IGNvbW1vbiBkZWZhdWx0IGZvciBwdl9tZGFfc2l6ZSBub3dhZGF5cyAoaXQgc2VlbXMpLCB0
aGlzIHJlc3VsdHMgaW4gMk1pQgo+IGJlaW5nIGFsbG9jYXRlZC4KPiAKPiBIb3dldmVyLCBtb3N0
IG9mIHRoZSBibG9ja3MgaW4gdGhlIG1ldGFkYXRhIGFyZWEgYXJlIG5vdCB1c2VmdWwgdG8gZ3J1
Yi4KPiBBIGxvdCBvZiBzcGFjZSBnZXRzIHdhc3RlZCBiZWNhdXNlIGl0IGlzIG9jY3VwaWVkIGJ5
IGEgcHJlLWFsbG9jYXRlZAo+IGNpcmN1bGFyIGJ1ZmZlciwgd2hpY2ggaXMgdXNlZCB0byB0cmFj
ayBjaGFuZ2VzIG92ZXIgdGltZS4gVG8gZWxpbWluYXRlCj4gdGhpcyBvdmVyaGVhZCwgd2UgY2Fu
IHRlYWNoIGdydWIgdG8gdXNlIHRoZSByYXcgbWV0YWRhdGEgYmxvY2sgdG8gbG9jYXRlCj4gdGhl
IGFjdGl2ZSBtZXRhZGF0YSB3aXRoaW4gdGhlIGNpcmN1bGFyIGJ1ZmZlci4gSW4gdGhlIGVuZCwg
b25seSAxLDExOQo+IGJ5dGVzIGFyZSBhY3R1YWxseSBuZWVkZWQuCgpBaGggb2sgdGhhdCBtYWtl
cyB0aGluZ3MgYSBsb3QgY2xlYXJlciAoYXQgbGVhc3QgdG8gbWUpLiBNYXliZSBzb21lIG9mIAp0
aGlzIGNvdWxkIGdvIGluIHRoZSBjb21taXQgbWVzc2FnZS4KClRoYW5rcwpSb3NzCgo+IAo+IFdl
J3ZlIGJlZW4gdXNpbmcgdGhpcyBwYXRjaCBzaW5jZSAyMDE3LCBhbmQgSSBiZWxpZXZlIGl0IGlz
IHF1aXRlCj4gc3RhYmxlLiBUaGUgY2lyY3VsYXIgYnVmZmVyIHdyYXBwaW5nIGlzIGFsc28gdGVz
dGVkIGFuZCBjb3ZlcmVkLiBUbyBnaXZlCj4gc29tZSBjb250ZXh0IG9uIHdoeSB3ZSBkZXZlbG9w
ZWQgdGhpcyBwYXRjaCwgTFZNIHVzZWQgdG8gYWxsb2NhdGUgYW4KPiBhYnN1cmRseSBsYXJnZSBt
ZGFfc2l6ZSBvbiBtdWx0aXBhdGggZGlzayBzZXR1cHMgWzFdLCB3aGljaCBjYXVzZWQgYm9vdAo+
IGZhaWx1cmVzIG9uIFBvd2VyUEMgc3lzdGVtcyBbMl0uIFdoaWxlIHRoaXMgTFZNIGlzc3VlIG1h
eSBoYXZlIGJlZW4KPiBmaXhlZCBieSBub3csIEkgdGhpbmsgaXQncyBzdGlsbCB3b3J0aCB1cHN0
cmVhbWluZyB0aGlzIG9wdGltaXphdGlvbi4KPiAKPiBbMV0KPiAgIHB2cyAtbyBwdl9tZGFfc2l6
ZSAvZGV2L21hcHBlci8zNi4uLi1wYXJ0Mgo+ICAgIFBNZGFTaXplCj4gICAgICAgIDYzLjk0bQo+
IFsyXQo+ICAgRWxhcHNlZCB0aW1lIHNpbmNlIHJlbGVhc2Ugb2Ygc3lzdGVtIHByb2Nlc3NvcnM6
IDE5MDQzNyBtaW5zIDUyIHNlY3MKPiAgIFdlbGNvbWUgdG8gR1JVQiEKPiAKPiAgIGVycm9yOiBv
dXQgb2YgbWVtb3J5Lgo+ICAgZXJyb3I6IGRpc2sgYGx2bWlkL2VmeTB3Yy1Kcjh4LXlERzUtd0Vl
SS1rNGxzLXFsOVotdkt4QXEwL1VYTXJHMC0yQzBBLTFBYUctYnpSdi0KPiAgIHVTZ0ctbG1LMy1T
QWRBZTUnIG5vdCBmb3VuZC4KPiAgIEVudGVyaW5nIHJlc2N1ZSBtb2RlLi4uCj4gCj4gVGhhbmtz
LAo+IE1pY2hhZWwKPiAKPj4KPj4gVGhhbmtzCj4+IFJvc3MKPj4KPj4+IGltcHJvdmVtZW50Lgo+
Pj4KPj4+IFNpZ25lZC1vZmYtYnk6IE1pY2hhZWwgQ2hhbmcgPG1jaGFuZ0BzdXNlLmNvbT4KPj4+
IC0tLQo+Pj4gICAgZ3J1Yi1jb3JlL2Rpc2svbHZtLmMgfCA3OSArKysrKysrKysrKysrKysrKysr
KysrKystLS0tLS0tLS0tLS0tLS0tLS0tLQo+Pj4gICAgMSBmaWxlIGNoYW5nZWQsIDQzIGluc2Vy
dGlvbnMoKyksIDM2IGRlbGV0aW9ucygtKQo+Pj4KPj4+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUv
ZGlzay9sdm0uYyBiL2dydWItY29yZS9kaXNrL2x2bS5jCj4+PiBpbmRleCAwYzMyYzk1ZjkuLmVh
MjYwYjQ3ZSAxMDA2NDQKPj4+IC0tLSBhL2dydWItY29yZS9kaXNrL2x2bS5jCj4+PiArKysgYi9n
cnViLWNvcmUvZGlzay9sdm0uYwo+Pj4gQEAgLTE0MCw5ICsxNDAsMTEgQEAgZ3J1Yl9sdm1fZGV0
ZWN0IChncnViX2Rpc2tfdCBkaXNrLAo+Pj4gICAgICBncnViX2Vycl90IGVycjsKPj4+ICAgICAg
Z3J1Yl91aW50NjRfdCBtZGFfb2Zmc2V0LCBtZGFfc2l6ZTsKPj4+ICAgICAgZ3J1Yl9zaXplX3Qg
cHRyOwo+Pj4gKyAgZ3J1Yl91aW50NjRfdCBtZGFfcmF3X29mZnNldCwgbWRhX3Jhd19zaXplOwo+
Pj4gICAgICBjaGFyIGJ1ZltHUlVCX0xWTV9MQUJFTF9TSVpFXTsKPj4+ICAgICAgY2hhciB2Z19p
ZFtHUlVCX0xWTV9JRF9TVFJMRU4rMV07Cj4+PiAgICAgIGNoYXIgcHZfaWRbR1JVQl9MVk1fSURf
U1RSTEVOKzFdOwo+Pj4gKyAgY2hhciBtZGFoX2J1ZltzaXplb2YgKHN0cnVjdCBncnViX2x2bV9t
ZGFfaGVhZGVyKSArIHNpemVvZiAoc3RydWN0IGdydWJfbHZtX3Jhd19sb2NuKV07Cj4+PiAgICAg
IGNoYXIgKm1ldGFkYXRhYnVmLCAqbWRhX2VuZCwgKnZnbmFtZTsKPj4+ICAgICAgY29uc3QgY2hh
ciAqcCwgKnE7Cj4+PiAgICAgIHN0cnVjdCBncnViX2x2bV9sYWJlbF9oZWFkZXIgKmxoID0gKHN0
cnVjdCBncnViX2x2bV9sYWJlbF9oZWFkZXIgKikgYnVmOwo+Pj4gQEAgLTIyMCwyMSArMjIyLDE1
IEBAIGdydWJfbHZtX2RldGVjdCAoZ3J1Yl9kaXNrX3QgZGlzaywKPj4+ICAgICAgZGxvY24rKzsK
Pj4+ICAgICAgbWRhX29mZnNldCA9IGdydWJfbGVfdG9fY3B1NjQgKGRsb2NuLT5vZmZzZXQpOwo+
Pj4gLSAgbWRhX3NpemUgPSBncnViX2xlX3RvX2NwdTY0IChkbG9jbi0+c2l6ZSk7Cj4+PiAgICAg
IC8qIEl0J3MgcG9zc2libGUgdG8gaGF2ZSBtdWx0aXBsZSBjb3BpZXMgb2YgbWV0YWRhdGEgYXJl
YXMsIHdlIGp1c3QgdXNlIHRoZQo+Pj4gICAgICAgICBmaXJzdCBvbmUuICAqLwo+Pj4gLQo+Pj4g
LSAgLyogQWxsb2NhdGUgYnVmZmVyIHNwYWNlIGZvciB0aGUgY2lyY3VsYXIgd29yc3QtY2FzZSBz
Y2VuYXJpby4gKi8KPj4+IC0gIG1ldGFkYXRhYnVmID0gZ3J1Yl9jYWxsb2MgKDIsIG1kYV9zaXpl
KTsKPj4+IC0gIGlmICghIG1ldGFkYXRhYnVmKQo+Pj4gKyAgZXJyID0gZ3J1Yl9kaXNrX3JlYWQg
KGRpc2ssIDAsIG1kYV9vZmZzZXQsIHNpemVvZiAobWRhaF9idWYpLCBtZGFoX2J1Zik7Cj4+PiAr
ICBpZiAoZXJyKQo+Pj4gICAgICAgIGdvdG8gZmFpbDsKPj4+IC0gIGVyciA9IGdydWJfZGlza19y
ZWFkIChkaXNrLCAwLCBtZGFfb2Zmc2V0LCBtZGFfc2l6ZSwgbWV0YWRhdGFidWYpOwo+Pj4gLSAg
aWYgKGVycikKPj4+IC0gICAgZ290byBmYWlsMjsKPj4+ICsgIG1kYWggPSAoc3RydWN0IGdydWJf
bHZtX21kYV9oZWFkZXIgKikgbWRhaF9idWY7Cj4+PiAtICBtZGFoID0gKHN0cnVjdCBncnViX2x2
bV9tZGFfaGVhZGVyICopIG1ldGFkYXRhYnVmOwo+Pj4gICAgICBpZiAoKGdydWJfc3RybmNtcCAo
KGNoYXIgKiltZGFoLT5tYWdpYywgR1JVQl9MVk1fRk1UVF9NQUdJQywKPj4+ICAgIAkJICAgICBz
aXplb2YgKG1kYWgtPm1hZ2ljKSkpCj4+PiAgICAgICAgICB8fCAoZ3J1Yl9sZV90b19jcHUzMiAo
bWRhaC0+dmVyc2lvbikgIT0gR1JVQl9MVk1fRk1UVF9WRVJTSU9OKSkKPj4+IEBAIC0yNDQsNDIg
KzI0MCw1OCBAQCBncnViX2x2bV9kZXRlY3QgKGdydWJfZGlza190IGRpc2ssCj4+PiAgICAjaWZk
ZWYgR1JVQl9VVElMCj4+PiAgICAgICAgICBncnViX3V0aWxfaW5mbyAoInVua25vd24gTFZNIG1l
dGFkYXRhIGhlYWRlciIpOwo+Pj4gICAgI2VuZGlmCj4+PiAtICAgICAgZ290byBmYWlsMjsKPj4+
ICsgICAgICBnb3RvIGZhaWw7Cj4+PiAgICAgICAgfQo+Pj4gICAgICBybG9jbiA9IG1kYWgtPnJh
d19sb2NuczsKPj4+IC0gIGlmIChncnViX2xlX3RvX2NwdTY0IChybG9jbi0+b2Zmc2V0KSA+PSBn
cnViX2xlX3RvX2NwdTY0IChtZGFfc2l6ZSkpCj4+PiArCj4+PiArICBtZGFfc2l6ZSA9IGdydWJf
bGVfdG9fY3B1NjQgKG1kYWgtPnNpemUpOwo+Pj4gKyAgbWRhX3Jhd19zaXplID0gZ3J1Yl9sZV90
b19jcHU2NCAocmxvY24tPnNpemUpOwo+Pj4gKyAgbWRhX3Jhd19vZmZzZXQgPSBncnViX2xlX3Rv
X2NwdTY0IChybG9jbi0+b2Zmc2V0KTsKPj4+ICsKPj4+ICsgIGlmIChtZGFfcmF3X29mZnNldCA+
PSBtZGFfc2l6ZSkKPj4+ICAgICAgICB7Cj4+PiAgICAjaWZkZWYgR1JVQl9VVElMCj4+PiAgICAg
ICAgICBncnViX3V0aWxfaW5mbyAoIm1ldGFkYXRhIG9mZnNldCBpcyBiZXlvbmQgZW5kIG9mIG1l
dGFkYXRhIGFyZWEiKTsKPj4+ICAgICNlbmRpZgo+Pj4gLSAgICAgIGdvdG8gZmFpbDI7Cj4+PiAr
ICAgICAgZ290byBmYWlsOwo+Pj4gICAgICAgIH0KPj4+IC0gIGlmIChncnViX2xlX3RvX2NwdTY0
IChybG9jbi0+b2Zmc2V0KSArIGdydWJfbGVfdG9fY3B1NjQgKHJsb2NuLT5zaXplKSA+Cj4+PiAt
ICAgICAgZ3J1Yl9sZV90b19jcHU2NCAobWRhaC0+c2l6ZSkpCj4+PiArICBtZXRhZGF0YWJ1ZiA9
IGdydWJfbWFsbG9jIChtZGFfcmF3X3NpemUpOwo+Pj4gKwo+Pj4gKyAgaWYgKCEgbWV0YWRhdGFi
dWYpCj4+PiArICAgIGdvdG8gZmFpbDsKPj4+ICsKPj4+ICsgIGlmIChtZGFfcmF3X29mZnNldCAr
IG1kYV9yYXdfc2l6ZSA+IG1kYV9zaXplKQo+Pj4gICAgICAgIHsKPj4+IC0gICAgICBpZiAoMiAq
IG1kYV9zaXplIDwgR1JVQl9MVk1fTURBX0hFQURFUl9TSVpFIHx8Cj4+PiAtICAgICAgICAgIChn
cnViX2xlX3RvX2NwdTY0IChybG9jbi0+b2Zmc2V0KSArIGdydWJfbGVfdG9fY3B1NjQgKHJsb2Nu
LT5zaXplKSAtCj4+PiAtCSAgIGdydWJfbGVfdG9fY3B1NjQgKG1kYWgtPnNpemUpID4gbWRhX3Np
emUgLSBHUlVCX0xWTV9NREFfSEVBREVSX1NJWkUpKQo+Pj4gLQl7Cj4+PiAtI2lmZGVmIEdSVUJf
VVRJTAo+Pj4gLQkgIGdydWJfdXRpbF9pbmZvICgiY2Fubm90IGNvcHkgbWV0YWRhdGEgd3JhcCBp
biBjaXJjdWxhciBidWZmZXIiKTsKPj4+IC0jZW5kaWYKPj4+IC0JICBnb3RvIGZhaWwyOwo+Pj4g
LQl9Cj4+PiArICAgICAgZXJyID0gZ3J1Yl9kaXNrX3JlYWQgKGRpc2ssIDAsCj4+PiArCQkJICAg
IG1kYV9vZmZzZXQgKyBtZGFfcmF3X29mZnNldCwKPj4+ICsJCQkgICAgbWRhX3NpemUgLSBtZGFf
cmF3X29mZnNldCwKPj4+ICsJCQkgICAgbWV0YWRhdGFidWYpOwo+Pj4gKyAgICAgIGlmIChlcnIp
Cj4+PiArCWdvdG8gZmFpbDI7Cj4+PiAgICAgICAgICAvKiBNZXRhZGF0YSBpcyBjaXJjdWxhci4g
Q29weSB0aGUgd3JhcCBpbiBwbGFjZS4gKi8KPj4+IC0gICAgICBncnViX21lbWNweSAobWV0YWRh
dGFidWYgKyBtZGFfc2l6ZSwKPj4+IC0JCSAgIG1ldGFkYXRhYnVmICsgR1JVQl9MVk1fTURBX0hF
QURFUl9TSVpFLAo+Pj4gLQkJICAgZ3J1Yl9sZV90b19jcHU2NCAocmxvY24tPm9mZnNldCkgKwo+
Pj4gLQkJICAgZ3J1Yl9sZV90b19jcHU2NCAocmxvY24tPnNpemUpIC0KPj4+IC0JCSAgIGdydWJf
bGVfdG9fY3B1NjQgKG1kYWgtPnNpemUpKTsKPj4+ICsgICAgICBlcnIgPSBncnViX2Rpc2tfcmVh
ZCAoZGlzaywgMCwKPj4+ICsJCQkgICAgbWRhX29mZnNldCArIEdSVUJfTFZNX01EQV9IRUFERVJf
U0laRSwKPj4+ICsJCQkgICAgbWRhX3Jhd19vZmZzZXQgKyBtZGFfcmF3X3NpemUgLSBtZGFfc2l6
ZSwKPj4+ICsJCQkgICAgbWV0YWRhdGFidWYgKyBtZGFfc2l6ZSAtIG1kYV9yYXdfb2Zmc2V0KTsK
Pj4+ICsgICAgICBpZiAoZXJyKQo+Pj4gKwlnb3RvIGZhaWwyOwo+Pj4gKyAgICB9Cj4+PiArICBl
bHNlCj4+PiArICAgIHsKPj4+ICsgICAgICBlcnIgPSBncnViX2Rpc2tfcmVhZCAoZGlzaywgMCwK
Pj4+ICsJCQkgICAgbWRhX29mZnNldCArIG1kYV9yYXdfb2Zmc2V0LAo+Pj4gKwkJCSAgICBtZGFf
cmF3X3NpemUsCj4+PiArCQkJICAgIG1ldGFkYXRhYnVmKTsKPj4+ICsgICAgICBpZiAoZXJyKQo+
Pj4gKwlnb3RvIGZhaWwyOwo+Pj4gICAgICAgIH0KPj4+IC0gIGlmIChncnViX2FkZCAoKGdydWJf
c2l6ZV90KW1ldGFkYXRhYnVmLAo+Pj4gLQkJKGdydWJfc2l6ZV90KWdydWJfbGVfdG9fY3B1NjQg
KHJsb2NuLT5vZmZzZXQpLAo+Pj4gLQkJJnB0cikpCj4+PiArICBwID0gcSA9IG1ldGFkYXRhYnVm
Owo+Pj4gKwo+Pj4gKyAgaWYgKGdydWJfYWRkICgoZ3J1Yl9zaXplX3QpbWV0YWRhdGFidWYsIChn
cnViX3NpemVfdCltZGFfcmF3X3NpemUsICZwdHIpKQo+Pj4gICAgICAgIHsKPj4+ICAgICBlcnJv
cl9wYXJzaW5nX21ldGFkYXRhOgo+Pj4gICAgI2lmZGVmIEdSVUJfVVRJTAo+Pj4gQEAgLTI4OCwx
MSArMzAwLDYgQEAgZ3J1Yl9sdm1fZGV0ZWN0IChncnViX2Rpc2tfdCBkaXNrLAo+Pj4gICAgICAg
ICAgZ290byBmYWlsMjsKPj4+ICAgICAgICB9Cj4+PiAtICBwID0gcSA9IChjaGFyICopcHRyOwo+
Pj4gLQo+Pj4gLSAgaWYgKGdydWJfYWRkIChwdHIsIChncnViX3NpemVfdCkgZ3J1Yl9sZV90b19j
cHU2NCAocmxvY24tPnNpemUpLCAmcHRyKSkKPj4+IC0gICAgZ290byBlcnJvcl9wYXJzaW5nX21l
dGFkYXRhOwo+Pj4gLQo+Pj4gICAgICBtZGFfZW5kID0gKGNoYXIgKilwdHI7Cj4+PiAgICAgIHdo
aWxlICgqcSAhPSAnICcgJiYgcSA8IG1kYV9lbmQpCj4+Cj4gCj4gX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX18KPiBHcnViLWRldmVsIG1haWxpbmcgbGlzdAo+
IEdydWItZGV2ZWxAZ251Lm9yZwo+IGh0dHBzOi8vdXJsZGVmZW5zZS5jb20vdjMvX19odHRwczov
L2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsX187ISFBQ1dWNU45TTJS
Vjk5aFEhTGFGSGVKc1FJZUhmbXVVNkdEVFg0QzdSN0VlX3AyNi00UW1uam5reGd3OE41aUhua210
a3VhQ0ZnUkVzeGRyLTBPNi1zNEVOcjF0cDd0WTRaMW9VdGckCgoKX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1
Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dy
dWItZGV2ZWwK
