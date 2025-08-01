Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8F9EDC87FCA
	for <grub-devel@archiver.kernel.org>; Fri,  1 Aug 2025 13:27:50 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uhpnM-00036a-Ef; Fri, 01 Aug 2025 09:27:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uhpQl-0003Sr-Aq
 for grub-devel@gnu.org; Fri, 01 Aug 2025 09:04:15 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uhpQi-0002je-I0
 for grub-devel@gnu.org; Fri, 01 Aug 2025 09:04:14 -0400
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 571BKVIl022930;
 Fri, 1 Aug 2025 13:04:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 corp-2025-04-25; bh=06gmc1yt9yx8NeAe67A1QStsXvwUaw6HU9tUnUOiLLQ=; b=
 dzwtH47r14kFOAwPH122lubfhkIh+1/IXO+h4KxXP6QxYxWti3lAhcIPIu9iqi6y
 L2RK4HZzUCo7wykiFU6iniudn8GA2Zaxl6f7H2HrDWHI9/2AEdRd9fzk2qyM7c4H
 sC6Hg2TF3qHtGhVvP1VLQafn7h9xnClZrCxe0ZX2ekC+8KMEcyIEwVYx2KnhvH/t
 Zs3/IbDWsRyb8ctYnj5syUBhJPiJtSXoXWfp0tnyyCrgTxwdHhJa86Pasf8kOpSE
 fLUXGGMdj43CctGbJu8VvnxtNkReXMrHK5QRv10AWplqJ54yOJwyBxpbgKcmq8Mr
 lVApooUzpn0XCIpRTLWahA==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 484q29xak7-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 01 Aug 2025 13:03:59 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 571BwTQr002454; Fri, 1 Aug 2025 13:03:59 GMT
Received: from nam04-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam04on2055.outbound.protection.outlook.com [40.107.102.55])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 484nfdsww7-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 01 Aug 2025 13:03:59 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YRzOpqbDZqvQmd3EUNEr1uDyFEAPhFrjbYsLOWMezt9uJSZNTLinC7OaSFFTtgIUukfAgwh9clRnbBERv7yWGxIweBBNXCoWzjZFZtp6J/OOZTIOoVpauGLD1OPmlMokEGvhXN9R/TV/WaqwP/vSkS9XO+K8zZteISEMJFkDGwL++/mbPewtMaxtuhJ7Lc9HTwhsCctCeN5y3ExZtkyJeU3jqLF5OjFvpS3jRJ6TLy8lNTfDgQcUnsRttW2nb8h9QePzhyqRfh/vT7iY5/Wuv3bHeiGEpbUdJFW0qf8bQAZbsaEACjuBEgcH7g27Fio7DAryYacsWRux2OmzKv1DPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=06gmc1yt9yx8NeAe67A1QStsXvwUaw6HU9tUnUOiLLQ=;
 b=ETOMJ1yG+bmZnVL23wJcE566lvl8LGnw7aOurLPS1HWXyfRaNO8dJA9ZStK+2iQTfPHOt7/WeVdoUfsN+J6nfqTjB+LSxG8m0WXo65kPwwnQKKaXB3Mx64ykbCeNG/nU+KqpkSzTpyZuW3YX5ULZUEtKAK+ySlf6edy00TXTOwrL8nIqlsqlcb1MgltVBFTyh7tLt285i03YK4gCbDR/C8+OqWA7f8xpIwjS7PumAf9OetrFcgEV37ourwNlfTsurQzpH/WxLPQz2RWD3MDBCMQfIoN5e8YciScZpipEUYMx5AO8+N+o9b6nT3KPwFnMt21OQjc8FY9HIXPD8FmwAw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=06gmc1yt9yx8NeAe67A1QStsXvwUaw6HU9tUnUOiLLQ=;
 b=beJ+OWfMubAn6aQnhr6GHpjNjF154oJ9CBHeVzRXWZTVDP3eAGzbRltAPGUtgDE7BFOAGH3oGY1QOejb6hQjlgdi6yLEkT9QgYIc407WX4S2CwV2O8ng9hD/zAz6MovuAYMQ1y00dDt4X5Vow/JIQrN8rYPy5XnUwAQ9oxI4hog=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by DS7PR10MB7189.namprd10.prod.outlook.com (2603:10b6:8:ea::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8989.17; Fri, 1 Aug
 2025 13:03:54 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b%4]) with mapi id 15.20.8989.013; Fri, 1 Aug 2025
 13:03:54 +0000
Date: Fri, 1 Aug 2025 15:03:49 +0200
To: Frediano Ziglio <frediano.ziglio@cloud.com>
Subject: Re: [PATCH v5 1/5] kern/misc: Implement grub_strtok()
Message-ID: <aIy7NXyoqnV/zrRE@tomti.i.net-space.pl>
References: <20250727015436.250101-1-alec.r.brown@oracle.com>
 <20250727015436.250101-2-alec.r.brown@oracle.com>
 <CACHz=Zh1_w+yNecFPFL-8nnVXKjBXkbRxB=YS0zXLQYdTTpurw@mail.gmail.com>
Content-Disposition: inline
In-Reply-To: <CACHz=Zh1_w+yNecFPFL-8nnVXKjBXkbRxB=YS0zXLQYdTTpurw@mail.gmail.com>
X-ClientProxiedBy: WA1P291CA0001.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:19::12) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|DS7PR10MB7189:EE_
X-MS-Office365-Filtering-Correlation-Id: f2523e44-7402-484c-a11b-08ddd0fbde7b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?NkIxUkpyVTdDWldnWko1K2ZFUytOcWthQmJTWHdLYlowWmU4OTVFeXFOOXB5?=
 =?utf-8?B?MXkvTVlxYVBrUnpWcGEwQVhiS01ZdU1NREhlZWZuS3hnYmtRaUF2MGNoSks2?=
 =?utf-8?B?YktMTVdGQ2UvaXlwWmw1ZU9kMDRsNHNlZXF0djZLL2E3MmhCeUpCenZmRXpj?=
 =?utf-8?B?ZTIvdXJpckxBeExkRnpNRk54Rk1QYStOdWhadDNSMXprWWFqeXJZS1hsclZZ?=
 =?utf-8?B?d2dpNjBRYjRzWFE5WGZPT0pEUjgzMCtNeEpDa25KckZ0U2NjU0xLcXBQNlU3?=
 =?utf-8?B?NE9Ld0tVOVA3MzkrUllZeEZRZTkwTWdFcnVLb3BIaTdQS0tnbGkwYVJoakFI?=
 =?utf-8?B?dHREU2dUNG9YemNEQi85SkkxOW1Jc1FUWU1tYTNNTFVWK2RaUzF6emFWbkZY?=
 =?utf-8?B?WllLeWZ2THl1b2E2TnNmTjNJQXJYREJ4T25KK3pjK21TZGJ0SHlaZzhSMTdj?=
 =?utf-8?B?Mm4xSU5VRnNmNXdaRUFtVHJqT2NnVEkwYVZCNTAzQnlPdnR4UlV1WnlzaVZD?=
 =?utf-8?B?blQ0b0VpS0YzR1oyVEpNazlGZkcySUZVS2xyc3E3K1ZJV2I3ZlBuYk43VjY4?=
 =?utf-8?B?Y3NTa2tIWUdPNTl0MlZXM3BNTWQrZ2huM2RZd0N1QlFydllwbEZjZEJqRFRZ?=
 =?utf-8?B?ZGFDVFp3c2FrOFgyeXBkc1lRUkpmQ1o2UytjOUNIR09mNkordCtDcGFLNzIv?=
 =?utf-8?B?YlJRbmxyMjQ2cEhEMkpHcUlLMnFEandCcUZkRHQ3TzhxNVR5N3BERm9OTGhm?=
 =?utf-8?B?cng3TzNkeHd0YUprTWdEaTJ6bVY3VzB2c0VCRVdsVFlId2tQdm1jSXRWK25P?=
 =?utf-8?B?MU5IZTBoV1NIdWl5aFlqS25aQ3U5aXJNWGFQZEoyUGN1dURYKzNxMUg2T3o3?=
 =?utf-8?B?SVpQSHhqd0ltR0RaMzFhVzBMVE1yS0Z3OHZRTkRibjN0R04rNmVETy9VK3hn?=
 =?utf-8?B?ZjBLNS9FWXNhdVRTZ0YrUnZFR3pwVFFwRENWbVBtbTRYWk5tZGJUYUZNY3Fv?=
 =?utf-8?B?S0xWQ3BncFJjZ2VUM2I5b3hWNzIxV1U3VGV2cVVNbFhBeFN6ZkhKTGpsWlNJ?=
 =?utf-8?B?TE4wWmoxTzgwa3djMVVZdGVHZ0RNRnN4a0ttbHdsbzFrSVE2QVVHcVhab1NZ?=
 =?utf-8?B?RUh2SmlVUGdIVkFPSkRjeWE2N0JFVTZFanRibUlQYWExN2psU3BuWGZYSm1K?=
 =?utf-8?B?dW1YSFNpSGdqa2l4NE5Ba2p2Q1hQK3gxWlVQNTRmdTVwcHFKbEF2QzRnbWcy?=
 =?utf-8?B?bzU3TDNiZFpCQ3YzTWFSZnFkUFJmR0prcTd0K2JSZWhtbEZWaGNhTjJ6NkpY?=
 =?utf-8?B?MFNqb09wQTFiV1pEb05CalFDVnlZTitpN1BrVE5nVzcyMXZyVitGVUdZUDJE?=
 =?utf-8?B?U0U5aTBqMmNsKzJDR1RZWUo2QnRYUmVSRkJnZFFqOVUxS1ZIVzN5Wjl3c0xh?=
 =?utf-8?B?VUwzOFM2M01qR2xGVVlqY0lHeDA1YjNDMk9mN2NKd2R6L1BCUFN0R2RmekFx?=
 =?utf-8?B?TGl2TURFQVdSRDRibFM4RWI0VGFiTmtldlBRbVRYODYvaGRBekNSWmxuWEVk?=
 =?utf-8?B?a1F1T0tBTTErVk8zSWNaKzNtSHZvbDVvZzZ2NGhRaEZ0YUZXdTJUWXNybk5P?=
 =?utf-8?B?YVRtamNlOHlmWTVPNjNNMGNiMjNpOGZMZzlNa3Z6aFQxUVhsRFNDM09tbEhS?=
 =?utf-8?B?ODlvdU4weFZFcDZlRXNiaTFuMTY5OURMdmhrR2ltTmZIYVAwckR1ZzRyWmZJ?=
 =?utf-8?B?WlNxc3NHZWtxMjY5ZEhHWSs3L2ppOStJZkJpUDRFNXlRbEhyQS9aQ2NCMWQ0?=
 =?utf-8?B?UVdrRjRjbkYwd1hlRFhVLzNSNkRwRWJPQWUzZ0Vsd3h6ajJlSE1UQkhmLzVo?=
 =?utf-8?B?WG9RR1JtdDR2bFdCeHFjN3poUHZLVktaR0FwOFVmbFhpb1FMYjA3cmgzenRu?=
 =?utf-8?Q?YDel7fnVj5U=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ekw2QnVGWlJyak5uWVo3V3pRM1V6TTF0M2NWdHVLK0U2MS9yUjJOTm1laW5G?=
 =?utf-8?B?dDZzSUZUWHNVSDBWYzh2WWVyRXVtOFNtbjBlcjBjUW1yTkFWcUVqdUUxeEVI?=
 =?utf-8?B?SGg2eEdIVm9nMCsvc1ZKN2pTeGk3N3dlTXNCT1Y2amFNeDJielh1b0ROVGRp?=
 =?utf-8?B?OFFyVUxtcGZXMUdjSnVUVkpwQkRtTEpnTDh4d2dwbG45d3R3Q1V3K3FmVDhI?=
 =?utf-8?B?Z1RiaXptaTBRRjdDUndLbUJyejlMRDRWWVFCWDZmOFdnRUNGK1lYK0NwQW1J?=
 =?utf-8?B?UERLS3BrTWRwVzFmajdtdktWdHNuOXFtTzJpMlBBYkc3eXd6ejhCMjI5U1Nr?=
 =?utf-8?B?V0NwUkk5S2dXcWFEWDJ3ZlJTUEJSNWQvci9kUUtXdHZieXNNc2NWVWpsZFQr?=
 =?utf-8?B?UkRVQ1hzelBWOWRWYTFFRWlxa0xKcE9xRGltU1FPMTBWc0NyZyt3NEhFc0Fk?=
 =?utf-8?B?aXNzanRYeThucllEdmliNDVweWVtUm5xd0hEdnhaZnpzRzNQWWRYMTZDeWpE?=
 =?utf-8?B?SmErdlVYaXVtVi9ybzRtS0JGaDR6cUJTaXF4emExYW82ODRSdHZpdGRqRzhT?=
 =?utf-8?B?cERxdmFjampqWnZERDc1RDh3dGNDem5XSmF2VlgycThnQ09ucFhsd2k5QnNT?=
 =?utf-8?B?QUZxSTd1QlZ0ZUIxNS9ZTW5Sa1B4ejdwTWNqVUJnRE53RENLNVZnayt5c1Uw?=
 =?utf-8?B?T210bWgrd3I2NkZYc3UrbWt5QkxaUnhrRlZSTmNXUmErZVN4UHNrUExCT28x?=
 =?utf-8?B?NUsvU09GVjNyblpFVnkwcUxyaHBwbi8za2lYK0xPMTA1NExQNitCeUEzVEdM?=
 =?utf-8?B?OU4ydDhqSENSdTZJd3ptQmRsTnFuRTdzaGNDYWtlbVdsOTVobW82Y1E1cER6?=
 =?utf-8?B?eHpmdkx4QlJpczBxSnBqcm1HL1RHMzZNSGh1akprWXBLODNtWTYrOTc0bjN5?=
 =?utf-8?B?am90WXJ6SzQ3TlRjK3pCcmpZVVN2MEovT2tqNTZHUmM0U0hBdGlvN3RRQkV0?=
 =?utf-8?B?OHRYM1NjNXBhZmhLVFNrcTlCR24wdVZ6Wi9nWFoyNkR0cWs3ckZiTHZDem9h?=
 =?utf-8?B?YUVRZlp6aG5KdnN3MnV2YzZtdllMK0lrcGVmbDVkK0ZYMWxsTm1JU2VUR204?=
 =?utf-8?B?T21kSnBSRjNwNld0RU13bXA0L01MN0plNnM0Z2xFWDFOMUI3MFFwY0lESnFC?=
 =?utf-8?B?TlArTWl0elJCOWNyRHg1dGkzTVZmVHJrWGUxWUcyLzlxRklyenNXZy9uYnR1?=
 =?utf-8?B?V2tpeFRMZThtRG8vb0E2VFo3TWdxWDJUTHFadUh0NVVHTG9wbm1nVk01TXpO?=
 =?utf-8?B?Mld5dkZURURiZGRXY2p0bWxuL0liSW14MUpjS1NSdHRNN20zWDBybS9TZlUr?=
 =?utf-8?B?emt5Um1PVGxHRXRpa0c1Z3MvUjVPYW9sSFB2RE10cnVieDFTTGE2OGp5bE8z?=
 =?utf-8?B?YWVSdTlOck5wOERnMFlCM2FHYzNGUDhtNVN1cFM3eU81eFp0NGt2NkFKYkMy?=
 =?utf-8?B?cm1HNFhWTkxwUTJ6OVpSMjlhZXFVQ04zYWtENU5ZdEFyWTVyVWlsYit0WXpK?=
 =?utf-8?B?UjlBcEViWXpWRXh6SEllcldMZUhxRUI4bi93MnlZYlAwREtONFJ6cG9HL3RJ?=
 =?utf-8?B?WWJDcnlPcGtONDNSMk1DZFh5ampJTlZ3OVJMNHM4RXBLcE51aUdrNEpNMGls?=
 =?utf-8?B?S0dpUGxyeFdudk5FNHhFdGFoN0hKcVlocFY1Qmt6eFVZVUQwZHBvSFJ5SVFi?=
 =?utf-8?B?bUhPK0tKcXFXN2JWOVVFa1FpTWtFcGpyeE45S3A5c0tFODJDWDlFRHNOWXJm?=
 =?utf-8?B?S3Yzd2RmbmppWkNtNUpkeE1tdVE5L2ZwdjErQ0NFOHNrclh0a1EyM0Z4cVR5?=
 =?utf-8?B?dnplVkJTNCt1WkVoOFF5YWpITjNMTTcxV2dtYVFXUm5QdnpNYmQ0SXkvUXlL?=
 =?utf-8?B?SUNoUDJzR0hxWmVtUnZYcUhVYVJMQmxXSG5yNHlCNHRCQ0xWWXBEQWE1L0tX?=
 =?utf-8?B?MDFmbEpYS1lVenBNaU0rVTd6dTA3Z09GQ3VxZGYxT0pHYmN1b1pjcDZpdW16?=
 =?utf-8?B?Zkw3Y2t6VEV5Tlc2a1k4VWhqZEFDaDhXeDN6OHdValJ1ZVlzSnY3R0prQkYr?=
 =?utf-8?Q?AP+PoRcnXx7QekpUof0FqkYiN?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: PmZQfVmR17NM85p2F31Xr6ci3O4rCSc9wQFTIJqhBWTsp45krq8dIzqbJ89WqL6fZSwis2chcG0SOShQ80HQEzX5Yw2M+EnQUfQQp24TvdF3cW1WOo4UzdtM8kGpnnwzjCEhwpWc390uSky7qDKVupFnN00Q53F7QZ/QZ8W0/8rVv6RHS3IM6k8HqUMKd4f96e/FwX6Dye4jd9Dml5uSF9TlqSxuJdVbi8b8U17W3MdGy5LQL+fW6oElvOYpdRUb/j/kQrvH54C/0nCsJti6qkco5eYPTX9TqcEy3wOtdypRw7ZVhp7EXFMZaC9IyM4lsQ8JMOhZafc5jXYEodUPEy4p9/KembrIxS0cxBvTxx9FqITtUdUg8IqQLV/hX6geI56vnd47aK5T2gPZW+c0mX7Oae68bOyqbgJD99HXaTs+k1OROib9N8zJE9Gx6loRrA+BiK9+3ehEY+FkvjCV/X9tF06rxB2CBOXwaF9y+f/3TL7oF4xfN+8PMo0mhdInPgX1Ww6mnL4hIX1lfKVwc+20+glbU8fMz1Zj/slKL7KJLCLGENrD8ygtRJbSmbbQB0ZdTM767ruWhkEYzpRQSG+DHpDtg8e56M8WOB+eZMQ=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f2523e44-7402-484c-a11b-08ddd0fbde7b
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Aug 2025 13:03:54.6222 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: O2Es7EAOBG1lyVwihc4gvRRlUYGiI3CmyfcemqBA8ygZbl9jC9eenrHjovF273WUtLjFdmgJyIHJFeuY5aWXww==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR10MB7189
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-08-01_04,2025-08-01_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 bulkscore=0 spamscore=0
 mlxscore=0 phishscore=0 adultscore=0 suspectscore=0 mlxlogscore=999
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2505160000
 definitions=main-2508010099
X-Proofpoint-ORIG-GUID: CyePXFWn1_-LGSF56cDps2usWo-AQm4z
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwODAxMDA5OCBTYWx0ZWRfX6/g2WxC3g9IV
 KLENMju0t6bnk6gpySXWajQThG9G8+7vB76jqIJOXHNFb8yc2Jz4PIBlThWTzieu1kO1rSojCsv
 6TyOfrg/+bnA5a1sunHIA2VB8jvPhBs2e6NxODMqoB7hGq9tfsv/CTU+vjQ8wQu9rWOhQ+iPBUl
 1SU8Q7TlC1TRF2rj38HDJzZiIT+AroVyumYh8uAg97clHFiI7k1PC47DLD5qLvraA6yR4167jmT
 EQm6qHY/KTl4RzJnZ6FJpGMxrCWRksMOwHEzUQdA6g1diTDAt7jpeP6q5JrKy+vKj58VjQKutQ6
 pNX4I1hwzLmKizQwP7eVXrPMQta21ZVsV5OMJ0WhZWYUD9BXg0n4C+zL1cx2aO9nNmaqY1R7Y4T
 r8qtb0+i5OwNxMnVcn1wKwL8TdpE13rNgZCUX4yurLI/dNscPxt7MWnkQH+Uh94voDUaImEp
X-Authority-Analysis: v=2.4 cv=FvIF/3rq c=1 sm=1 tr=0 ts=688cbb3f cx=c_pps
 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:117 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=wKuvFiaSGQ0qltdbU6+NXLB8nM8=:19
 a=Ol13hO9ccFRV9qXi2t6ftBPywas=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=2OwXVqhp2XgA:10 a=GoEa3M9JfhUA:10 a=mDV3o1hIAAAA:8 a=yPCof4ZbAAAA:8
 a=Guy5k9GGGId-dUPdtb4A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: CyePXFWn1_-LGSF56cDps2usWo-AQm4z
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 The development of GNU GRUB <grub-devel@gnu.org>,
 Alec Brown <alec.r.brown@oracle.com>, christopher.obbard@linaro.org,
 jan.setjeeilers@oracle.com, mate.kukri@canonical.com, pjones@redhat.com,
 lsandova@redhat.com, mlewando@redhat.com, ross.philipson@oracle.com,
 93sam@debian.org, phcoder@gmail.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gTW9uLCBKdWwgMjgsIDIwMjUgYXQgMDI6MjE6NTBQTSArMDEwMCwgRnJlZGlhbm8gWmlnbGlv
IHdyb3RlOgo+IE9uIFN1biwgSnVsIDI3LCAyMDI1IGF0IDI6NTfigK9BTSBBbGVjIEJyb3duIHZp
YSBHcnViLWRldmVsIDxncnViLWRldmVsQGdudS5vcmc+IHdyb3RlOgo+ID4KPiA+IEFkZCB0aGUg
ZnVuY3Rpb25zIGdydWJfc3RydG9rKCkgYW5kIGdydWJfc3RydG9rX3IoKSB0byBoZWxwIHBhcnNl
IHN0cmluZ3MgaW50bwo+ID4gdG9rZW5zIHNlcGFyYXRlZCBieSBjaGFyYWN0ZXJzIGluIHRoZSAn
ZGVsaW0nIHBhcmFtZXRlci4gVGhlc2UgZnVuY3Rpb25zIGFyZQo+ID4gcHJlc2VudCBpbiBnbnVs
aWIgYnV0IGNhbGxpbmcgdGhlbSBkaXJlY3RseSBmcm9tIHRoZSBnbnVsaWIgY29kZSBpcyBxdWl0
ZQo+ID4gY2hhbGxlbmdpbmcgc2luY2UgdGhlIGNhbGwgIiNpbmNsdWRlIDxzdHJpbmcuaD4iIHdv
dWxkIGluY2x1ZGUgdGhlIGhlYWRlciBmaWxlCj4gPiBncnViLWNvcmUvbGliL3Bvc2l4X3dyYXAv
c3RyaW5nLmggaW5zdGVhZCBvZiBncnViLWNvcmUvbGliL2dudWxpYi9zdHJpbmcuaCwKPiA+IHdo
ZXJlIHN0cnRvaygpIGFuZCBzdHJ0b2tfcigpIGFyZSBkZWNsYXJlZC4gU2luY2UgdGhpcyBvdmVy
bGFwIGlzIHF1aXRlCj4gPiBwcm9ibGVtYXRpYywgdGhlIHNpbXBsZXIgc29sdXRpb24gd2FzIHRv
IGltcGxlbWVudCB0aGUgY29kZSBpbiB0aGUgR1JVQiBiYXNlZAo+ID4gb24gZ251bGliJ3MgaW1w
bGVtZW50YXRpb24uIEZvciBtb3JlIGluZm9ybWF0aW9uIG9uIHRoZXNlIGZ1bmN0aW9ucywgdmlz
aXQgdGhlCj4gPiBMaW51eCBQcm9ncmFtbWVyJ3MgTWFudWFsKCJtYW4gc3RydG9rIikuCj4gPgo+
ID4gU2lnbmVkLW9mZi1ieTogQWxlYyBCcm93biA8YWxlYy5yLmJyb3duQG9yYWNsZS5jb20+Cj4g
PiAtLS0KPiA+ICBncnViLWNvcmUva2Vybi9taXNjLmMgfCA2MiArKysrKysrKysrKysrKysrKysr
KysrKysrKysrKysrKysrKysrKysrKysrCj4gPiAgaW5jbHVkZS9ncnViL21pc2MuaCAgIHwgIDMg
KysrCj4gPiAgMiBmaWxlcyBjaGFuZ2VkLCA2NSBpbnNlcnRpb25zKCspCj4gPgo+ID4gZGlmZiAt
LWdpdCBhL2dydWItY29yZS9rZXJuL21pc2MuYyBiL2dydWItY29yZS9rZXJuL21pc2MuYwo+ID4g
aW5kZXggMmI3OTIyMzkzLi4yNThmOTE4OTMgMTAwNjQ0Cj4gPiAtLS0gYS9ncnViLWNvcmUva2Vy
bi9taXNjLmMKPiA+ICsrKyBiL2dydWItY29yZS9rZXJuL21pc2MuYwo+ID4gQEAgLTQwMSw2ICs0
MDEsNjggQEAgZ3J1Yl9zdHJ3b3JkIChjb25zdCBjaGFyICpoYXlzdGFjaywgY29uc3QgY2hhciAq
bmVlZGxlKQo+ID4gICAgcmV0dXJuIDA7Cj4gPiAgfQo+ID4KPiA+ICtjaGFyICoKPiA+ICtncnVi
X3N0cnRva19yIChjaGFyICpzLCBjb25zdCBjaGFyICpkZWxpbSwgY2hhciAqKnNhdmVfcHRyKQo+
ID4gK3sKPiA+ICsgIGNoYXIgKnRva2VuOwo+ID4gKyAgY29uc3QgY2hhciAqYzsKPiA+ICsgIGJv
b2wgaXNfZGVsaW07Cj4gPiArCj4gPiArICBpZiAocyA9PSBOVUxMKQo+ID4gKyAgICBzID0gKnNh
dmVfcHRyOwo+ID4gKwo+ID4gKyAgLyogU2NhbiBsZWFkaW5nIGRlbGltaXRlcnMuICovCj4gPiAr
ICB3aGlsZSAoKnMgIT0gJ1wwJykKPiA+ICsgICAgewo+ID4gKyAgICAgIGlzX2RlbGltID0gZmFs
c2U7Cj4gPiArICAgICAgZm9yIChjID0gZGVsaW07ICpjICE9ICdcMCc7IGMrKykKPiA+ICsgICAg
ICAgewo+ID4gKyAgICAgICAgIGlmICgqcyA9PSAqYykKPiA+ICsgICAgICAgICAgIHsKPiA+ICsg
ICAgICAgICAgICAgaXNfZGVsaW0gPSB0cnVlOwo+ID4gKyAgICAgICAgICAgICBicmVhazsKPiA+
ICsgICAgICAgICAgIH0KPiA+ICsgICAgICAgfQo+ID4gKyAgICAgIGlmIChpc19kZWxpbSA9PSB0
cnVlKQo+ID4gKyAgICAgICBzKys7Cj4gPiArICAgICAgZWxzZQo+ID4gKyAgICAgICBicmVhazsK
Pgo+IFdvdWxkIGl0IGJlIHNlbnNpYmxlIHRvIHJlcGxhY2UgdGhlIGFib3ZlIGxvb3Agd2l0aCBh
Cj4KPiAgIGZvciAoIDsgKnMgIT0gJ1wwJzsgKytzICkKPiAgICAgaWYgKCBncnViX3N0cmNocihk
ZWxpbSwgKnMpID09IE5VTEwgKQo+ICAgICAgICAgYnJlYWs7CgpNYXliZSBpdCBpcyBzZW5zaWJs
ZSBidXQgd2Ugd2FudCBidWcgdG8gYnVnIEdudWxpYiBjb21wYXRpYmxlIGNvZGUgaGVyZS4KSG93
ZXZlciwgaWYgeW91IGNvbnZpbmNlIEdudWxpYiBtYWludGFpbmVycyB0byBnZXQgdGhhdCBjaGFu
Z2UgSSBhbSBtb3JlCnRoYW4gaGFwcHkgdG8gZ2V0IGl0IHRvIHRoZSBHUlVCIHRvby4KCkRhbmll
bAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1k
ZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
