Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DDD40D116F1
	for <grub-devel@archiver.kernel.org>; Mon,  1 Dec 2025 22:35:16 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vQCTm-00006Y-PU; Mon, 01 Dec 2025 17:34:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1vQCTi-00005S-Rl
 for grub-devel@gnu.org; Mon, 01 Dec 2025 17:34:42 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1vQCTh-00035s-4w
 for grub-devel@gnu.org; Mon, 01 Dec 2025 17:34:42 -0500
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 5B1MNNnZ2950358; Mon, 1 Dec 2025 22:34:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 corp-2025-04-25; bh=fvLxq3TRkWDzPNTQlPtD1yCiLG8nJCDLiZggRyBMa+s=; b=
 K4n2Z2cueU5QeHa+ogjYRPfWMpH3B1xYe3rH/uAKd/BP5EIZVt9vFkAYqg793RT4
 4X8TGHImL7eBykrRSPdYznZqkuop74SD8vmE3G8iBExywoUbOMheeCeaFnt0FWcY
 SlKZNcnsyqFuRA+qZKqnyldqqbR0D/OLt0naPfBc2v4Z7wAsiIG2jy6AwTl5EnCg
 VVO++QWql7qqB+nsf6BVVe6vHNzl3llBCkYdcKJrRjdH1nz11QbelD5xUI5Tcet/
 HQJU8VVOkP6sPRvAWh7IvZKobGFKaI/UQrkVM3ifxHFAD70vqzL5t4koOQFNjpDw
 HozbAJUZWoKq49HNpUYgEw==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4as7wn9m7d-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 01 Dec 2025 22:34:36 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 5B1KekUC016851; Mon, 1 Dec 2025 22:34:36 GMT
Received: from sn4pr0501cu005.outbound.protection.outlook.com
 (mail-southcentralusazon11011071.outbound.protection.outlook.com
 [40.93.194.71])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 4aqq98bs9j-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 01 Dec 2025 22:34:36 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xgWi62TK1nuPBRj7iQ1CD1sADdrrpMl5duaKFhqIRnZikZkmSO11psBo2MdKAKx+rrf1zap52Ku4HvAOnvfvAjnfQFs1qaSE/PeqMIy9NoDADn5T/Xmy5hXpOaZE+XJj2dyYZxcqQwY5LA0kq5MqpOTvAEjnG73aJA8Czamr2nt4TCLBxl/Xu+IG2ZP+95EFTQKQfgZYTtA751YUgp4dAbs6n7mrbwn3IBfH6RM7YnwH3BUyXpSQafpxxrHMOoA9fLAQFFtt204NZkiX/MU3iqjSvIM+eorMMCmxPFZWRHL3qmyu8BuI4bgZDFC7o+HHibWZK2o0etHoe88BqMGVFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fvLxq3TRkWDzPNTQlPtD1yCiLG8nJCDLiZggRyBMa+s=;
 b=tCgqyj8c2tk1eyBCMSBRTVnzLpIi/9nSrRuHCoDjaOfI5ggiyoUI4M/fi3W6BZQDau+/56DgmFK5n5ifUshZPVMrZZE31nqo7ZdjqHpFsXGCIe+i/LQKBITxtrxrtgDM5iOG/9msmS++zNXMV+NnUW98V8Vhoe+P/vv8l0m7feqt93+ZI1uf3a2tqZ1U96KY8jt7kMzqey3EKCpMU7bxTkgRvis/pQRjaWNOVtwHvnaETO8WQRbVAxnAQgywzLX9z1FpfSRjYz0hSjVikmOEtaulFRhC0WrF2zxOYlsbKaTQ10gLbTF51gN2Mr8NQe26oyAIMy9R7hX3koOmMcBPMQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fvLxq3TRkWDzPNTQlPtD1yCiLG8nJCDLiZggRyBMa+s=;
 b=P9T01fgLEKFDfClu3flKXT8DndZHwyeLfsPHvzPgzuw9igm9k48j8x5nm3P+3/yOI0Rc5ADXVdj1ccHafiqDxq2rYpgObxOiYLy76IJ0y6P+PEbcRt7h2YI8xWRsRPf8dHlwfcc1fz/ItyAaG8oiHHEtygBqXZE45mn2w1+BXF4=
Received: from CH3PR10MB6834.namprd10.prod.outlook.com (2603:10b6:610:14a::11)
 by PH7PR10MB6130.namprd10.prod.outlook.com (2603:10b6:510:1f6::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9366.17; Mon, 1 Dec
 2025 22:34:30 +0000
Received: from CH3PR10MB6834.namprd10.prod.outlook.com
 ([fe80::197b:c026:f421:9672]) by CH3PR10MB6834.namprd10.prod.outlook.com
 ([fe80::197b:c026:f421:9672%7]) with mapi id 15.20.9366.012; Mon, 1 Dec 2025
 22:34:30 +0000
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] disk/ieee1275 : Add a fix for memory leaks in ofdisk
Thread-Topic: [PATCH] disk/ieee1275 : Add a fix for memory leaks in ofdisk
Thread-Index: AQHcYxKoAip39r9Pe0iAP6ofhXI2kQ==
Date: Mon, 1 Dec 2025 22:34:29 +0000
Message-ID: <CH3PR10MB6834EBD452D0DB3397BD6486BCDBA@CH3PR10MB6834.namprd10.prod.outlook.com>
References: <20251201094123.46464-1-avnish@linux.ibm.com>
In-Reply-To: <20251201094123.46464-1-avnish@linux.ibm.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_3c76ce46-357f-46de-88d6-77b9bbb83c46_ActionId=35495d34-ea98-4123-a3df-a1d828d73ea2;
 MSIP_Label_3c76ce46-357f-46de-88d6-77b9bbb83c46_ContentBits=0;
 MSIP_Label_3c76ce46-357f-46de-88d6-77b9bbb83c46_Enabled=true;
 MSIP_Label_3c76ce46-357f-46de-88d6-77b9bbb83c46_Method=Privileged;
 MSIP_Label_3c76ce46-357f-46de-88d6-77b9bbb83c46_Name=Public;
 MSIP_Label_3c76ce46-357f-46de-88d6-77b9bbb83c46_SetDate=2025-12-01T22:33:07Z;
 MSIP_Label_3c76ce46-357f-46de-88d6-77b9bbb83c46_SiteId=4e2c6054-71cb-48f1-bd6c-3a9705aca71b;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR10MB6834:EE_|PH7PR10MB6130:EE_
x-ms-office365-filtering-correlation-id: dad39c0f-496f-4627-e9c1-08de3129cad9
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0; ARA:13230040|376014|1800799024|366016|38070700021;
x-microsoft-antispam-message-info: =?utf-8?B?cEJBOGNpWHNLV2dTOGVjOXJ4Z0h2VlRJbTljWXFFZVJLR1dvR3FXMHYyTWtY?=
 =?utf-8?B?R0ZNbkw1Q1FpdTN0akFTcDNMR1VyWmdvbzZMRzRjcmk1eGY3WEtKZ21ORnUy?=
 =?utf-8?B?QUNaN3JDU2o2bEFINFBkanZKOFVDWnoyVVFHdHJJWjZOa2E1K0l5UU1UZmZh?=
 =?utf-8?B?Snh0VHE2ZlU2a0tBWURUK05LNGNibmNwUXBHQTRhL0JkejBhZHBXcjl4eEFE?=
 =?utf-8?B?USs1elc1TUY2S3I5bVdRdFVCMk9RWHArTlZtak9ONVVpMnFLM0k1WFNyc2x4?=
 =?utf-8?B?RjdHRUVkZ2NObkk1ZHl3RTg2V1VSWXpYMk5JUEIrVGlHN0txbUZEeklEazdp?=
 =?utf-8?B?QXZBc1BFUFMrNWloNkhjdXFBUzJJbEdJczR2Mk5kTzhZeEY5eTBVVEROVTRv?=
 =?utf-8?B?d0Fha3VjdGgzYk5kNWQyUjk4c0JBcVgvTHREdDBFSi9tL0Z2QVFQMUJNR0VV?=
 =?utf-8?B?bW1iV1F6NzVWOC9nOHNHT0x1cjVNOE1MaWpGWFpJVWRieWY0RjBPb0ZKcUFO?=
 =?utf-8?B?aDBESFVLbDBwbmY3bDlUU2JEemhIbGxUcEhnbkJLMHpwRUc5NlBIdGdZMXBi?=
 =?utf-8?B?L3NBSmRoVGtzNVk4MzVXNlVQTmpWRE1ZUjZOM0k4WThUN0lYTThoZ05KUjh1?=
 =?utf-8?B?N0RtL1lOd29xeHZESDlaZVNhVjUxbUpMUnRLWkJYWDR4UW15ZVA4Q0xqTzVD?=
 =?utf-8?B?ekhiWW9yNEJzUXJYa0tUM1h4bXpkcVBXYVZYNXhzZGQraEEwWXJDRHEzVWs2?=
 =?utf-8?B?OXM0RUhEdmZRa0ZDOVBRaC9tVkE1VjhLUVQzNDNETGZUbHQ1dk4yWVpXU280?=
 =?utf-8?B?eElXUHd5MEY1Qlh2dHp0NEpNak1ZMldsRnoxaHNpeE9qVWRKWTJldHYwWU5n?=
 =?utf-8?B?aG5BcGxCNDJCb1hMOFBQb1g2bk9vUml3N0VPUHpldzJldlBVdytNQ1Bsa0t3?=
 =?utf-8?B?eEloSy9UNUprWjlrclBucDFKZkNKT290T0hEdGFTckxqV05PaDFyVlA4YlFs?=
 =?utf-8?B?Ni81cTJsNWwwWDlEREpmbW1xVFdhdWJWNTZvRytCaFRqLzUrSHYwVFo5bnhq?=
 =?utf-8?B?enBYNFpBa2pYVVBWSWFtdnN4M29tcXpSaVY3WGphSUZUSXoyNGo1TGVkSFpv?=
 =?utf-8?B?NG9sNWhrYXVqSms5eVVEWTdWa2prRDQ2bWlOZkF5b1djVFN0Q3dvOGVoZVZl?=
 =?utf-8?B?cENBMmFoK2l5bEdDNGV5d1FJRnhCODh3aHNtckNXcHJuZWpOTkJlbnVtelZR?=
 =?utf-8?B?bzZyWkFyYnFQejc0Z0N2SmhvekFvdXUwNTZRUS9JbHVrMW04S0xyNGlyQ3Vj?=
 =?utf-8?B?bW1xY01MMEpEYzYvbGlXZGVJKzBRU2N1bXpRUWIyVWFsVjNleUtwcGR4cEgx?=
 =?utf-8?B?NkRZNXNjeHpNQkp5RXdhWTYyWU1sV0dscEJlWCt0Tk9DajBtejNhTTVDM3o2?=
 =?utf-8?B?YlgwVTZkZEFTL1ZGVDlyS0pnaWpKUXJmV2haTFBJZTA2bCt1d05KR2UwbWhB?=
 =?utf-8?B?SFB0aXRVR2ZrMmdOSVlCb1N3ZTRwOEpWTEU2cU9Bemh0WXR1a2laRHNUVjB2?=
 =?utf-8?B?V2lKOWJEZnVscFVlVUQvRitxbDVwMUNSK09XYjB0YmthUXBGcTRIdURrM0pv?=
 =?utf-8?B?SC9NT1hPZnRkbWtBbXNBQWxYUUtxV3hvUDhkZU1KUis1a1YrVlRBakNXaUdF?=
 =?utf-8?B?MXk3dG01NWJJQVltV3ZNck1USmdrV1RwanBwSUF0RkkzMGNRTFQ0QUtqMVV4?=
 =?utf-8?B?Vm9iMjZ6L25XTS9rbmRlSGFVSEQ1TWpzUExncHBtZW9iaEt5dlpUT2x2V3dG?=
 =?utf-8?B?OEFMZ3hBN29iYmc5L1ZESnZTek52TGdqQTVFSW9yclZ3RlRLellpODNVQktP?=
 =?utf-8?B?Vjd6bUFmc1pVVWpBNTFDT2hmcHJBZi8yZ2xNbnIxdUxTc256VjQ0MWt0VlVk?=
 =?utf-8?B?NmZwQUtleTFkZkQvSTAwdjVMZ081aWJjTml1TjJWazRtR3BHZmVqeXFHMkMy?=
 =?utf-8?B?aDFxMlIxV1VrVHNjRzFKZitUVHhSbHZ2dkFGakZhWlJ1azNmWDB0cDM4bHJ6?=
 =?utf-8?Q?6zCxCp?=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH3PR10MB6834.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(38070700021); DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?aEZrZ0VoUUFvZk1rOXp6Y0o5cEJlakVaeTZMUjRQb3BwTUpTWFlKcyticC9K?=
 =?utf-8?B?MDZyOXRvODh1bFRHRGZKNFVTTHh5dGtGcy9IL1U0UkxiekgxSlUrKzBSeGxB?=
 =?utf-8?B?WCtOcmpPUFhDMFBTY0U2M2FFaWhKbDdtVGpTM0QwYUo0S0Y4UmFCYnI5K2VG?=
 =?utf-8?B?ZXZXUkxVbTdaZkJ1TU9kS2t0QjhrWkhzN2hUd2lBdCtVTTBRb2Q3Y1hrdG1a?=
 =?utf-8?B?bENIZjBUdk5QZlVDaUU4YTlacDRuOWZxS1ZHamszVkVhVS8vakE1RHIvUFhX?=
 =?utf-8?B?RU9ub3lQVEFKNlNUWlYyM0FkRWxzZ0tPaHpjcWhxUTBGNkhCMXFZVG01NGN3?=
 =?utf-8?B?TFFsekp5NkVjT09vREppaFNoUDg1dTY3Q3M2UXVyd0UydWFaeDhsYmFrazNz?=
 =?utf-8?B?SDlKNkxLWG44M2h5SHg5M05zR1hnaW5SQktRSmxQNkhHSXlUd0NSQnRONlJI?=
 =?utf-8?B?ZmJhQks2VlZISE1HMzNzdVhoWGFzT2l3Q3hMNGRPeWZlL1BsMzFjcndOYmxn?=
 =?utf-8?B?eW5uSE1SeGhmSW5LWW1TUFpPTEV5d1RJajRORU90Y1FUL09EM1ZzVmo5b2tU?=
 =?utf-8?B?T0pOZXQ1aU1DZ0dFZDc1OUI3QklJOTI3VzdYVjdSV0xzTmo1M0IvWENmcE5S?=
 =?utf-8?B?ZFltSGNJMm93TmxFellmNzM2UXJGNlhjNDZxVlNRTDg0UHBlWHMzOUFZNS96?=
 =?utf-8?B?TE55Mm1vVjdVWXZWQ0hBclN3Q1BPeFVwSXJGL3dDWkpyWXNFczRlNzJQSHhW?=
 =?utf-8?B?cDhoaTcyaWFUSXBzUUxCWVhaZHU4Znkrb2M1ckIxN214YUhIQi8zem9kRFIz?=
 =?utf-8?B?ZVBEREZVdzhYUlZzbExIeWZqNzlWeHF0VTZDbUdQQ2laa1NGN3RjZlBpYWFa?=
 =?utf-8?B?Mkl0d2llMzc5dUw0cGZ0eHNQZDhQSUxjNnNGUU5yaEJIMUFSS3FoUnFnby9w?=
 =?utf-8?B?dGVFQUJPN2EyRU9Ha3dFQmxSR0tRQkx6cU1wUEVCcFUrUTUzNXNkeHlvYUI0?=
 =?utf-8?B?emZZeUhYTlF6d0FTODZJeEN6Y2VPT3hVc3REZFVQZ0o2RklmanJZRkpEU0lF?=
 =?utf-8?B?eDNsOTAzUkxESTZvdFNUSkxyN09XVUdrOXIxTXp2Y3IzbXhzbGxvWmxPSkx5?=
 =?utf-8?B?L3M5Q1cxMGRWRFRUWTRyMC9LK3k4RTRQcU84dys3d2xBdXM3RXE4eXJ5S0xE?=
 =?utf-8?B?T2trNzgvVGx3VWk1S2xkNHg5MDBsOXAzaGFKanBZblRtL3Fpang3VTRZK1Jr?=
 =?utf-8?B?NnlOVGdwL1JEQ3JHNHBtQ1JUTkpNSDZPRFRyYXRvaVhUcWlVQUQ0RE1aeTdG?=
 =?utf-8?B?WTVIQ2FTVy91NDVVVVBUcGQ2RkxmWEU1MmxCRDIvUDQ4NkhMRFhyS0pacVhH?=
 =?utf-8?B?RDZWaTgvK3NKd2ZvdTd3aFRhM1ZjZGo1N0RwOWk5czhVMDJOQ3dJeGxWUDcw?=
 =?utf-8?B?bUY0ZWJyU1ZCZFYrczBYbGt2U3BmK0tHVnk5ZW1VMEgrNkwxQUtDYTlybmJU?=
 =?utf-8?B?anloZ2FuUjNZUmpabEZSWTYydmdSUXhleHFpTVRrdFJwZ2ZYWHRCYVRKUE05?=
 =?utf-8?B?Z2tVT2p5Si84cVgrQk5OcG5yZ0o1TE9uR2dRMG9IaTlYVWsxN3BjNFk4Rjg5?=
 =?utf-8?B?QzA2Y2Q3ck9XeEJJU3BUYWhHeHVlelZlSHVkVGltRmdtV2p4V1VzWmR0U0My?=
 =?utf-8?B?N0hPTVhCNlJacjczMHcvTno1dnpDWlpMd1JPK2FDdjlTUGVSeE82eXdpMk0r?=
 =?utf-8?B?OHZqc2pQVTdINURJa01oelpKM2U2dHF1aFVHZWJId1BEeG1vWjE5Y0dkQnJN?=
 =?utf-8?B?cC8vaTNRcmxoRWg3NjRadW90MktNYm5YMExxMnV5eTVnNjNlZUdtWTRBTHA2?=
 =?utf-8?B?aUxEYkhTV2RKZWtVMklJS2k3ZklaN2U0YjN5cWlESE10d2hIMVZmVkVFSE5T?=
 =?utf-8?B?aVJHVWRNbU14UmZ0Z3M5YTAxb002RnJsRXhkdVc5Q1ZEcEIwWEZFbkF1VlJh?=
 =?utf-8?B?bjluaitLNEUraUdwa3M2cGdsMmQzeXdUeVdDSlRDcENPa1I1SDVnUDM0d3pi?=
 =?utf-8?B?UTN4dHNaUlFPWDFZWlFqMytkREFRM3FLUnVoR29CQTl0aTN3bmtycDdzNDlE?=
 =?utf-8?Q?IXROhXPnenDhwJe4lzkhLomDa?=
MIME-Version: 1.0
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: 0Q/RWK+nOjqPTN+bopd6THQa786KqBe5ErJB6/vtszS7TDZYIMLpb/i1ZyWp2aZ+NbF4SBpTwsbHRIgToFZ7pG31siKfOmgKuFxx6p5EYS40PXajTCFevDGkYE2lIYv5OYZhOjI2EdQQYw5EJvirrqeGJUUp86s5D9KnQaSnqEzDS3xRZy6f3NpdnM7i0g18o96rSQVUR6DZbLz/jFsTwKDDZCHIgHRWA7OKN/CyFXajIjhl4nQnx66X0bpfYwJ0EPLZSL/yfMnOrgzp1GpB2TeNpPMdAbDL/Ti5kB7EO46NdCkZGVwbCvJa+gwaUZkopVpK3I30MBJHBw7mcAoZfvKN1vu4fkN+VIdFfcRgseAV5uQfL4g0KJmAKwtcv6YRB5GrauDOgYopwLvkWGUF/Zae87MowzwZ0E777pHESh4rmwzs98VSXjQjeuYDVFKNjWjKeOvnmO6fmYTfWIlOP4tkReFiTSS7Aw7MHhjnzxOueMCLwEh4IGi4Q2kqpBZqmqwYZLrYr9/NMY4yV5Ek6hUDkykGI74EcGnE8E1cIswjkaxsiFFLJ3uyHxi1+lAAn8GOcYnvIPxqdCiNZ2CnQtoAjrRKnnszJb8lSfIOKXU=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR10MB6834.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dad39c0f-496f-4627-e9c1-08de3129cad9
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2025 22:34:29.9612 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: nRKf3CyA+r7f7JUWazuYClk1Rq2eha2k8e4EhXE8iExdgxeSdgVjvBvH1KV6LZMgnrXmPv33SxSvzWvkBsanqA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR10MB6130
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-11-28_08,2025-11-27_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 adultscore=0 spamscore=0
 bulkscore=0 suspectscore=0 mlxscore=0 phishscore=0 mlxlogscore=999
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2510240000
 definitions=main-2512010181
X-Proofpoint-GUID: gtUnaD91EBko_5gaOA8ARIkRl6rQcJkW
X-Proofpoint-ORIG-GUID: gtUnaD91EBko_5gaOA8ARIkRl6rQcJkW
X-Authority-Analysis: v=2.4 cv=SbX6t/Ru c=1 sm=1 tr=0 ts=692e17fc cx=c_pps
 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:117 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=wP3pNCr1ah4A:10 a=GoEa3M9JfhUA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VnNF1IyMAAAA:8 a=yPCof4ZbAAAA:8
 a=sSddaNtG_Gy1gOFfeDcA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMjAxMDE4MSBTYWx0ZWRfX71zsLF8CB992
 73VmUnT2HPPOg6sB963r7J/f0H8B7WSJ1GNcgMBycuS2AGgxheaXypQDMHZf903lVduU8YKT5Qq
 Vp3srLGEWlFsyxWB6tr0Fn68WB/z4DQ/hswHwmjUf9PjKqJ1IjhjoRMdOheFlVy9a7exL22fLhY
 MNTDRKz14LIXDej3D95VT5J9jxsC/WMEEremhf67NtgKyx8yWEMxDK52mj458Y4xPx6RzHgMCS8
 bvIdhC04vEDgqAZP/u6Z0A17O+Oms7TVB4vwrX4y0D0prbmff3efPH2nKyBecMcbzaVO+nNI6Gb
 J1F5kit9tSMvRn6kPBHpznG+camBVMK5utAHmk2rZjnf8hz54mbVc/lwBvikRZTdZIszEi58z8q
 F+e5dYp/utP/DeRPyHIxLx3laiSgcQ==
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
 Daniel Kiper <daniel.kiper@oracle.com>, Avnish Chouhan <avnish@linux.ibm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gTW9uLCBEZWNlbWJlciAxLCAyMDI1IGF0IDQ6NDEgQU0sIEF2bmlzaCBDaG91aGFuIDxhdm5p
c2hAbGludXguaWJtLmNvbT4gd3JvdGU6DQo+IEFkZGluZyBhIGZpeCBmb3IgbWVtb3J5IGxlYWtz
LiBJbiBjYXNlIG9mIG92ZXJmbG93IGNoZWNrIGZhaWxzLCBub3QgZnJlZWluZyAncCcgYW5kICdw
LQ0KPiA+Z3J1Yl9kZXZwYXRoJyB3aWxsIHJlc3VsdCBpbiBtZW1vcnkgbGVha3MuDQo+IA0KPiBT
aWduZWQtb2ZmLWJ5OiBBdm5pc2ggQ2hvdWhhbiA8YXZuaXNoQGxpbnV4LmlibS5jb20+DQo+IC0t
LQ0KPiAgZ3J1Yi1jb3JlL2Rpc2svaWVlZTEyNzUvb2ZkaXNrLmMgfCA3ICsrKysrLS0NCj4gIDEg
ZmlsZSBjaGFuZ2VkLCA1IGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0pDQo+IA0KPiBkaWZm
IC0tZ2l0IGEvZ3J1Yi1jb3JlL2Rpc2svaWVlZTEyNzUvb2ZkaXNrLmMgYi9ncnViLWNvcmUvZGlz
ay9pZWVlMTI3NS9vZmRpc2suYw0KPiBpbmRleCBkYmMwZjFhLi4zYTkwYTcxIDEwMDY0NA0KPiAt
LS0gYS9ncnViLWNvcmUvZGlzay9pZWVlMTI3NS9vZmRpc2suYw0KPiArKysgYi9ncnViLWNvcmUv
ZGlzay9pZWVlMTI3NS9vZmRpc2suYw0KPiBAQCAtOTMsNiArOTMsNyBAQCBvZmRpc2tfaGFzaF9h
ZGRfcmVhbCAoY2hhciAqZGV2cGF0aCkNCj4gICAgICAgIGdydWJfYWRkIChzeiwgc2l6ZW9mICgi
aWVlZTEyNzUvIiksICZzeikpDQo+ICAgICAgew0KPiAgICAgICAgZ3J1Yl9lcnJvciAoR1JVQl9F
UlJfT1VUX09GX1JBTkdFLCBOXygib3ZlcmZsb3cgZGV0ZWN0ZWQgd2hpbGUgb2J0YWluaW5nIHNp
emUgb2YgZGV2aWNlDQo+IHBhdGgiKSk7DQo+ICsgICAgICBncnViX2ZyZWUgKHApOw0KPiAgICAg
ICAgcmV0dXJuIE5VTEw7DQo+ICAgICAgfQ0KPiANCj4gQEAgLTEwOCw4ICsxMDksMTAgQEAgb2Zk
aXNrX2hhc2hfYWRkX3JlYWwgKGNoYXIgKmRldnBhdGgpDQo+ICAgICAgew0KPiAgICAgICAgaWYg
KGdydWJfYWRkIChncnViX3N0cmxlbiAocC0+ZGV2cGF0aCksIDMsICZzeikpDQo+ICAJew0KPiAt
CSAgZ3J1Yl9lcnJvciAoR1JVQl9FUlJfT1VUX09GX1JBTkdFLCBOXygib3ZlcmZsb3cgZGV0ZWN0
ZWQgd2hpbGUgb2J0YWluaW5nIHNpemUgb2YgYW4gb3Blbg0KPiBwYXRoIikpOw0KPiAtCSAgcmV0
dXJuIE5VTEw7DQo+ICsgICAgICAgICAgZ3J1Yl9lcnJvciAoR1JVQl9FUlJfT1VUX09GX1JBTkdF
LCBOXygib3ZlcmZsb3cgZGV0ZWN0ZWQgd2hpbGUgb2J0YWluaW5nIHNpemUgb2YgYW4NCj4gb3Bl
biBwYXRoIikpOw0KPiArICAgICAgICAgIGdydWJfZnJlZSAocC0+Z3J1Yl9kZXZwYXRoKTsNCj4g
KyAgICAgICAgICBncnViX2ZyZWUgKHApOw0KPiArICAgICAgICAgIHJldHVybiBOVUxMOw0KPiAg
CX0NCj4gDQo+ICAgICAgICBwLT5vcGVuX3BhdGggPSBncnViX21hbGxvYyAoc3opOw0KPiAtLQ0K
PiAyLjUyLjANCg0KTEdUTSEgVGhhbmtzIQ0KDQpSZXZpZXdlZC1ieTogQWxlYyBCcm93biA8YWxl
Yy5yLmJyb3duQG9yYWNsZS5jb20+DQoNCkFsZWMgQnJvd24NCg0KX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1
Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dy
dWItZGV2ZWwK
