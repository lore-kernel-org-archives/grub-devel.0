Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C027EC3ABB2
	for <grub-devel@archiver.kernel.org>; Mon, 16 Sep 2024 22:46:32 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sqKTz-0002nm-3H; Mon, 16 Sep 2024 18:46:11 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.philipson@oracle.com>)
 id 1sqKTu-0002nT-Rw
 for grub-devel@gnu.org; Mon, 16 Sep 2024 18:46:07 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.philipson@oracle.com>)
 id 1sqKTp-0004Mh-Jc
 for grub-devel@gnu.org; Mon, 16 Sep 2024 18:46:06 -0400
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 48GJbTnF006513;
 Mon, 16 Sep 2024 22:45:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 message-id:date:subject:to:cc:references:from:in-reply-to
 :content-type:content-transfer-encoding:mime-version; s=
 corp-2023-11-20; bh=myy2/y6k4rG/rvGwoF5MAO94aD/uzP6S9RiuWyrbWvw=; b=
 AxosyQbmseiHDuWcvBRBRLyZ/Q2GC47hleazifJ2oCk84MrB19Jur8ExbAHLsOjs
 7GHiwKcdaaBW1LsMSSgrXzzFWL62epU440va5l29hnnP+7eeXqjf9agiH6c9Zgff
 W4z3W6mExJYK5IG9kteoZ16yQDuATcOedD44LSfrsy+h2I0/TUQ+XV55iGT7Ej1h
 UVRutWhiocXAP01tNa0Vwgvgux7R+JFtvro9ZeC/0aHp1sUUP8+lquzQqkdIlOKq
 d+6tstdVe/AIyAFrTrvlwnHLpu6TdcHccOT8AeKgAGkYlmgTLoAhIElr77ZzQa2H
 LZJSXQpm3IDlYonG7/FNjw==
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 41n3rwvm3v-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 16 Sep 2024 22:45:49 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 48GKW5YU017899; Mon, 16 Sep 2024 22:45:48 GMT
Received: from nam10-bn7-obe.outbound.protection.outlook.com
 (mail-bn7nam10lp2045.outbound.protection.outlook.com [104.47.70.45])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 41nycvy0dp-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 16 Sep 2024 22:45:48 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XHwk+yOWnkrmMSKYRYkdVWvdGXjDEYJr85uO0EqR/xVB1fANTiRYkIAA1nNO03WwKrkp32jT3A/YeWP6MI+mCIDlMpbgfKGf6a7s6I5vgc5TxrciCjh6JLmww82C4xRCc3XY7Eu95/Qse0ip7awdsJgDC9DeFTdfXsLvIhBBpbGMJH3lwzGREd6qaaSoN/oYpL+lEfC+vtiUvZap/KbQVJedYXmu4/LZwgTp61kTDXugJZDUe5pb16VnyY6pWLvh8e9ZSilsFw/wZcViTs39ky8/Z+dCZrfF2G6egxvFwJmSyYEvKZhQWuseifns9G9hUE7zECzX5i4GfgcVRNJIig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=myy2/y6k4rG/rvGwoF5MAO94aD/uzP6S9RiuWyrbWvw=;
 b=akeyOA2kt9/oUCs/RNynbAmCt40/ysBxCXYkRzwAcMABDE5y+ol7UGqViUL7fTIcW0pHxoallVqk4Sk5K9eYqnZtj/JnsY/q9bfdXfbfPEvA7dht0K6+yC7W4Jugua41aD11QJTs3adq7ENdF4Ck59d0I0VdAH8D75AHWXnSD3NfTk/cct0gVCY6j60cKtPQg95ea2TLtxVH9PE7Q77PKSIsgvAH+wEtplCcsSLXDdMKkbd9ebvdz8ua4QrSrcvZ0E0ygebg483TKX+SnNNvTQS1Uf55elOjUYj+mtQYIGMxR3ifBB9JeZeMTsVRy0YzsnL9ggOuLgUd/b5hmUTaTA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=myy2/y6k4rG/rvGwoF5MAO94aD/uzP6S9RiuWyrbWvw=;
 b=sp6fMkYqqrsR0vQlryi6ycCbDN/sJdRDaN67F/tS0o/Jrx9aXeLlJAjB0m2CcloMr9UntrXLZru+4fI7/oJSekRxBkiMKq6aNE1EsUll/hZIJlQplNbpVc1HJhJZuwr1gjAZRGke8wEAjeRQwNrGFtKON598odO9eQ/Fs5u+QBQ=
Received: from DS0PR10MB7224.namprd10.prod.outlook.com (2603:10b6:8:f5::14) by
 BN0PR10MB4918.namprd10.prod.outlook.com (2603:10b6:408:12e::9) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.7982.15; Mon, 16 Sep 2024 22:45:46 +0000
Received: from DS0PR10MB7224.namprd10.prod.outlook.com
 ([fe80::c57:383f:cfb2:47f8]) by DS0PR10MB7224.namprd10.prod.outlook.com
 ([fe80::c57:383f:cfb2:47f8%7]) with mapi id 15.20.7982.012; Mon, 16 Sep 2024
 22:45:45 +0000
Message-ID: <28de9fc8-6753-4aec-a08c-8121cee193b2@oracle.com>
Date: Mon, 16 Sep 2024 15:45:43 -0700
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 02/24] i386/msr: Rename grub_msr_read() and
 grub_msr_write()
To: Sergii Dmytruk <sergii.dmytruk@3mdeb.com>, grub-devel@gnu.org
References: <cover.1724676214.git.sergii.dmytruk@3mdeb.com>
 <b8c3d07bbf3592c4a2d7050c6c84d42eaf6c6ff3.1724676214.git.sergii.dmytruk@3mdeb.com>
Content-Language: en-US
In-Reply-To: <b8c3d07bbf3592c4a2d7050c6c84d42eaf6c6ff3.1724676214.git.sergii.dmytruk@3mdeb.com>
X-ClientProxiedBy: PH8PR15CA0001.namprd15.prod.outlook.com
 (2603:10b6:510:2d2::13) To DS0PR10MB7224.namprd10.prod.outlook.com
 (2603:10b6:8:f5::14)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR10MB7224:EE_|BN0PR10MB4918:EE_
X-MS-Office365-Filtering-Correlation-Id: 020cf7b7-633e-48cd-dfd3-08dcd6a14d58
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?UVVJRW53S09mRGNKRHFFeHQ2elMybFdhUHZXNmRRamIzR2ZpTS9TMnJ4eUdE?=
 =?utf-8?B?bHY2cjl5U2pXS283ZlJZUEgrSkVoV2tZTWZOM0NBWjZHY3ZtSW05YW94cVIr?=
 =?utf-8?B?RUh3L20vR0RjUjRGN2pCd0hMbDlTdjBpaDZmMEsyUnRLNWgrQlFMMUJZT2ph?=
 =?utf-8?B?dUsxZ2hpeFd3MmZYZFkra0xiOVM3R1FXR3FOWkh5UlllSVBRT05KYmpiaytU?=
 =?utf-8?B?SW4xa2xlM0hRRnBRNTBuU2xBSUtmR21ubTAyUUI0eFptbTR3UG1kYzduMEhS?=
 =?utf-8?B?MzRvZVgvZWYyMkx2Ny9sY3RkTWFPSmYwZHB1eklaUFpnazZ2YURoYnBsRWIv?=
 =?utf-8?B?MHZiRmlCUWI2dWV0UmFOSGJ4KytjWUIzQVRrdi9xaFpFVG42aGMvRCtVaWJY?=
 =?utf-8?B?c1JseVVVNlNzRUNpczJ3bng4UlY1a1ErSnJ6cWZZcElEQ2Y3SnFIMTBsOGlH?=
 =?utf-8?B?R0I2K3NjQy9kWFN3NkI2NldzZkE0cDd4MnQ0RGRLaWUxczZkdEw1Q3pxbGJL?=
 =?utf-8?B?S2h0U0I4a3JhUDM3b1VYdWdxaERZcGMzNFN6emQwc1Z3eGFPWktucU4wd3lQ?=
 =?utf-8?B?OU5jRlVNUExhWTh0SmFtNTNQNEVReDJEZlZQVG1IRFUrN0VWUUlpd1ZCT1g1?=
 =?utf-8?B?SjhNb09hSHdPSW1rNWtKUmVQZjZiOU5Ta0lYVVV6UkVteXdGWEhDcUdYUFdF?=
 =?utf-8?B?TE5YcVl1R0RvUUFBOG1sY0dhTEQvaGMwVXA5WkdrSzJPOStDcWhhRFl4L2sw?=
 =?utf-8?B?UE1icGk1ZGd5QnVDRldsbEIrQ1hIc2VWeXZmVFg0aGJ5aTlWWUVLTU9Hcm9Q?=
 =?utf-8?B?WXpWZkxIbm02UUE3M1lVSG9iQXFMWXIrMjNxVDZVc1M0ZGFpTFdyMUZ5MEFO?=
 =?utf-8?B?amFzUXM2YXpOYjNVZU1IQ2hlK1ZzeEhZQktCaEZENENPMUxVV2JjM3diZmRH?=
 =?utf-8?B?ZzVac29EM2hodU5OSi9yS0YwVlBuV0hUODZOUUE0QkJtZ2taUjMraDNZanJ4?=
 =?utf-8?B?VDBueElxMEdzR2VUbjB2N1dGeUc0UWZDRHJhVW00WkFtMDdNY0J2SDR2ZVd3?=
 =?utf-8?B?VVJOekFGMGhLa0R4VUovUWsySy9ZVUkvdXR1eTZsU3JMbWovaUQwaktuZzln?=
 =?utf-8?B?VFNJOFRNdWtJTTJMR3BLMGdEd1BlMC9xWmdMQ2ZQcDFwUGpJYmNjWFZzYkxy?=
 =?utf-8?B?VXJLS01rT3gzUDNQQU1MNExDMk1JY1hXTmZBQ0tFcWJVRDZmR2gzQWRHV3V4?=
 =?utf-8?B?S251UkxWVlpPbVdJazExbVhHVVlOeFEzejVwYXczdm1zN0QvV0JHY05UeUdF?=
 =?utf-8?B?WGsrcEViMEhVOXc0SmJ4VXlBai9vbXJTNC9EcXMwR0ZoNDdXeFNWMjF3Qmxq?=
 =?utf-8?B?VEJNNXJvdGhvTXEvUlNrWnRjemtNSkdHNWQzaWdRZ29heVZCb1gyeUN1bW4x?=
 =?utf-8?B?TGIvWkJSeURteVU3Q0JIRHhvYUN3ZGdqNG1TMjIyZVB3UWp5dTlkMkM5WWJR?=
 =?utf-8?B?MDlwOVJxMjQrWkd4RDZtK2oweGxxTHRwcWt2cWFHK2dZRHhHN055Q0tKaGdi?=
 =?utf-8?B?SkZCOGpYS2JhMlBBQ0JRL2hKbzJhUGJPWWFoQkpWU1M0SWVkcWNvWnJVNGZy?=
 =?utf-8?B?V1FFUndVZ3lBMHNaUmNyb3I4M21oNWQvb2o3OFlKOU9zSkMvc0xkd2JxZ0Ni?=
 =?utf-8?B?TzVZMVVDY1hlSWF3dVQ3a28yRGpENW54ellVNEhHNklOMlBXSjlQTEJ3ei8v?=
 =?utf-8?B?dmNEZVVWQitZMCtoYzFYY3Erd25ja2VEdzBSaVV1R05JTnVueDJRS25QZUhw?=
 =?utf-8?B?dlNma0R3Y3FvUzFoemxhZz09?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR10MB7224.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VUg2R2RRT1lFd2ExZzQzekdESlVGZGx0R01IeFFmb20wMk4vbG9vQ0NpWVlY?=
 =?utf-8?B?cjMrS3pydVlNK1dFNjZmYTZ0VG5nVWxLRkZhRThKTU81UFJ4cWkrTkluUGxl?=
 =?utf-8?B?bWhCY0xGZG5yNDMrZlNwb3hQejlKN20xUWh0WGh6TDhNaGRHMVphWHl4Wk1q?=
 =?utf-8?B?ZndGbU81elVDS0pqd1Y5ZmthUTZ5bnZvRXVkazdhWENSMXpGZDBJL3FRYjlB?=
 =?utf-8?B?ZVdHcjVRMXlINWV0RkZTdi8xeTFyS0RseTJSTW5JOVFTcDJkNDNDakZJYVRN?=
 =?utf-8?B?SENmVUtQeUVPOFJNdnd1Nkh4NWh4Y3RJQXBxS0FCbmNQekhURm1ZaDhFdTRU?=
 =?utf-8?B?eTdDM1ArM1NmbUZzdjhReEhKNXhza2hrNm5leStNbUF0TnJPWVUzZFA3cXY1?=
 =?utf-8?B?K2hHVEhWenZMYS91TjFad2pOQWJSVUFaM01tY2ZJUFlwOGdkWkllZDJXUGNF?=
 =?utf-8?B?ZVhvT1FRVDV1M2ViMnhMT2hkNTNPYm5WajFodGJGMmRIRitzSVBnN3B3SnA3?=
 =?utf-8?B?NUlZQUhFMTNYN1U2MU9hSFAvclYzc1JYUmZwWVVlcS80alllL1dWS0ltNUJX?=
 =?utf-8?B?dTR6MzdWenhqM21RVXFsK3UwZHhQVEhuSWl2bkg0YlJvM2FnUFFUaldFVkZ1?=
 =?utf-8?B?SmRJQ29GZGV3V3RBcXF0Y2NYWWlrUzU2QWFFOW9DZk1qWmZ2Q0tsbDE4TnJi?=
 =?utf-8?B?T2lCaDc3dGplR05JVGVCOW9pWFZUR3FYUzhHMXBsTnhKaWtLeUFFK2YrV2gw?=
 =?utf-8?B?WHBEL2pha29jSlZ5Q0xJdDNYWWEwS0tQRW5yTVUrb0U1c1JMWUFmS0dlOTEy?=
 =?utf-8?B?eE1kMm5YZkRSWlI4NzhKbXJHY0x3Q3FnalhTZEpiZVNHS3Iwem5ITDdSMDA2?=
 =?utf-8?B?QTQrbFlHWjdvQXkwRGhpanErbjAwcFFDYjBYZ1cxOUJtN25tS2N4OFFQUllt?=
 =?utf-8?B?R04xd3VCcm9maDcrOTJFRFRLZWN4WjlwZGVQNXdWdGNKVVFHeHBaS3haU0Zj?=
 =?utf-8?B?YjR6bFJNYTBJbWRycVF0b2hieEVOdDdTR3BwUEZMWk51MXAva0ZFM0ZpckJv?=
 =?utf-8?B?WGsyd1VUZFg0bzNjdWQ3NjRNb3E2VGZBVlphSWlmQXdvaS9qc0kyMmozSjVs?=
 =?utf-8?B?MGdRbzlxT09JZGFjaE55MG9OZWV0enpUSHpRS2pVQVIrV0phVGFLL21pNnVG?=
 =?utf-8?B?ZWIvYzlkVTR1RFFXMy9YSzRNL3BVUGlRV3ArREkwemJJMjlndDluazlGQlpt?=
 =?utf-8?B?eFB4QkwwTVUxb1hQem05dGVyS2NWWnEramdhUm5IV2lCUHU3MjVsTWNRbUNO?=
 =?utf-8?B?UGQ1TUNEZWFncHFCc2VKaVp1UFJ0UlFSelJDUzc1SEg4dnpHcGtVZFpFb2Rx?=
 =?utf-8?B?TmIyclZDWHcxMG42NU1zemdKNXlOdFJiTWVxQ2dxOXhERDl5TnhLb3U4K3Ew?=
 =?utf-8?B?ZG8zc1k3bENVTHFFb3JTRkQ4SFRiWEpmMnEzWnBoMk1OckUrWHlLZGh2QWlM?=
 =?utf-8?B?UzRZelFtdkRuVnlweU0zMUluemN5SkhPZTQ4ZlArYzVLTzQ5OFpTZDY1dXF1?=
 =?utf-8?B?MVl1WSt2NDY2dGhuRVlxS0dvWDB4SmZaVnIvN2VaU0hKbFhYUDJaYWtabDhU?=
 =?utf-8?B?eWRQekFCTkRSWDlhWUE3bXlrd3IwTlZpVlZtYkV0SndKT25DengzTHIzWDIz?=
 =?utf-8?B?ZENnUnlqalREcGV5b0RQT0RqT3FjSFBLUUxoMTcyTVpudHYyYWFTc3FqQTdN?=
 =?utf-8?B?VFljUkZJbEd0WkwyYUZyc1RWUk42TmhtSUduKzBxcHdqVWJGVkY3dnB0UURx?=
 =?utf-8?B?UC8wSmtuRWRsb1JBT0xyeUJUdGZPZTgyYlJwaTRsVjE4cXloS3VHTmNvUm9y?=
 =?utf-8?B?dkpVM3I1bDRFR1NIeHVxRUtMVjQxVU5tck5Ta3NUQWw0THhGUEo0ME9VbkFW?=
 =?utf-8?B?TVFET05DRUtwVzRscFRVeHBCQlB6bVNzT3BBcEZHMFZqbTdBbzRrb0JnZm91?=
 =?utf-8?B?UFpjbmdlWnlCdG42S1lLVWRJaGdZSGxYYzFTS3ZLWHBEY1kzdW5WVjhhUDly?=
 =?utf-8?B?ZVVjTlZlTHdJaExHNlhCUXRUc2pjSXdvY0hTMDJMK3hDb3pRN296Y0tpd0FQ?=
 =?utf-8?B?WkFLNjBTSWhyMzZVS08vL25Ib0pvMmJFc2doVkdGT2pHODBnOWNpVUFiYmtU?=
 =?utf-8?B?Ync9PQ==?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: ZPlB1eVhfXolsd4+x/AX7kiSFGCVUd12rl2qUt5G8ATDo6AKaRQVTqQ03VWFC5sQle4HJkjfGkHo2y+pTM4u2y3F4SG5HUDflPP6zJ9ktqbqnh9P+QAxhRteTdtQ/BZlFeomUnBok2TGiYbgS+7VahhLHno6U9Zjwg92xV/1B3Ycv8ZJDW9/3K4BIwXd+w4toN27TFEhko7QCq5fBdLrhbfNDJSUbNvS2tMPvX8+16KPWt+p0+ZXsG53ldqFybaSnZiH/+A1Tcuts+7CEFDrfPuWd8XxDh086KHicxL+e+iOliIpY7ZvsGw2lhml9TW6xV6kpYddsFhz56bP2tJJj8NBvCRBoAPgWKMwZvPEqg+TwFBpl68K6N0aH11pJs3MIupKBF7b6ZGDuLjMxKf2V1fDZl3eNeXDQjP4MVs1cRKfndVaSQqueYpTdjfXzV8gSmj9fWpr7r4y/aoWHRn5o1bWRwkcxLDQWj4J3VqKFEndiVNhJEDamdngE9YCNcKnuHl5QxCiXYl3doOKWpFTMb7wuwOFg7YSu+XTNOJzDtqU3dWZ9extwBc0JS7Cv3hJmg/kzLd4MHo7rRZzHZAMgnBFZ3i4+BGXUaty8oT9iUM=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 020cf7b7-633e-48cd-dfd3-08dcd6a14d58
X-MS-Exchange-CrossTenant-AuthSource: DS0PR10MB7224.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Sep 2024 22:45:45.7193 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MbzFSC06ARBxmrezQvyS9H8cZodTFYB8thzp5P0Oje3nREiQiWM2D4ra+nHWygAQHTrprGpk1oI+sNQTf04B7GWVknR0R64+0r6NueE62y0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN0PR10MB4918
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1039,Hydra:6.0.680,FMLib:17.12.60.29
 definitions=2024-09-16_15,2024-09-16_01,2024-09-02_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 adultscore=0
 spamscore=0 mlxscore=0 phishscore=0 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2408220000 definitions=main-2409160155
X-Proofpoint-GUID: DZaj5hD9xk4UcUDks483S0-oOkAJ79Zt
X-Proofpoint-ORIG-GUID: DZaj5hD9xk4UcUDks483S0-oOkAJ79Zt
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
S2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgo+IAo+IC4uLiB0byBncnViX3JkbXNyKCkg
YW5kIGdydWJfd3Jtc3IoKSByZXNwZWN0aXZlbHkuIE5ldyBuYW1lcyBhcmUgbW9yZQo+IG9idmlv
dXMgdGhhbiBvbGRlciBvbmVzLgoKVGhpcyBwYXRjaCBuZWVkcyBpdHMgY29tbWl0IG1lc3NhZ2Ug
Zml4ZWQgdG8gcmVtb3ZlIHRoZSBlbGxpcHNpcyBhbmQgCmp1c3QgbWFrZSBpdCBhIGNvbXBsZXRl
IHNlbnRlbmNlLgoKQWxzbyBzaW5jZSB5b3UgYXJlIG5vdCB0aGUgYXV0aG9yLCB5b3Ugc2hvdWxk
IGFkZCBhbiBTb0IgZm9yIHlvdXJzZWxmIApzaW5jZSB5b3UgYXJlIHN1Ym1pdHRpbmcgaXQuIFRo
aXMgc2VlbXMgdG8gYmUgYmVzdCBwcmFjdGljZS4KClRoZSBwYXRjaCBpdHNlbGYgbG9va3MgZmlu
ZS4KClRoYW5rcwpSb3NzCgo+IAo+IFNpZ25lZC1vZmYtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVs
LmtpcGVyQG9yYWNsZS5jb20+Cj4gLS0tCj4gICBncnViLWNvcmUvY29tbWFuZHMvaTM4Ni9yZG1z
ci5jIHwgMiArLQo+ICAgZ3J1Yi1jb3JlL2NvbW1hbmRzL2kzODYvd3Jtc3IuYyB8IDIgKy0KPiAg
IGluY2x1ZGUvZ3J1Yi9pMzg2L21zci5oICAgICAgICAgfCA0ICsrLS0KPiAgIDMgZmlsZXMgY2hh
bmdlZCwgNCBpbnNlcnRpb25zKCspLCA0IGRlbGV0aW9ucygtKQo+IAo+IGRpZmYgLS1naXQgYS9n
cnViLWNvcmUvY29tbWFuZHMvaTM4Ni9yZG1zci5jIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2kzODYv
cmRtc3IuYwo+IGluZGV4IGZhNDYyMmY5ZS4uODllY2U3NjU3IDEwMDY0NAo+IC0tLSBhL2dydWIt
Y29yZS9jb21tYW5kcy9pMzg2L3JkbXNyLmMKPiArKysgYi9ncnViLWNvcmUvY29tbWFuZHMvaTM4
Ni9yZG1zci5jCj4gQEAgLTc2LDcgKzc2LDcgQEAgZ3J1Yl9jbWRfbXNyX3JlYWQgKGdydWJfZXh0
Y21kX2NvbnRleHRfdCBjdHh0LCBpbnQgYXJnYywgY2hhciAqKmFyZ3YpCj4gICAgIGlmICgqcHRy
ICE9ICdcMCcpCj4gICAgICAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9BUkdVTUVO
VCwgTl8oImludmFsaWQgYXJndW1lbnQiKSk7Cj4gICAKPiAtICB2YWx1ZSA9IGdydWJfbXNyX3Jl
YWQgKGFkZHIpOwo+ICsgIHZhbHVlID0gZ3J1Yl9yZG1zciAoYWRkcik7Cj4gICAKPiAgICAgaWYg
KGN0eHQtPnN0YXRlWzBdLnNldCkKPiAgICAgICB7Cj4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9j
b21tYW5kcy9pMzg2L3dybXNyLmMgYi9ncnViLWNvcmUvY29tbWFuZHMvaTM4Ni93cm1zci5jCj4g
aW5kZXggOGYzNTJmMjA1Li5jZjZiZjZjOGYgMTAwNjQ0Cj4gLS0tIGEvZ3J1Yi1jb3JlL2NvbW1h
bmRzL2kzODYvd3Jtc3IuYwo+ICsrKyBiL2dydWItY29yZS9jb21tYW5kcy9pMzg2L3dybXNyLmMK
PiBAQCAtNzcsNyArNzcsNyBAQCBncnViX2NtZF9tc3Jfd3JpdGUgKGdydWJfY29tbWFuZF90IGNt
ZCBfX2F0dHJpYnV0ZV9fICgodW51c2VkKSksIGludCBhcmdjLCBjaGFyCj4gICAgIGlmICgqcHRy
ICE9ICdcMCcpCj4gICAgICAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9BUkdVTUVO
VCwgTl8oImludmFsaWQgYXJndW1lbnQiKSk7Cj4gICAKPiAtICBncnViX21zcl93cml0ZSAoYWRk
ciwgdmFsdWUpOwo+ICsgIGdydWJfd3Jtc3IgKGFkZHIsIHZhbHVlKTsKPiAgIAo+ICAgICByZXR1
cm4gR1JVQl9FUlJfTk9ORTsKPiAgIH0KPiBkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnViL2kzODYv
bXNyLmggYi9pbmNsdWRlL2dydWIvaTM4Ni9tc3IuaAo+IGluZGV4IDdiNTJiNWQ2MS4uNGZiYTFi
OGUwIDEwMDY0NAo+IC0tLSBhL2luY2x1ZGUvZ3J1Yi9pMzg2L21zci5oCj4gKysrIGIvaW5jbHVk
ZS9ncnViL2kzODYvbXNyLmgKPiBAQCAtMjUsNyArMjUsNyBAQAo+ICAgICovCj4gICAKPiAgIHN0
YXRpYyBpbmxpbmUgZ3J1Yl91aW50NjRfdAo+IC1ncnViX21zcl9yZWFkIChncnViX3VpbnQzMl90
IG1zcl9pZCkKPiArZ3J1Yl9yZG1zciAoZ3J1Yl91aW50MzJfdCBtc3JfaWQpCj4gICB7Cj4gICAg
IGdydWJfdWludDMyX3QgbG93LCBoaWdoOwo+ICAgCj4gQEAgLTM1LDcgKzM1LDcgQEAgZ3J1Yl9t
c3JfcmVhZCAoZ3J1Yl91aW50MzJfdCBtc3JfaWQpCj4gICB9Cj4gICAKPiAgIHN0YXRpYyBpbmxp
bmUgdm9pZAo+IC1ncnViX21zcl93cml0ZShncnViX3VpbnQzMl90IG1zcl9pZCwgZ3J1Yl91aW50
NjRfdCBtc3JfdmFsdWUpCj4gK2dydWJfd3Jtc3IgKGdydWJfdWludDMyX3QgbXNyX2lkLCBncnVi
X3VpbnQ2NF90IG1zcl92YWx1ZSkKPiAgIHsKPiAgICAgZ3J1Yl91aW50MzJfdCBsb3cgPSBtc3Jf
dmFsdWUsIGhpZ2ggPSBtc3JfdmFsdWUgPj4gMzI7Cj4gICAKCgpfX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnVi
LWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1
Yi1kZXZlbAo=
