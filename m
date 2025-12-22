Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9860AE67497
	for <grub-devel@archiver.kernel.org>; Mon, 22 Dec 2025 10:12:17 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vXctI-0005IT-0e; Mon, 22 Dec 2025 05:11:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1vXct9-0005Ft-UC
 for grub-devel@gnu.org; Mon, 22 Dec 2025 05:11:41 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1vXcsv-0005tP-7P
 for grub-devel@gnu.org; Mon, 22 Dec 2025 05:11:39 -0500
Received: from pps.filterd (m0333521.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 5BM9aX6P1942943; Mon, 22 Dec 2025 10:11:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=corp-2025-04-25; bh=K8CudT53t1CBsW1w
 e63gTsyTM6HaJJAdytyltDrx23s=; b=gvND18WZDyYSI8jeUtolBqDV8ZbIgQi/
 6aCEQlgZOI3WQgDB6ceOn6SOYt1kM3eeLlIGnWHIfu3G5DvdRl8YYBWR9/dYBG4L
 n6mxyDmMYB4LCaIOTs+Mv58GQyzkazFCjfEXQuq32Zvwip4ncQBGQBiTUVieUlzS
 E/ME2eYKA86ezZNIi3NfFjBiqrFuB2ZqlXPinkiAPcYYD1qDJg4nt0oqlvdLLdpB
 hR+qF+tmkf3rQ8TqD6b1Qz57mZWr6THnJExjoia/w4NWqp7DeCBELagDvME36mc+
 pY6C8ALxwjMwIc6CsnNfQyLZZk3lGhZGH4d3Xa06e2EdKrs/lg6h5Q==
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4b73gng19a-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 22 Dec 2025 10:11:17 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 5BM8foaZ016654; Mon, 22 Dec 2025 10:11:16 GMT
Received: from sn4pr2101cu001.outbound.protection.outlook.com
 (mail-southcentralusazon11012031.outbound.protection.outlook.com
 [40.93.195.31])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 4b5j8h5qup-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 22 Dec 2025 10:11:16 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zEuoY1ZmBctNAbId4LJT+4Hm1F0Zj8xi0B6TEvTsKyuM/shhRjWV+XIq3S5h9gk9EXLW2hsVBQZUEXJ2nBZe3gWk7JLPZzSmAAEH1A1Y/+rfZvQqc8N8bNce/fxGppEcOdbBs7LveKdU014W/odt8cDlxEBwuu7kKA3qpuLSAc/YgVIvu01rW/qb13QrUs88Ux4YU2hHQXT6a1JeuOWcc0ZFtGzFGZwSYHo8UQSNiraQVJ6AnaSuV79FrTNZwPLLkjleoUzwVc/fkzBy8nnYfE6nUNcgpodwkZBGRhmnXTHrXDwYBmGUJ6UYK6cbA7qzWu3NhqqycSuhts7+02txnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=K8CudT53t1CBsW1we63gTsyTM6HaJJAdytyltDrx23s=;
 b=hPfDXDatIKCc+PeZeKN8wzi2nzgytBq73bI4CeRkLHS/QhoMjXmM4SWauqxu5j3GwgoTvTKBoDBTagy6USFOuibddLMoLUAZdh6AHBROZnuTYOgMfs+jSc9PUVjUtnLGgvPQQDvVi6Z2WsYfQPbLAkDyuEJmK1XZH87FAT+IgtEEn8cD+V8CY40Z+y9GwipWeVY4B8hHdp66UD5NExr2WwbgMj7oQZtHitPgdR6DUMJvrYudmJvkMI9Z4ZgrE8HBccaekZ9zXPs6afE0Ohq51gHS0RD3Hkquf+lvd9a5WQCZ04nVx5C610m/XJCBs8XH4p9losUABMDGcTblmy/JBw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=K8CudT53t1CBsW1we63gTsyTM6HaJJAdytyltDrx23s=;
 b=SZCyPqUylMaWQqPxwhhfKepxPm9qmDTQgKVYMsemqrW2s2kn90UzmHjAUHicwvqtX3W7CKAlb7EkEjor9nv2pqlN2JtGAuS2FhbKouG6t4NSSDNRwUj3RiudA3l8BIQ92i9UcGA6VESA+B1eaFMaekdI8kpbrX+Zv+DQAGtcPbs=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by IA1PR10MB7335.namprd10.prod.outlook.com (2603:10b6:208:3d8::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9434.11; Mon, 22 Dec
 2025 10:11:08 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b%5]) with mapi id 15.20.9434.009; Mon, 22 Dec 2025
 10:11:08 +0000
To: grub-devel@gnu.org
Subject: [PATCH] kern/efi/sb: Enable loading
 GRUB_FILE_TYPE_CRYPTODISK_ENCRYPTION_KEY and
 GRUB_FILE_TYPE_CRYPTODISK_DETACHED_HEADER
Date: Mon, 22 Dec 2025 11:11:05 +0100
Message-Id: <20251222101105.13362-1-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
X-ClientProxiedBy: WA0P291CA0016.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1::28) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|IA1PR10MB7335:EE_
X-MS-Office365-Filtering-Correlation-Id: 9b9a3d07-b7c0-4d8f-48e2-08de41426cfa
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|366016|1800799024;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?RFd0ZWYxNW05SXpKMHhxa215Qi9iY2JZTVB0elVTaklRWVJFUFRHU1J6Y1FO?=
 =?utf-8?B?b281b2hMbEtrTER1T3pYR0QzOXF4SGlhU1RZbE1KdSt4SndSVmNIZHNlbTJr?=
 =?utf-8?B?Q0FLMmozaXZJQnFhbHZ3eDFoTWF1KzVReHpEVURLYzlPSEhBR1g1MU5Xczh0?=
 =?utf-8?B?MFROM3gyQmhUclgwNENjaU9hOC9hYitjMHdXUmJhZDhLdFF1T1ptVUE2MEtv?=
 =?utf-8?B?eTFvTzJjeTVBMWdtNVZHY0hvNDJrYjBkdHU5M1NsNXpCUzdBVTJ2MXJydzRP?=
 =?utf-8?B?Z2FQbnFZVE4xUVZmY1N2ajJJK3R5WHB0dmRVWkE4ZU5mRW4wekRIQXBLTjFX?=
 =?utf-8?B?cVVWdEhjNngvVG1xa3lBa2xxU3VJa0E2ZXd1MWY0N0kyb1Q2U2ErOG5TS0xO?=
 =?utf-8?B?YTc1SDg5M2hrSVlmbjlWaFVuelNlNTVvRmlML1hZeEZGVVhxSHMwdFRudHZL?=
 =?utf-8?B?aEhkdWRBYlM3eWRIbFk4TVpBODBpM0FNTytHYXVjcjdQc0w4SGlXdEc4enZt?=
 =?utf-8?B?WDkyOERFRWZSbVVNdVpScTJXKzZvTnY0NU92clVmUW9WdFl3WlRTbDBJemNW?=
 =?utf-8?B?aVd5R3hnU29PTWdBbWZHd2g4WVo0ODRDWnZDOXlmMS9vSkZ1WW9RbndLUG5p?=
 =?utf-8?B?c3JaL2VCNkRyMlNWTWppc0h0eFdZUW5PZkZaSE1HdHI3NFJIN3J6UmF0eExv?=
 =?utf-8?B?cnJrZlpJZ3B5SC9BVXAxck5nZ1NZaWlzVTdVcmd0TGprMm1XTnBjL0NjVnha?=
 =?utf-8?B?T1ZlMWM4V1c4RmpmRFZXM0FYdTZHdW5Td1l4RDBNcnUwcjdlUDlUbkc5eXRJ?=
 =?utf-8?B?WkJhNUlibS9qS3h0OHpBSXkwZGFmcldoS0M0MjdvTEtwcDQrYktlRHkzQ1U3?=
 =?utf-8?B?d2hEbW5PVStRNXVzVzk1UHc2OUN5dHc3NFBNenNiSjJ0ZldYWTlaRm5OZnNJ?=
 =?utf-8?B?ZHVFUmt4Z2lDaStlbUFvZDZ3Y2wyYVZvNDJxZ2t5eDVMR0hYQjBqWFBtdEhu?=
 =?utf-8?B?Y0VRTjlKdXhzUlRxUDRLaXpsQzFZTVZhR0h0eS9vOFRnSDN4YUV1Qnk2N1py?=
 =?utf-8?B?TWdXOHd0TW1TK2oxa1FJZysxQTQ3aXJocVRuSEJXQmVSREpWaC9waEF4SUJC?=
 =?utf-8?B?aTU3ZC9aUzhVMzk5QUNod0V6YWNIZHIxOWVKM1lVMDJ3M0tVU01ZZ2hiVW9J?=
 =?utf-8?B?bktsSGEyemtBakFMZUVtL2dWanA0ZGdCOUtTbHZMWXBoVlhyMGUzT2gzaHUx?=
 =?utf-8?B?RXZaSWRGVHZob0pTelJsNUowSU5rVUtuUWVoa0dIRDMwaWNJZWRtSVFWVzk0?=
 =?utf-8?B?VmE5d0JEaHF6cUpjendPR0xFOUFXQnZPeUxJR1drT2ROd2V0Uk50d25XcmJj?=
 =?utf-8?B?YTF6aUUwQWg2czBkQVhuS3kwL3cvS3R6R1JTTW1LZWZPV2U0SndCSmhicURJ?=
 =?utf-8?B?eURpaDRXMVBLai9zS2tpZXpiRXM4eVdqSzBBa0lWYmJQalFiSERKNUo2Zzht?=
 =?utf-8?B?RDB0RFA0VG1yVlMyem9CSk1tQ3kwcnBHQm5KRUZTU2c3RlJyV2kxRVA4ZmpM?=
 =?utf-8?B?TjhHeUZMb2lQelJtZVJ2TGJoOXhCcHJHZFdXenB4ci9YdlFkWVB3bjNXVGpk?=
 =?utf-8?B?SW15TkNYU0k5Z1pMVmpRQ3dXWjBuVTVIOHp4WTFubDZ1OUhtVTd3VGc4UVhX?=
 =?utf-8?B?VmMyemtTMXFUZUwwWDJSVXBmdkt3alRBWnA4K3kyV1dqVFNaZnIrS3UzUnJI?=
 =?utf-8?B?TDQ4b2x1SCt2MmNPQnhDdU9LTU9KWUhNNFJhQ01lSlZZOUJWTzNuMldwWTJn?=
 =?utf-8?B?Nmc3VVZMNWNmSmwzdDE4N0dRUDhBYiszSkZEeFJNRU9EWnNyaTN6WXNnZDR4?=
 =?utf-8?B?TnNPay9kbnRlM1VVdm1UNGJBYW1sKzlPSGtYT1hPbHZVTnBGNmhtODRCRGg3?=
 =?utf-8?B?cjV6bzNqdFNtRVJPR3crTS84YjVoMmFTOFBrZmExcDYrcWNzWVdOdzgwYkta?=
 =?utf-8?B?bmFWUlJFZmZBPT0=?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(1800799024); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Skd5eWgxeFlucW91YzIxbFNGRVhGVUQxZTBQdXlZSWJYcm1tT21NRnVEN2kx?=
 =?utf-8?B?OWZ1bXo1WndQWEFxZFdZbUZGdVVHV2kxRzd5SFpqcDdTdStkNCtTN3g0WTZU?=
 =?utf-8?B?TXBqOFNRNzFDVnN6SllmM1cwcWROZ09Ta3lKS2pJQ2NLaHR5K1R5TGYrZ0J6?=
 =?utf-8?B?eVc5UmpUMVdiYUNkTUhZdGRnY3VZQVlQUEVXSDNQZVZ5ZXZCa0EwZ2h6azdP?=
 =?utf-8?B?TFhWVnl2aGFrMnRWUnUvQ1oxV0FzanB6ajJneG1PUlN4WkNUaFd2LzB5aFc1?=
 =?utf-8?B?VjlXUmVzTEwyVHpxR1lYNUFoYllGNm5WL2dxcE90bmtOeFRGcHpnd1Nzdy9O?=
 =?utf-8?B?UklyVTVsMDlYaFgva1h0dFZEeUh3czJ4RjN0Um9BdXYxa3NSQjBGTlpjNm5B?=
 =?utf-8?B?UHZyOWhuNS9YQmltVXFVREllc1lPNU9JeENNTmt0RWp5clBrc1l0Zm1NZzJY?=
 =?utf-8?B?MkdKYVJsMWY1U0pZRkp3ZXNsQjVFUnhOMjh2bnlKbkI2Z3psb2FFZmd1MHpz?=
 =?utf-8?B?aDdjK2JhQlI0bTUrLzZ5UEFKWVN0Q2FWdFk5cUl3ZFJrM210RG1tQnczQ2tQ?=
 =?utf-8?B?cjVhTHpOS010aDFpSlorRlZkUHhqUU94Q0xLZGNMUCt0UTFCRVN1d1NQYjNC?=
 =?utf-8?B?QlZDNkJWaWZYeEw5eHgxcWY2ekJMeG1BTDJoNHFINFJpR1dBalJ1VDJybmxV?=
 =?utf-8?B?MEJYV0o0QTlZS3Z4N2drYzJ3VGx3cXZHSCtsWmU1enZMWm10VUhNdlZnZmMr?=
 =?utf-8?B?Tnd3QmdrYS91amxXSFdBUFI5VzlmTFV3bm1xRkFrRkZUNDIrblZmQlJRelRT?=
 =?utf-8?B?R0gyYXFuN0wvTDVzZzU0b2phTk4vUU1LWkpQNnVaUUR1V20yRWlkU1FoRjk0?=
 =?utf-8?B?b0N3VnhWSEZVQW9zUlhQaVNYZFA2c3pKcXBGa0gyTmROdTZndHhDWmd5OXcy?=
 =?utf-8?B?YWthWXdnMExGcVBWNGhIZ2lZeWQrVVJDMzJsZFZ0RjluY3ZNVzF2ZW41SzR4?=
 =?utf-8?B?T2h0bUxkc3dvcmVtZ1NMWnQrWjZRNm9qSWl1Z1h4L3RNYnBybTFqNDNhVGdr?=
 =?utf-8?B?eVhIRmZBaGZwTFI3UlJtblNrb21OcTZlL1g1N0FtOHVkNDNmRUtXL3BaemNY?=
 =?utf-8?B?TVJXcDk0UlNiK0xtcEkrb1JCK2ZoV0U4ekpEYjN6NGtYOXJubUhUeGQxeElY?=
 =?utf-8?B?bTRVT0NKaDJrQ0xUMUdGWHQ5ZXV2VFZ1ZUoxUEJ1TW9sdHkvYmhrcUV0UzU3?=
 =?utf-8?B?Rm9RYzB4cEtpV29QVmNiWWZzdnRtZ0ZJdjZ1KzBEdU5IMTR3em45VzM4bEY2?=
 =?utf-8?B?Q0YvYnlpZUp4dE1reGJ1NHgxaDNJbTZmMUc4TysyR0VtQTBDeVRvK29qMXIx?=
 =?utf-8?B?aCtvZGcwa0RtVjRmYWlBUGE5OHRSZFBZS0xMVVRaN3hOQkdCc3p5bkNyNG8x?=
 =?utf-8?B?MURNL0c1Q3BjMFJ5RTllZCtxdTgzSi9XSFVNTXkzcWFLQ3h1L3RqdllqZDFF?=
 =?utf-8?B?b2grM2RpT3pKaStrRjFQeUVNZ1RzR1hQTyswL3pmaUZEQkRudFp3QXRJY2s3?=
 =?utf-8?B?OW1iVE9USnpId0ljSFJLQkN2YkhLNHBTenFWUU5YQVZNZ1h3OHQvWklkNi9i?=
 =?utf-8?B?UU51QVpQSEFGQWpNTDhXRmVUQmRkMUFURFgxdTEwS2V2NENSWUFqMS95cFh1?=
 =?utf-8?B?RkROQndFVVRBZXRUUGd5Sk42ZDdpSkRUZzdUeWdaR0JqV2xoV0MwRWRVVzNS?=
 =?utf-8?B?dEZEbHc4UnB0eElIMURlakp1S291aDFOTlZ4eFJEcmZ5cDM1SW8xb21TZXF0?=
 =?utf-8?B?bmNDdERCb1JjUXF6cHRubzl5RU9KVC9vT0NIc1VqQXFSbDFFdmRtKzgxS2JM?=
 =?utf-8?B?OGN3bWtQeGpDSGh0TVNZVGE3eUZORk1qNW4ybWUzL0lwUXYzWitDWVlRRE1a?=
 =?utf-8?B?R0syalVtNHRCZWZqbFpQRFljQXZmcVJOcUhSUVJwVEt1V3NzWldscStkQWRt?=
 =?utf-8?B?SDFVTEVLUmxiSm9BYURJWENybklvMDkxY3FSRnFwQXJ1WDB0VXk4ZExIai8y?=
 =?utf-8?B?T0ppRHFWL3FmemRJZ2YzaG9NVG96aVJiNURvcGJnYUZQMkV2OHhDU3VzSCsr?=
 =?utf-8?B?Q0Z1dUI3TWRjS2dZRlJaTVYrc0wvR2lRSVFFN0MvQVkweHFIR1dZQTZiMkly?=
 =?utf-8?B?c3pORXhDaHR4dU82T1RaOGVXQ0R3WCtjSDZGZU9BV0U5eEQwdlVHVGduVlcr?=
 =?utf-8?B?c3A3ZzQ5ajJUTXZCNnhsZTlKNEdyUytZVXMyV2JvWWdRajFjb2pvUFZDWVps?=
 =?utf-8?B?YkZuTXZPM3hHM0hIRUdWVzhidjNBcTZiMzhJandwZUlrS0h3ZG5OQT09?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: +X+2e1SgEwEIfU6gUpGcyxwDvZ4qigSYEQtsNAvLbDjg2gV/LpEt26idESwSKcMObO9+uzECvbZd2zhCmGcs7MqHX93TYLeg2Illy+7iOiUYsXWpz/8IhWT1SMHf3yVQ76dkELorU0ge6Mo8//O6lZb3AO76hxDEhkUDAJRwGB+lt7AtwDdD7wYh7Obzp3/1WXjytSW/ohiSKdeTzGyVRrgcaMoi+tu0jjWsaY5su/njlXIyOQu7glgVQdvs9aUMNVGrmwX4PEAuqSUXyniQm3oFLb5enDF4AN9PSpSXg5ppMiXu8BVYRD9cgtJLoCndG29dIyY6OfECtnjQc6nqPRjcmAkeJA87BDsqqfGQwrmdu3x8i0P0wzweEk9LFGmUvPc8nOhugtTLxW7kA2dScKeKUShdG2nRVmtBasDFe2JDqgMuo/obrTs9UwQKfuvfhoPGYeRylBr49dN1dxNeDcIiZezsw/Evsr2VH1PIlhs3Djk0UiVcuKzJe6m2ChCZtH5z4RILq8YPZZ7D6Ke0YAyoNTl8JaldnnqV/+kdVpUhSDw0HtC9PBkbgxAbS19cAIzI+FHqevV/EOA6/WSeqv+N3LnAcv9e8q3JUPxVjXE=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9b9a3d07-b7c0-4d8f-48e2-08de41426cfa
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2025 10:11:08.6592 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5GtyG1+W36Fvh5ssJ099TkpSNJCQGvq0Tzp5S2aROb1SXVQzq9H544wnWUT80wi/1SNXc65zaZpOLbqTzgnePQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR10MB7335
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-12-21_05,2025-12-19_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 mlxlogscore=999
 spamscore=0 malwarescore=0 mlxscore=0 bulkscore=0 adultscore=0
 suspectscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2512120000 definitions=main-2512220092
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMjIyMDA5MiBTYWx0ZWRfX4Vl1WbmTVMmT
 B2kGNTM+83gU6++CasBdFmTQpCUdLreyWCiCmFS50rktIJ0mugieJMS5b22APUh+TFE5LlKKtCj
 oeE4b3AsnQL6nPRyYNTARsl9Y/JLHX2+g0xKGpVnoJPKlMkRPCBLzLIs5GxEyx4gQQPsKXX7iaL
 5wbFxsvMeIAh5xcwJ61QaRHwOQo5NqIg39r5tSE66Qeip1FxflNemhvHQ/3QD0n52mYDFxtRxC6
 3yIMZsQWaCURyW7qEh04F9cxY2BMzvwURmOq9x3p8wANuIiIrpIRjwVwKctIHBh2Dv+8NKzDfLY
 k/lgNrqTN4wqbCRNFBsq1TMBodvLAQ1cE4XKkOTf36KghUuqv15JkeSco4nfdKFLo6MeaT1BmO2
 pNLABaErwIYC7V6fEa14nxXFyL5FryDsbXXf4hFRH65Q87GKjy3j66hyBPrES46QPdjx3NM5AB0
 7uyJYQVnDamLfoNtuy+z9JkqPkn/wrogpZ5XgDVI=
X-Authority-Analysis: v=2.4 cv=NZPrFmD4 c=1 sm=1 tr=0 ts=69491945 b=1 cx=c_pps
 a=zPCbziy225d3KhSqZt3L1A==:117
 a=zPCbziy225d3KhSqZt3L1A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=wP3pNCr1ah4A:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=mDV3o1hIAAAA:8 a=xl5rswgBAAAA:8 a=yPCof4ZbAAAA:8 a=FpVgUqH_az9tVo9eSmIA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=n0lV8vIF7IX4T_6tqHXv:22 cc=ntf
 awl=host:12109
X-Proofpoint-GUID: 90bq2Hi3WO6zF0t8Ush-34SgAKcTrkMJ
X-Proofpoint-ORIG-GUID: 90bq2Hi3WO6zF0t8Ush-34SgAKcTrkMJ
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>, GNUtoo@cyberdimension.org,
 alec.r.brown@oracle.com, dev@ingobressler.net, development@efficientek.com,
 john@lane.uk.net, ps@pks.im, ross.philipson@oracle.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RnJvbTogSW5nbyBCcmXDn2xlciA8ZGV2QGluZ29icmVzc2xlci5uZXQ+CgouLi4gZmlsZSB0eXBl
cyB3aGVuIFVFRkkgU2VjdXJlIEJvb3QgaXMgZW5hYmxlZC4gT3RoZXJ3aXNlIGl0IGlzIG5vdApw
b3NzaWJsZSB0byBsb2FkIGNyeXB0b2Rpc2sgZW5jcnlwdGlvbiBrZXkgb3IgZGV0YWNoZWQgaGVh
ZGVyLgoKRml4ZXM6IGh0dHBzOi8vc2F2YW5uYWguZ251Lm9yZy9idWdzLz82NTg4OQoKU2lnbmVk
LW9mZi1ieTogSW5nbyBCcmXDn2xlciA8ZGV2QGluZ29icmVzc2xlci5uZXQ+ClNpZ25lZC1vZmYt
Ynk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+Ci0tLQogZ3J1Yi1jb3Jl
L2tlcm4vZWZpL3NiLmMgfCAyICsrCiAxIGZpbGUgY2hhbmdlZCwgMiBpbnNlcnRpb25zKCspCgpk
aWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2tlcm4vZWZpL3NiLmMgYi9ncnViLWNvcmUva2Vybi9lZmkv
c2IuYwppbmRleCA0NDA5ZTAzYzUuLmIyYmYzOGE1NCAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2tl
cm4vZWZpL3NiLmMKKysrIGIvZ3J1Yi1jb3JlL2tlcm4vZWZpL3NiLmMKQEAgLTE1Miw2ICsxNTIs
OCBAQCBzaGltX2xvY2tfdmVyaWZpZXJfaW5pdCAoZ3J1Yl9maWxlX3QgaW8gX19hdHRyaWJ1dGVf
XyAoKHVudXNlZCkpLAogICAgIGNhc2UgR1JVQl9GSUxFX1RZUEVfVEVTVExPQUQ6CiAgICAgY2Fz
ZSBHUlVCX0ZJTEVfVFlQRV9HRVRfU0laRToKICAgICBjYXNlIEdSVUJfRklMRV9UWVBFX1pGU19F
TkNSWVBUSU9OX0tFWToKKyAgICBjYXNlIEdSVUJfRklMRV9UWVBFX0NSWVBUT0RJU0tfRU5DUllQ
VElPTl9LRVk6CisgICAgY2FzZSBHUlVCX0ZJTEVfVFlQRV9DUllQVE9ESVNLX0RFVEFDSEVEX0hF
QURFUjoKICAgICBjYXNlIEdSVUJfRklMRV9UWVBFX0NBVDoKICAgICBjYXNlIEdSVUJfRklMRV9U
WVBFX0hFWENBVDoKICAgICBjYXNlIEdSVUJfRklMRV9UWVBFX0NNUDoKLS0gCjIuMTEuMAoKCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwg
bWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFp
bG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
