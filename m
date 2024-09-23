Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 070A5CF9C6F
	for <grub-devel@archiver.kernel.org>; Mon, 23 Sep 2024 17:05:34 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ssmV0-00007G-CP; Mon, 23 Sep 2024 13:05:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.philipson@oracle.com>)
 id 1ssmUy-00006f-WF
 for grub-devel@gnu.org; Mon, 23 Sep 2024 13:05:21 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.philipson@oracle.com>)
 id 1ssmUx-0005Tx-AV
 for grub-devel@gnu.org; Mon, 23 Sep 2024 13:05:20 -0400
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 48NFtXik013666;
 Mon, 23 Sep 2024 17:05:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 message-id:date:subject:to:cc:references:from:in-reply-to
 :content-type:content-transfer-encoding:mime-version; s=
 corp-2023-11-20; bh=DBfcKWAeD2QMODWGwwYrGIPf4x6l7NTjBUtm61o6M04=; b=
 cz42msyRYxQGXLz52RosQk/L3R3TO+VaUYCFBYIbmHM6ze8OOmX8LztgV2LvFsVb
 FAH2ad0wdL7wnED1qJR2VxKFwasmBuLKGvdgulEcpHotTiV356lTvTwmklBgquG8
 H/VN7dpHFnFtFDCR+CA40E665tFjiMfDz4KHdyheY5iF81Vqq9PDOO/ysIa4/2S+
 BDtIjQdAB18A3J1XOfbip9BFgO+R7zG8LUPT0EkZP86ycX+KfpwtLK1Wuu5qqEdw
 SlK9wPMdeGZHftwamjbZaBNS0WCD+SsNAS4k3AupszCpIXNuJrlg+z32Owt5qy0g
 LPxkUAG49co73dgZXgdkew==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 41snrt2th6-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 23 Sep 2024 17:05:16 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 48NFlsvi001039; Mon, 23 Sep 2024 17:05:15 GMT
Received: from nam12-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam12lp2168.outbound.protection.outlook.com [104.47.55.168])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 41smk7t5ut-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 23 Sep 2024 17:05:15 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=d2JIAf3C1ctu6ZG5/AWNnM+zSmWZ29bcBtHqqoD8FsNk0KFmH6UyKtgnMu79khrCj7m2ULgGJkOWsReO7XB55MV5KPxF0YtgEt+QQwGVW3hHfi5xTLB/iqwepcAnS15zmZ7pw58D6k10hDkkAQ4Egbq88wq7mR6POIrtG9dn+e1JGsX0vYlUogsToKp0Q3wndxZ71UCYZADyuQHPDtuPL2PGAt5cXQrPZ1tp7SZ74xtWHLwKeSPQFDJpzR8lC9C2j2uWHtCaz063qmo55IKUO+Vd+swzUsJErwIWW6ZcOLr0bZPxrg4PXpNifQJwgtKShS6zDGlEYkAVKDPFmcyfRw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DBfcKWAeD2QMODWGwwYrGIPf4x6l7NTjBUtm61o6M04=;
 b=JeAcAEWKu8b0XRW/UfOUfEeJzxO+JrJa6X0mHeZ9y+fMNWUUFAxhLON6z3sJyYXR6CzzNqhhnrJMGnFebi3nDE/CxlG0wuguA8GetNaULoDQh/5JjCnyRb5icdFYYNK/HUSCxJKNZdmsdxapFlhHRdHyTQaL6M3mf4XsK2XI6D/3BvtcGu1R0uDm2VEUg3XeUfrviIxd//367wBTsfxOTo7bHW2vGXr//9DNUTlPr5FjCfNQyWJbHZonOdFI3hgida6uxbu3itP2RVmnikIA1EYg+wlLIDdyjEKtoLRyyLZfuf/laowoySJBrQnVx3oxGDCTnMBwDG/dASHLXNHLUg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DBfcKWAeD2QMODWGwwYrGIPf4x6l7NTjBUtm61o6M04=;
 b=kg3KSWssl5TRpkMnkridhnvqyVoeVPGDkzCQD8hpfHoIGHTBJFYywJN+7zpnKsfNkSeW18NDZMXyYnZl2qDvtdBMYdMsiDNlrAE9Ve6fkNi9dhdlvuVT9IhW9QCklrt4KX69+1Sf2NVST18VtYD4Hdg4GoYrCGjYF9RAfQTF7mE=
Received: from DS0PR10MB7224.namprd10.prod.outlook.com (2603:10b6:8:f5::14) by
 CH0PR10MB4987.namprd10.prod.outlook.com (2603:10b6:610:c1::12) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.8005.13; Mon, 23 Sep 2024 17:05:13 +0000
Received: from DS0PR10MB7224.namprd10.prod.outlook.com
 ([fe80::c57:383f:cfb2:47f8]) by DS0PR10MB7224.namprd10.prod.outlook.com
 ([fe80::c57:383f:cfb2:47f8%7]) with mapi id 15.20.7982.012; Mon, 23 Sep 2024
 17:05:13 +0000
Message-ID: <b4c554ea-b6fd-43ae-8654-0d4394b3475b@oracle.com>
Date: Mon, 23 Sep 2024 10:05:11 -0700
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 7/8] mmap: Add grub_mmap_get_lowest() and
 grub_mmap_get_highest()
To: Sergii Dmytruk <sergii.dmytruk@3mdeb.com>, grub-devel@gnu.org
References: <cover.1727025231.git.sergii.dmytruk@3mdeb.com>
 <5f5091b047916a4cab5d59716faeed0b2d519633.1727025231.git.sergii.dmytruk@3mdeb.com>
Content-Language: en-US
In-Reply-To: <5f5091b047916a4cab5d59716faeed0b2d519633.1727025231.git.sergii.dmytruk@3mdeb.com>
X-ClientProxiedBy: BY5PR17CA0034.namprd17.prod.outlook.com
 (2603:10b6:a03:1b8::47) To DS0PR10MB7224.namprd10.prod.outlook.com
 (2603:10b6:8:f5::14)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR10MB7224:EE_|CH0PR10MB4987:EE_
X-MS-Office365-Filtering-Correlation-Id: ab3c0aac-6f3e-48db-3c69-08dcdbf1e371
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?ZjBCQ0NYNEI5YVNnRUgxaWNUYjFGMGg5WDF6eGFDbXdPTVgzUUhoZ0dINnl3?=
 =?utf-8?B?aFp6TkdQMGNRamVxMGFHVFllR2lFZ0dXR3RyOVBFRzhMRnFhZkNZM1RxZjJI?=
 =?utf-8?B?LzNJOUIwYWlOaTZVbFJpN01kU08vejFBSHYrdmZVa1pDRHpwYkNyenZhVEtk?=
 =?utf-8?B?d25MWDFaNFB0Ylg4QmhVUXlRaS81VGZNdVZ6YWRRdnU5RU4yQlhrc0taTUVj?=
 =?utf-8?B?SEhIam1XTTFFcFl1dnMya1RWbnhsTUd6bUpqdTBtOTJ5SExYRWptb0hoTjBF?=
 =?utf-8?B?cm9JWVAzL1hYK0ZhdHVncEdyV0N5RHE5aGpBQVJQSUtxeldVSHhranBTSzF5?=
 =?utf-8?B?MFdHcUZBbFRYOU1BODdwSGpzTEhEMm5qUTkrenFyVmdaU1J4RzBoSUpwd243?=
 =?utf-8?B?by9oRDBRNG1hQWJJTzl2cVZGRU1qTjBMUnV6TEpMdWdSOUtJN0E2a0U5dWU0?=
 =?utf-8?B?Yktrbk82QXZkcU93L25IMWpTM0tvMlFsQ1VTS2UzbVl6VFBoSU9US1RMV1Ft?=
 =?utf-8?B?TmdZNGZ5ekJ0NDc4ZzQ1dGdBeUx4eFphRTZ4bFEyYTBMYmhJTDRSNHI0MkMy?=
 =?utf-8?B?NE1tMU5BRmNBaTRDWHNxZXk5eDE1Sy9YRGJrenFSNGxsOWc5YVEwcVRISnN0?=
 =?utf-8?B?ZG5DaUxNcHVlaU81b0dQYStnSUVQU1E0UXZoUTVMMEc4TVF1bmtQalZ0WnZX?=
 =?utf-8?B?cHF4ZDJxbEFQNkp5QkNEWkVjc09XYkd0ZHRNT3IwaTFpWm9uSEFEanVUb3ht?=
 =?utf-8?B?WSttZm05Njl3RlVVeHFhU1BWZUxPWHFjWWgzTnBMYndOc1d4dnd0Nks5L01v?=
 =?utf-8?B?bWNraTRPZnM1ZGRnYTJ2WUhJRGR3L01xZm40WTdyTjRMQVl4c1dyZUNRSEdC?=
 =?utf-8?B?eUpjUDQ4WUpPN1FNdVIxMllwVWJzTUtuakJsN1NBekQwdzY0eFhTaTRaR3BP?=
 =?utf-8?B?cGV2TWNsYU92cWVkN0J2djNObjUxUmhVMmhrRHFpV0lRcTVqek0zeUYyN1Q3?=
 =?utf-8?B?aERQcm0rMFJJTEtVejFGbW1HM0dTN2R1Q0srWFlUV0wreitOSE9zUDBkbWNY?=
 =?utf-8?B?dzVydTJJM2p1a1FtcERORllxN0xYYUF6K2UrZ05zaDVQRU45QkpUcDZoVTdG?=
 =?utf-8?B?TlpTaW5qdHVhNkZjMlJOTWUwbzNXeG01TlZFWkxHS2FScy9FZ1BGSjlYOTdR?=
 =?utf-8?B?Y2F3alZPUG1EdUxlb3NuYWxvK0ZMWm5GL01mMU56OTF4SnRRakNuYklXWEVj?=
 =?utf-8?B?a1IzMGpqaEs0SUU3VzA0VlhqdTg5WVhESU5qTktXMzR6Sks5RnRxWW5YbE1q?=
 =?utf-8?B?WEhBZ2FiUDVrcG44MTdqS2NNQklKVDYzTFMxMlVYZmlXYTIyQTE3S1VHQnJl?=
 =?utf-8?B?OGtKeWZ2OE5Ed3Z2MmlXMW1hd1JQY3NDZHpSaVpjQkg5T3hwQWx5Q2ZvNWdU?=
 =?utf-8?B?Wko1ZTdYd0JzRjVSVVZVMnMxenhjYkFOc1pLdkI1RnIyQUo2cVFHUlhCYkdw?=
 =?utf-8?B?SFFMMEVkL2paVFduaEUzV1lHQ2lBaUpsS0VldmFuSmxDTEwxWnp2ODBXM2tq?=
 =?utf-8?B?M0xmV0hyOXRMelBnaWJ2OVBJSVB5MFJpRnV2S1Q0UXlDbU5kVWg4N042eVQy?=
 =?utf-8?B?MG9CRXBjWHJTVXFmeFdFZGlFYzZJNVlwODJMOXpuUkhEMGFMNWdSRG9GdW1k?=
 =?utf-8?B?MUp3L2k0ZjdPbkFmbnFEVGV2OHlCZU1oUnQ2dFBYclBoTldmcXIzb0d3PT0=?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR10MB7224.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZDEwTHo0emhNNThOZldzd216K0dyUTRIekxiVEIyWGFWZ0Z3cHQwSWdyaE5p?=
 =?utf-8?B?WnREeEVDNWp4THFzVzZCUVp5UUt4c1duVmdxdy9yRnp2bTVQQVJFc0pvWHUx?=
 =?utf-8?B?czA5UUwwODJFalU0UThmMzFZQWVoMHN2dUVYM01tSDB6NnFWbnYvY1pYZmQ2?=
 =?utf-8?B?WEJ4c3cxYllmcWhURWVYV3BoVW5Sb3VCR1IrTEs2ZUl2bjZvcjA5Z2I4Wld2?=
 =?utf-8?B?RXpyN2pnUHVIcXhkR3M4SEc3WThGcVREdlFISlJwbVJ1b0VUVk9DYTRFUGpu?=
 =?utf-8?B?TThDR3ZLSGpkL2VaQTZSSUg4dnFRbjRIeEVjNXVaOURhbWlydXRuaGxxRW0w?=
 =?utf-8?B?UXhEUjNVZjZXVktyL2VtWnc1aG1UU3VaWTAycmd1UUMxTEhxYTVnaisvNEtj?=
 =?utf-8?B?Y1hGT2o1d2lpcEtnRHNUZVdMTUxPRUhPb2taSERNRlpOeFBkSk9LM2tDTVpM?=
 =?utf-8?B?dHNTK3FlVDVvZUZvdUEwZzRmaENiWUM1TGxvYlE3a3NyU3FFcjlsbklZZXI0?=
 =?utf-8?B?V3RZQUhHUlM0Q3JBakdGU2cxTXd4aGhsM2JrcldGaEVHZzlTd2E4b05BWWlD?=
 =?utf-8?B?K0ZZbTg0LzM5OUZXeGx2bmF3Mk9kM1JzcFV1bHBTZFZOMEVseWxscXNEU09z?=
 =?utf-8?B?dzZLK29lbUZ6RGNiWFFXTyt6eE12WER3MndhQTViRWQzZml0d2xEbHFpOVVq?=
 =?utf-8?B?eDM2M2lkSXV1NUJWSUtkb2MxM3hGUXNGMkx2M250T2hhVlhxRlpGWWZ4amZU?=
 =?utf-8?B?UURIa3JFVXJNZFBwZFBiN2IybzJjeWJSa3J1aXE2cDVCQWROSXVDMVAycU5E?=
 =?utf-8?B?cXhEcnRvMzlVMTJCRC9SbnJpYTNGL216am1BeHc4TTNSRGZ1Y1g1UjQrNjd0?=
 =?utf-8?B?a3Y3aUhLZzB0b3dsRE9SZEk3ejJxb2JzZXlEdmpUVGpzWTVHWEVEbDkralFk?=
 =?utf-8?B?TWJPcS85NU9VcS9UamJFczNGQ0JuK0E1U210cm9hbXl4ZEJ3eENXZU9jNTE2?=
 =?utf-8?B?VlNYSFFqQU5jako3emwxd2tPTnlpRndCWC9mcTBsNUtPYmlDZGZFQk1Vclhp?=
 =?utf-8?B?aENFT1BvbGFVWis4b2JzblUzNUJvTXFjY0l5NmhkY0xzbUQrQ1pDV2JaTDcz?=
 =?utf-8?B?YU5FREFOdVhsQWU3K0xqaW1tdE9TdktxR2VxcFhtR0F0dkRTZTF1Q1hHL0RV?=
 =?utf-8?B?QjFseUlWWnNSbzlCdTNFRFlBZkxVRUdMblpsRTNmOXBoaDdUK3pIVE50YmZp?=
 =?utf-8?B?ai9jRDZVdzlVeHE0emN6V0pyWDk5ODh6RFhpUDN4YnRrbVNFUU9IY0RaVytT?=
 =?utf-8?B?ZzZtTm5ZTkgrVzJtL09pOG84dGswOEFtWlpEMlQzTy91L2FpUXBFejZkdnB5?=
 =?utf-8?B?TE1WbXBHTzlidG5OZlVGWC84aStEV1JqMjhERXB6U3Z6ZWtnaEVURTN3Vkha?=
 =?utf-8?B?UlE1N01Ta0Z2VmJ4N1V5dXFSV1JBMU9xVzNsd0FqeFVWUVRqQVZtZFJQbjlO?=
 =?utf-8?B?V01jUS9jem5oRm5RdUF5ai9iUklHTFdrdDRjN2VQUGF0NzdaclFIMFFlZFlF?=
 =?utf-8?B?aXB4YTdSekNrVUF3QXNBTUZVWFVyZGtHM3R0ajRoUzdONXVidjdrTEY5U2tn?=
 =?utf-8?B?QWc2dE9STW9XS2NFL29rOXZhOUJHakl5ZWl0OHFUNHFNTUpISklWZ2JlKzlU?=
 =?utf-8?B?dFJJcWpVOThwb0YyblMvSUhod01NQUMrTnQzTU5kdmNLYmVDM0lsMUlKZDlV?=
 =?utf-8?B?UUI0cXVBZG1PRTJEVURaWGhzUnIzZTNZQW9PLy9WVXgwQ3p1aWJUaGFZSGRn?=
 =?utf-8?B?NE5hNkRjUVFGYjZiYlFaZmlIeUFDZmhkRzhMRmVLY0hOckdLRldVMXJYU3JL?=
 =?utf-8?B?VFNuTW9CYXFhM29XOXB1QklVS3VmUWEwUU91UUJONjZqejJONDNqQXFvWVI1?=
 =?utf-8?B?NzdCZkFVN3dtRnl5NTluUXhHUEEydC9ZR3BTSlJVL2FocUZqaXlmdCtoY2dM?=
 =?utf-8?B?VGdIWWlXUzF5anNZcWFnUWRkNzU3bUNVNklMSHhWbjFpYjZQSkw4MkM4RTFI?=
 =?utf-8?B?K3JXWUxrcnlrNFN6cUtXaXE4a3Q5SVpsbHNmTkEveGRUTDRYbXVuZVQzUTFn?=
 =?utf-8?B?UnZTZ25lajdpV2VaUVVJSFhkZXh0aGRLT3c2Lzhub2xrYVA3WHZyUWw3UERo?=
 =?utf-8?B?N1E9PQ==?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: ORaTAX9SmLiU9PKXBQONPF+SoZgoHsCWsCAZznJfsYndYjom5bFuJzzI3nh9rBGKOVlQSlnnz1H6XG4b6IsT+CqsxYqYwJ7cxRs9ruOfo++A+oMRqm+Rv/nZ8HnUJ20S4vegF5NKUp+WrFyVDPE8K5eRGeVAKAc6qSqNnI4Yvrlo/Ok+/COVgCNxYB2AecQISxF91LoTA+1+1zTNIy8UNvSPooRBzLpu38g0cXXhz8zNd+lcGtYJ2wYn5zSqdkAbJ6YYHobXseERwkOTG/q1hHm/5NfTF891y9F+8aiajm+POHOlCON9xATNnxBdml2JQV1lGiKEn41ARsgAYcQzs5XZyBJhfZ2T0ZLEwQtqvHrlyAEOx3xhF1/m7ynulcXF7VHp94FS1AeReGf13MqQAXmeVb0ZSnPT1XQf1RLEgp9A5afKvX190hWi4Ed742gTFVvtmdwcTBO4cE+rVug4eHZu0auaedMhX5cdgwu/Ul40/ks0tKkhGzN8Vv63vsyYofwhJ17xi1kLmJJI7ufz60LxxahoTYL7H4pzFpyNrkLZ+F9F4EW2Y3WxZ6bvMBwjMhH8u+TyBuFaPqTV3X6W3BFPZwOnyTUwEHNRljKkDCg=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ab3c0aac-6f3e-48db-3c69-08dcdbf1e371
X-MS-Exchange-CrossTenant-AuthSource: DS0PR10MB7224.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Sep 2024 17:05:13.0985 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: DlXfaPPv2F7+Ryou/eIIdK30H3h48xGYHcLwLUMKElgfpBXBda7OhBFdB/Rz5d5dfCdTI38B3MCGYeWQNY2wtuLb1WAwRlsUyBp0uoYTadk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR10MB4987
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.60.29
 definitions=2024-09-23_13,2024-09-23_01,2024-09-02_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxlogscore=999
 malwarescore=0 mlxscore=0 bulkscore=0 phishscore=0 spamscore=0
 suspectscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2408220000 definitions=main-2409230127
X-Proofpoint-GUID: _c0zezIh5o-zwc6BjOKoV09f5MtuqUdp
X-Proofpoint-ORIG-GUID: _c0zezIh5o-zwc6BjOKoV09f5MtuqUdp
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=ross.philipson@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
IEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KPiAKPiBUaGUgZnVuY3Rpb25zIGZpbmQg
dGhlIGxvd2VzdCBhbmQgaGlnaGVzdCB2YWx1ZXMgd2l0aCByZWdhcmQgdG8gdGhlCj4gcGFzc2Vk
IGluIGxpbWl0LiAgUGFzc2luZyBhIGxvdyBsaW1pdCBvZiAwIG9yIGEgaGlnaCBsaW1pdCBvZiB+
MAo+IGNhbGN1bGF0ZXMgbG93ZXN0IGFuZCBoaWdoZXN0IGF2YWlsYWJsZSBSQU0gYWRkcmVzc2Vz
IHJlc3BlY3RpdmVseS4KPiAKPiBTaWduZWQtb2ZmLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5r
aXBlckBvcmFjbGUuY29tPgo+IFNpZ25lZC1vZmYtYnk6IFNlcmdpaSBEbXl0cnVrIDxzZXJnaWku
ZG15dHJ1a0AzbWRlYi5jb20+CgpSZXZpZXdlZC1ieTogUm9zcyBQaGlsaXBzb24gPHJvc3MucGhp
bGlwc29uQG9yYWNsZS5jb20+Cgo+IC0tLQo+ICAgZ3J1Yi1jb3JlL21tYXAvbW1hcC5jIHwgODMg
KysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKwo+ICAgaW5jbHVkZS9n
cnViL21lbW9yeS5oIHwgIDMgKysKPiAgIDIgZmlsZXMgY2hhbmdlZCwgODYgaW5zZXJ0aW9ucygr
KQo+IAo+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvbW1hcC9tbWFwLmMgYi9ncnViLWNvcmUvbW1h
cC9tbWFwLmMKPiBpbmRleCBjOGM4MzEyYzUuLjgwZDZjNjBiOCAxMDA2NDQKPiAtLS0gYS9ncnVi
LWNvcmUvbW1hcC9tbWFwLmMKPiArKysgYi9ncnViLWNvcmUvbW1hcC9tbWFwLmMKPiBAQCAtMjYs
NiArMjYsNyBAQAo+ICAgI2luY2x1ZGUgPGdydWIvY29tbWFuZC5oPgo+ICAgI2luY2x1ZGUgPGdy
dWIvZGwuaD4KPiAgICNpbmNsdWRlIDxncnViL2kxOG4uaD4KPiArI2luY2x1ZGUgPGdydWIvc2Fm
ZW1hdGguaD4KPiAgIAo+ICAgR1JVQl9NT0RfTElDRU5TRSAoIkdQTHYzKyIpOwo+ICAgCj4gQEAg
LTM0Myw2ICszNDQsODggQEAgZ3J1Yl9tbWFwX3VucmVnaXN0ZXIgKGludCBoYW5kbGUpCj4gICAK
PiAgICNlbmRpZiAvKiAhIEdSVUJfTU1BUF9SRUdJU1RFUl9CWV9GSVJNV0FSRSAqLwo+ICAgCj4g
K3R5cGVkZWYgc3RydWN0Cj4gK3sKPiArICBncnViX3VpbnQ2NF90IGFkZHI7Cj4gKyAgZ3J1Yl91
aW50NjRfdCBsaW1pdDsKPiArfSBhZGRyX2xpbWl0X3Q7Cj4gKwo+ICsvKiBIZWxwZXIgZm9yIGdy
dWJfbW1hcF9nZXRfbG93ZXN0KCkuICovCj4gK3N0YXRpYyBpbnQKPiArbG93ZXN0X2hvb2sgKGdy
dWJfdWludDY0X3QgYWRkciwgZ3J1Yl91aW50NjRfdCBzaXplLCBncnViX21lbW9yeV90eXBlX3Qg
dHlwZSwKPiArICAgICAgICAgICAgIHZvaWQgKmRhdGEpCj4gK3sKPiArICBhZGRyX2xpbWl0X3Qg
KmFsID0gZGF0YTsKPiArICBncnViX3VpbnQ2NF90IGVuZDsKPiArCj4gKyAgaWYgKHR5cGUgIT0g
R1JVQl9NRU1PUllfQVZBSUxBQkxFKQo+ICsgICAgcmV0dXJuIDA7Cj4gKwo+ICsgIGlmIChncnVi
X2FkZCAoYWRkciwgc2l6ZSwgJmVuZCkpCj4gKyAgICByZXR1cm4gMDsKPiArCj4gKyAgaWYgKGFk
ZHIgPj0gYWwtPmxpbWl0KQo+ICsgICAgYWwtPmFkZHIgPSBncnViX21pbiAoYWwtPmFkZHIsIGFk
ZHIpOwo+ICsKPiArICBpZiAoKGFkZHIgPCBhbC0+bGltaXQpICYmIChlbmQgPiBhbC0+bGltaXQp
KQo+ICsgICAgYWwtPmFkZHIgPSBhbC0+bGltaXQ7Cj4gKwo+ICsgIHJldHVybiAwOwo+ICt9Cj4g
Kwo+ICsvKgo+ICsgKiBUaGlzIGZ1bmN0aW9uIGNhbGN1bGF0ZXMgbG93ZXN0IGF2YWlsYWJsZSBS
QU0gYWRkcmVzcyB0aGF0IGlzIGF0IG9yIGFib3ZlCj4gKyAqIHRoZSBwYXNzZWQgbGltaXQuICBJ
ZiBubyBSQU0gZXhpc3RzIGFib3ZlIHRoZSBsaW1pdCwgfjAgaXMgcmV0dXJuZWQuCj4gKyAqLwo+
ICtncnViX3VpbnQ2NF90Cj4gK2dydWJfbW1hcF9nZXRfbG93ZXN0IChncnViX3VpbnQ2NF90IGxp
bWl0KQo+ICt7Cj4gKyAgYWRkcl9saW1pdF90IGFsID0ge34wLCBsaW1pdH07Cj4gKwo+ICsgIGdy
dWJfbW1hcF9pdGVyYXRlIChsb3dlc3RfaG9vaywgJmFsKTsKPiArCj4gKyAgcmV0dXJuIGFsLmFk
ZHI7Cj4gK30KPiArCj4gKy8qIEhlbHBlciBmb3IgZ3J1Yl9tbWFwX2dldF9oaWdoZXN0KCkuICov
Cj4gK3N0YXRpYyBpbnQKPiAraGlnaGVzdF9ob29rIChncnViX3VpbnQ2NF90IGFkZHIsIGdydWJf
dWludDY0X3Qgc2l6ZSwgZ3J1Yl9tZW1vcnlfdHlwZV90IHR5cGUsCj4gKyAgICAgICAgICAgICAg
dm9pZCAqZGF0YSkKPiArewo+ICsgIGFkZHJfbGltaXRfdCAqYWwgPSBkYXRhOwo+ICsgIGdydWJf
dWludDY0X3QgZW5kOwo+ICsKPiArICBpZiAodHlwZSAhPSBHUlVCX01FTU9SWV9BVkFJTEFCTEUp
Cj4gKyAgICByZXR1cm4gMDsKPiArCj4gKyAgaWYgKGdydWJfYWRkIChhZGRyLCBzaXplLCAmZW5k
KSkKPiArICAgIHJldHVybiAwOwo+ICsKPiArICBpZiAoZW5kIDwgYWwtPmxpbWl0KQo+ICsgICAg
YWwtPmFkZHIgPSBncnViX21heCAoYWwtPmFkZHIsIGVuZCk7Cj4gKwo+ICsgIGlmICgoYWRkciA8
IGFsLT5saW1pdCkgJiYgKGVuZCA+PSBhbC0+bGltaXQpKQo+ICsgICAgYWwtPmFkZHIgPSBhbC0+
bGltaXQ7Cj4gKwo+ICsgIHJldHVybiAwOwo+ICt9Cj4gKwo+ICsvKgo+ICsgKiBUaGlzIGZ1bmN0
aW9uIGNhbGN1bGF0ZXMgaGlnaGVzdCBhdmFpbGFibGUgUkFNIGFkZHJlc3MgdGhhdCBpcyBiZWxv
dyB0aGUKPiArICogcGFzc2VkIGxpbWl0LiAgUmV0dXJuZWQgYWRkcmVzcyBpcyBlaXRoZXIgb25l
IGJ5dGUgYWZ0ZXIgbGFzdCBieXRlIG9mIFJBTSBvcgo+ICsgKiBlcXVhbCB0byBsaW1pdCwgd2hp
Y2hldmVyIGlzIGxvd2VyLiAgSWYgbm8gUkFNIGV4aXN0cyBiZWxvdyBsaW1pdCwgMCBpcwo+ICsg
KiByZXR1cm5lZC4KPiArICovCj4gK2dydWJfdWludDY0X3QKPiArZ3J1Yl9tbWFwX2dldF9oaWdo
ZXN0IChncnViX3VpbnQ2NF90IGxpbWl0KQo+ICt7Cj4gKyAgYWRkcl9saW1pdF90IGFsID0gezAs
IGxpbWl0fTsKPiArCj4gKyAgZ3J1Yl9tbWFwX2l0ZXJhdGUgKGhpZ2hlc3RfaG9vaywgJmFsKTsK
PiArCj4gKyAgcmV0dXJuIGFsLmFkZHI7Cj4gK30KPiArCj4gICAjZGVmaW5lIENIVU5LX1NJWkUJ
MHg0MDAKPiAgIAo+ICAgc3RydWN0IGJhZHJhbV9lbnRyeSB7Cj4gZGlmZiAtLWdpdCBhL2luY2x1
ZGUvZ3J1Yi9tZW1vcnkuaCBiL2luY2x1ZGUvZ3J1Yi9tZW1vcnkuaAo+IGluZGV4IDZkYTExNGEx
Yi4uOGYyMmY3NTI1IDEwMDY0NAo+IC0tLSBhL2luY2x1ZGUvZ3J1Yi9tZW1vcnkuaAo+ICsrKyBi
L2luY2x1ZGUvZ3J1Yi9tZW1vcnkuaAo+IEBAIC02OSw2ICs2OSw5IEBAIHZvaWQgKmdydWJfbW1h
cF9tYWxpZ25fYW5kX3JlZ2lzdGVyIChncnViX3VpbnQ2NF90IGFsaWduLCBncnViX3VpbnQ2NF90
IHNpemUsCj4gICAKPiAgIHZvaWQgZ3J1Yl9tbWFwX2ZyZWVfYW5kX3VucmVnaXN0ZXIgKGludCBo
YW5kbGUpOwo+ICAgCj4gK2V4dGVybiBncnViX3VpbnQ2NF90IGdydWJfbW1hcF9nZXRfbG93ZXN0
IChncnViX3VpbnQ2NF90IGxpbWl0KTsKPiArZXh0ZXJuIGdydWJfdWludDY0X3QgZ3J1Yl9tbWFw
X2dldF9oaWdoZXN0IChncnViX3VpbnQ2NF90IGxpbWl0KTsKPiArCj4gICAjaWZuZGVmIEdSVUJf
TU1BUF9SRUdJU1RFUl9CWV9GSVJNV0FSRQo+ICAgCj4gICBzdHJ1Y3QgZ3J1Yl9tbWFwX3JlZ2lv
bgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWIt
ZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5v
cmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
