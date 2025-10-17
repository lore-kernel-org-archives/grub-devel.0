Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 089E6CCD195
	for <grub-devel@archiver.kernel.org>; Fri, 17 Oct 2025 11:38:30 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v9imX-0005dF-BL; Fri, 17 Oct 2025 07:38:01 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1v9imU-0005aW-HM
 for grub-devel@gnu.org; Fri, 17 Oct 2025 07:37:58 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1v9imL-0006Uy-2w
 for grub-devel@gnu.org; Fri, 17 Oct 2025 07:37:58 -0400
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 59HAg6q4029088;
 Fri, 17 Oct 2025 11:37:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 corp-2025-04-25; bh=KM+UolAVwbk1D1udaavIr0J6HN7Yri1+j5xNIY6vi1s=; b=
 anKzQewCcH2vi6JBD+p8VSacS8fBcva03k64SGiCypEuP+eiOEz0u7jDaglhfMvc
 /Q3gzear/8RYgRrvwC7KfKbr1DJA3b7MtOJ3NFnlRE+tk63Yz7+pdJAzyQnX4n/D
 XfM1qWFq3nVzCYqqAATQVs9VNxM8BhZADZUgA7EFZugmRMyOc7c2IUqn3ViXjKzX
 3O0A7uhvGgXo7tB+pqmR2yWpPD981+cs77cKDYx1cMAtoyVHw+kcpJwmkui1iakP
 Ck19b8qDoSwXXOE9x63leEIX9ir2w+/D7XySTxxL6kgnPAYH/HnVIkVIzDY8F60A
 ibpUFKAmHUqAGLd+tdqJXw==
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 49qeut2pay-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 17 Oct 2025 11:37:30 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 59H9eHmM026034; Fri, 17 Oct 2025 11:37:30 GMT
Received: from mw6pr02cu001.outbound.protection.outlook.com
 (mail-westus2azon11012024.outbound.protection.outlook.com [52.101.48.24])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 49qdpjyq20-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 17 Oct 2025 11:37:30 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Uf9Try5tp+6gSndJSYtRpGPFMxxtp62puwyxAEQD+JkjBNDTa1akmreJQNOSooWbf5IOFJZaYZYA1VUiyf64Kjnp4t0ZOlV2IYvgyC1tINYUZLufbCRcALnCGl0UVc24k1c+zhSpCN6LxiCoTtoBMZFbBLAr4QcAp75FOATuRIwcVgprMcka78af/ZyQrzhVzQ6DV1CLAVdU4EJzaoNAZbiBIdY+DiLHjpQjNOUBWhEvmjEGzOPFrHqXTIZqky1oKaVHefkVyV1a9q7YnfFHIrKx1rW03DzQL0UtSnEwkHW+3lSnvcTTr/g+PhxR8BiCs+NyAtPp69EFszz6Bx5dUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KM+UolAVwbk1D1udaavIr0J6HN7Yri1+j5xNIY6vi1s=;
 b=FuxKuTvzbCtHMZPcPlyVw+e9BoImlo87W81Eh5ixLPZ+Zu2DrwA1OQZyIHrtFxStJVjUNajXEX+X1g9AaJL3WRn6BAZWeF7EvS3vJlgHj6/5yLQDCoTqp5eRo+p0bOIgMDINCjLNq1K6IQA4m40H0/rTtr2dk270drev8/V65+PMLC1SsqVRCPQ6YMrQwItnpKPkO+tkFAXJGlTiN5Mp9roW7e/iRfdxPOCxJlUi2agUcvYRFjFFjjE/auR0MEIg4oTJAf2fkuOaySfGCHyhr/zcVW5LWi48SrY0ukzr5Ei0V5UOSef/98B52/JfWa0KpQA89CKl4PjBPXmWfApLBA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KM+UolAVwbk1D1udaavIr0J6HN7Yri1+j5xNIY6vi1s=;
 b=VvjRXoiLGGF6qZOPvE4h97/Gf4ZshHKTeQR1KwZ8NmHTpeQMrdwCZVDTZP8eXGyOhrPc8tVDvAS2YhQmVFXXMymIqnUcSa2/M98OQSsPCI6Wr3fKV/xGoXTulTyS2jOPe7oyWl5wwBpSNASKFapemrms6mOdY9GB+aGdjE1gTxo=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by SJ0PR10MB4607.namprd10.prod.outlook.com (2603:10b6:a03:2dc::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9228.10; Fri, 17 Oct
 2025 11:37:26 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b%5]) with mapi id 15.20.9228.011; Fri, 17 Oct 2025
 11:37:26 +0000
Date: Fri, 17 Oct 2025 13:37:21 +0200
To: Askar Safin <safinaskar@gmail.com>
Subject: Re: [PATCH v2 0/1] Correct Video Corruption for EFI Plus Bochs/Cirrus
Message-ID: <aPIqcWmygilWKDqY@tomti.i.net-space.pl>
References: <20250930022340.146838-1-adhamilt@gmail.com>
 <20251014085926.27196-1-safinaskar@gmail.com>
 <CA+04=DaY8DRLGpDTTgQ3sihCC5YuCHbuoDCSGCeAHqP0ttXNPg@mail.gmail.com>
 <aO+iDXshBP5Mxnkm@tomti.i.net-space.pl>
 <3boqeafidphhrxmbzc7ojp6a4ezwdcoxphjcwpaa2jlhgdpwkz@he4xf627vqik>
 <aO/Qhqoa4lclO7F6@tomti.i.net-space.pl>
 <CAPnZJGB_w9ZUjowHHfiPz-UuLWzyk3LDcNu78UpOkov+ugjkxQ@mail.gmail.com>
 <aPDLQbPaPtR1fCK1@tomti.i.net-space.pl>
Content-Disposition: inline
In-Reply-To: <aPDLQbPaPtR1fCK1@tomti.i.net-space.pl>
X-ClientProxiedBy: WA2P291CA0004.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1e::8) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|SJ0PR10MB4607:EE_
X-MS-Office365-Filtering-Correlation-Id: 8220eae0-01b5-413b-907a-08de0d718bef
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|366016|1800799024;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?TjNSck5UYUU0S2tubGp2Tm0wbGJtYjgwT2ZrVXArbGxqajdCMXMrV0RRY0lZ?=
 =?utf-8?B?MWZkckZndXUwVS9IVnEvWmlhZ0NkcEZTc05FMmhDUXhWK1dNSDlJc1ErZ1B4?=
 =?utf-8?B?L0ZiT0JSSThJMGkweHpjSmdsV0dmeXJVek9FWlBjeC95NUdDVXVoL3h1aTZJ?=
 =?utf-8?B?QitRWEd1bGM5bkVQRzJ3WW9DWXBHSUhCRmF6K05DYk9hcURIenlnUHBoSERZ?=
 =?utf-8?B?eXZteUFCYUxEbythVUFvbmt2Nng5RUhqVFNlS003VUIwMnRZY2pxTWxFb0hy?=
 =?utf-8?B?dHIza3dkZmIrdzcvbStubDhwY3MzNFp1TU4wTDlGOUJrT0l3ZmJIT2w5TC9X?=
 =?utf-8?B?OERjVzdJdmhBcWk1ZlB0b3FPZ1pQOXhJMVViWXVESUh6M3RWWWN2VTUrQkgw?=
 =?utf-8?B?Yno3Z3JISDNLVlpwRHR6dG84dGFIbVhJLzQyRUMrVy9JU3BvWlRuRG5yamNY?=
 =?utf-8?B?YzUxZjQ1USt0dEFiOXJkWENmOFVUSXJpa0hRZ1RJSmhIN2dUUjJEby9wL1Br?=
 =?utf-8?B?Nm8vVUtrSC82WE03OEhlS0o2UlpESXluN0RrYkgrdzV0algwTjhGOFB6RlZC?=
 =?utf-8?B?WmkvZnV6R0hGRkx6eTlya0loTTcraDBGRmUyOEVmdmYzZkx4ckl3RHczSHJK?=
 =?utf-8?B?cVVJZ1dFRDJSRjNOVGp3YW9jcHVRRzE4aDAxUHpOZHVueHR0YVZUazlGUXdN?=
 =?utf-8?B?Vk9lT3dXZXE3bTNVcEtZOWNEV2lmejZDRGptYVlmd2RtOFEvWHYyWlJnY3ZZ?=
 =?utf-8?B?QmY2MG1PRGVndG1XQUJ4RHQxMVM0WHhBUGs3RVVyOGpqREtUN0FtOWVFNzd3?=
 =?utf-8?B?dXY0eXVXWkJuaVNiQkJmQUYzOHpNRWx4bmk1WHNwa21OZHVoNTJPcm5Udk5v?=
 =?utf-8?B?ZGtsMStOaldrdXM4U1pEeXI1T3JsaUsvZ0dDd1dvWXhTTTRqZ1A4OXBFQUk3?=
 =?utf-8?B?aHFYVGNZY0RhV3JKYWc4SVJXRzFiVlQxLzhlakhTN29lQmRnQXdxWVdBTTIz?=
 =?utf-8?B?cmNNR2ZNdndrcENlUnBobVM4Q3JrbXRkSWpaM0kvcVFkbW5VZzVkN3RiWHdO?=
 =?utf-8?B?UHNKMDVZcVRWVHRBTGNsWTEvaUlOUGozcXhWSVZHdm5SUGFaUGZFcmh2d1Vt?=
 =?utf-8?B?Wk9XYWNvMUFaTjVsczBQb2RjeHBIUTU0VVAyWGpQRHp5ZnMyOExuMG5STlVZ?=
 =?utf-8?B?bXZhdThaTTFTcWpDenl3VUU0bjNIUE14SVU3Um8zZng2ZksxM29zdmZkQ05E?=
 =?utf-8?B?MEZ4clhmZzBDcGQ3WGx2WGJJZjRIbGQ4M3kyWEEvK2FmOC9ucTlybDU0YW10?=
 =?utf-8?B?N3BqSUxlRTdTYTgyQUFadW9CQzZDbVdVQVZ4bkp0Ly9jMlJZd2xWTHhhK09s?=
 =?utf-8?B?U3JsM3paTlNtMlkySjVjK083S2E3Z1FPNktnNGU2azdSbzJDUXg3WUdWQ0Vu?=
 =?utf-8?B?cFFydmtiRGJiR0EvRGhnMHp2R3JseDZWSU5jdGpNNGRFcmZBbWZkbWd3M002?=
 =?utf-8?B?Ti9RMno3a0ZWZCt5TmRjRU5KMUZZOVFwdyswSlViaFlPNnk0L24xSnRjMHNE?=
 =?utf-8?B?ZVFFMXROYXN2QmE5VUZOWUwwK2QrQ0pLRjMxZENIR3lsVGJCQmpVcnBHb2xN?=
 =?utf-8?B?K05xSS82SlVUTTZoclBxRDFnNFRrakZUdnB3SjVHWnB1S3JEWlM1d05SaVJE?=
 =?utf-8?B?N2FXcDRRUjdMM3dwVGJQQWNISmR4cEdyR2JCcnRHeGFNWnFZTUdmNFhtbitB?=
 =?utf-8?B?RWRtV3ZzUUg5d2pjM1ZHRFhBa2czVmxSUEJ0eVRRWUxVQ3BhWXpaNGIrZldF?=
 =?utf-8?B?RHlKMVB4VlpraGtoMkJzcSs0ZFM2eFJBZXpiWDAwLy8xUDE3dnVpbkpWVU9G?=
 =?utf-8?B?RnVzQVFKbkVOMkE3MWRMUG5IeDhhN3lhRjNXZy9XRjBWajZsek9sNTJzZEph?=
 =?utf-8?Q?o2S/V4u/r8ZFw9QFUbq3Aqaw9XfmjZiu?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(1800799024); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TTdreTVnUEhEMXRJVTJWWFgwU01IK0M3R0tya1BzREIxTzhpa1E3SnpBV2cz?=
 =?utf-8?B?MXdoVHU3c1FmaUJhd3lDSEdVQXB1UjZ3R0NFMmN2ZFpDVWtyaG4xRXdBR1RI?=
 =?utf-8?B?ZDhLaHo3WnJCUVNVWlZjSHJJUnR2aFlKNUFtdWNUVzRRQ3pya0prMHR2bXkv?=
 =?utf-8?B?aHNjMk5mcXRGemJTUzFvN0YrR3ZnU2V0STlNSVdYaTFIMTRzbFhVNlBpaE15?=
 =?utf-8?B?YjlZZ1haMEhicHFHOFFHaXFPRVdsYmRLU3FNQnViaGtOQVQ5REZjc3dHblZX?=
 =?utf-8?B?WG9YOXM3WXByZVpOUXN4K3ZnS2JZSTVyd2c2MytiUkFnTTlNdllkTUpPUnBw?=
 =?utf-8?B?RXFVTnVDeG5PRGZBUDZYSEgvaCtrc0UxVEt3UzZ6Vm91MzMySytnRGk4cVdn?=
 =?utf-8?B?RWJOUFBic0FURnV5Q2tmM2lvWGVlcEcxT3ZkdWVIcXZPOTZrSDVUckxZRWhl?=
 =?utf-8?B?UVMwYVJEbnBZUDZFU0dBbG9Jd0oyTklnT3h2NVVLZC9wQlorblBqYnorMGk1?=
 =?utf-8?B?TUFKZjJnOWhPQit1UStNR0JkUXRHVlRLZHM2dmtKdE1wYXVTN2t1M3FkTWQr?=
 =?utf-8?B?cmdKT04xaHhIYUxiV3ZZQkhBanZWMGw3MWhiTHk2cjBETG5zSHZBdG5mRlQ4?=
 =?utf-8?B?QmFORE5iOGRJV0JzTG83RnVTeEhnOUxXaDdkTEZwSUtuMHFxNWFkZXF1M2tn?=
 =?utf-8?B?SHBNWURYeDFSRTBnR1RUVDVaa0NHWXRPQklWZERzNnN1R3JTYU9lYnd5MnAr?=
 =?utf-8?B?STFPa3JlQmw0OWZlSWZJN3lwU0s1WllXZkFUWWFUSTQvUnMrOE5Wc0dXdGFa?=
 =?utf-8?B?MHJPS0lvOHNxMUpGUXBVMnkyS2twWmZDNmtJMjRMbENpR3B4eFpuYjFlUmVE?=
 =?utf-8?B?dUF6bVFLMXNGc2YrN1ppRG1IMWFmODlVYytPclppb3VXblJseEVSOVRFWEhM?=
 =?utf-8?B?di9DZjRsQU5IRlNuZm9WeWtKbjJVWUE1MGdQeklrMmJwYVlFbjIyOG5ZaURQ?=
 =?utf-8?B?M1FycXlGTk9WZXBQQlIvY0M0OEZOSkFDVmVoc2picStOWFRreDIrVFlUWEZI?=
 =?utf-8?B?NXk1bnRtZFFHT3QwbDBmQkFqb1htcTZUbEc5Sjg2VmdiUWVvNGxWNFNhaHNi?=
 =?utf-8?B?Z21XSUp5Z2ZnNXUrbTRuamdmQm44Z1BjQ0pOYmYwSUJSS2N2aGxNOUtaYWl5?=
 =?utf-8?B?MVBwSmNuTlRoVUltdDlZeFMzNkxkazNJd0FnWnloR0lZR1JzMmxna2ppSWpt?=
 =?utf-8?B?cjQyUWR6ZVh5U0pNcUZCc05qeVY2Z1BHeGNaaTB5QzNvRDVxWFBNUng4UlJM?=
 =?utf-8?B?VFlqbmNlV2NhdGdvTkR6cGkvREU3NXNPUnBPVnlIS0xybHhyRGI4eDBwcE0x?=
 =?utf-8?B?RDM4YW5NOFpuc3dhZHhPRXRLdnErK2s1eXBuUFRLVEpxMlY4UUJoaGRJRmpp?=
 =?utf-8?B?WWZwcTM0R1hqN2JmcnJXdlJxVm1ZMGFVWFBreHdxV0NkY3EraVBUemRNZ3Ja?=
 =?utf-8?B?emhZWExCQ3A2UWRNYUk2SFU1UXhSTGpaQmtHZmtaSVRDZ3VZbTRiMldMVDNB?=
 =?utf-8?B?Vjd2aDRLemRRVXYzdlJMdUxDZ1NtSFRqWnR0dzBOT1pVQjVqVERpWmo4dy9v?=
 =?utf-8?B?QW1UWmpudnhkS3BDdGIzbWlpLzJKRTBlUzA4bS8wWlZtV3lSZXk0b2R4RnVF?=
 =?utf-8?B?eldqdlBRNVlMTVVtUUdZZERFSGtXNEw2clNvNU1uZjZYcEhwUXZxbU9ST2lj?=
 =?utf-8?B?dklESkFMVnlHVW9NRUQxVFhKRFJBOG9sbVhQbkk4emh0dVBnQVk1OG5NMnI1?=
 =?utf-8?B?Z3F3UTJ1UnVvNVc2ZTd1NHUzaXBYRmhPZEtXa1U1RzZZVnRXRTdRc0xWd082?=
 =?utf-8?B?aHozckI1SjZLUGxyYVVENWJNWHlHMXFyVEVkSnhsV3RsWVlzRVo5L1IxbnJv?=
 =?utf-8?B?U1AwZERxY2RBYlVXNmMyckE2dHMxOVIvUGd1RzQxVTljdjEzUzFKanNzUGZk?=
 =?utf-8?B?bitYYlBIUDZ6SUZJL0ljek9XcW9pUkticU9CZW1YUFU5N00rQUtCSEppUTVI?=
 =?utf-8?B?L0k1R0dteUlZQnlrdUlmek5xc2NBQUxaVWxpTEFPM002RnhLUGw5NGN4bEs3?=
 =?utf-8?Q?3Ix89RF4ck+GQUeDJG+w2D3HW?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: 3bsUYWGsfAnLKOmgzpFZRwhXQFP1svstqTujnZeDrraWAXo03q3AvHvTqxEAHOYwT8tl9dx7tPI7pwhvhWXobClWnuc4itg/mfsq1K86HUjHxTSkUSIBleIeuztd8ErEr50wCmCXx4M3ZKAx3rqv4ErCS+1hfYU7ar68v9QUEHGvm0vIPG62dQbIxBN1TK1rdfIfmsymBtlNBrqq4s6iXw7PgQ2240GWOwMP2tMtMz7BCGlowDnb8CoHmfIGGlK+wsz/B1NRcuT7q+dEtZ42N5w+ie0Tw1zQZMOmbgxJOsNuTaBZEwqwgS5sxo42E8V3zRx7a+am1tAU4UF2jeEQzgnXiNZx1Lc7/thTicAKjF3f8kKL4zkTKDu1zXNxcw6XTa1NEqh86yIoxK1g/GEh0WTXxGGvUrv7tHrSqNaFFBRQVStB5RECDhzIBakm03DdQQo7WtykVX6SSNVehkMJ6OJigrVpeHwFS0sOt+pSuwY2+6+YBFImOaIGCJTEAtd9TQV+g9owaBR6CfSQulLITecg2s+zvnojnHR4extGVoHPGtwbjNy4VCqEt8W26TsxKrlW+n5s13oT14fjHGvGnsAB6hs9hw3xgBAQtUYygok=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8220eae0-01b5-413b-907a-08de0d718bef
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Oct 2025 11:37:26.4879 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hjMlRSwjua9WjwheVNeB7kTMckLckI46Jdgxyr3SBjkvF4e05KXZaEppJ9P40aaLu9kWkYZyIAQUkV5706MyNA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR10MB4607
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-10-17_04,2025-10-13_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxlogscore=999
 malwarescore=0 mlxscore=0 spamscore=0 suspectscore=0 phishscore=0
 bulkscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2510020000 definitions=main-2510170085
X-Proofpoint-ORIG-GUID: 9IJwr8AkfBT2A1r2pdw8b7mznwkFDt4I
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMDExMDAxNCBTYWx0ZWRfXzUca4++s1csq
 OlaREub0T4JNsaMF3HM8Ifjnk8KBOMzX6Ug7DPmRVH9vx2PSr5cZFxwaMGiqF5uzXlj2KbAyDnz
 Mkz7wwVI5VUWXbiFeZlBi6BtQksGfHgSNU/dX3I/mKQKWTTJ+BuSVtMfuTXKMLFsmfHdWaw10Iw
 cAaizkTEiRdMjbwP3FqjbRQSOPSu1uSZto7l7ZmejrXN7wN9Tu2OG/v/+Vc9uN13PPDP5HyDqXr
 Mik4LYHVRZe5Fqq6eQV3/sZkGx8otAgfukSfnFUwiBZ5w0tj9QaQ6qrCyNf3LfpeCejM+0qhmrW
 WrTeIED5g1h9zrIRnL9Ugc+Em7iRB7xFFJZfBgwrcqTsCQebp8WoUimLDJP5NGVSJM8K/9PzSSz
 mglEnqwj4D8JI6Ba5v4fJY0Imo3J5a16y3nlA5PmiPuK4dgIo34=
X-Authority-Analysis: v=2.4 cv=E7TAZKdl c=1 sm=1 tr=0 ts=68f22a7a b=1 cx=c_pps
 a=zPCbziy225d3KhSqZt3L1A==:117
 a=zPCbziy225d3KhSqZt3L1A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=x6icFKpwvdMA:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=xNf9USuDAAAA:8 a=yPCof4ZbAAAA:8 a=hoy73wiJqiSayaiXmWkA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 cc=ntf awl=host:12091
X-Proofpoint-GUID: 9IJwr8AkfBT2A1r2pdw8b7mznwkFDt4I
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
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
From: Daniel Kiper via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>, Gerd Hoffmann <kraxel@redhat.com>,
 The development of GNU GRUB <grub-devel@gnu.org>,
 Andrew Hamilton <adhamilt@gmail.com>, benh@debian.org, bluca@debian.org,
 kibi@debian.org, safinaskar@zohomail.com, phcoder@gmail.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVGh1LCBPY3QgMTYsIDIwMjUgYXQgMTI6Mzg6NTdQTSArMDIwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IE9uIFRodSwgT2N0IDE2LCAyMDI1IGF0IDEwOjA3OjM2QU0gKzAzMDAsIEFza2FyIFNh
ZmluIHdyb3RlOgo+ID4gRml4aW5nIHRoaXMgcHJvYmxlbSBpcyBuZWVkZWQgZm9yIERlYmlhbiB0
byBlbmFibGUKPiA+IENPTkZJR19EUk1fU0lNUExFRFJNIGZvciBpdHMga2VybmVscyAodGhpcyBp
cyBhbHJlYWR5IGRvbmUgYnkgbWFueQo+ID4gb3RoZXIgZGlzdHJvcykuCj4gPiAoc2VlIHRoaXMg
dGhyZWFkOgo+ID4gaHR0cHM6Ly9zYWxzYS5kZWJpYW4ub3JnL2tlcm5lbC10ZWFtL2xpbnV4Ly0v
bWVyZ2VfcmVxdWVzdHMvMTQ1MyNub3RlXzYwMzYwMAo+ID4gKQo+ID4gU28gSSdtIGFza2luZyB3
aWxsIEdSVUIgbWVyZ2UgYXQgbGVhc3QgYSBwYXJ0aWFsIHNvbHV0aW9uIHRvCj4gPiB0aGlzIHBy
b2JsZW0gaW4gcmVhc29uYWJsZSB0aW1lPwo+Cj4gUHJvcG9zZSBhbiBhY2NlcHRhYmxlIHNvbHV0
aW9uIGFuZCB3ZSB3aWxsIHRha2UgaXQuLi4KPgo+ID4gT24gV2VkLCBPY3QgMTUsIDIwMjUgYXQg
Nzo0OeKAr1BNIERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+IHdyb3RlOgo+
ID4gPiBBbnl3YXksIHdoeSBjYW5ub3QgeW91IHVzZSBHUlVCX1ZJREVPX0JBQ0tFTkQgY29uZmln
IHZhcmlhYmxlPwo+ID4KPiA+IEkgd2FudCBHUlVCIHRvIHdvcmsgYnkgZGVmYXVsdC4gOikKPiA+
Cj4gPiA+IElmIGl0IGlzIG5vdCBhY2NlcHRhYmxlIHBsZWFzZSBwcm9wb3NlIGEgc29sdXRpb24g
d2l0aG91dCBkaXNhYmxpbmcKPiA+ID4gZHJpdmVycyBjdXJyZW50bHkgYnVpbGQgYW5kIHByb3Zp
ZGVkIGJ5IHRoZSBHUlVCLiBXZSBhcmUgT0sgd2l0aCBub3QKPiA+Cj4gPiBUaGVuIG1ha2UgImFs
bF92aWRlbyIgZGVwZW5kIG9uICJlZmlfKiIgb25seSBvbiBlZmkteDg2XzY0Lgo+Cj4gSSB0aGlu
ayBpdCBpcyBtdWNoIGVhc2llciBhbmQgc2Vuc2libGUgdG8gdHdlYWsgR1JVQiBzaGVsbCBzY3Jp
cHRzIHRvCj4gbWFrZSBpdCB3b3JrLgoKVG8gYmUgcHJlY2lzZSwgSSBhbSBPSyB3aXRoIGEgcGF0
Y2ggZG9pbmcgaXQgcHJvcGVybHkuIEFuZCBpdCB3b3VsZCBiZQpuaWNlIHRvIGhhdmUgYSBmbGFn
IHRvIGVuYWJsZSBvcmlnaW5hbCBiZWhhdmlvciBqdXN0IGluIGNhc2UuCgpEYW5pZWwKCl9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFp
bGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1h
bi9saXN0aW5mby9ncnViLWRldmVsCg==
