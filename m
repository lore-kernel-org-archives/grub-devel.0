Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5226CD2A52F
	for <grub-devel@archiver.kernel.org>; Wed, 16 Oct 2024 16:37:38 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t171O-0005x7-Oc; Wed, 16 Oct 2024 12:37:14 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.philipson@oracle.com>)
 id 1t171L-0005vv-Gz
 for grub-devel@gnu.org; Wed, 16 Oct 2024 12:37:11 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.philipson@oracle.com>)
 id 1t171I-0000At-Mp
 for grub-devel@gnu.org; Wed, 16 Oct 2024 12:37:10 -0400
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 49GGBgmS017890;
 Wed, 16 Oct 2024 16:37:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 corp-2023-11-20; bh=OVzFe3LigGJuq0fLqY726jRaA23MNdbSnOvkpD7Y3AY=; b=
 ZNGJJB+AYOqRY94bcix8ksQCBPjiayG2myLpyWhTtnOvAjA/at+xKnNUaSGj0Zyw
 AHEG9iVqDr83bKL0wRG2/hpdkXoJJJ+0hJ7npvpYNfftpdOx0u/s+8d7Jm7sj0Ao
 ZLaH1NxQU7P5va74BRAgbXap1z3mvQoZBXt+KlF2FdykqF8Ny6vTovK2C2yCk1hU
 qP7uInS3gUZa8cqxkGCT+C7qseFByjrRgcaCL4epvK9/KNeLQ5hxxO++nY/pj3uL
 B/TU1aWIxNISyD+ooELZL7SI1V5+vozVR/jVzGpXyEQp1IuYBObXl29kXJRscDi5
 LFcCWHyimaik8KzFLaP2MQ==
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 427fhckwak-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 16 Oct 2024 16:37:03 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 49GGL8G5011091; Wed, 16 Oct 2024 16:37:02 GMT
Received: from nam12-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam12lp2170.outbound.protection.outlook.com [104.47.55.170])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 427fjfd97t-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 16 Oct 2024 16:37:02 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ymttWWOp7zIueL9zgaA9nNG6vbHbpiHIeO1ND8W+y2WLEsA6/5hF+BK7IC1kkOPPuxNj983oNxRUEtZ0+06epHJLD47TTqNvvMxTnLwuTNf22a57e6k/wLQFRVKXS+vuINfSkXFLqKMNHLp+fLDPl1w33O/pP6HhrtjkGOahKZSRkn6ZWMYuGM4QKQr9dhlW+Yphm3Th8giwZ5jpUTQti3FL0dxMfXOuf69Z3zxBxlJt9wD0YsBi8Z++Cg6Kj1APKKdfHHaiWb7yEO1BhkYQe6aeMSKPRYBGCI8qAcDm0Fjs/lJ82rNCRne230Q15VtVvfbMsdhXiXGe86usuVtpyw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OVzFe3LigGJuq0fLqY726jRaA23MNdbSnOvkpD7Y3AY=;
 b=LzUIDEiJdJqfILOpGhKJCgSh/BjBblyDSPGsPMueEti/YWvh1JVg4QaO3gxPebdm9geZvrwqjVe9mLn6+O9WQbDBkGSAgjOmNUxLl199D6RBk6gh680S9PRfIdrimazEn/wXX5V/kHoLDcbjYPN28xsSoF9URHZlHHsEIAnYLoUPQSOOF9MarL5DFJg9c3wt3uwVfq5BCF451w/uU7zBSTPFO561ZO+hoOd3HwsSE7wCVxhaiqnJduZTtj54HhoMc/RCHeq/uAlQrRONMejEVDqSfEvWbZWjrYInKN7QcCUP3vVtQR2V+PvxR4W+aBuW99nzgUq5bTJflv4Fq8s7XA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OVzFe3LigGJuq0fLqY726jRaA23MNdbSnOvkpD7Y3AY=;
 b=nCytV4Fi340kGWYl6/Dx8r4jsntGZE+CMo5NR3wVJKlxnzXOAF6QTuuObFPClcbkOo1ohkGpKP4dGtSYDo2tOBPpwjyhPmvIlAUEObTXXNX0NnG8e9KB0KYQTXvUPI+JaCRYo65vNgpUWd8LDURk0A269PDDvrIXYO2j9mDuAEw=
Received: from DS0PR10MB7224.namprd10.prod.outlook.com (2603:10b6:8:f5::14) by
 CO6PR10MB5651.namprd10.prod.outlook.com (2603:10b6:303:14e::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8069.17; Wed, 16 Oct
 2024 16:36:58 +0000
Received: from DS0PR10MB7224.namprd10.prod.outlook.com
 ([fe80::c57:383f:cfb2:47f8]) by DS0PR10MB7224.namprd10.prod.outlook.com
 ([fe80::c57:383f:cfb2:47f8%7]) with mapi id 15.20.8069.016; Wed, 16 Oct 2024
 16:36:58 +0000
Message-ID: <ea47dd5f-4558-4878-b680-e13c3e895ef0@oracle.com>
Date: Wed, 16 Oct 2024 09:36:56 -0700
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] acpi: Fix out of bounds access in
 grub_acpi_xsdt_find_table()
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Benjamin Herrenschmidt <benh@kernel.crashing.org>
References: <294f651987887311ce4632ab3a5ec43cb00aaf74.camel@kernel.crashing.org>
Content-Language: en-US
In-Reply-To: <294f651987887311ce4632ab3a5ec43cb00aaf74.camel@kernel.crashing.org>
X-ClientProxiedBy: SJ0PR03CA0086.namprd03.prod.outlook.com
 (2603:10b6:a03:331::31) To DS0PR10MB7224.namprd10.prod.outlook.com
 (2603:10b6:8:f5::14)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR10MB7224:EE_|CO6PR10MB5651:EE_
X-MS-Office365-Filtering-Correlation-Id: 5da9a6ce-100b-4a5a-17e8-08dcee00c0d3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?VjZZUGdUcGtlejJFMDJHdDdaSXRxMzVrbFVRY290ODcxZDh1eUpMdG81ZFJH?=
 =?utf-8?B?VWYybkxxc0RXQ240ZEJ3UjJLc2R0RklkbXJkeWU4WVJ3L25pc0hDYjdGYmtX?=
 =?utf-8?B?ZGFReVFjTWlnVWdCaTU3T0RrckJkbGdvMENvTFZtYjdEQ1lnUUFDWC9MdUZx?=
 =?utf-8?B?cnNvdVp0UG9EclFGY0pYNmNWZktvNktSRytXZWlJSlBpdnVoVDByZERJemJN?=
 =?utf-8?B?ZmU1aTBoWngyaHVVMXFNMWF4anNScnVTdlA4M0FyakFzK3FVdkJrOXlPQVVl?=
 =?utf-8?B?UTA0Qytub2RSbW5rOGlqTWpoemV3RlVtQXpMamxwUWh3M1BCa01saXFUYW1Y?=
 =?utf-8?B?UEVTVGlycUw0cnJTTXQ2d0diRnY5WEJ2OW1uczFYZzMxTDZaRU02cUJ2RUpN?=
 =?utf-8?B?d2psVVdBeURiSmMrVFRMdURGNlhNYWEzQW9lQU1nc1ZKNldFaGFKYlBtWTYv?=
 =?utf-8?B?ZmVtWE5wdi81Rm5HdGI4WXpPM1FUbEREZU5mY0xVbzhxRHdqNEptcHU4QmNk?=
 =?utf-8?B?WjRNV3k5TUczOFlCWGRvcllaZW1WQzlSMkpWVGwzZVFrVkViWi9vaWcvWnRj?=
 =?utf-8?B?REgwWHVwaXF4bktVWm13WUNtcU9OeThHdEJXaWtMa0V6NlRqRXhKb0RIeEk2?=
 =?utf-8?B?Z3ZLdzhRWjBvV2hWeFJETjNhNE9ibkU4ZXNnUzgxa2FIdVZZbEpUQU9JckU3?=
 =?utf-8?B?Z1VSUXNEYzdLVVpBQTVvVFVOcXRIdXZoZ2hIcndzMmlMY2RvMm1sM1hmSURo?=
 =?utf-8?B?R3VqeEQrNmlXUkVDKzF1M01lS284ZU5uandYRFlubk9oNk1zTWFsbW84NENn?=
 =?utf-8?B?Tmp3YUZLL1ZKOVlmMHBRVHhrek9LT0w0MTFpK1R5TUtlRzBQUlFPRjZhYlBm?=
 =?utf-8?B?T2Y4RkJSSnpheVBVblE2cmxlM2Q0N0h3bEtFanBad0M0RjRBcTRzMkFqT1BY?=
 =?utf-8?B?aHowNjRWZUtwbTVBRStIUjFiejNPbERhcFFVdUoxYmw3Q2w2WUxHdXAxemdr?=
 =?utf-8?B?a1dUNkp3NUlabWhodlhhYVFacnp5cEE2ZDc3azVtckhUenozdnU3SVNlMnZW?=
 =?utf-8?B?L2V5ZDJGb2dWUlF5VFJGL0JpeTVmbzFxSzNJRTRjcEZsNUpXZm41aURZUkhk?=
 =?utf-8?B?Nm5MVEhma0w0TUhqL0VBZnRYdmRGZGtRTEN3d3lSQWcwTWM0WWlkTHFXVFVJ?=
 =?utf-8?B?eSt2bG11R29PZ3g0UmxkOXpzTEIweEg0bG1HekFKTlMwMFNOODNNNUMyakUz?=
 =?utf-8?B?SkhqRDJjVlVkV0ZaL1YvWk9MUGhubjMxby8wVFV6a09TaTc4SjJVZGJXRng1?=
 =?utf-8?B?OUQ0dHpQdWNqUWhHajMvL3hyaFZ2cXFCWC9wNStub0xWUkZVR1J0UVM5d0Np?=
 =?utf-8?B?Qzk5OW5lV2dTNmJhS05kU3FxZldhOVlRYzRndWZoT0lmNFF0RlNoVkQ5ZExt?=
 =?utf-8?B?Y0UxK3hwd1dkZkdiLzBLdXRCNWNOcmZGQ3dlSUhpaGtRV2taT0w1UFJ4cVpK?=
 =?utf-8?B?ck5UKzI1SVJvSEJDckxkb2h6Z1hrRXdrZ3huZm1wUGloUEVxYjV3NGZpRUxC?=
 =?utf-8?B?amNMaHJKSTJ5MVFaSmpFQ2VvN1hDenFRaEpIVmpZek9SeVRTcXBuRUhFSUxx?=
 =?utf-8?B?Vm14SllXMG9nNTJiVTdRRFM4VzVubVFqZitLUG1tODJwYytkZzJUazRsdzJy?=
 =?utf-8?B?YWxIdXlRRE9kaTNKTEdTblNZejRudStZYW45UG5IWlNwUDU4azlRWUxnPT0=?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR10MB7224.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZmxEczZwNVl5VzcrUlFnd25SNTluMWJPU2c1Z21md1ltTzduVGZ1QWtvdndz?=
 =?utf-8?B?Tm1wVmZNOWhWOVdSVUU2S0Fkblpjc3RIcHk5T2FBWTdQbm9FeE5ZY3QyVWI5?=
 =?utf-8?B?YXhGK1JrSmdWMjdHa3NJa3BpaUhVcUhzR01BZXhIeitUUWV1Q3E1KzY5Wmp1?=
 =?utf-8?B?YnhaL081K1hMdXhETHlkWFhLMGtCb2Vid0c5R0FUTGlUdUZFVE5hajNKVVVQ?=
 =?utf-8?B?QU4yZXZuWFliRHdBajR1N3J1Ni9Ic0hKVzQzdXVneEhSOUhrY2M0YUxZcHVh?=
 =?utf-8?B?Z0ZvZ2N3VW9pdDdmZTZNdTVwRzNBY2k5RW5na3piM0hmcFNCL05QSWZ1Wi9s?=
 =?utf-8?B?T3NnWjRqODR4L0NrZjNoZEF1VHpoc2Fpc1JKZnBOTXQ0dVNPSm9TSThtMkR4?=
 =?utf-8?B?LzVoT29VOUMzRXdzQUd4Rms2bHBCOUpWYWNkaVg2eDdzR0FkRjl3R2hFMVdt?=
 =?utf-8?B?cm1IdVE1ZHo1dmpBLzNRR0dCQmZOSUsvQWc2SHViSHViOGYwKzFaeUU3aytD?=
 =?utf-8?B?OEpKdHZCZG5XVmQzOW5rdEdjSjRURVNFdWJwL2xPd25uWE1pK0RSNVZIQXJ1?=
 =?utf-8?B?TWpWMzFIRjRMU1NEVlBRU0swR1AxQWNmNjR6NlI4SWlDT3JvRWRaRnYvekF4?=
 =?utf-8?B?NTlxNDVycXJ4RVRMVnhiL1E1ZUpkZWEwYlZqbEY3WXlSYVdmaDBMZVJyRkhR?=
 =?utf-8?B?SUJzSG1ONWdSS0pXSWpkbU5lWS93eXUvYk5OQmdIRXpYSmx1Z2wrSnk5Zjh5?=
 =?utf-8?B?UTNmTEEvUjhNYy9UalRFaldUNXh4SFRHNVhpL0c2OHhzYW95SUNyaE1SUEYy?=
 =?utf-8?B?RVFWNWFneUE5UEFLa25WaW1KUVZkamhmUkJHekZMSVFvSXkzS2dSQmdvZDZH?=
 =?utf-8?B?bHdMTkpObzI3R2tZK0hSdXlVSk44a1hMWkpzSEFmcVNKOGdHT1lKZms3a1ZG?=
 =?utf-8?B?ZEorS1d5Tit4OVR1TXJ4Q3FNbXBTaklMWGdoVVlOUW50Vkx6K1NaMnE0UkRi?=
 =?utf-8?B?Wk5hWVlVNDZCVXJVcFFYdDhnRWo0YWQ0SytnWHlCR3E1eGJzR284ZHE0akxX?=
 =?utf-8?B?eXo4eExiWXltQTBoendkOXM3c1BVODQvMlNUWFdIQ25ZMndjTzlaaGNoUk1s?=
 =?utf-8?B?UkYwZHpCdU9Gai82aWRSc0ZNN0hMQTZBN1ZxalBZQ3ZzUEV6cHpkNmlZMnFB?=
 =?utf-8?B?Ymx4ZG0xTjJseUF6L2RzSDRxM3R4UzEyVTQ2WEZaQ2ZORGhmVHdNYndRZVpW?=
 =?utf-8?B?TVZiRTUvRjUyWmNFRlFRZjhxTm5ZMUdWMXRIY0wvWlVCM3JlZ3pseVMwZTJU?=
 =?utf-8?B?ZmFsVXZZRmlGcS9JdTJkZWpQQmt4RTRoVmR4d3BlWEZGQ3NRNWNwWU4rSWNU?=
 =?utf-8?B?OXhYVHNzL2pucXIwb1haREI4aXc5emE5ajBIenB3TXJoVENiZlorUFV4TmFK?=
 =?utf-8?B?bDhiL3NneGR5THJuNFI1RFpDV2lISnBQdlJXOHNJZ0ZpWTBIc1I0enBWaGgy?=
 =?utf-8?B?aEFBaVg0RHIzdXl1Um5rajFXMEVFWjYxb1B6SUN3cVd5aDRoTEtFZjV6Z1Ro?=
 =?utf-8?B?SWVhSjFqeUR1ZU94SlM1elEzMzd5RmpiWnN3MDRoTWJ3S1NQblhOaHp2RDZq?=
 =?utf-8?B?WkgwN3R6SENESHNVWXZZVUh0T1c2N0ozYlVBL08zb0J4aG4vWHVUYjYzMnZL?=
 =?utf-8?B?UFpuSzFUYmszR0tFUGowc2JKZXRwaHFXUWd0R2k3RGJzaUIzNEw0WUdhSk5p?=
 =?utf-8?B?TDcwckxyc0crQjVhUHpCZEljNjYzQTVYMEc5R1ZpaVZvS001L3p6ZHYwcXZl?=
 =?utf-8?B?SEZoY0ZNZExWSCtxQm04YUcrbGpqTk55RmZwYUQ2ZjMrSFp2RUpLVEo2TkpF?=
 =?utf-8?B?TVFnTGpJRFEyM0UzaHQ1ZmNDRGFWRjBpVGZacGZzQm90M0J0ZXduRGtJc1hM?=
 =?utf-8?B?K3owcGw2UDhJQW9SbjE3RjRTRlFRa29tVDVXMGZMMWN4TlUyL1hIZUV1Z1pa?=
 =?utf-8?B?L0hmYVlOUHJOU0pvaWJCVzgzYTFSL2pXa283V3hBTUtkVVo2ZzJJUkYzNUd5?=
 =?utf-8?B?cmJHZS84VExibEErRVNiNlRoMGU5bWpiTURNdk9QZUNBMi9yVWYreHVHbjlw?=
 =?utf-8?B?RmU2OTJ0RkVLY0dpM1ZTcFZGcnQ1dzMwQnBJZ3ZLREx4ZUF0aHFkelNOOG1E?=
 =?utf-8?B?dEE9PQ==?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: kW9mBixCZuT48LNMNH2utvPIkcottxZb1mvJ3eIjpaD/XpJQVDPK6P36Bh9Wh4yonHDexVyuikNwjo/juzS69jABRk5w0u2eBkcmnH30aRXhqhEnJE1XdnRHDdslAJbKeOTcCMSFfGLaH439ZlCNHbKvpuGLqvvQ9CSjmlHdmWds8jXE455oBqykIv6Qg006LFHdx7smjiDTO7vkzAa2uDT33MKnT0F31ufSRdu+FbtqrBmiu/gtgO9uUnwNzCqtcWPuq7+0OHSmRxzTpoibFNRoCBbbL9dcMw56LvP+DfX6y/INQ5CjUq6x4TaK/sEl/6oKpfnwHGU6uNGAvcR2zjXtvs+mdU8S7QbS9Uib1jYq3rUXTp96U6iKpuP7fyKXRcq5R8hEQqwM1WHyVP46O3uUgd3zlF+xkWh2wy0mYpYjkLTXOtoDeNL6tC4uzStGsNTV2t4pcYiitF3fQEQcUzaXG1D0DEdSqge3W/p+RfKJuUuB9YElrgjgnA1FV1no25x/HkZiIKuvNyIdq+TbkLRzEHzzYq1Tpk0gHrusIiE5uGVGZv8Osopp5TWjikkI02zqMQSrbDDJzV2zZvk2D6hH96LdZMQWDQyRV2LJQjs=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5da9a6ce-100b-4a5a-17e8-08dcee00c0d3
X-MS-Exchange-CrossTenant-AuthSource: DS0PR10MB7224.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Oct 2024 16:36:58.4105 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /gOi9FX9KFtazC7ILh7S4nwEW56alcJH7XP2hg2I+hHsqI+uuo8NafcIsBv8EwSF3UvGu95F7+xdmgQkbYvTKv4XFZZNiJu2yGx3xQ6oSKI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO6PR10MB5651
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.62.30
 definitions=2024-10-16_13,2024-10-16_01,2024-09-30_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 malwarescore=0
 adultscore=0 spamscore=0 mlxscore=0 suspectscore=0 bulkscore=0
 mlxlogscore=999 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2409260000 definitions=main-2410160105
X-Proofpoint-GUID: zCPqT_d0sm8DsMiH97QtUZyUdeb80rwk
X-Proofpoint-ORIG-GUID: zCPqT_d0sm8DsMiH97QtUZyUdeb80rwk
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
Cc: ross.philipson@oracle.com, Adam Williamson <awilliam@redhat.com>,
 Daniel Kiper <dkiper@net-space.pl>, Mate Kukri <mate.kukri@canonical.com>
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gMTAvMTUvMjQgMTA6MjAgUE0sIEJlbmphbWluIEhlcnJlbnNjaG1pZHQgd3JvdGU6Cj4gVGhl
IGNhbGN1bGF0aW9uIG9mIHRoZSBzaXplIG9mIHRoZSB0YWJsZSB3YXMgaW5jb3JyZWN0IChjb3B5
L3Bhc3RhIGZyb20KPiBncnViX2FjcGlfcnNkdF9maW5kX3RhYmxlKCkgSSBhc3N1bWUuLi4pLiBU
aGUgZW50cmllcyBhcmUgNjQtYml0IGxvbmcuCgpZdXAgdGhhdCBpcyBjb3JyZWN0IGZvciBYU0RU
IGVudHJpZXMsIHRoZSBhcmUgNjRiIGVhY2guCgpSZXZpZXdlZC1ieTogUm9zcyBQaGlsaXBzb24g
PHJvc3MucGhpbGlwc29uQG9yYWNsZS5jb20+Cgo+IAo+IFRoaXMgY2F1c2VzIHVzIHRvIGFjY2Vz
cyBiZXlvbmQgdGhlIGVuZCBvZiB0aGUgdGFibGUgd2hpY2ggaXMgY2F1c2luZwo+IGNyYXNoZXMg
ZHVyaW5nIGJvb3Qgb24gc29tZSBzeXN0ZW1zLiBUeXBpY2FsbHkgdGhpcyBpcyBjYXVzaW5nIGEg
Y3Jhc2gKPiBvbiBWTVdhcmUgd2hlbiB1c2luZyBVRUZJIGFuZCBlbmFibGluZyBzZXJpYWwgYXV0
b2RldGVjdGlvbiwgYXMKPiAKPiBncnViX2FjcGlfZmluZF90YWJsZSAoR1JVQl9BQ1BJX1NQQ1Jf
U0lHTkFUVVJFKTsKPiAKPiBXaWxsIGdvZXMgcGFzdCB0aGUgZW5kIG9mIHRoZSB0YWJsZSAodGhl
IFNQQ1IgdGFibGUgZG9lc24ndCBleGl0cykKPiAKPiBTaWduZWQtb2ZmLWJ5OiBCZW5qYW1pbiBI
ZXJyZW5zY2htaWR0IDxiZW5oQGtlcm5lbC5jcmFzaGluZy5vcmc+Cj4gLS0tCj4gICBncnViLWNv
cmUva2Vybi9hY3BpLmMgfCAyICstCj4gICAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyks
IDEgZGVsZXRpb24oLSkKPiAKPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2tlcm4vYWNwaS5jIGIv
Z3J1Yi1jb3JlL2tlcm4vYWNwaS5jCj4gaW5kZXggNDhkZWQ0ZTJlLi44ZmYwODM1ZDUgMTAwNjQ0
Cj4gLS0tIGEvZ3J1Yi1jb3JlL2tlcm4vYWNwaS5jCj4gKysrIGIvZ3J1Yi1jb3JlL2tlcm4vYWNw
aS5jCj4gQEAgLTc1LDcgKzc1LDcgQEAgZ3J1Yl9hY3BpX3hzZHRfZmluZF90YWJsZSAoc3RydWN0
Cj4gZ3J1Yl9hY3BpX3RhYmxlX2hlYWRlciAqeHNkdCwgY29uc3QgY2hhciAqc2lnKQo+ICAgICAg
IHJldHVybiAwOwo+ICAgCj4gICAgIHB0ciA9IChncnViX3VuYWxpZ25lZF91aW50NjRfdCAqKSAo
eHNkdCArIDEpOwo+IC0gIHMgPSAoeHNkdC0+bGVuZ3RoIC0gc2l6ZW9mICgqeHNkdCkpIC8gc2l6
ZW9mIChncnViX3VpbnQzMl90KTsKPiArICBzID0gKHhzZHQtPmxlbmd0aCAtIHNpemVvZiAoKnhz
ZHQpKSAvIHNpemVvZiAoZ3J1Yl91aW50NjRfdCk7Cj4gICAgIGZvciAoOyBzOyBzLS0sIHB0cisr
KQo+ICAgICAgIHsKPiAgICAgICAgIHN0cnVjdCBncnViX2FjcGlfdGFibGVfaGVhZGVyICp0Ymw7
Cj4gCj4gCj4gX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
PiBHcnViLWRldmVsIG1haWxpbmcgbGlzdAo+IEdydWItZGV2ZWxAZ251Lm9yZwo+IGh0dHBzOi8v
dXJsZGVmZW5zZS5jb20vdjMvX19odHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5m
by9ncnViLWRldmVsX187ISFBQ1dWNU45TTJSVjk5aFEhTFp6Sk5ldmMyOW51aVBsVGtoRFhKUmtY
dVdLTFVrYjBqeGVCTl94ZnQyclJlVDI2QVptbjZoSWtsVHc5V0RZU0xrUERQR0dKMURYWi1SVllE
ZC1ZMGU4JAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3Rz
LmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
