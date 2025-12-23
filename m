Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 907BEE6FE2F
	for <grub-devel@archiver.kernel.org>; Tue, 23 Dec 2025 21:21:24 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vY9oN-0005VO-JG; Tue, 23 Dec 2025 16:20:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1vY9nx-0005Rd-Jq
 for grub-devel@gnu.org; Tue, 23 Dec 2025 16:20:35 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1vY9nr-0007Fm-Cu
 for grub-devel@gnu.org; Tue, 23 Dec 2025 16:20:27 -0500
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 5BNJGsPV1152934; Tue, 23 Dec 2025 21:20:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 corp-2025-04-25; bh=Dq+Un/5eHQ6ZIGwiGsK2YQCzWYV00pH+mJ0zrmmFCw0=; b=
 FRqcZ3+yqcihh8AOCDPaq7eMvu0euFqKufgHjMS5/PeTbJHUb6aK82fOWtdx1MIg
 qVvoIJRtfXNcTxJGUUO5/1rOIlXR+1NUMjU/Sole1r0jmNxZKGsAGbC7iISCnSL7
 UMUSxZweGSY5g0ZdlT/Dv2TPjUO1B4FJG1fI/+AuJJrZef7MSob35DtABHErVMPX
 ioVzEmU9bK9IQUkpkz4V5bBz6HuFpdusNdGq7J5RWBdI3jWWRq7pilq+o3MViZgu
 XrP4AqmrJFakmi7rPeLZFHu8F+idX7JP/91+Mz3vJP4v/efphkttl9EwoN0WQGOa
 LOQRJsfrpolnw1jyTLqM6Q==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4b813g84xh-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 23 Dec 2025 21:20:08 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 5BNL4Kgk039962; Tue, 23 Dec 2025 21:20:07 GMT
Received: from bl2pr02cu003.outbound.protection.outlook.com
 (mail-eastusazon11011030.outbound.protection.outlook.com [52.101.52.30])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 4b5j88uaab-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 23 Dec 2025 21:20:07 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rcnII0CLTbzEULjO1pZzoolD47hAc0suUk1L+F5UV0kqzX6c+4yA3xYhLSAITWJMIySDBJssmUF1koMdnjA9aFGq9CNydzKDCaCefuNhldkUj6QkFlKBkoB5hxMCGut/k58sEeazRkt+LIhIukqUavJejIUNQk6ZiVgQ7HH8RQFcJP3kfQphMjlbdwaRNjXzRpY2p9JkfMym0BG7kFqZ4sZXQInAhuPvUkVttxUvE4TasiPsDOdfXfDq7y8mlihZVc2N1E/qBzOz4mI4TSlvDgqn7muTcSxyIQIsTamTXL9M7o4iJ5CWWfXldpuux8Xf9k4jU8KvcL5X9bFiLSNw2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Dq+Un/5eHQ6ZIGwiGsK2YQCzWYV00pH+mJ0zrmmFCw0=;
 b=GNn+mw0ejENEdU0L0H/7cxKvGU1PvWyhen1c2FxWaUJIhfrGSamlAA/Ibit0oBeoNJCSNETigIRNtTO3svWxI/HQwLnQGw6TQ1fcLDCz8l+7727qtiT6FbfGI5kG326EsepJK8DPrTFrswj/rsOSjGgRSNfylqxID5z5Gv7vrTBrRNgrOPCNMowkvykNW1hLtx/rgqgOIovJHd68oi038bEtOauhKSGDy9VpKCphx/W0ugfTVPpQUgqVh0IoQ0lTywjq/jAwkRkk2LqQvdNR23+RvKHPgXDV67cGCuBVJY99vpfaYFMqH6zvS8nSNJ25LENpus0jkg+Tfntr2ue2Ew==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Dq+Un/5eHQ6ZIGwiGsK2YQCzWYV00pH+mJ0zrmmFCw0=;
 b=LpX9IuhseiPxeIY9yPsrZMtmtDEnfSLdXnLnOJUi5jVgj7MOLh2r6GM4jKqNwOIpQvG8747IybznBYrxttKyPWGJr1m9U2a6gw6Wk9U7btO1MDaqUkydWlE83WiK6Q5gC2c7Qm7aKMjc1TZYQbRSxPvofesdOqKS2Dru1DOn3zE=
Received: from CH3PR10MB6834.namprd10.prod.outlook.com (2603:10b6:610:14a::11)
 by DS7PR10MB5973.namprd10.prod.outlook.com (2603:10b6:8:9f::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9434.11; Tue, 23 Dec
 2025 21:20:03 +0000
Received: from CH3PR10MB6834.namprd10.prod.outlook.com
 ([fe80::3662:1375:aa64:67ef]) by CH3PR10MB6834.namprd10.prod.outlook.com
 ([fe80::3662:1375:aa64:67ef%6]) with mapi id 15.20.9434.009; Tue, 23 Dec 2025
 21:20:03 +0000
To: Daniel Kiper <daniel.kiper@oracle.com>, "grub-devel@gnu.org"
 <grub-devel@gnu.org>
Subject: Re: [PATCH] kern/efi/sb: Enable loading
 GRUB_FILE_TYPE_CRYPTODISK_ENCRYPTION_KEY and
 GRUB_FILE_TYPE_CRYPTODISK_DETACHED_HEADER
Thread-Topic: [PATCH] kern/efi/sb: Enable loading
 GRUB_FILE_TYPE_CRYPTODISK_ENCRYPTION_KEY and
 GRUB_FILE_TYPE_CRYPTODISK_DETACHED_HEADER
Thread-Index: AQHccytLuS7siw3oakqwnthdissjL7UvvGkg
Date: Tue, 23 Dec 2025 21:20:03 +0000
Message-ID: <CH3PR10MB6834B0ED7236342F32259EABBCB5A@CH3PR10MB6834.namprd10.prod.outlook.com>
References: <20251222101105.13362-1-daniel.kiper@oracle.com>
In-Reply-To: <20251222101105.13362-1-daniel.kiper@oracle.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: 
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR10MB6834:EE_|DS7PR10MB5973:EE_
x-ms-office365-filtering-correlation-id: d0470db8-a41e-4f28-f0d0-08de426909a5
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0; ARA:13230040|366016|376014|1800799024|38070700021;
x-microsoft-antispam-message-info: =?utf-8?B?SEZPOTBOa1g2WE1rdVg3S3RZNEhCc2hFNmt4OUVocFROYUQ2a3E0bmV3d2V6?=
 =?utf-8?B?elIxbWp0bHhSNXFONXFoOFhoQ1YzYlpYZVNmY3BqcTZkZ2U4MlR2TnhJK0ZT?=
 =?utf-8?B?ZkJTdEJJM211OWlwbVpFVDdUaW4xb0lBNjdPems4S2dSN25saGhxTGUyM2Nv?=
 =?utf-8?B?RFJnQ2hUSVdHWWR2bHN4M3RIL2hNWjk1RHhtb2JpUFV1aGRNc2NzTlFZaUg0?=
 =?utf-8?B?bEtPLzZpMGhuL2FOaVgyNkNaemhxNVp5eFA0dUpLZUxIV1BPbmxzYi81VGwr?=
 =?utf-8?B?Y2dZVE9sUnFyUUJYNFdFOWxBWjJKcmdXd01SNVJkelJNOWxNUG0zSXBDSmlG?=
 =?utf-8?B?ZGk0Zis4eldXbEhBVWJNUWhPUjlIVk8xZHJEWDFJYjQxNzdLOWpRWjRYTVFC?=
 =?utf-8?B?WFBNcEVVVGNDejkwTXF0VXE3OHZpQTVOeG80Y2JmclZFSWtXTlBPRzFOVW9l?=
 =?utf-8?B?RFFjdVdYbW52eC9zRWtkcnpQN3ZwTnVhTHFtUG9BT2RyeVlwZzB4Z1krSzZF?=
 =?utf-8?B?bjU0YVllRlhqeU5zTFordFlzZ2s1U3lKeFJQR3ZuWjhGMnEyb2dsQWpBeFNy?=
 =?utf-8?B?QXV6dUlGNFo1NVN4ak5hVzJMM1B1cVdoaTVicTM5Vkt2dFozUzk5dUFjY0xa?=
 =?utf-8?B?N3BXb05PZDlxUmhBRWRlSWV3Z3JTdis1MVNxSHY4clBIK25CRWFTUy94Zll3?=
 =?utf-8?B?Rmdpa0VxRlJMQUhLUGZCamxlbzBJQ2p0bnJyajFPdWF0RFYvN1ZseWFlclZF?=
 =?utf-8?B?N1RqMGV4b29vd1JwYlkvN1d2dy9GeUZRZVY3cHFkVXNYcjNtT0RUMDd1QTFF?=
 =?utf-8?B?RS9XSCt0QUZRanp6NTlxb01mWmI0ZmY2MkxLVk1hc21oZWVZbUFKcFc4STVR?=
 =?utf-8?B?TUgrOVlaMlBJNU9jL0R6RnB0dk5hclZkYjJjWmdBZWlxY1VNNG0wK1VUNStE?=
 =?utf-8?B?bkhGZ00xWjJaS3lRVkcvdk5EeGxVUHptSGdJSGxyRVg0T05Mdkl2Uk5nQm5q?=
 =?utf-8?B?Y2IxTC9ON0l5dktMUS94SDJOekxKZE1HQXB6dFh5VDlDVmxpNzFadmVBamtJ?=
 =?utf-8?B?MzBadDJCUGdGZ3dDM1p6NzhqMk5tb09vN2s2Y3NmdG1hUkk3K0FqTURsQ3BM?=
 =?utf-8?B?UGttRnhCa2NHNTZHNmZvVytHYmsvNjNsRzY5UUlNeEM4UUkray9LWTJsUGc1?=
 =?utf-8?B?cUhDNk1iSkI0Nk9DS2VkZUVwcHIra3J5ZmxicENLOU53UzUvamdPK2hNb0dW?=
 =?utf-8?B?b2QzbjhHdmNsS2xpQjZ5OWdveENlVVV2ZTJIbEN0aXlZeis3NTB2VHVQYm4z?=
 =?utf-8?B?eTNtWGpuT1hrZ1hiaGpIdjFQeWgyemd5YTdqbjJaeG9ORFU2Yy9Oc25yTjR1?=
 =?utf-8?B?YzU1ZnpBMTM5V1o2Q09RelkwNHhpa1hiNXd6OUZZcHZad21vcWNIQWltK1Ju?=
 =?utf-8?B?UzFnUXFZZlRJdi9JZVNqY1pzNVJhVjR3KzBNVGxRYUNUejlIUTljdkJtL3Jt?=
 =?utf-8?B?QmR1UDVPYVVGa2dKN2ZKZVpDMVdMVm5ZRzd1MlZURWJGUGNjZCt4OCs3alpr?=
 =?utf-8?B?U21YU2UzTkhvL3hjN3B5Z0xsSTFONUd6SDl3anU0UlNxYTVJU2l0azM1Nm9C?=
 =?utf-8?B?KzF5aGNmNmJOUURGc2VIV2cxb3I2UUJlYmg4LzBuZStaNjV4NzJwN3I2b0F0?=
 =?utf-8?B?aXQyVFlmSjhuUEF2c2oyVXhsa21GQURaTlVrUWdEUEhrdmZBTGFseUh3ajA1?=
 =?utf-8?B?TTNXU2ljeGpVbXFzaUI3MjN5QjNTTDVjOThtbC8xTHp4UVpRS3ZOU0pwVXpw?=
 =?utf-8?B?QjAwY3g0SGROVWtUVjdLbkhQYzhCV0pWbFZuS1lDZGcwVWJHWkRpQlJzMkpt?=
 =?utf-8?B?RnNRb2FhRWEvL1pnM0V4eXE4dUozTkFYQTNqcllYK1o5RllueDVpMnc2YUYz?=
 =?utf-8?B?UHVFN0Q2aVFXWHpOQi9tQmt4WXp4dlExSVFnUFRxRVlXaGFSMCs1bnExVWlq?=
 =?utf-8?B?SmNSaUdSZ2JKMGtMQzM5ODg4NDg4WkcvVXJOVU03aVFYcVBrYkoza2dOYng4?=
 =?utf-8?Q?6WXH3k?=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH3PR10MB6834.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024)(38070700021); DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?amtvVWtDZVNmKzU3Y3o4TG90Z203dEZLN2pnNEw0S0tSQ1YxMnpCZEVwZklM?=
 =?utf-8?B?Umo1ancxdmhNdDk4OWd2QW01UGFHbVgzQUtIVm1pR3UxL3FFK0oyVWhhWjg5?=
 =?utf-8?B?cE9PZ1J2T2VteVBCRFZEYVd4azVaaWs1eDhJYVVQdThHODFpY1hDejZFWEFi?=
 =?utf-8?B?MklHNlU4RHBpNmJTOTRTWWxlbTM1L2gzUHIyZVllaUIzWERKTElhdU1pVGlj?=
 =?utf-8?B?RFB4ZW9RWG1VUXBUZjZseU5pSndGRnlEOW9rV1BZZU1uYTdDL2kyem5PdUhp?=
 =?utf-8?B?eVo3ZlB1SFNhSjh3dWFYdTN0VnQ0NnczaEdOcU4wMjdLc09UVTdJZzZocVQ4?=
 =?utf-8?B?NXpCOU9EbzhucEtZTGxOLzhNaDNUeDVvUTJQZ2plQTUvNkkvNEw3bGhQWlVj?=
 =?utf-8?B?eUwvRGFHRWRYYWNDdm1kMEdWa0VDeitzTi9yOWpMejlab05ERGFQa2g3cFY3?=
 =?utf-8?B?d3dSRGpnNDdlZmJzQTEyNk9BNFdDcS9pM0pVZlVCZngzT0tnUjgzK1ZETTJi?=
 =?utf-8?B?cUh4NGJ4SzN3RDlFRzd3dUtPK0pYZnhoWWhZYm13Zzkxay9qcnN4ejZCZHkv?=
 =?utf-8?B?MTQ2Y3BQUTMrT2ZBSjlTdnVWZnhmanFza2FVeU5KazhFeXpmNGNDdUg0cVkv?=
 =?utf-8?B?RklEb0E5QXRoZkRWS1pCQVJhWENDWWp6WWRLU252bzVIaXE1OExCdVFadmFs?=
 =?utf-8?B?WHlKOTNkNXliNENiVWIyeXJJTzNyYU91eFhsT1R0RzNzczRPUm93amVvVjc1?=
 =?utf-8?B?UWRFUXFsbENuUUxralZkZzUxbTBLaWRhRHkyOGR0ejlSUExpaWh1L3NaRzN0?=
 =?utf-8?B?YzZQODExbHJUSyt2UEtRczdiQzhnanRtVG5jaVZYQWNqQ0plNjVkbk5iQWla?=
 =?utf-8?B?ZTZiZzhYZFdHZWVKaXN1Rno2WVlsMWZaWE5ncU5zMUpGOE5INWJNWk5waERV?=
 =?utf-8?B?V3dvVHZESzkwTXlpbnl0Um9FMnhLV0hScFAvU1NzOW5Pbk1UWWNrQWtBN2RR?=
 =?utf-8?B?YzBiTkExTUJraHg1NW92UHB2Q29QVXY2d21qR1BWRVJQQ3BmTFEzc3VtczBU?=
 =?utf-8?B?V2I2WjhUZzhrSlZkVUY5dzB0WU1SeDVzdkNrSkVBNzJaTlA3c3VpTEo0VmEw?=
 =?utf-8?B?MWoxZXFuSkdvNlpWSC9qQk9kUGdidDI1RlZncEZuNE8rK1djNUhIYjVoOFQy?=
 =?utf-8?B?eitnajhaVzA4Ni9SeHFBNmZNMjB2NnFyOWlxNm1DUTNkZWVWaXRQdE91NnVn?=
 =?utf-8?B?MVhPTXZnRmF2azZLU0lENlNjRDgxVGFCK3pZRnA3c3pzSjJGbDV5aEM4cUtW?=
 =?utf-8?B?QUhqVlp2RjlTaHpTVjdtczA3MlJzZi90bW5TQlRjUWs0WU1RQ1FoV040Rm9l?=
 =?utf-8?B?OHNWbjVaLzF2QWpGSXdneGJDQnl5bDRiL2w1Z1E0T281Qmxsa0JweHQ1K2hD?=
 =?utf-8?B?VS92eTdqYlZ4cmFxcGo0dEtleWthV2VRUHk5VVhIdkNOS0tXZjlVYVpGM0Z6?=
 =?utf-8?B?MVZFSU53TFRrWGROcmE0cVhvSUVNbVZrRzdqdHRiRnFuSGNUR0UwZThYREkw?=
 =?utf-8?B?MHU3ZWc0dXc5MXVLSkZEaGtSQklYU2tQRXlmbDcwQjNFdG4wbTdHMmNueXZU?=
 =?utf-8?B?ZXVHZUhrcXFhK3dKM3JrMENDSjlKdEorY29QNmdKT1BvSUdLeFNlbDdOVTdi?=
 =?utf-8?B?ZjVXWXJoT1F4TmpGV0I1QkcxVWs1cXlWbkt4elVxMmF0R2w0U1IxaDBGQ3ZQ?=
 =?utf-8?B?ZTVMQk9KeWZ1L09vRUNMc1hjTThLWTQ3cEw0bDgrMTNFdmU3cnN1RlZmclhY?=
 =?utf-8?B?OHcvOTZYaTdZN0R5RmdNckxlSGxvNy9NdFgxL2JTa0M5OU0wLzM1dmMweGtN?=
 =?utf-8?B?ZnlsU21xcUdSRlUwOWRKb2FSUWV4VDJSdkErZXI1OWdHNDVZUjk3UTBCR2Er?=
 =?utf-8?B?YmY5djBoQ1JJMWpTSTZJMWRsTHpLTnY4a2Nsb0NlaW1kVWU3OVMxaDF1Rndn?=
 =?utf-8?B?S0cvYi80aG5CcDMvajJDak01MDFmUWtsUUlzalByRlM2RUJTOVdKZDlLelFC?=
 =?utf-8?B?NUdnUzZ3a2pnaExVUHVnekhaYitrWUFnZnhLT1pwSDJqcG1EV2VtT3U3cGla?=
 =?utf-8?B?WWx4NjhRUElhekZ3QXhxVzVHWlE5c3EwbEpMZHh5aEx2cUJiUDIrZ0RSTlBM?=
 =?utf-8?B?UnVJVk5McU0rdlVvU1FYTVg0UEQ4L1liWE9HWkVwQ2FwYUVHT2JnY2VDY3k0?=
 =?utf-8?B?dWd5SU5JMGFhT29lbDdjQTkrY1l0RHcwa2I4V05VK3NvckdhRElDQUcraXVr?=
 =?utf-8?B?WGU5S0RaaVdKRWFOV2dhdndWaGNhUWVYeXJVaERzVE9zenR6OXdNZz09?=
MIME-Version: 1.0
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: jxUgl3OD6ZvqEi1PsLT8+A6BYkdWdPw26VCcypuQq4FlI236wXbwvkM/ohFRsq4LVc/ThzEA4Qh2CaoEoxZa5seIE1n33ri7yaPJsu1+QTDOLC2/S9XQH3QhsgPAH392il4uaHBxL3ccziI9FH+zcQvD1SmuvBYoIuhEBx6Wma5TyjPy44xSTTva9PUKm6F5/7je4LNeZpR3p/hZujsR8VSU36Y1DC+x4wWPliu8o8oGvbauZkWEHO2bcFrm0oHOAB6xqS5EtszZ863wwMx82cJVGlXhySBJtemhweNhOXlU3+XI6VcfeCdIxDjLinUVwJOmhn9IPUWbD2KVQwCqPGJa/PqVXfaAR4sBsDkkLSkRY6Ab+1uHJfNdX2XeOB3A667zeMHihUocOpyC+1SwPTSLnfF3WacBi4qvZQIyY/6lauBTAK3QVcS6/ZXp+aQg0V+DHVzddyygnAGXOXYiCX4URh1ejVfykqajsMptYmeM+CcqnS5Ep7TtRiI3pYVhi9EzkcViEkz1IOQ8sVB1vdTPAp6YZEVJmO8jEcOWd3pvZEC7U1GnMZ1nCSKV64M0HatfBwqDJdj2wwrV6hmyqHRcio+Cd86D0uil+NHQ+Ek=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR10MB6834.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d0470db8-a41e-4f28-f0d0-08de426909a5
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Dec 2025 21:20:03.3691 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: YOBkiPdhtDcLefxEBT1ZpwpO4EDy+7Krvikski4q54QT6vkwLqeFmd2FBrzibIQJBBgMXncKlFvO0NsylmyfMA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR10MB5973
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-12-23_05,2025-12-22_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 adultscore=0 bulkscore=0
 mlxlogscore=999 phishscore=0 malwarescore=0 spamscore=0 suspectscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2512120000
 definitions=main-2512230179
X-Proofpoint-ORIG-GUID: tZJrJFsjr2LhPHG8F13iwA5jvPPyF5a-
X-Proofpoint-GUID: tZJrJFsjr2LhPHG8F13iwA5jvPPyF5a-
X-Authority-Analysis: v=2.4 cv=OqRCCi/t c=1 sm=1 tr=0 ts=694b0788 b=1 cx=c_pps
 a=WeWmnZmh0fydH62SvGsd2A==:117
 a=WeWmnZmh0fydH62SvGsd2A==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=wP3pNCr1ah4A:10 a=GoEa3M9JfhUA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=mDV3o1hIAAAA:8 a=yPCof4ZbAAAA:8 a=xl5rswgBAAAA:8
 a=s_T6wWGRP_wk9W0-A3UA:9 a=QEXdDO2ut3YA:10 a=n0lV8vIF7IX4T_6tqHXv:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMjIzMDE3OCBTYWx0ZWRfXwVCoNuPL5hQN
 vBYai1izKMJw7jJa610cE945HwkcsnxDVjUFHOlQLEHawmQhpEBVpv3Jr6GQh25G0TLcN+B4ByC
 DtoP6TMogDQKgIVm7B7rT5BOxSM9VNqj94/bgr5tonk56pceZSGEcPdBfTED8hE+clnFI8WicRJ
 6iWvY5l2R87i0evQdhx5d3RshM62w3DBf3BYyBjWnvjyprODJIc8QyUD6oY6xViRRkQWYt0NQ9J
 QCD0gOw4nvDHejY5mg5gaJbhspYU4VSVZy92IDXKFceKPb0i25XXKRe+Ce6sKWy5wu5jXtVEVmk
 5QkKQ1LR0bQbLHMyAhjlfkZgdJEPE/eoIndA4S3AESoCKl/zv/dWrwfozJzo2Y28Dn2k0Ce+VhL
 YNpHmj00WARFOMRNi6vzApV/GjJX/WvGRqMyIem8QM9WNrYzilPPjIL1YATG5s8OOagqlU3mrkw
 0FA0xvE6mOW+7l2tx+A==
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=alec.r.brown@oracle.com; helo=mx0a-00069f02.pphosted.com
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
From: Alec Brown via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Alec Brown <alec.r.brown@oracle.com>,
 "GNUtoo@cyberdimension.org" <GNUtoo@cyberdimension.org>,
 "dev@ingobressler.net" <dev@ingobressler.net>,
 "development@efficientek.com" <development@efficientek.com>,
 "john@lane.uk.net" <john@lane.uk.net>, "ps@pks.im" <ps@pks.im>,
 Ross Philipson <ross.philipson@oracle.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gTW9uLCBEZWNlbWJlciAyMiwgMjAyNSBhdCA1OjExIEFNLCBEYW5pZWwgS2lwZXIgPGRhbmll
bC5raXBlckBvcmFjbGUuY29tPiB3cm90ZToNCj4gRnJvbTogSW5nbyBCcmXDn2xlciA8ZGV2QGlu
Z29icmVzc2xlci5uZXQ+DQo+IA0KPiAuLi4gZmlsZSB0eXBlcyB3aGVuIFVFRkkgU2VjdXJlIEJv
b3QgaXMgZW5hYmxlZC4gT3RoZXJ3aXNlIGl0IGlzIG5vdCBwb3NzaWJsZSB0byBsb2FkIGNyeXB0
b2Rpc2sNCj4gZW5jcnlwdGlvbiBrZXkgb3IgZGV0YWNoZWQgaGVhZGVyLg0KPiANCj4gRml4ZXM6
IGh0dHBzOi8vc2F2YW5uYWguZ251Lm9yZy9idWdzLz82NTg4OQ0KPiANCj4gU2lnbmVkLW9mZi1i
eTogSW5nbyBCcmXDn2xlciA8ZGV2QGluZ29icmVzc2xlci5uZXQ+DQo+IFNpZ25lZC1vZmYtYnk6
IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+DQo+IC0tLQ0KPiAgZ3J1Yi1j
b3JlL2tlcm4vZWZpL3NiLmMgfCAyICsrDQo+ICAxIGZpbGUgY2hhbmdlZCwgMiBpbnNlcnRpb25z
KCspDQo+IA0KPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2tlcm4vZWZpL3NiLmMgYi9ncnViLWNv
cmUva2Vybi9lZmkvc2IuYyBpbmRleCA0NDA5ZTAzYzUuLmIyYmYzOGE1NCAxMDA2NDQNCj4gLS0t
IGEvZ3J1Yi1jb3JlL2tlcm4vZWZpL3NiLmMNCj4gKysrIGIvZ3J1Yi1jb3JlL2tlcm4vZWZpL3Ni
LmMNCj4gQEAgLTE1Miw2ICsxNTIsOCBAQCBzaGltX2xvY2tfdmVyaWZpZXJfaW5pdCAoZ3J1Yl9m
aWxlX3QgaW8gX19hdHRyaWJ1dGVfXyAoKHVudXNlZCkpLA0KPiAgICAgIGNhc2UgR1JVQl9GSUxF
X1RZUEVfVEVTVExPQUQ6DQo+ICAgICAgY2FzZSBHUlVCX0ZJTEVfVFlQRV9HRVRfU0laRToNCj4g
ICAgICBjYXNlIEdSVUJfRklMRV9UWVBFX1pGU19FTkNSWVBUSU9OX0tFWToNCj4gKyAgICBjYXNl
IEdSVUJfRklMRV9UWVBFX0NSWVBUT0RJU0tfRU5DUllQVElPTl9LRVk6DQo+ICsgICAgY2FzZSBH
UlVCX0ZJTEVfVFlQRV9DUllQVE9ESVNLX0RFVEFDSEVEX0hFQURFUjoNCj4gICAgICBjYXNlIEdS
VUJfRklMRV9UWVBFX0NBVDoNCj4gICAgICBjYXNlIEdSVUJfRklMRV9UWVBFX0hFWENBVDoNCj4g
ICAgICBjYXNlIEdSVUJfRklMRV9UWVBFX0NNUDoNCj4gLS0NCj4gMi4xMS4wDQoNCkxHVE0hIFRo
YW5rcyENCg0KUmV2aWV3ZWQtYnk6IEFsZWMgQnJvd24gPGFsZWMuci5icm93bkBvcmFjbGUuY29t
Pg0KDQpBbGVjIEJyb3duDQpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6
Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
