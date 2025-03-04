Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BC94CC282C6
	for <grub-devel@archiver.kernel.org>; Tue,  4 Mar 2025 00:23:41 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tpG43-0001yT-CO; Mon, 03 Mar 2025 19:23:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1tpG3z-0001y2-4I
 for grub-devel@gnu.org; Mon, 03 Mar 2025 19:23:11 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1tpG3t-0000ad-9h
 for grub-devel@gnu.org; Mon, 03 Mar 2025 19:23:09 -0500
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 523NNbN6029153;
 Tue, 4 Mar 2025 00:23:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-id:content-transfer-encoding:content-type:date:from
 :in-reply-to:message-id:mime-version:references:subject:to; s=
 corp-2023-11-20; bh=DXgrdocDOI5dmaLvM4/1k0+rjpj0z0nffMqwHF1S4V0=; b=
 Jev9W1Aur4yVi6ff75+aNltyJOPVVLD2ygItJnNtKYSds/+RXUhX0JWWD57icfRa
 Vwb1uOuaFNiHY43HqNDoKHuXr3FOZLNTcX3BHaOBcIIR0ZQldqZLi65KccYTGzjo
 8RsxKHdTF3RBGWz9yQKR0AGUqS3SOQakY43xDhOKX1aXlzX13S5P66OnlvgyrEWL
 HlMyxrJqO1942u24iX/SjKY+o4AmoFmgKaezioR+jPbC4JvD2/StBZ9g9BHPjudf
 HsEZPDj/DS4EMlbJjWzsRuC+GelOm3zgBCZqZhicIzbR5qB8taE892CbtTfYcLlS
 RSVRJIGWQPYMamxLJ2zVdA==
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 453u86kv3x-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 04 Mar 2025 00:23:00 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 523MBM43040462; Tue, 4 Mar 2025 00:23:00 GMT
Received: from nam04-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam04lp2041.outbound.protection.outlook.com [104.47.73.41])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 453rpeg8rm-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 04 Mar 2025 00:23:00 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JlmtQYuXrMsVR1JgyEsTRRLi7W/nJ6VvYF6CgbnckjLxigEZUH7p7e4EAWLIxPUp/6JFKNwuwl+jDYUCSaiTH8kKoRAu7VjaEFKTLC1f0aCvSgi/OP+AAPe2h19MXLn/L1cRe4aGtUsubcdylmxUGu1Z/F+KcyMAb9fJ+713jZ4RejiApsToyntdeWMS9W3xH3PlpT7/tsaAWNOyb7xXKxJFhFuRbjbdGdHiyxfSEwgC6nSYppTBJxNtJuwwvPUgf8jXV8kO53b5x/XNRb8MheHutfy6Hk7NpvZCN6oEyI0MlbX2970U69cdZIIxVs5V/LCjBpHiZqb8QZ/VPMy4TQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DXgrdocDOI5dmaLvM4/1k0+rjpj0z0nffMqwHF1S4V0=;
 b=M6hZ9/thNf7C7UHcD/RwG2AmqB0aKuSyJhxF+rVNEFjwypZKmrhfZijor44P1v+PQRnlK/Lp7aSpZhJCjgPeMCRik4MCwhqBscY0eNzfFHtV7a6WnpVcvjVhvr4kAsPiz6LKZ1u93HucYTyNcDVyg860wtB1qbAsIoV7voKLnuwdJQ61IEt++hSIxOHHfNv1HUPlIyzvLGj8+TVMcifTO1wYQDvAbc8zro4gakIGuXjIWv9RHf7FS/6sNdsyxPSfebR5EEp40N2K7UIzbu0jXcrT9nt34Vgj4oY1drNdLA2DAAiH3imO1V9Y469YuT/GYXspPn4rx9esWymeTGlmyw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DXgrdocDOI5dmaLvM4/1k0+rjpj0z0nffMqwHF1S4V0=;
 b=PVs7zjNfGvhR6lOXG67smEdbbkv2hVA0d7WrvgFqkQMsOjzV8CwVFgnvrCUwOXzuR7DzSP0j9f8F71nrtf2tQhcgakT+93L+zd2ux0js/MlIWD/9VfkV1OWQlC6pZh56ZtByS4sfF/z4aef9mANYgViboc4MIJ1wo8XUZG8cid0=
Received: from PH0PR10MB7064.namprd10.prod.outlook.com (2603:10b6:510:280::14)
 by DS0PR10MB6824.namprd10.prod.outlook.com (2603:10b6:8:11f::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8489.26; Tue, 4 Mar
 2025 00:22:57 +0000
Received: from PH0PR10MB7064.namprd10.prod.outlook.com
 ([fe80::5836:ff30:2c94:40c]) by PH0PR10MB7064.namprd10.prod.outlook.com
 ([fe80::5836:ff30:2c94:40c%5]) with mapi id 15.20.8489.025; Tue, 4 Mar 2025
 00:22:57 +0000
To: Andrew Hamilton <adhamilt@gmail.com>
Subject: Re: Feedback Request: Implement Fuzzers and Add to OSS-Fuzz
Thread-Topic: Feedback Request: Implement Fuzzers and Add to OSS-Fuzz
Thread-Index: AQHbiUS0HqRpvL7UNEyNuX2bCugAe7NcuB0AgAAoWQCABPWwAA==
Date: Tue, 4 Mar 2025 00:22:57 +0000
Message-ID: <960762AD-984B-43E4-9CA8-AE28419747AF@oracle.com>
References: <CA+04=DYOL31h7ymS7ZmJEhH1bep7JykuF3=+Sisqq0cNnTjx_g@mail.gmail.com>
 <Z8G7Hp/FZ+fAqO/l@tomti.i.net-space.pl>
 <CA+04=Dbvj_u4Z7e57XZPubL=oHLf8FWV7rg6BJZwS1KKdz_REg@mail.gmail.com>
In-Reply-To: <CA+04=Dbvj_u4Z7e57XZPubL=oHLf8FWV7rg6BJZwS1KKdz_REg@mail.gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-mailer: Apple Mail (2.3776.700.51.11.1)
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH0PR10MB7064:EE_|DS0PR10MB6824:EE_
x-ms-office365-filtering-correlation-id: 29fb126c-28f3-403e-3887-08dd5ab2b6e0
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|10070799003|1800799024|366016|38070700018; 
x-microsoft-antispam-message-info: =?utf-8?B?T0VSa2p6RzNVbEo4KzFpbDJTWnl4NzZpYzJyOHplNldmdmFjZ0hsTEZpMVh5?=
 =?utf-8?B?ZUtnTXpnNkNteHRoRWxBTUg1S1Z0aGNqRXhRajI1cm8xNXJycURCcmRLWUFT?=
 =?utf-8?B?YkJvZlJqelVJMytsWU1rd21JYWMrOUtFRlVmZUl4cDFHWGF2MC9UUWtZYlhv?=
 =?utf-8?B?ZXdPSlVwRlZKeCt1Y2NiYWN0NUtOcXhNV01NRzdCUzBqNzcrMnNMNXQ5OU1L?=
 =?utf-8?B?NG1FdkFhT2FJMTZyM1JBamRiekxkdHJ1Z2FTZFI4Y2RIWDVCN2ZaWjZBL1kz?=
 =?utf-8?B?ZUpHOFRaZFp1MnRmeTVGc2VCNjJFQitGQTU1NUhubUxHT0ZIRkI3VGdSQnZS?=
 =?utf-8?B?STZBdllaYTB4T1JPeVRxYW1PV3ZZRkpLZkhmUU9oekprT2E5RUxnTTliN0ZL?=
 =?utf-8?B?L0JVNXlEd2FaYlhpbzFOZThTditLR3lBS2NFQWxhZlYwdGlLWXY4Qk01MC9i?=
 =?utf-8?B?R0lDMkVRakdPZzFZTUx1QmFuS3ZwMFN2bzBtUUtrZDZHYWZVVUZQZ2dpbmp6?=
 =?utf-8?B?LzcwOWVFbTYrRjNGR1J1c0ZYUXZTSjQwVzdsSjRuZm5SMEVXckxYQjR0c0hq?=
 =?utf-8?B?S2pna3g3U3MzajZCdUFraE4wczhsZmh1T3ZnY0RUYnAySS95SGdDaTBuUGVs?=
 =?utf-8?B?YzlPU24wQzVrSW1nNjdqVEhHQ2F1aVQ1eXhkVi9wVU54SFpna3FJS3VrMEFa?=
 =?utf-8?B?Y1FEeU5CTVlZb2RoRzBWcktIT2VlR2p4ZUVtZGlWTWdQQTMzVkFIZnl2dkJo?=
 =?utf-8?B?TGlJbEZYMEQ5KzlLcFVic3NMb1NQZlJobVl4QTYyOTQwcW9ndXJQSDFtQUZt?=
 =?utf-8?B?K1A2U3RZZ0ppZmNkZmc1dXJHa01vSzFxbGZFeTNTdTZReEVZUVl2VzdJeXRn?=
 =?utf-8?B?Wk40UXZjcDBQN2tlWjRCbXZWK0JZWEVKaGt2Y2l3UjRDZTl4dzJ0ankwd09P?=
 =?utf-8?B?ekd0aE9kaVVySVJwYUhDeEpmNDk4YVZvRE85OTVJL0UreElPc0FWdmJId1Vx?=
 =?utf-8?B?b0tSbCtaNGs0R0Y1NGZ6NUtCZWs2NnA2VEtIaFNDeU9EZjEzemRJckxDNENh?=
 =?utf-8?B?TDhuOVBxb214dU9yUWRRdFoxQldKQ01WTEN5VVZzYW1yVk9VUm5vMGVvMFM4?=
 =?utf-8?B?MlhsRnZjK0MwY3k0QmRHbC9OdVNIR3JoMnluM1pETno5OXZ2Q3BUcjRzbEF2?=
 =?utf-8?B?dWhiUVl5emprSVl2L3hvV2JLRStENWk0cHZMcnB2VHVrbk1zNmQrMSt6Y3hI?=
 =?utf-8?B?Znh1WnNGSStSUkR0UUUrazlhTlZaTlhoRHArWVFBSEFUYW5jcm5LTWZLU1Ez?=
 =?utf-8?B?V2Ivb1FDZzlSK0pGV0RnZ2lLVXZ0VlFGbDJycXhSRVo0VFo2TUpGenFpck0r?=
 =?utf-8?B?NGJaRlM4ajA1enB1MTZtRllVVU81Q1BEQndYNlpTS1pVMVhxNERVNGJmOG1P?=
 =?utf-8?B?aDBqT0VXTVQxcGoyQVZIU1ZGRStySzlKYkRsS2VjZXFsaFFmUHJQK3Z5SGRk?=
 =?utf-8?B?R3ZuMVlXQUJiSUNHRndNZlVHTzdWa0lPTWZXcWJMT0hOYmZtUlA2TGYwclYw?=
 =?utf-8?B?QWtJcE56WXVKQlFWY2FuWUxtTXgzKzBBYXF2dlZvVmxISnVjRXZnUE1Xb0xG?=
 =?utf-8?B?ZDU4eW54Rmw1cXF0Wll3QmJvdTBVWll3SjhoRHlMV2dRZFR5QTBhbk10U1J2?=
 =?utf-8?B?WmZMQVZXazlZdjI5UDE5eFRGMkM0emJDK2Z2bU91aE9BMmRCcDVoV3F4N1VG?=
 =?utf-8?B?VXVKeGJjSTNzS3JaeTRaRnp3RVRrRjVacnlNb3ZMb3YzQXpqOUY2ckE0Y0hD?=
 =?utf-8?B?ZGhSdXl3Yzh2eU1pSVBMaTlMVkFGcGRVNDdvNnRaMHZrV0pFbUd1MldqSG91?=
 =?utf-8?B?YkE3M2FQS2x3MUd0KzlsaG5HckpuR3AwR1JjSzNTaFZIYmc9PQ==?=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR10MB7064.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(10070799003)(1800799024)(366016)(38070700018); DIR:OUT;
 SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?VnEycVVEYURFTEFLZHkwMlpvQTJJc2ZtVGV2K2NOS3lQRm5VbVZrRDBwcXR1?=
 =?utf-8?B?Zll2Z1ZiSVFPY2dlNm1RZFRyOGx2bHpnaHNrd25KUzlDK3JTMGlvWTNZT0xU?=
 =?utf-8?B?bnIrbW1kTW9acGtsVHBTUlU5SlloMDZtNXBTQlp6eEs2WkFCNmIrVzh3bjJV?=
 =?utf-8?B?Mm5Fc0lKQUVRZFdqYlJjVzFQSkhHd0hXQkVDVmwvNHNsbUtFMVVrUEQrd3Nt?=
 =?utf-8?B?MksvMENIQ3RDVld4N1RFTDVrWlpIZk5DbTM4M28zZkhpZ1d6QnA2eWVkN09B?=
 =?utf-8?B?RDhrcmZxdm5mVDc5cnJXYnNOUTlXRVVZcFlpRFNIWU4zdzQrSDlOU2RrK1lF?=
 =?utf-8?B?RVQvOGkzM2kvL2VjQ2hKY3h6ZUsxa1Z0Z2t4amJFQXhhOFVUWWlSUHZ0YVJZ?=
 =?utf-8?B?WnpwS2J5bGtaUm5aeVJLc1NINy9LQXAvanZmQjVXSTlGdHl4ajNKSERWOSs1?=
 =?utf-8?B?K3BYYW84TzJkT0RsKzlEZERiQ3ZpTjdubTVXNzlDR2pqTkgvMk5CQ1VFNTJ5?=
 =?utf-8?B?bUQvMGtKWTEwcWpGVTNKd0ZYQmpzTVRWdUlOSXk0eDNGQU8wZXpjTDBZcjhG?=
 =?utf-8?B?eUI3YmZlMGZsdy9vK3QzeVZKQUx0bzRGWHI5TlpxcXZBVXRBZXNQQ2Q5S0ZQ?=
 =?utf-8?B?UkFMK0JERDJ1VXZONFVoYktRNEdHc2Z2K2VQdXlpcUtKSUxZUjdyYXhqOTJQ?=
 =?utf-8?B?THM4c21DZGpQbUFIWDdRWVBHRnR4R3k1UUJ1SzNhV3Bxem0reW56R0JSNHMv?=
 =?utf-8?B?RldEaVoxV2hEamtwbS9lSG9NcmtkUVYwNXd6WkhXL0RRT21GYlRmR0x1cWpo?=
 =?utf-8?B?ZXFCaWdhNWN2aE8xNGxLTlNSQTlMdktueEdIOXBJS1BsQ1FGb2RlVGNLZGQy?=
 =?utf-8?B?UGJEb0MxMGs1RDIwZTA3RVBuL3VkQlluajVraGVTbU1CREhicDdtdmlMSC9o?=
 =?utf-8?B?L0paQ0YzbFI1eGFFUHBYUXdyZk9HM3pJNGx5UmgvTnF5RGM4c3B0R0ZvWmhJ?=
 =?utf-8?B?TkZLQWxIWHBhZG9CdDhkdUtJdi9BUHFuTHMvVzVGUUlScnpEQnQ0a1dTQlpW?=
 =?utf-8?B?YUF4WG93ZlRwc3l4YzdxUWx0TFZqcUhKQUdudk4veE0yakE5R29GUUJYUVUx?=
 =?utf-8?B?OTFobEw4RnU5ZUpsYy9UU0t0RDlubG45TXQ1V1NPYXc3UzNVVWNCeFdlVVV6?=
 =?utf-8?B?L0tseUNOSFU4YkRQb1AyRXRudGNiTWNCMWpmbVJnRnhvVS9IRTduY2EyWGhQ?=
 =?utf-8?B?c3RCQnNjd2U2N3VrUjUyZ3dKa3ZDdU83TzJDSVY0NjRqaU13QkwxQStWR0Er?=
 =?utf-8?B?N0JkMzUzVWtGaGJYdnRoK2tyR2ZQWWZUUG9VeTJXbEpDS010MmRDaC9oTXJj?=
 =?utf-8?B?dlpBWGtBclV2NzRzb2hFNnV4Y1hVdnlidEowSmpQYTR1TTlXQmppNUNiZUJy?=
 =?utf-8?B?Y0ZLNW5TOUpIOUlNZzY1clVrRUFyOENkMUt4US9wVnVEUHRkNk9mSFBMQVJt?=
 =?utf-8?B?Zy96TnZ2T2ZJb0lQSG9VSjFMalBsc0RLUGtkaEpUMXpYMVBpcHI2V3FyVDgx?=
 =?utf-8?B?ZnBsMVFWQVlFSXVmaFY2cXFRNHRMaVppblJLditpSTI0QW9MS3kxOXpsU1F2?=
 =?utf-8?B?aWlsa3JOZktLck1aZy94NHNITlk3UG9rU1hvRkk4dWVuanNxZmFOS2h2YnRF?=
 =?utf-8?B?SURZVWJpd2ZURTJVVWE1bm5OdXdTdjZJNTM3S3k5TnVDTHY0TmIyR2g4TXVJ?=
 =?utf-8?B?dXBkdU9CckVtVzEwZTZsVDB5d0o4NUY3cGFUeEZ2T3F5dVJSdHlUYldtSVVp?=
 =?utf-8?B?VElaaXFSN0htWWc4bURaTElOY2VNak5mbFBkUEpoZ2RrTmFhTXJId1haTHow?=
 =?utf-8?B?SDZwUVMwSUFENFRSbTBRZHNvNHNqNDNSbXRQbUVKVzlDTVhHZHZOMjNkR01n?=
 =?utf-8?B?UWtHS29id0hpNnpLRGkzdUxqOFRrSDBhMVdWMjZWL2R4cUZOOTBqaEk1ODFz?=
 =?utf-8?B?Z29MZnZSUXprUmF4VUdIYi8rQ0hjL3k5RW9IS3ByL0VrUFQ1d1A4V1UrTmg1?=
 =?utf-8?B?a29tUGZwM24xQzNCTkxKMjgyYjgzU1ZyM0t2N1ZxZ0NSZ2JSaUp0aXQxY0sw?=
 =?utf-8?B?TWVoaFQ2dUI2VStJYzJDQW93WnNWcVNaOE9pa0NrVlUwQ3dINXdmNHRVN2t5?=
 =?utf-8?B?aUJmc0ZWaHVVSGRDVUpHR25EN082dTN2RUFGMVE3TEdPckxoYkRFSHIzdXFu?=
 =?utf-8?B?ZXVHNWY5U3l2dFhrcGpDZE1jZ253PT0=?=
Content-ID: <52DFFBA0CF0C7F409616C8B1B4BC8796@namprd10.prod.outlook.com>
MIME-Version: 1.0
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: dZ6Cw3sp1zfNYRh9DVdexv4ZBwFEwh9nhMmPjL4ozdoSi4ba6xjPdNviQHGk0FTw3ZznCJnGAz5jm+yWyjE4GQnbWciga8oqEmZczTKGJCWFcg75a54eU0pj0NyR2SRYKtGYUJgCvDyQCJvQKZrmguyJbIW41VWv0XDfe5rVsprtVQZ0tNBxzpMQR0vqYSze8UBvhcRsuyjsFvRvBQ2ijNNwfLSDXcp7KiMEGFXM6a7ser8GEcO82oEuSUEOQZAs11Vb0z/hkkF0AxnahbMsYFysEup71ENI7TsyndxEKq/+uV/+B8gb8uSuaBr6cbdFkE/69IR2inggm6L5/M9JErfG0qKBBlrrfcYjOTLzPFKropIEH7uvUjAtvcrULYzFDfSWxq1CJxedw7gpN5ipsLS1BHdKXc60E4CkgxE/YG0fkwkmuDlcap0eHQmc0ShlEs3OU4epUxcmDLpc5OOVX0N5v9bBSAVUId53yP3gGCV7Sd80d53esuoMM5RXDAabiZxu+zNS1MZ5f2BG04TvigQbsTIYxc4+mpq3BDLm8jk85lhdLla1YLF2likjkORQrRNrztKOHRrzbhjgneWNG6j7Zmz9N5GLcN2IQec5cyU=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH0PR10MB7064.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 29fb126c-28f3-403e-3887-08dd5ab2b6e0
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Mar 2025 00:22:57.4935 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: euojFX62H0IO4nv1kSxuYFJq+7aH4h2ersKw5l81TEJejIofQvlnduPjeYXJ8xIScWpN/Vf/ApdEf7RcDLQN1g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR10MB6824
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1093,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-03-03_11,2025-03-03_04,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 spamscore=0 adultscore=0
 bulkscore=0 malwarescore=0 mlxlogscore=999 mlxscore=0 suspectscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2502100000
 definitions=main-2503040001
X-Proofpoint-ORIG-GUID: jN_btKWXFHOa_dAeWvW0Z2wNH_76M6k3
X-Proofpoint-GUID: jN_btKWXFHOa_dAeWvW0Z2wNH_76M6k3
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=lidong.chen@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=-0.01, RCVD_IN_MSPIKE_WL=-0.01,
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
From: Lidong Chen via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Lidong Chen <lidong.chen@oracle.com>,
 Daniel Kiper <daniel.kiper@oracle.com>, Daniel Axtens <dja@axtens.net>,
 Nils Langius <nils@langius.de>,
 The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

DQoNCj4gT24gRmViIDI4LCAyMDI1LCBhdCA3OjU34oCvQU0sIEFuZHJldyBIYW1pbHRvbiA8YWRo
YW1pbHRAZ21haWwuY29tPiB3cm90ZToNCj4gDQo+IFllcyB0aGF0IHNvdW5kcyBncmVhdCwgSSBh
bSBiYWNrIGZyb20gdmFjYXRpb24ganVzdCBub3cgc28gd2lsbCBiZSBnZW5lcmFsbHkgZnJlZSBh
bnkgdGltZSBiZXR3ZWVuIDA4MDAgYW5kIDIxMDAgQ2VudHJhbCBTdGFuZGFyZCBUaW1lLiANCg0K
SeKAmW0gbW9zdGx5IGF2YWlsYWJsZSBmcm9tIDlhbSBQVCBvbndhcmQuDQoNClRoYW5rcywNCkxp
ZG9uZw0KPiANCj4gVGhhbmtzLA0KPiBBbmRyZXcNCj4gT24gRnJpLCBGZWIgMjgsIDIwMjUgYXQg
NzozM+KAr0FNIERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+IHdyb3RlOg0K
PiBBZGRpbmcgRGFuaWVsIEF4dGVucywgTGlkb25nIGFuZCBOaWxzLi4uDQo+IA0KPiBPbiBUaHUs
IEZlYiAyNywgMjAyNSBhdCAwMToyMjoxNVBNIC0wNTAwLCBBbmRyZXcgSGFtaWx0b24gd3JvdGU6
DQo+ID4gSGVsbG8sDQo+ID4NCj4gPiBJ4oCZbSBsb29raW5nIGZvciBmZWVkYmFjayBvbiB3aGV0
aGVyIHRoZXJlIHdvdWxkIGJlIHByb2plY3QgaW50ZXJlc3QgLyBzdXBwb3J0DQo+ID4gb24gbWUg
Y3JlYXRpbmcgYW4gaW5pdGlhbCBmdXp6IHRlc3Qgc3VpdGUgZm9yIHNvbWUgY29yZSBHUlVCIGZ1
bmN0aW9ucyBhbmQgdGhlbg0KPiA+IGludGVncmF0aW5nIHRoZXNlIGZ1enplcnMgaW50byB0aGUg
T1NTLUZ1enogcHJvamVjdCB0aGF0IHdvdWxkIHJ1biB0aGVtIGFuZA0KPiA+IGF1dG9tYXRlIGJ1
ZyByZXBvcnRpbmcgdG8gcHJvamVjdCBvd25lcnMgLyBtYWludGFpbmVycyBvbiBzb21lIHByZWRl
ZmluZWQNCj4gPiBwZXJpb2RpYyBiYXNpcy4NCj4gPiBodHRwczovL2dpdGh1Yi5jb20vZ29vZ2xl
L29zcy1mdXp6DQo+ID4NCj4gPiBGdXp6aW5nIGhlbHBzIGZpbmQgcHJvZ3JhbSBjb3JyZWN0bmVz
cyBpc3N1ZXMgbGlrZSBvdXQgb2YgYm91bmRzIGFjY2Vzc2VzLCB1c2UNCj4gPiBhZnRlciBmcmVl
LCBjcmFzaGVzLCBldGMuIHRoYXQgY2FuIHNvbWV0aW1lcyBiZSB1c2VkIGZvciBtYWxpY2lvdXMg
cHVycG9zZXMuIA0KPiA+DQo+ID4gVG8gZ2V0IGEgc2Vuc2Ugb2Ygd2hhdCBhIGZ1enplciBzdWl0
ZSBsb29rcyBsaWtlIHlvdSBjb3VsZCByZWZlcmVuY2UgYW4NCj4gPiBleGlzdGluZyBwcm9qZWN0
IGludGVncmF0ZWQgaW50byBvc3MtZnV6eiBsaWtlIEdOVVRMUzoNCj4gPiBodHRwczovL2dpdGxh
Yi5jb20vZ251dGxzL2dudXRscy8tL3RyZWUvbWFzdGVyL2Z1eno/cmVmX3R5cGU9aGVhZHMNCj4g
Pg0KPiA+IFRoZXJlIGlzIHNvbWUgcHJvamVjdCBzZXR1cCBhcyB3ZWxsIGluIHRoZSBvc3MtZnV6
eiByZXBvIHNpbWlsYXIgdG86DQo+ID4gaHR0cHM6Ly9naXRodWIuY29tL2dvb2dsZS9vc3MtZnV6
ei90cmVlL21hc3Rlci9wcm9qZWN0cy9nbnV0bHMNCj4gPg0KPiA+IElmIHRoZXJlIGlzIGZhdm9y
YWJsZSBmZWVkYmFjayBJIHdvdWxkIHBlcmZvcm0gdGhlIGZvbGxvd2luZyBnZW5lcmFsIHN0ZXBz
Og0KPiA+IDEuIElkZW50aWZ5IGNvcmUgR1JVQiBmdW5jdGlvbnMgdG8gZnV6eiBmaXJzdCAobGlr
ZWx5IHRob3NlIHVzYWJsZSBpbiBsb2NrZG93bg0KPiA+IGFuZCBzZWVuIGFzIG1vc3QgbGlrZWx5
IHRvIGJlIHdpZGVseSB1c2VkIGF0IGZpcnN0LCBhbmQgdGhhdCBhcmUgc2VlbiBhcyBhDQo+ID4g
cG9zc2libGUgc291cmNlIG9mIHVudHJ1c3RlZCBpbnB1dCkuDQo+ID4gMi4gSW4gYSBwcml2YXRl
IGZvcmsgb2YgR1JVQiAod2l0aCBjb3JlIEdSVUIgbWFpbnRhaW5lcnMgaW52aXRlZCk6DQo+ID4g
ICBhLiBHZXQgYSBmdXp6IHRhcmdldCBhZGRlZCB0byB0aGUgYnVpbGQgc3lzdGVtLg0KPiA+ICAg
Yi4gSW1wbGVtZW50IGZ1enplcnMgZm9yIHRoZSBjb3JlIGZlYXR1cmVzLg0KPiA+ICAgYy4gRml4
IGlzc3VlcyBpZGVudGlmaWVkIGJ5IHRoZSBmdXp6ZXJzLCBpZiBhbnkuDQo+ID4gICBkLiBDcmVh
dGUgZG9jcyBhcm91bmQgaG93IHRvIGJ1aWxkIHRoZSBmdXp6ZXJzLCBydW4gdGhlbSwgYW5kIGxv
Y2FsbHkNCj4gPiB0cm91Ymxlc2hvb3QgaXNzdWVzDQo+ID4gICAgZS4gU3VibWl0IHBhdGNoZXMg
dG8gdGhlIG1haW50YWluZXJzIGFuZCAoaWYgbm90IHNlbnNpdGl2ZSBkdWUgdG8gdW5jb3ZlcmVk
DQo+ID4gdnVsbmVyYWJpbGl0aWVzKSB0byB0aGlzIG1haWxpbmcgbGlzdCBmb3IgcmV2aWV3Lg0K
PiA+ICAgIGYuIFdpdGggbWFpbnRhaW5lcnMgc3VwcG9ydCwgZ2V0IHRoZSBmdXp6ZXJzIG1lcmdl
ZCB0byBHUlVCIG1haW5saW5lLg0KPiA+IDMuIE9wZW4gYSBuZXcgcHJvamVjdCByZXF1ZXN0IGlu
IHRoZSBvc3MtZnV6eiByZXBvIGZvbGxvd2luZyB0aGVpcg0KPiA+IGRvY3VtZW50YXRpb246DQo+
ID4gICAgICBhLiBodHRwczovL2dpdGh1Yi5jb20vZ29vZ2xlL29zcy1mdXp6L2Jsb2IvbWFzdGVy
L2RvY3MvZ2V0dGluZy1zdGFydGVkL2FjY2VwdGluZ19uZXdfcHJvamVjdHMubWQNCj4gPiAgICAg
IGIuIGh0dHBzOi8vZ29vZ2xlLmdpdGh1Yi5pby9vc3MtZnV6ei9nZXR0aW5nLXN0YXJ0ZWQvbmV3
LXByb2plY3QtZ3VpZGUvDQo+ID4gNC4gSWYgdGhlIHByb2plY3QgYXBwcm92ZXMgSeKAmWQgYmUg
d2lsbGluZyB0byBzZXJ2ZSBhcyB0aGUgbWFpbnRhaW5lciBvZiB0aGUNCj4gPiBmdXp6aW5nIGFu
ZCBvc3MtZnV6eiBjb21wb25lbnRzIHRvIGVuc3VyZSBidWlsZCBmYWlsdXJlcyBhcmUgY29ycmVj
dGVkIGFuZA0KPiA+IG5ld2x5IGlkZW50aWZpZWQgaXNzdWVzIGFyZSB3b3JrZWQgYW5kIHRyaWFn
ZWQuDQo+ID4gNS4gT3ZlciB0aW1lIHdlIGNhbiB3b3JrIHRvIGltcHJvdmUgY29kZSBjb3ZlcmFn
ZSB2aWEgdGhlIGZ1enplcnMuDQo+ID4NCj4gPg0KPiA+IFByb3M6DQo+ID4gMS4gSW5jcmVhc2Ug
dGhlIGNvZGUgcm9idXN0bmVzcw0KPiA+IDIuIFF1aWNrbHkgZmluZCByb2J1c3RuZXNzIGlzc3Vl
cyBjYXVzZWQgYnkgZnV0dXJlIGNoYW5nZXMNCj4gPiBDb25zOg0KPiA+IDEuIFJlcXVpcmVzIHVw
IGZyb250IGRldmVsb3BtZW50IHRvIGdldCBnb2luZy0gSeKAmW0gaGFwcHkgdG8gZG8gYXMgbXVj
aCBvZiB0aGlzDQo+ID4gYXMgSSBjYW4gYnV0IGl0IHdpbGwgcmVxdWlyZSBzdXBwb3J0IGZyb20g
dGhlIGJ1c3kgcHJvamVjdCBtYWludGFpbmVycyBmb3INCj4gPiByZXZpZXdzIGFuZCBzdWNoDQo+
ID4gMi4gUmVxdWlyZXMgc3RheWluZyBvbiB0b3Agb2YgbmV3IGZ1enogZmFpbHVyZXMgcHJpb3Ig
dG8gdGhlIG9zcy1mdXp6DQo+ID4gZGlzY2xvc3VyZSBkZWFkbGluZSAoSeKAmW0gaGFwcHkgdG8g
c3VwcG9ydCB0aGlzIGFzIG11Y2ggYXMgSSBjYW4pIC0gcmVmIA0KPiA+IGh0dHBzOi8vZ29vZ2xl
LmdpdGh1Yi5pby9vc3MtZnV6ei9nZXR0aW5nLXN0YXJ0ZWQvYnVnLWRpc2Nsb3N1cmUtZ3VpZGVs
aW5lcy8NCj4gPg0KPiA+IFBsZWFzZSBsZXQgbWUga25vdyB5b3VyIHRob3VnaHRzLg0KPiANCj4g
SSB0aGluayB0aGlzIGlzIGdvb2QgaWRlYSENCj4gDQo+IE1heSBJIGFzayB5b3UgdG8gd29yayB3
aXRoIERhbmllbCBBeHRlbnMsIExpZG9uZyBhbmQgTmlscyBvbiB0aGlzPw0KPiBUaGV5IHdlcmUg
b3IgYXJlIGxvb2tpbmcgYXQgdGhlIEdSVUIgZnV6emluZy4gU28sIGl0IHdvdWxkIGJlIGdvb2QN
Cj4gam9pbiB0aGUgZm9yY2VzLiBJIHRoaW5rIGl0IHdvdWxkIGJlIG5pY2UgdG8gc2V0dXAgYSBj
YWxsIHdoZW4gYWxsDQo+IG9mIHlvdSBhcmUgT0sgdG8gd29yayBvbiB0aGUgcHJvamVjdC4uLg0K
PiANCj4gRGFuaWVsDQoNCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczov
L2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
