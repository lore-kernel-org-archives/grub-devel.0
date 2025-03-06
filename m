Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8FB20C28B24
	for <grub-devel@archiver.kernel.org>; Thu,  6 Mar 2025 20:22:50 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tqHjg-0004Jh-SW; Thu, 06 Mar 2025 15:22:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.philipson@oracle.com>)
 id 1tqHjT-0004It-MP
 for grub-devel@gnu.org; Thu, 06 Mar 2025 15:22:17 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.philipson@oracle.com>)
 id 1tqHjQ-0000be-Nx
 for grub-devel@gnu.org; Thu, 06 Mar 2025 15:22:14 -0500
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 526Fi5wc008187;
 Thu, 6 Mar 2025 20:22:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 corp-2023-11-20; bh=YwY5NHF573bd9reJRvn5kQ6s7BUKfQIZ8crhoGfkyqw=; b=
 PE1wFGFXn5050bdQXDnitPkmxXQd38RricdROPyyURC7tGFTlP4b87Xk3iBRNn4U
 i174MVYLT73ZwJV+3s62l6Y/O3Z4M8NDgLcG/dhPE5jgkCk50hVPmjBU14nx1RYm
 ymejX/7TD+umuwLffM+UAZfHlE9Rg7QkyPRTrhS26aSMNw4kCanYI6QPCFi8dNSD
 hI3mhGLEnEn4qWUPur+Aj7WET8TC29+Vovte0EQ7cpPozt3xA+L1rhgUvGp23TjZ
 dskq2B83pMd/k11vZT5hQgQkuiYVek/V1BvXe7sUbS7PQdk4vat140qSmzp54eyN
 VfwGFqIQmNcBluDJnY8PUg==
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 453u8wttu0-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 06 Mar 2025 20:22:06 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 526Jkp9S003178; Thu, 6 Mar 2025 20:22:05 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2040.outbound.protection.outlook.com [104.47.55.40])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 453rpcmq9g-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 06 Mar 2025 20:22:05 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=v1WC/FpOf1Pl2pHKNuZJkc0//UX+UKAbtKGifCNOUA8e/p9NZ+zyFQvG++hexE9udr9TVAIMBb5efDvvynJLDuWFNDQ8CK7GTFGKDZqLv9dhbj/e19qpGIVFRMeWyH3WdM8Z1dC+qeLPUq/qspjLBoDTcySRq0nBjiAHxLZ5jNdmJ7SYy6IjmuVZybHAk/9juUKOgr+PyaK+Pf49eW2CZkEygfb9QA0SUe6FoEjzxnUsk+7Y/8oSaD27z/Ez2PgCswozDnBexQtAk9P7IZYMo+38E5bNhw/+U5xHjKl7HAUpudOQFjQ51sky74pbAshtcX5/fMWMZz92Nn6j2SzwWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YwY5NHF573bd9reJRvn5kQ6s7BUKfQIZ8crhoGfkyqw=;
 b=OJzZjVFgQAMD+k7q12IIswBlBuPQ43MTEKYTPufi8ola8mlIOslCXd6RMHohZgnDqkA2IKv9MpE4NAzPUAPGUdBaaCBJz1pjScm/pt946KzEsx5kObs2Sk1tNHVcyiSG81Pz6SdxLc8l84fWZKQ5jtJCJ1I0enlc3VwIrfHA/LPoNI0HMHiBdu0e9hTulT3Aab/L3McwGlf3C6289yiYgF4WhXSE/aYWe9ulszSYjLYcmXmbKOp9bdg0Iy2uKgWpZJcXOeywmpTAvffgQtYO25OTSraleOI6K8RRqtFln/ExgRHJIqCjC6vqh1T27/Msj4HgfbqrO/sIL8PjZRhcKQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YwY5NHF573bd9reJRvn5kQ6s7BUKfQIZ8crhoGfkyqw=;
 b=GEXz+7A4PGB/ecxfXoUc9c6Cm8RMM49anjzD6ygD1IDYwWVBHRuoJuHLzlKWko62INM6SxX/upPJDWmpl3GjlSI8Z1+3+RCLvFlwB4qNxYUgGq8CwNId1u4pNw2WkZHjmmkQL9aDXtxZsDopEQ9EfYcykF+0B7YOKJ0fhzVC5oE=
Received: from DS0PR10MB7224.namprd10.prod.outlook.com (2603:10b6:8:f5::14) by
 DS0PR10MB6800.namprd10.prod.outlook.com (2603:10b6:8:13b::22) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.8511.19; Thu, 6 Mar 2025 20:22:03 +0000
Received: from DS0PR10MB7224.namprd10.prod.outlook.com
 ([fe80::c57:383f:cfb2:47f8]) by DS0PR10MB7224.namprd10.prod.outlook.com
 ([fe80::c57:383f:cfb2:47f8%4]) with mapi id 15.20.8511.017; Thu, 6 Mar 2025
 20:22:03 +0000
Message-ID: <068de436-7681-439c-a184-cce27cb3701f@oracle.com>
Date: Thu, 6 Mar 2025 12:21:58 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] tss2: restore buffer offset on tpm2_submit_command retry
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Yann Diorcet <diorcet.yann@gmail.com>
References: <CACPcEY=crLhyi7mNGJ=38qzH2W7BSo=2X-=Bsxt6By_yt8d9sQ@mail.gmail.com>
Content-Language: en-US
In-Reply-To: <CACPcEY=crLhyi7mNGJ=38qzH2W7BSo=2X-=Bsxt6By_yt8d9sQ@mail.gmail.com>
X-ClientProxiedBy: LO4P123CA0588.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:295::18) To DS0PR10MB7224.namprd10.prod.outlook.com
 (2603:10b6:8:f5::14)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR10MB7224:EE_|DS0PR10MB6800:EE_
X-MS-Office365-Filtering-Correlation-Id: d9330505-fcd3-49ca-045c-08dd5cec8e7c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|366016|1800799024|7053199007;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?QXdkNHpTdStoMlNQVklaU3JDNzF4amV3eElvblZwL1hQSkkrd0o1UGVNUTNn?=
 =?utf-8?B?ZFVwbWlsMUhCMFBqWUljYWRhNDhZa0phMUUybnYrU29wanUxK29GUlFrcVoy?=
 =?utf-8?B?QW5tdXhPMEkzOEh1YkhPOVhWUzA1a3FHQlVGSUdwY29nbXhvNUJkL2Mwb25B?=
 =?utf-8?B?a09MRHRxMllGSXAvUllNQW9tQ0Eza0o2SE5UT3pJNkhlYlZMRWM5eXRuWEVk?=
 =?utf-8?B?VVhkK1BIUmZNcGtJNklVTHd4V1MvZ2VvaXBNRE5VMXR2Q0JWNUpQejlselFN?=
 =?utf-8?B?Y3hnMks1SXJrVjcrU21jT2t2VnJtcVNZNnFFUlcyQ0syenNiSDR2a09wTnhi?=
 =?utf-8?B?Q3R1NUJzRFp3VWhSdFRCQWhMaWRKcEV3N0x6ZE0yY3RzZDVHWkZ2QmYwR3pC?=
 =?utf-8?B?dTFDZzlpOGJ3eGtqT2J5Wmd0UXhwcTU1Z2xoejNZeXZkdmZ1enNOcVJzVU43?=
 =?utf-8?B?SWNCWlFHUDdncmxQUG5BaVFvRHdtMnl3TCtDZithM0xMVzFkdDNHZVMra0ZB?=
 =?utf-8?B?eThkVDZ1dDJDREhaVitsVURxRUdKTzF5SUJsbytycE1hcG43QmZDN3ZkRjc3?=
 =?utf-8?B?Z3U5dHF2c2pNdXZwT3FqTkpycDAreFZWQ2RqaXEwcTVnTzNKbXJ4b2tvanBh?=
 =?utf-8?B?eHREZGhNOExZYWMwdTA2OEgvdEdGNjNQdklyTlllSHVTVGs3eSt2TXVUOGY3?=
 =?utf-8?B?NC9SUTcxUm93dzhtcElNbmY2TE9pM0F5dkRrRVR5Yys3L3RCSm5vaXhWM2Zs?=
 =?utf-8?B?b21xb3NoeTdCYWJ3cVBJZlV3WEpmZDR4WklVdGpYbDM2eFEyVEIwNzRzZS9q?=
 =?utf-8?B?Wk96OWVDbjRVQzFzV2U0dUYrQ0ZaQ2JJaWF2N0VMQ1YrL1g5VlJGOFBDT0RS?=
 =?utf-8?B?ay9iYkZycGRTLy9oU3I2N3ZLMTVUbXN5MXNGeDY3bWFaaHlnTUt5NHp1WjhF?=
 =?utf-8?B?bEJOU3dYMzhTQktZTlVleFB0NkpQdnF2ZWRGbzR5Sm5hdDNOVUNzaTIwUSt5?=
 =?utf-8?B?T3NnbmpYaGdMaDJ1eWxRM3Bkbk9Ybmp3SmZpTUt6N3Z3TnBCeVZZREttVEpW?=
 =?utf-8?B?VS80bDZpc08rVmNZdSt5QUtDcVYyL2k0YktTb2JZUUlHRkdmU0J5dXhpSDBV?=
 =?utf-8?B?eFBaYmswaEpHZjNRcDVEam9nRCtSdzdNcTNtWWV0aWZGS1dNTHFYT0F1RlN4?=
 =?utf-8?B?c21UV0VZcGYxSFBLM0l2TUVDTE5lSlUwWHlXb2FuZk84QUtWSXVLaGkzYzNJ?=
 =?utf-8?B?VW1HSkovQXpjZGd3Q1hkTjBoOHI3c082ekpxdEs5WEZOSjFYRWpYUmxxZjFY?=
 =?utf-8?B?ajBqdGc1R1dOdnNhS21HQmozeHJ3NXl4ZlJ2cVJlUFp5NlVkTHpJdmdBVzhZ?=
 =?utf-8?B?QzhSSjhYWXpMMHF4WGIyQUQyVU1tUHpIRmRsZmIyUTJTVDZEdkIxVjFMMk9U?=
 =?utf-8?B?RzdCZzFNQWQ0OEpndVRONjJZY0tUdWZSQ05lbUNkYlFZalZGR1BKY1VUTzgr?=
 =?utf-8?B?dHZ6TVEyYzcwSkZxZWhNSWdRa0NOWFoydyt3a2ROZ1Z6WTJuUGxZTHhHQlJC?=
 =?utf-8?B?T0V5N0tiSXJSV1RsSTJHRms1bzhWcHNFcGxCTlhyQ3Z4L2I2cFRGRWxqRXlT?=
 =?utf-8?B?eW5RR2FPOCtBZUhkTVp2S1EzRDBlVFZ0Tk80S0gzaHFtZDhnZ2xSeVZvNC9H?=
 =?utf-8?B?VjhrYkQwTWYvN3I2anRvbElBK0VQZHdaUXdXSFBuenZRUjRreTIyMlhnVVFj?=
 =?utf-8?B?ZnNUaEhZdVgvdlplNUkwaEVjYzZFL2ZtOWNOWUxuWjQzRk5sWGdjclJWT2dV?=
 =?utf-8?B?NW1QREN6L1lVSEZvNFVodGh0cU5mWElRa1Bxa00wNUNERk1WeWZoT2FEWHE5?=
 =?utf-8?Q?6JrZJxrsmgpVM?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR10MB7224.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(1800799024)(7053199007); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eVRoemdWODZsWko3S0RiTXRXNGxyakUzZitwcmRveEVZL3l6eWpyWE1Nb1Y4?=
 =?utf-8?B?Nzg3ejJJZzNSUkUxaEEzeHAwQWw1UDA5RDNsV24wWVhaQWUxT3dGSTM5Zmwy?=
 =?utf-8?B?eWRKT0RtQXhWMW13YUFqL1hTUGY2T3JzaXVFWW9IUmdxYm4vMHNiS0JPaXpp?=
 =?utf-8?B?NTVJSm1kZHBNSUtQSUQwREMyUGFTTk8vcFpzQW56Uko2SXdOaGpkMVNYRlZC?=
 =?utf-8?B?Y3RDcU1RTmlFY1VqOGx4MDNQRVlRajFvTkFrWUdEK0FoRFJjM2d3dFJUZy83?=
 =?utf-8?B?cDl1VjRvbGlCWGdVcGxmME9SZ0hwNi9ZVTBaNGhQQ3VCL09KeWZoeGFRYUE0?=
 =?utf-8?B?eVFkRjFWb2xINU1RQ0xrMVhUbXF2UTlEN3FxUFZ3cjRJYTZYZUVmeUFtc0hu?=
 =?utf-8?B?eFk4bVMxQ1RVSU1LWnordVJody9sSi9lZC9DdVAxdTFJV3lxVXc4UG44TS9s?=
 =?utf-8?B?Uk8zMFpyR3UwUUdWeERaUklxMGhLa1ExaEhQc0Jnak5KVEN0cHhzampuMEd3?=
 =?utf-8?B?emhvTzlhdS8vNEpWQ1Y2aVpuaDBxN2VPcFI4SlpmWmtmNThFdVlmakhBeHFF?=
 =?utf-8?B?dngvNUhhMnVjRnB5aWRiV1hUd1JNR2NVTHp0eE5vK0F1Z3E5QlNrUndHeW5x?=
 =?utf-8?B?a3Z3d0JSYkQzMjBOcWFDVWoyZ3Z4L3lUcWUrVllERGhYMURNZUlrR3F0STNF?=
 =?utf-8?B?emJoM1lDZFFHeDJoNk10SGpDcXErbWg5RjJESjVVRFgxdVJNV1RKSEdHK3Ax?=
 =?utf-8?B?ZUZMTHd3MzhwdGhoeXV1RDJrR3JEQ2VvcXM2eTV0Uk5tdytLR3hXUi81VmVH?=
 =?utf-8?B?NDRQKzlUODhVL3NYU2NXTDkxWlFMQ0lVR2NVUkFrTjg2c3pDODkxRHFENHlP?=
 =?utf-8?B?WkxxYXRRZE9DM2dFbjNxY2k3Yyswb3dKdVhwcGpsNFBlMXVqYlY3bjc3cWVF?=
 =?utf-8?B?UEZnWGprekFvcS95ZzdvL3hJT01QMml6cHNCZnB4QmZnSmJjY0NKYU4zamd4?=
 =?utf-8?B?NXBwWkorVS9icmszMnVISHhFbFR5SndvNlBWTEJHYnNqUjVCMFUxckwzRWxl?=
 =?utf-8?B?ZW9Uemh1RjRscG1UMVdQYTNuRWg2TS9wT0RlYUF1cXQ4S3hEaWN2ZDU3Vm5Z?=
 =?utf-8?B?ZVNDeTN4Y00yS21SaHA2Yk5yV3RDTmRiT0VYZEFaajkyTHNkSnNqNVNZd3dz?=
 =?utf-8?B?djkyTzVSYXJSSnNCcGplTUFUbWtYUVJoOExOMXRDSUgvb0cvY0NJWG1JUm9Y?=
 =?utf-8?B?bXlpaEg4Tk13VGc2RmxRVVYxc2ZWenZMVWtBUDF1Sk5LdXRrdEl3ZmxEa2xx?=
 =?utf-8?B?cThlYWVuaS9xZmNMQzh2YnBNY25iWXoydkpFSFBsalNzT3VSNXB4OHZiUzl6?=
 =?utf-8?B?NGErN3RYYlBZSTl2d2FYRWNMV2RqNHNKZzZLS0xUZGhYb3FsTFZVOUdYM2FC?=
 =?utf-8?B?ckRtYmFaTVNuSmo3bEtUVE4vYlhEdmFjS2lKdXVMejBoa0dsUjR3ek5sTGlw?=
 =?utf-8?B?eXZ5Zkk1Yzk5ak5ON0RTR3hOK2o1ckZzUDllZHNPdFJXdi9HUXRnTlNjb3l5?=
 =?utf-8?B?VUM4a1BGQm1oOTRwN0JHOW5uN3Q5Q0hqeGZOQVJSd2JFOTAxbmZ3eEkvRE9L?=
 =?utf-8?B?VG4xdXE1K1lYcnRlaENMZDRQL2kyNmpDZk04eldxeTJ2UllJWkJlaE1uWXRI?=
 =?utf-8?B?Qy9UMnBmSmI0MGFGNEp2SENxbW51bCtMSWdibDR6ZDhNQ0JWUEs4U3N2c3Yz?=
 =?utf-8?B?bkJ1dzZodHJwbnA3NXdmdlFpM0NMbkxVWE1YcGxzUCtHcm1XUVloeFNHUmlH?=
 =?utf-8?B?ejFNbVFVWTBvQ1hxb0JWK3c2ZlNPNDVpbkM2bU0zZXdrWHRkVG8zb2ppdlNE?=
 =?utf-8?B?dTNPZUZRaitCcHZXL3htRUw1WmI1bS9remJBVWZKWEM1RmFWMGQ5TFdWdEdO?=
 =?utf-8?B?eWVOZkpmZTVnc1drWTdTZXBlN3FteEVwN2FiL080cWRIL1NrVlkyTG5jZUtG?=
 =?utf-8?B?aHVuVnJCVWJPRngveUNScWY3dzhFNjcwYkpyMVRRazIrNURNMllYSUVxaWZB?=
 =?utf-8?B?dzd6Rjk2eXpVcXZIV0xVaTQvQmxlemxsd3dSNm9OVmNhMjZjQWtoMk11QXFJ?=
 =?utf-8?B?a0lhOURqbE9rY05MRDNqeTQ4TWFwZE02YXkvK09FVmZuSU5XRWp5OVBWQmxm?=
 =?utf-8?B?VkE9PQ==?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: M+xYhpgRICVPScKouCxLmb1nMoijonxZ6PkUoRi1Y2Frtk9C6CS3DRpjxn94EJf3p4pxgUxv8l0vnMpp0P4yeeHlmcxdUccT/3boUaJB9aYjZoVSztWXNlEsOMNAH4oTUoRs5NEMhQip95mSTmIyAKEY3JYhOME3nDjsIZVtazK37z08dcwRVmyhQi7cA/+YkiKJM6GG0vYoYg0zRJCfh/ebaVnLmpoGF6aQRZ2ePoE1ANwUsOetYpqZznKgot9xtU61chzQUDp/OvyRFeg7feoxoTw1ITduKsKgz+v2UwkH2kOMtPJ0W0MTA7nS6AscD6N6sI18mBTK/silovy0W88vDm2Sfp0mf0CWHfxzn+Yjy80Cj7ky+626RyTg/8OHmTwxf3QG8bscjNAvjI/vliljgUDRs5jjR7RUKps3efqpitUPyZgiod/a27KSsabBSINpViSSfWsvV60ajkLf9blL64WNW8ilxmSDAzmeFHZWXG7VUbDrvz9RVrszAQ0fyIyeqFeCoEHCx7bJeVEUWpO6pkF2uHouWDaEFf5hpNPX89MaCs6Z3NnqxumMLRaQTx4odx0smSneD/Q9dovZv4mRum5g3lc8FicESntYOXg=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d9330505-fcd3-49ca-045c-08dd5cec8e7c
X-MS-Exchange-CrossTenant-AuthSource: DS0PR10MB7224.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 06 Mar 2025 20:22:03.2032 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: DMxyAMp1fjlJ+yq96oV+tKy16NrNlK6vIrALdyhRpuM9oCC5o/2QjM3t0G7qmLGGy+JHiyF/TyodNMf4BOWdAstnaUkNj/xOcDf7tw7qTbU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR10MB6800
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1093,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-03-06_06,2025-03-06_04,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 adultscore=0 bulkscore=0
 mlxlogscore=999 malwarescore=0 spamscore=0 phishscore=0 suspectscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2502100000
 definitions=main-2503060155
X-Proofpoint-ORIG-GUID: ouUYHgEARNVUE3AyFD4QE2z1ClI7iZih
X-Proofpoint-GUID: ouUYHgEARNVUE3AyFD4QE2z1ClI7iZih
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
Cc: ross.philipson@oracle.com
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gMy82LzI1IDExOjQ2IEFNLCBZYW5uIERpb3JjZXQgd3JvdGU6Cj4gV2hlbiB0cG0yX3N1Ym1p
dF9jb21tYW5kX3JlYWwgaXMgY2FsbGVkIGZvciBhIHJldHJ5LCB0aGUgY29udGVudCBvZgo+IG91
dCBidWZmZXIgY2FuIGFscmVhZHkgYmUgc2V0IHdpdGggcHJldmlvdXMgZ3J1Yl90Y2cyX3N1Ym1p
dF9jb21tYW5kCj4gY2FsbCdzIHJlcGx5LiBSZXN0b3JlIHByZXZpb3VzIG9mZnNldCBhbGxvd2lu
ZyB0aGUgbmV4dAo+IHRwbTJfc3VibWl0X2NvbW1hbmRfcmVhbCBjYWxscyB0byBzdWNjZWVkLgo+
IAo+IFRoaXMgc29sdmVzIHRoZSBpc3N1ZXMgb2NjdXJyaW5nIGR1cmluZyBUUE1fQ0NfTG9hZCBj
b21tYW5kIG9uIHRoZSBpbnRlZ3JhdGVkCj4gVFBNIDIuMCBpbiBJbnRlbCBFbGtoYXJ0IExha2Ug
Y2hpcC4KPiAKPiBTaWduZWQtb2ZmLWJ5OiBEaW9yY2V0IFlhbm4gPGRpb3JjZXQueWFubkBnbWFp
bC5jb20+CgpSZXZpZXdlZC1ieTogUm9zcyBQaGlsaXBzb24gPHJvc3MucGhpbGlwc29uQG9yYWNs
ZS5jb20+Cgo+IC0tLQo+ICAgZ3J1Yi1jb3JlL2xpYi90c3MyL3RwbTJfY21kLmMgfCA0ICsrKysK
PiAgIDEgZmlsZSBjaGFuZ2VkLCA0IGluc2VydGlvbnMoKykKPiAKPiBkaWZmIC0tZ2l0IGEvZ3J1
Yi1jb3JlL2xpYi90c3MyL3RwbTJfY21kLmMgYi9ncnViLWNvcmUvbGliL3RzczIvdHBtMl9jbWQu
Ywo+IGluZGV4IDZkMjVkYjFhYi4uNmJlNmM4ZmM1IDEwMDY0NAo+IC0tLSBhL2dydWItY29yZS9s
aWIvdHNzMi90cG0yX2NtZC5jCj4gKysrIGIvZ3J1Yi1jb3JlL2xpYi90c3MyL3RwbTJfY21kLmMK
PiBAQCAtODUsNiArODUsNyBAQCB0cG0yX3N1Ym1pdF9jb21tYW5kIChjb25zdCBUUE1JX1NUX0NP
TU1BTkRfVEFHX3QgdGFnLAo+ICAgICAgICAgICAgICAgICAgICAgICBzdHJ1Y3QgZ3J1Yl90cG0y
X2J1ZmZlciAqb3V0KQo+ICAgewo+ICAgICBUUE1fUkNfdCBlcnI7Cj4gKyAgZ3J1Yl9zaXplX3Qg
b2Zmc2V0ID0gb3V0LT5vZmZzZXQ7Cj4gICAgIGludCByZXRyeV9jbnQgPSAwOwo+IAo+ICAgICAv
KiBDYXRjaCBUUE1fUkNfUkVUUlkgYW5kIHNlbmQgdGhlIGNvbW1hbmQgYWdhaW4gKi8KPiBAQCAt
OTMsNiArOTQsOSBAQCB0cG0yX3N1Ym1pdF9jb21tYW5kIChjb25zdCBUUE1JX1NUX0NPTU1BTkRf
VEFHX3QgdGFnLAo+ICAgICAgIGlmICgqcmVzcG9uc2VDb2RlICE9IFRQTV9SQ19SRVRSWSkKPiAg
ICAgICAgIGJyZWFrOwo+IAo+ICsgICAgLyogTWF5IGJlIGFscmVhZHkgZmlsbGVkIHdpdGggcHJl
dmlvdXMgdHBtMl9zdWJtaXRfY29tbWFuZF9yZWFsIGNhbGw6Cj4gKyAgICAgICByZXN0b3JlIGlu
aXRpYWwgb2Zmc2V0ICovCj4gKyAgICBvdXQtPm9mZnNldCA9IG9mZnNldDsKPiAgICAgICByZXRy
eV9jbnQrKzsKPiAgICAgfSB3aGlsZSAocmV0cnlfY250IDwgMyk7Cj4gCj4gLS0KPiAyLjM5LjUK
PiAKPiBfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwo+IEdy
dWItZGV2ZWwgbWFpbGluZyBsaXN0Cj4gR3J1Yi1kZXZlbEBnbnUub3JnCj4gaHR0cHM6Ly91cmxk
ZWZlbnNlLmNvbS92My9fX2h0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dy
dWItZGV2ZWxfXzshIUFDV1Y1TjlNMlJWOTloUSFKaGJGQ1R3MDJMN001WjNFeTRHYlhUdlhSLWlh
VEkxcDVPNkpRaHZBTDM2VWN3Q00tNmVxRjFOd3dVUTJNbmVwVXJkUElZQjR4RU9rd2s3eXZ2bTJK
Rm1NRnckCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
R3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMu
Z251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
