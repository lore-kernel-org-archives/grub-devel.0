Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5FACAD36113
	for <grub-devel@archiver.kernel.org>; Tue,  5 Nov 2024 19:36:31 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t8PLQ-0007An-Mo; Tue, 05 Nov 2024 14:36:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1t8PLO-0007AU-NU
 for grub-devel@gnu.org; Tue, 05 Nov 2024 14:36:02 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1t8PLK-0005Ua-1n
 for grub-devel@gnu.org; Tue, 05 Nov 2024 14:36:01 -0500
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 4A5JG3qk026705;
 Tue, 5 Nov 2024 19:35:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 corp-2023-11-20; bh=mcVgZ+sc0UCMrzKlDsJeTBLNwsVM9YlRruaQRTsZylU=; b=
 aXjPwkHDOgvi6GNHHB4F6h7Mylr7pEexbqEJY7djh9OIuJTSAZuZMcBvH0UkgQYJ
 R4euEq/gYfUVEv1oxJRHJdV309So1YyIs1gbhygFB8OWUcppC0Tebgp/J/EweqmP
 ILEoudUQXsCjDteNPc3Og9TMrc6nPq5B3xqDzDA+5TazTRFP2BaEd8cv4eNNNU8W
 gyo1Cxf8G7Ys2iOii9Vg/VVElmQwFAKZFYNul8GSSHaNypBWplm7IpEYC980KQFM
 khnwSK1861W2D0fW/MpIsn4Q9Huis5QBrTZqButOaEbMvhW1eJBglAydxA1047NS
 24oUFF1SNXoHgUNrJwH16A==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 42nagc68uv-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 05 Nov 2024 19:35:51 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 4A5J2Yid036500; Tue, 5 Nov 2024 19:35:51 GMT
Received: from nam04-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam04lp2045.outbound.protection.outlook.com [104.47.73.45])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 42nahdvrv8-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 05 Nov 2024 19:35:51 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Tmp13FNMyYOpBW5UXhGiDLSwknhoQd5aQbpF5QTetZkjip+SA01aOwCQN3EHBSUuzGHmFrxJ9TqqCgYEltTP+Y7RiYk50TNBt7tsRt86h4/0ZrjZ5+HsaPtz/Z3YZx/aSQgFvFPGgdE/rEXwND8wK+1c3m1PU1W0ivxe1737316BuHW2XrhpmU2iiC+AIDZkOozde9036JMsG0hSXNGOZC90UVGq2Pm63MeFimM8bpKaXbTDITzcQXgb4vmwoXKaQYjrFjBdt1XN3HfqLw2N2Foh2y+1PSmrkEklHWhrDkfAe/fLIJqi5uIfxvbmypOS3OI3A9SDo+7jvOWLpu5Oog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mcVgZ+sc0UCMrzKlDsJeTBLNwsVM9YlRruaQRTsZylU=;
 b=QSwM6EdjicvhskGvZwcfwc+o80H0ac3wAxgmHJ9aVFykr8K6sBneFDX+ttpm4tf9Tzk/GPHCh9W9feWfFOhI7GpjQYfDQwxN/sqz3k4m3yZ5/gC8WcXOT/ySVUxfLEs5uerQz/Zoqj54gy/aUv2Dard1oMpcC5fhQgu8Grx7Kygfsr/X3u4K0WJzk7MoNdNPtnhN2A9aHe6P9NFp4ZdP4JtNlXc7NcpcNJ0AMRzSKKMc9K+x7zKGTOQXtrJgWYTacRs85JGUmvCx7DSmHFRlq6pevgID04+3K2tYAWIXr5bkr1R8hJYOMFK6E5nY1xiJUOqOdcuaigWyZwWBc3vrxA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mcVgZ+sc0UCMrzKlDsJeTBLNwsVM9YlRruaQRTsZylU=;
 b=XysCQDGUfK+4eDhK+jxjjMjFJllWjZsBkrkWfP+zBr1aRX9VbTH5Od/Wsvve6F+NaTl6F2lid/Q64zVp+dC1yrFOE6jpJq2IEyUEqKCDEZC8aUcsONY27iLZjtL/ZHwpHLbTSkKUBUis9Ns3/p5OtWekTC2gmPy5zNle55f8fVU=
Received: from CH3PR10MB6834.namprd10.prod.outlook.com (2603:10b6:610:14a::11)
 by CYXPR10MB7952.namprd10.prod.outlook.com (2603:10b6:930:d6::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8137.18; Tue, 5 Nov
 2024 19:35:48 +0000
Received: from CH3PR10MB6834.namprd10.prod.outlook.com
 ([fe80::197b:c026:f421:9672]) by CH3PR10MB6834.namprd10.prod.outlook.com
 ([fe80::197b:c026:f421:9672%3]) with mapi id 15.20.8137.018; Tue, 5 Nov 2024
 19:35:48 +0000
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: RE: [External] : Re: [PATCH] Allow background to be set when theme is
 set
Thread-Topic: [External] : Re: [PATCH] Allow background to be set when theme
 is set
Thread-Index: AQHbJLODilPxYyqTVEWf4qhcgTX8HbKpKSOQ
Date: Tue, 5 Nov 2024 19:35:48 +0000
Message-ID: <CH3PR10MB6834AE99EA2AD12EBED437EDBC522@CH3PR10MB6834.namprd10.prod.outlook.com>
References: <ff5e13a0-b130-4931-accd-b546a0040e8b@gmx.de>
 <2329eaa6-61fc-495b-a002-4031bdb567b1@gmx.de>
In-Reply-To: <2329eaa6-61fc-495b-a002-4031bdb567b1@gmx.de>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR10MB6834:EE_|CYXPR10MB7952:EE_
x-ms-office365-filtering-correlation-id: 5d4fae84-4e83-49c2-a7a3-08dcfdd10cdf
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0; ARA:13230040|1800799024|366016|376014|38070700018;
x-microsoft-antispam-message-info: =?utf-8?B?Zlc2cjUrM0ZLUXZoTGk2SkVxZmJNS0xISmhxcXZJMHNKRkg2bXdCNUlRRElt?=
 =?utf-8?B?RldUejMyN2pjT1hXVU1GU3JwanNzQzdCTzNXT2FjYkZyNE5jNGtHVUpSbjJF?=
 =?utf-8?B?bmpkdHJzZ2MyWkp5WDBWSEhvS054azY4aEcvTU9nVWN1ckZZT1hZZC8yQnBG?=
 =?utf-8?B?bGJweWw1UjFxclltS0x3M3JlTnJvQ0lKZmoxSldlSE05VGhZUDcyTEpMTUNN?=
 =?utf-8?B?bjVxelVnNzVlT29Qa1c2R2k0bHlvYUJXRklQeFZ1NGlZNmUrVnlrVzhwaGhW?=
 =?utf-8?B?NzhNRG9CaHVXV3RQK01Bb0xTdVRxSHNxejZaOTBlQktXZ1AwZ1IvaTVPT2Zm?=
 =?utf-8?B?WjJQaGhKdmlGQ01abUczRFhpNWRvQkU4ZDU4aEt1OVprTUxmckp3SllXd1Iz?=
 =?utf-8?B?R0lyUG93aFByVWlidEFvZHRhQnBGdllYT3dDRHVHeS9CNDU2UGlLTngvcHRB?=
 =?utf-8?B?RWw2ZUcyWUdWdWU3RFA4VHlPMHh3T3grc0pjbmJyZTNNZGZmNE1QK3NVcW5Y?=
 =?utf-8?B?Qm5qallPM1lxc1drVnl0WXB3VE9vVVhXaGFmZmN1Qk13UUd4YVYvcERGQXZR?=
 =?utf-8?B?NnFEYUovTTVRZGtnWDRseDRwZWVWVGtLUWdJUWlnK1BkUWZ3OGZrVkFkL055?=
 =?utf-8?B?ZlY3d0lzWmUrK2Z4cXUxMHZ1aXEvS3ZkNHJIbmFGRGYzTENJc2RLSnVVSmdQ?=
 =?utf-8?B?RzVvbjNTMlFkd1NIUXhFMjR0L3IrbGEvY0RoWHFiZTNKaDZ2d1g2Wk1rRjdx?=
 =?utf-8?B?bVIrbUNOZktuNzNkWWphcTU5SS9VK2V6WDgwOGVDNGlvendCUFFCL3oxcjhJ?=
 =?utf-8?B?S3FxdFF1SEdrTVBwcE1kcXUwQThOeG5sN0JGajc4VFhaY2pyMmxCalJJajg1?=
 =?utf-8?B?WWg5b2VYSTNjQ3B0Wk4rRzdjRUZBVU05NkFqWDR5OUV6UEVJN3hNTXFvTmtF?=
 =?utf-8?B?OHN2YnIxbzFOMW1COHBmQ2xxaVEwME9nYS9EYWNEODU4by9iNlVVbTVKTzJv?=
 =?utf-8?B?ZTdEa2JFblFXZGk0QVhaY3lXOFV6Sm1xYWUrd0RBdmYyYXFreUJoUGExa095?=
 =?utf-8?B?dUdZUjFqbmtHbHRsRHE4d0lPTmVQYjNlNVNGTmIyeFJVTHZFQjQ0Q2hFVlVl?=
 =?utf-8?B?Vm5qb2tCNmxaQ2NvRUZ3c3B5anRYZk1uUVRyZ3p5ZXg5bzBjK2taYnJOQTVj?=
 =?utf-8?B?dGtFMkE0Rm5JejVha2NWUFNuSHo4QnB1aDkyalRSTlJ4NTRyNHAzL2Q0S29C?=
 =?utf-8?B?QXpHOHJ3UlhrN1Y1cStxekZTQ213WXY2QTBwaitPb1hxSEJ4eDZvRjU5dk5K?=
 =?utf-8?B?VWw0N0dnTjJXQi9tN0N5ckFZMk1HQWNJaUdrQk9ZL1lpZzBZNFB3WTBjQkhH?=
 =?utf-8?B?cDB0TlFGZU9NYTVQa2VHODkrTi9wQm96N0VJalBPN1NrUnZwWHUvY1FudTVD?=
 =?utf-8?B?eVVGZWJiQkRwNTNVZ3lpeXhFTEdkTndudkRDSFNVRUNyYXJMUTdCMXF6L2NS?=
 =?utf-8?B?ZE5HOWJDdU0za0ZxTTJjaEx2eWoxa1hGbGgvd242YjVjYTdOVUhwRTFaSVF6?=
 =?utf-8?B?SWJyc2FBNnNVMmFEV2t2c0NKYXdzeWVONUxBNEltS3R4eEZmWVA5Q3liaUhL?=
 =?utf-8?B?NWZmdld6ejZZakVKaFplS2h5WVVvcEd1WHd5Qjh0b3ZQL0tsWXlZZUt3R2w5?=
 =?utf-8?B?YXh2cFhXYldQZWdlQ1NBYU9NVnQxbVg1Z0RUcUI0dTNibFgwYXBpUm91aHBi?=
 =?utf-8?Q?Jnru4HNXcP5GSiPF3iROQDOi4mvkPrgE+wlXrHJ?=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH3PR10MB6834.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014)(38070700018); DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?NUZBMnVVVEVWSlFJWVVnczNKSE5paFNQeGpBWG1GaXNIMXZ1bTRTMWszd0I5?=
 =?utf-8?B?OTRnWFZETzVPaERQOXA3QlZUOTJOUVJqUDdvS2ZsVnlxR3FFbG9LSWgxSWUv?=
 =?utf-8?B?akZJaEVlLy8zaE9lOGRJd0I0UXF1dEdWVHZpMXU1Y0lyOUtlQ05zRFliMnFl?=
 =?utf-8?B?dXhSSlI5c0RFbGVyMzl5MTdSSHV3V2R6YU8yN0FTZzZBa05DSUZxa2JyT3dI?=
 =?utf-8?B?c0hiNWhQNUw0bCt2K2VTQUtoNmNCWURxOHFGTk1NNGhEcWpUZ0tyNm1jNm9t?=
 =?utf-8?B?Nm1FUkxySmQ2ZzlUczNMYitrMHl3bmEwME1DMHo4YWxlSERmc0NPVCtVemtV?=
 =?utf-8?B?YUttcEQxUXR0MHphT1U0SUlRNlJRUEhmbkppeHN5NUk4VE5MRDA0N3VaUENl?=
 =?utf-8?B?MmhramRPbUdtakZ2U1NzL3ZzZVF3ZnFpdmFjWXNmdFZhdFdhQXA3MXovaXBx?=
 =?utf-8?B?cS9qekRxVEErK2VOcS9GYk1Sam5sYUNkeHlYL3hoZXJoemExbjl2T3dUZkU3?=
 =?utf-8?B?TEZKT2tYbFJhVEdGU0Ric29QbmMyMzY1OE5HV2l6UjFXakUrWHd4Y0ErNGx5?=
 =?utf-8?B?KzlUZzUyOWxDMEtubmZkSklrUm9uWEt5eWxqaGRWemlTNGZJNW5nSzFhdGk4?=
 =?utf-8?B?SmJWVjFZRzMzbmRLb3grUjVyQ3YycVpXUFlic3NOYmFFcWUwOU1MbWZyMU5N?=
 =?utf-8?B?M25MelA4UVF1WldBMjhmRVNGSUFBUjBtNWk4Z09yQ1k4L3JHK0VIanpCT0J0?=
 =?utf-8?B?UW8yek9GSld1V2haR1F3VitBQjF5L1J5NloyaithMEFVZnphUUpzQWlUcXA4?=
 =?utf-8?B?dDFOTnRmQTJSNXh5Nk44RnlBU1A5QjZET1FWN3h6QmtVTVVvNHVNbHYwNEY0?=
 =?utf-8?B?YWJDdGF0cU5jaGxkbmFHOE1ET0tQY3YzNkxYajV0TkFVd0kzdjR6ZjE5cGlM?=
 =?utf-8?B?cDhNQTNuR0ZnUWdxc1IzMm9sRElXVWU0dGl6VXFyUFNUMHRaaEdBb2JNWWJJ?=
 =?utf-8?B?NDNONkIyQ3Z5aEh6N3RuTzdVS3I3MkRMZGRBSi9vOVlBYTJZcmRnR0VUSmU5?=
 =?utf-8?B?aFNBNnhydHpwOGJFZEdRRGdPclB0a1pkWFI1OVFZMWp2UE1nNTNHTlVaYzJp?=
 =?utf-8?B?NEMyK2d3VVhvcVgwTTFUMWUycmo0UGpvUTg4NjBiT3FQQWdpL1dCZGgvQUIz?=
 =?utf-8?B?TVQ3dEVNRVRzdnFUeU5RRFU1MWJHbmZJT2VtR1Fhd2k2VWorY3hWZVVGSzNN?=
 =?utf-8?B?aS9wejg3VDFrcU1UYWFYVXN5RjcyZndKMzg0bU9qY1h2eEtCZkU1NC8xKzQ1?=
 =?utf-8?B?THI0dmZsaUhGZjZadTNNa2lZeEJuYW5SaHJKMlQ2MGhmS2N4ZDZ6amprSW1i?=
 =?utf-8?B?eXQ5Z0RlaTFORFN2NGFETTN4eEFTOUhEN2tLUUdKUU1VRkVxU1hXOFlPZHdK?=
 =?utf-8?B?QWZsTTdlb21mcFJiYTUzcjU3MWNwV29Kd1M4S2krUjBBcTc2RzZvaTBwQUF4?=
 =?utf-8?B?TWhLNDcwaVdhTTNPZjJ5TzdpRzNTbllRMlU2Z2MrMVhBYmdDYnpVa1hzNzlo?=
 =?utf-8?B?WlJRVzhEOFpLRklaRjhOdFJLdTNrdmhmL3ZRYVRMWStvQVo2Mk54ZDZNclR3?=
 =?utf-8?B?Tjg5VkdONGRDOU1XRTRqcjlRUlpsajlIWlZ1M2dZdTdtUTNLNis5bms1QnB0?=
 =?utf-8?B?RmpIZExjWW5tVG1HVjF6UmRMZjNDbGExaFArSWdHbFErWWhuRUZPRnF5NkNQ?=
 =?utf-8?B?OW9xeUZLWVpRaHRqbUhRWnZtZ3h1NWJmeTczRXpmSHJGcnAzd2QvckVYem9v?=
 =?utf-8?B?c2ZDd1BmYm1kUnNxRStmZHZITWwrZm02YVVFQnIyRkVGako3ajEyNWxHeFh0?=
 =?utf-8?B?RHZhMDlkMHN1QjdwTU9Eb1U4WTZsVnY3WUtMVERPL2pCMzh0WXFHZkI4QUV5?=
 =?utf-8?B?dGRFaTgzUVpxdktaS1BDZElvdnNoa29OZVgwNm16SDlNWjQrR1VybnJnWnJj?=
 =?utf-8?B?M0ViaVFjODgzYjhkUXk1MkZSUTFKai9jVGhnNGtFdEc3QkVIT2J6RTFSNTFO?=
 =?utf-8?B?THZHMjV3NjdocnhhbHc0d0RkZGUwRExlSWNZeStxeHl0RDZaZC8zaDNxTTdo?=
 =?utf-8?Q?3nUviBZEMS+1pLhEy65jON2Yo?=
MIME-Version: 1.0
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: NpSGe5L/+GpZQ5jOHjEO9P0yhtSLjezuT3WFEyT21tWCCHJc+VuUKwUDmDb7dQrMKTFWd/cutZ5YAoHSwJtailuoPTcbxE9LVG1HgPfEDChBgASqV+pwz5Pr8LJvCDl8gUUwgVRrxY9TwzafiTQWbBQ8kj03tVvOHy7/Sl0Av+GAZJQWG1bCl49AuktLPiLMMva8mlnRHs4ho4lTrtprFPSJX9LyP1yXZZUVsrVn4sOU+E5MiRauJU+hv9aw3a8UmPOZ/PvPHtH1yxeX7V/Do0L0aJg7MvsHPwlY+0MK9soORWkqAlyrviAYGlNvHOS6/l89ZOg2JPrVkDpKFZGrG50PPLEv75O5sr129E2Chpm5ftTaUSLvAldJpYEZGIk3ql5PVipE87e1/foVm4OmIuFqRIU/ZPmcW+WRmbUqa/qqLfbvmqXFAoYEJjQlax+542lwJCWl+pmJIbn2BBr+7Dpbn0oSZdZfxGDFeLZ2/N1hFoNWImQvyaVLoFRDiUdgBjGMGH7vTf9qJEIigbsERrDd9Dp+1m/MiXsvttzm9008iTvQ6tNtcgQHe6GkfFLqAUGuccrPV32nEtz1SOvA8WLjPH+EPSfcOyT4/9be52w=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR10MB6834.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5d4fae84-4e83-49c2-a7a3-08dcfdd10cdf
X-MS-Exchange-CrossTenant-originalarrivaltime: 05 Nov 2024 19:35:48.5465 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: jdseaG4Zoo4rdp8gtmJIlI/nXautgreg05wc7R3BpCIt06Vy9/3WYOZO+Ibeo/OzJIMUj0Lu3HTScXRU/5ng7w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYXPR10MB7952
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.62.30
 definitions=2024-11-05_06,2024-11-05_01,2024-09-30_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 malwarescore=0
 spamscore=0 mlxlogscore=999 mlxscore=0 phishscore=0 adultscore=0
 bulkscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2409260000 definitions=main-2411050151
X-Proofpoint-ORIG-GUID: 7c34STPzlHASFUmuEej_aZbREmgvJ6-o
X-Proofpoint-GUID: 7c34STPzlHASFUmuEej_aZbREmgvJ6-o
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=alec.r.brown@oracle.com; helo=mx0b-00069f02.pphosted.com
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
From: Alec Brown via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Alec Brown <alec.r.brown@oracle.com>, Lin <maud-lin@gmx.de>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SGV5LA0KDQpTbyBhIGZldyBzdWdnZXN0aW9ucy4gWW91IHNob3VsZCB1c2UgZ2l0IHNlbmQtZW1h
aWwgdG8gc2VuZCB5b3VyIHBhdGNoLiBUaGlzDQp3aWxsIGZvcm1hdCB0aGUgcGF0Y2ggbmljZWx5
IGFuZCBtYWtlIGl0IGVhc2llciB0byBhcHBseSB5b3VyIHBhdGNoIHRvIHRoZSByZXN0DQpvZiB0
aGUgR1JVQiBjb2RlLiBBbHNvLCB3aGVuIHNlbmRpbmcgYW4gdXBkYXRlIG9mIHlvdXIgcGF0Y2gs
IGluc3RlYWQgb2YNCnJlcGx5aW5nIHRvIHRoZSBpbml0aWFsIHBhdGNoLCB5b3Ugc2hvdWxkIHNl
bmQgYSBzZXBhcmF0ZSBlbWFpbCB3aXRoIGFuIHVwZGF0ZWQNCnZlcnNpb24gbnVtYmVyLCBpLmUu
IFtQQVRDSCB2Ml0uIFlvdSB3aWxsIGFsc28gbmVlZCBhIHNpZ25lZC1vZmYtYnkgYXQgdGhlIGVu
ZA0Kb2YgeW91ciBjb21taXQgbWVzc2FnZSBmb3IgdGhlIHBhdGNoLg0KDQpBbGVjIEJyb3duDQoN
Ck9uIFR1ZSwgT2N0IDIyLCAyMDI0IGF0IDI6NTAgUE0sIExpbiA8bWF1ZC1saW5AZ214LmRlPiB3
cm90ZToNCj4gT24gMTMuMDYuMjQgMTc6MjgsIExpbiB3cm90ZToNCj4gPg0KPiA+IEhlbGxvLCBm
aXJzdCB0aW1lIGNvbnRyaWJ1dG9yIGhlcmUuDQo+ID4gSSdtIG5vdCBleHBlcmllbmNlZCB3aXRo
IG1haWxpbmcgbGlzdHMgYW5kIG1haWxpbmcgcGF0Y2hlcyBzbyBqdXN0IGxldA0KPiA+IG1lIGtu
b3cgaWYgSSBkbyBhbnl0aGluZyB3cm9uZyA6KQ0KPiA+DQo+ID4gVGhpcyBwYXRjaCBzaW1wbHkg
YWxsb3dzIHRoYXQgaWYgR1JVQl9CQUNLR1JPVU5EIGFuZCBHUlVCX1RIRU1FIGlzIHNldA0KPiA+
IGF0IHRoZSBzYW1lIHRpbWUsIGJvdGggcGllY2VzIG9mIGNvZGUgZ2V0cyBnZW5lcmF0ZWQgaW50
byBncnViLmNmZyBieQ0KPiA+IGdydWItbWtjb25maWcuDQo+ID4NCj4gPiBJZiBhIHRoZW1lIGlz
IGxvYWRlZCwgdGhlIGJhY2tncm91bmQgaW1hZ2Ugd2lsbCBiZSB2aXNpYmxlIGluc2lkZSB0aGUN
Cj4gPiBjb25zb2xlLg0KPiA+DQo+IEFscmVhZHkgbWFkZSBteSBmaXJzdCBtaXN0YWtlIGFuZCBn
b3QgbXkgcGF0Y2ggcmV2ZXJzZWQgbG9sLiBDb3JyZWN0ZWQNCj4gcGF0Y2ggaXMgYmVsb3cuDQo+
IA0KPiBBZ2Fpbiwgd2hlbiBzZXR0aW5nIGEgR1JVQl9USEVNRSwgdGhlIGVsaWYgZGlzYWxsb3dz
IHRoZSBHUlVCX0JBQ0tHUk9VTkQNCj4gdG8gYmUgdXNlZCwgeWV0IHdpdGggbXkgcGF0Y2ggYXBw
bGllZCBhIHNldCBiYWNrZ3JvdW5kIGltYWdlIHdpbGwgbm90DQo+IGludGVyZmVyZSB3aXRoIHRo
ZSB0aGVtZSwgYnV0IG9ubHkgYmUgdmlzaWJsZSBhcyB0aGUgYmFja2dyb3VuZCBmb3IgdGhlDQo+
IGNvbnNvbGUgd2hlbiBvcGVuZWQgd2l0aCAnYycuDQo+IA0KPiBUaGFua3MsDQo+IExpbg0KPiAN
Cj4gDQo+IGRpZmYgLS1naXQgYS91dGlsL2dydWIuZC8wMF9oZWFkZXIuaW4gYi91dGlsL2dydWIu
ZC8wMF9oZWFkZXIuaW4NCj4gaW5kZXggZjg2YjY5YmFkLi40ZThmMjU3MDIgMTAwNjQ0DQo+IC0t
LSBhL3V0aWwvZ3J1Yi5kLzAwX2hlYWRlci5pbg0KPiArKysgYi91dGlsL2dydWIuZC8wMF9oZWFk
ZXIuaW4NCj4gQEAgLTI2Myw3ICsyNjMsOSBAQCBFT0YNCj4gIMKgc2V0IHRoZW1lPShcJHJvb3Qp
YG1ha2Vfc3lzdGVtX3BhdGhfcmVsYXRpdmVfdG9faXRzX3Jvb3QgJEdSVUJfVEhFTUVgDQo+ICDC
oGV4cG9ydCB0aGVtZQ0KPiAgwqBFT0YNCj4gLcKgwqDCoCBlbGlmIFsgIngkR1JVQl9CQUNLR1JP
VU5EIiAhPSB4IF0gJiYgWyAtZiAiJEdSVUJfQkFDS0dST1VORCIgXSBcDQo+ICvCoMKgwqAgZmkN
Cj4gKw0KPiArwqDCoMKgIGlmIFsgIngkR1JVQl9CQUNLR1JPVU5EIiAhPSB4IF0gJiYgWyAtZiAi
JEdSVUJfQkFDS0dST1VORCIgXSBcDQo+ICDCoMKgwqDCoMKgwqDCoMKgICYmIGlzX3BhdGhfcmVh
ZGFibGVfYnlfZ3J1YiAiJEdSVUJfQkFDS0dST1VORCI7IHRoZW4NCj4gIMKgwqDCoMKgIGdldHRl
eHRfcHJpbnRmICJGb3VuZCBiYWNrZ3JvdW5kOiAlc1xuIiAiJEdSVUJfQkFDS0dST1VORCIgPiYy
DQo+ICDCoMKgwqDCoCBjYXNlICIkR1JVQl9CQUNLR1JPVU5EIiBpbg0KPiANCj4gDQo+IA0KPiBf
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXw0KPiBHcnViLWRl
dmVsIG1haWxpbmcgbGlzdA0KPiBHcnViLWRldmVsQGdudS5vcmcNCj4gaHR0cHM6Ly91cmxkZWZl
bnNlLmNvbS92My9fX2h0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWIt
DQo+IGRldmVsX187ISFBQ1dWNU45TTJSVjk5aFEhUExHaWRvcHNXN3FQb193UnEzM1FhVXZycDBl
WFBGLQ0KPiBRbzBQX0QycUo4VUw3a0pkQlh1ZG1qc3NLMHZXYnB4RnVrZ3JoRW9QVGhZZ3RPUFpo
YVNEWCQNCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdy
dWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdu
dS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
