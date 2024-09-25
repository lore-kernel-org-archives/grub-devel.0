Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7DD06CCFA02
	for <grub-devel@archiver.kernel.org>; Wed, 25 Sep 2024 21:53:46 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1stZwl-0001tL-CO; Wed, 25 Sep 2024 17:53:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.philipson@oracle.com>)
 id 1stZwg-0001t1-Jl
 for grub-devel@gnu.org; Wed, 25 Sep 2024 17:53:16 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.philipson@oracle.com>)
 id 1stZwe-00057v-4G
 for grub-devel@gnu.org; Wed, 25 Sep 2024 17:53:14 -0400
Received: from pps.filterd (m0333521.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 48PLn1PV009879;
 Wed, 25 Sep 2024 21:53:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 message-id:date:subject:to:references:from:in-reply-to
 :content-type:content-transfer-encoding:mime-version; s=
 corp-2023-11-20; bh=+UK4Jt2I5Sr6M2i+26OuVSj5MDnhl3fI4eCTdpwQYm4=; b=
 kjs7SS2r0tfuAnrFid+opEozzZ7zCjT4WRRn7rexL5YXTgAVM9FrGHNMg0sZ+PNd
 RW0faWfvsg86CcnmR/7S0/G2kl5Y8NnYF6NkC1gVUUX8hM0iSk7nUn2rYppYYPla
 PGk6CodWl6OK17iO70rRqJDVqKvRgw2NRGXCZn18apZm2qKE4k8N5nWJBONdlyM1
 F5i4rnppXZEb1SJ3RY7GGeyQPaOJ3Zn1pFm7rL7/ru7Ur9+BOkmuvgRAechReQ6d
 97ycO4FO1For1zH6XowoSFNQ6OR7j2VVYLo8tBOiKtWRoOoXHYKIJPAz4kskHjYc
 ufm5cDz8EYSU1dg1qgOm3w==
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 41sn2cupbw-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 25 Sep 2024 21:53:06 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 48PK9TRf032841; Wed, 25 Sep 2024 21:53:05 GMT
Received: from nam11-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam11lp2172.outbound.protection.outlook.com [104.47.57.172])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 41smkhk92h-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 25 Sep 2024 21:53:05 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZpqDAWySCK/4LMtngOoCZHZKtRgN8yQlZynrbyoCH3OM4B9DwXhkSdS8hYftrEmwBBN+3p45Lzs2TfNY0KZa+prmEmZ1F+2Q7UbF+dikZWnbVi9fruDwaUnvlEzeC6v7aeChL3hMn1vYv7hv2YW3gvzCvOyP4ztP/svBkLIM91rLmerg8PsVzTqLpp83dMa+rEvGeym0FdK1qUBheJ9C5x2ZChMFVVBhnu6HGgJM74Ns4YD0hPbR30fyGRG5IsUwrScTiXxAa+oTYNy7PSoXUBUQeV9s64mtptzipmZdbT3jd7hLFtsNpfzKGcUi7wDT7CzODaD/KdLm1QGIrIvDpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+UK4Jt2I5Sr6M2i+26OuVSj5MDnhl3fI4eCTdpwQYm4=;
 b=EqOJJnUPwCGgH2oIy8euJdD9myo/mL/zcFB+tdvKAaudIz7tazG85THfd2jxqGfJEYUIMW5OcDFrNnf7dCxGZ10QzQJ/vxrIaDNnHeZlwz9Y7usGZ+HYrvpCyYPEyKrtFp3uwgNSPzDKlGIitt1M2oS7FRGV5r7tr1fdNuBqTxwO4lU0JAxdzbXLnl4Or0zguK/SF0SHkmE+fyYMaaQkzghHWvciotKGQvXXWQ+E88c445aieNKSq93oO7i46JQ/iGndnjukEVT94Ns71Hqq7qVk89UI4GtqcZRwahkUpd+rLh4A8MtPbeHCldatzgyLQvIQNa7iovbV/pOAoidlFQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+UK4Jt2I5Sr6M2i+26OuVSj5MDnhl3fI4eCTdpwQYm4=;
 b=SxSA3ZRNjWU57nuqiZfbQ0+t0gPKfT4642+HNYUzX2xVyQlHHIdys0B6kJL5iCImeNbOsRgzmcnu0cRkoMljgaArWJoFMpIpEEf73lALdEhCl8LYqvp6ja4rHyWEo+KKfxcvtCGcReJOPJwLzyXJU7VdG4hPPT1ZV7rAPlzS14U=
Received: from DS0PR10MB7224.namprd10.prod.outlook.com (2603:10b6:8:f5::14) by
 CO6PR10MB5586.namprd10.prod.outlook.com (2603:10b6:303:145::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8005.13; Wed, 25 Sep
 2024 21:53:02 +0000
Received: from DS0PR10MB7224.namprd10.prod.outlook.com
 ([fe80::c57:383f:cfb2:47f8]) by DS0PR10MB7224.namprd10.prod.outlook.com
 ([fe80::c57:383f:cfb2:47f8%7]) with mapi id 15.20.7982.012; Wed, 25 Sep 2024
 21:53:02 +0000
Message-ID: <39399c3a-fac8-4fe5-9742-234a13692f03@oracle.com>
Date: Wed, 25 Sep 2024 14:52:58 -0700
User-Agent: Mozilla Thunderbird
Subject: Re: small mkconfig patch
To: The development of GNU GRUB <grub-devel@gnu.org>,
 "gabriel.barros" <gabriel.barros@gmail.com>
References: <CAPUGrJHniaiw3WH9v1q9ets375R_3gqUTd8=eA+NXgkAazOkag@mail.gmail.com>
Content-Language: en-US
In-Reply-To: <CAPUGrJHniaiw3WH9v1q9ets375R_3gqUTd8=eA+NXgkAazOkag@mail.gmail.com>
X-ClientProxiedBy: BN9PR03CA0147.namprd03.prod.outlook.com
 (2603:10b6:408:fe::32) To DS0PR10MB7224.namprd10.prod.outlook.com
 (2603:10b6:8:f5::14)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR10MB7224:EE_|CO6PR10MB5586:EE_
X-MS-Office365-Filtering-Correlation-Id: aa53c062-52d7-45b5-6734-08dcddac6db7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|366016|1800799024;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?dEJVbTRlL05TYk9KT3QvY0VYM0JXSU5JM1V0OUxnT3pNK2svWkpCMTI5VWY5?=
 =?utf-8?B?ejZTS0Nyajh3KzMwbmlyWjdUNTJRc25YcUswUk93Wi9FL0ZEV2V2N2lhb0FK?=
 =?utf-8?B?ZW56OHUzZTFSbWJNRkxpK2JHZEg4YVNrREtrc2NjbGdNUkt5NWhBOExqNG1m?=
 =?utf-8?B?ZDdpOGFUaXgxSzZGeTN5akg1UStZQzdHdlNUVllrSVFEL3pTZDdlelNFWE1J?=
 =?utf-8?B?d2xvMko0M2ZVQVRDcm5HSnB4ZVphbFhtR3JlcVVGSTQ3Mng0OG1FM2NpWnBh?=
 =?utf-8?B?bUNuODRJMWRwejRMaHduaVprV0lIQ2U3TUNNbUJJdnBDMklLMDBXNkl6Vktk?=
 =?utf-8?B?bVVHbUxiQkNDUTVNZ21mblEzcnYzQ1gxWkM1WXM2QURMQlZvdFRZbHc2ekJZ?=
 =?utf-8?B?WW1tb014K1NQMnBpWFpPNWVtMVE4bm1xMUFlVXJDRHhleEZPSm1VaDFTd0ZT?=
 =?utf-8?B?Szkxb2MxczEzbTRKa05ueDNrQUJaSTVaU2doaHN4REx1eDVCNTZxQjdKR3NM?=
 =?utf-8?B?TXBQcTBRTDVITExrUHVEQ25xYm15VzU0bDlMYTFJK3B1RzdBQ2V6TVl6QW9a?=
 =?utf-8?B?MlBMZ0NxaVFSUEJWNFl6L0tmK3FkTzEvaVlJOS9Jai9UZFRERkVyOUdnYlFw?=
 =?utf-8?B?cEZ2WW1JUUQ1bEgzakVDaU1aOUJmSkJqNEJPK0p1aHZQWlcxclg5R2Q3ZjBC?=
 =?utf-8?B?cUNMZEVrRzBabjVuVFIxUlNPWDEvUjVLRTJKaEo1dkZLUXBrU2NIZGFYeDNx?=
 =?utf-8?B?QVFKMklORHk3YzVNOURmTE5FY0c1TFR5ZmtXK1VVTjhJME4vdFp0VkxjenE3?=
 =?utf-8?B?UE1aeWN4MGFmOUJNenZPS3lQNjVQR3NyWE9EMlhWcW5VOFJaMFh2dXhObm52?=
 =?utf-8?B?Tk1zb2grVGNUQXZaRXdNZlpaajM5b0RKSEpMZ0xEaXhFdUhiaUhXM0V3amRr?=
 =?utf-8?B?SFZxYytnclViMU52RjArcGx4ek80NEZDdC9LOTVaTEtQNFFKbE1RV1Bxamtu?=
 =?utf-8?B?eXJyV2FZRVZrd0VvQy9lMkVXa2RrWWF4VTE1NkhsOUFJNnByamxaaG9Rb2F6?=
 =?utf-8?B?Y0hoTU9iWHFaWVhLUmFET0lrcnJ3emNiN1lPWFQ3MHRKNWc4cmpyUHJqclZS?=
 =?utf-8?B?RlNBbWhLSFg4MENBTCtpNVYxeXc5M3JNVFJZbVN1dEsvYWZmK093dTQ0cWUz?=
 =?utf-8?B?RThDQ0xNUHZzOVp5Uk82NXZ5S2svVEhSVm5ReEltVFRoMjRlTXF3RXRWMmIy?=
 =?utf-8?B?eUtsb0hvR1VNUGhWYkpvK1lUV1p6dWUzdnpicENtUVIweTFNU0s0VVRVZEh6?=
 =?utf-8?B?NWhUVEN1ZVNNdERpK1dlempTaUgwU1o3T3JDT1RsTjUvQ1EyV2JSbXh6UTVm?=
 =?utf-8?B?SEZhUm9CYmtGb3pBVFhjZXUrWEo4akg0MGVJanR3b254VUpLT3k2dnV1L1lD?=
 =?utf-8?B?SkZ2a0JGNWhDYVJkczBwNWNtZzRxTjUza0xRSHcxdGF2dVdjb0VEbXpqeDVw?=
 =?utf-8?B?TDYwTTJIZFdKa29QQmNjTGlLOTl4RjVIQ2Rxam9Ec0JPVWdpbUYzd1Y1a0RU?=
 =?utf-8?B?alR3aEFnMjVVdUhIUUtGMC9CUFEwaXhmU0RCc2JIOXVkd0w3UnlkRE1nRzlK?=
 =?utf-8?B?aFYrV2ZmYUZRbXhLY0hsTmNiViswU3c9PQ==?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR10MB7224.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(1800799024); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VllDY1F5aHNqZ3hwZ0txWFQ5YW1YU2x3RFhqL3N4cWtRZXFsNmVVN2pGVENh?=
 =?utf-8?B?OEwyVjIrclJaMzJrRHFXTTg0Q3R1YWU0TDRKT3FZSGxienlWenBVUnBsR040?=
 =?utf-8?B?WlJ4elo4WW5MZ3RadEZON3JFck9uZGZEYmhyMVVGZ1JGZFEvM3JpQTBJa2Er?=
 =?utf-8?B?Nlk0NmtlNStReGg5S09oVHlKM3VENmRnSzVIZm1ZWkxYaTR0V3JMMUhhQW1P?=
 =?utf-8?B?aFhwK1R1VjNOSnlkdVVZNVRzR3EwMFdoYnI3T1pPNjhSQkd0S0tWelVRTWtR?=
 =?utf-8?B?a1pjZGd0Zkkxdm81SWlwazdOZ0pIUEFzM3pTUVNVNUxxQXoweXBwMkYvaU5t?=
 =?utf-8?B?TUlGbkEycHl5b3lnWmZIRHdxOFdlSHJvaHlteW1kaHhxTksxZXR4dUd3NmVj?=
 =?utf-8?B?VzlSSDRLL2t3WHVQZlZ3OEpVMFVtd210eHV1eVdtd2Z2TmlSNnpKZWgwbWFl?=
 =?utf-8?B?SFdNbVltVCtqeUVycUtzdXpkOWVtaHpsVURIOXRycGxwVFNtemZtb1VQcTRS?=
 =?utf-8?B?NlRrSCtYUURkdEhxRmVUekl0YTBBNzFYOUhVK1hVQVNYN2pYbitwbjZZZDJE?=
 =?utf-8?B?blBsS0dKSnh0MUgxenh4SzZKWVhha1hZaDlZc0VLNlpxWTJ1LzVmZm4vZ3FC?=
 =?utf-8?B?VzRXdE9FRzA3YjJSeEFuU3NBYUFXNC9BV01EUjlFR3lhM2Q4STBJTzdUTitX?=
 =?utf-8?B?VGI2aWRhMWdxYlpodlRIQVhoSUcrNTFLTnZ1cnBGZVV4WjZpVU9SVndOQ3Jp?=
 =?utf-8?B?YmxFRGFXeFdMNGFQeDJxV1d4V0kxeGRpTGtvMmR3Zk1mcVowY0R1OXVRVlky?=
 =?utf-8?B?THlvTjhCMnV3SURsVy9jQzhIajdXYktzWHZ2OU9LejRjUzVlMUZBei96Ym1Y?=
 =?utf-8?B?T2kvZWE1REFMWXFveW9zS2RxczI0eWZBeWhGaVlPWVlUMFFJZVBMaGZpUTFq?=
 =?utf-8?B?Rlo5QjdlVE10MXZkSENQUW9tZm9FSVZOYlBtSlFnNlpYdlR5TWxpSUttazhZ?=
 =?utf-8?B?VEpHQURXSStuYTdKZ2Y3a1BNTjRXc3FSRHMxeDJGQW80eHpWUCtVaWdJdlhq?=
 =?utf-8?B?em1TbFo3K3N4djJJTVZ0M1MySXJHYko2bXFrNnBXd2pjdUk1MnZzd3YrUzdy?=
 =?utf-8?B?c3hlVlB3ZDhLK2o4SkhoMnFjZkJwaGVBTVRiMXRaU1lUR0EycWs3ZE5PcW1X?=
 =?utf-8?B?NXV0YkVjb2VsRUNqU2hTU21XKzRxN1VpblZ5MFB1dURTeVVMS2NUVE1MSG5q?=
 =?utf-8?B?enh0SjVudy95UklhRWJRbFBzZG1qMDhHaThhSUFKVEZGVjNCZ3R3Vm5nNStk?=
 =?utf-8?B?STFzZjg5eUpUVUp2SUFHWFIrb2JvTzNKQ3o1aEpmM1VEUzNDZzRHT2JIYkQx?=
 =?utf-8?B?VnJLWUxVWkdhdUxjRGJ2RGE5dXJIQkxEdlc4ZlluZTVCNjlJdHNLV0RTVkdz?=
 =?utf-8?B?NE9yS1c4UHhmMzRHL2FlUnorSFF2eFZ5RFFhWTVhK29JaXZVOTFaSi9ibUFS?=
 =?utf-8?B?OUMvbHY0WG5VdDVhOFRlTnVmZDhwbkx5UHY1OHNSZC9GbGdCWmRITTdxYW1l?=
 =?utf-8?B?VTMrei9IYjMvM0QvZHFxdFFwZTUxY0pYUFlzY0E3cGN0QTlCTVNLSGVwcnYz?=
 =?utf-8?B?SDNIOXZwTzI4MVZMQktFYTUrTy9nZHp2elRtOU9BczN4dGRZQU5hbU43Vlda?=
 =?utf-8?B?NGovSHE0R3cvM3FQK2hERUZXR2IybzlxcExXelpqVHArYXpoUGJmZnM4cXk2?=
 =?utf-8?B?OXpsWDB1MEJXLzlvS2NhdHNSR2lyOVRNNERXamFqc2ppTUJ5V2wwY1lTSUNz?=
 =?utf-8?B?SlIzTkJ0M3ZpTTlVTy9KVUVXVXZTV1Z4NTJvbW1mbEdPOUtwREc4QjU0MUV2?=
 =?utf-8?B?a3MwNmR6WnIrRGJwWTUxaFBHUzhaYlQ0aGZoRTA3QVpEcHlPZzQzUjFXRmdu?=
 =?utf-8?B?cno4dVFKMlNVakppVEU2NXNZSXhlRXMzOTA1SGdNTmk4M1RPYUhCTHh4eHFu?=
 =?utf-8?B?eFdjMG1uS0xNaDhzQWk3WE9Fd0tuaXBtV1NZUi9RSmNJeWNuQXVaSjZuU0Jq?=
 =?utf-8?B?N1QrVTFWOFRzMFBXbCtodjRZUU8wVkE3emJSeFl1UjBRcHpZQ00wSThoZXlS?=
 =?utf-8?B?VlRDaFc2L0I1c2ZUc3crMThYRXZ0bmRPU0toaWlieUdPNi9FbnBDWkMyVHhm?=
 =?utf-8?B?akE9PQ==?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: q+RrEil3ThHDZtdGCSi1qPIKaAfLBvOWiceCuUnY0Xtm83GsB7MV8SiJxH8iPmworIkcE8guTugZg1pRwlDqBH2gPN11iWhvWvtPZWZzR4dI2i79DJD1FOT+LiiBJ6qZAqr57UTal4JUrBeGCzVlorcBqkYZoXFnVW/MKYJCGSe7uc++NQ6JQFHBc5OFYqiZSa1jdhjVjDFQv/zHMb3bMMR6b3270LGTCpol3dk1CXH1N4FcFgfjWdeG1VjaPuaiFmFJyIZYL6U3ZYPWirEr85mgtFJzxWeWNFagDWzJda4x7UvA0kaY6DRiYkwwdgCZOfxx9b/sAKQuTRhRx2eRLdfTfac5ycANn2f8sy2Z/mCk5qF/OG+scPg9S5foJHPsfVoRZt9YrdGK0yBCTTL+33SyDzsQHEAX3MAD8M61UvVQeN0ulYidZu9dXwpmpqjEeTNGGYkZterNoLtduMZAWkwpF5SOZDQW10j3X7aW4qkn9Zj0qcxDwUDXGXqC8VcTyXqDT1Ch+Moi9mq3k3u6wgUvkSPdbqdmyUJuKlpyo87OSmvcFv9apU16hvhpazGBnelZ/XSArfYrVEbkTiIhr6lYqfEQW6lpFhupkx2S3vE=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: aa53c062-52d7-45b5-6734-08dcddac6db7
X-MS-Exchange-CrossTenant-AuthSource: DS0PR10MB7224.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 25 Sep 2024 21:53:02.7819 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LVXOMpgWX6AuT9V1P6lSnFUlQoA7Ley/tuhg0rXoLJ35JOydoLYSy6g20ko0iRQ8FniDzqM25on3Ms3bpwLpGvioKNP2AHBHcOb5mcURI9g=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO6PR10MB5586
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.60.29
 definitions=2024-09-25_13,2024-09-25_02,2024-09-02_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 phishscore=0 suspectscore=0
 mlxlogscore=999 malwarescore=0 adultscore=0 bulkscore=0 mlxscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2408220000
 definitions=main-2409250151
X-Proofpoint-GUID: h8tu_bOqyo522BSqTzxoi3I8KVYw417a
X-Proofpoint-ORIG-GUID: h8tu_bOqyo522BSqTzxoi3I8KVYw417a
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=ross.philipson@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -15
X-Spam_score: -1.6
X-Spam_bar: -
X-Spam_report: (-1.6 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 URI_NOVOWEL=0.5 autolearn=ham autolearn_force=no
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

T24gOS8yNS8yNCAxMTo0NSBBTSwgZ2FicmllbC5iYXJyb3Mgd3JvdGU6Cj4gSGkuIFdpdGggbW9z
dCBldmVyeSBwcm9qZWN0IHVzaW5nIC5jb25mIG5vd2FkYXlzLCBpIGhhcHBlbmVkIHRvIHdhc3Rl
IAo+IHNvbWUgdGltZSB3aGVuIEkgaGFkIHRvIGluc3RhbGwgZ3J1YiB3aXRob3V0IG15IGF1dG9t
YXRpb24gc2NyaXB0cyAKPiB5ZXN0ZXJkYXkuIEkgdGhpbmsgdGhpcyB3b3VsZCBoZWxwIG5ldyB1
c2VycyBjb21pbmcgZnJvbSB0aGUgbmV3LWNvbmYgd29ybGQuCj4gCj4gLS0tIHV0aWwvZ3J1Yi1t
a2NvbmZpZy5pbiAKPiA8aHR0cHM6Ly91cmxkZWZlbnNlLmNvbS92My9fX2h0dHA6Ly9ncnViLW1r
Y29uZmlnLmluX187ISFBQ1dWNU45TTJSVjk5aFEhSjVJTzcwQlZaSGFTSGJDOGtvMlNXaUVzczUx
TDdCS2Y1alBZeHd3QmNWVDFvNHpTNWt6Rkk5SHpsOU9LVVF6bDd4bFNTdng1TlExdFFHNTRtN1Bh
MHQzLWVPSlYkPgo+ICsrKyB1dGlsL2dydWItbWtjb25maWcuaW4gCj4gPGh0dHBzOi8vdXJsZGVm
ZW5zZS5jb20vdjMvX19odHRwOi8vZ3J1Yi1ta2NvbmZpZy5pbl9fOyEhQUNXVjVOOU0yUlY5OWhR
IUo1SU83MEJWWkhhU0hiQzhrbzJTV2lFc3M1MUw3QktmNWpQWXh3d0JjVlQxbzR6UzVrekZJOUh6
bDlPS1VRemw3eGxTU3Z4NU5RMXRRRzU0bTdQYTB0My1lT0pWJD4KPiBAQCAtNTYsNiArNTYsNyBA
QCBleHBvcnQgVEVYVERPTUFJTkRJUj0iQGxvY2FsZWRpckAiCj4gIMKgdXNhZ2UgKCkgewo+ICDC
oCDCoCDCoGdldHRleHRfcHJpbnRmICJVc2FnZTogJXMgW09QVElPTl1cbiIgIiRzZWxmIgo+ICDC
oCDCoCDCoGdldHRleHQgIkdlbmVyYXRlIGEgZ3J1YiBjb25maWcgZmlsZSI7IGVjaG8KPiArIMKg
IMKgZ2V0dGV4dCAiVXN1YWxseSBleHBlY3RlZCBhcyAvYm9vdC9ncnViL2dydWIuY2ZnIjsgZWNo
bwoKT24gcmVjZW50IGluc3RhbGxhdGlvbnMgb2YgR1JVQjIgdGhlIGNvbmZpZyBmaWxlIGlzIHVz
dWFsbHkgZm91bmQgaW4gCi9ib290L2dydWIyIG9yIC9ib290L2VmaS9FRkkvPHZlbmRvcj4vCgpE
b2VzIHRoaXMgdG9vbCB1c3VhbGx5IGdlbmVyYXRlIGl0IGluIC9ib290L2dydWIgd2hlbiBydW4/
CgpUaGFua3MKUm9zcwoKPiAgwqAgwqAgwqBlY2hvCj4gIMKgIMKgIMKgcHJpbnRfb3B0aW9uX2hl
bHAgIi1vLCAtLW91dHB1dD0kKGdldHRleHQgRklMRSkiICIkKGdldHRleHQgCj4gIm91dHB1dCBn
ZW5lcmF0ZWQgY29uZmlnIHRvIEZJTEUgW2RlZmF1bHQ9c3Rkb3V0XSIpIgo+ICDCoCDCoCDCoHBy
aW50X29wdGlvbl9oZWxwICItaCwgLS1oZWxwIiAiJChnZXR0ZXh0ICJwcmludCB0aGlzIG1lc3Nh
Z2UgYW5kIAo+IGV4aXQiKSIKPiAKPiAKPiBjaGVlcnMsCj4gLS0gZ2FicmllbAo+IAo+IF9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCj4gR3J1Yi1kZXZlbCBt
YWlsaW5nIGxpc3QKPiBHcnViLWRldmVsQGdudS5vcmcKPiBodHRwczovL3VybGRlZmVuc2UuY29t
L3YzL19faHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbF9f
OyEhQUNXVjVOOU0yUlY5OWhRIUo1SU83MEJWWkhhU0hiQzhrbzJTV2lFc3M1MUw3QktmNWpQWXh3
d0JjVlQxbzR6UzVrekZJOUh6bDlPS1VRemw3eGxTU3Z4NU5RMXRRRzU0bTdQYTBpWDY3NlFnJAoK
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2
ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcv
bWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
