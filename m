Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 62ABEC02183
	for <grub-devel@archiver.kernel.org>; Tue, 14 Jan 2025 20:47:12 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tXno7-0007iq-7b; Tue, 14 Jan 2025 15:46:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.philipson@oracle.com>)
 id 1tXno1-0007ia-6w
 for grub-devel@gnu.org; Tue, 14 Jan 2025 15:46:33 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.philipson@oracle.com>)
 id 1tXnny-0002gM-L7
 for grub-devel@gnu.org; Tue, 14 Jan 2025 15:46:32 -0500
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 50EIY2dg010600;
 Tue, 14 Jan 2025 20:46:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 corp-2023-11-20; bh=rKsSlNuEHpb+7AbsrHzdFvjI2ZvclwX5M4wKOWpkIDs=; b=
 Kgza5UISfe9XCGMvcaPC/pRwUNLgsvxEC3r/a/IC1m9Z1LgYjBFEFBpN8nEkKNzO
 9TZ+oLH/+rGOqhQZeyMUz969q9UMAJOrQ9uSysWSb3B8jswSNbx4BdIwysyN0hd+
 BhCbJD8Iosf15WvmGvv7GrEr7OG/kKzJ67V0cQXfUANTQOesypY/1mwDoKulbDwA
 K3EYHUkXfA61dvxNzKCYQte9s0CWPEYrjNuTMEzTZeI7vKoJydxU3CnhnIM9c9SI
 evTQOgswCdxErkw50aeN0vMgmsx7419WW/Z1xsopYQCanWSLrn7I2au3FlQ8AlLB
 Nx2Ya8hawhIMRLjcOvlZTg==
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 443fe2ep6c-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 14 Jan 2025 20:46:24 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 50EJDQ8P040510; Tue, 14 Jan 2025 20:46:13 GMT
Received: from nam11-co1-obe.outbound.protection.outlook.com
 (mail-co1nam11lp2172.outbound.protection.outlook.com [104.47.56.172])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 443f38m8wd-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 14 Jan 2025 20:46:13 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jJZ1QCpXPxngiTOqsIKhxhcCCfw6825T0h2NGPUW5ckt34DlPckIiEHmt182LzYtX+cBZfGprUhBVwwUjbs7aK71vlGNuNAOccOJuTQh0CS2aQPZfJE/B5+DLCh07DfmbR4wRxn1Y6ijjbfUN0MjUfCtsCyqk3gqAyVIzU6/3KvydbinaODEMVsY73A7uqaVICxjJS3ZvzHDH1pov7yKUQwOTwSljPCNgq++gzYHxQJ06qfKaF2y0/7dwHS/TYSLa1v8emMWTOSsvByyjT7SZMqh9visA59vyYBptm6yqt5Xeygxvk+26r/JO3UgI8jTjKlDZ+88x4WbEmG+amOPOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rKsSlNuEHpb+7AbsrHzdFvjI2ZvclwX5M4wKOWpkIDs=;
 b=cdESOCdiHpldAm8WLUZ+RWb/s7K6/yHBhD28hWNb/7mMhnhkW87mDj+ONKAAKjfcYcc3MMpufVpy9WvXWSz6EMQ44so7RbEwhP4wCcUEXvS7+Wv19xz9RJThX6DhCHNIABY7XPHtvJzQbDKCbb70in2QwpTgec8Loig+kQr3R81KnirIpTJNdZiXYyn4uF6QYYJjmqEK/BesvOocV3OBOTXeGrbMxvXIHs8yAQVT2+Oy3zd145KIOrWymWFztKAeRM7DrEQptExLNrLKM7tj38FgVqSBFzCjP65ENhNmD2XDJJav0BR2kLnqlZUp+flb3M8N3GNw3uuq9xIoiZlWPg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rKsSlNuEHpb+7AbsrHzdFvjI2ZvclwX5M4wKOWpkIDs=;
 b=pqeS+9nG919A0cDP9K6ZzNSJgnwL+vBeP9z1gsoCRHhg7wrKVmE9Nftppr+8hou1d3fbPHFWM/cyxgx/ggXcx32seKzSJ9pjm44OWsKoe52gTvZ7Pxh4y+YTxGH0sDoNicApF9jf0vAY+OCFV2BvWZM/Whdq7BN6pJwpdDTsM98=
Received: from DS0PR10MB7224.namprd10.prod.outlook.com (2603:10b6:8:f5::14) by
 CH4PR10MB8122.namprd10.prod.outlook.com (2603:10b6:610:246::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8335.18; Tue, 14 Jan
 2025 20:46:10 +0000
Received: from DS0PR10MB7224.namprd10.prod.outlook.com
 ([fe80::c57:383f:cfb2:47f8]) by DS0PR10MB7224.namprd10.prod.outlook.com
 ([fe80::c57:383f:cfb2:47f8%6]) with mapi id 15.20.8356.010; Tue, 14 Jan 2025
 20:46:10 +0000
Message-ID: <ea15fd39-bab2-443e-addb-47e22a2729e6@oracle.com>
Date: Tue, 14 Jan 2025 12:46:08 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] commands/file: Fix null dereference in the knetbsd tests
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Glenn Washburn <development@efficientek.com>,
 Daniel Kiper <dkiper@net-space.pl>
References: <20250105082411.143880-1-development@efficientek.com>
Content-Language: en-US
In-Reply-To: <20250105082411.143880-1-development@efficientek.com>
X-ClientProxiedBy: BYAPR02CA0021.namprd02.prod.outlook.com
 (2603:10b6:a02:ee::34) To DS0PR10MB7224.namprd10.prod.outlook.com
 (2603:10b6:8:f5::14)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR10MB7224:EE_|CH4PR10MB8122:EE_
X-MS-Office365-Filtering-Correlation-Id: 513e2695-b4c3-4470-4917-08dd34dc79e5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|376014;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?UDRFZ2xzd2dNY25YU21HNUp6Skh3bS9EKzFKa0QzR0ZZWnV0V1ZsWVlpMTFW?=
 =?utf-8?B?SWRBRHBYbzJiTUt3NlZ6WjliR3ZSazZ4SjR2SjY1YmdxcUdla2VIWmQzbDBo?=
 =?utf-8?B?MnN1ZzZzdWYyQlI4UUhJRFR6NHg4UjZOa0NqUTczbURQbko3QmtsQkpUNWVY?=
 =?utf-8?B?RWsyN0hicXEzbndIcDF6SlhoVTNLZHdOOXExOXhhK2F2c1hzdmh1aldRZzYz?=
 =?utf-8?B?bUJvOG9RZTZpR2xyWk1jUWxOV2hoeEZzUDVCdHViZWNNelFQQmorV21adnRE?=
 =?utf-8?B?Vmd6enIyQVR0NlhyOG80SHV3RUZTMGZyZU5OUXdtMTFNdzFmNVcwWGRtRVgw?=
 =?utf-8?B?NFA0U21pT2dPNllmSnFDVkpzQ1dFeVI2VVBKSDA0N0JONm5IbzRTR2JEVmlT?=
 =?utf-8?B?SzVYdGppeURSMENsV1JXK3JzSkZjdjJKcmtuNk9KWWN1OGpzbFVNeGdhNUdJ?=
 =?utf-8?B?b1Zvb09OMmYzU093c3VKbEd6VFhiMHFrcUFuSm1yeEVmM05vR050dUg4OGRM?=
 =?utf-8?B?NzVlY2Ntd3hBekxLRkY2V0lpM0g0NU50TXhsTFk2eW1HZnIzT3VIdzI2NWJZ?=
 =?utf-8?B?ZEd6eUY5cXNVSDgwTTgraEdFcXFnTHJvUEMvNlFZdmZPcjV2enYzUU9GbGxk?=
 =?utf-8?B?aEZnR2tnY3ZJejNvVlNtb3U3RWFaVTAreVUrbUlyOGVZS0NubUQrMG85VURN?=
 =?utf-8?B?dm1ONStIMFpUb0xBU0E0cjdFQWYwSkJOblArS3cwUlVSZUhhZDZVV3RMOVU3?=
 =?utf-8?B?bVNISmk0MnJoeE1hOUxJQ0FlRVd6NCtKdmYyZjZLUXhRajdqRFJGTDB5aXR1?=
 =?utf-8?B?U1BIQ202RWJaeEk1K1ljRU5NNkdnZVk0T1lmZVdRYzloZ2o4UkE3cGFkREpl?=
 =?utf-8?B?Tlg1NGNnRk9mNncwKzRFL3ZGTHpuMU1tUGIxanhsVitYR3dCSWp0SzhSbVdy?=
 =?utf-8?B?NTFxT1BlUDA2UWRMc2lpRUVzbWM1aDFrWnNCUmNtUEsyNlFNemczZlVnSmhF?=
 =?utf-8?B?cU9JRFZpaDlQaXU2aUo2c2NndnF3YkF2eWhOV3NyWlAreHRqSktzcldLeXV4?=
 =?utf-8?B?MUxFREFQeHpKQ3gzQ09SVjlnNFF0ZG9Qa0VhRVVpbkw0clRZVWZNbFlQT1Vj?=
 =?utf-8?B?QjZjOUxucmxlTjVGL3ByWjFjWG5aVnFpUVY1Snl0QVFvd3I1ZmYxMWU0STJS?=
 =?utf-8?B?OVVqRzFuWk5FUkIvWHJnV2FTMFBaNjdGR2J4aFZGODZ6MU9SQ1FWTHdibjBC?=
 =?utf-8?B?RVQvdFhEbVBDSzJ2aWY5Q25TVHQwK1hwL1k2b2RKNEI5ZjhOUmlzbjdzaGdU?=
 =?utf-8?B?M1ZmaUhCV2RSOU9rNWJ3SUxmc01QQ2hGNlRIbDBDQVRSOUZzL1k3NHZESHBn?=
 =?utf-8?B?MUJqVVQzekhXcU1jZDRRSDJXbkErWFYwME41ZXdFNUp3ODg0cUpYWjVTNDFj?=
 =?utf-8?B?TE4vMjFsbW5NSVA0WG1LRXU4ckp1KzFZVnBrN0FsRGc4K2ZrZlpjOUtpUVhS?=
 =?utf-8?B?WmZNRDgwZVErRVlwekFUdkxDR2V3SlBTMXJ4VVY5aStybC9oQkNuTllUNXBP?=
 =?utf-8?B?bFVvaWIraFJZa094MDdVblhhMHRqVGh0SkY2SzI0c3BmaXRZdG80Znd1ODRv?=
 =?utf-8?B?RzhnR3VORUozNkpWbHNvZTd0c05TS0s1Tk9IVUpndzV4TFJ2Q0RqaEJjMDV3?=
 =?utf-8?B?UnJGOWk3SDlCNncyaUVINUh3Rk54L3AwZE1RdHVPVzB3bFJILzJFNE13OG50?=
 =?utf-8?B?RkQyQTZNNEdGc2xnYWtuYnRpOVBFRXdFd0IycVR1ckdWTFB4RFlDVUJnRTJ6?=
 =?utf-8?B?RVNNbEs5N1o4ZzlldVNnQT09?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR10MB7224.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VGhyQ1FCTXNNdzRtZHVyTkFDa0JuV1Bzdk15L0pHOTJBbEdVNm8rYjAzTkM0?=
 =?utf-8?B?RWZvZUhxY3QxZHRYakRFYVZHYkhNYVFXODFZTnJMZzlXWFZIalpTMEZtaUFm?=
 =?utf-8?B?VkZ0Y3AvVytDc1lqYVhCNUU4T2wxellJV25JbmhxSU1Mai85ZS94NkV3U2JJ?=
 =?utf-8?B?MktEM0creE5wdHY2NVF6VHpEMzRCQVhwOE9uVkhVTkNGRGZpY1Qxc0NNQXV0?=
 =?utf-8?B?VHova1l6VmQ1TUt3QlMvcG1KWVEvNE9KLzRiZ0I5SjNJbjYyVitnakg4R28z?=
 =?utf-8?B?WGFIdHB5ZDVoWmNSdGQ2akpvMkY2RWpGMGJaR2lEOGRYZStKb1NIZzE3dVhV?=
 =?utf-8?B?emMzT1RWTVM1ei8rUytNZkhmQU9GdDFrSGxrZnkyMVVTbko0Y011MlhtREhM?=
 =?utf-8?B?MmdBbGo3d2JLRGloS1pRWVNOakx2b2JyZG5OT25ueWZBakxCTi9VTnhHNkZo?=
 =?utf-8?B?U2dEWFlXb1VvaUJvUzdRQWdjUksveUhEVkxpRW45TXNkZmRRNG5heHlnVW5E?=
 =?utf-8?B?RCt6ZnlQdjl3OUFpL1c0SlRhVXFIVW1sOWJITlhoTGtreVVjLzQxTXoxTGFh?=
 =?utf-8?B?cFRVaTh4QkdlS2tZSVJZVHRCMDVyS0EwRDVUbnhFNXpUYmZTTTNvQ3JNYjdV?=
 =?utf-8?B?THYrdVBzTjFoTnZXZS9yWnVTR0w5NWpZcm9EaUFjbzcxeWpuU1ZHNVNxUGJM?=
 =?utf-8?B?VHpUNmVGRisrVWdiNW5YZFdSMTVaL2RZZldSSVlZVkJLcTAyd05IK0QrZ1FJ?=
 =?utf-8?B?SlFDQnFmUnYwSndYbmQxRjI5eDFNak85NkZZRWhkblNWT3NEc3Z2QUV5MmlG?=
 =?utf-8?B?cnY2RnM0bWMwOFdyaS9zc1ZwRU1XQnlsQWpDcjRETytHd3hhMUZBeW1KTWZU?=
 =?utf-8?B?aGJWUWVOYjdMUTVKakhCN2Y3N2xaYVVlQ2ROZWVrVkp6Y1B5OHlMTWJiUmZv?=
 =?utf-8?B?ME9XekNCZmhmbGlPY1hyUWovQWNnQlVaaWNmcVJ6UnlLRlRPTDY3Szdwblp3?=
 =?utf-8?B?TFdha044SHNqTkNtK3d4aloyRTBQWk1tSVBKZ1VwVnM2ZHR4ZzZrNzd6MU4w?=
 =?utf-8?B?K2M1NDV1MGNvZ1VHMkFPVjlvdFFXeXgrTndwcGNqMDdrd0VVVklFZmpIdi9x?=
 =?utf-8?B?WGJoU091aXNVMnRwVFNQUkNnbThIakZnUnhlYTNwQ1h5ZC9kU044bUpWblFq?=
 =?utf-8?B?b2dKTFFyMVRrMjZsMThWVUZpWHpmazExWUE3K05CaFltQlRlL25tdHoxRjlO?=
 =?utf-8?B?RFRvR09HVVVQL1loaFdQck5lczBhaVpRMnp2aU5KR2x2dUNYNlhLODFyUnFo?=
 =?utf-8?B?Q1RRemQ2V3ZNWGY5VzYvK09SOHo1aGNSVjd2TDNIdU5CYnJ3VDYwTWZ5RDlv?=
 =?utf-8?B?N080eXU5c0FjYXdvMzU4VUlWazkxblBjeWFJRlNUOUl0WDRBbTNMY1FKdTZJ?=
 =?utf-8?B?M2xrV1BYZTRvaUtoS0FrYTZTcEtiSnNyNmliUWRSRDdRUk56SlRDZXZ1RFRW?=
 =?utf-8?B?WlZyb1pBd2wvQ3htOEV0Q3dEWTBLRDUxVHp2VFAwVTdRbVNyRURFYzdVNncy?=
 =?utf-8?B?VVpsbXcrb0pHL0N0Uzl0Ymx1VmZuUmJSazF3YTM3QlBFeU1VZEtjNDVFaGVH?=
 =?utf-8?B?by96Rm1xU1Y4cTZMOGJCd1ZYVnYwQzVWMmV1bHVkVzhTRkhSdjhoMnlaWkI5?=
 =?utf-8?B?QmlXUHFpVjRHVmx0V1pYQ1dvYWhnVkxyMmhDQnBTQW1lS0NBckFNU3FjVGFR?=
 =?utf-8?B?bDJSNktqRHdMRHpPUkJIK0c1MkJJK1dhTGhxaGxXYVRzMEZ6SytucmlUTTVJ?=
 =?utf-8?B?TWd6RHcyT2JmTlVnZUlzU3h4RnBISDNyd0Qwdm5aRkVZY2ZSVGJPZ0pnK1h4?=
 =?utf-8?B?eEp2L04xTE9LdUlRN1dtSTB1RXNMVE1Sam94UmluMm5UOGh6eUgwZm9JSEs4?=
 =?utf-8?B?TDNTSVd1OURKRW9FdHZzcXNXTXAwbHVYcmEzeXRvQlUzek9OY0c0Z0tudlhs?=
 =?utf-8?B?QVp5OHlRUHJ1cElqd2pydVY3WDBKVUVXUkxPSEFnSW1Fdmw2N04zQUs1dUNj?=
 =?utf-8?B?ZkhNZ2ZEMFpiVlQvOVdSZUF0WXBDSGxacExPOFl6cFR3RVIvdmhtTG1IWDlX?=
 =?utf-8?B?VGFKSnJXeGRaeTkrZ21xZjEwajNpaW1tYWx1VTgwM3kzcTdLSTZLMTFIYXJS?=
 =?utf-8?B?VUE9PQ==?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: V2nO2w91HwtKU9dmo3NTYKWp1OLknx5CSidJMYVLXVIuDJtoB3Ecnd7B/BQ+OOCoiLDP3EMgEGDiyKnNEGpRrcgouwUUT4u4+pfbNyeeuHujDbfoHW5G7qz5XtzcW6wdVYXq2dGIRHiHAsfExXVnE7uzd6791tcPRHK2yTRbmicJKybiljzCrQJT392pQxchOHmLkMVirX7Po4nxXdQ4CE98D7N9kDQjcMD6JKixuIyBdI/MtBTgTIXURtG2eLYxPt9xM0jkj09pWpnDqwV5HiBLYWcQXiQ9rYZIuimN/73MPjfMu4SfoPcCWjkxT9SricEqers3wBe+cALdid0aYnnzU3XTIJkJ9r4y0d4MHAFbd/GS5xDUsHEqjh+CTQZM68eGVNfNX8n67RXp55drgq0yY2wExlfUinFScf0bbszBKV7Ad0tyEJ26ZncJocLSc/bLWpmU5gyz/9ccvzZ3nB4+d7ZdAagx1YKYYKOX7cgf309IDExAwgWrtF8UXHRzRLipb3OAUOiDbWOTDa6FCM8NNgDcrZGlqC7bR/7xS6wK0DO5Abu6fO4YzQKLkMdMy0qnkj5SC1avp10PLwZS7oWTpUQiLq6LYFB11GiuiUo=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 513e2695-b4c3-4470-4917-08dd34dc79e5
X-MS-Exchange-CrossTenant-AuthSource: DS0PR10MB7224.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Jan 2025 20:46:10.2050 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Xnd6SPqZc8uQ2j7nw1bEkXQksgxJoA5eVmLQbSbI3YxVSoNBDc99gAeYpgXr8DErzSaNNFbCk8Cebeb3izGABUvfG7d6cuNbAPYfflUD9HQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH4PR10MB8122
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-01-14_07,2025-01-13_02,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 malwarescore=0
 mlxlogscore=999 spamscore=0 phishscore=0 bulkscore=0 adultscore=0
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2411120000 definitions=main-2501140157
X-Proofpoint-ORIG-GUID: LOlaL9oT-LmsLl_0221wISo9OGGTY7BV
X-Proofpoint-GUID: LOlaL9oT-LmsLl_0221wISo9OGGTY7BV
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
Cc: ross.philipson@oracle.com, Lukas Fink <lukas.fink1@gmail.com>
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gMS81LzI1IDEyOjI0IEFNLCBHbGVubiBXYXNoYnVybiB3cm90ZToKPiBGcm9tOiBMdWthcyBG
aW5rIDxsdWthcy5maW5rMUBnbWFpbC5jb20+Cj4gCj4gVGhlIHBvaW50ZXIgcmV0dXJuZWQgYnkg
Z3J1Yl9lbGZfZmlsZSgpIGlzIG5vdCBjaGVja2VkIHRvIHZlcmlmeSBpdCBpcyBub3QKPiBudWxs
IGJlZm9yZSB1c2UuIEEgbnVsbCBwb2ludGVyIG1heSBiZSByZXR1cm5lZCB3aGVuIHRoZSBnaXZl
biBmaWxlIGRvZXMKPiBub3QgaGF2ZSBhIHZhbGlkIEVMRiBoZWFkZXIuCgpJbmRlZWQgb3IgZm9y
IGEgbnVtYmVyIG9mIG90aGVyIHJlYXNvbnMuIEFsc28gb3RoZXIgcGxhY2VzIGluIHRoZSBzd2l0
Y2ggCmNoZWNrIGlmIGVsZiA9PSBOVUxMLgoKUmV2aWV3ZWQtYnk6IFJvc3MgUGhpbGlwc29uIDxy
b3NzLnBoaWxpcHNvbkBvcmFjbGUuY29tPgoKPiAKPiBGaXhlczogaHR0cHM6Ly91cmxkZWZlbnNl
LmNvbS92My9fX2h0dHBzOi8vc2F2YW5uYWguZ251Lm9yZy9idWdzLz82MTk2MF9fOyEhQUNXVjVO
OU0yUlY5OWhRIUw4U21ZNGExR2hiRl9qVlN3MVBnVlZGVHc4NV9jOC1EemV2R2hoUFhFQUtaTEJa
aFdRN1NidFJfTzJyYlItbHZlRVVZOG03Q3dzOUs4Sl9GUm5zRHduTE16WG9vJAo+IFNpZ25lZC1v
ZmYtYnk6IEx1a2FzIEZpbmsgPGx1a2FzLmZpbmsxQGdtYWlsLmNvbT4KPiBTaWduZWQtb2ZmLWJ5
OiBHbGVubiBXYXNoYnVybiA8ZGV2ZWxvcG1lbnRAZWZmaWNpZW50ZWsuY29tPgo+IC0tLQo+ICAg
Z3J1Yi1jb3JlL2NvbW1hbmRzL2ZpbGUuYyB8IDIgKysKPiAgIDEgZmlsZSBjaGFuZ2VkLCAyIGlu
c2VydGlvbnMoKykKPiAKPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2ZpbGUuYyBi
L2dydWItY29yZS9jb21tYW5kcy9maWxlLmMKPiBpbmRleCA3YzEzZTk3NmI1MDUuLjE5NjAyZDc1
Nzg2YiAxMDA2NDQKPiAtLS0gYS9ncnViLWNvcmUvY29tbWFuZHMvZmlsZS5jCj4gKysrIGIvZ3J1
Yi1jb3JlL2NvbW1hbmRzL2ZpbGUuYwo+IEBAIC0zMDYsNiArMzA2LDggQEAgZ3J1Yl9jbWRfZmls
ZSAoZ3J1Yl9leHRjbWRfY29udGV4dF90IGN0eHQsIGludCBhcmdjLCBjaGFyICoqYXJncykKPiAg
IAo+ICAgCWVsZiA9IGdydWJfZWxmX2ZpbGUgKGZpbGUsIGZpbGUtPm5hbWUpOwo+ICAgCj4gKwlp
ZiAoZWxmID09IE5VTEwpCj4gKwkgIGJyZWFrOwo+ICAgCWlmIChlbGYtPmVoZHIuZWhkcjMyLmVf
dHlwZSAhPSBncnViX2NwdV90b19sZTE2X2NvbXBpbGVfdGltZSAoRVRfRVhFQykKPiAgIAkgICAg
fHwgZWxmLT5laGRyLmVoZHIzMi5lX2lkZW50W0VJX0RBVEFdICE9IEVMRkRBVEEyTFNCKQo+ICAg
CSAgYnJlYWs7CgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlz
dHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
