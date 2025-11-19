Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6DE5FCF31B4
	for <grub-devel@archiver.kernel.org>; Wed, 19 Nov 2025 12:12:25 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vLh2V-0007xo-QV; Wed, 19 Nov 2025 07:11:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1vLh2T-0007xL-Nh
 for grub-devel@gnu.org; Wed, 19 Nov 2025 07:11:57 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1vLh2R-0000PS-3H
 for grub-devel@gnu.org; Wed, 19 Nov 2025 07:11:57 -0500
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5AJ9QQ8b028460;
 Wed, 19 Nov 2025 12:11:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 corp-2025-04-25; bh=v04SJhSIIJsuSyIno9dhwAkAAkn5/Y+1aDI3Me94DK0=; b=
 nVRyOKRQqnkb0hKEHINE7eKa3f9rcpQxLrdrf7yg+ZtCCPls6ZS4qwLeLly1HCh+
 dmfIcnhMgyXMDg+T6d5ku23tB0Qt3pL1OE94nvjwghHLhGZHdu/FNUpUv80syaUr
 9gT48u5tR2DvpKk/5OfzBRVVMqQ/vbk1dpiNotpuUMZ7TZRa78P3RJ6iJyMRd1wh
 SGKwbwHgN76f/d6BylW5WXspeqwh9aZdqn52KM5f+nTUQOfHqq/CrFGtyB4lVeDG
 6nV/+6h8QhkmYIvtqOaTnZyDmt/DXsDHAtP0faUCT9dwi2tgXnrfhvonu06o0FjK
 33wPYk3s6koDLFC18LNoqQ==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4aej966tng-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 19 Nov 2025 12:11:48 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 5AJAFZUN009651; Wed, 19 Nov 2025 12:11:47 GMT
Received: from dm1pr04cu001.outbound.protection.outlook.com
 (mail-centralusazon11010034.outbound.protection.outlook.com [52.101.61.34])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 4aefyehvq5-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 19 Nov 2025 12:11:47 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JnqwO2CLYF7QnhfNvjyaVpJBBeXpOO91fzDup4a3J3L+oW4lY1DggQ7Z3r5b16J4SP7hDAfDHoTyo49S3/a5MQHU01Exl/WpeVDyRq0yAHK/HMgBo2dXXODJ8PzO6ip6CEX287PdW7vN1eGICsv/DzF3cIvMPPWBvZ79SlvbEyEpghkmlHGfpApDAO87GDyeJUBw1rmyByYNDIYdKi/kBkEP3sc5fUEN+3gN/rx3EkkgTyDQditryoGf0FMTVTsrMaLU+InMpYj2Yxtk5Xxq8MZf9KFTOvTfBXjRqU5Ii1+4i4m8ElL1G09NKiMxYoPzeLiQnoFi20hZI4xNESb0/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=v04SJhSIIJsuSyIno9dhwAkAAkn5/Y+1aDI3Me94DK0=;
 b=qS1hmQu1Nv9py4qzP8RAHRAS3xov7oWzIbxd4T72WppPC+kiyZ7CflYYsJIKtZ49mkxuGrZraX/a9VS2vcEmZOzriz2dK4bwP/iK0RIDPTCYxKBEMyhva9rL9yd/Ew0vfGqnpU+FW5m3+M4nfzNUT0/s0ftavjy/Yx0WnIxKJtU27ZGuEp0VXL/+aZXshfhu6t51YxIt6qDs/9g539eP8RxxttXxbpbc0nunnrkldgfg6xnRdvtOqRSGwsKLANu8WZsU5DnmQntZHUt+T7DMDI/dy9mVf0XM5O4rMQzj/EsnOvPJj3KHfk7CE2f66hMXVnLlS2kV9QpoO8O1zfbmFg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=v04SJhSIIJsuSyIno9dhwAkAAkn5/Y+1aDI3Me94DK0=;
 b=QDnbilQkflLssKQGpNqoB+ZNCdl3zGxhdlYV/zFLKaOY4x1EjDAj/clBp7GweX4koXS6NLCt58aLImqsL8HKoUZN/mzMn0j5vi/4eZyPOAFSPeSGtiMWdP2naD171+TOaKLZsOFIDCM0Z29eYXrrGqeACeQ115UdF8QY/dL2rXg=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by PH8PR10MB6454.namprd10.prod.outlook.com (2603:10b6:510:22e::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9343.10; Wed, 19 Nov
 2025 12:11:43 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b%5]) with mapi id 15.20.9343.009; Wed, 19 Nov 2025
 12:11:43 +0000
Date: Wed, 19 Nov 2025 13:11:39 +0100
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Subject: Re: [PATCH] linux/ofpath: Add missing strdup failure checks
Message-ID: <aR2z+z/Y6q4B6QiQ@tomti.i.net-space.pl>
References: <mailman.57.1763485283.27328.grub-devel@gnu.org>
 <af4acc714c7c5a9b72f7894d06489ece@linux.ibm.com>
 <32521E84-8444-40E9-9A0F-8AA374051B4A@linux.ibm.com>
Content-Disposition: inline
In-Reply-To: <32521E84-8444-40E9-9A0F-8AA374051B4A@linux.ibm.com>
X-ClientProxiedBy: WA2P291CA0008.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1e::21) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|PH8PR10MB6454:EE_
X-MS-Office365-Filtering-Correlation-Id: ff5afa0f-bdc8-4976-3fa8-08de2764cda1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|376014|1800799024|7053199007;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?bE5KY3VPNmQ4YW9jekoxdERjNTJhK0gwN1JPdVpJandnWmRmM3lDNkc3enNa?=
 =?utf-8?B?ZGFjWGF6L1R3bnJYTkRneW4rVHJkUDVwZG9BTFJ2VGJwZ3NWVTR1ZUJldkZx?=
 =?utf-8?B?VG1Wazl3OGhsSmhjSTR1NFYrM0ZOYmg4ZWowUExQQXc3Nit5WmVXK0pQRXE1?=
 =?utf-8?B?dGY4L1Uwdm9NNVpNNDN0alFDVjhTaERwS2NZaWV3U2ZhR21xWnIvbGhnSVZy?=
 =?utf-8?B?bVFVYzZLNGFmbDlweUh4eU1CTEdHRHdTMVNPRDloM0xmTVhESzdRd1pRTndF?=
 =?utf-8?B?QkozQ01DK2RKQWl2NnFwbi9NYmlRazBFSGZqcU9RZDV2dHZqUTNXYXRxeDVy?=
 =?utf-8?B?ZGR4TjYrQVFDRTNRSW52ZWRFSzRMY2lOVUpnczhjdmJKNXRtQVNITGNnVXZL?=
 =?utf-8?B?c3FQMFp5ZTVUaTRBOHdmWllwR3h6VVpnS3dmNXhTVVB6NkI5S0tYdDRSdTRQ?=
 =?utf-8?B?ekJWelVHRDJ6NnBJT3R6VnZVZWI4Z0lHRDJ0YjBOWHB5am1UeExoWDV5QTM1?=
 =?utf-8?B?N3ZqRzJ4NzliN1pNSWxPMjZrTlg1RktFM05QNXZpNmkrb2ZUbEZkWWZKbGlv?=
 =?utf-8?B?N3d1SUwxNE5VSXdjZXVyQlZYUkcrLzA0Y0RkSk1FRmNIYTU5YU5FQ204dnlJ?=
 =?utf-8?B?OGRwa0w5WVdLQmJpWWtZRHpiZEpUK0VHc2VxLzg1YytyVmtmdEJFNE9PRGRG?=
 =?utf-8?B?dnYvNy9sVFNzeVc1RThKbjAyaVh6L3o1c3ZpeGZER0J2eDQ3QnFtTGxDeHY0?=
 =?utf-8?B?ckhOakVFYlMyd2tyK2xsZUw3UlpwRWJqVnc2a0hBR0NSUGxqUmNJL2xFMEpt?=
 =?utf-8?B?dGlnbHlPZDBGMmZ4VEExZWFub24wbG9qTFZsWTdWRWhUcE9RV2pRcW1ra0c2?=
 =?utf-8?B?RDM4UFhYbjRTMWQ3MEFXdTBObnUrNGJPdkZCR3h4MlptUVlrWkJyOEJGajBn?=
 =?utf-8?B?UHVmeEhQMXlVMHlYSnk0bUhIZlRiYzRUeVhNeUtQR3VUNFZGdUd0THFUdENs?=
 =?utf-8?B?SFRGTUFmd0pLQTd6a3orSGlBMW0zYnFhc2JhWXd6MTVSckhxUGNMN1U4REVF?=
 =?utf-8?B?bDBvN3NDN2VBS283cUVJZ200clUrYUFXdkZyTytOZ09tV01pY2xJaDVJOEdC?=
 =?utf-8?B?RmtsR1BGOVVSOVgzOGdYQW5Nbk5OcGRVT0Q5OEM5RkkwcC9raDNGMUhXMXRx?=
 =?utf-8?B?VXl0b2VhdUtkSnoxZmFxckZ4Vy8xWml3SUJoMmhkY1JRTTY3Q1F6Q0UvbHBD?=
 =?utf-8?B?V2RmWVlXMUxJejBDdHdVRkxrVHltemZhSTU3MWZ0ZE5LcmxBdWU4ZG0vQU1i?=
 =?utf-8?B?UC8rQVhwd0xIZkFzSGhMNXltaGp3aHp4SEs2TEpNWjBBSGdveSsrM2c2MEtN?=
 =?utf-8?B?dFFuN1p6ZUhRR1g0clpLYjJ6cUdDRDdtcS9vTmNRTlZ3ZE1BV0MxdTRrSENX?=
 =?utf-8?B?cVFCMEFDV1JDenFGQTNrcyt6dnN6VlozVWFudTIxRUZmZWFnNVBQWE5oUTVO?=
 =?utf-8?B?aU51UDhnYitIV0IvZVFuRHlSZndMUnEvcFJzMjNWNlo1b3liV3dac3hZNkdP?=
 =?utf-8?B?WE5aV29CNGhvS3VuNENUTjdtWW9QZ0JXcVNEeGE0dDFVaUUxMjkzdUo0S1c1?=
 =?utf-8?B?MFN4OUhFWUVYQmg2L2FqOGVNNDkyV1BKa1hVZVBpOHhoaVg0dXFVQlhwWXlO?=
 =?utf-8?B?TGpBMVhtWjNKV2UzeGV3cnJNZHBBdVdVWmEycEg3bnRITHM2UjQvREVsRndw?=
 =?utf-8?B?eGNRbDRNNDBTc3ppSjUvRUZYTVFSVlphdW5vNk9wQUFvNGN5VldDSEphOE9Y?=
 =?utf-8?B?NVB0VzdNcEVLVFhNN2JJdWNYWmViZ0p3NzBRTXJqOHVOc1hWRFFZNWxLQ1hr?=
 =?utf-8?B?U1QwNFVNbzhjMnlmUkxoRjZnWnVjdDBqM2M2YUtTelora1N3TXhMRzFOa0c2?=
 =?utf-8?Q?OOqucnUH/BGec4a+Yc/OZW5lw1V7CkQp?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024)(7053199007); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?OENkNllvZWFRcGZ4UHpWUFY3Y0wrRkZYbm50dEJ5K1dVakxqU0wrcFl2SDlp?=
 =?utf-8?B?ZWZvbWh1NWVMWUVFeWZ2VW9zZXhXOS9JU1NSQXlWYTZSU0xjd0kxNEZqNkVG?=
 =?utf-8?B?VGJCbmY0Z2pQckNIZGtoUnNNWDFIYUlRdWZKV3NPNEZDbmhybHhxeVNlVWVG?=
 =?utf-8?B?WUVSOTJCYTEvcDdwdjBVaUdCd0wwRHVPMndWTFV5dHRRUnUzMEl5RE9QZ3U3?=
 =?utf-8?B?YktRVFg1OUtVSUNuU2U0R00wb1BzemY2YkRaOXhzR1ZoTUx6M3dFbHRhblFC?=
 =?utf-8?B?cFR3bGVuWWtYZzV0SFVWWVJEZlpGamRjU3pPMCthQW80WWswM3BMRHp4THVY?=
 =?utf-8?B?aUxNOGFiY3MyeERTako2NmM5MldWVVl5Zk9iK1JQTnc1bHc4NnlRWUtFSjVH?=
 =?utf-8?B?SzFJTGdyWnJqZ3R1YVhPNXMwSGVmdmRDTFFyT2Rmb2crMkRyV1NPUW9CYVNQ?=
 =?utf-8?B?MFlkcG5EM0IzSmdYb3VObm5tQ0pBOHQyaEFXSDNJZ3lJcUt4T1VIZ1MyeXNa?=
 =?utf-8?B?UXV0UFRzTHpGQ1d5cG9zN1ZGbmRlblZ5dUhnNWFXVG9tdFF2emRiNjRGSTJq?=
 =?utf-8?B?NjlEVEQxaXpmL29QNE5wbHJyY2F0MWhoVkdKbDM0M1VpaGY2bkhqN1pic1JQ?=
 =?utf-8?B?a2VtZm81Ym9xd3dWdnNkWHJhZjZod3JUMElCaTI4LzhyR3phU2VEOWVncUpQ?=
 =?utf-8?B?R05LYnVJY09aLzRyZ1NSWHZleUluK1VtcklXYjhPZXg2blc2dGFDdC8rQm9w?=
 =?utf-8?B?VHN4c1plbnVCRUFrSWNuTVdWY3daNWxLTGlja1hVZk9tUlEvOFZHNWRPL2Zp?=
 =?utf-8?B?ZmNvemlXWnJCOTZNMjNTYklteE00OEV6WjZvSlUwTEhoSUczMExORk5SaUhS?=
 =?utf-8?B?WGJlT21lcmZZWEFxS2IxSWE1dkVka3k5SFpYdGJUMUd5Z0hEemZXOG95UHhy?=
 =?utf-8?B?RWtTZjlmTUNuNitTY1FxenNzNEdVK0lNL1ZxQU93eDI1MXdDejF6MG9Fd1JP?=
 =?utf-8?B?b21DSUZhazlKU04ranJGWFlKUk90ekNuOW4xbm93bnZ6QlhtTXFkVXVzWjhJ?=
 =?utf-8?B?OVlwZTVMdzZ3My9JNlNEZVRjbjZySXQ1VzR2Zk1Pa0RTZzVDVFh5dWlxbEha?=
 =?utf-8?B?bnBZOXZZQm01NVBjaU9MWlUwZWNiYmZ6Y0FUaDFtRUtic3U2NkZRNHVsaWli?=
 =?utf-8?B?Z3ZKQlVCbGpPU0JJSzUvd0tlbmZJWENBRmRJbGhRTSs0K3dnRk1OK1NzSXJu?=
 =?utf-8?B?TGd6M1JCZzZidzNGTWFsS1U2aGYyaGJSMkc4ZDBSSWdvTmFjVFJuVWxpQ0Mw?=
 =?utf-8?B?VU9rUmVYYkhUZDBhVzZvODdmUmdjVFNCeFFPdHh5MFBsMi85eTAzOCtuN08x?=
 =?utf-8?B?bWdZai9XczBIVTVacEEwZENiZVNMUU9ITjVpM0ovbEFmMEdOeUNUbXIrdE03?=
 =?utf-8?B?bm0rSDh1ZldQa1JOT1ZJL1NHNWxzRkpOT1htWks0V1dXVWhSVFhWSXVlRy84?=
 =?utf-8?B?SkVWa0FVWStsWk1pbFVNeUZPMWx5VGZDM0g2ZnNKcmlpN0NtOWxhNzFjWFBB?=
 =?utf-8?B?SldwZEdzQkVZMGtCL0NSUG8zdDNEL0pKeGZTaUMzOTNkdms0VVJHemxRMi9O?=
 =?utf-8?B?TFhLZE92NHVaTG5nUnJQUCs1Z1IyNzR0OEpzYnVwWVlVTUxLdENwRVYzQWcx?=
 =?utf-8?B?UE5ZVS9tVHpIL0p5TlpZUjZYd0ZQTEpEMU1FQjFPQTk1bXovd21KdVlkMERM?=
 =?utf-8?B?aFo2cDZaS2ErOWVGWmxuMXFmN3lYWmV6dlUrWlZWZ203S2htNVhLNVI5dS8v?=
 =?utf-8?B?MDBnSGNUY0NFcVNSMHBiZy9oRlovWFc0YnMrS2xKYjhUUEJJUVJsb3lZM0pC?=
 =?utf-8?B?aHl2cUNUUDlTZ1N6RzdsSXVEWCtIdElWMjJueHV5T1l3REg1cW5tdk4zZllZ?=
 =?utf-8?B?cERDZW9KRzRIdFBWUGNTNGNsdFZoSU1oYi9HOE1Xd1cwNjk4aXM3Skx0Ty9u?=
 =?utf-8?B?QWV0VStGQXVwOEQzdEUyeHBURkdXTHZqMmpaM2kwUnU1M3pzT0M1bkVHNXJV?=
 =?utf-8?B?aFZFSjlpMVNqTFYvVER6RmZlQVg0UDQzekF0aUtDNEpSSGM0eDV5aGEyMElz?=
 =?utf-8?Q?A28XLUYpSYzoSSfNROxIvJ0ws?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: uEvaK49vEzkmqUxCTYCL3ZUqoKlQS/c0VYfVlalm0yqkmyLlHWeQ5RVUwRF6hIy/7OL+P29sNgKMxpUoYwbxU0wZUr36DmTdT/GONn/Qm6KIufQU4PX3w6KoGtasxQ0gh/BBaii54/oR2go7+Ca/xiP9P0b7t5DsTsk2rkF6igx2tEpIkdSWAVx+g/zlV50KTG8roGGSDcj2/Fi53Je43eerESOhy1I5cth/ZPosuFAO2akAOUQNVuI0Vjsa3+RI9Awr6420Yz468P418qcTdm0raVO1h+wY9DmSSY/Bu7G0K5r5EOyKVpFv96ViTn7jNB7ngBc+Taq7MG0lVWJmZAaBtWf7xPmRkgDzdpXM0IsjBMvOodc0xVjMN/Z9FMhyZJ1rhUAuWrbb1ZJFyzVsz+W+26ZgNoesM2KRUlo6MFB4KlDl/Rl4m0CH2Y2gReis6jTRtKVn6l8MmXpE8nQ8zz1y+1dooUhJPGp9WHhGpNZRVBOxbH9246y2inGW56qgKrL15TPQIdvNMKP5CHTaS3DtpM8trLovJWrKlUqDR12Jhp3oZfxH9r1uwc7MxHH9etTBpK6wwfmIukCB2ulBioMLD4lS3lJVpl1hXj2JAuM=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ff5afa0f-bdc8-4976-3fa8-08de2764cda1
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 19 Nov 2025 12:11:43.5478 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: q3Nie2AU91ZnVlmfA29ro6YNRLWTTpMsdb6PhBtvBOTNgmIYNjJAzaIFUsAiBdNYo0J7WipWdpjRyNdtYCUvMA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR10MB6454
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-11-19_03,2025-11-18_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 phishscore=0 bulkscore=0
 suspectscore=0 mlxscore=0 mlxlogscore=999 spamscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2510240000
 definitions=main-2511190096
X-Authority-Analysis: v=2.4 cv=DYoaa/tW c=1 sm=1 tr=0 ts=691db405 b=1 cx=c_pps
 a=e1sVV491RgrpLwSTMOnk8w==:117
 a=e1sVV491RgrpLwSTMOnk8w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=6UeiqGixMTsA:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=VnNF1IyMAAAA:8 a=mDV3o1hIAAAA:8 a=_FPT3EFnWs0y1ZJv8woA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 cc=ntf awl=host:13643
X-Proofpoint-GUID: TOhNhCXpq14vh7i0jtEPf-QcRKxbOoNw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMTE1MDAzMSBTYWx0ZWRfXx/sZHFisU+sg
 yu0PhDZm3iCwcY8nnbF5KhyAHfzvgoKoADSRAnIDuX5YXNVAa4GTOdAYgcPs8R/eWk6/vdSh9Ak
 FzQztFEmdV1Pv5X1uZdyJJMPJGyy1ED0NhUG4T7xCNQFON20tJhvYGpWw/lLE31mMiY9QICHZSb
 00QRVMp0p8/wHzbn/A7AbXXQE/hsm7E+dBfp1t4qXgy9E8Mva/LYqnV54tkrp3O47U/GMaNFHve
 1JNhcBO45V8VV3LYhOHOkP5Pl/Px+LPXE/KCgxKgKAsF/mhsuvg+Y+iHgDQ6mEDu+oZU28iEsnA
 1KiCH5u5/X7hyDhSCtDP+6YWpVCQqCzzJtN0HLC2m/UeAr7Yb1BBBOHqQiNhmeOWiT88ArYXrGb
 cEk8Dpb3BGJy4cweJlAU6CqkiV7CzZ8DPGXy/92SW6jEwGvWM78=
X-Proofpoint-ORIG-GUID: TOhNhCXpq14vh7i0jtEPf-QcRKxbOoNw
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
 Avnish Chouhan <avnish@linux.ibm.com>, grub-devel@gnu.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gV2VkLCBOb3YgMTksIDIwMjUgYXQgMDM6MjM6NTNQTSArMDUzMCwgU3VkaGFrYXIgS3VwcHVz
YW15IHdyb3RlOgo+ID4gT24gMTkgTm92IDIwMjUsIGF0IDI6MjbigK9QTSwgQXZuaXNoIENob3Vo
YW4gPGF2bmlzaEBsaW51eC5pYm0uY29tPiB3cm90ZToKPiA+IE9uIDIwMjUtMTEtMTggMjI6MzEs
IGdydWItZGV2ZWwtcmVxdWVzdEBnbnUub3JnIHdyb3RlOgo+ID4+IE1lc3NhZ2U6IDIKPiA+PiBE
YXRlOiBUdWUsIDE4IE5vdiAyMDI1IDE5OjU1OjM5ICswNTMwCj4gPj4gRnJvbTogU3VkaGFrYXIg
S3VwcHVzYW15IDxzdWRoYWthckBsaW51eC5pYm0uY29tPgo+ID4+IFRvOiBncnViLWRldmVsQGdu
dS5vcmcKPiA+PiBDYzogU3VkaGFrYXIgS3VwcHVzYW15IDxzdWRoYWthckBsaW51eC5pYm0uY29t
Piwgc3NyaXNoQGxpbnV4LmlibS5jb20sCj4gPj4gc3JpZGhhcm1AbGludXguaWJtLmNvbSwgc3Rl
ZmFuYkBsaW51eC5pYm0uY29tCj4gPj4gU3ViamVjdDogW1BBVENIXSBsaW51eC9vZnBhdGg6IEFk
ZCBtaXNzaW5nIHN0cmR1cCBmYWlsdXJlIGNoZWNrcwo+ID4+IE1lc3NhZ2UtSUQ6IDwyMDI1MTEx
ODE0MjUzOS4zODQ2Ny0xLXN1ZGhha2FyQGxpbnV4LmlibS5jb20+Cj4gPj4gU2VnbWVudGF0aW9u
IGZhdWx0cyBvciB1bmRlZmluZWQgYmVoYXZpb3VyIG1heSByZXN1bHQgZnJvbSBhIG51bGwgcG9p
bnRlcgo+ID4+IGRlcmVmZXJlbmNlIGluIHN0cmlwX3RyYWlsaW5nX2RpZ2l0cyBhbmQgZ3J1Yl91
dGlsX2Rldm5hbWVfdG9fb2ZwYXRoIGlmCj4gPj4gc3RyZHVwKCkgZmFpbHMuIFRoZXJlZm9yZSwg
SSBhZGRlZCBhIE5VTEwgY2hlY2sgdG8gZml4IHRoaXMuCj4gPj4gU2lnbmVkLW9mZi1ieTogU3Vk
aGFrYXIgS3VwcHVzYW15IDxzdWRoYWthckBsaW51eC5pYm0uY29tPgo+ID4+IC0tLQo+ID4+IGdy
dWItY29yZS9vc2RlcC9saW51eC9vZnBhdGguYyB8IDExICsrKysrKysrKysrCj4gPj4gMSBmaWxl
IGNoYW5nZWQsIDExIGluc2VydGlvbnMoKykKPiA+PiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL29z
ZGVwL2xpbnV4L29mcGF0aC5jIGIvZ3J1Yi1jb3JlL29zZGVwL2xpbnV4L29mcGF0aC5jCj4gPj4g
aW5kZXggYTYxNTNkMzU5Li5hZGU1MjIwZGIgMTAwNjQ0Cj4gPj4gLS0tIGEvZ3J1Yi1jb3JlL29z
ZGVwL2xpbnV4L29mcGF0aC5jCj4gPj4gKysrIGIvZ3J1Yi1jb3JlL29zZGVwL2xpbnV4L29mcGF0
aC5jCj4gPj4gQEAgLTY5NSw2ICs2OTUsOSBAQCBzdHJpcF90cmFpbGluZ19kaWdpdHMgKGNvbnN0
IGNoYXIgKnApCj4gPj4gICBjaGFyICpuZXcsICplbmQ7Cj4gPj4gICBuZXcgPSBzdHJkdXAgKHAp
Owo+ID4+ICsgIGlmIChuZXcgPT0gTlVMTCkKPiA+PiArICAgIHJldHVybiBOVUxMOwo+ID4+ICsK
PiA+PiAgIGVuZCA9IG5ldyArIHN0cmxlbihuZXcpIC0gMTsKPiA+PiAgIHdoaWxlIChlbmQgPj0g
bmV3KQo+ID4+ICAgICB7Cj4gPj4gQEAgLTcxNSw3ICs3MTgsMTUgQEAgZ3J1Yl91dGlsX2Rldm5h
bWVfdG9fb2ZwYXRoIChjb25zdCBjaGFyICpzeXNfZGV2bmFtZSkKPiA+PiAgIGRldmljZSA9IGdl
dF9iYXNlbmFtZSAobmFtZV9idWYpOwo+ID4+ICAgZGV2bm9kZSA9IHN0cmlwX3RyYWlsaW5nX2Rp
Z2l0cyAobmFtZV9idWYpOwo+ID4+ICsgIGlmIChkZXZub2RlID09IE5VTEwpCj4gPgo+ID4gSGkg
U3VkaGFrYXIsCj4gPgo+ID4gVGhpcyBjaGFuZ2Ugd2lsbCBsZWFkIHRvIGEgbWVtb3J5IGxlYWsu
IFlvdSBuZWVkIHRvIGFkZCAiZnJlZSAobmFtZV9idWYpOyIgaGVyZSBiZWZvcmUgcmV0dW5pbmch
Cj4gPgo+ID4+ICsgICAgcmV0dXJuIE5VTEw7Cj4gPj4gKwo+ID4+ICAgZGV2aWNlbm9kZSA9IHN0
cmlwX3RyYWlsaW5nX2RpZ2l0cyAoZGV2aWNlKTsKPiA+PiArICBpZiAoZGV2aWNlbm9kZSA9PSBO
VUxMKQo+ID4+ICsgICAgewo+ID4+ICsgICAgICBmcmVlIChkZXZub2RlKTsKPiA+Cj4gPiBBbmQg
aGVyZSB0b28sICJmcmVlIChuYW1lX2J1Zik7Ii4uLi4uLgo+ID4KPgo+IFRoYW5rIHlvdSBBdm5p
c2ggZm9yIHRoZSByZXZpZXcuIEkgd2lsbCBmaXggaXQgb24gdjEuCgpUaGlzIHBhdGNoIGlzIGlu
LiBTbywgcGxlYXNlIHByb3ZpZGUgYSBmaXggb24gdG9wIG9mIGl0LgoKRGFuaWVsCgpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxp
bmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4v
bGlzdGluZm8vZ3J1Yi1kZXZlbAo=
