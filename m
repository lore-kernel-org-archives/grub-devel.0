Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6A324D10372
	for <grub-devel@archiver.kernel.org>; Wed, 26 Nov 2025 02:49:51 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vO5av-0003EA-9s; Tue, 25 Nov 2025 21:49:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1vO5af-0003B5-2M
 for grub-devel@gnu.org; Tue, 25 Nov 2025 21:49:13 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1vO5ac-0001rm-Ex
 for grub-devel@gnu.org; Tue, 25 Nov 2025 21:49:08 -0500
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 5AQ1vGpD1092317; Wed, 26 Nov 2025 02:48:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 corp-2025-04-25; bh=/rsxQ35/ZYve76khcplMfvwhWvzyScjV2/uqmRSkn4c=; b=
 jqHgqClsoMOk8QtfQwdERow59TwmOGP83QaYpqP7SkbzWW73w6nVRhiiQB3oJQoY
 aGNWJbcM8WJexgJ1G6LRwbWNG4xFld2ItJ3zpmX1nkkOBJ8j1TFewR0ufbNPP9aG
 qiigRBP9vKhP/amjM5j+arCS2/upWzjRowgk/Qt6WZ3K5nGjKmqEQL+xkdkucodj
 6ErykMeW+ipAoCPkj1luJI2uAExVvJyE+s1XpJZ611Q+fPW/W20ELY3IHrsOckpS
 5UsksG8Og0PUHKHCQADBmKa66LWZsX/AaG7POWI706CeFUfD7brOJd+1QhL7kvFW
 04yjfOXQOwduyAXNTdRDRQ==
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4ak7xd9y8s-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 26 Nov 2025 02:48:48 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 5AQ20HPa029816; Wed, 26 Nov 2025 02:48:47 GMT
Received: from ph8pr06cu001.outbound.protection.outlook.com
 (mail-westus3azon11012029.outbound.protection.outlook.com [40.107.209.29])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 4ak3mdwyj1-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 26 Nov 2025 02:48:47 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=y1/UHmskhcg1TeSxgw3EvKlnrwgfKmFcF2nKEPxcXwCzfVndZMKt4YeMxz8yFx2js8K5UYLUhAKT91+0AF+QGEAuXaSut7HR0k+pAFI3Mg1x1OEk5nhPdSv0768+1cP/RCetRfz+rz1NnmHkc38kBhNdAbjOQjgNfjfSBbbjyIx1tiDSkxXbb3dV4pU4ALuWKu3OcmT8lUWosWu9smQo5n2dcykCKRSWT4GOhpLb9CUsQSNp9B7fcadvkegQpBP/Y+V+DsW2cSyiWm5NRoIHnc07b7gRKC5G/bS0QPMytIKrToCsyPLFsLixNSqF+ZfKbh1UYKXvjOUpku7DnA33BA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/rsxQ35/ZYve76khcplMfvwhWvzyScjV2/uqmRSkn4c=;
 b=v8zB63Jl5ySO9KMhpowWtwMp3W6nxJ3IqnlYoTp5u2wrlUi8wiV7YLO5QgdxeP+BkxlSSCBWdfXd8gzOKbxR0ObZCY0/B4DdpTerJvi5e0+sJFq/ywQCOtdKkCxlSVORNKRywZoZXRpjT2yn1uflGm+FEMxA0rcuZKH4El7/GG5GQvA4BEQSmaFAnbDBA/Ia1hEPemYxjMqL5o/xxUX7uL4AvutJIRAYVhyHHrSzuFHS5a4RQ9GDqXO36bT0WbovmSHJbZsV07cxw6dim6hBhlzUr7unYx8sjyGUB+meS+uwNnTBxY3CU//sZRvb9ckakZk/hzVLuWbnBmZhF+eYvQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/rsxQ35/ZYve76khcplMfvwhWvzyScjV2/uqmRSkn4c=;
 b=CFc+N6xfyhmo4QFpZ3B+TcOE7doRumTskL3aFROKY1nIb5qqsG+vrp2jtZmfKs2o7NhU8MTOGHkOhW9mftBjxKac1d+MBCDqqWoYbI0KV67d7i0ZY2K3J6eIhb0QpB7F03l3S3M1SUPOjIh6hpHVECp0qs96eeVeDehBcIppyiE=
Received: from CH3PR10MB6834.namprd10.prod.outlook.com (2603:10b6:610:14a::11)
 by IA0PR10MB6889.namprd10.prod.outlook.com (2603:10b6:208:433::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9366.11; Wed, 26 Nov
 2025 02:48:45 +0000
Received: from CH3PR10MB6834.namprd10.prod.outlook.com
 ([fe80::197b:c026:f421:9672]) by CH3PR10MB6834.namprd10.prod.outlook.com
 ([fe80::197b:c026:f421:9672%7]) with mapi id 15.20.9343.016; Wed, 26 Nov 2025
 02:48:44 +0000
To: Radoslav Kolev <radoslav.kolev@suse.com>, Daniel Kiper
 <dkiper@net-space.pl>
Subject: Re: [PATCH v2 5/5] blsuki: error out if unexpected arguments are
 supplied
Thread-Topic: [PATCH v2 5/5] blsuki: error out if unexpected arguments are
 supplied
Thread-Index: AQHcXn8uX2erG2MqoEq5ogWKyj4Eeg==
Date: Wed, 26 Nov 2025 02:48:44 +0000
Message-ID: <CH3PR10MB683412193CEE8A9831FB1D60BCDEA@CH3PR10MB6834.namprd10.prod.outlook.com>
References: <20251124093947.4040532-1-radoslav.kolev@suse.com>
 <20251124093947.4040532-6-radoslav.kolev@suse.com>
 <20251124114906.of75fv5r33s4usz6@tomti.i.net-space.pl>
 <CAPZ8gQvqz6YmTf_Cb_1Ee5UcZOz4E3=VTVuKkEi95DxSxkO=jg@mail.gmail.com>
In-Reply-To: <CAPZ8gQvqz6YmTf_Cb_1Ee5UcZOz4E3=VTVuKkEi95DxSxkO=jg@mail.gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_3c76ce46-357f-46de-88d6-77b9bbb83c46_ActionId=ee632a51-5cdb-48e7-9035-e4122c9daa45;
 MSIP_Label_3c76ce46-357f-46de-88d6-77b9bbb83c46_ContentBits=0;
 MSIP_Label_3c76ce46-357f-46de-88d6-77b9bbb83c46_Enabled=true;
 MSIP_Label_3c76ce46-357f-46de-88d6-77b9bbb83c46_Method=Privileged;
 MSIP_Label_3c76ce46-357f-46de-88d6-77b9bbb83c46_Name=Public;
 MSIP_Label_3c76ce46-357f-46de-88d6-77b9bbb83c46_SetDate=2025-11-26T02:40:26Z;
 MSIP_Label_3c76ce46-357f-46de-88d6-77b9bbb83c46_SiteId=4e2c6054-71cb-48f1-bd6c-3a9705aca71b;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR10MB6834:EE_|IA0PR10MB6889:EE_
x-ms-office365-filtering-correlation-id: e80946b5-0378-4d45-5f50-08de2c9650eb
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|7416014|1800799024|376014|366016|38070700021; 
x-microsoft-antispam-message-info: =?utf-8?B?ekZLWkdxMkllcXVnbXN4dU5vYlZjNVVRT1liKzlTZm4rSDEzbEtCT013Z1Ji?=
 =?utf-8?B?S1RoVjh0MzV3K3k0TmVzeHVhd01hUUdhaTFsUGZ2M1FEWGRON0FJL2ZEMG5r?=
 =?utf-8?B?cG5KQVQzQkNsd0U4ZlIrc1JTaWFXaDZaaTcrZnpDZkZCTmZObVVwWWVnazRi?=
 =?utf-8?B?ckl1MStvczNuU1RTWFZuTUlKVjlVOWVhb05ybEc2WjJwV1NzRjQ5Mm5EdW9R?=
 =?utf-8?B?cVE2aVpUVDE1bDZ2eW9uUVVvdW44cUZIVlgyL0tncDN0RXpWR3dtK0NxR2ov?=
 =?utf-8?B?M3ZJcTVNd1VyRlluQlIrYUl4L3VZS2hUd1h0NVJXTS9FTkd0UU1zYXk2elho?=
 =?utf-8?B?TUlNNFh0Yk1VQW1Na3UvdkR0a1NSRkRpTjdtQ1p4dFRpY1BNT2QzWE4rZ1Aw?=
 =?utf-8?B?TFk5SWMwcks1cmVXVFptWXE5eXY5SHJ5VHF6eG1wUWYwQlZWay9zUnVhYmo0?=
 =?utf-8?B?MS90WGIxVmhFRUl2WWlPK0VuaERDOS9vREhFMVFmek4xa3VCeFpQMDBwMkMy?=
 =?utf-8?B?SHFVZFZjcDUvd2N6UGR6T1hzeHUwZEMvbW1JQWxFdy8zaGE1eFo5Q1lJRkdq?=
 =?utf-8?B?azBHMFoyaldTSnZSazZkb1NkWU8rT0RnSEZZQzJDbDc5TkV5b0pLQ3JSMGtp?=
 =?utf-8?B?QkM0S2J5VXR0ak4yUmE3ZzVKS05uTnpUc3RiSUpRMnpBazNZQWxkeWtLdTdw?=
 =?utf-8?B?bDhIdTA5WTFkUytsa1AxY0YwQzVzdnN0YjhUVHNuNHBua3FqY1UxSkdvL09S?=
 =?utf-8?B?eUVSbGZlYW9aM2pmM0lCbXRNeWpRdzI4YjNkUUViRHgxYlhHWWx0eHRma2pR?=
 =?utf-8?B?YkVyYmNCRDhnaEhqNTZ6U1o1TUR0bTN1U2FFT3YrWDJUdDI5TDArZ2J0RHRj?=
 =?utf-8?B?T1RBRWlMWlRodjlrc09Dc2pRL1ZWZGpVUmZQSGpuWXE0VjdKSmNUbno4Vito?=
 =?utf-8?B?dkw5T1NGOSt0MVVJc1ZRc053MjlFdk5jNFdJUnFJVnVyVHcwZ3dNM2ZqUDlL?=
 =?utf-8?B?bGh3MmRWaVc3UUhvYUJwMm5md1RXTmVSSmVWWUdUNEE5c3VaTDd0RWp5REhh?=
 =?utf-8?B?YjdHLzdHMi9NQTdVM2xkYWp1Y3EwZTl6VFp5S2NYb09jSjJDWXZydlFoYlNx?=
 =?utf-8?B?Rlp6NS9Zci93QzRaeFFjUUI1UlltQXg4QUxCc0FIUXlpbHRVV21JRDNLWXlR?=
 =?utf-8?B?N3VySmdoMTB3aU0rVU9RVU93TUovYU1TQ0FYT0M0MmROUmdWZEdKOGpUTHdJ?=
 =?utf-8?B?T3BZekN2Y2JLNXJITTJUcEFPSjVzclFjcXZvYXhPZzZjN2IrOXlLcTZkUzFt?=
 =?utf-8?B?RndOTENiZWsrOENBdEd0OFd5WHFOcTI1bTFldS9VNmpiWmVBNDBmWUJ1QkdN?=
 =?utf-8?B?K3c5RU1rTVFHRnkwUFZ1OGdBR1VLSnJYMEI2dE5IeFRSMXR6RlNzUGl0eVdw?=
 =?utf-8?B?T2ZFeURocE5HckZEaEhuUjdIWG1JWXZGR2V3RnVwbnhBclE1NUpmeEJqU2VX?=
 =?utf-8?B?Ti9lenR5bjdpeHpHa1RNMFUwQWZGMi9xQ3ZtekV3TEI0YXNSMHZRYnpRSUJB?=
 =?utf-8?B?MWhzbU9hTVF2RmFpWkR5VzhxNHBGbWhtcHIxVlRNdjNrdTBsc21BYThUaTZy?=
 =?utf-8?B?R1hVSXJmR0MvUUMrRys5UnZEUU9TU2g5YklSRElQd1FXbHhmZ1ZCLzdRZUNi?=
 =?utf-8?B?aTFXdVNlVVYvVGdsTXcvNExrOXM4NmNNZnNxS29WZGVZZGQrbk05VUhuV0ZZ?=
 =?utf-8?B?Mm1tNmgxRUhJMEVxTGF2MlRhSUIvL3lHN0tBK1Z2WVg5ZGRIQjdzWkNqc2ZX?=
 =?utf-8?B?SkYvS2lUdHFwVFgrR3NOdTFyWTRYMnhoQ0VQdEUrdmxZMm5ZaGtvZ2ErK0pX?=
 =?utf-8?B?ZXg2ci9ncTZIQ0lzdStXVU1YNHJUdWIxQ3A0azZ0TnMvajdpUDd1N2tsR0Fo?=
 =?utf-8?B?SU9UNFZrcnE4T3pqYmg3WmhSamh1b3RQcVhjczlEakUyajhlTjdFdjk3VmNK?=
 =?utf-8?B?Y3M3Tm9iOXVYbEQ5ZjBPUHA3SGJYMkVNcW9VeDYrRWtHZS83eFYrVEh6eExk?=
 =?utf-8?Q?afBKYa?=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH3PR10MB6834.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(1800799024)(376014)(366016)(38070700021); DIR:OUT;
 SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?VXRKNG9MQVUvOTk5b0lBTjNULzRjWTRkODRjTTBGRGRRbnorTGF3VlE5WVo5?=
 =?utf-8?B?SEtzQ2RLU3JmYTBDSzF4Z0YrS2UzKzNEMTJ0K2M5ejVBbFBwenFrM1BmY1dm?=
 =?utf-8?B?N3EyUnNOUC9EK3NUU1hVdENiWDRkaWdFM0J4aDZBdS9GeVM4d2VqUG9tOE10?=
 =?utf-8?B?aTVZbUpOekJyQnViRy9WSWp4cVJVQ1VkbmZER2hKbDVDNTErbUNmZDdQZjhn?=
 =?utf-8?B?YWZwbjkyZi9GbjY5NGpBWGkwRjh3YTVZM2s0dmFqZDJEcDF5OUJlZENiT1Zj?=
 =?utf-8?B?emxZZ2hPQmpaRjE1RGNmS0E4d1JqaEJXTFE4VEtPclY1Ty9qRVpCNm8zdE9a?=
 =?utf-8?B?Z3BpaW5QZFlZQzRFZ2grQVdjNk1nN3EvRmlLQ2hEU0VYYjFWRmgzWEVpUmlY?=
 =?utf-8?B?aGs0SnpXZVh4L2t4TTA1RngvQXV1VzlRN2YxTmFOVWwycklyT1hKekVmS2Jm?=
 =?utf-8?B?T1c4anh0d2c4anVpaFV6ZlRuR1BHWk9sMjhteXZpZStRaDhZS05rb3pHTnpk?=
 =?utf-8?B?VFZ2WXgyTVgxZkRqajZWdEN6R3RndWlkaU94VnRpcyt5S3pXT0ZUTjFhclp0?=
 =?utf-8?B?MkgvNGtEL2JpSzFaVk5oekg2RVhNT1ZSMDVyTHdUZFd0Q2lYRU5pZ1NGUzIy?=
 =?utf-8?B?OUVIMUdwR0tQR1p6M21GY2pBOTFOVEJTL2dRZzR6azRhMXFBNlRqREY1YUZp?=
 =?utf-8?B?ZFVjcndhTUNxVmtYallJbllzYXdIMitvS0RxVXBCWW5OOXZtZ05KYVNFNXFr?=
 =?utf-8?B?WFpKdWgyQ2tZQSt6K1NSWEIzUlIySlgxdkF3TkJjWVhNdDZhTnYxQkNyTllo?=
 =?utf-8?B?UWVnYXRwZ1FGdWxydkFmN0Q1TnhKeXUyMTBFcjVwRFhJZTJaTnRzbzhaNTNt?=
 =?utf-8?B?V25pSFQ4TGwzWVhkQjQ4aGtpampnVkRlL2lnb2M0cFgwYkZFRVVXek5MQWVY?=
 =?utf-8?B?MXVqWk50NEZVNHNzdEFXUHhmUkFVRFNzdlU1dlF5eE5LejZPUFlud011NGdG?=
 =?utf-8?B?VDlyWkd3WnE5TG9nOGRyQzJod2h4UTgxaXBEM3loUjl1V21uNWNSS0xuaWZK?=
 =?utf-8?B?b1hmZFR1UERWdDJnQTJQRWRjbWJQOE1oVW15cjAzZlJzaXNHekJTcVMwWkFk?=
 =?utf-8?B?MEpvdmZBb1lvVE5ZaXNET2d3MzBKZmRLM1J4MHJLTXVkRXFMSU9Mc2NQYyta?=
 =?utf-8?B?dG9KYTliaTdsMmhCTlVubUoxQWE3YjUremhGV3JDOCtFdCttTXVBK05HeHIw?=
 =?utf-8?B?aUcxVU42OEM3TkluMHhtdUZsUXFScFlQNVdyZkdmdUlWaHVSNjgwcTRCcTRE?=
 =?utf-8?B?dXA3VzQ5a3ZvK3FxWVhDNWtvRFhiQkZUMG9KVnNZcE4wamdyVWpUdlBPVXJG?=
 =?utf-8?B?TEs1U083T3VNejdJS0o0eGlFbmxvMW9iYm5pbWFjY0FFOTJIek02a1NENitz?=
 =?utf-8?B?Z3NPemlRN2Z3dW5kUVVwY3ZNc1hNbGJKTmpBWWJKRmN1WlBEOGYzQnpuTmFh?=
 =?utf-8?B?WDJjOCtNbnBvRmZTd3ZIV1BjOS9HMUwrZUg1UzZhUHRsR3pSbjNIem5URGRn?=
 =?utf-8?B?a1hmRTBKZTZlUFZrV2l4UzU4T2ZlR1B1VzFhbnZrM2srN1NObjNZb1BpemZU?=
 =?utf-8?B?ZFU0RU5qRjhZeXRXcFN3ZFJWSGVYbzdiR3AzcEU1amRZLy9RQ0hqNUd5S0Q2?=
 =?utf-8?B?dk9pRjYwNkxObEFVQy9xS3liOForQmcwNGFvRFpLTXhFWUVRMklrb01aT1p3?=
 =?utf-8?B?OVJuTHl5aDV5azRBSDNIbWQwNDVpbittbjYyQU9iU0V3emczcEpJWWI5dXFv?=
 =?utf-8?B?cGFKV29VU1pzMlRkQys2K1d3R0ZvRjlZYllFVE1qUEdSZzlKUURoUTNQbldt?=
 =?utf-8?B?eXFCbGlKMTVTVnZ5L1R4QjQ4Rkx3UGhtd3J5MWhWVTQ1VGxYYjFWSDNURWlJ?=
 =?utf-8?B?OXJWY29lZSs4cngrclhBcStSQ1gzQk5YNDJMN0ZFemIzUTUzS1Ryd1VvL2tY?=
 =?utf-8?B?b2QyNC91MklYVURDc1pCUVYvbHFtbEFaQ0JvVnVVbWxZOFZJUlJOWERJenQ5?=
 =?utf-8?B?TGVXQ3hRS0J1b0l1bVY1cWNFWitsWkUrTUVQZ00wUTIxY1BJV1R0cUdBVkdx?=
 =?utf-8?Q?xeS1WMMwwYL9tgGuKKoOO7JZg?=
MIME-Version: 1.0
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: TyDcgkuJYxtuIqt+ZQn9SNHDVIDH7CkROyViLsNJuPfBdJ9DnuLbSPWGwtWumYH2Ed3eLKKEasK71fbML7rDBJAuDEddmpKuCxaMP5CiJDb8viQYRSbyIoRUS8fTxP49WWrNtTRuexj9ALuaNKAqfGKU0ICiv++11Ikz9Pc/mhjHnl1wkun6grGTQ/jDCioGQcvvFu21d0nHQ68dYlryHIbvqZHvdESTpd1eaASRrLkvLy347sPb4A8zHzc6WeXYmKI+DCpic8g+B42YBDKfH40/3BCDDQIYmhKXH/+RZu+27L8Dw8EHN58Vtp2+Rn6M8YJs5EvC7uKiAiZ/CEVy572qcY0DyfMCS4RIiZGfxMPHS5vwzEeaG/w3H6AbRxIxHkpmDCPRLfk+Fh1ogU82177V/6l8gLfH29f7yxSPMm7ewg0n1EorYWvvmt0ZESV6YzhafHIEjcpV7iZR57Or51TFmjl01k/nqlahLcYPA7ht4c5pA0bwz6GGlDGI/Fl3UGEJBUKOjCyzNIjLni9pbCp4rIE33eq7eV/JDjAsyVMyJWcGtONHzgRKIp7RpKDM5dhJqIVTOZ82vc3caJmRryn06/9xpc6HK5hkDvuU02k=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR10MB6834.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e80946b5-0378-4d45-5f50-08de2c9650eb
X-MS-Exchange-CrossTenant-originalarrivaltime: 26 Nov 2025 02:48:44.7406 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ZsK0/MJ/wkiPAQDStmxiPYaffpiAhZPuNvkUI87bggzEnBZreb/Qwyr6VSmirN2b7mK+8d+OJsi7SJI6kXhrNg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR10MB6889
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-11-25_02,2025-11-25_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 adultscore=0
 suspectscore=0 mlxlogscore=999 malwarescore=0 mlxscore=0 bulkscore=0
 spamscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2510240000 definitions=main-2511260021
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMTI2MDAyMSBTYWx0ZWRfX14YRNGKjBgjs
 0vwI+jB9TS6BkauN4aiYj+bWko7TMNxF2NRPlWJS/sk1DEnBYiu3/OMehU6UGzQdWSaWD4Gpo14
 0eARzH7r30ttnPREZsfOOcEOfnBAqFff8HKm0FouMxVvMt9nOiRIPG6zCKIdknVp+e3pZ4sArRc
 voBlyG2s0cSfnGCOjzj+gI996FUHMODzPNBiEdUxcxb2H89YIVZOOuC4hnY5fPcDyeGn5/NATtE
 sjC+LqOiLsv24CaCaNHH6RfmnVSNIQFz78gtOiT585kqH+U54lZ591pZePAvZybnZTF5BvxUtA6
 +9R9uQI/77A8k9/Yu/VuPROBnwwDHBwso22lewrpNcz4t7/x9mndrrvIZ885x8dlnmNbEnxc4Ec
 cKJpGu24g9qcpRIlSPuWPTIOhwkcXMAekkxm2oBT8fvNiYG/rsE=
X-Proofpoint-ORIG-GUID: NZTmOzL831ZC0C4R8dm5ViVNB9yuGndB
X-Proofpoint-GUID: NZTmOzL831ZC0C4R8dm5ViVNB9yuGndB
X-Authority-Analysis: v=2.4 cv=K88v3iWI c=1 sm=1 tr=0 ts=69266a90 b=1 cx=c_pps
 a=qoll8+KPOyaMroiJ2sR5sw==:117
 a=qoll8+KPOyaMroiJ2sR5sw==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=6UeiqGixMTsA:10 a=GoEa3M9JfhUA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iox4zFpeAAAA:8 a=2JoVWPFhCCXGpbMtEh8A:9
 a=QEXdDO2ut3YA:10 a=WzC6qhA0u3u7Ye7llzcV:22 cc=ntf awl=host:12099
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=alec.r.brown@oracle.com; helo=mx0b-00069f02.pphosted.com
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
From: Alec Brown via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Alec Brown <alec.r.brown@oracle.com>,
 "grub-devel@gnu.org" <grub-devel@gnu.org>,
 "pjones@redhat.com" <pjones@redhat.com>, "93sam@debian.org" <93sam@debian.org>,
 "mlewando@redhat.com" <mlewando@redhat.com>,
 "lsandova@redhat.com" <lsandova@redhat.com>,
 "bluca@debian.org" <bluca@debian.org>,
 "mate.kukri@canonical.com" <mate.kukri@canonical.com>,
 "julian.klode@canonical.com" <julian.klode@canonical.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gTW9uLCBOb3YgMjQsIDIwMjUgYXQgODoxNCBBTSwgUmFkb3NsYXYgS29sZXYgPHJhZG9zbGF2
LmtvbGV2QHN1c2UuY29tPiB3cm90ZToNCj4gT24gTW9uLCBOb3YgMjQsIDIwMjUgYXQgMTo0OeKA
r1BNIERhbmllbCBLaXBlciA8ZGtpcGVyQG5ldC1zcGFjZS5wbD4gd3JvdGU6DQo+ID4gSSBhbSBu
b3QgY29udmluY2VkIHdlIGhhdmUgdG8gaGF2ZSB0aGlzLiBJIHdhbnQgdG8gaGVhciBvdGhlciBm
b2xrcw0KPiA+IG9waW5pb24gaGVyZS4gSWYgeW91IGNvbnZpbmNlIG1lIHRvIGhhdmUgdGhpcyBi
ZWhhdmlvciBmb3IgdGhlc2UNCj4gPiBjb21tYW5kcyBJIHRoaW5rIHRoaXMgZXhjZXB0aW9uIGhh
dmUgdG8gYmUgZG9jdW1lbnRlZCBpbiB0aGUgR1JVQg0KPiA+IGRvY3VtZW50YXRpb24uDQo+IA0K
PiBJIGhhdmUgZm91bmQgbXlzZWxmIHNvbWV0aW1lcyBmb3JnZXR0aW5nIHRvIGFkZCB0aGUgLXAs
IHNvIGZvciBleGFtcGxlIGhhdmluZw0KPiBzb21ldGhpbmcgbGlrZSAiYmxzY2ZnIChoZDAsZ3B0
MikvLi4uIiBpbnN0ZWFkIG9mICJibHNjZmcgLXAgKGhkMCxncHQyKS8uLi4iIGFuZA0KPiB0YWtp
bmcgbWUgYSB3aGlsZSB0byBmaWd1cmUgb3V0IHdoeSB0aGluZ3MgZGlkbid0IHdvcmsgYXMgSSBl
eHBlY3RlZCB0aGVtIHRvLg0KPiANCj4gQ29pbmNpZGVudGFsbHksIHRoaXMgd2FzIHRoZSB3YXkg
YSBwYXRoIHdhcyBzdXBwb3NlZCB0byBiZSBwYXNzZWQgdG8gdGhlDQo+IGltcGxlbWVudGF0aW9u
IG9mIHRoZSBzYW1lIGNvbW1hbmQgaW4gdGhlIGVhcmxpZXIgdmVyc2lvbnMgb2YgdGhlc2UgcGF0
Y2hlcy4NCj4gTXkgbG9naWMgd2FzIHRoYXQgaXQncyBiZXR0ZXIgdG8gZXJyb3Igb3V0IGV4cGxp
Y2l0bHkgd2hlbiBhbg0KPiB1bnN1cHBvcnRlZCBhcmd1bWVudA0KPiBpcyBwYXNzZWQgaW5zdGVh
ZCBvZiBqdXN0IGlnbm9yaW5nIGl0IHNpbGVudGx5LCBidXQgbGV0J3Mgc2VlIHdoYXQgb3RoZXJz
IHRoaW5rLg0KPiANCj4gVGhhbmsgeW91IGZvciB0aGUgcXVpY2sgcmVzcG9uc2UgYW5kIEknbGwg
cHJlcGFyZSBhIG5ldyByZXZpc2lvbiB3aGVuDQo+IGEgZGVjaXNpb24gaXMNCj4gbWFkZSB0byBr
ZWVwIHRoaXMgZnVuY3Rpb25hbGl0eSBvciBub3QuDQo+IA0KPiBCZXN0IHJlZ2FyZHMsDQo+IFJh
ZG9zbGF2DQoNCkknbSBub3Qgb3Bwb3NlZCB0byBlcnJvcmluZyBvdXQgd2hlbiByZWNlaXZpbmcg
YW4gYXJndW1lbnQgd2l0aG91dCBhbiBvcHRpb24NCnByaW9yLCBidXQgaWYgaXQgaXMgcHJlZmVy
cmVkIHRvIG1haW50YWluIHRoZSBjdXJyZW50IGJlaGF2aW9yLCB3ZSBjb3VsZCBwcmludA0KYSBk
ZWJ1ZyBtZXNzYWdlIGluc3RlYWQgb2YgYW4gZXJyb3IgdG8gaW5kaWNhdGUgdGhlIGNvbW1hbmQg
ZG9lc24ndCB0YWtlDQpzdGFuZGFsb25lIGFyZ3VtZW50cy4gVGhhdCB3YXkgaXQgd29uJ3QgYmUg
c2lsZW50bHkgaWdub3JlZCBpZiBzb21lb25lIGVsc2UNCnJ1bnMgaW50byB0aGUgc2FtZSBpc3N1
ZS4NCg0KQWxlYyBCcm93bg0KX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBz
Oi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
