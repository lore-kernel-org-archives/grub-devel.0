Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 98FD8CFB456
	for <grub-devel@archiver.kernel.org>; Mon,  7 Oct 2024 19:45:18 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sxtez-00005w-9y; Mon, 07 Oct 2024 15:44:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.philipson@oracle.com>)
 id 1sxtew-0008WD-H4
 for grub-devel@gnu.org; Mon, 07 Oct 2024 15:44:46 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.philipson@oracle.com>)
 id 1sxtev-0007J7-2b
 for grub-devel@gnu.org; Mon, 07 Oct 2024 15:44:46 -0400
Received: from pps.filterd (m0333521.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 497JfiOV004465;
 Mon, 7 Oct 2024 19:44:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 corp-2023-11-20; bh=kCJ9mAsiRh3Y6K+y0goW5DAD5ElgS39hWKd7Ku9Juac=; b=
 Z4l0g9pAoym0ox7Fag9bM3X1EByWpi6u2kycI7vcfZqCkH+CT+n7hR+8RUiKqP9I
 Cw98jQ+409hW0jmdM/V7GxyLXDrX4TN2IckzVeV3WgN0oC5EAoG0kXgCT7kadsNs
 E8dBBQQDi3Ry7bLx5q3NoOQbz/AXGwmr4EaLzy8GYsy6d2HomxXcogiVeyG2ye2o
 Fyaos2zzLnG1CCs7KnT8hnrFWrLA/KSZzkgA/wBaDwksmQvih0zsTc1SPerQI6v1
 6QwfzhzFrcORA4cZ9h3+ZT2KVr+yDtxc6dCyTyKvfs/vkq5UtojG/96uVJRv4vaT
 HsIU4khtw/l/SxeB6ofzXQ==
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 42308dm7sg-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 07 Oct 2024 19:44:42 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 497JM0Bd003090; Mon, 7 Oct 2024 19:44:41 GMT
Received: from nam02-dm3-obe.outbound.protection.outlook.com
 (mail-dm3nam02lp2041.outbound.protection.outlook.com [104.47.56.41])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 422uwcgyyc-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 07 Oct 2024 19:44:41 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=f/Ngc6ViBfYGweP2eAhbz3tr06vwgIoJN92vo4FprFF7gpTaGeUa1pzrvNKhE0y6kyfGmQCKCB776LtNmNa3ZSLkw/w3YearWUPBE0AveNe6wyhxWQwASRAshcR0CLzzobOnAtDsY2WOldd9qu3rNh4CnPovaYpyDqsSrD/gSymyMbtaqfAYsa7ANZ5nofou7tFgwotnQkfAz9NNrsjDCaLbnuuyQmd2S+j1nz/MGyXC6zTgoJ/XZmlUtgXxIuUFeekRcrjV8t1R7Y//p1nVEagXg0v/zQaFUKNCbxdVTv0ToVOvtfuKMA2kv2RUnvU+hB0U82qOZ0kbKtzON6UlIA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kCJ9mAsiRh3Y6K+y0goW5DAD5ElgS39hWKd7Ku9Juac=;
 b=Nq6MDKfbmJjQKlDsvETqup3+DeAJYJbTAaQRHX57AvgMsOdePgFPLcKUcmDZ9zH20Yb3j7HNTmy1ojvLNsa7YU/8JX1+SVKFxFnu+Cs+3Aof9BxmtAEYeulMh6uTEsIA6meJg1/OTlOvYXFgalP/ykfilMNFRzf7A8TO2Fa85GbhJmWu2HFn4PjG8bozwDyuBWNih/LV+ZgB96n7EvChMpQZ3s23JH8L5oRLPT1gsDtL8FmqimwMaBBysul4yDY/5fVpTiSZRBLYpRBoUS4K3eWM/ChRJMhGemd0FTTRdtis2AWOQ/LjtnSSBhZSVVzLUTa0s6Cu6HzlgkZMgHoZSw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kCJ9mAsiRh3Y6K+y0goW5DAD5ElgS39hWKd7Ku9Juac=;
 b=rnUG3dApLPhs4GyG6VG8xdACm1sqgzObH3suAzvU72Kl99fQbxlRzwUPW1NJWgV3dSns7u/gVtv2auAj2lXytHK+jxur9mmxZTBJ6yfgU8XpUZC/8W+fYi2etsPIIl0icMD1fizjM4ca+qBdZsksOFrsvpZkBTPtXGIYmBQt/Uo=
Received: from DS0PR10MB7224.namprd10.prod.outlook.com (2603:10b6:8:f5::14) by
 SJ2PR10MB7013.namprd10.prod.outlook.com (2603:10b6:a03:4c6::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8026.22; Mon, 7 Oct
 2024 19:44:39 +0000
Received: from DS0PR10MB7224.namprd10.prod.outlook.com
 ([fe80::c57:383f:cfb2:47f8]) by DS0PR10MB7224.namprd10.prod.outlook.com
 ([fe80::c57:383f:cfb2:47f8%7]) with mapi id 15.20.8026.020; Mon, 7 Oct 2024
 19:44:38 +0000
Message-ID: <868fa52c-e791-4c6a-90b8-2f6746fc22f3@oracle.com>
Date: Mon, 7 Oct 2024 12:44:32 -0700
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 37/37] chainloader: Use grub_efi_...() memory helpers
 where reasonable.
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Leo Sandoval <lsandova@redhat.com>
References: <20241007182110.1408064-1-lsandova@redhat.com>
 <20241007182110.1408064-21-lsandova@redhat.com>
Content-Language: en-US
In-Reply-To: <20241007182110.1408064-21-lsandova@redhat.com>
X-ClientProxiedBy: LO4P265CA0126.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:2c6::17) To DS0PR10MB7224.namprd10.prod.outlook.com
 (2603:10b6:8:f5::14)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR10MB7224:EE_|SJ2PR10MB7013:EE_
X-MS-Office365-Filtering-Correlation-Id: 52ea0834-2e85-4e42-3ff6-08dce7087abd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?d0xuN2ZlTFZLa3BPNDlMT25aNm92QWpMeWdhTDhmK0VLcTh1OWhVTm5CcWEr?=
 =?utf-8?B?cCtETDg1ZWJ0UUkvcE5ORk5XVUxxTVVreUNGc3lRRjhBTCtISW43dEMycVMr?=
 =?utf-8?B?TGJiNzQyeXA1NSt3WS9zUENxMFljeXhGR1QydEhuWjJ0ZjVhcEJiNzRzU2V3?=
 =?utf-8?B?cVdiS0pOSGtHOUROelJpQTNFa0d6dmtWeWJuS0NNaHppVlBaMmNsTFhXc2Fj?=
 =?utf-8?B?dkZZc0VWOTdLb3lNbnBwOThpRnovOHRpbUtmV1RBV0dzTTV5N2w5eUdGU3BQ?=
 =?utf-8?B?Q09iUlBCOURMMXlXbFlEdXBaY3AyTnJTdkRvYy9zdnNpZGE2ekliS2pLNXpa?=
 =?utf-8?B?VFlWaHJoMWhLdFB3cXVzVVJJU1dnVjk0SHp0VE5kMk8yR21FQW80ZVp2WEIz?=
 =?utf-8?B?T2tvL0JGcTI3d3dyRWRCL3ZXTkhGLzNoY0FzbXJHaWV0VFZ4VHhqUm1jSWli?=
 =?utf-8?B?S0FiTy9sYVlYdS9jWmRqSjBXRkpOZEVXQ21uUXRhUldJMjlkOTVEdEJMdDN3?=
 =?utf-8?B?NDZnQnkzRWdaQVkvT0YvNUhOclNlSVpnUjJ1MFpNcEF2clh3S1dBSXdDc2R6?=
 =?utf-8?B?LzlsMHZlbHY5MDl4WXRpTEpuMVdTVWhuTmdCakNDTE1mcENMS0phK0NYaCtW?=
 =?utf-8?B?dERidXgycUQ5b0JCcERyMDdNVjBpdGF6alpWdEN0bTZyUDVZVDF2ZmxjTEpw?=
 =?utf-8?B?dUNicXdWS0tEWmhJNi8yaUtJL1FQak9GTUxkWDFncEF3RnkzblVwY3Z2OWh5?=
 =?utf-8?B?cUdwMlBVd214OEIyQ0ZTVjFoajVZYndsQkpqV3BFNHBjbm1sVURDRjM2VGJ6?=
 =?utf-8?B?VUFITWs4bHRPRWYvWFBFSDV0bENGK1lPY3hUZ2xwVjFaMGQ0ODhaaTNjYWlZ?=
 =?utf-8?B?UHVpcGVzUU5qUS85NDQ2NXUyeGw4cG94ZzFrdUtjK2c3RTBvRFE1Q2FzQmly?=
 =?utf-8?B?UFJyQnlXK0pNRHdmQzM5ck4zRU5HRm1CQzdRaWg5dVYwRHlwOUdkY2ZoMGZh?=
 =?utf-8?B?VVFzc3RmSWg5ZEczMTUrMGkxLzhyZVAyTk90MHgxYWNYSmlrR3BYRjFMNjUx?=
 =?utf-8?B?N3BiUktvRlBnbkRObVoyUTRtbHFoSDkwZkNTZXArMytGYnA3ZVFXVFZIcmFX?=
 =?utf-8?B?ZzByeFhPMzkwYVBPdE8wckJjNHBWcnZEZ0ZTL2lpZFNaOGprSEt0bmF6cTlP?=
 =?utf-8?B?bTJIOFdwa1orQzZsYXFwVVVDVWZKUXRNQWJYSjNTUmpNVkdyajBFYll0bjBP?=
 =?utf-8?B?K2s0Qmh3cWVWMHZTbXV4cFhta0tvL0l3SkxaZVVkcVV3ditYamE4RVhQb0dT?=
 =?utf-8?B?ekVCVVMvQ1ZGeVdZaVdobjExZlM4RzRzUnBlVDh4L21MYTBwRzhWKzFIWjhy?=
 =?utf-8?B?eXRJdmUxQ1g5QnZDT3ZxTzlVcjd5U3dITGRjbElmZVp1bmRNVEZ3S2U1ekZG?=
 =?utf-8?B?NEo1eHBTU0Q3TENMN0JSaWV2R3V5RmU5WXMrUmgvZTdtdFNheWVMUE4xc08w?=
 =?utf-8?B?bnhwdlFsTUREQTliWjlQblFYYUNxbFloemM1OW5ObXFpTmVqUnp4MVpKY2Fs?=
 =?utf-8?B?ZXdXQkRQdFhDV2Y4K3JWOU9WL1lJdXMyUVB2MW1uVVQ0QlF6RmJqM1U1Zmo1?=
 =?utf-8?B?WTRZL0trdmZNNVBWRHFXeWYwRHVVMWpYS3U5Y3k3aFFPTkRETktvK0FEVzVt?=
 =?utf-8?B?V0dXa2NraEQzQXJlMldHcFBkTGJTMXB2YStsSStOdmlUenUzUU9LVjlRPT0=?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR10MB7224.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bVVzc2JJR0w3eXJHNUJXK0Y5ajVjL21LN3ByU0dTTUdWNW9yMHhGaWZTMUV4?=
 =?utf-8?B?Uko5UjR3TFhSUGtTaFJ3ZHF3OEduZzNNaFdlaDJmbCs4c3JJS1ZyZ0paYjZh?=
 =?utf-8?B?RS9URVljN0JYR1lzMkladkwxUVlLdlNmQVZ3MUt6ZDNpYkNMbFkrbDRJaXVm?=
 =?utf-8?B?bHF4bjFhY0U2bC9KdXdoOUUyWURneC9zdVpXRmhHdGxRYjN6U3NMdzBUbFhZ?=
 =?utf-8?B?ZTZlQTNXQmQvNDNpMFRDMTdRSzBIQ2JZVlNudmN0Z3owZ1daZVNFQzI1Lzdy?=
 =?utf-8?B?RGJGVllHWkJ0dG9zbEdHS0RuVmQwMlVkaGEvNU1mRmJNdnRQd2Z3N3pJc245?=
 =?utf-8?B?NkhRU0dXOEFacmpGTVpweWxuVDlHV0tqdnVtbXNJZTd1K2ljOW94NEpxU0s5?=
 =?utf-8?B?anhLRFB3RVN3WFUrWElsYkk2M21oRHg0WTI2aGlyaFdEMmtiOXc2TFR5d2RB?=
 =?utf-8?B?NVQwQTJhTmFRMW5jTnVnSmU1L3ZOKzZTS3JMVlFaaWVQU2NiZGNOdGZRVFBx?=
 =?utf-8?B?UnVyb08zeVlEdmpsOUYyMjd0M0NROFBFVjlnYnJ0WDNZTzBrVlowajJma2F3?=
 =?utf-8?B?b2w3YTVXcFpYSXpWRFBXWEFJd3YrM3IvcEpWaGRyRHlDUGcxUWJobUVPVzFF?=
 =?utf-8?B?RlpyeTVjakhOczhPQ0ZvTS9YTUk2U1dNUmtEc3FKUXRrbkxEWm5JOC9wbmJp?=
 =?utf-8?B?dVg2aEVOQVNyNjZpZlhYZ09Ba0tzTS9OMlJpV3kvRjhXS250d1pCaEN0SFc4?=
 =?utf-8?B?Wnh2c3FUakNrYWNyZndYb2dSN3FsK2ZYOVFUcXJ4THJhRHRRdDV3Ynp6aUNN?=
 =?utf-8?B?V1ZSQ3duWGk5R1VTUHNJTWN0OWNvc20vdVUvZ25URzFSSWdrc08xT00xa1ho?=
 =?utf-8?B?Vy9PWEV1K0VtTFJpS1lobGd5dkpldERRenpJSVpsNEx4SEg3ZDUrY1lXQndN?=
 =?utf-8?B?bDRQRnkyc1dBNGY3clpyVm1CNG1JQjVxQ0VNVVRZeGVEZkluTk9KK0FZeFg3?=
 =?utf-8?B?c1MvTTBtWUVxSzRPZXRGS0dLNjdSQ1VlbW5mZUw3cWZjbHp6bmY2QmJFbmtZ?=
 =?utf-8?B?QUVzMmJ6YVF3a054UXdVVEE2UFU0L0FLVzRJNlJsWW9QM2ZiaE16a3R2dFBY?=
 =?utf-8?B?TjNNRys2OFZXVW9TUTN2OEdqSm1QdGg0b0d5WHNkUTZmSzloT21rUWNxNTRL?=
 =?utf-8?B?UjhRSC9OSTVzMS9ONXE4Tk5UZ0FFei9kWVhvNEZ1WDlyaEczb0JJamZqOHFp?=
 =?utf-8?B?RlRuVWI2T3Qzem11U0FVSVlyeG0rMkNzclp6cTlLWURPTTZjN3FtRU1iV0FJ?=
 =?utf-8?B?SzRMSTN5aHpvQ3JOeWw2cThmakxOc2JEbDRraGxuSmRBWTd2QVRubjJ5RmlY?=
 =?utf-8?B?UngxUExQMlNHazBZeE1jUkE3cVQvZWR3N3BtSm9sVGpQaEFhZlZaNlo4WXRP?=
 =?utf-8?B?Mm9scUZrKzNvcGxhYVlMUENBUFBEUmJiVWlmME5VL3E1aXZ3d1BwMVQzb3lX?=
 =?utf-8?B?bkw3QWNScWRwWEovOWp5bndOcjR0VGhLKzFYK0NrQzdaMHZFTFBJWlBIREZL?=
 =?utf-8?B?ZzNBMGlaTlNLWGxkbTRCNmNRT3lNclo0MC9ib2drN2VBMGV5c1h6cTZXWDV4?=
 =?utf-8?B?OTBUb3g1clFEZnpFWmdUV3lHdXhCS3BoWDAxTEZQMkQ5MHZkVk1CWVhQeHhH?=
 =?utf-8?B?REJSb1dtNmlwMGw2L0ZYYm1KdHJjMkJ2cS80TVJmT2tVUklhRDRzemVRODF1?=
 =?utf-8?B?Z2llK21JcHZWcndkTU5wK1FTVWFqNnJnbnBaUmdqZHQzNWxleUV1SzJDNndB?=
 =?utf-8?B?aDVHSE9BZVZKVUh4V096MThvSlQrSU9FWjArb285TVZ5WDlQdDBzY0d6RjJH?=
 =?utf-8?B?aE9zS1g2bnFzWHBHRFI5QkRHRUxwdUwvcFZ0TDlQTXZ6K1piaGVkaDNpWXZZ?=
 =?utf-8?B?WmlGakF1QnBGOThkbDlNWU1YU3BYUFdqR1hOdzZRbHpZNE84VjcyQXo0Y3NQ?=
 =?utf-8?B?MnpVOGs1TnY3QTA2K2tDVDdZUXMxTStSejMwOTBmNzg1OE9YYnoxYm5GaHds?=
 =?utf-8?B?UWZST2tnNzdlQnpXZlIzS1VSb2FYUXI5c1NTUG00Y0tjRWtvenNYVGU4ZzVr?=
 =?utf-8?B?cE5UWmI3UVQ4ZzlrSDJreWttbndSZnJFcVdJTVVTNFhERlpCV2JBN0lPNnUx?=
 =?utf-8?B?amc9PQ==?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: WQT9tYt5WQsT8avk3EobLtOrK2dGis+s4VvdBlFUhZPyG9v/fRkNeQbAY355EQKmgnPWtQeKwCJS3/sD9iSaUxg+urIOzxHs/OF0yeZ2w8Ah2gnCxKFAMLmKtM7SsAjA670cHO6BzsGmSyYYfAk9XlI0yQ0S3PcDquqDg1oOa1fkxhk0Jcg2306G7oPNkrGgeYYHy3Epw7fwqzty8oXMszFL+Ld4BJvlc78AZHV8UwmyLbIo5ik7JYtUNLdc93HDkmk0yeUUbn9+WhljMvOSDMFJ0/vcgzfYBHaupQmPr2pxbz/5/9fIidb3OrZxhNPjpT7vosoFfx5FJgz/SK5cgNDjb0SD9zoMAdonDPbzOFkenhNAJVC6D0jzx2CmXO68HA+7/MuaZdjbRxTq7AqgF5Ynn6MhKZAStdX9mXMHYUq/mhXvyI9UjmqPL6a7MFZzgdNGA2WMAWpoTKIqDV0A0Ccx1BWKjkCbayqF09034Q9KQL4z25MIUbMzS3DQGREVks+X17Paamshxdi/5YDtMMr9wt1QWWisMBHH5bdDK6FezLJbpFfe7GY8YhAxqicCKr8qeL99KddkgqIwRZ0EUTQ/TiFbuKLUW+5Ftg/JgWQ=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 52ea0834-2e85-4e42-3ff6-08dce7087abd
X-MS-Exchange-CrossTenant-AuthSource: DS0PR10MB7224.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Oct 2024 19:44:38.8198 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8MfrXsF/bszMN+5WDN/Jl1IOdecmm2xKZYG/jcmq5qIcjoj3TxMJZOlPD0lMbOZ/AjKcODaJxtEDejOHLA7dWsfFqc6Cb9+OhBvAYYSmsx4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR10MB7013
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.62.30
 definitions=2024-10-07_12,2024-10-07_01,2024-09-30_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 phishscore=0 mlxscore=0
 malwarescore=0 bulkscore=0 mlxlogscore=999 suspectscore=0 adultscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2409260000
 definitions=main-2410070136
X-Proofpoint-ORIG-GUID: ocATZ1Ko_y01zyOVfX6qmnOGsoABQncy
X-Proofpoint-GUID: ocATZ1Ko_y01zyOVfX6qmnOGsoABQncy
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=ross.philipson@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Cc: ross.philipson@oracle.com
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gMTAvNy8yNCAxMToyMSBBTSwgTGVvIFNhbmRvdmFsIHdyb3RlOgo+IEZyb206IFBldGVyIEpv
bmVzIDxwam9uZXNAcmVkaGF0LmNvbT4KPiAKPiBUaGlzIHVzZXMgZ3J1Yl9lZmlfYWxsb2NhdGVf
cG9vbCgpLCBncnViX2VmaV9mcmVlX3Bvb2woKSwgYW5kCj4gZ3J1Yl9lZmlfZnJlZV9wYWdlcygp
IGluc3RlYWQgb2Ygb3Blbi1jb2RlZCBlZmlfY2FsbF9OKCkgY2FsbHMsIHNvIHdlCj4gZ2V0IG1v
cmUgcmVhc29uYWJsZSB0eXBlIGNoZWNraW5nLgoKV2hpbGUgdGhlIGlkZWEgb2YgcHV0dGluZyB3
cmFwcGVycyBhcm91bmQgdGhlIEVGSSBwb29sIGFsbG9jYXRpb24gY2FsbHMgCnNlZW1zIHJlYXNv
bmFibGUgKHJlOiBwcmV2aW91cyBwYXRjaCksIHRoaXMgcGF0Y2ggZG9lcyBub3QgZG8gd2hhdCB0
aGUgCmNvbW1lbnQgc2F5cy4gTm90aGluZyBzZWVtcyB0byBjYWxsIGdydWJfZWZpX2FsbG9jYXRl
X3Bvb2woKS4gQnV0IHNpbmNlIApzb21ldGhpbmcgZnJlZWQgYSBwb29sIGluIGdydWJfY2hhaW5s
b2FkZXJfYm9vdCgpLCBpdCBtdXN0IGhhdmUgYmVlbiAKYWxsb2NhdGVkIHNvbWV3aGVyZS4gV2Fz
IHRoYXQgcGFydCBsZWZ0IG91dD8KClRoYW5rcwpSb3NzCgo+IAo+IFNpZ25lZC1vZmYtYnk6IFBl
dGVyIEpvbmVzIDxwam9uZXNAcmVkaGF0LmNvbT4KPiAtLS0KPiAgIGdydWItY29yZS9sb2FkZXIv
ZWZpL2NoYWlubG9hZGVyLmMgfCA0ICsrLS0KPiAgIDEgZmlsZSBjaGFuZ2VkLCAyIGluc2VydGlv
bnMoKyksIDIgZGVsZXRpb25zKC0pCj4gCj4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9sb2FkZXIv
ZWZpL2NoYWlubG9hZGVyLmMgYi9ncnViLWNvcmUvbG9hZGVyL2VmaS9jaGFpbmxvYWRlci5jCj4g
aW5kZXggMWRlOThmNzgzLi4yMDM2OTI0NTAgMTAwNjQ0Cj4gLS0tIGEvZ3J1Yi1jb3JlL2xvYWRl
ci9lZmkvY2hhaW5sb2FkZXIuYwo+ICsrKyBiL2dydWItY29yZS9sb2FkZXIvZWZpL2NoYWlubG9h
ZGVyLmMKPiBAQCAtOTUsNyArOTUsNyBAQCBncnViX2NoYWlubG9hZGVyX2Jvb3QgKHZvaWQgKmNv
bnRleHQpCj4gICAgICAgfQo+ICAgCj4gICAgIGlmIChleGl0X2RhdGEpCj4gLSAgICBiLT5mcmVl
X3Bvb2wgKGV4aXRfZGF0YSk7Cj4gKyAgICBncnViX2VmaV9mcmVlX3Bvb2wgKGV4aXRfZGF0YSk7
Cj4gICAKPiAgICAgZ3J1Yl9sb2FkZXJfdW5zZXQgKCk7Cj4gICAKPiBAQCAtNDE5LDcgKzQxOSw3
IEBAIGdydWJfY21kX2NoYWlubG9hZGVyIChncnViX2NvbW1hbmRfdCBjbWQgX19hdHRyaWJ1dGVf
XyAoKHVudXNlZCkpLAo+ICAgICBncnViX2ZyZWUgKGZpbGVfcGF0aCk7Cj4gICAKPiAgICAgaWYg
KGFkZHJlc3MpCj4gLSAgICBiLT5mcmVlX3BhZ2VzIChhZGRyZXNzLCBwYWdlcyk7Cj4gKyAgICBn
cnViX2VmaV9mcmVlX3BhZ2VzIChhZGRyZXNzLCBwYWdlcyk7Cj4gICAKPiAgICAgaWYgKGltYWdl
X2hhbmRsZSAhPSBOVUxMKQo+ICAgICAgIGItPnVubG9hZF9pbWFnZSAoaW1hZ2VfaGFuZGxlKTsK
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRl
dmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3Jn
L21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
