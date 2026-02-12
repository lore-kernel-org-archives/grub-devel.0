Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 207AAEE36AE
	for <grub-devel@archiver.kernel.org>; Thu, 12 Feb 2026 17:30:49 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vqaWM-0003zG-0X; Thu, 12 Feb 2026 12:30:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1vqaWI-0003yo-Ps
 for grub-devel@gnu.org; Thu, 12 Feb 2026 12:30:26 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1vqaWD-0006pp-QE
 for grub-devel@gnu.org; Thu, 12 Feb 2026 12:30:26 -0500
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 61CGNJYZ591741; Thu, 12 Feb 2026 17:30:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 corp-2025-04-25; bh=R+C28L8kxigPJOcM1vq5N4Qaj5qPMUfkw+k9bJ1cVXg=; b=
 ClhPMB3Qvzg65IX6cE0OEc7XUzfxvHlZsDcAnDVHmdQ2F56jhYuLS74K9cHTmb4J
 epJcpt+mBzTsUS6MnKgz2HS9ZuctjbtDcqcrHsQvVD+hOdIMoPnnMlrazosdkhEK
 u0GmWX2HT842LR+RFjuEaMQGGkMpta6yCnrBAavbWdIfy+n92i1QP9KRhr2qmMnc
 BmJmQRHdgVTH+onvrZyJofb7NFnwtbYhF2deimlG9Ap2R4XHoQIovDJA+EFL7ejK
 OnjWDbxU5hEUjNdydhvFW+NZde0NvLBB/nofjKosxdGJ7CXSAWTraAoBoN3axRJS
 0+TO71kAA4ZgIxiZoWGVAw==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4c88qt3v0n-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 12 Feb 2026 17:30:09 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 61CGE6Vk030120; Thu, 12 Feb 2026 17:30:09 GMT
Received: from ch5pr02cu005.outbound.protection.outlook.com
 (mail-northcentralusazon11012046.outbound.protection.outlook.com
 [40.107.200.46])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 4c822b7md5-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 12 Feb 2026 17:30:08 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bcQ8A6jQjEm+glqzuPufjWwXkKRrBDkFPqq3MgCJnCn3mzA43+MqRlsR9mwuKmNu85linBP2y9gsjbadVCasSks8/hi4EDhqi90rHR/xTiinuZ6f6GzR9qg3oJ2todxxwjknZtVtYLKZLxxR1dBxW8gPb/Onw0v6HdgUtuzOCEDmLxlnbvwRZiqv8h85VON1y1f87YkXXkiQC5uYGMdzXFFqtSwrEqaalxnbwsUnLeSah9ouq5ypMpQM3xUEUbgaUvll2K4AxO+tejZDascZbesodB/VcQfA7dBFl5ZHEIn6KaLwjzikeauzHhD8q13zN+zWlOXS/cP8mBhfePyv+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=R+C28L8kxigPJOcM1vq5N4Qaj5qPMUfkw+k9bJ1cVXg=;
 b=cgwV2JPOupYWgU2ldFHKN+nxAqw6hshVHebBchbWSmQwzfI/Eg7PO6uamIUHffgUUlIzX4Uc28+a2PR7bI7SPSCUEgjUmf1QUDSyPCC916PCwe+YcePHxp4SX/Vhm+osfYL7G2FXGxHFezXQlrtTDlzTI2+sWZzGkAsAeEfe4zM0Jx0jAZzyzAbuozRiKSlq/IxPpv4M4dbIGqm7ymcCZCyMzmOWc6znYwy9PteFi7DbU84tZYTZNNdAJjIr7KrvpP/eKmuL93BjsgWZ1PfPmLtVYZNAfbXbnWvju93nr0e+i6IyIdXlTKzZanjyakzh0xQrqWhRiNGXgmaLpwHnEw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=R+C28L8kxigPJOcM1vq5N4Qaj5qPMUfkw+k9bJ1cVXg=;
 b=gGzYLe3qPEUPtsS2CZyDLt0kbr5FvbH8m8HdJYBWbEaBVUbDS4Pzpor1yC8Lxd/lHB4exysO13ptNKhVso/+i57bBBgygSYlLGqoBbEbEfW/Sfg5fO4KTWoGwZwPmxVyzCG5uayB0oPXj6+uifh6+7SZ7Vvoo3BRHA7RzP11rOM=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by DM3PR10MB7926.namprd10.prod.outlook.com (2603:10b6:0:3d::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9611.10; Thu, 12 Feb
 2026 17:30:02 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::fed3:ab31:a424:cf83]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::fed3:ab31:a424:cf83%4]) with mapi id 15.20.9611.008; Thu, 12 Feb 2026
 17:30:02 +0000
Date: Thu, 12 Feb 2026 18:29:58 +0100
To: Mike Gilbert <floppym@gentoo.org>
Subject: Re: Daniel is stepping down as a GRUB maintainer
Message-ID: <aY4OFsemc+HuxF3c@tomti.i.net-space.pl>
References: <aYurlP77tWMVInSf@tomti.i.net-space.pl>
 <CAJ0EP42N0hvihKeWQ=tsXOm=AS=y4i_Y6Q5sjohXuZzobw0eVQ@mail.gmail.com>
Content-Disposition: inline
In-Reply-To: <CAJ0EP42N0hvihKeWQ=tsXOm=AS=y4i_Y6Q5sjohXuZzobw0eVQ@mail.gmail.com>
X-ClientProxiedBy: WA1P291CA0019.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:19::23) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|DM3PR10MB7926:EE_
X-MS-Office365-Filtering-Correlation-Id: 345e684b-603e-43d4-2a78-08de6a5c5a81
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|376014;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?RGNOclBpZVVwdlh1T2lqNnpLQU4waWdWdmhDYXpFaXY0UTNaN0llRVhtdWNl?=
 =?utf-8?B?bmxxYzNxWkM3OE96N2xGOHY2aG1lZUtObXNrVDUzakdkZE1vZnAwWW40T1gx?=
 =?utf-8?B?VmpadW5yTk9KTEt2YXIxVUZXak1sV0hma3doR0RmNmt2bDlUQ3VoRnBFTlYr?=
 =?utf-8?B?VFJEbnFXY2VGVlBxRldMRzBpYkZwVkdFeVJ0S3BtRVVDSlY2dHVTNDl2SUNq?=
 =?utf-8?B?NVhlOGlCM25vSHNOb0tTZ0pscG9YUkkzMG5pRlczdm9NZmU1L3cxV3dWenNr?=
 =?utf-8?B?T0VTYzJvdnIvemwyUS8rQ2xxQ3pKbnpXUU1BRXNXeFFMZVRUMGR5NnJWQmpQ?=
 =?utf-8?B?c3RmSkwzVVVHdCtVUWRPdzJFamlWNVU3R0lSSlV2SkNKZkEvemdKcEYwN3ha?=
 =?utf-8?B?YkxSWlFUZmNPN2dRazhabXNkU011em1zYjE3OEtuQWxwOThQWHlnSjF5ak5m?=
 =?utf-8?B?WWZRNW4vQ0svclBkdTRicno3bUF6NEtxS25yRGRCWE9WK1REL2F4SThab1Rs?=
 =?utf-8?B?cWZHRDBMb3VXNWhLMDdHYVNZUDlJQnpUZkRRTkEvRzNlQUErM2RkbitUYmZP?=
 =?utf-8?B?RCt1UDA2MHN2ZVNVcDJsSU1reTZPRGJMZHdOZlRwV0pJUEhPOXFaWWVkendo?=
 =?utf-8?B?eWlHSHg5N3ZYNExaWXhnb3dTZlZ5Z1NyM3V2N2dIRDY5MzJuaDloVVhmbGtu?=
 =?utf-8?B?dWh4WnhGa045ZHZHVnpQZXhLUzI5cG4rWCtFcDJaWi8wcmVRMjh3SHpBZ1hU?=
 =?utf-8?B?NjJ0K3lCcTVpQk5GWlpGZ1IrNWw3R29oT2hzWW5KTWtMSFNpMjZaekFKQUpM?=
 =?utf-8?B?bzZKUjlXR0xEbVBCWkwwSGpBUUt0Um85RCtPMkpWd0g3WE5rNFhCQW0vSWNT?=
 =?utf-8?B?cFd4TEhPOVg4OXZvZ3VkQ0tQcytsV25MNW1mRStNd01OOHNzZ21ZTzdWRmhI?=
 =?utf-8?B?b3RxeFhabHlCVmJ6TjY3SUsxTStZOTZoSEdLMDhHS25EMEJvSHNPSENVbS9r?=
 =?utf-8?B?bWFkK0JjT29VeW5rMlFleEVyeDlIQVg5RzcvSVl3TkhOckNIVEE0ZGNacmFs?=
 =?utf-8?B?cVd5YjY2cTYxYUNBU1J4ajIyaFNHaHpmUU5tcUxoZG0yeVBSMHlSNzR5M1Bm?=
 =?utf-8?B?eUM2TUZZc1lYYTNnWTVzTS9pOFY2QXo4bmMzTGxKSUpsNzVuRWwwVktSeklI?=
 =?utf-8?B?QlVhSm5zRDk0bEN3NzZITUpZcnR5b3ArQWNyNGsyMjFhRTZXVGp6ZlVyWCtK?=
 =?utf-8?B?UjA1TDZyMVgxU2JGUTlZVnBHWWJVN0RORENnNzRBVjRvODhDSXU2OURMUW8v?=
 =?utf-8?B?dC9HTlZ6UlZzdm01dUpRK09XU0xBNVZjeUVySFM1VFJMS3hDQUJLSmF6czk1?=
 =?utf-8?B?WThTZ1c3eTg5Nk1Oc3FTT012QzUrdU1EeVc2cjQyWVp3Rk5PanplT0JnUm1X?=
 =?utf-8?B?MkQwSDlZSmU1d1FEQmhta0dJM2lqSGFMdlpHd3Z3Z1NMQlcxb05tRmEybXky?=
 =?utf-8?B?bkd4RlM2dXpIOXNDQ01xMWorREp6azhCc1dMRExwYS9mTHhlSUsrSHZSd3F0?=
 =?utf-8?B?QzVzQzdEOGNWNmlsRHFzQVhERkpycHRwSmFZUTVIRmduS2xzOW94TUxTbDBV?=
 =?utf-8?B?RlVLVVRROGpZaTlXNEdvYVN0cVNaVjYwTTRpcW5UTXdvZVBQWjdEblQ1a0Uv?=
 =?utf-8?B?SEpKb09WQ1I5VUI4cFlxVWU1L09JcnpNQ21XZnFCVGlZVU1IU2Fnc3VSUVNu?=
 =?utf-8?B?R0xuV3RaLytZeWt3TWU3WTVlWnJGWStLMVpkZ0k5ay9xYnlRNGNNZWdEc2RV?=
 =?utf-8?B?MXN3bTJFV3hzVHlNS2dSMnU3RFg3Sm9EU04weU53cmhpdlNDTCtBNkpxNlcx?=
 =?utf-8?B?YUo1WEc2MEtpUCtVNWlmT1NjWi9kSTVqM1VOZzc0K1Z6Y2Y0Ynlab1ZiczBr?=
 =?utf-8?B?d0pmYmdNNjE2NHo2dVJ4UVZFdUhvTFExcEc0VFNhRW04QytVK2JVRDJlaVBv?=
 =?utf-8?B?ODFRYk5uY1RSQ0hnMTFBSVJlbnpqNEw3WFFoWW5NT1hORUtKU0Z2UmlqdEJO?=
 =?utf-8?B?d1FWT01aUElDNkZOQTIvN0kyb2pTVjM2YVlGUFdiVGhsWEFwSy8wTzYvRkZF?=
 =?utf-8?Q?D2l4=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ajU5SGJYUWxnclloQWNhRnVFOWlKL3BQT2ovcThGejNhS3huRTRvMHFKckZ0?=
 =?utf-8?B?SW9rcU5SMFpCQU5XeGkvSXJUSW1BRFhmaHROSGtHbFpFSmJySUk0NDUrV0Mz?=
 =?utf-8?B?eFk4VEUzaEllVXNMRG1lemZjUzhVZ0tVZFdXNm5QdnpQcjlpUG1HbW81TFFB?=
 =?utf-8?B?WGIzUEdKK0U4QUNCMXdBSHNGMDRTTjJ3TmhWNVlqcXhyWFJVSkVYdlBKVEtv?=
 =?utf-8?B?YTYvVENaODBZRm1xS1BHTjlXbXhKYy9qenpoQ0xKWW0ybjVCMmIzUGJmR2pB?=
 =?utf-8?B?U2tQY2M5MWxnV2NQQkc0WUlFRTNjZVJIQmJKaTNxc3Q2UTcxbUFYYlhobGpE?=
 =?utf-8?B?SU43TVBnOFh1c0xmNVo0VGhSZGZIenpTM0M3STlWUDhxTUt5aHlvTkdvS25T?=
 =?utf-8?B?S2NoekZRSVlsK2FkSlNEaEZnUHcrcHV2akE3SHJZYzJpaFlUcTI4SXduODZu?=
 =?utf-8?B?L0xmNXI0MEpQa0hQQnBWdU5LS3JzaDlENkUveXV4Wk9wN01xRzdxeVZ3bjRL?=
 =?utf-8?B?K0IzM0d1OG5nWWFXY1E0ZTBjK0VsYVExQXlERHpybjdhTlJHUnJmSEgxVnRK?=
 =?utf-8?B?UCtHNExEbnMxWDlDQUVGN0JZaFpRQTltczRYOTBDWmc1ZWJoRFRGOGh0TXMy?=
 =?utf-8?B?K3huMUJYYy84ajhhVWxYblQ1dUNWMTVmS3dWMEw2UXoxMHVsa0hKMUJ2YnY5?=
 =?utf-8?B?VGhhVHZXZXMxTXJ4T1JTTmhRYmplNXVoTkJ0REU1RENpakVoQmNzZk5QNkx0?=
 =?utf-8?B?QTNFeDBkRlk1MW9ubytTSC9HZzhwQmtMNWVtS3F6d0t5S01ySWhvYzkxYUNz?=
 =?utf-8?B?SXQrOStOTHB1ajg1c01sU094TG1UUkZTR3N2WlNLOVU4ZE0xNDFlMkNiV3ow?=
 =?utf-8?B?NTYrb25DdGlyd0gvK2V2YzhIYlVCQVo5SmxEMTNNVmdCbEhtaExhVzBXVFNy?=
 =?utf-8?B?amVMSkFwa3RTbVNJYkZ4dklaczlEcWl5RTRSR2t4dTNPS0l1NmtLMXJSNHJH?=
 =?utf-8?B?VVR4Ymp1bFBOeW5mbW54d1BlNTkveElyTkw2ZlJKNTYvTEQ0V1luYTcvSHlB?=
 =?utf-8?B?UjM0emFmL1RCYWJQZTZYblVaOE5yOXY3dFZjWTlRWjVkazlzRjNUUWRHSU1L?=
 =?utf-8?B?UUExM3BEMDJCTTFTYlgxMmFOdXdEMjdBTkxrM0c5VDNsVU9kSytiWW13UnE2?=
 =?utf-8?B?V1VJdjBtbUg4UXVTT3pFUVdINC9QQk02UWJENFdEd3diU1lDdXpjbElpMEtB?=
 =?utf-8?B?M1hBWHdjdmdMSHBkczBHcm5wM0FESU1zZk5sdldBaFNUcjF4ZkdnVEI4bm13?=
 =?utf-8?B?RXhNRENZQVp2VHVwTk9uc0RnaS93UW83VWdVUzBEeS9ZemtmSUtDZHJXSk5K?=
 =?utf-8?B?aXZ5a3laenVvdUVmWmVhYUh6Q0FVMEkwblF6ai9DZnlBUUJ5eFM1RklzVTEv?=
 =?utf-8?B?cGlIMmNtTUVqOEhGSXZrSE1OSTFMeVpBcTc0cHQ2cGJQbFFiUmpJWEZGWUlM?=
 =?utf-8?B?OTIyV1pXRWQxVXk2WjRWVmFiSnlQc0Fvdk16YnRlL2JOQWlUM1RuTUxXVTlH?=
 =?utf-8?B?NkNRRUF4dThiVFdlTzM0Zktod2ZyQjdTdm1lWkIxdzRHWTdHWUJXejc1M2NG?=
 =?utf-8?B?SEJQQVQvN0hOR2JPOXlIQStzMEZIbGhpWFR0TWlIN0FidGVTS1o2WVJDYzRO?=
 =?utf-8?B?M1JGNUhUNVBybnZ3Vkt3eTJISHhScEh4SVl5bi9CaXY5c09aQngzMG01elJ6?=
 =?utf-8?B?NmQ2cmhPZVc3cFVqa3JmemxrMnJ1YmFQYTRyaldqTkFqdnRoOG5UQ1hHNnIz?=
 =?utf-8?B?WUN1K0xPeWhjTmw4ZjlRMmw5OURkZ1gwSzBLUkh5d1d6YjF5Nkw0U2ttQmp1?=
 =?utf-8?B?Zm94OG5JdjBTQ0Myc2w3dksvWlVYZ2I3WmdUTkJDdzRQbE5Hd3NNMXBiWldE?=
 =?utf-8?B?VFBzaTd2RzF5RWdPdTNMbjIwUDAxZzJBUHluVlVQY2tkVHhZcnEwTGhuMVhs?=
 =?utf-8?B?MDJxdUx2WE92QVdQUFp2QkpYRUU0QmlaQm1uTFBzNnprVmNjeXU1dFFvVVhl?=
 =?utf-8?B?NXZOUlZTSXlDeHFLTG13SUkrazkxT1h4MVkvZjdxd3ZPREtROHYwUjV6Qlh5?=
 =?utf-8?B?R2ZBV2Q0ZXNSN1RBQVlLY21jS3ErclN4ZWc3enNtTEtDVEtBM0FaNlBJUXc0?=
 =?utf-8?B?V3BSQ2xha1VrZURpR01teGNmZ3dMTS9rYkxjM2xQNWpFQkR3ek1ML3dsOEVy?=
 =?utf-8?B?bktiZ28ya1M4R3FmWjRFbnRrVzdLVUI3QjZxSnlNZllqWFBONmdMaHRSMkNu?=
 =?utf-8?B?ZzVPUnZ3Tjl4NHJ4K3RtM29YMC9tN0hqdGhmZ05nUU5tZlRLUFU2dz09?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: cltUtMI4whf2aeMxDvZcYyeJ0HBPa7HOw10k76eOw2/Mv4Ii2PJ6zhrtfAHb261OoVxpSv+yIW6Glj2J71k2gUh72DbKZDsJev1vQCDJWxTyKPSBVRU2cpaQXt5mIyiftlrvrvuDOJIo8ByeCOi4VptVZgEJZhP5BOWP8Xrftc+pCbodrXACorqAclUIFG7Eu6gmTb5M4Ns9WRNEY5dOyksM7sDnjgF2ePLBjFe2thd+p6RkWrmrer6p5lr/VKdAikwCYhZO//Tm0GEMbYJUCLgyVxiDyWoyxjyMDizG3e0vUaF0pagMp7zl8rCzKam5Ltt/GB85AZody/Ay1vSmndKBnj5Zt7n5I+BWl6ZhugHXbHBdb90zM6418eBxs4kO85LFu/36GYI05hpwv/RZzM7UODbCj7KOYCCOCAucX3KfMmq86RpbtII8i8xNC7MinhqXLmXPk5kocuLB24B93Y35NKpUPdIqO9SzQorF+ZF8v4CkY4yN0aokWXL2ng8/6XFKi1bZuNuu5ChOmDs815EYgcfFi2FQ6HoeO3UxeScfX02FIjQu7KDu/9kIBajmGpdRFHKO906X28IlGK/frnFoZ/LPk56IDEWhYWGxKeQ=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 345e684b-603e-43d4-2a78-08de6a5c5a81
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 12 Feb 2026 17:30:02.3879 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vAsb1XoQXzp1dSfhsgoLrZKACZfc4bbd18CN8us8FAUmGkloiEoekeFyTk737CmxP82Q3J+OxKruTAck3STLVg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PR10MB7926
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.51,FMLib:17.12.100.49
 definitions=2026-02-12_05,2026-02-12_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 adultscore=0
 mlxlogscore=999 malwarescore=0 phishscore=0 suspectscore=0 bulkscore=0
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2601150000 definitions=main-2602120134
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYwMjEyMDEzNSBTYWx0ZWRfX1DJM+JWyi1CL
 NOA8NPQzWgWIAmSJGnpnl6zM8IN4VdetrUVeacfpJSYLQJ8gDhVMHhkKPm33tVUlmc+uzvaoVVA
 btLdWFYD3LtMMIhwtORkDn3BYluaqde/rBBTpFA1AO0Q0wTRotcs/bLjNhgIDFlu+eYY3RAMpTf
 MCeIB741Ux0ASkO4MDWjRyBWJjUCu45tasrgFDGAWd+XIGqHmeoZ6vyEiGcMI0kYmzY3ef5Lfpo
 pEFIdd/QEzSu8+4StiM1gzE/w0pr8vtVgBZe4Y0xPzuqiYxDhdAukUOq8cTpNgH0vIYQjCr4EfP
 o1h40oL/CvNBGaYO15cSd9dFjt+VVc0AE/6HGzOohUW6dWmb2nB1IY6FuRR78RRJsTnihiobQvh
 P1rn4P9zCnkj95gxSk/oLmdcJoooPLZYz3wZJ9bS0yCkQLsAvVZw/K8YRX5tKx2OHZtY/Z4o3ty
 mQKjanExLfXuXNW7Cag==
X-Proofpoint-GUID: 0CLqRpfcVqS8zi9ECasyTmKnkNlauuvQ
X-Authority-Analysis: v=2.4 cv=Mehhep/f c=1 sm=1 tr=0 ts=698e0e21 cx=c_pps
 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:117 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=HzLeVaNsDn8A:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Mpw57Om8IfrbqaoTuvik:22 a=GgsMoib0sEa3-_RKJdDe:22 a=mDV3o1hIAAAA:8
 a=Oiwx9E6Vx6AOqhqaSZEA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: 0CLqRpfcVqS8zi9ECasyTmKnkNlauuvQ
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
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
From: Daniel Kiper via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gV2VkLCBGZWIgMTEsIDIwMjYgYXQgMDE6NDQ6MDVQTSAtMDUwMCwgTWlrZSBHaWxiZXJ0IHdy
b3RlOgo+IE9uIFR1ZSwgRmViIDEwLCAyMDI2IGF0IDU6MDXigK9QTSBEYW5pZWwgS2lwZXIgdmlh
IEdydWItZGV2ZWwgPGdydWItZGV2ZWxAZ251Lm9yZz4gd3JvdGU6Cj4gPgo+ID4gSGksCj4gPgo+
ID4gQWZ0ZXIgYmVpbmcgR1JVQiBtYWludGFpbmVyIGZvciBhbG1vc3QgMTAgeWVhcnMgSSBkZWNp
ZGVkIHRvIHN0ZXAgZG93bi4KPiA+IFRoaXMgd2FzIHRvdWdoIGRlY2lzaW9uIGJ1dCBpdCBpcyB0
aW1lIHRvIHN0YXJ0IG5ldyBqb3VybmV5Li4uCj4gPgo+ID4gSSB3YW50IHRoYW5rIFZsYWRpbWly
IGFuZCBBbGV4IGZvciB3b3JraW5nIG9uIHRoZSBHUlVCIHByb2plY3QgdG9nZXRoZXIKPiA+IHdp
dGggbWUuIFlvdXIgc3VwcG9ydCBoYXMgYmVlbiBpbnZhbHVhYmxlLiBJIHdhbnQgYWxzbyB0aGFu
ayBmb2xrcyB3aG8KPiA+IGhhdmUgYmVlbiBzdXBwb3J0aW5nIG1lLCBnaXZpbmcgZ3VpZGFuY2Ug
b3IganVzdCBwb3N0aW5nIHBhdGNoZXMgb24gdGhlCj4gPiBtYWlsaW5nIGxpc3QgYW5kIGRvaW5n
IHRlc3RpbmcgZm9yIGxhc3QgdGVuIHllYXJzLiBXaXRob3V0IHlvdSB0aGUKPiA+IHByb2plY3Qg
d291bGQgbm90IGJlIGluIHRoZSBwbGFjZSB3ZXJlIGl0IGlzIHRvZGF5Lgo+ID4KPiA+IFRoZSBw
cm9qZWN0IHN0YXlzIGluIGdvb2QgaGFuZHMuIEkgaGF2ZSBlc3RhYmxpc2hlZCBhIGdyb3VwIGNv
bnNpc3Rpbmcgb2YKPiA+IFZsYWRpbWlyLCBBbGV4IGFuZCBmb2xrcyB3aG8gd29yayBvbiB0aGUg
R1JVQiBmb3IgdmFyaW91cyBkaXN0cm9zLiBUaGV5Cj4gPiB3aWxsIGJlIHdvcmtpbmcgdG9nZXRo
ZXIgdG8gZGV2ZWxvcCB0aGUgR1JVQiBmdXJ0aGVyLiBFeHBlY3QgYSBjb21tdW5pY2F0aW9uCj4g
PiBmcm9tIHRoZW0gaW4gZm9sbG93aW5nIHdlZWtzLi4uCj4gPgo+ID4gSSBkbyBub3QgZGlzYXBw
ZWFyIGZyb20gdGhlIG9wZW4gc291cmNlIGNvbW11bml0eS4gSSBhbSBzdGF5aW5nIHRoZXJlIGJ1
dAo+ID4gd2lsbCBiZSBkb2luZyBkaWZmZXJlbnQgdGhpbmdzLiBXaGVyZT8gWW91IHdpbGwgc2Vl
Li4uCj4gPgo+ID4gRGFuaWVsCj4KPiBUaGFua3MgZm9yIGxldHRpbmcgdXMga25vdywgYW5kIGdv
b2QgbHVjayBpbiB5b3VyIGZ1dHVyZSBlbmRlYXZvcnMhCgpUaGFuayB5b3UhCgpEYW5pZWwKCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwg
bWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFp
bG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
