Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 62ADDCCD183
	for <grub-devel@archiver.kernel.org>; Thu, 16 Oct 2025 10:40:19 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v9LON-00017a-Ij; Thu, 16 Oct 2025 06:39:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1v9LOK-000178-4w
 for grub-devel@gnu.org; Thu, 16 Oct 2025 06:39:28 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1v9LOE-0002cE-OQ
 for grub-devel@gnu.org; Thu, 16 Oct 2025 06:39:27 -0400
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 59G9NgBr005476;
 Thu, 16 Oct 2025 10:39:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 corp-2025-04-25; bh=/KCt+ITpK1Xf+8MViy12Rqr0rPjjCh213h+SJAcgjvI=; b=
 nGJ+dO/BGaoQyoysJynipQpHT+NkIeYtPlh8YrnHTFpY/CIJ30k3MNjFSBmD44OV
 MfHD5aD44Jo18zjbMlHU9NMa21WmCNMnMSqmReKpkmifGAbjAn0veNsnhJY9f51K
 WDVPFtm2lQud77Jw7XCa9lLWryyRjvaNQud+MWQrtmo6fUfnsMn0qv4jGCEhKjfR
 8bhkMGzHGyuOilcpVuWdBXIIEvzxLdnJ66zsc5UlHPA4SXsAtYcpkkaVlnZ61O6J
 70LjZek/2KTwsXm0W7xciIvAZryiiu5/J+eLpyVr8PNLq0Nac7dukGeOSXIdOngH
 tEHHPSm1h+La36qvd67TFg==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 49qeut0hbq-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 16 Oct 2025 10:39:07 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 59G9QA4i025652; Thu, 16 Oct 2025 10:39:07 GMT
Received: from ch1pr05cu001.outbound.protection.outlook.com
 (mail-northcentralusazon11010042.outbound.protection.outlook.com
 [52.101.193.42])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 49qdpb9n57-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 16 Oct 2025 10:39:07 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RmQd7qokJ+W+5fh0qWD2nVtxSYsV+6ic3Cgk4mSdxt4vudWLEl+ljvqAq9ecv/bc4iYjmRLiq3Hv5t+5JKFH1Ugyv9Lu8vi3wqmDxrrCCIutWUgUMeslOPgyvsU5diqqUwfwv2i3BiBOHw/eN9Og+Uip7SBbhjcXssH5zFt382KOrS//JWZRRGwsFlj+7fNOzKt53a8GosAhSyL156FlcIveMxFo2HZEtwrhMN3RbH//ojE4T34a0znvLWxQa0lPeHQzjvHQp7b8IUZG3GtEELK9KEuVKE6ScagEuCZ7EqCqelyPwpveq7CIIIOZ7pZQ2MEdNUK8nQLVtU/4CtCmFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/KCt+ITpK1Xf+8MViy12Rqr0rPjjCh213h+SJAcgjvI=;
 b=VJSGcNW53Tnt5NVyNOdkozdOm+VSZhIfIP7JvQ7uG9ht+cUe+t9cAzBL9KXVnssB22whd7AOf6I9yzwWa4uZ/uvNCqFeFTZhB46c0JcEKiqPtZMqtvDrdlU8Gr1lrHrtc5HQ7dBfJPaastscVjlPniLj5FJX5tDsNS5Ni0IEn0J5wBDOYw22eMWcq1BdbVeARSgpAzcUTJqQJHkHYwv/n5Q6BqisZNe2pZUfjKxxTL7X7G/LGU7SSK4cYqZlyYKRjjnTm0zUCyCPDq4xEfquFaL/5Ofnqarx6OzJI/r1c5PpKI1BUpexVfBi0GUb7fGgruwM7qXashz3KBze27TUsg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/KCt+ITpK1Xf+8MViy12Rqr0rPjjCh213h+SJAcgjvI=;
 b=F0GFp2H2j64EmjiPmHgp0AlAd8AIHCgaa8gl8NrLtH19ADQ2nAcX2i8oMKntj96DfJn/rr2k9C90ua0zxlx8/CzoYdw6FY4rr7FKKCW8z1IFAjGaBwzMeU4P5BnB8y3cOqeGbFVFkydgAcZwfmeNwkDgbng71v7bm0wXx5tNIEI=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by SA2PR10MB4475.namprd10.prod.outlook.com (2603:10b6:806:118::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9228.11; Thu, 16 Oct
 2025 10:39:04 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b%5]) with mapi id 15.20.9228.012; Thu, 16 Oct 2025
 10:39:03 +0000
Date: Thu, 16 Oct 2025 12:38:57 +0200
To: Askar Safin <safinaskar@gmail.com>
Subject: Re: [PATCH v2 0/1] Correct Video Corruption for EFI Plus Bochs/Cirrus
Message-ID: <aPDLQbPaPtR1fCK1@tomti.i.net-space.pl>
References: <20250930022340.146838-1-adhamilt@gmail.com>
 <20251014085926.27196-1-safinaskar@gmail.com>
 <CA+04=DaY8DRLGpDTTgQ3sihCC5YuCHbuoDCSGCeAHqP0ttXNPg@mail.gmail.com>
 <aO+iDXshBP5Mxnkm@tomti.i.net-space.pl>
 <3boqeafidphhrxmbzc7ojp6a4ezwdcoxphjcwpaa2jlhgdpwkz@he4xf627vqik>
 <aO/Qhqoa4lclO7F6@tomti.i.net-space.pl>
 <CAPnZJGB_w9ZUjowHHfiPz-UuLWzyk3LDcNu78UpOkov+ugjkxQ@mail.gmail.com>
Content-Disposition: inline
In-Reply-To: <CAPnZJGB_w9ZUjowHHfiPz-UuLWzyk3LDcNu78UpOkov+ugjkxQ@mail.gmail.com>
X-ClientProxiedBy: BE1P281CA0442.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:81::17) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|SA2PR10MB4475:EE_
X-MS-Office365-Filtering-Correlation-Id: ad11c905-4485-4066-cf03-08de0ca039d1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|366016;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?aFkxdHptVUdIVUk2YkNUQ1N0Q2ZFMXF5T2k5TDhTcXR6R2ljVnBtZEpqdmFT?=
 =?utf-8?B?dTRwbUhKRDBjL0N5eXdHQ254TFFLaFhXSnVwbFBCRnlyUysxcG5tTEFjbHR2?=
 =?utf-8?B?eEpzVGhKbHVzOW42S0JoTG5sZWJDNzFZSGdGN2RuVmdxci9PdmdJQzBGR2VY?=
 =?utf-8?B?R3RKS1hpWnc5Yk45NEVDY25oR3pHWUZ1M0U2eWNEQldVVW9iSXBCQVJnazBa?=
 =?utf-8?B?V0FqSGN4OVBPVEsySEtsRWk5MGkzRiswanJqVUYvTlRCSGVMQm1qaktJbjFC?=
 =?utf-8?B?V1JRNjN4YkZrK2lXZWJINUNicGxGTnRNOU1DaUlUek8vOFVUb2l0c05OMWla?=
 =?utf-8?B?YS8yYTB5UzFQYjBIWGtseVRmNVZjdmNuVWlEVXFhY2FnTTdWOEQwZFhNYVk0?=
 =?utf-8?B?U2hiVDAzWTZPZUpVMjRKQjEzUzgyNjg1SEZzbGJCZGxwUXFHNm5QdWh3MTRG?=
 =?utf-8?B?aWpUZEJ5OEFYZUxCdlJXNW01U0RDK0Z2WGlPKy8vTldPVGJ1NnY4cnFxSFpV?=
 =?utf-8?B?VFhoZWdZaDlwYUozRmplQXZJUE1PZDNiZGdVcHBiTjBubHVSZm9oTTlweloy?=
 =?utf-8?B?ZDU1Y2Q4cHMrT0d1UnZaSU5rS3hLalFRMHdQNzIyUksrM053R2MwZW1scjRl?=
 =?utf-8?B?MXl2eVlEUEw5dllJSXNWQ2Y5NzRzZWgvQURRUk5za0NQeVdHSlQrK1hKbTV1?=
 =?utf-8?B?RXBXRkRhSmJGTVRabFAyYU04cFFTWXJ3L2VQZ2F3YzExRE1LTG5Gd2FOVEtr?=
 =?utf-8?B?SzgrZ0lWZmtUUnRkNnAxaUJieHh4d3pKOWRVL3hpbXdpeC9uTWVRMkUrUkdh?=
 =?utf-8?B?SVcrU3JJRG9ZRjArRVhtN2o0cGwwYiswQjZ4d3RuNExzbHVyRXFCeDJlMXhZ?=
 =?utf-8?B?RE9ES21iMTUvL1JXbWF3WE1GcW5naVJ2cmpTUzYvSGhhWEVNOTJWZXZNckZO?=
 =?utf-8?B?aGxtbDI3cVh3TTUwVjhXY2tQQXFGNnlXTmRORTlTd1VLOWkxTkVjL2YyVnND?=
 =?utf-8?B?YzJ5TFl4aEV6blkrcmxGbU84aEtETGFjQW00MzkremlIc05tZ0lYSUJwSHB5?=
 =?utf-8?B?M2Z5NllSMHdtUVFMa0F5MWd1VUdTNno2Z0psVHFHbUljcm5mUUswSmE3bVVV?=
 =?utf-8?B?UDEzVlR3eFQyUm0xQzFnKzc0a2o4NVZIZFgvUW5rNDVjU1hVVHkzK0JwSkM2?=
 =?utf-8?B?amNrQytiY3ZFME9zOU51Snl5clpzcTBMdnJYbW5qUzI1ZFAvOGtKaytXMDVl?=
 =?utf-8?B?VTZTaittWWN4SVdHaVJFSnRJdG5lQ0E3WUl3R3NwTWkwT2VIUG5SNnpIZ2JG?=
 =?utf-8?B?UE81SDhTUXc5SUx0aEpOSFhtNHdselppalk1U3RQdHZIaFlZYk9BQ1NteXRW?=
 =?utf-8?B?YjF6dWhna0RUNHFWRUd6V3hXeXBaejlIUEpZMUJ0allUS1lPK2NSb0E2VmVC?=
 =?utf-8?B?T1hEVktqRlVTY21jbEVCSDd1c0crNE1RUDVwVTMzdy9LZ0Y4SnJpUFdoQXA4?=
 =?utf-8?B?ZDA5M0hsR2RGamlkbWtuNStubDFDWXRFRDhhekV1ZnJFcGdLWXQ2WkEvcXM1?=
 =?utf-8?B?WWt4dzNCYUs1UkQ2eDlSbnZIdVhucnh5QU4rRFN1UDc4Qm1Cc01HUHluek02?=
 =?utf-8?B?RVVHNFllQzRlV2hVaDIxT3FiZWwzbUlQV3RSZk9lN0JuTk5xei82djlRUDRH?=
 =?utf-8?B?MDUvYzRsOEFKRDZWL1ZKNS9wdm9uakNnQW1IaTJqODhhNGFONFdQR21KUGFv?=
 =?utf-8?B?QTVTM3VxS2JqeXdXbERMa3YrWWJ0OTQ1N0ZKdk9wcFd2Vk9LckJPQ1VYcmli?=
 =?utf-8?B?Y3pWS21NWDdidXhKaWtPdkdlTGJRc0hEbVMzR2N0ZURuU25yLytrS0Q5R2VY?=
 =?utf-8?B?dUdneEhrb29xNzYvbVN5eEZhSlFSN0MzM25lUzhMY3U4cUZnZWJIaFJLaXVB?=
 =?utf-8?Q?KQ2IdLWRw4Bl2saMp4+9fo3PYjafm8O4?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RGpoM3U3RjhqeHZUNmY5TWJsbmFpM0g4SmtLTGhhVnFiMUtmdEpGdkxibnJD?=
 =?utf-8?B?V0l0d1BVQWNlcE1Hd25rb3hkeXpmc0lJV211amxtU3F6ZUVTbnNobUxoeCt0?=
 =?utf-8?B?d24xVEkwMWJKQ2l4OE1EUEZuRll5d3RleUs3c0hud21Jdi9ZMXYxVi9IZ0tz?=
 =?utf-8?B?RHBRVDF3K3dhd05IR2svcDVIUFhDT1N1Q3R3VUdLdVVFbGtiZS9VMmdXNjQ2?=
 =?utf-8?B?cDcycjIvcWVlRm1BcDJhU2RnS2JEOWRpcE9ueU5yclRvbzlDK05veEZWVjgx?=
 =?utf-8?B?cG5yYTdvKzlrcUh5QkpmYUpJbEsyNnBQSjh6c2FZOEw0OW5xU2NlcjF6MEV0?=
 =?utf-8?B?ZUNVQ3JKWXBXWk1JeUhBSDEzTHdNbWZPb2tXRmsxcjk5SXhiaXhKTE1xemNQ?=
 =?utf-8?B?N2M5Nmt0MjVXaENEZlpZd2RheG80R0pOY3Q1ZVBOUEI0amQ0Tko2V1dkUEZN?=
 =?utf-8?B?b2FHVVh5QUNsb3V0Z0pnWEtBUnp0MlIyUmxDRU5qNlYxcWVsVGZkOXpoMmRH?=
 =?utf-8?B?RForMGZmZVViVG9Zbkg1azZZTlRQZWh3TTRIamliajV1QmpvK1FCM2xjdlRR?=
 =?utf-8?B?Z1U3NWZDZ2ZQZ0hFY1pLVUNQRW9USjJmdEF6ZURsdUJlVDAzNVM4dmJiZkZO?=
 =?utf-8?B?V04rVmdQd0lDV3FSNzRxQTc2UndqWmhQWFN2Vmllc0gyV0ROdnJRNnZWR016?=
 =?utf-8?B?U1FGbC9QWU1JYUxqa2VzcnVvZW1uMFFxemFuSFc3emdFUXRlTmhzaVpKVk1N?=
 =?utf-8?B?OVZXOHlZRWsxdlhjeStmZzROWk9XSmR6ek1tRDlzT3lCQjk0T2xablFYdEVl?=
 =?utf-8?B?RmNyVVVyd1FwaWJvMmkwMU9CdE1UdlBZZ2FGRUREMWdNS3FOK1VLaC9jVnBS?=
 =?utf-8?B?dUh0WWw0T0tTRmZHM1VrNjMrQUg0K0JqVnV6VlZNbXVMekdKTWh1M1ptZ3B5?=
 =?utf-8?B?SkpkQWVuN1RQUFNmMmdNYzZ2WFBGU2tQZFViU1NlZEpuTk5PdTRqbzBBcUlK?=
 =?utf-8?B?OW5KdExwS3NRNXY2djV1Y09LVVBoTE1OS21TWTRZWUdoTk85cXVWWlA2ZUlT?=
 =?utf-8?B?VGpUbUhxby9qcWs4NjBGRGFCa1FzYjM3TGZvZWQyNWphU3phaGF1aHlCdFNY?=
 =?utf-8?B?YUVqRWJzUUduZm5GQjlZdmNJMERRNWZqSFVidmMycXBsZWY2cFBDYzZCYXI1?=
 =?utf-8?B?T0V5OEl0enNQd3UzZFdvL213RGdoaW1vZ21sVUJYVkZrOVFkdWVwT1A5NWJz?=
 =?utf-8?B?MDlMaUNuREh2OVJQL1ZUSjMzMEgyQ3g0UXBWTm1YZHp6cTZ1R0xObFlvcWZW?=
 =?utf-8?B?T2xCRDJyNzh4ZnBGaVF2UTRYTVJSVTFsVDBEaVhzVTRJSlNjQzdzNkJGNTUz?=
 =?utf-8?B?MHBwRS8zQytiZm1PTk9WZk85UDkwcnhMZUJVc0I1ZVJuUm9HaU9OZXB0c3BH?=
 =?utf-8?B?YlVGdVJDdk1leU5GUFl5Y1IvVkZaR0t0ckFxNjlwSVM1YS8vMjcyZnV4WG9P?=
 =?utf-8?B?aHBFM3p6VGUrcVUrMVRDODIvSEgyK0dXSXkrWVQxbUkwbnFZeFltdkFGWHc0?=
 =?utf-8?B?WlV3MTh3U0VMNUR6Q0x4d1RxQzZyQUViMy9tRStGRUNVRVFwMU9obEtob1lW?=
 =?utf-8?B?Nncva0ZJeVJ3czZ0YmloTVN2TmEzcmw4RWc0UDZPcjlrZjRZak5LK1dRSFZp?=
 =?utf-8?B?SjZ2N3c3QitCMFU3S1QxcTArc1VDbjJ3eUpPV2k4YXhERmZwQnJiR2ZrRUJm?=
 =?utf-8?B?Z2I1NlJ0OW9MVktyYkdzWVIvdVZGRTdmbXprWmtyQzVVd0VIWkJzbVBKdE0r?=
 =?utf-8?B?Qndpemppd1ZTQmIrMUtpUUhCWE1yOXhhQ2ZibkNBZk1HRlk4Y2ZvSWROZHQ3?=
 =?utf-8?B?NU9kRXVnYU1mUy9ucEpvQ0ZOcWIrVVJUUnNHUWc1dFk1S0VFZHdHdjRjWWJq?=
 =?utf-8?B?eWlQRkhocHVraFAyUCtRekNsblNnc3JmTnhiY1ZWTUh4cFJ5bW8vREo5emxY?=
 =?utf-8?B?cUZaSHU5UnNIVmFFc1hEVlgvU29aL2RDNEpYWFlYcnNEWW9CS1V4Z0VCOFdy?=
 =?utf-8?B?dHJOTVZBT3p4V1FQTldFSE1EdlBvWXpJWEgyY1ZmQytnT0JHTlhod0R3aGZ0?=
 =?utf-8?Q?dNYAHdb7Ui18SQ7Ktu8DW4OOA?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: 5trN8w81h99W+rwNsoJYxfWtv3wrNgLVFdYwjSi87LLBV3T+x4y9cBLZuI6/j85VccGSSR8fceV+FwIra45Xt5179qvzrW5ccWk/ctSMl/O2l0TBSoFEbGZYyFdi6zfp2kyKj5cifQLsZ7vqb362Og0R5QI5IQD436eGS6EIM8KMXiu1tT+4NEbWnMZ1d9o/8HllAINvzUrzqy2xueJx8J+yb7Ch9Y1TdW1O4DMfl1TqZTbzm/pt2PucpejdeW2EuqhMd32GE39KlEK8FohoNiEBBE0C5zTihixxuwRf7clbVgy4ug/NnouPCvMnTBJEW/eudAcCzxrizimve674f74zukMRsb30DEK4T2yQuT3MuuTQZsm/+OMip+COKyi4R2PDYFEaAgMRUvgtFOpeB7QSptiuOOO3wi36GLlNUW2rrcnQiWXuub5R8SOzGkbMlAea/LRNbdreaWUoh3c4n2g/bbE0wpLApji3Ig82QTNAsWN2mSu8BCuTrUpujJG1HBsIn4kRICrorApg9f8HZueJlWkcnOdKwhPeHfWtxsmuKRS6vxstUvlINX1JxVWZXjrE/A6bL+FRCbzLo9iXeO4bAptcTx48KoZBYpf5MTw=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ad11c905-4485-4066-cf03-08de0ca039d1
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Oct 2025 10:39:03.9205 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TiMG3u+o0ZsYrCFx4S+gXzSzI4tjvqxCsiZUmrHgAvE44jjfsPQIpP8KS61vYeo6FERMxE+YhhVPKGRRTZ1MAg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR10MB4475
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-10-16_01,2025-10-13_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 adultscore=0
 phishscore=0 mlxlogscore=999 spamscore=0 bulkscore=0 malwarescore=0
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2510020000 definitions=main-2510160080
X-Proofpoint-ORIG-GUID: 2zZA-dTsctyXTpskxCvAtsywYPSoPzsl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMDExMDAxNCBTYWx0ZWRfX0RZh8pBANlDx
 GTmEnNvjxk5Nso3HRf+/pJt3TcjjeZjF0odGMWfG2A2yEigslj1+QyPqPOp28dYuHtVEf8SaPjl
 q7Ujhk1IoLqvpgv4iPZHt75X7hGco2G7FhXXLQP7LkrWYOGlS3co/ZFMUaBW7Ht/9SGeQ81B4hT
 4H9VVPXjFnWtUwRpS8wwcwAm+fnqnWoKqZvSb3+KxKKJaHPz6KlZS1AujDf21qN0U7nTsbIOGYb
 75TIrrvQavvq+2RGFEgHE7jNzm32sR6goU/5Sia2lhZFKBtqw7Duqu6GWtpaZiu/0dei581jVHd
 4Dzm8ZrPuS8dexy/7oaRqt9fxfuvXGS0n+b+MtmxYFVsRLMeA6AeMeGBm0UTwoNfSZHG2iey+Su
 7h+THTOT5lDDhEQlGU1mItyCjO0M9JIHNBDzRlRpWsdVsc4EiAY=
X-Authority-Analysis: v=2.4 cv=E7TAZKdl c=1 sm=1 tr=0 ts=68f0cb4b b=1 cx=c_pps
 a=e1sVV491RgrpLwSTMOnk8w==:117
 a=e1sVV491RgrpLwSTMOnk8w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=x6icFKpwvdMA:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=xNf9USuDAAAA:8 a=yPCof4ZbAAAA:8 a=hG0TNZbuOJsr1EgutRwA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 cc=ntf awl=host:13624
X-Proofpoint-GUID: 2zZA-dTsctyXTpskxCvAtsywYPSoPzsl
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>, Gerd Hoffmann <kraxel@redhat.com>,
 The development of GNU GRUB <grub-devel@gnu.org>,
 Andrew Hamilton <adhamilt@gmail.com>, benh@debian.org, bluca@debian.org,
 kibi@debian.org, safinaskar@zohomail.com, phcoder@gmail.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVGh1LCBPY3QgMTYsIDIwMjUgYXQgMTA6MDc6MzZBTSArMDMwMCwgQXNrYXIgU2FmaW4gd3Jv
dGU6Cj4gRml4aW5nIHRoaXMgcHJvYmxlbSBpcyBuZWVkZWQgZm9yIERlYmlhbiB0byBlbmFibGUK
PiBDT05GSUdfRFJNX1NJTVBMRURSTSBmb3IgaXRzIGtlcm5lbHMgKHRoaXMgaXMgYWxyZWFkeSBk
b25lIGJ5IG1hbnkKPiBvdGhlciBkaXN0cm9zKS4KPiAoc2VlIHRoaXMgdGhyZWFkOgo+IGh0dHBz
Oi8vc2Fsc2EuZGViaWFuLm9yZy9rZXJuZWwtdGVhbS9saW51eC8tL21lcmdlX3JlcXVlc3RzLzE0
NTMjbm90ZV82MDM2MDAKPiApCj4gU28gSSdtIGFza2luZyB3aWxsIEdSVUIgbWVyZ2UgYXQgbGVh
c3QgYSBwYXJ0aWFsIHNvbHV0aW9uIHRvCj4gdGhpcyBwcm9ibGVtIGluIHJlYXNvbmFibGUgdGlt
ZT8KClByb3Bvc2UgYW4gYWNjZXB0YWJsZSBzb2x1dGlvbiBhbmQgd2Ugd2lsbCB0YWtlIGl0Li4u
Cgo+IE9uIFdlZCwgT2N0IDE1LCAyMDI1IGF0IDc6NDnigK9QTSBEYW5pZWwgS2lwZXIgPGRhbmll
bC5raXBlckBvcmFjbGUuY29tPiB3cm90ZToKPiA+IEFueXdheSwgd2h5IGNhbm5vdCB5b3UgdXNl
IEdSVUJfVklERU9fQkFDS0VORCBjb25maWcgdmFyaWFibGU/Cj4KPiBJIHdhbnQgR1JVQiB0byB3
b3JrIGJ5IGRlZmF1bHQuIDopCj4KPiA+IElmIGl0IGlzIG5vdCBhY2NlcHRhYmxlIHBsZWFzZSBw
cm9wb3NlIGEgc29sdXRpb24gd2l0aG91dCBkaXNhYmxpbmcKPiA+IGRyaXZlcnMgY3VycmVudGx5
IGJ1aWxkIGFuZCBwcm92aWRlZCBieSB0aGUgR1JVQi4gV2UgYXJlIE9LIHdpdGggbm90Cj4KPiBU
aGVuIG1ha2UgImFsbF92aWRlbyIgZGVwZW5kIG9uICJlZmlfKiIgb25seSBvbiBlZmkteDg2XzY0
LgoKSSB0aGluayBpdCBpcyBtdWNoIGVhc2llciBhbmQgc2Vuc2libGUgdG8gdHdlYWsgR1JVQiBz
aGVsbCBzY3JpcHRzIHRvCm1ha2UgaXQgd29yay4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1
Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dy
dWItZGV2ZWwK
