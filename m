Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5B3B7C3ABCB
	for <grub-devel@archiver.kernel.org>; Mon, 16 Sep 2024 22:49:07 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sqKWi-0003TH-W2; Mon, 16 Sep 2024 18:49:01 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.philipson@oracle.com>)
 id 1sqKWh-0003Ss-1G
 for grub-devel@gnu.org; Mon, 16 Sep 2024 18:48:59 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.philipson@oracle.com>)
 id 1sqKWf-0004mt-5X
 for grub-devel@gnu.org; Mon, 16 Sep 2024 18:48:58 -0400
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 48GKA1Pr022225;
 Mon, 16 Sep 2024 22:48:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 message-id:date:subject:to:cc:references:from:in-reply-to
 :content-type:content-transfer-encoding:mime-version; s=
 corp-2023-11-20; bh=1o3SzOiNgF1x1JhtiZ/63qDmhqJR6pldkv72EezoZf0=; b=
 B8Q65Hm3C8qJ1DVoCffTOYKNZM5pS0MJH6zZWkAmcXoubFyyztXIbtOv4F/wefSU
 mwzwYHnveuplt7nlUp3GXDDhXUVPql3JnuvnDhqu+o+AbA5lmcvNxGtdiK1iLvoa
 dc/IMHBgDwoPVGP+8V5S9uIO58shQIH6PS78P30rGX6/fQHKE1TR2eQw9fm6sKn4
 rZ5vDOVLL4M24Y1g9r5YS1wIiVu1msheR1Jg761l3wWjXRqnCGNJE1YcRMY9xPl6
 lYNePLrLyNAG4rqGF2adZLFkWylc9GBf8UgjPIzmhX1nMrOsY3cfflftbzOPOo/x
 uEgV9u15BM37KsesCiqnkg==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 41n3pdmj23-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 16 Sep 2024 22:48:49 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 48GKpXkw010493; Mon, 16 Sep 2024 22:48:48 GMT
Received: from nam10-bn7-obe.outbound.protection.outlook.com
 (mail-bn7nam10lp2042.outbound.protection.outlook.com [104.47.70.42])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 41nyb67018-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 16 Sep 2024 22:48:48 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=F8H0FPX6o+iNEDAKGsBT6EjT1kpv2nSmR0IH5oH86KJJEOAT7NSLPrU3AuPgmy8WurFzLdZ0cwXnie4JkoXplTsaNc4wK8P8eNEmOra6KYliOBim1dLZ8ShNNXKrTxIFawjipfvK1FiYebtuBRcqfi+nmRi/+qvnJnjv1/WhuNoiGA8qU/M1oKcETK3iHKTsd8u8mEAlvxF7jZqTdJ/HiRFghJsQ1qx0ao6lfAL7VHUt1LSRWOUespSjjz7jSZfjmVRVX3+Bw2cuyEKOrCygURM+Vo73T8/3KEGCPuTXyjE62ZTR/PaGKkxQR5nKLKlVU1sSxJRJax2kE5eli0Qhrg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1o3SzOiNgF1x1JhtiZ/63qDmhqJR6pldkv72EezoZf0=;
 b=ZLPKwWieJBEBYKNCK3r9uq9o44kVCOSOVtzYe3PylRORkmie7rVgpNAo2LvIa6ahmXq3rG5nYMNMDNYNI/gan/R3iN9FTu0rimj4R90Fy5Y8C3VarvE1HZEGZs9uAJAuntxjB19FQpQ+v9+i65VI+pUUnFmc3MrcWXsHUzXQMZzSIig6VJ5F+jVt0/v1yaKgnCAUuJxBuiVUFgej4oU2GjI5CmjF11cBzyVXcPxUS8wft1W9ZVWLQbMmUpnqFPFyMkujHc9s8vwxfQyeytQLwKeLV3X/9EDKal/2xo0lKenuZYGAyncjSfCMSCSYFy/CG0KCCHKNFoh3wiWw+tk4jQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1o3SzOiNgF1x1JhtiZ/63qDmhqJR6pldkv72EezoZf0=;
 b=dh9UkE0vJ36c1l7CCRJofyx1rFvpLdZ6aETl8wC8J+2pu8b0zna+E+pXR6leLdAIYbaZUqkhTJDo57yVwnw5HaNQVqdNwPhAgbbzZvVYtWpKImSqaqu9ERLwBMH90kGjYWZ+5f/ewAMdrzZ6T/Iqpu2cblfyJI/wK0xOGHsCtHY=
Received: from DS0PR10MB7224.namprd10.prod.outlook.com (2603:10b6:8:f5::14) by
 BN0PR10MB4918.namprd10.prod.outlook.com (2603:10b6:408:12e::9) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.7982.15; Mon, 16 Sep 2024 22:48:43 +0000
Received: from DS0PR10MB7224.namprd10.prod.outlook.com
 ([fe80::c57:383f:cfb2:47f8]) by DS0PR10MB7224.namprd10.prod.outlook.com
 ([fe80::c57:383f:cfb2:47f8%7]) with mapi id 15.20.7982.012; Mon, 16 Sep 2024
 22:48:42 +0000
Message-ID: <2418802e-5425-487a-b6f0-73281ca89f6a@oracle.com>
Date: Mon, 16 Sep 2024 15:48:40 -0700
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 04/24] i386/memory: Rename PAGE_SHIFT to GRUB_PAGE_SHIFT
To: Sergii Dmytruk <sergii.dmytruk@3mdeb.com>, grub-devel@gnu.org
References: <cover.1724676214.git.sergii.dmytruk@3mdeb.com>
 <2417c2dad9692ab922ccaf7c01809cdc2eb8bcc7.1724676214.git.sergii.dmytruk@3mdeb.com>
Content-Language: en-US
In-Reply-To: <2417c2dad9692ab922ccaf7c01809cdc2eb8bcc7.1724676214.git.sergii.dmytruk@3mdeb.com>
X-ClientProxiedBy: SJ0PR03CA0142.namprd03.prod.outlook.com
 (2603:10b6:a03:33c::27) To DS0PR10MB7224.namprd10.prod.outlook.com
 (2603:10b6:8:f5::14)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR10MB7224:EE_|BN0PR10MB4918:EE_
X-MS-Office365-Filtering-Correlation-Id: 712bde8a-d18a-4826-8241-08dcd6a1b6e5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?eUdJQWJPbS95Vko5bEVWZHRMQ3kvTTR5L3FuSTdoTWFOeDNodmhTOHBwNGRn?=
 =?utf-8?B?RkxIWEdpSExaVUlWY1FNUkhneit0WFVzYnZtWktqd3JnMW1EdFVzMzVtd1kw?=
 =?utf-8?B?RVhwRlVlRnBJNFJmVG1OcGZZcElZYmpsQVhyOEtMNzRtRTFCcFBLWlNFbzQz?=
 =?utf-8?B?WmhsUWZJdUY5dGJnU3ZrRk5kTWxVL1dleERGR2kyeTVNRmZvK1lQZzNDVGkr?=
 =?utf-8?B?emUvNGljT1BrTmNKYWs3SURTcU9GOHZOeFB4Y0JTck4vSUtEMmJlemJudnVL?=
 =?utf-8?B?T1lLbXJqSjlNYW1FcVpsY2NCZUNWSkMydWkrcHQxTk1iWGUxUVJ3SnF1Wms3?=
 =?utf-8?B?OGhpMHA2UXNhbVcyTmY1OFNFdnFkZm51d1FJL0h6eEhnVmsvc2ZSQ1hUYldi?=
 =?utf-8?B?TnE3dldwTUdNcXluS3JCSnk2Qm9SdTRxUUc0NVduWW5MUVBJN25jOTRLbXQ5?=
 =?utf-8?B?NDNsc2NLcVhFQjZqYjVEREx4RVFqY0ZiamxoVU1RVDRFbk5KaTVIcmREVXZi?=
 =?utf-8?B?bHhzUlQyWGZZL0dqemVSZ3lFNm9JZElFVkt4RXFrN3I5d0MzNWJqZWwveCtR?=
 =?utf-8?B?Z0ZPbzhpS0pjRXlHTTM2MFFXVS9udkxMb3l6c05TZ3lpenU0VVBGWHNOSlZj?=
 =?utf-8?B?T2tLYTNZVlJHUTRBQk82TnVQQXhzLzM5SWFidTRvZ2x6OHkxUk1iTitKckpK?=
 =?utf-8?B?WUUyYWpEVVlvZGJZSFMwSkR2MElIekxxTDlmNDFCMGNmMTBmTE5nQSt3MU53?=
 =?utf-8?B?bHBCWFdHcWJxZHVSbEc0cVh5cG5ncHpHdjZwMS9qeVFhYW9ONnlNTTd1QWtD?=
 =?utf-8?B?MGp2M2xlSU14WW9Id291dlRBYU15OGFMR3pob3BnWjArZHBwbG13clg5cExx?=
 =?utf-8?B?d0tzenlmQnJMSWFyVzlPSEM5eG1XK2dKY0h0Yld6TFlxS0RBdFowVEI0YmJu?=
 =?utf-8?B?M2Q3K3B3L3JBaEpzZE82aVlDc0NxRERmaCtvUWxLSzlqMTNHOG0ycUVRYmhT?=
 =?utf-8?B?eEhEc3Y1WWNjZVo2Zk54eGJ2SU95QmJjb3BiNmdLVUkzdkwxTHJQREZCSHFZ?=
 =?utf-8?B?Ui9INU1OYmlvcVN0LzkzMHJVOVdzRFVaL3YyMDFCSVJKb2s3VUJ5SkdrL2p1?=
 =?utf-8?B?azFoSUxQRndTU2pHTWV2bWdIRWxya1ZZRklYRTRIcW83SzFYdHBHdmo1Wi9t?=
 =?utf-8?B?a0p1eXMvSy90MHFaQWtKRWEzNUFUeGNzNFlleFhWZkZIL2M5ME5uQkgycll5?=
 =?utf-8?B?ZXV6SmVOMEJqdzNTeGpaYVhMNG5OWkFjUVJyV0t1b0xNZU9LeTFFRXAxU1ha?=
 =?utf-8?B?WTZTZS9PajIzNEl1RmZKdGdmeHE5NlJRRlRwV05nTWxVUjZNT3FCN0JTMzJk?=
 =?utf-8?B?Y3duTUJCZnVtdGo0VE1DSmxUSHY2TUdxL0lVV2Y2VjRDWG8vVDA5ZE0wTTRC?=
 =?utf-8?B?bm5PZVNqSGI0UEpEd0pnQ3VBcFNUUEhzTU5jYlZtd3dNeno3WCtvLytGaUVD?=
 =?utf-8?B?TGMxTXYrdWQrWjRuaVNZYm8waDNxSFA5Z3RnckZtYTRxYVpqTjBCRWFqK20r?=
 =?utf-8?B?MUJ6VXIzMGZubkNlajRSMnkwWVdNUjFXUlBVVnp2YmJkVXR3UzdzMVU4Qzl5?=
 =?utf-8?B?ejFNeGkyMEIxZ3F0d3h0NVRhVG5rSnhMdkNlaFQ3aFhuTEh1bmRvUjh2WVZW?=
 =?utf-8?B?YkxjK2lqUFZPQ2RwWkJ4RXVqamZuOFltdlBLS0hnMWpCRXRJUi8vU3IrZXhT?=
 =?utf-8?B?Q1dtc1FiWGc2THdVMEhDa1BheHVBR0VPVXBZYUJaaFR6TCtrLzNzc1YxaDhI?=
 =?utf-8?B?TW5DMmhQTndwREZNMEFjdz09?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR10MB7224.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZWFIdzJza256TGwwcFluWHNwWG9IeGJ0ODBHcGZwcjF3cDI5bUtXc0JReGdU?=
 =?utf-8?B?SnplbmRTa0hZK1pZREVmQWNpcXpabGVINzQyckFsTGErWFR2ejBHRnZQY0Q5?=
 =?utf-8?B?L2VSTmFmNGt1ZFNrdG1SeUM3ekpiUUZWRVpFc01OZFlWSGluVkU5WEtlR2tj?=
 =?utf-8?B?ZVFnNy91enhWZThUVUtXR3BjMzN4VHBwaXppbGpHZEVabmtldTluQ3JVMTNn?=
 =?utf-8?B?Rnhtc1NIMXE0Y3loOHBrWDlVcDBJeFZWYUtka2xuZnNSTnJBbzROUkZIcGxv?=
 =?utf-8?B?Si8yZ3RnSS9tdE5DSUdMcloxNVI5WHBDbVRlZjVFUVdGdGZQUWd3ajI4d1BH?=
 =?utf-8?B?SWFZWEhOR3ExbHhaMEpFT3YzOWgxTWJsNTdOOWtkSUxPKzBaaEFmQ1ZHT1Jw?=
 =?utf-8?B?RkdMUjZjNlU1bTlXaU1HeFJ1RWRlc2FINnY2Tmx1NDBuS2x4OUxSQnpKUzho?=
 =?utf-8?B?Y3FNTE12WkhqTEk2VUo2UjA0Uy96a254TmNHbVFBRlNZd0UweDBNQjlJb2c1?=
 =?utf-8?B?SHNWYWpZc3V4UW1PRkVuYkttSHY3RE12b3A1NGsxQ3VITm9BczFSRUl3NTJY?=
 =?utf-8?B?SEw1bHpVN0JWRzUxR2wrN1hlUzA3SmFjbEF3a1ZzTlhCdjMyLytjS0RRUzl6?=
 =?utf-8?B?WE5DaEVKcDhnNitzUHY4c0lpUzlmeENaNEZaL3dRbUxzemNxYmhaQmF1aEcv?=
 =?utf-8?B?NGRIRWxubVlWNXhZTGFMSHE1L1N5cVh0V3RlNXkxTXQxU2Zudy90V3RRa0F2?=
 =?utf-8?B?N05UK29EdE16UnBibXpmTjRJWFVXYTBBVUw4dDVjRWl0UE1KM3hYSEN6TmdB?=
 =?utf-8?B?SURHWUJDYzUzY2pqVUFrL1lPc0k3NUJwaXpHeDcwTi81Szd2RTNUNkFJVVpa?=
 =?utf-8?B?YUl2d2g3b0FrdFFlaTNNYitMK0puZlRabTVPN1oyQW1wMnRGcUVyMjVlZWdC?=
 =?utf-8?B?SlRJSi8rL2NZOXJIUW11dndlY1pXT3cwQjhxdGpSMExCc0pJelgwN2l3Z3JK?=
 =?utf-8?B?MGF4bVYwNEh3bFdSM0xtb2JWZlFTTlg1cVZmTWVsaytUbG5ZYW5yRGtzNSsy?=
 =?utf-8?B?V3JsUFRmSzhweTlkM1I1cUpxUlNONVhtVHpoUlhySTJCRHpiUUNMN281bktX?=
 =?utf-8?B?UFZ0TmFNejlicno2QTcxZGdKK2VQUlJ6VERGbmlxWnQ2YUpxWW1zMHJmaGxJ?=
 =?utf-8?B?SWE3anlYODJrWVBhK0RTcnZINEJzejZuS09CSGtvWlEwUWRaT1pTeWdtSklh?=
 =?utf-8?B?L0JkSEZGTzRNQjVjYXBpWStYbWlUUUZDb3pPb2lSMWgrNWl3RVdzdGFzVFVM?=
 =?utf-8?B?THRxVFpKOTBNcU5HM2o5OVQ0cHEwdE9iQU55L2dnd0EzcVZqUkYyY2dEb2Y4?=
 =?utf-8?B?czRYaWlSbDRkdFZxbUQ0WktPcGdkN0hBdXBTZ3hma3orTi9MRWhScjg4ZFo2?=
 =?utf-8?B?ZXJQWXpZVEl1ZVY5by9TTTdDVFF2SllYV01zZGkvRU9YT25XVS9mUHdrY2NE?=
 =?utf-8?B?VzJUVWdnNmNVQ2JPcXU3WTdsMGMyZGVkZ2JXV1c1SXhEZGRYWTJ1c0QxZ2dx?=
 =?utf-8?B?WjlUZ0p6Z3dUR0NnbXJJTTdBUEpyL0gxUmRLbHNVS0g4M1M2TU1odGVRWUUx?=
 =?utf-8?B?R0lER01qNGwycVFlR1RTYzlVWVZoMVI5Wi8zdWpQV2NXaG5WTUtPdnpCTVBW?=
 =?utf-8?B?all2V21mRzB6YW1hUCtLVkNNWmZUbWVzOUlxRThIUWZsb1RCQmRFd2JqTEJo?=
 =?utf-8?B?aml0ZkVOTDh6SE1YMXdIb1RjQUZ6TktkZHM5dVpLQTVnK2pIbnpCaXp2cUxq?=
 =?utf-8?B?RlZqa1ZkNlIvTHRSNnJBbHc1K2JVbExsdTYxRGpkaXp5WjFyMTVmMGJLZXFB?=
 =?utf-8?B?SHZzcmRVcjdwMHFNUWI0Y21CeTZlNkFMR08yMmVmM2RZKy8yWGVOL0VWcUNx?=
 =?utf-8?B?b3l0S0s3U1l5bkdEN1hrYlVnZHpqSFFZN3RINVdrcXNZdzhpK2FXcjhVOUI5?=
 =?utf-8?B?VWpYTDJ2VlVOSVB6cW84UHJiOGNsSFZBcGpBZk1iMGhGL1pnZGtGQkVFVnlN?=
 =?utf-8?B?TFRLOGEvb3hIZTdDbDEyU0xpN2NyaHJ5Q0czNW9aclg5bU9paTg0ZWxEUXFw?=
 =?utf-8?B?WjJiMHhNWU9MeXFtM3ZBdVNyZlRLTHcwbEgva2dXR0g0cXl2cVZOVDNGVGtY?=
 =?utf-8?B?YkE9PQ==?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: Miy4KFqOznw6y2N7HtAQDRUxo0HOXnoPaH6QM6iR4vGJ7voSDh8g3jANsmqi/wryAybEnQIsu3922GasguB7A8JnS/mElnEE8MTP+C0qKCOgPg/Rc0XpAzMligsxLBQ7/tYa7Dn0XHJFNVGRvCzhDpeC7aEJ5Mp66/9Yek1Z61tI8GvKrYItoCMj6RfZ2AvDv6mwPTROBnCynJSKZprD0xSCXy6HCm7hw+VCmOgdvx0wNkX9ERK0XRJGV2xpSUvo4+XXTE3DU63ESZFwawqAFt7pvgKlDmi/l+vqcGg1exKiVI11NVUxrZLquTIfZiprh+DXcgwBu3k4Fxsd+r4foNlkWgSwDcueRcTHwFEMUSgv5akVgPe+cPv3UzENlI9AvDrlLmy6iK3Yk6p0QOmVgEkqVm4Lzi/vNzHcAix4taTCslzpiE5GOsp8Uq9+B1IOG3Cz9IWNPcFPF87CzEoREHM9E+4bN5GkV8HEOhhyaC6MRHHebI1OSQu5zIUgMcQsSvGvVsKh712ILhaBvBC9dOMaRZkbtOYQJuVf1QbfhKtCgXjLr8dCC552MZH5r5LfccBHcB0LO2zZ+dBBxYusKTyJXNBJ58ftGbtT4DLmC2E=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 712bde8a-d18a-4826-8241-08dcd6a1b6e5
X-MS-Exchange-CrossTenant-AuthSource: DS0PR10MB7224.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Sep 2024 22:48:42.8033 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qSn7uN9fnOnNKRPiHCoPfQrYYyUK6Nv1/Y6Ul/oH79XEPyGa13KBcC7Ry6SE9dsdtqb7sZKJOvedVvVIjpky/wodMResot38gToVQ1MJc60=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN0PR10MB4918
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1039,Hydra:6.0.680,FMLib:17.12.60.29
 definitions=2024-09-16_15,2024-09-16_01,2024-09-02_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 bulkscore=0
 adultscore=0 malwarescore=0 suspectscore=0 phishscore=0 spamscore=0
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2408220000 definitions=main-2409160155
X-Proofpoint-GUID: wYK_CUp2QQGWhKMjNPgPc4bTRfxhmfwj
X-Proofpoint-ORIG-GUID: wYK_CUp2QQGWhKMjNPgPc4bTRfxhmfwj
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=ross.philipson@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Cc: ross.philipson@oracle.com, trenchboot-devel@googlegroups.com
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gOC8yNi8yNCA1OjQ0IEFNLCBTZXJnaWkgRG15dHJ1ayB3cm90ZToKPiBGcm9tOiBEYW5pZWwg
S2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgo+IAo+IC4uLnRvIGF2b2lkIHBvdGVudGlh
bCBjb25mbGljdHMgYW5kIGNvbmZ1c2lvbi4KClBsZWFzZSBmaXggdGhlc2UgY29tbWl0IG1lc3Nh
Z2VzIHRvIGJlIGNvbXBsZXRlIGFuZCBub3QgdXNlIHRoZSBlbGxpcHNpcyAKdG8gcmVmZXJlbmNl
IHRoZSBzaG9ydCBkZXNjcmlwdGlvbi4KClRoYW5rcwpSb3NzCgo+IAo+IFNpZ25lZC1vZmYtYnk6
IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+Cj4gLS0tCj4gICBncnViLWNv
cmUvbGliL2kzODYveGVuL3JlbG9jYXRvci5TICAgfCAgNiArKystLS0KPiAgIGdydWItY29yZS9s
aWIveDg2XzY0L3hlbi9yZWxvY2F0b3IuUyB8ICA0ICsrLS0KPiAgIGdydWItY29yZS9sb2FkZXIv
aTM4Ni94ZW4uYyAgICAgICAgICB8IDI4ICsrKysrKysrKysrKysrLS0tLS0tLS0tLS0tLS0KPiAg
IGluY2x1ZGUvZ3J1Yi9pMzg2L21lbW9yeS5oICAgICAgICAgICB8ICAyICstCj4gICA0IGZpbGVz
IGNoYW5nZWQsIDIwIGluc2VydGlvbnMoKyksIDIwIGRlbGV0aW9ucygtKQo+IAo+IGRpZmYgLS1n
aXQgYS9ncnViLWNvcmUvbGliL2kzODYveGVuL3JlbG9jYXRvci5TIGIvZ3J1Yi1jb3JlL2xpYi9p
Mzg2L3hlbi9yZWxvY2F0b3IuUwo+IGluZGV4IDk2ZTUxYjU5YS4uZGFiNGQ4YWNlIDEwMDY0NAo+
IC0tLSBhL2dydWItY29yZS9saWIvaTM4Ni94ZW4vcmVsb2NhdG9yLlMKPiArKysgYi9ncnViLWNv
cmUvbGliL2kzODYveGVuL3JlbG9jYXRvci5TCj4gQEAgLTc1LDEwICs3NSwxMCBAQCBWQVJJQUJM
RShncnViX3JlbG9jYXRvcl94ZW5fbWZuX2xpc3QpCj4gICAJLmxvbmcJMAo+ICAgCW1vdmwgICAg
MCglZWF4LCAlZWJwLCA0KSwgJWVjeAkvKiBtZm4gKi8KPiAgIAltb3ZsCSVlYnAsICVlYngKPiAt
CXNobGwJJFBBR0VfU0hJRlQsICVlYngJLyogdmlydHVhbCBhZGRyZXNzICgxOjEgbWFwcGluZykg
Ki8KPiArCXNobGwJJEdSVUJfUEFHRV9TSElGVCwgJWVieAkvKiB2aXJ0dWFsIGFkZHJlc3MgKDE6
MSBtYXBwaW5nKSAqLwo+ICAgCW1vdmwgICAgJWVjeCwgJWVkeAo+IC0Jc2hsbCAgICAkUEFHRV9T
SElGVCwgICVlY3gJLyogcHJlcGFyZSBwdGUgbG93IHBhcnQgKi8KPiAtCXNocmwgICAgJCgzMiAt
IFBBR0VfU0hJRlQpLCAgJWVkeAkvKiBwdGUgaGlnaCBwYXJ0ICovCj4gKwlzaGxsICAgICRHUlVC
X1BBR0VfU0hJRlQsICAlZWN4CS8qIHByZXBhcmUgcHRlIGxvdyBwYXJ0ICovCj4gKwlzaHJsICAg
ICQoMzIgLSBHUlVCX1BBR0VfU0hJRlQpLCAgJWVkeAkvKiBwdGUgaGlnaCBwYXJ0ICovCj4gICAJ
b3JsICAgICAkKEdSVUJfUEFHRV9QUkVTRU5UIHwgR1JVQl9QQUdFX1VTRVIpLCAlZWN4CS8qIHB0
ZSBsb3cgKi8KPiAgIAltb3ZsICAgICRVVk1GX0lOVkxQRywgJWVzaQo+ICAgCW1vdmwgICAgJF9f
SFlQRVJWSVNPUl91cGRhdGVfdmFfbWFwcGluZywgJWVheAo+IGRpZmYgLS1naXQgYS9ncnViLWNv
cmUvbGliL3g4Nl82NC94ZW4vcmVsb2NhdG9yLlMgYi9ncnViLWNvcmUvbGliL3g4Nl82NC94ZW4v
cmVsb2NhdG9yLlMKPiBpbmRleCBmNTM2NGVkMGYuLjg1MmNkNDBhYSAxMDA2NDQKPiAtLS0gYS9n
cnViLWNvcmUvbGliL3g4Nl82NC94ZW4vcmVsb2NhdG9yLlMKPiArKysgYi9ncnViLWNvcmUvbGli
L3g4Nl82NC94ZW4vcmVsb2NhdG9yLlMKPiBAQCAtNjAsOSArNjAsOSBAQCBMT0NBTChjb250KToK
PiAgIAlqegkzZgo+ICAgMjoKPiAgIAltb3ZxCSVyMTIsICVyZGkKPiAtCXNobHEJJFBBR0VfU0hJ
RlQsICVyZGkJLyogdmlydHVhbCBhZGRyZXNzICgxOjEgbWFwcGluZykgKi8KPiArCXNobHEJJEdS
VUJfUEFHRV9TSElGVCwgJXJkaQkvKiB2aXJ0dWFsIGFkZHJlc3MgKDE6MSBtYXBwaW5nKSAqLwo+
ICAgCW1vdnEgICAgKCVyYngsICVyMTIsIDgpLCAlcnNpCS8qIG1mbiAqLwo+IC0Jc2hscSAgICAk
UEFHRV9TSElGVCwgICVyc2kKPiArCXNobHEgICAgJEdSVUJfUEFHRV9TSElGVCwgICVyc2kKPiAg
IAlvcnEgICAgICQoR1JVQl9QQUdFX1BSRVNFTlQgfCBHUlVCX1BBR0VfVVNFUiksICVyc2kJLyog
QnVpbGQgcHRlICovCj4gICAJbW92cSAgICAkVVZNRl9JTlZMUEcsICVyZHgKPiAgIAltb3ZxICAg
ICVyY3gsICVyOQkvKiAlcmN4IGNsb2JiZXJlZCBieSBoeXBlcmNhbGwgKi8KPiBkaWZmIC0tZ2l0
IGEvZ3J1Yi1jb3JlL2xvYWRlci9pMzg2L3hlbi5jIGIvZ3J1Yi1jb3JlL2xvYWRlci9pMzg2L3hl
bi5jCj4gaW5kZXggM2I4NTZlODQyLi41MjAzNjc3MzIgMTAwNjQ0Cj4gLS0tIGEvZ3J1Yi1jb3Jl
L2xvYWRlci9pMzg2L3hlbi5jCj4gKysrIGIvZ3J1Yi1jb3JlL2xvYWRlci9pMzg2L3hlbi5jCj4g
QEAgLTkyLDcgKzkyLDcgQEAgc3RhdGljIHN0cnVjdCB4ZW5fbG9hZGVyX3N0YXRlIHhlbl9zdGF0
ZTsKPiAgIAo+ICAgc3RhdGljIGdydWJfZGxfdCBteV9tb2Q7Cj4gICAKPiAtI2RlZmluZSBQQUdF
X1NJWkUgKDFVTCA8PCBQQUdFX1NISUZUKQo+ICsjZGVmaW5lIFBBR0VfU0laRSAoMVVMIDw8IEdS
VUJfUEFHRV9TSElGVCkKPiAgICNkZWZpbmUgTUFYX01PRFVMRVMgKFBBR0VfU0laRSAvIHNpemVv
ZiAoc3RydWN0IHhlbl9tdWx0aWJvb3RfbW9kX2xpc3QpKQo+ICAgI2RlZmluZSBTVEFDS19TSVpF
IDEwNDg1NzYKPiAgICNkZWZpbmUgQURESVRJT05BTF9TSVpFICgxIDw8IDE5KQo+IEBAIC0xMDMs
NyArMTAzLDcgQEAgc3RhdGljIGdydWJfZGxfdCBteV9tb2Q7Cj4gICBzdGF0aWMgZ3J1Yl91aW50
NjRfdAo+ICAgcGFnZTJvZmZzZXQgKGdydWJfdWludDY0X3QgcGFnZSkKPiAgIHsKPiAtICByZXR1
cm4gcGFnZSA8PCBQQUdFX1NISUZUOwo+ICsgIHJldHVybiBwYWdlIDw8IEdSVUJfUEFHRV9TSElG
VDsKPiAgIH0KPiAgIAo+ICAgc3RhdGljIGdydWJfZXJyX3QKPiBAQCAtMTQyLDcgKzE0Miw3IEBA
IGdldF9wZ3RhYmxlX3NpemUgKGdydWJfdWludDY0X3QgZnJvbSwgZ3J1Yl91aW50NjRfdCB0bywg
Z3J1Yl91aW50NjRfdCBwZm4pCj4gICAJICBjb250aW51ZTsKPiAgIAl9Cj4gICAKPiAtICAgICAg
Yml0cyA9IFBBR0VfU0hJRlQgKyAoaSArIDEpICogTE9HX1BPSU5URVJTX1BFUl9QQUdFOwo+ICsg
ICAgICBiaXRzID0gR1JVQl9QQUdFX1NISUZUICsgKGkgKyAxKSAqIExPR19QT0lOVEVSU19QRVJf
UEFHRTsKPiAgICAgICAgIG1hc2sgPSAoMVVMTCA8PCBiaXRzKSAtIDE7Cj4gICAgICAgICBtYXAt
Pmx2bHNbaV0udmlydF9zdGFydCA9IG1hcC0+YXJlYS52aXJ0X3N0YXJ0ICYgfm1hc2s7Cj4gICAg
ICAgICBtYXAtPmx2bHNbaV0udmlydF9lbmQgPSBtYXAtPmFyZWEudmlydF9lbmQgfCBtYXNrOwo+
IEBAIC0yNDcsMTEgKzI0NywxMSBAQCBnZW5lcmF0ZV9wYWdlX3RhYmxlIChncnViX3hlbl9tZm5f
dCAqbWZuX2xpc3QpCj4gICAJICAgICAgaWYgKGx2bC0+dmlydF9zdGFydCA+PSBlbmQgfHwgbHZs
LT52aXJ0X2VuZCA8PSBzdGFydCkKPiAgIAkJY29udGludWU7Cj4gICAJICAgICAgcF9zID0gKGdy
dWJfbWF4IChzdGFydCwgbHZsLT52aXJ0X3N0YXJ0KSAtIHN0YXJ0KSA+Pgo+IC0JCSAgICAoUEFH
RV9TSElGVCArIGwgKiBMT0dfUE9JTlRFUlNfUEVSX1BBR0UpOwo+ICsJCSAgICAoR1JVQl9QQUdF
X1NISUZUICsgbCAqIExPR19QT0lOVEVSU19QRVJfUEFHRSk7Cj4gICAJICAgICAgcF9lID0gKGdy
dWJfbWluIChlbmQsIGx2bC0+dmlydF9lbmQpIC0gc3RhcnQpID4+Cj4gLQkJICAgIChQQUdFX1NI
SUZUICsgbCAqIExPR19QT0lOVEVSU19QRVJfUEFHRSk7Cj4gKwkJICAgIChHUlVCX1BBR0VfU0hJ
RlQgKyBsICogTE9HX1BPSU5URVJTX1BFUl9QQUdFKTsKPiAgIAkgICAgICBwZm4gPSAoKGdydWJf
bWF4IChzdGFydCwgbHZsLT52aXJ0X3N0YXJ0KSAtIGx2bC0+dmlydF9zdGFydCkgPj4KPiAtCQkg
ICAgIChQQUdFX1NISUZUICsgbCAqIExPR19QT0lOVEVSU19QRVJfUEFHRSkpICsgbHZsLT5wZm5f
c3RhcnQ7Cj4gKwkJICAgICAoR1JVQl9QQUdFX1NISUZUICsgbCAqIExPR19QT0lOVEVSU19QRVJf
UEFHRSkpICsgbHZsLT5wZm5fc3RhcnQ7Cj4gICAJICAgICAgZ3J1Yl9kcHJpbnRmICgieGVuIiwg
IndyaXRlIHBhZ2UgdGFibGUgZW50cmllcyBsZXZlbCAlZCBwZyAlcCAiCj4gICAJCQkgICAgIm1h
cHBpbmcgJWQvJWQgaW5kZXggJWx4LSVseCBwZm4gJWxseFxuIiwKPiAgIAkJCSAgICBsLCBwZywg
bTEsIG0yLCBwX3MsIHBfZSwgKHVuc2lnbmVkIGxvbmcgbG9uZykgcGZuKTsKPiBAQCAtMzI5LDE2
ICszMjksMTYgQEAgZ3J1Yl94ZW5fcDJtX2FsbG9jICh2b2lkKQo+ICAgICAgIHsKPiAgICAgICAg
IGVyciA9IGdldF9wZ3RhYmxlX3NpemUgKHhlbl9zdGF0ZS54ZW5faW5mLnAybV9iYXNlLAo+ICAg
CQkJICAgICAgeGVuX3N0YXRlLnhlbl9pbmYucDJtX2Jhc2UgKyBwMm1zaXplLAo+IC0JCQkgICAg
ICAoeGVuX3N0YXRlLm1heF9hZGRyICsgcDJtc2l6ZSkgPj4gUEFHRV9TSElGVCk7Cj4gKwkJCSAg
ICAgICh4ZW5fc3RhdGUubWF4X2FkZHIgKyBwMm1zaXplKSA+PiBHUlVCX1BBR0VfU0hJRlQpOwo+
ICAgICAgICAgaWYgKGVycikKPiAgIAlyZXR1cm4gZXJyOwo+ICAgCj4gLSAgICAgIG1hcC0+YXJl
YS5wZm5fc3RhcnQgPSB4ZW5fc3RhdGUubWF4X2FkZHIgPj4gUEFHRV9TSElGVDsKPiArICAgICAg
bWFwLT5hcmVhLnBmbl9zdGFydCA9IHhlbl9zdGF0ZS5tYXhfYWRkciA+PiBHUlVCX1BBR0VfU0hJ
RlQ7Cj4gICAgICAgICBwMm1hbGxvYyA9IHAybXNpemUgKyBwYWdlMm9mZnNldCAobWFwLT5hcmVh
Lm5fcHRfcGFnZXMpOwo+ICAgICAgICAgeGVuX3N0YXRlLm5fbWFwcGluZ3MrKzsKPiAgICAgICAg
IHhlbl9zdGF0ZS5uZXh0X3N0YXJ0Lm1mbl9saXN0ID0geGVuX3N0YXRlLnhlbl9pbmYucDJtX2Jh
c2U7Cj4gICAgICAgICB4ZW5fc3RhdGUubmV4dF9zdGFydC5maXJzdF9wMm1fcGZuID0gbWFwLT5h
cmVhLnBmbl9zdGFydDsKPiAtICAgICAgeGVuX3N0YXRlLm5leHRfc3RhcnQubnJfcDJtX2ZyYW1l
cyA9IHAybWFsbG9jID4+IFBBR0VfU0hJRlQ7Cj4gKyAgICAgIHhlbl9zdGF0ZS5uZXh0X3N0YXJ0
Lm5yX3AybV9mcmFtZXMgPSBwMm1hbGxvYyA+PiBHUlVCX1BBR0VfU0hJRlQ7Cj4gICAgICAgfQo+
ICAgICBlbHNlCj4gICAgICAgewo+IEBAIC0zODEsNyArMzgxLDcgQEAgZ3J1Yl94ZW5fc3BlY2lh
bF9hbGxvYyAodm9pZCkKPiAgICAgeGVuX3N0YXRlLnZpcnRfc3RhcnRfaW5mbyA9IGdldF92aXJ0
dWFsX2N1cnJlbnRfYWRkcmVzcyAoY2gpOwo+ICAgICB4ZW5fc3RhdGUubWF4X2FkZHIgPQo+ICAg
ICAgIEFMSUdOX1VQICh4ZW5fc3RhdGUubWF4X2FkZHIgKyBzaXplb2YgKHhlbl9zdGF0ZS5uZXh0
X3N0YXJ0KSwgUEFHRV9TSVpFKTsKPiAtICB4ZW5fc3RhdGUuY29uc29sZV9wZm4gPSB4ZW5fc3Rh
dGUubWF4X2FkZHIgPj4gUEFHRV9TSElGVDsKPiArICB4ZW5fc3RhdGUuY29uc29sZV9wZm4gPSB4
ZW5fc3RhdGUubWF4X2FkZHIgPj4gR1JVQl9QQUdFX1NISUZUOwo+ICAgICB4ZW5fc3RhdGUubWF4
X2FkZHIgKz0gMiAqIFBBR0VfU0laRTsKPiAgIAo+ICAgICB4ZW5fc3RhdGUubmV4dF9zdGFydC5u
cl9wYWdlcyA9IGdydWJfeGVuX3N0YXJ0X3BhZ2VfYWRkci0+bnJfcGFnZXM7Cj4gQEAgLTQxMyw3
ICs0MTMsNyBAQCBncnViX3hlbl9wdF9hbGxvYyAodm9pZCkKPiAgIAo+ICAgICB4ZW5fc3RhdGUu
bmV4dF9zdGFydC5wdF9iYXNlID0KPiAgICAgICB4ZW5fc3RhdGUubWF4X2FkZHIgKyB4ZW5fc3Rh
dGUueGVuX2luZi52aXJ0X2Jhc2U7Cj4gLSAgbnJfaW5mb19wYWdlcyA9IHhlbl9zdGF0ZS5tYXhf
YWRkciA+PiBQQUdFX1NISUZUOwo+ICsgIG5yX2luZm9fcGFnZXMgPSB4ZW5fc3RhdGUubWF4X2Fk
ZHIgPj4gR1JVQl9QQUdFX1NISUZUOwo+ICAgICBucl9uZWVkX3BhZ2VzID0gbnJfaW5mb19wYWdl
czsKPiAgIAo+ICAgICB3aGlsZSAoMSkKPiBAQCAtNDYxLDcgKzQ2MSw3IEBAIGdydWJfeGVuX3B0
X2FsbG9jICh2b2lkKQo+ICAgICAgIHhlbl9zdGF0ZS5tYXhfYWRkciArIFNUQUNLX1NJWkUgKyB4
ZW5fc3RhdGUueGVuX2luZi52aXJ0X2Jhc2U7Cj4gICAgIHhlbl9zdGF0ZS5uZXh0X3N0YXJ0Lm5y
X3B0X2ZyYW1lcyA9IG5yX25lZWRfcGFnZXM7Cj4gICAgIHhlbl9zdGF0ZS5tYXhfYWRkciA9IHRy
eV92aXJ0X2VuZCAtIHhlbl9zdGF0ZS54ZW5faW5mLnZpcnRfYmFzZTsKPiAtICB4ZW5fc3RhdGUu
cGd0YmxfZW5kID0geGVuX3N0YXRlLm1heF9hZGRyID4+IFBBR0VfU0hJRlQ7Cj4gKyAgeGVuX3N0
YXRlLnBndGJsX2VuZCA9IHhlbl9zdGF0ZS5tYXhfYWRkciA+PiBHUlVCX1BBR0VfU0hJRlQ7Cj4g
ICAgIHhlbl9zdGF0ZS5tYXBfcmVsb2MtPndoZXJlID0gKGdydWJfdWludDY0X3QgKikgKChjaGFy
ICopIG1hcC0+d2hlcmUgKwo+ICAgCQkJCQlwYWdlMm9mZnNldCAobWFwLT5hcmVhLm5fcHRfcGFn
ZXMpKTsKPiAgIAo+IEBAIC01MTUsNyArNTE1LDcgQEAgZ3J1Yl94ZW5fYm9vdCAodm9pZCkKPiAg
ICAgaWYgKGVycikKPiAgICAgICByZXR1cm4gZXJyOwo+ICAgCj4gLSAgbnJfcGFnZXMgPSB4ZW5f
c3RhdGUubWF4X2FkZHIgPj4gUEFHRV9TSElGVDsKPiArICBucl9wYWdlcyA9IHhlbl9zdGF0ZS5t
YXhfYWRkciA+PiBHUlVCX1BBR0VfU0hJRlQ7Cj4gICAKPiAgICAgZ3J1Yl9kcHJpbnRmICgieGVu
IiwgImJvb3RzdHJhcCBkb21haW4gJWxseCslbGx4XG4iLAo+ICAgCQkodW5zaWduZWQgbG9uZyBs
b25nKSB4ZW5fc3RhdGUueGVuX2luZi52aXJ0X2Jhc2UsCj4gQEAgLTgxOCw3ICs4MTgsNyBAQCBn
cnViX2NtZF9pbml0cmQgKGdydWJfY29tbWFuZF90IGNtZCBfX2F0dHJpYnV0ZV9fICgodW51c2Vk
KSksCj4gICAgIGlmICh4ZW5fc3RhdGUueGVuX2luZi51bm1hcHBlZF9pbml0cmQpCj4gICAgICAg
ewo+ICAgICAgICAgeGVuX3N0YXRlLm5leHRfc3RhcnQuZmxhZ3MgfD0gU0lGX01PRF9TVEFSVF9Q
Rk47Cj4gLSAgICAgIHhlbl9zdGF0ZS5uZXh0X3N0YXJ0Lm1vZF9zdGFydCA9IHhlbl9zdGF0ZS5t
YXhfYWRkciA+PiBQQUdFX1NISUZUOwo+ICsgICAgICB4ZW5fc3RhdGUubmV4dF9zdGFydC5tb2Rf
c3RhcnQgPSB4ZW5fc3RhdGUubWF4X2FkZHIgPj4gR1JVQl9QQUdFX1NISUZUOwo+ICAgICAgIH0K
PiAgICAgZWxzZQo+ICAgICAgIHhlbl9zdGF0ZS5uZXh0X3N0YXJ0Lm1vZF9zdGFydCA9Cj4gZGlm
ZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi9pMzg2L21lbW9yeS5oIGIvaW5jbHVkZS9ncnViL2kzODYv
bWVtb3J5LmgKPiBpbmRleCA1Y2I2MDdmYjQuLjdiZTU3ZDZkNyAxMDA2NDQKPiAtLS0gYS9pbmNs
dWRlL2dydWIvaTM4Ni9tZW1vcnkuaAo+ICsrKyBiL2luY2x1ZGUvZ3J1Yi9pMzg2L21lbW9yeS5o
Cj4gQEAgLTIwLDcgKzIwLDcgQEAKPiAgICNpZm5kZWYgR1JVQl9NRU1PUllfQ1BVX0hFQURFUgo+
ICAgI2RlZmluZSBHUlVCX01FTU9SWV9DUFVfSEVBREVSCTEKPiAgIAo+IC0jZGVmaW5lIFBBR0Vf
U0hJRlQJCTEyCj4gKyNkZWZpbmUgR1JVQl9QQUdFX1NISUZUCQkxMgo+ICAgCj4gICAvKiBUaGUg
ZmxhZyBmb3IgcHJvdGVjdGVkIG1vZGUuICAqLwo+ICAgI2RlZmluZSBHUlVCX01FTU9SWV9DUFVf
Q1IwX1BFX09OCQkweDEKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6
Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
