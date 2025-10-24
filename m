Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1F147CCD1BF
	for <grub-devel@archiver.kernel.org>; Fri, 24 Oct 2025 21:22:46 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vCPEd-0003Dx-0J; Fri, 24 Oct 2025 17:22:07 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1vCPEb-0003DN-1f
 for grub-devel@gnu.org; Fri, 24 Oct 2025 17:22:05 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1vCPEY-00008i-Fh
 for grub-devel@gnu.org; Fri, 24 Oct 2025 17:22:04 -0400
Received: from pps.filterd (m0333521.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 59OINH8I011567;
 Fri, 24 Oct 2025 21:21:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 corp-2025-04-25; bh=5XYy3ys4e48/sdPGhZzt6KjqxOgVBAr4A0Lrvo0AfI8=; b=
 PgrP1cRTP90u4toOZd4nExu8ziSi774djCjtRY1fqups8CJtiUmH2YOFhihUFN41
 imyGBeG0nSZLwjsSRJ0VsclN1e6R8YVrtdnmdfJrJHjmysRpebb/JteDJvOqZbB+
 0q8hyAubPkvCSwLEH6tEUzrDFuUpDXKOngF2WY/JzCqNaRRu9KYtdQ6qaInMtanc
 JPHcNPu2PP8iafbOswAOqlcdvy6+wYx294gtRV626OW11cgbmabZKEzkpuDhAn4K
 e4IwjqCZgdXWi4R+hVudHF9UkUg05umGNVsIyIXMxcHENVSMlWa1i3NEYOmNe0jl
 w/ZR31vchwMhpEe3w7jobQ==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 49xvd0wmvt-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 24 Oct 2025 21:21:57 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 59OJAaCO004481; Fri, 24 Oct 2025 21:21:57 GMT
Received: from sa9pr02cu001.outbound.protection.outlook.com
 (mail-southcentralusazon11013046.outbound.protection.outlook.com
 [40.93.196.46])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 49v1bgd76j-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 24 Oct 2025 21:21:57 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=m3kiY6gciAT6aTCTvD7w2XrnybQkBC/HPeZcSllnAXMyET0zXlygZGSp3A7ncTDIBzMQ+7vxVtrKhJdyCnHIG4MJsNBiKixOXW4hWJTplW5F4HmDAo5495il9cGUNVWhbBEcpg5Sfq1tcNBGPFH1FWUw6aQd1ffJK7kHsmTGQh4C0fo+5urWAiqUO3m0EvUSJT2EFnbMHaPW/2gd2rfpWIMurZ5sLmBWn0eAIAAelRBD7PtYIijYDuGtEzg4GclHAcdqkHWLUcCpUwHxpwXpgrBXGeBXXERyE7oS/v9jnzWsrkI8vbQc6IR/vjy9ovX8qwUlvOdKucFkh7LTltXPvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5XYy3ys4e48/sdPGhZzt6KjqxOgVBAr4A0Lrvo0AfI8=;
 b=Uk4u1gbQxsfd3lgbbcuDh+V+dPR/yX2IqxNwtfyHINm1mu1S9xnBqLTYotDWIppY1IZlkpKUEDTByfErNHhqTk4uiam+nRSn5kol0NcsOyH9wZDi+ZyBRXxaleJtmUyXewSnYDZCj5HTx+Z/n1RIhPlbSn4XgHuM5vD8IV2TWkaZBKUQeEwCqdLkCkwKdSMSSXePKjaIe5mQGFyaS551JX7P2OsjdjNTe8nYggZPTWkxGYqBaAlLTkuKuUSnH4rKZG6CTp+eQsOcNyjaoLPjFAUgwjAaBynbJC0AEwd7hS60qqcJzqf5omvI8ZGlD7Jq4vLM4ziq71ATJDcZzd12oQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5XYy3ys4e48/sdPGhZzt6KjqxOgVBAr4A0Lrvo0AfI8=;
 b=lTXEwjAMyzH5Y689v0E8PR2prmHk1XrRUzAkIdcfm+lY9ulWXtTuuCGcPeIFGbZl0rJNzqGq+h3nyQ464YWfcdJNZVoPbRIMMhl/zBkXtUZW2rbtn34YqkWLovLxIc9opHcXeOIv7hLlf9jL0fGMMWUf71YVsLX2M1/OV7JJm3A=
Received: from CH3PR10MB6834.namprd10.prod.outlook.com (2603:10b6:610:14a::11)
 by DM6PR10MB4138.namprd10.prod.outlook.com (2603:10b6:5:218::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9253.13; Fri, 24 Oct
 2025 21:21:55 +0000
Received: from CH3PR10MB6834.namprd10.prod.outlook.com
 ([fe80::197b:c026:f421:9672]) by CH3PR10MB6834.namprd10.prod.outlook.com
 ([fe80::197b:c026:f421:9672%7]) with mapi id 15.20.9253.011; Fri, 24 Oct 2025
 21:21:54 +0000
To: Daniel Kiper <daniel.kiper@oracle.com>, "grub-devel@gnu.org"
 <grub-devel@gnu.org>
Subject: RE: [PATCH 0/3] Some fixes and cleanups
Thread-Topic: [PATCH 0/3] Some fixes and cleanups
Thread-Index: AQHcRSi+O1ndYoDmfUemvqtWqj6atLTRzOwg
Date: Fri, 24 Oct 2025 21:21:54 +0000
Message-ID: <CH3PR10MB683471044D7F78271CB058B9BCF1A@CH3PR10MB6834.namprd10.prod.outlook.com>
References: <20251024205632.15108-1-daniel.kiper@oracle.com>
In-Reply-To: <20251024205632.15108-1-daniel.kiper@oracle.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_a4de43ec-192a-49eb-8e54-baeb8c71bbbe_Enabled=True;
 MSIP_Label_a4de43ec-192a-49eb-8e54-baeb8c71bbbe_SiteId=4e2c6054-71cb-48f1-bd6c-3a9705aca71b;
 MSIP_Label_a4de43ec-192a-49eb-8e54-baeb8c71bbbe_SetDate=2025-10-24T21:17:36.0000000Z;
 MSIP_Label_a4de43ec-192a-49eb-8e54-baeb8c71bbbe_Name=Confidential
 - Oracle
 Internal; MSIP_Label_a4de43ec-192a-49eb-8e54-baeb8c71bbbe_ContentBits=3;
 MSIP_Label_a4de43ec-192a-49eb-8e54-baeb8c71bbbe_Method=Standard
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR10MB6834:EE_|DM6PR10MB4138:EE_
x-ms-office365-filtering-correlation-id: eec97b0a-3e7d-4547-14ca-08de13435b48
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0; ARA:13230040|366016|376014|1800799024|38070700021;
x-microsoft-antispam-message-info: =?utf-7?B?YVpBUTE0YnJac3k5dEpPWWZncGZhL3FpUzZmNlI2RmR6Tm92SjdseHVwV2la?=
 =?utf-7?B?TWpYNystSFY1UVJSZkV5aGYzVVdPZEFldnF0UkFNS0g5QWt0MVg0MmtjWkVa?=
 =?utf-7?B?TTJpNGhHQjJUcjJLS0FlaWxFbnJycW8weTJGVDN0UVgwNXBzQ1VHWUtQSHFI?=
 =?utf-7?B?Z1RHWHNLRVQwaTl6NXhyNzNtYmdHZTFGTjlSNWhhVGhCWVNJb0JNUUNjYTJj?=
 =?utf-7?B?RUgyaistODdjVDNSTmdIS3BCVTlKREZENGNGcXh2eDlpTW1pZ2lEazM3SXlj?=
 =?utf-7?B?amZBbFRlall5d1JWRForLW1pTGowb05PajhBd1JCVHYxeDFHdU1PSjh0S1pq?=
 =?utf-7?B?ZFJuazJkKy0zN0tXL2x6aTh3UHRXMU5jb2twKy1FZ3ZuZFEzeHZhTkNwT21P?=
 =?utf-7?B?ZC9tWmd6cW42M1dtaUt4cHpqaWcwWEtuRVNBMFFHOEtENE91VVdxTTB0Z09G?=
 =?utf-7?B?NDVFRkV6ckE3dDdpcUQ1RzR2ZExieXhDWlhUcVYvZjZneUZBT3FVc2daKy1Z?=
 =?utf-7?B?OFc1TjhDKy1Ya0JHMHlTVjRkWHdTcWNTNW9qZkZ1NWlzRjI5VGY3WjNlaXNR?=
 =?utf-7?B?WjR4Zm4xdWR0VFE2UWhYL2RvU2N5ZmlIV1h1djVIY3ZYZ2RXaU1uR2R1Zkpt?=
 =?utf-7?B?V2xHRDdQODdtb3FuTm55V3dRTE83RkVNM0tydE1WekQ5OXQvQ2ttL0t6a0pv?=
 =?utf-7?B?NkQyS1NTeFg2RU1INTdUVTc1MEE0TU5xSFl5WGROZkxEZG1TZktlVEdmY0dI?=
 =?utf-7?B?SlhIcHp3TkRRSCstWEdCVXNpUTk2Unk4TXlXVjg5WVViUnRFNXkwU0ZmUist?=
 =?utf-7?B?Mjh3Y3ZiN1hKR0ZYL0lVYWFnZktXQUgxcXpTQ2gwVXBYKy1RcE4xRVRPd0dr?=
 =?utf-7?B?eEx5bzNKZGFFZ205SzhLdThncll0L2F4VEQrLVFWUUNHelc2ODlBNistTmJy?=
 =?utf-7?B?V0FMMG9ydkJGSUU0Q0ZaazA2a3dHTEZHeTlMdFVINnFhU3I4Ukozckpod0Ru?=
 =?utf-7?B?SjZvZmZQTnVFWTZuZTl3djdrRE4wbklZM0tOZE5paXI2S1RTT0lHOElRdklB?=
 =?utf-7?B?OWpjV05kSjVlRkJ4SFJ3c2pQRWhvVXMrLVZzL2lEbmFkNC9SUXhObVVpd3ZU?=
 =?utf-7?B?UlZMWXNjVTZqQkZwUVJWZnJSQm9iUnFIOEhKUDRDZ21ac2FVakhYN0s5T2l1?=
 =?utf-7?B?SGN4TGFiWWZVNkd0MDM4SXNtcjVIZG8xNzZCd3BnMGZweVczWWw4TFVyTU9o?=
 =?utf-7?B?MFRnM0cvb1loMjVueVhYM3Fpc2ZKQmV3Zm1uREZLcXVEZTVkanlRU0Z0V0lh?=
 =?utf-7?B?SVBsbzJ1SGxhaTR3Zms4U1NtbGUxWlJWMHBIYjBOaystNmM0cXU4MVE2TmNO?=
 =?utf-7?B?SThickhSSDh3UE9maEtXWE9lbmlpYy9xbnhHV1dna0hQanN5Znc5WjFEUEJ1?=
 =?utf-7?B?bEhyLzV2T3ROR1lCVG4yUlY5V3o4THd5Z20vQWpKRHJoTEI0SCstM1ZHMHg4?=
 =?utf-7?B?Ukc3MngyajZuQjl3RDFYUk1Sc0dta2tUcXBOMDhkRXpZNzh1UjFES1Rsd3g1?=
 =?utf-7?B?VVp4dThOOVpxb0NjcVZMejU4SHIwSGNDZnBydkE3bmRXdWZKYWEvc0x4Y2Zs?=
 =?utf-7?B?QzdLempXWWV0b2xsUTBkNnpiaTRrVGtYN1F0bGtRKy15VTVSaU56NUY5c25V?=
 =?utf-7?B?QkdzNEo4Rzd3RkxnODRiUmFUZFg1UHpEZGYvSjBmaTZxczl1YUJRYVhqRGxZ?=
 =?utf-7?B?NDZTUjQySTBkbVBRRjlBb05pSTZ6ZkZ0MGFFUS85TXFqbXp4R1FyNjRGV2p3?=
 =?utf-7?B?OHBSNkV4OTZLUHA4dHNGWW1EazRnUkdoTWJoVS9mdjBBUVVGYzhFODR0L1U4?=
 =?utf-7?B?aVNXeXJmM0ozVmUzb3o5TTZUcHNQZjgvdFpUSlBoMUl5QjlZRk1YSE9yOGkw?=
 =?utf-7?B?RDZ5SlgrLThPczZQd21VdEZFKy1oV3h3OW1RenNKdXg2RmpYNHg0M0VnRUJU?=
 =?utf-7?B?bGVlYjRzU2VFbDNydWpsMFh5TSstd09hQ0NZMmN6MjM0Sk1JTE9MREd2OU5m?=
 =?utf-7?B?aWtYZlB1aE5BRmxQTVp0VENSRVNHVkV3Vg==?=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH3PR10MB6834.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024)(38070700021); DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-7?B?c2haRjVWQUJtanMzbVZvUGJQaVVFemU3QWZpYTRQYkVXTHFKZG5yMlJZaTZv?=
 =?utf-7?B?MnZKSEZIU09xTlM1YTRLaDEvdER1aU1OZmV4UDNCT0ptOTcwMGpkNkpEb20z?=
 =?utf-7?B?allSWVozVDM2NlBiKy1vbVVPSVdOVDZEaEVjemNvNHRSZHF2NHk4N3hXeUoz?=
 =?utf-7?B?djNsaWF3VlNmTDNJOWgvZWpidURGNGw4WmZjWFBqZWlyZDV6QzZ0dUhVdkpj?=
 =?utf-7?B?Yk5uaEVKVEwxTzJRcmJEamd2YndDRTNZaGQ5YXh5M1NuSGJCbG40Ty9lUFZs?=
 =?utf-7?B?V0VKNnJpVDNtVElxd1FUTzQvUVhUTkpVN2toRFF1VUkwZzZ2L2wrLXNyYlI=?=
 =?utf-7?B?Ky1jMUR2eW14MXJJT0dUOUJiSTVSeTJ2ckVmSlFpNWQ4b2ZMa1Mxbmgya3dE?=
 =?utf-7?B?WFdWOUl6RkFiVkpHTjFRdTBwcDRGdktLcml6UVNGZEZvOHVXVW9hTjAwTzh5?=
 =?utf-7?B?UklPb0ZRZVUwUWVxNmFDdUVjUnhYenNjOXE3TVRqaHorLWFHb1Rhb0NSKy02?=
 =?utf-7?B?TXNEN09TU0djbUNYRk5MVWhnMWNKMmF5RHpIek9INHR0STlLMjFlME1CeUZK?=
 =?utf-7?B?OWx4ZXFIclBoeVY3em5BeFUrLVZ3Rldub3FKbkNOdC9mdDUyRHFvVjVKWERE?=
 =?utf-7?B?Um12S1R1YXZwWXBrbVJ3cUJqYVJWT2YvWDgyMnZQeE1xUVNhT0dHUXNJQ2xl?=
 =?utf-7?B?R3RSZTFZUnR6U0ZpKy00ZFM4clg3cUtGUHpPVFBHTXlyVnJUZEdlZ0M5RUtI?=
 =?utf-7?B?NU5NL1lOSS9GSHBlYlZmZ3p3L3NoRlZxdGtVVVEvaWhyWWcrLWpiOEZ0REkz?=
 =?utf-7?B?N0crLXBIdkx0bjNmbno5dXdPQ3BWUXJwWVlPVTczbG9HMUtOVWRyY3VFczE3?=
 =?utf-7?B?YjRUYmE0ZkRqSzJXaHRmOU04SmNHOWt4TXY1VkE3NmREbWJWSExDSGthb0cw?=
 =?utf-7?B?d2gxV3JjSXgwUzQxdUlOZTVjSlRCclFHQWREclFYWW83Y0J2NzlYV1JjUGgv?=
 =?utf-7?B?cS8rLWxEVGVjdnJyZjlKVkUvRUNvYnpKbXB3SUdNYndHdEZESlJUMnluRVJT?=
 =?utf-7?B?WmhFRktmeGczdGZqbEJEdkRLdystZzgzQ3EvbnlMaWZ3N2hTV1pTQndEWE1M?=
 =?utf-7?B?MDhWdVdvREFnNWR6MnNHc0F1YlI5RHVsMzhEQmphVFhTL1l0WGdCU2VuL1F6?=
 =?utf-7?B?Q1RCeTNRMVd0N3JmUFVTQkl5Ym1SZ0hzQmVKZ0Zhcno4Rk9PT2ZzT2RDQlJR?=
 =?utf-7?B?dFZ6VnpiSlFjRGpFQkNQZld5cjloaWZXelkvNlR3d3ZralduSXVwM3E1bU1P?=
 =?utf-7?B?Qnk2SG1RRlNiOGlOVU1vU0Y4SCstUFJidk9lQmQ2MDhxN1h0bG1FSHgxdzhS?=
 =?utf-7?B?SGZTZklmWEN0b3c1Y1N2dVRySXZJMkt6TFAzclZGa2Yvb3JHY3B0SmwzdkU5?=
 =?utf-7?B?Z1RyYXYwdndPWTZybHZTeS8wNmh4VS9rYVluYWIrLThFTlJOdkxvVWZ1QkVs?=
 =?utf-7?B?b1FYbHc4NTYrLTgwdnEzKy03bmlFUkVSTWVQdjFwRHdGdXhsUnA5ZnBZQlRw?=
 =?utf-7?B?Q254dlNPZTBVcUpjak9hY0NZbUk2UWRqNVh3bHdRSjhoUHh6R0g1bGxtYVg5?=
 =?utf-7?B?REZMeFh2aEtGd1JKTjltei9PS3FTb2hCeU9iZVFnTG5jVm1qOExma2NUWElr?=
 =?utf-7?B?UklwQVZYSlNWTVNKalJlQlJmT0RpWlFjQ0FYd1dReG8yMzM1amg3Ni9YR29u?=
 =?utf-7?B?YWdKRUZ1WUFjdllWMk5XY3hJWEluVFdsaDNIaXA1ZXhVRkFEaVBmYWdhVFdz?=
 =?utf-7?B?TmtTV0ZLdm43UHlwNlpScGZPVUYvejdvN1dla0sxbk50QjdJR0JlNzhETUcv?=
 =?utf-7?B?d2VxMVhkNUt4b0YxS2VNRjlkNVhRV1hCMEhkMjk5Y1VnbXFCVWErLTFiM1JM?=
 =?utf-7?B?cWRLLzhBemlNL0ZVbGk2SWVITkRUeEFYMElhWistbkxCN09XU1J1WFNqVWtK?=
 =?utf-7?B?dWVzOHN4bVZwczMvdlA0eGZTZlV1bmNEdG56anh0TTF0NGI1Ky1RYTYxTDhN?=
 =?utf-7?B?cDd2bFVjcGYxd2dRRjF6V2wwYnJZQSstbkxleG1tRjlHaDczUysta1dEOExH?=
 =?utf-7?B?Z3NablFOV3RPeEF1cFNhaWNCb00xQ2p0MnErLUFQcG9LSTYwYkJLS1ZScGY5?=
 =?utf-7?B?cVc=?=
MIME-Version: 1.0
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: fkXUREsyY/CfgoGU/sR3rEjjG/iu1wjw0mTpSlkv/3PVWoqqnA/Od25UEB71QbzMgKqGfMi8TGlpY3gskf4NZZU8Rpfh5R+pEg4kTVOUC7wUEopvwJfh61LmfxIraKqfmuGBEhvd82zAAj20DscKce30eyE3DC0EgQgM/H5gIJkuhVXYx/2ICh5nBq1ViMl/YB8ew1hBHsaH3iyyQImBY7PcPxUflAwz9hUc0Tp78J38qnkOi83vnjGXd6cAJjpZI+sKEB6sfY6oTkA+UlX/1CWvxemIhEoojfmkpIAJcEW5BCk2Ig9YQpaHuJWSw6l0CmBqSdY3kF9W5AHeHb3rayNLzmlafledd94tcP90+Fy9bdORDxEeu2XjbeqNVOhk13t+zjB/DAVRy2VfuMwkgy+H0QKOelcA1YWfxG0n24GXJX+TDYBauzO3NkFocSC/y46eGWMloJGcanO6d77lO1ph9aTk0ycMccRJejFDb0SlsmEShAg7G3a67cRgzJa/HuEsXvdZ5eTUzYiWmdMm5LK/oWZ7xEVHI3xU+ykxXXB0Hh78xe1LieOmjdEuNWMQrWWR2feA51HQu7DYbgnc8uw8WyW9wQclyHDoV1g3hzo=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR10MB6834.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: eec97b0a-3e7d-4547-14ca-08de13435b48
X-MS-Exchange-CrossTenant-originalarrivaltime: 24 Oct 2025 21:21:54.8209 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: eSoRiAuj5Uam/AN8urqM2J81/x2RW+Ojqfk8k11F3ed00qhLiWavvOuL+XDYHQpvVsUBUnEO9o6yp2RmX4CYCQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR10MB4138
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-10-24_04,2025-10-22_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 malwarescore=0
 suspectscore=0 spamscore=0 adultscore=0 bulkscore=0 phishscore=0
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2510020000 definitions=main-2510240193
X-Proofpoint-ORIG-GUID: QD_dk5N7xg6byOnjc14acfINswWsYjL3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMDIyMDA3MyBTYWx0ZWRfX/TP9Iurxg9HP
 vk7EP/jgoZXOrnkSdAfQQHvz7Cvt1khj5YV423zOTUArsFJoohIU7x86N12TcXYuyiaOjZUfBxQ
 GxF4ceXoUXWqt133RlZ2teq6iQbYO3Bv19ib8ISboRhALkZTWeZ6G9Vg4g+oAQmUON96gweKpu9
 IsxaEfBYwZsyjk4y2YXQsdaHkB0P64XdN/eCX7fEuK8HNRgyBkEKnJB4gRrlimfDUaMFOvRc/u4
 c/s+0vJKjZeFGIcEujAQerzxUJ34Qhg8xjI540BoJHiGMmxieLzqNuJ2yyWi6KGW+/4LcGEHR54
 WS4rjDaOa/6Gq8bNBkM9r30fgm2Vhf2wMEHm4mn4X5OlrpWipIlnc/VqINNKeRvkJwAc6aEqrSp
 rWlW6b3nG2abam0TaWPUUxmfAJh3qg==
X-Proofpoint-GUID: QD_dk5N7xg6byOnjc14acfINswWsYjL3
X-Authority-Analysis: v=2.4 cv=D9RK6/Rj c=1 sm=1 tr=0 ts=68fbedf6 b=1 cx=c_pps
 a=WeWmnZmh0fydH62SvGsd2A==:117
 a=WeWmnZmh0fydH62SvGsd2A==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=wzW8d0FwaosA:10 a=YU3QZWNX-B8A:10 a=x6icFKpwvdMA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=yPCof4ZbAAAA:8 a=mQvHCebiAAAA:8
 a=mVtQ1iexPIDQOgKXMLMA:9 a=avxi3fN6y70A:10 a=wsrb8zZI_WQ3QAEBCXTy:22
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
 "phcoder@gmail.com" <phcoder@gmail.com>,
 Ross Philipson <ross.philipson@oracle.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

CkNvbmZpZGVudGlhbCDigJMgT3JhY2xlIEludGVybmFsCk9uIEZyaSwgT2N0IDI0LCAyMDI1IGF0
IDQ6NTYgUE0sIERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+IHdyb3RlOgo+
Cj4gSGV5LAo+Cj4gQXMgaW4gc3ViamVjdC4uLgo+Cj4gRGFuaWVsCj4KPiBEYW5pZWwgS2lwZXIg
KDMpOgo+ICAgICAgIGJvb3RzdHJhcDogRml4IHBhdGNoaW5nIHdhcm5pbmdzCj4gICAgICAgbGli
L3h6ZW1iZWQveHpfZGVjX3N0cmVhbTogUmVwbGFjZSBncnViX21lbWNweSgpIGNhbGwgd2l0aCBt
ZW1jcHkoKQo+ICAgICAgIGJ1aWxkOiBBZGQgYXBwZW5kZWQgc2lnbmF0dXJlcyBoZWFkZXIgZmls
ZSB0byBFWFRSQV9ESVNUCj4KPiAgY29uZi9NYWtlZmlsZS5leHRyYS1kaXN0ICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgIHwgMiArKwo+ICBncnViLWNvcmUvbGliL2dudWxpYi1w
YXRjaGVzL2ZpeC1yZWdjb21wLXJlc291cmNlLWxlYWsucGF0Y2ggfCA0ICsrLS0KPiAgZ3J1Yi1j
b3JlL2xpYi9nbnVsaWItcGF0Y2hlcy9maXgtdW51c2VkLXZhbHVlLnBhdGNoICAgICAgICAgIHwg
MiArLQo+ICBncnViLWNvcmUvbGliL3h6ZW1iZWQveHpfZGVjX3N0cmVhbS5jICAgICAgICAgICAg
ICAgICAgICAgICAgfCAzICstLQo+ICA0IGZpbGVzIGNoYW5nZWQsIDYgaW5zZXJ0aW9ucygrKSwg
NSBkZWxldGlvbnMoLSkKCkFsbCB0aGVzZSBwYXRjaGVzIExHVE0uCgpSZXZpZXdlZC1ieTogQWxl
YyBCcm93biA8YWxlYy5yLmJyb3duQG9yYWNsZS5jb20+CgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRl
dmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1k
ZXZlbAo=
