Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 031B9CF9C6F
	for <grub-devel@archiver.kernel.org>; Mon, 23 Sep 2024 17:04:53 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ssmTx-0007kh-Aw; Mon, 23 Sep 2024 13:04:17 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.philipson@oracle.com>)
 id 1ssmTv-0007kW-Lo
 for grub-devel@gnu.org; Mon, 23 Sep 2024 13:04:15 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.philipson@oracle.com>)
 id 1ssmTt-00053d-Fa
 for grub-devel@gnu.org; Mon, 23 Sep 2024 13:04:15 -0400
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 48NFtXto013684;
 Mon, 23 Sep 2024 17:04:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 message-id:date:subject:to:cc:references:from:in-reply-to
 :content-type:content-transfer-encoding:mime-version; s=
 corp-2023-11-20; bh=rTmFno3VVOcuiS187R5Tt1PSg8tuRiXOU3txnA/BwV0=; b=
 ajdZKaijccqTFzuYwWQMYESeED69vM3fX0vvdeiFllMkgAKEyQ7k8de3XFt1dB9k
 BLDarbn6pRvCU34PS6YIH1AQibZp7QbTn9UF+K3dlQ5uz9etiECqo7WS8j8W5Hn7
 zu4Fzu95zyQa3qW+XINDhewtEs18wZWeg2So7g/lVEvXRSpn/GpYvXP6hiqC0Ssv
 eOThFVj0mytYuJ9kOW+HiOw/xqXZN70XvjIvPno67R/dMf1ZrLZ7fYs+hvvz/7Hr
 q84EziLopFDtwAuN+MB7hDqF3nePMPUHxvTcuERCSxKYNyx8nc49DnwWe82yjfJ1
 8OKcNHr/BaphM80IRUGCeA==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 41snrt2tc3-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 23 Sep 2024 17:04:09 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 48NFauPV004832; Mon, 23 Sep 2024 17:04:08 GMT
Received: from nam12-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam12lp2177.outbound.protection.outlook.com [104.47.55.177])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 41smk8370t-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 23 Sep 2024 17:04:08 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qnbS48kK6DZ8EaQ66fPbNjXEUNWOoT7geMPatNzCWeQSER/sFEc9bQXybHdA3jqQMavk8aWTD1vB+qtN+PjWNSSVzWHE1W+2O4eGNrXDV1mjRZpBXg0Y5EhBPSAB8vmQxilSO1KNwjvaBu3HTv64hCtLdIO/u4x6OPhyXoBGOn2PwxE6E4cB+dPQlWIQH0je+0AM2CYZL3ncPeLGuLQ+fzd2Tr76XY8EHZynodO4n+3LTZ0vbxF9jUnl/oJfTJvhS+UOEVpijtobKFGNcrxmAWERPcTgj/LcznilL75TtmnAt+dMVGhHh+tX0HAva0EU4FCKAx4psuhqXsf3aK35gw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rTmFno3VVOcuiS187R5Tt1PSg8tuRiXOU3txnA/BwV0=;
 b=PMw9jPoZV7chbvJH17252p/TDtbndV84Ecl0l1DHdazIJPgGi7lx2iL4AZcrSfalVi3Sv7tEaFczUwxnNirzxRLxbJ/Q9dZ+DhLvWjbEsuXPQazb8s2M9GMesfVbXUEWL53xc6sVMkVEh2ijSY8iJOGS4g67xW9jqdVKp/kRiXuzkabYLNV/qaHX5Wm8Wk4uKGKCOsMpi6CeyJDHRWfstrzqfrA+Zk3ZLgnpKGVJZNvAHdpM6xpKMjcD3x5XHCJGaNGhI/qP5kWIHH+agkGrrKeCjYkXuYMd5WAqmXWx3OtgfCO1HZ8JX0iV+9yzZczqexYVLWpoD23ffeCZm0blnQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rTmFno3VVOcuiS187R5Tt1PSg8tuRiXOU3txnA/BwV0=;
 b=qeaRiDuLK+HVaxsQ/tYySX6mja5YfsqBPcQhcSu0hd99ypPSZnNdnBetG0hwsUw+77KN55AV4N25Pqw0Rb5HUOxfPBZWXPw6y4YNg6sdXTqql/0dRlJnJv0eP6RzjVyxEw+FsweGrUOhhoLD8yPzatTe0TI7wECtIyu2nGuSneo=
Received: from DS0PR10MB7224.namprd10.prod.outlook.com (2603:10b6:8:f5::14) by
 CH0PR10MB4987.namprd10.prod.outlook.com (2603:10b6:610:c1::12) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.8005.13; Mon, 23 Sep 2024 17:04:07 +0000
Received: from DS0PR10MB7224.namprd10.prod.outlook.com
 ([fe80::c57:383f:cfb2:47f8]) by DS0PR10MB7224.namprd10.prod.outlook.com
 ([fe80::c57:383f:cfb2:47f8%7]) with mapi id 15.20.7982.012; Mon, 23 Sep 2024
 17:04:07 +0000
Message-ID: <ee12cfd5-6e89-42c7-abee-fb216d211451@oracle.com>
Date: Mon, 23 Sep 2024 10:04:04 -0700
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 5/8] i386/memory: Rename PAGE_SIZE to GRUB_PAGE_SIZE
 and make it global
To: Sergii Dmytruk <sergii.dmytruk@3mdeb.com>, grub-devel@gnu.org
References: <cover.1727025231.git.sergii.dmytruk@3mdeb.com>
 <ad9539ac6eb2ddf1f0a2255f6cc7581d6f999914.1727025231.git.sergii.dmytruk@3mdeb.com>
Content-Language: en-US
In-Reply-To: <ad9539ac6eb2ddf1f0a2255f6cc7581d6f999914.1727025231.git.sergii.dmytruk@3mdeb.com>
X-ClientProxiedBy: BY5PR17CA0036.namprd17.prod.outlook.com
 (2603:10b6:a03:1b8::49) To DS0PR10MB7224.namprd10.prod.outlook.com
 (2603:10b6:8:f5::14)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR10MB7224:EE_|CH0PR10MB4987:EE_
X-MS-Office365-Filtering-Correlation-Id: dba53811-330c-449a-a42c-08dcdbf1bc14
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?bjFaNVJUalFzTEkvL2NjY3ZUWVBIdW1tSDlhQU9scVZvTm5HRHVRa1EvVW02?=
 =?utf-8?B?blowd0VBWERxNjkzYTdWelc0SmRiUDVYUkxjdDN2QjVsRFR5UEdrSS9oNm5G?=
 =?utf-8?B?aDlCUWN6UDUvSjNoNThQdS93L01QTkFzNTBiWmwyM1UzS1RLK0xTZFJqaXRG?=
 =?utf-8?B?ZDJvNjA4S1M5ZXNhWjY4RXltZ3R5dE9PNWtGci9UKzk4WGhtSkN5T0pHNFlr?=
 =?utf-8?B?aWE4YkZiTm9CaE1jQnRBeHhZQWcxc0RvZ05JQTdNdmlxcm9kSDMxMUEvQktI?=
 =?utf-8?B?a21GejNOb2F3YjZHRm1aUmdVeWpkM1JCWjk5TERpeXBjRDVYT3o4aDBBaVJY?=
 =?utf-8?B?dTE2RWVoTXM3RE1ja1ZLNlltWE41b21SWFh4UmprYWVBaTdTNzQyVXAyUnBa?=
 =?utf-8?B?eWNnejhBM1Z5S1BSZnhpbnExUHRFb1IwU3hSQ1JiSzgyNmhJdnN6TmpwdmdZ?=
 =?utf-8?B?MlljR1M4YXZCeXlGWWRDRHQwY3dUb0J5dXZPZi92YTJpV1JjYVBDMExLNHN5?=
 =?utf-8?B?UlBxMDIrdThyZ1V3Y3ErR3BEU3FVUk9aNVlaVnpaRVJPaG9iZGFGaEQvSFRp?=
 =?utf-8?B?ZnhlUDVjVnV4UlozSUtsQ1FBbTFteUZET2ZaV1VkWUU3R3BPNkRuVDhPT1NV?=
 =?utf-8?B?Qit0aGN1TjdyakgyaXZWeVl0MC81dlFOUEhjdFZXZ05BN1VSUEhYQjFZTTFH?=
 =?utf-8?B?N2hkYlUvMm5jRTJlYzNxSTI0Uk9OcDRUbEZLMHIrS1duaDlZQUNQWS82WnFB?=
 =?utf-8?B?MVBnWVRqbTBVaWNaSkhFMjZ1UjRBRlRpM0E5Z1o3T1V5Z3p6OWl3ZnZ0MkVK?=
 =?utf-8?B?VHdBT0RrOGxtV05OVmZ2Qmt2bnVsVGpIK1ZSem91enRBY3VxbTJkczVKdFVF?=
 =?utf-8?B?UWVQUGwxUFg0ZzVDQklwRFdvbWVGaVVjakR3N3VRbkxuOVpsZDAyU045ZWlm?=
 =?utf-8?B?cm1UdWgwZm9qcksxb1dQNFhXYXl0ck9PSjdXWnhrNElMaUxhMkNDcFFmWW04?=
 =?utf-8?B?WG1YSjRTVUF2TjFPVVNDbW1TRFlyaXVSMkVmYmJXazBwWHorM2FwNFJBWSsx?=
 =?utf-8?B?eVd6MVNoNnZSK29FSGJqaGdoUytkeXV3b2x5bFhUVlkweSsvREhwVDFKVlFr?=
 =?utf-8?B?NWYxdFgyaGY0QlE5dThpbXMrVWg3OXdQeng1L0R0eURMdXZ0aVhGK1BDYk9p?=
 =?utf-8?B?dGphNkt2UzY2Q1BwL20xYUtNRXpRNElKQ29Cc2ZPRW9GM0pCYmRwTHZkb1dv?=
 =?utf-8?B?c1M2amZaK2luZWdodHI3alh3di9yOWx5Q3p4YnMzTEF2cE5CU0F5ZnpkNGhk?=
 =?utf-8?B?Z2JPdU00ZEdxUzFkN2diblFUTUV4VVRkL1REd1pmYVFONGVZTm5KTS9NRWVP?=
 =?utf-8?B?WjcySkZKSEpLZlRyZlNVOXhpWjdVNmxMcWFJcStPbmpoRThFcUZxMk8yWEto?=
 =?utf-8?B?cU1FVnZCd3ZmSzlWR3Q5ZFVhVURDRTQwanBFelRUamJvZjNaajFzbkg2VUZU?=
 =?utf-8?B?NFN5SEthUm9vL3BndlJMRmlvMlNKb2JJMkJ6bFlpQW9WTmNZdmdwbnFvOVJI?=
 =?utf-8?B?Ny85eHRTWFBQWXlvWXJBVFB1OU5zZEJiMWxXSVduWWtqa3BFak9yR3FxUm1y?=
 =?utf-8?B?OXh5UmZKbWd1UE8rTlhOdXBkcUZHUklLa2hWckVmaHFjSFJEYm5yRUROMFZy?=
 =?utf-8?B?djIrOFpleXBQcW9oMVdDSHdPSVgvVHdzNDAwRjg2bmFFU2Znam1LUFdnPT0=?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR10MB7224.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NDg2b1p6N0lGWHUwYnVONlNucW5KcmVXNFJJeHJweTVOamtjR0VjTFZEWUNw?=
 =?utf-8?B?UE9mV2t6bEZEQnNjbmZVVW1DbDFZbmVrRjJmQUlGKzBNUk1LTlRpMXVIN21v?=
 =?utf-8?B?R29TamZhYTRHTmtGajhKaHZ6NWdpUzhpV2ZpaTlBeEM0YjI3dDF6SmNqUk1T?=
 =?utf-8?B?b2JkT1E5blp3SWNPSXVZZjdtdmlaNWNZUmUvZEdaUzNDaTRJelZ2bE4xL1FW?=
 =?utf-8?B?Y2hEVSsyQW5hNnlHT0pTTnY5Tzc1anBVWGxyRlg5K2E0TzRIZG9BWWNBR2ox?=
 =?utf-8?B?NW9TU0RlRHNoeXZqMTlWNVJ3cmxrU080MGlMQ2R0bDUzOTlmMk9WdGFOU2FS?=
 =?utf-8?B?cStaT2JRcFRkYU9IdDJkWkdJeWxTTXphZVJMN2Y2UGRFQlNxK3U2Q3U0Q0R1?=
 =?utf-8?B?V2pqYnVFL2tReC9rdmdad2FmNWJHd0E2WnMzaGVSTlR0TG5XTTFWcDBpNjRK?=
 =?utf-8?B?czRDVGxaNFB1ZGpEbE9aN0ZTOThxYTl6cEVwZlRkTXZ0VXBUWElaNlZpRFBG?=
 =?utf-8?B?MW1VMDVwTjRIQVBDem1mcDNWa0k2NGtQRDQyOU0wcjU1eXlYc2pnMjNNZlFK?=
 =?utf-8?B?dVZuWWFRY2xGd004NVlnVndhalRpelNXN3NPVmNNTG5XRmkxN3pPY2UxK3R5?=
 =?utf-8?B?TFhjOGZ0L1ZrUVhiWnFkYS9pRVFWZ1NVZU5oaVNLR2k2YVlPVUQwWEZDa0lT?=
 =?utf-8?B?eTNSc29FT0xQU3dWb2FmOGdHS3l1QWhQQ1FwMFdvVEdNNERPMk5nQ1QrVURh?=
 =?utf-8?B?RXVFQ0VhaXZ0L2cvUG1ybkcvd054eU9JcUxjL3VlMVhrSkFVOFZJVUF5cXpJ?=
 =?utf-8?B?NnV0cTNxTlN4TURocWNrMkJjQjVjNjVEc2ZJTnQycE1jSFpYTGtkV251T0d5?=
 =?utf-8?B?QmdCS2RKSmhRYUlXOEE5c0toSkw5MTVma2EreDQvankybjFwU3o4TVljSG9Q?=
 =?utf-8?B?VnFNTVZCVmJ6bFdBVFNhczZoMlIwWlBCY1R0dWxkSlpFb0UzYzR6Vis3VzI1?=
 =?utf-8?B?MmM0SlV3Vlp4aGJIS05wcmFBdmVRNEFaaWNOOEY5V1FsZ0JVdnZHNWFpZGFP?=
 =?utf-8?B?cEwvMjZ3V3dSdFhCdmZHS0NDYWE5ekR1NHJBL0ZqOWluMk5ZcFI4ODduRUNW?=
 =?utf-8?B?WXZ4U05uUzlhdXd0UE1TZW5xNFdOdVJod2wyLytVWGNMdDFobFVlbDgwS1Nj?=
 =?utf-8?B?RWpXSFU0WnJ2TWYzZUtSQkdmVXhNdDVqLzk4YS9PVUUrTmEwaWxicHQrbjNx?=
 =?utf-8?B?YlZrYUlEbDFzdE11T2JrYTRpOWVYK2dSZ1FJSVhxY3M0U2x2d1E4b2NLTHNp?=
 =?utf-8?B?Wmp6MGd5VTNxVlIxNXdvNzc1MU80ZHhsR0tBU1kwMmpwWmgzWEU4YUdmR2Nn?=
 =?utf-8?B?Y0l3c2NaY3lHSkIyNGtnUHJxRElYcWlGTEVkTGhUMXZlZmtsN1NWK2FEeUx4?=
 =?utf-8?B?NnFlUUFhaWFxT081UHU4N1EwdWZRN3FpVEN4NFIwZWNNV1h0YmVjYVNqTU95?=
 =?utf-8?B?REVMV25SN0daM0hKWVY0dzhEMGNEVFF0M1FNZEQxOVRoQVVpSzc0eHhvVlpO?=
 =?utf-8?B?OFlvTXZPV0YxMDNJVWNlSnNjUGxtdi9XMjJjVWdFcUZWeGNSdlhRbkVlaFpV?=
 =?utf-8?B?RVRTNHhNRHIyOWtuTzZ5U3J5UG80NG5ZdjlDY05HbUM1Nk4wU1BTMmdMS2I1?=
 =?utf-8?B?UzVVVUtoU3dvelUzcHdPdnJpSTMzUklQZ3hZNDM4NXdnZWNtdTZqaUpMK0JC?=
 =?utf-8?B?UXN3djFhVGNwbU5PVlcwZjBtOEEwMXcvbG1RMVAwV0NTY3VPYUZBWktZMkJt?=
 =?utf-8?B?NHNmdEczeE55WDZlZS82amhkYk11VGtOYXJnUmcyY3R5Z1NDSTAwMzB6MHNs?=
 =?utf-8?B?bXZidHJ4T3pVaFNmS3U1U0JGYkQvanNha3pEVXd4OG9QZHVVcURZeXF4bzV2?=
 =?utf-8?B?VnZiekIzN1F2YjNMbGpOK2NLUDhEL3JVZU84SkFUMnM0OTFOdmo0dHdkMGw3?=
 =?utf-8?B?QWN1NnJIV3FRYys0bjE1Yis1b2xHaFdYZ0Fsa3YzaVlNRzBDZEZ2T1htT29n?=
 =?utf-8?B?ZEM3eWRPclNlQ1dmUG0rYnd4WENWNVgyS0dYNUk4eEZRVmw1V3J4SXdNV1BW?=
 =?utf-8?B?Tmh5cjR5ZDZVS25DSFU3VFNVWGw4eTdpVzRrdGd3azNQUzVkNnA5ajVaaW8y?=
 =?utf-8?B?dEE9PQ==?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: GQKx2qkPtV46GXAi58i16BZE21vSY1zI5sGOAQe/VnUaPzCu2is0dhk1HGrWOjKBNm1Q/wrExaMNFSaWstehmOID8UJcBcQt/wWjFAHle4vV5MLdis9XoMNYxjNGAvnHIXpxCDy43lpTaWFbdD3gxcnZCqH0dz9W1h8iunZHOghwdgoEdQHnTMPOOaBd9YjWPWoEw9Y08PpE8I4q1SjeGSpriBtWWteFTeFi7PjoMuxU8IqExdAZZmmOuS0VWR0kcrDL6jyXN1Pz4d9XC7P+75mOPJxNc4+HeboqqkOPrwVWQ3XhJ/gcyW2ll7mx1BF25/r05TMNX3BtUl9FLGwZPhLCXsVFMfhyKvACOojpIPGydzPiTkZEl32+wNgyRtOzY2jcNft5+RLvTXqnqwrffAZNHdo7Al0vfhkAK4VYUYIBEVfI7FTXlMGDQMGBcNLraqaUEDA8rAOkEOuDN6EDJoe7bSFF6U5iT9BApni0Sb16Xe8OXYP6/3OVNoo41mfDEwjk6R5pYf9nr+ejOrD6gKTE0adSf3Wkx08x6vJskaeI53DkB/q97+Z4pP0vCUHSlQnbrvQ1F+Emqeq0SVV46/BHmFbSJogBWsGIukd3Jx8=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dba53811-330c-449a-a42c-08dcdbf1bc14
X-MS-Exchange-CrossTenant-AuthSource: DS0PR10MB7224.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Sep 2024 17:04:07.0403 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: n1ZoigKQzQ5rV1Mku6veZ0wORvxZ51xjfpDw8Qnzti1rxV3XstWsv/O9bBpUXOF+qyBY6WQSLNv4gOGyMBdWzKdW9m+BNlQHWp35SJ0rw+0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR10MB4987
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.60.29
 definitions=2024-09-23_13,2024-09-23_01,2024-09-02_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 phishscore=0 spamscore=0
 bulkscore=0 suspectscore=0 malwarescore=0 mlxscore=0 mlxlogscore=999
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2408220000
 definitions=main-2409230127
X-Proofpoint-GUID: 8ydGVFOl0d7Q6VxIrXPfh6tmacNl3ZdH
X-Proofpoint-ORIG-GUID: 8ydGVFOl0d7Q6VxIrXPfh6tmacNl3ZdH
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=ross.philipson@oracle.com; helo=mx0b-00069f02.pphosted.com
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
From: Ross Philipson via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: ross.philipson@oracle.com, trenchboot-devel@googlegroups.com
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gOS8yMi8yNCAxMDoxNyBBTSwgU2VyZ2lpIERteXRydWsgd3JvdGU6Cj4gRnJvbTogRGFuaWVs
IEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KPiAKPiBTdWJzZXF1ZW50IHBhdGNoZXMg
d2lsbCB1c2UgdGhhdCBjb25zdGFudC4KPiAKPiBTaWduZWQtb2ZmLWJ5OiBEYW5pZWwgS2lwZXIg
PGRhbmllbC5raXBlckBvcmFjbGUuY29tPgo+IFNpZ25lZC1vZmYtYnk6IFNlcmdpaSBEbXl0cnVr
IDxzZXJnaWkuZG15dHJ1a0AzbWRlYi5jb20+CgpSZXZpZXdlZC1ieTogUm9zcyBQaGlsaXBzb24g
PHJvc3MucGhpbGlwc29uQG9yYWNsZS5jb20+Cgo+IC0tLQo+ICAgZ3J1Yi1jb3JlL2xvYWRlci9p
Mzg2L3hlbi5jIHwgMzUgKysrKysrKysrKysrKysrKystLS0tLS0tLS0tLS0tLS0tLS0KPiAgIGlu
Y2x1ZGUvZ3J1Yi9pMzg2L21lbW9yeS5oICB8ICAxICsKPiAgIDIgZmlsZXMgY2hhbmdlZCwgMTgg
aW5zZXJ0aW9ucygrKSwgMTggZGVsZXRpb25zKC0pCj4gCj4gZGlmZiAtLWdpdCBhL2dydWItY29y
ZS9sb2FkZXIvaTM4Ni94ZW4uYyBiL2dydWItY29yZS9sb2FkZXIvaTM4Ni94ZW4uYwo+IGluZGV4
IDUyMDM2NzczMi4uZGNkZjAwNWRmIDEwMDY0NAo+IC0tLSBhL2dydWItY29yZS9sb2FkZXIvaTM4
Ni94ZW4uYwo+ICsrKyBiL2dydWItY29yZS9sb2FkZXIvaTM4Ni94ZW4uYwo+IEBAIC05Miw4ICs5
Miw3IEBAIHN0YXRpYyBzdHJ1Y3QgeGVuX2xvYWRlcl9zdGF0ZSB4ZW5fc3RhdGU7Cj4gICAKPiAg
IHN0YXRpYyBncnViX2RsX3QgbXlfbW9kOwo+ICAgCj4gLSNkZWZpbmUgUEFHRV9TSVpFICgxVUwg
PDwgR1JVQl9QQUdFX1NISUZUKQo+IC0jZGVmaW5lIE1BWF9NT0RVTEVTIChQQUdFX1NJWkUgLyBz
aXplb2YgKHN0cnVjdCB4ZW5fbXVsdGlib290X21vZF9saXN0KSkKPiArI2RlZmluZSBNQVhfTU9E
VUxFUyAoR1JVQl9QQUdFX1NJWkUgLyBzaXplb2YgKHN0cnVjdCB4ZW5fbXVsdGlib290X21vZF9s
aXN0KSkKPiAgICNkZWZpbmUgU1RBQ0tfU0laRSAxMDQ4NTc2Cj4gICAjZGVmaW5lIEFERElUSU9O
QUxfU0laRSAoMSA8PCAxOSkKPiAgICNkZWZpbmUgQUxJR05fU0laRSAoMSA8PCAyMikKPiBAQCAt
MjI5LDcgKzIyOCw3IEBAIGdlbmVyYXRlX3BhZ2VfdGFibGUgKGdydWJfeGVuX21mbl90ICptZm5f
bGlzdCkKPiAgIAo+ICAgICBmb3IgKG0xID0gMDsgbTEgPCB4ZW5fc3RhdGUubl9tYXBwaW5nczsg
bTErKykKPiAgICAgICBncnViX21lbXNldCAoeGVuX3N0YXRlLm1hcHBpbmdzW20xXS53aGVyZSwg
MCwKPiAtCQkgeGVuX3N0YXRlLm1hcHBpbmdzW20xXS5hcmVhLm5fcHRfcGFnZXMgKiBQQUdFX1NJ
WkUpOwo+ICsJCSB4ZW5fc3RhdGUubWFwcGluZ3NbbTFdLmFyZWEubl9wdF9wYWdlcyAqIEdSVUJf
UEFHRV9TSVpFKTsKPiAgIAo+ICAgICBmb3IgKGwgPSBOVU1CRVJfT0ZfTEVWRUxTIC0gMTsgbCA+
PSAwOyBsLS0pCj4gICAgICAgewo+IEBAIC0zMjQsNyArMzIzLDcgQEAgZ3J1Yl94ZW5fcDJtX2Fs
bG9jICh2b2lkKQo+ICAgCj4gICAgIG1hcCA9IHhlbl9zdGF0ZS5tYXBwaW5ncyArIHhlbl9zdGF0
ZS5uX21hcHBpbmdzOwo+ICAgICBwMm1zaXplID0gQUxJR05fVVAgKHNpemVvZiAoZ3J1Yl94ZW5f
bWZuX3QpICoKPiAtCQkgICAgICBncnViX3hlbl9zdGFydF9wYWdlX2FkZHItPm5yX3BhZ2VzLCBQ
QUdFX1NJWkUpOwo+ICsJCSAgICAgIGdydWJfeGVuX3N0YXJ0X3BhZ2VfYWRkci0+bnJfcGFnZXMs
IEdSVUJfUEFHRV9TSVpFKTsKPiAgICAgaWYgKHhlbl9zdGF0ZS54ZW5faW5mLmhhc19wMm1fYmFz
ZSkKPiAgICAgICB7Cj4gICAgICAgICBlcnIgPSBnZXRfcGd0YWJsZV9zaXplICh4ZW5fc3RhdGUu
eGVuX2luZi5wMm1fYmFzZSwKPiBAQCAtMzgwLDkgKzM3OSw5IEBAIGdydWJfeGVuX3NwZWNpYWxf
YWxsb2MgKHZvaWQpCj4gICAgIHhlbl9zdGF0ZS5zdGF0ZS5zdGFydF9pbmZvID0geGVuX3N0YXRl
Lm1heF9hZGRyICsgeGVuX3N0YXRlLnhlbl9pbmYudmlydF9iYXNlOwo+ICAgICB4ZW5fc3RhdGUu
dmlydF9zdGFydF9pbmZvID0gZ2V0X3ZpcnR1YWxfY3VycmVudF9hZGRyZXNzIChjaCk7Cj4gICAg
IHhlbl9zdGF0ZS5tYXhfYWRkciA9Cj4gLSAgICBBTElHTl9VUCAoeGVuX3N0YXRlLm1heF9hZGRy
ICsgc2l6ZW9mICh4ZW5fc3RhdGUubmV4dF9zdGFydCksIFBBR0VfU0laRSk7Cj4gKyAgICBBTElH
Tl9VUCAoeGVuX3N0YXRlLm1heF9hZGRyICsgc2l6ZW9mICh4ZW5fc3RhdGUubmV4dF9zdGFydCks
IEdSVUJfUEFHRV9TSVpFKTsKPiAgICAgeGVuX3N0YXRlLmNvbnNvbGVfcGZuID0geGVuX3N0YXRl
Lm1heF9hZGRyID4+IEdSVUJfUEFHRV9TSElGVDsKPiAtICB4ZW5fc3RhdGUubWF4X2FkZHIgKz0g
MiAqIFBBR0VfU0laRTsKPiArICB4ZW5fc3RhdGUubWF4X2FkZHIgKz0gMiAqIEdSVUJfUEFHRV9T
SVpFOwo+ICAgCj4gICAgIHhlbl9zdGF0ZS5uZXh0X3N0YXJ0Lm5yX3BhZ2VzID0gZ3J1Yl94ZW5f
c3RhcnRfcGFnZV9hZGRyLT5ucl9wYWdlczsKPiAgICAgZ3J1Yl9tZW1jcHkgKHhlbl9zdGF0ZS5u
ZXh0X3N0YXJ0Lm1hZ2ljLCBncnViX3hlbl9zdGFydF9wYWdlX2FkZHItPm1hZ2ljLAo+IEBAIC00
MzEsOSArNDMwLDkgQEAgZ3J1Yl94ZW5fcHRfYWxsb2MgKHZvaWQpCj4gICAgICAgICAvKiBNYXAg
dGhlIHJlbG9jYXRvciBwYWdlIGVpdGhlciBhdCB2aXJ0dWFsIDAgb3IgYWZ0ZXIgZW5kIG9mIGFy
ZWEuICovCj4gICAgICAgICBucl9uZWVkX3BhZ2VzID0gbnJfaW5mb19wYWdlcyArIG1hcC0+YXJl
YS5uX3B0X3BhZ2VzOwo+ICAgICAgICAgaWYgKHhlbl9zdGF0ZS54ZW5faW5mLnZpcnRfYmFzZSkK
PiAtCWVyciA9IGdldF9wZ3RhYmxlX3NpemUgKDAsIFBBR0VfU0laRSwgbnJfbmVlZF9wYWdlcyk7
Cj4gKwllcnIgPSBnZXRfcGd0YWJsZV9zaXplICgwLCBHUlVCX1BBR0VfU0laRSwgbnJfbmVlZF9w
YWdlcyk7Cj4gICAgICAgICBlbHNlCj4gLQllcnIgPSBnZXRfcGd0YWJsZV9zaXplICh0cnlfdmly
dF9lbmQsIHRyeV92aXJ0X2VuZCArIFBBR0VfU0laRSwKPiArCWVyciA9IGdldF9wZ3RhYmxlX3Np
emUgKHRyeV92aXJ0X2VuZCwgdHJ5X3ZpcnRfZW5kICsgR1JVQl9QQUdFX1NJWkUsCj4gICAJCQkJ
bnJfbmVlZF9wYWdlcyk7Cj4gICAgICAgICBpZiAoZXJyKQo+ICAgCXJldHVybiBlcnI7Cj4gQEAg
LTUzOCw3ICs1MzcsNyBAQCBncnViX3hlbl9ib290ICh2b2lkKQo+ICAgCj4gICAgIHJldHVybiBn
cnViX3JlbG9jYXRvcl94ZW5fYm9vdCAoeGVuX3N0YXRlLnJlbG9jYXRvciwgeGVuX3N0YXRlLnN0
YXRlLCBucl9wYWdlcywKPiAgIAkJCQkgIHhlbl9zdGF0ZS54ZW5faW5mLnZpcnRfYmFzZSA8Cj4g
LQkJCQkgIFBBR0VfU0laRSA/IHBhZ2Uyb2Zmc2V0IChucl9wYWdlcykgOiAwLAo+ICsJCQkJICBH
UlVCX1BBR0VfU0laRSA/IHBhZ2Uyb2Zmc2V0IChucl9wYWdlcykgOiAwLAo+ICAgCQkJCSAgeGVu
X3N0YXRlLnBndGJsX2VuZCAtIDEsCj4gICAJCQkJICBwYWdlMm9mZnNldCAoeGVuX3N0YXRlLnBn
dGJsX2VuZCAtIDEpICsKPiAgIAkJCQkgIHhlbl9zdGF0ZS54ZW5faW5mLnZpcnRfYmFzZSk7Cj4g
QEAgLTY3Nyw3ICs2NzYsNyBAQCBncnViX2NtZF94ZW4gKGdydWJfY29tbWFuZF90IGNtZCBfX2F0
dHJpYnV0ZV9fICgodW51c2VkKSksCj4gICAgICAgICBnb3RvIGZhaWw7Cj4gICAgICAgfQo+ICAg
Cj4gLSAgaWYgKHhlbl9zdGF0ZS54ZW5faW5mLnZpcnRfYmFzZSAmIChQQUdFX1NJWkUgLSAxKSkK
PiArICBpZiAoeGVuX3N0YXRlLnhlbl9pbmYudmlydF9iYXNlICYgKEdSVUJfUEFHRV9TSVpFIC0g
MSkpCj4gICAgICAgewo+ICAgICAgICAgZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFEX09TLCAidW5h
bGlnbmVkIHZpcnRfYmFzZSIpOwo+ICAgICAgICAgZ290byBmYWlsOwo+IEBAIC03MDAsMTAgKzY5
OSwxMCBAQCBncnViX2NtZF94ZW4gKGdydWJfY29tbWFuZF90IGNtZCBfX2F0dHJpYnV0ZV9fICgo
dW51c2VkKSksCj4gICAgICAgICBrZXJuX3N0YXJ0ID0gZ3J1Yl9taW4gKGtlcm5fc3RhcnQsIHhl
bl9zdGF0ZS54ZW5faW5mLmh5cGVyY2FsbF9wYWdlIC0KPiAgIAkJCQkJIHhlbl9zdGF0ZS54ZW5f
aW5mLnZpcnRfYmFzZSk7Cj4gICAgICAgICBrZXJuX2VuZCA9IGdydWJfbWF4IChrZXJuX2VuZCwg
eGVuX3N0YXRlLnhlbl9pbmYuaHlwZXJjYWxsX3BhZ2UgLQo+IC0JCQkJICAgICB4ZW5fc3RhdGUu
eGVuX2luZi52aXJ0X2Jhc2UgKyBQQUdFX1NJWkUpOwo+ICsJCQkJICAgICB4ZW5fc3RhdGUueGVu
X2luZi52aXJ0X2Jhc2UgKyBHUlVCX1BBR0VfU0laRSk7Cj4gICAgICAgfQo+ICAgCj4gLSAgeGVu
X3N0YXRlLm1heF9hZGRyID0gQUxJR05fVVAgKGtlcm5fZW5kLCBQQUdFX1NJWkUpOwo+ICsgIHhl
bl9zdGF0ZS5tYXhfYWRkciA9IEFMSUdOX1VQIChrZXJuX2VuZCwgR1JVQl9QQUdFX1NJWkUpOwo+
ICAgCj4gICAKPiAgICAgaWYgKGdydWJfc3ViIChrZXJuX2VuZCwga2Vybl9zdGFydCwgJnN6KSkK
PiBAQCAtNzMwLDcgKzcyOSw3IEBAIGdydWJfY21kX3hlbiAoZ3J1Yl9jb21tYW5kX3QgY21kIF9f
YXR0cmlidXRlX18gKCh1bnVzZWQpKSwKPiAgICAgaWYgKHhlbl9zdGF0ZS54ZW5faW5mLmhhc19o
eXBlcmNhbGxfcGFnZSkKPiAgICAgICB7Cj4gICAgICAgICB1bnNpZ25lZCBpOwo+IC0gICAgICBm
b3IgKGkgPSAwOyBpIDwgUEFHRV9TSVpFIC8gSFlQRVJDQUxMX0lOVEVSRkFDRV9TSVpFOyBpKysp
Cj4gKyAgICAgIGZvciAoaSA9IDA7IGkgPCBHUlVCX1BBR0VfU0laRSAvIEhZUEVSQ0FMTF9JTlRF
UkZBQ0VfU0laRTsgaSsrKQo+ICAgCXNldF9oeXBlcmNhbGxfaW50ZXJmYWNlICgoZ3J1Yl91aW50
OF90ICopIGtlcm5fY2h1bmtfc3JjICsKPiAgIAkJCQkgaSAqIEhZUEVSQ0FMTF9JTlRFUkZBQ0Vf
U0laRSArCj4gICAJCQkJIHhlbl9zdGF0ZS54ZW5faW5mLmh5cGVyY2FsbF9wYWdlIC0KPiBAQCAt
ODI4LDcgKzgyNyw3IEBAIGdydWJfY21kX2luaXRyZCAoZ3J1Yl9jb21tYW5kX3QgY21kIF9fYXR0
cmlidXRlX18gKCh1bnVzZWQpKSwKPiAgIAkJKHVuc2lnbmVkKSAoeGVuX3N0YXRlLm1heF9hZGRy
ICsgeGVuX3N0YXRlLnhlbl9pbmYudmlydF9iYXNlKSwKPiAgIAkJKHVuc2lnbmVkKSBzaXplKTsK
PiAgIAo+IC0gIHhlbl9zdGF0ZS5tYXhfYWRkciA9IEFMSUdOX1VQICh4ZW5fc3RhdGUubWF4X2Fk
ZHIgKyBzaXplLCBQQUdFX1NJWkUpOwo+ICsgIHhlbl9zdGF0ZS5tYXhfYWRkciA9IEFMSUdOX1VQ
ICh4ZW5fc3RhdGUubWF4X2FkZHIgKyBzaXplLCBHUlVCX1BBR0VfU0laRSk7Cj4gICAKPiAgIGZh
aWw6Cj4gICAgIGdydWJfaW5pdHJkX2Nsb3NlICgmaW5pdHJkX2N0eCk7Cj4gQEAgLTg4Miw3ICs4
ODEsNyBAQCBncnViX2NtZF9tb2R1bGUgKGdydWJfY29tbWFuZF90IGNtZCBfX2F0dHJpYnV0ZV9f
ICgodW51c2VkKSksCj4gICAgICAgewo+ICAgICAgICAgeGVuX3N0YXRlLnhlbl9pbmYudW5tYXBw
ZWRfaW5pdHJkID0gMDsKPiAgICAgICAgIHhlbl9zdGF0ZS5uX21vZHVsZXMgPSAwOwo+IC0gICAg
ICB4ZW5fc3RhdGUubWF4X2FkZHIgPSBBTElHTl9VUCAoeGVuX3N0YXRlLm1heF9hZGRyLCBQQUdF
X1NJWkUpOwo+ICsgICAgICB4ZW5fc3RhdGUubWF4X2FkZHIgPSBBTElHTl9VUCAoeGVuX3N0YXRl
Lm1heF9hZGRyLCBHUlVCX1BBR0VfU0laRSk7Cj4gICAgICAgICB4ZW5fc3RhdGUubW9kdWxlc190
YXJnZXRfc3RhcnQgPSB4ZW5fc3RhdGUubWF4X2FkZHI7Cj4gICAgICAgICB4ZW5fc3RhdGUubmV4
dF9zdGFydC5tb2Rfc3RhcnQgPQo+ICAgCXhlbl9zdGF0ZS5tYXhfYWRkciArIHhlbl9zdGF0ZS54
ZW5faW5mLnZpcnRfYmFzZTsKPiBAQCAtOTAyLDcgKzkwMSw3IEBAIGdydWJfY21kX21vZHVsZSAo
Z3J1Yl9jb21tYW5kX3QgY21kIF9fYXR0cmlidXRlX18gKCh1bnVzZWQpKSwKPiAgIAlNQVhfTU9E
VUxFUyAqIHNpemVvZiAoeGVuX3N0YXRlLm1vZHVsZV9pbmZvX3BhZ2VbMF0pOwo+ICAgICAgIH0K
PiAgIAo+IC0gIHhlbl9zdGF0ZS5tYXhfYWRkciA9IEFMSUdOX1VQICh4ZW5fc3RhdGUubWF4X2Fk
ZHIsIFBBR0VfU0laRSk7Cj4gKyAgeGVuX3N0YXRlLm1heF9hZGRyID0gQUxJR05fVVAgKHhlbl9z
dGF0ZS5tYXhfYWRkciwgR1JVQl9QQUdFX1NJWkUpOwo+ICAgCj4gICAgIGZpbGUgPSBncnViX2Zp
bGVfb3BlbiAoYXJndlswXSwgR1JVQl9GSUxFX1RZUEVfTElOVVhfSU5JVFJEIHwKPiAgIAkJCSAo
bm91bnppcCA/IEdSVUJfRklMRV9UWVBFX05PX0RFQ09NUFJFU1MgOiBHUlVCX0ZJTEVfVFlQRV9O
T05FKSk7Cj4gQEAgLTkyNSw3ICs5MjQsNyBAQCBncnViX2NtZF9tb2R1bGUgKGdydWJfY29tbWFu
ZF90IGNtZCBfX2F0dHJpYnV0ZV9fICgodW51c2VkKSksCj4gICAKPiAgICAgeGVuX3N0YXRlLm1v
ZHVsZV9pbmZvX3BhZ2VbeGVuX3N0YXRlLm5fbW9kdWxlc10uY21kbGluZSA9Cj4gICAgICAgeGVu
X3N0YXRlLm1heF9hZGRyIC0geGVuX3N0YXRlLm1vZHVsZXNfdGFyZ2V0X3N0YXJ0Owo+IC0gIHhl
bl9zdGF0ZS5tYXhfYWRkciA9IEFMSUdOX1VQICh4ZW5fc3RhdGUubWF4X2FkZHIgKyBjbWRsaW5l
X2xlbiwgUEFHRV9TSVpFKTsKPiArICB4ZW5fc3RhdGUubWF4X2FkZHIgPSBBTElHTl9VUCAoeGVu
X3N0YXRlLm1heF9hZGRyICsgY21kbGluZV9sZW4sIEdSVUJfUEFHRV9TSVpFKTsKPiAgIAo+ICAg
ICBpZiAoc2l6ZSkKPiAgICAgICB7Cj4gQEAgLTk1Miw3ICs5NTEsNyBAQCBncnViX2NtZF9tb2R1
bGUgKGdydWJfY29tbWFuZF90IGNtZCBfX2F0dHJpYnV0ZV9fICgodW51c2VkKSksCj4gICAgIHhl
bl9zdGF0ZS5uX21vZHVsZXMrKzsKPiAgICAgZ3J1Yl9kcHJpbnRmICgieGVuIiwgIm1vZHVsZSwg
YWRkcj0weCV4LCBzaXplPTB4JXhcbiIsCj4gICAJCSh1bnNpZ25lZCkgeGVuX3N0YXRlLm1heF9h
ZGRyLCAodW5zaWduZWQpIHNpemUpOwo+IC0gIHhlbl9zdGF0ZS5tYXhfYWRkciA9IEFMSUdOX1VQ
ICh4ZW5fc3RhdGUubWF4X2FkZHIgKyBzaXplLCBQQUdFX1NJWkUpOwo+ICsgIHhlbl9zdGF0ZS5t
YXhfYWRkciA9IEFMSUdOX1VQICh4ZW5fc3RhdGUubWF4X2FkZHIgKyBzaXplLCBHUlVCX1BBR0Vf
U0laRSk7Cj4gICAKPiAgIAo+ICAgZmFpbDoKPiBkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnViL2kz
ODYvbWVtb3J5LmggYi9pbmNsdWRlL2dydWIvaTM4Ni9tZW1vcnkuaAo+IGluZGV4IDdiZTU3ZDZk
Ny4uYzY0NTI5NjMwIDEwMDY0NAo+IC0tLSBhL2luY2x1ZGUvZ3J1Yi9pMzg2L21lbW9yeS5oCj4g
KysrIGIvaW5jbHVkZS9ncnViL2kzODYvbWVtb3J5LmgKPiBAQCAtMjEsNiArMjEsNyBAQAo+ICAg
I2RlZmluZSBHUlVCX01FTU9SWV9DUFVfSEVBREVSCTEKPiAgIAo+ICAgI2RlZmluZSBHUlVCX1BB
R0VfU0hJRlQJCTEyCj4gKyNkZWZpbmUgR1JVQl9QQUdFX1NJWkUJCSgxVUwgPDwgR1JVQl9QQUdF
X1NISUZUKQo+ICAgCj4gICAvKiBUaGUgZmxhZyBmb3IgcHJvdGVjdGVkIG1vZGUuICAqLwo+ICAg
I2RlZmluZSBHUlVCX01FTU9SWV9DUFVfQ1IwX1BFX09OCQkweDEKCgpfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApH
cnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8v
Z3J1Yi1kZXZlbAo=
