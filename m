Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B9ABFCCF9EB
	for <grub-devel@archiver.kernel.org>; Mon, 27 Oct 2025 21:21:58 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vDUed-0007aL-Jd; Mon, 27 Oct 2025 17:21:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1vDUeY-0007S7-GT
 for grub-devel@gnu.org; Mon, 27 Oct 2025 17:21:23 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1vDUeD-0005XQ-1v
 for grub-devel@gnu.org; Mon, 27 Oct 2025 17:21:22 -0400
Received: from pps.filterd (m0333521.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 59RLA8Ve005805;
 Mon, 27 Oct 2025 21:20:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 corp-2025-04-25; bh=UDdYWrZI/kFmEb/fQWeD+NZy6/R9c4njt7heWb/2mcU=; b=
 FX4zHhNQW4q0uT3QBHCYKdqwsIEhwpv0e67j6IU4YUrfNTYuYPYE8U7SUsIzOITE
 dvu89ZwfvDLD0TpuPH/LFz4wKUR9oyqJODS3PKOmJoV0lXyd3tC5k8g6JAqVm8e1
 X6qYv0qeFKvdr/15fltU5u53ZAztHkbGP61oIiThDxrzUQzAJHTZuuZpe5AJlMQ4
 jDFwWvTQHQ6V2ApEaU5h17zHVh6HhuXiH/tVPuMw/UFJhmYJ8T7eaI/yKS39cml3
 PKlkA6kLiruE1JC9JqGJ3nSxx/12uc2iLbKtL6D4skHNWrlEngb80fLZJQKsGUUK
 XZMo/HGTX5KFA6nBKzAg+w==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4a232ut1k2-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 27 Oct 2025 21:20:51 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 59RKGxIt015008; Mon, 27 Oct 2025 21:20:50 GMT
Received: from sn4pr2101cu001.outbound.protection.outlook.com
 (mail-southcentralusazon11012045.outbound.protection.outlook.com
 [40.93.195.45])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 4a0n07bfnd-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 27 Oct 2025 21:20:50 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CvRpCQoaF5TWjrXVYmezzPm7NSHkvfvXgxhA7jcpBggBYcf4gwK5ILZQt5OuwceX5REyDyAf5sAQxdEjMf0ooRhf5/w7URX8JelKjG8z2Gl2lHsSdJmhXN0Pk46QoJZHPqbg7dE7/aFxUfEcErVbDtw5XOceLNSwpemI6gsBw/whzEF1wMTI762x0h5BABpbUIF4GYeIK80rEYGq7uvrWHhDRC9QlVBlXmGzPNm1DFzdKvg52ZeTvpK5Jsb+I3G6Lut5zm1L8QQzm+s6y3LtWXfJsxgRwjAgrZgV6M2Ajxs9D1oMeCPltgtI7PQ7NagdTTmuQOjRoNSiA4fyy8lUpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UDdYWrZI/kFmEb/fQWeD+NZy6/R9c4njt7heWb/2mcU=;
 b=PkxsyZyC6jKEaCeelgCmdvtCeQrlW169nN4uuV2DcIOXZSMPzqNVtUgN4VldqumQGkoWrodprzm9JGha38tdFvY5W4CWnIYmG/E6J4PaA3Wx0KLp2tLtv7WK5T7JqRPJw4Tm1CejzVJwgmdyT5DNoUNCcmI3Eltp9txbs30UvnkGke+5aam42/TrMj8RA8wQszW4iJI8uuiE1unKZ5u9DzLy98GdBAK6GIe9E+EtFbw18RU1eFHrdyII3BWi2gifxka0iZauyWmysO90HrjQd7qM9PnbO386Ub+PUhmL6NizRxBRgAyGfig8OgW6SAoDbV+64cBJgDJObM6SD7CDVg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UDdYWrZI/kFmEb/fQWeD+NZy6/R9c4njt7heWb/2mcU=;
 b=r3hLogc5yyp2bDFiSBFD7QuLo0Z04VOJPegLpkei/aFaRachs8LSNOu7H6QdFlDkPnCjf7qpYj+alZYOLSdNvxFm274NBAHMBdyZoPGg9bknMS8IAntZS/+YMLZpuBeWFh1PYGu4C8IqUFSqEGj1Ui46NIeZBsqE0LQwwW+5f8o=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by SA1PR10MB6392.namprd10.prod.outlook.com (2603:10b6:806:258::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9253.19; Mon, 27 Oct
 2025 21:20:46 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b%5]) with mapi id 15.20.9253.018; Mon, 27 Oct 2025
 21:20:46 +0000
Date: Mon, 27 Oct 2025 22:20:42 +0100
To: Neal Gompa <ngompa13@gmail.com>
Subject: Re: [PATCH v6 00/12] Add support for external environment block on
 Btrfs
Message-ID: <aP/iKpq9/itZBsdQ@tomti.i.net-space.pl>
References: <20251017090143.326215-1-mchang@suse.com>
 <20251020150432.otxqkg5lppbrd5wp@tomti.i.net-space.pl>
 <CAEg-Je8yGFYWxuX-B2yqb=cAcZXp6hKE_mbY-m1ys1cbqhsd=Q@mail.gmail.com>
Content-Disposition: inline
In-Reply-To: <CAEg-Je8yGFYWxuX-B2yqb=cAcZXp6hKE_mbY-m1ys1cbqhsd=Q@mail.gmail.com>
X-ClientProxiedBy: BE1P281CA0120.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:7b::7) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|SA1PR10MB6392:EE_
X-MS-Office365-Filtering-Correlation-Id: e3bad95e-ddf8-42be-90dd-08de159eb1ae
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?ekk2Y294Vm5wSEVpNFpvc3dBSDRzV2hwM1dsQ0tWRDRBNGF4cFI5V1ZLRFNk?=
 =?utf-8?B?RFZ6UEtyYjR3b1ZwZUZvbkt1RS9xMkMzMGlnYUx3NVJpQzlKMGU5OEE5NHdz?=
 =?utf-8?B?WVgvRGIwQ3kzMXc5cDBEa0cvbzhMVlVSTjV1MGUvK20xWEpVMExOdGF4bTRF?=
 =?utf-8?B?L3dDWUczK2JDWkFYVGJHK1JuSktYMVRENjRFWU9zbFhFbmtQN2hOZDhOL2pr?=
 =?utf-8?B?UzhuUDI2OFNpdWVHMEVvQkdmcThtcC9PdVBkY29kTzRtdFVwZllLdVRsOUVp?=
 =?utf-8?B?Rmd6NTRpNzIyVmVReEI4Mk82ZTFUSlVYYmNOaUw5UFo0ZGF2eHlnZm02cUFF?=
 =?utf-8?B?Zkt5NWwwcGRKUERkbm9QV0ZRNWFyeG9HWDdaWU9pQkorbDlaa1A5Q1lZRm5W?=
 =?utf-8?B?N2FMN1k1TUcrUHR6VFp6eHhEbmFyT0w3cGFQZkM2WlQwVFBGR2RzZ0FEV2V1?=
 =?utf-8?B?NmJiaEY4SWJGbzBWTDljVVlEbUJCNEJaZXoxTFRucmN3T0hEWlNTVERXTkgy?=
 =?utf-8?B?OWRhK1lxVW4xNUxBNmYya1FQVFlkK1VQUEErejhYd1hWSjNNWmFFNERXMUdl?=
 =?utf-8?B?cklTeFc2aEVSY011Ynl3Zk8rMDBNdmwxbVdpY0h5K3IrQjd3NXlhalIwd05n?=
 =?utf-8?B?Y1Y1RU04Uy9RT0x6T1RWRDR4blFzVWtLZXNCUFp6RlJJRC83OEp1MUNZN2xq?=
 =?utf-8?B?R3VMdVI4aXlVOTk3bUd5eTBIdnoxWVpueHhHSmNVNE9ITVI5NFd6ZlNBVmRx?=
 =?utf-8?B?NFo3RU9XUkVCMFVmdkNpaDRYdHJqTUpvODBlMmJETXpiakpBTkpzNzJTazQy?=
 =?utf-8?B?dlpPRXQ5cmxyaVlKaWgvekJiMkpZbXhVbUdNUjh2R1VXaXBVT2ZjZVdUYWFR?=
 =?utf-8?B?SWs5RTNRdmpqYmliMXFuZVZjM2pLdU00REc1b1lOWlhoZW5DNUNuRkZWWDFh?=
 =?utf-8?B?TmQraWxISXRLamJmTDNnN2xvdDEzWnRXTnBubVlVb3hTQjNBRGkyK0NkSk11?=
 =?utf-8?B?T28xTFo4YjQ0WWxtcjdnMFVYUHJCTWd4TmZTdHZDM3grRWM4SzhtT1MvWFJ3?=
 =?utf-8?B?MkhReTBCcGlqcXFubVFYWFlBRGVlMWYydGt6YlltLzd0eTRuOWdxbUs2b0ph?=
 =?utf-8?B?UHMyUlEvaG55blY3SmYwcytZRjBlbzBGcGplbzg0VUpDVTRLZDU4ZFZqdy8x?=
 =?utf-8?B?K3lWUlNVcmJ6cGJ6WWhNMGZ1cVlBSjg1TmhzUjNKUzBqVFRHRWN6Zkg3cXJB?=
 =?utf-8?B?K3hzNDk2dE5kVzdzUGpPTk5ZTDYzK3RhT2c5UVFvYmdkL1A4bGZIU1ZBdzgr?=
 =?utf-8?B?SHVJMjI1RmJHYnR5Mng5dS9FWmI4MG44WEJCY2svcnhRNk9Zbkw0cnN6d0tP?=
 =?utf-8?B?N3RhYU5qT3FpYzZMbjhYTkxJVUNRQVdtdzBBNDV6UWp5QkpKYUFYRUJCZUh0?=
 =?utf-8?B?MFdKK0tzQk1GTTdzUVl5dXFDTVBObVBpSnBXUFRPWTJEc2JGbDFmajdKZFpp?=
 =?utf-8?B?c0hZb3hhVUh0aHppQ0pyWVdBSkdFRGVBNFdGeHRSYndtbkVYVDFydDd0WHY1?=
 =?utf-8?B?akJPd2k2VXExN0NqNmR6S25ueUsyZ1crc3FMSmVzbUdaN1dybjd1NUFkbnRZ?=
 =?utf-8?B?NC94ZWRJakN1UGhUS2lDVjQ5RVh6eXBiYkNyM056dmNPVFZPVlozVkZLOXpv?=
 =?utf-8?B?UkZZL0t4aVV6cEZLSmp0WTNUazZDays2amNiNmc1ckQ5OHNHNzdacDNTTGwy?=
 =?utf-8?B?N1JtdHlLeFR4T0FtMDJFTldzUjNZa3FWMDVrUUdNV0RwdUZQNlFIRDVXcFRH?=
 =?utf-8?B?Y2xVV3I2MHo4R1kxRk16TXBhd3o5SytaUHJaK1VmbzRtNGd0a1ZZVVpPcjNQ?=
 =?utf-8?B?SkZhRlVobHpFVWoxOVd4VzV3emtaczNPRXkwTW9kSWVSQ2RQN3FpeGthbEZ6?=
 =?utf-8?Q?+mygwufUW5LalbRgrfziGINUhrztAR++?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Z0paYzhWU1h6WnhMRE5FMzFOeGJieDFjQ0JkTW1IYW1QMWpxL1h1NlZCNkVL?=
 =?utf-8?B?ZzVsOVFTZ2xxMHM3MHdJbTdRV2ZreGtRYzAwMDNTb2Vwdzk3R0FYaTgrdGhk?=
 =?utf-8?B?Vnc3d3duOStDekN2SFdVaTVoWEMwMjVCZlhMVHZPTWxDQ3hpOWVtbXhGdmY0?=
 =?utf-8?B?ZGNybGZrZDZJTE9iakR5YTBzOHZGeGdMOWJPN3VwdjFwZG8xMzd3ZlptWkRD?=
 =?utf-8?B?MjkvUUk2NDVRVk1nUWdwc1ozQUMzZFg2SWNicExuYkJwZkpubnlHOTBNakFw?=
 =?utf-8?B?c0FQZjkrN1R1bkhqN09vQ0xFVFlFcmVxV3BSaHE4M0UrL3Zzd250V1ZHSnh2?=
 =?utf-8?B?TjJBSGN0QWZDeDMxTWw5UmduNUhCNGdqWktmWmlQRXk3aUhvTDB5V2xIUHhh?=
 =?utf-8?B?NW84VkFMR0IyYVkvNFoxdVNITkluZ2l2Slh3RVdmQWJYRy9SQU9WanNEbzZB?=
 =?utf-8?B?am1DUXVaT2NYb05JbTFGOXFvYzRZbWgvTGlmQlZrNEsrb1g3Ky85Um1LSDda?=
 =?utf-8?B?TzlvZjdabVF4QXdEWCtrQ0QxdGEzeVNpSHUxblVHVHp0ZGJ1dEMvQmRKaXM3?=
 =?utf-8?B?WVdlNmJiUGVld1FwMTcxaVRkUzFDQitiVjlLeU9MaG85cG95Z3FSVVNoWGhC?=
 =?utf-8?B?UEMwaU1YaFhwc0tzSDZORTRYT3NBYnFhRWUzcmEzZE4vU0kzL0dsV0w3T2xF?=
 =?utf-8?B?ZytORkZVVENDeXN4dTNaZnVpRzBsOGZvRTBUcEkybERQM1lRdWw1d0lTR0Z4?=
 =?utf-8?B?MU1MTTlXTS8xZWkrcFVMT2pHc3A4dENwUlZYTlR5TUJpcWQvRDRQTjJhSDlU?=
 =?utf-8?B?WEZ3aGQveVdMOWljYmpNaFhkdytPVmIxU1dZbUZVakZxcy8rMVJDUmZhK1Yv?=
 =?utf-8?B?aGIwcVB4UEpLR0hGamdHQWk0RGthRUh4aWZWRlR0akVQTi9xNGJDek9Da2Qv?=
 =?utf-8?B?QXE4Q1ZCdDJMZzBNZ0ZSc3pWNDFvcHpLcU5ncUxRM2tPVzBmc1FmdHRKV3kv?=
 =?utf-8?B?K0lkaG1pcWJkVGZZbjVuRXd3SkE3bzRZUDZIVmthcWxBNnhYaHNIYmxoY1JP?=
 =?utf-8?B?UGdZK0lCNENsdHBLN0VUZTVOVzJlWkhGcnpXTlplQXFQU3p4ZE1QOTd5MHVv?=
 =?utf-8?B?REo0RUk0UDJxbU9pY3UyV0tQTTlZTDNoMnRET0lQeURLNytUdnlsWjlwQ2h6?=
 =?utf-8?B?eEYzb3E5QUV3alVobHE0b1Q4RVl3d0VuUnpwM3NlVnRpclQ5elNRZ1g3Y3pG?=
 =?utf-8?B?SEpGUFcxN2FRQmZ2SUFqNi9PV2dkNk9lc0xOaFJ3dXlBWkZtSjNBMGt6eHNY?=
 =?utf-8?B?QWhXbzlUazRMT2o4RUtGZ0E1ZlRBZlJ2NHI1eUJINWVXaWx1MjFOWTFCN0tl?=
 =?utf-8?B?MGhSNnliVllYWUY5d0RzMGRqOXRWSmZycGx2T1FaWk9jZ1JZUmJJVC9nVWph?=
 =?utf-8?B?allSU0JzaDdTQ0RoNDVLUUMwZnFiSzl6WmJMeUNCeDNGMkpDQU9oazBSMDFC?=
 =?utf-8?B?bDVaL0JVSjhjSzc0bG10a2NRTDY2akxiRzgvUDJuMUM3ZjRNZXVDNnF3aElI?=
 =?utf-8?B?NmRQTjJRcUY3Skd1cTVjcFc3cUtNZVVCRUwvSXRIZTRJK3JFdWZDRXBvbHo2?=
 =?utf-8?B?dXRkOGsvbzVsazhOUGZGcGJ5eU1mNHZ4Y1VJYWJzN1IzWFdRaU84aXBDam5J?=
 =?utf-8?B?ZGQ4WTFaRUx2L1phaW5jeXdpdnFkWkxkREJRUEdlUEYzY0E1UEpzTWJLL2Zo?=
 =?utf-8?B?ekNMVzF3LzlhY1BNRHpkWTJBMC96VFBWK1ZLci9yZEJORWRCK3daeTFHQThB?=
 =?utf-8?B?MHRqTDdOV2w0d1JnSjFFd3BwU3k4VkM4emtiODB0WThkRmdYUlE0M00rY2pR?=
 =?utf-8?B?TVZPcXBkd2s2NWRJV2I2b2VBV2ZXZnU0eDJPZFJHdUhMWi9Da0dYdEJaa1J0?=
 =?utf-8?B?RFlseDNtaElPU2V1V0Y2LzNja0ZTMlZzNHhRTjQrcWRWTUhORmZrVUhOaS9k?=
 =?utf-8?B?RHFEc1FEN25xWURTVnVkOUdRc0NVRVpJc25ZaHp4Qnk3blVpMVZ2V3JjWjhm?=
 =?utf-8?B?cWRickpPVlVmTCtYZVRhcEdVWUk0ak9Ud3NNVkhFSnpjUUVGK0p2bGhyU0lj?=
 =?utf-8?Q?Hfw/ZGIfsgD77gTzdIso6KkMo?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: uPf+ZlSWcjFYezB0OqoEehlWAIzhRbOJw6CdLelvd55VrBlPjUOUIAm2ZeVoPBa5waPm5MAyE2IJmiVuHkoLrwrjhUuVtR5P/a5Jj8aZ5ek5xziO3t76uF2DguayLKSgYtk+K8DFhuIlQKv6P2/p4mCxQPb+MNBOd2oscJs5sjFj6Eae/fPi4mLGW8bhiJenjQLqquriILyXSUeFBrshqb9hbioNSSyfWVwhuxy+D6MVu5+BKv5qdLBVRvMxq5X9v8QxxfQJiptWJVPXqrODf59d7LLqOZ4XedK0Kv2qma3DDWiWhiZoBpy+nxlkRtPD8bXK5ZckN304xS3zf2hTLOJw3+lht8qim9tU/YKn8lcMtKy1LyeLRuejEmLlvrSx36VHwJO2cNR8mCXehJVV/sPUG+AhqxqDCgxMPkiR/LVqTMlLKHPWNfeaev6OD0B0G7BqDDuRDVkw185SdqU03Olzqjya4y3ozrTFhIJWBoxUaKwmoMX2cRGs+HzYnIUwOma31oQyYXqdVgrzPvTnmO4J5TfnGtNvswrHb4vkZWS1dJMWMUauYQZxga0EeeuvohYZasGhQv2uk92w+r3SvQ5JwDK3g7VW0lLp/Ks8E2c=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e3bad95e-ddf8-42be-90dd-08de159eb1ae
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 27 Oct 2025 21:20:46.6043 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: M+faoaWYReenBsXsPP4stD6zbqfJGycxQfex7V2LAw8NOti+nkW2mE5cwVKk+spZQeYlEOyvtXFAPQZ6M49zGg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR10MB6392
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-10-27_08,2025-10-22_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 spamscore=0 adultscore=0
 phishscore=0 bulkscore=0 mlxscore=0 mlxlogscore=999 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2510020000
 definitions=main-2510270197
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMDI3MDA1MiBTYWx0ZWRfX72e7wBCnvt4J
 qktyk93Km2KkVhU7Wb76gIkF+jgc93ygD8ZYMD/f/jvzCXLwHzFyPaCt20lze2B3BWZLC4owpXJ
 w/5uUz1mSsq1xCJNjzEZPutg6OUK0P11DDqHleB9adfi2DnKqBD3qwXH9oeukmHpFlHHZAHP0Vt
 1sWx4p2gDjG3HYAcqjZO4domAV+wOE8rOLW0GM6X2D/lwvbMY2R5qt/6yGp88Xk5Vqxu2/5A8ly
 PN0U+4Kn0rIn9CsJBojnE6jzQqMdNt5KQbWTULNaNvVAap29r12gei99ZqIfGX/h7ulsX/BXVhT
 3kS+cBCIMO9n5eeXNQQZxsdNK43IdMyqRWW0Hz6x1arNrW9bFQB01NMiS4sJoxvaDsOqC7as7tX
 NlhpCO3ZoITk+prjLdJ+09HOUeY3rwinPq2/rbt54eIrjbpL0I8=
X-Proofpoint-GUID: JWxTmmEKJI6pQS4rxMlEttFNMg0aJRya
X-Proofpoint-ORIG-GUID: JWxTmmEKJI6pQS4rxMlEttFNMg0aJRya
X-Authority-Analysis: v=2.4 cv=abVsXBot c=1 sm=1 tr=0 ts=68ffe234 b=1 cx=c_pps
 a=e1sVV491RgrpLwSTMOnk8w==:117
 a=e1sVV491RgrpLwSTMOnk8w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=x6icFKpwvdMA:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=yPCof4ZbAAAA:8 a=VTq2IdwIyDkzAIX5a6YA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 cc=ntf awl=host:13657
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -25
X-Spam_score: -2.6
X-Spam_bar: --
X-Spam_report: (-2.6 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001,
 RCVD_IN_MSPIKE_WL=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_PASS=-0.001,
 T_SPF_HELO_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>, Michael Chang <mchang@suse.com>,
 grub-devel@gnu.org, Marta Lewandowska <mlewando@redhat.com>,
 Daniel Kiper <dkiper@net-space.pl>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gTW9uLCBPY3QgMjcsIDIwMjUgYXQgMDQ6NTU6NDFQTSAtMDQwMCwgTmVhbCBHb21wYSB3cm90
ZToKPiBPbiBNb24sIE9jdCAyMCwgMjAyNSBhdCAxMTowNOKAr0FNIERhbmllbCBLaXBlciA8ZGtp
cGVyQG5ldC1zcGFjZS5wbD4gd3JvdGU6Cj4gPiBPbiBGcmksIE9jdCAxNywgMjAyNSBhdCAwNTow
MTozMVBNICswODAwLCBNaWNoYWVsIENoYW5nIHZpYSBHcnViLWRldmVsIHdyb3RlOgo+ID4gPiBU
aGlzIHBhdGNoIHNlcmllcyBhZGRzIHN1cHBvcnQgZm9yIHN0b3JpbmcgdGhlIEdSVUIgZW52aXJv
bm1lbnQgYmxvY2sgaW4KPiA+ID4gYSByZXNlcnZlZCBhcmVhIG9mIHRoZSBCdHJmcyBoZWFkZXIu
IE9uIGNvcHkgb24gd3JpdGUgZmlsZXN5c3RlbXMgc3VjaAo+ID4gPiBhcyBCdHJmcywgdGhlIG5v
cm1hbCBmaWxlIGJhc2VkIGVudmJsayBjYW5ub3QgYmUgdXBkYXRlZCBzYWZlbHkgYXQKPiA+ID4g
cnVudGltZSBiZWNhdXNlIGJsb2NrIGFkZHJlc3NlcyBhcmUgbm90IHN0YWJsZS4gVGhlIHJlc2Vy
dmVkIGFyZWEKPiA+ID4gcHJvdmlkZXMgYSBmaXhlZCBsb2NhdGlvbiB0aGF0IEdSVUIgY2FuIHdy
aXRlIGRpcmVjdGx5LCBhbGxvd2luZwo+ID4gPiBjb21tYW5kcyBzdWNoIGFzIGdydWItcmVib290
IGFuZCBzYXZlZGVmYXVsdCB0byB3b3JrIG9uIEJ0cmZzIHZvbHVtZXMuCj4gPiA+Cj4gPiA+IFRo
ZSBzZXJpZXMgcHJvY2VlZHMgaW4gc21hbGwgY2h1bmtzIHRvIGtlZXAgZWFjaCBjaGFuZ2UgYnVp
bGRhYmxlIGFuZAo+ID4gPiBlYXNpZXIgdG8gcmV2aWV3LiBUaGUgZmlyc3QgcGF0Y2hlcyBhZGQg
bmV3IGRhdGEgc3RydWN0dXJlcyBhbmQgaGVscGVycwo+ID4gPiBmb3IgY3JlYXRpbmcsIG9wZW5p
bmcsIGFuZCB3cml0aW5nIGFuIGVudmlyb25tZW50IGJsb2NrIGluIHRoZSByZXNlcnZlZAo+ID4g
PiBhcmVhLiBMYXRlciBwYXRjaGVzIHVwZGF0ZSBzZXRfdmFyaWFibGVzLCB1bnNldF92YXJpYWJs
ZXMsIGFuZAo+ID4gPiBsaXN0X3ZhcmlhYmxlcyBzbyB0aGV5IGNhbiB1c2UgdGhlIGV4dGVybmFs
IGJsb2NrIHdoZW4gaXQgaXMgcHJlc2VudC4gQW4KPiA+ID4gZW50cnkgaXMgYWRkZWQgdG8gdGhl
IEJ0cmZzIGhlYWRlciB0byByZXNlcnZlIHNwYWNlIGF0IDI1NiBLaUIgZm9yIHRoZQo+ID4gPiBl
bnZpcm9ubWVudCBibG9jay4gRmluYWxseSwgZ3J1Yi5jZmcgaXMgbW9kaWZpZWQgc28gdGhhdCBs
b2FkX2VudiBhbmQKPiA+ID4gc2F2ZV9lbnYgdXNlIHRoZSBleHRlcm5hbCBibG9jayBhdXRvbWF0
aWNhbGx5IHdoZW4gZW52X2Jsb2NrIGlzIGRlZmluZWQuCj4gPiA+Cj4gPiA+IFRoZSBmaXJzdCB0
d28gcGF0Y2hlcyBhcmUgbmV3IGluIHRoaXMgc2VyaWVzIGFzIGZlZWRiYWNrIGZyb20gdGhlIHJl
dmlldwo+ID4gPiB0byB1c2UgYSBwb3J0YWJsZSBzdHJpbmcgc3BlY2lmaWVyIGZvciBzaXplX3Qu
IFVuZm9ydHVuYXRlbHkgdGhlIHoKPiA+ID4gbGVuZ3RoIG1vZGlmaWVyIGlzIG1pc3NpbmcgaW4g
R1JVQiBwcmludGYgcm91dGluZSdzIGZvcm1hdCBzcGVjaWZpZXIuCj4gPiA+IFRoZSBuZXcgcGF0
Y2hlcyBhZGQgc3VwcG9ydCBhbmQgdGVzdCBjYXNlIGZvciB0aGF0LiBJbiB0aGVvcnkgdGhleSBj
YW4KPiA+ID4gYmUgcmV2aWV3ZWQgc2VwYXJhdGVseS4KPiA+ID4KPiA+ID4gQW5kIGFsc28geWV0
IGFub3RoZXIgbmV3IHBhdGNoICJidHJmczogdXBkYXRlIGRvYyBsaW5rIGZvciBib290bG9hZGVy
Cj4gPiA+IHN1cHBvcnQiIGFkZGVkIGF0IHRoZSBlbmQgdG8gYWRkcmVzcyB2MyByZXZpZXcgZmVl
ZGJhY2suCj4gPiA+Cj4gPiA+IHYyOgo+ID4gPiAtIERlZmluZSBFTlZfQlRSRlNfT0ZGU0VUIGFz
IDI1NioxMDI0Cj4gPiA+IC0gRG8gbm90IGNvbmZsYXRlIHR5cGUgYW5kIHZhcmlhYmxlIGRlZmlu
aXRpb25zCj4gPiA+IC0gQWxpZ24gdHlwZWRlZiB3aXRoIHN0cnVjdCBkZWNsYXJhdGlvbiB0byBm
b2xsb3cgY29kaW5nIHN0eWxlCj4gPiA+IC0gVXNlIGJvb2wgYXMgdGhlIHJldHVybiB0eXBlIG9m
IGlzX2Fic3RyYWN0aW9uKCkKPiA+ID4gLSBBZGQgImlmIChkZXYtPmRpc2sgIT0gTlVMTCkiIGNo
ZWNrIGluIGlzX2Fic3RyYWN0aW9uKCkKPiA+ID4gLSBSZWZpbmUgdGhlIGxvb3AgbG9naWMgaW4g
aXNfYWJzdHJhY3Rpb24oKSB0ZXN0cwo+ID4gPiAtIFJlbW92ZSBleHRyYSBpbmRlbnRhdGlvbiBh
bmQgcmVkdW5kYW50IGxpbmVzIGluIHJlYWRfZW52YmxrX2ZzCj4gPiA+IC0gVXNlIG9mZl90IGFu
ZCBzaXplX3QgZm9yIG9mZnNldCBhbmQgc2l6ZSB2YXJpYWJsZXMsIGZpeCBzaW1pbGFyIGNhc2Vz
Cj4gPiA+ICAgdGhyb3VnaG91dAo+ID4gPiAtIFVzZSBleHBsaWNpdCBjaGVjayAiKGZwID09IE5V
TEwpIiBpbnN0ZWFkIG9mICIoISBmcCkiLCBmaXggc2ltaWxhcgo+ID4gPiAgIGNhc2VzIHRocm91
Z2hvdXQKPiA+ID4gLSBVc2UgYm9vbCBmb3IgdGhlICJmb3VuZCIgZmllbGQgaW4gdmFyX2xvb2t1
cF9jdHgKPiA+ID4gLSBBZGQgZG9jdW1lbnRhdGlvbiBkZXNjcmliaW5nIHRoZSBCdHJmcyBlbnZp
cm9ubWVudCBibG9jayBhbmQgc3BlY2lhbAo+ID4gPiAgIGVudmlyb25tZW50IGJsb2NrIHZhcmlh
Ymxlcwo+ID4gPiB2MzoKPiA+ID4gLSBSZXBsYWNlICFmcCB3aXRoIGV4cGxpY2l0IChmcCA9PSBO
VUxMKSBmb3IgY2xhcml0eQo+ID4gPiAtIEZpeCBtaXNzaW5nIGJsYW5rIGxpbmUgYmVmb3JlIHJl
dHVybiBzdGF0ZW1lbnQKPiA+ID4gLSBGaXggbWlzc2luZyBzcGFjZSBhZnRlciBjYXN0IG9wZXJh
dG9yCj4gPiA+IHY0Ogo+ID4gPiAtIFJlbmFtZSBFTlZfQlRSRlNfT0ZGU0VUIHRvIEdSVUJfRU5W
X0JUUkZTX09GRlNFVAo+ID4gPiAtIE1vdmUgR1JVQl9FTlZfQlRSRlNfT0ZGU0VUIGludG8gImJ0
cmZzOiBhZGQgZW52aXJvbm1lbnQgYmxvY2sgdG8KPiA+ID4gICByZXNlcnZlZCBoZWFkZXIgYXJl
YSIKPiA+ID4gLSBBZGp1c3QgcGF0Y2ggb3JkZXIgdG8gcmVzb2x2ZSByZWxvY2F0ZWQgR1JVQl9F
TlZfQlRSRlNfT0ZGU0VUCj4gPiA+IC0gQWRkIHBhdGNoICJidHJmczogdXBkYXRlIGRvYyBsaW5r
IGZvciBib290bG9hZGVyIHN1cHBvcnQiCj4gPiA+IC0gRG8gYmV0dGVyIHR5cGVkZWYKPiA+ID4g
LSBBZGQgaGVhZHMtdXAgY29tbWVudHMgdG8gYm90aCBmc19lbnZibGtfc3BlYyBhbmQgYnRyZnNf
aGVhZCB0aGF0IHRoZXkKPiA+ID4gICBoYXZlIHRvIHN0YXkgaW4gc3luYwo+ID4gPiAtIEZpeCBh
IGZldyBwbGFjZXMgdG8gdXNlIGV4cGxpY2l0IGNoZWNrcyBmb3IgTlVMTCwgdHJ1ZS9mYWxzZSBl
dGMKPiA+ID4gLSBVc2UgZ290byBsYWJlbHMgdG8gY2xlYW51cCBjb25zaXN0ZW50bHkKPiA+ID4g
LSBNYXJrIGZ1bmN0aW9uIG5hbWVzIHdpdGggdHJhaWxpbmcgIigpIiBpbiBjb21taXRzIGFuZCBj
b21tZW50cwo+ID4gPiAtIFJlbmFtZSBlbnZibGtfZnMgdG8gZW52YmxrX29uX2Jsb2NrIGZvciBi
ZXR0ZXIgY2xhcml0eQo+ID4gPiAtIEF2b2lkIHJlZHVuZGFudCBjdXJseSBicmFjZXMgaW4gaWYg
Li4gZWxzZSBpZiBjbGF1c2UKPiA+ID4gLSBIaWdobGlnaHQgb3ZlcmZsb3cgZ3VhcmQgYXJvdW5k
IGVudmlvcm9ubWVudCBibG9jayBpbiBlbWJlZF9yZWdpb24KPiA+ID4gLSBSZW5hbWUgYSBmZXcg
ZnVuY3Rpb25zIGZvciBjbGFyaXR5Cj4gPiA+IC0gVXNlIHBvcnRhYmxlIHByaW50ZiBmb3JtYXRz
IGZvciBvZmZfdCBhbmQgc2l6ZV90Cj4gPiA+IC0gU3VwcG9ydCB6IGxlbmd0aCBtb2RpZmllciBp
biBHUlVCIHByaW50ZiBmb3JtYXQgc3RyaW5nCj4gPiA+IC0gQWRkIHogbW9kaWZpZXIgdG8gcHJp
bnRmIHVuaXQgdGVzdAo+ID4gPiB2NToKPiA+ID4gLSBNb3ZlIGZzX2VudmJsa19zcGVjIHRhYmxl
IGludG8gImJ0cmZzOiBhZGQgZW52aXJvbm1lbnQgYmxvY2sgdG8KPiA+ID4gICByZXNlcnZlZCBo
ZWFkZXIgYXJlYSIKPiA+ID4gLSBNb3ZlICJ1dGlsL2dydWItZWRpdGVudjogYWRkIGJhc2ljIHN0
cnVjdHVyZXMgYW5kIHByb2JlIGNhbGwgZm9yCj4gPiA+ICAgZXh0ZXJuYWwgZW52YmxrIiB0aGUg
OXRoIHBhdGNoIGJlaGluZCBhbGwgd2lyaW5nIHBhdGNoZXMgYW5kIHJlbmFtZSBpdAo+ID4gPiAg
IHRvICJ1dGlsL2dydWItZWRpdGVudjogYWRkIHByb2JlIGNhbGwgZm9yIGV4dGVybmFsIGVudmJs
ayIgYXMgaXQgbm93Cj4gPiA+ICAgb25seSBkb2VzIHByb2JpbmcKPiA+ID4gLSBBZGQgZnNfZW52
YmxrX2luaXQoKSB0byB3aXJlIG9wZW4gaGVscGVyIGluIHRoZSBiYXNlIHN0cnVjdHVyZXMgaW50
bwo+ID4gPiAgIHBhdGNoICJ1dGlsL2dydWItZWRpdGVudjogYWRkIGZzX2VudmJsayBvcGVuIGhl
bHBlciIKPiA+ID4gLSBBZGQgIk1hbiA1IGJ0cmZzIiBhbiBhbHRlcm5hdGUgdG8gdGhlIGRvYyBs
aW5rCj4gPiA+IHY2Ogo+ID4gPiAtIE1vdmUgZnNfZW52YmxrX3NwZWMgc3RydWN0dXJlIHR5cGVk
ZWYgYW5kIHZhcmlhYmxlIGZyb20gImJ0cmZzOiBhZGQKPiA+ID4gICBlbnZpcm9ubWVudCBibG9j
ayB0byByZXNlcnZlZCBoZWFkZXIgYXJlYSIgaW50byAidXRpbC9ncnViLWVkaXRlbnY6Cj4gPiA+
ICAgYWRkIGZzX2VudmJsayBvcGVuIGhlbHBlciIuIFRoZSBmc19lbnZibGtfc3BlYyByZW1haW5z
IGVtcHR5IHNpbmNlIG5vCj4gPiA+ICAgQnRyZnMgYXJlYSBpcyBkZWZpbmVkIHlldC4KPiA+ID4g
LSBSZW9yZGVyICJidHJmczogYWRkIGVudmlyb25tZW50IGJsb2NrIHRvIHJlc2VydmVkIGhlYWRl
ciBhcmVhIiB0bwo+ID4gPiAgIGZvbGxvdyBhbGwgZ3JvdW5kd29yayBwYXRjaGVzLCBhbmQgcHJv
dmlkZSB0aGUgZGVmaW5lZCByZXNlcnZlZCBhcmVhCj4gPiA+ICAgdG8gZnNfZW52YmxrX3NwZWMg
c28gdGhhdCBpdCBiZWNvbWVzIHN1cHBvcnRlZCBpbiBncnViLWVkaXRlbnYuCj4gPiA+Cj4gPiA+
IE1pY2hhZWwgQ2hhbmcgKDEyKToKPiA+ID4gICBtaXNjOiBhZGQgeiBsZW5ndGggbW9kaWZpZXIg
c3VwcG9ydAo+ID4gPiAgIHRlc3RzOiBhZGQgeiBtb2RpZmllciBwcmludGYgdGVzdHMKPiA+ID4g
ICB1dGlsL2dydWItZWRpdGVudjogYWRkIGZzX2VudmJsayBvcGVuIGhlbHBlcgo+ID4gPiAgIHV0
aWwvZ3J1Yi1lZGl0ZW52OiBhZGQgZnNfZW52YmxrIHdyaXRlIGhlbHBlcgo+ID4gPiAgIHV0aWwv
Z3J1Yi1lZGl0ZW52OiB3aXJlIHNldF92YXJpYWJsZXMgdG8gb3B0aW9uYWwgZnNfZW52YmxrCj4g
PiA+ICAgdXRpbC9ncnViLWVkaXRlbnY6IHdpcmUgdW5zZXRfdmFyaWFibGVzIHRvIG9wdGlvbmFs
IGZzX2VudmJsawo+ID4gPiAgIHV0aWwvZ3J1Yi1lZGl0ZW52OiB3aXJlIGxpc3RfdmFyaWFibGVz
IHRvIG9wdGlvbmFsIGZzX2VudmJsawo+ID4gPiAgIHV0aWwvZ3J1Yi1lZGl0ZW52OiBhZGQgcHJv
YmUgY2FsbCBmb3IgZXh0ZXJuYWwgZW52YmxrCj4gPiA+ICAgYnRyZnM6IGFkZCBlbnZpcm9ubWVu
dCBibG9jayB0byByZXNlcnZlZCBoZWFkZXIgYXJlYQo+ID4gPiAgIDAwX2hlYWRlci5pbjogd2ly
ZSBncnViLmNmZyB0byB1c2UgZW52X2Jsb2NrIHdoZW4gcHJlc2VudAo+ID4gPiAgIGRvY3M6IGFk
ZCBCdHJmcyBlbnYgYmxvY2sgYW5kIHNwZWNpYWwgZW52IHZhcnMKPiA+ID4gICBidHJmczogdXBk
YXRlIGRvYyBsaW5rIGZvciBib290bG9hZGVyIHN1cHBvcnQKPiA+Cj4gPiBGb3IgYWxsIHBhdGNo
ZXMgUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+Li4u
Cj4KPiBTb3JyeSBmb3IgcmVzZW5kaW5nIHRoaXMgYnV0IGl0IG9jY3VycmVkIHRvIG1lIHRoYXQg
SSB3YXMgdXNpbmcgdGhlCj4gd3JvbmcgZW1haWwsIHNvIEknbSBhc2tpbmcgYWdhaW4gaWYgdGhp
cyBjYW4gbGFuZCBpbiB0aW1lIGZvciBHUlVCIDIuMTQ/CgpJZiB5b3UgdGFrZSBhIGxvb2sgYXQg
dGhlIEdSVUIgZ2l0IHJlcG9zaXRvcnkgeW91IHdpbGwgc2VlIHRoYXQgcmVsZXZhbnQKcGF0Y2hl
cyBhcmUgaW4gZm9yIGEgZmV3IGRheXMuLi4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1k
ZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWIt
ZGV2ZWwK
