Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 64806CA0EFF
	for <grub-devel@archiver.kernel.org>; Wed, 27 Aug 2025 13:52:28 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1urGZ8-0007EJ-5X; Wed, 27 Aug 2025 09:51:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1urGZ7-0007Da-1h
 for grub-devel@gnu.org; Wed, 27 Aug 2025 09:51:53 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1urGZ3-0001Mp-0T
 for grub-devel@gnu.org; Wed, 27 Aug 2025 09:51:52 -0400
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 57R7trb7024137;
 Wed, 27 Aug 2025 13:51:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2025-04-25; bh=0e13JmdcXbMwV+EA79
 6gSQMSy+yNGswUAisoi7rXmUA=; b=GoSUDjBnb/QHJfgViv6WdK7bjnOJWaArLh
 vA+pTWrr4v45riqzT7pXsoYuigOW8+pv6mDuLTCaxX5e4w+fqDmnJWlAWXPSXL54
 A3Af4sGFNH6Xuu/c2scNPH7UFQjmYVPTFJ+bEqutRiY+btGzQYtYNwpizf0QWvX+
 TuDMXMw3jp3D9lYjuy61Tylpq89f6HXtfnJYoD46Gn5XBWzD8SrU/hrOav0REGAo
 7w68hE4ElyquM15wM9TQmc1YFcZullFbBaa/wnI8Ykuc8gaMU7rD6oOZmVorzCGW
 eYDMw5lO5pevltTP03GGSUn+ubHleQGWTYSPkCXMTRSfKIzJCKmQ==
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 48q42t6bgy-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 27 Aug 2025 13:51:45 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 57RCBjlo005002; Wed, 27 Aug 2025 13:51:45 GMT
Received: from nam12-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam12on2061.outbound.protection.outlook.com [40.107.244.61])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 48qj8axq3p-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 27 Aug 2025 13:51:44 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gQV8YT45waADWkjWCIbONayfAimvXzlQUqKI3JR0J/HlsD8KoXx4T7+uzv9w554PhKS4rxiMO52MVIUmNvDRf2BRfBaeuQnVhl36lmtP3KPj9fJCtQ+rjay7D3BZvCSLxC3ifjkPXnlII5w6Z4NIzKh2epVqYK8TlqAX4dwvKwC8tsEve4vu7/krBqPqqojT0lL2Q1CUbMiSzh45KNO8Pbmpksb5k0HJIgXzYFJo9vIZGR3s93hSOGsvDrH4qp0V0IeW6UeZGY5PffYrOCI1bEsr7Azep+qr7CXFRzp4zllCJFqvxBRlkp1HyjB1p9Byath/MNLWfou9oUDHOKYwJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0e13JmdcXbMwV+EA796gSQMSy+yNGswUAisoi7rXmUA=;
 b=GTCoK2/jC7wyKlKoQd5H/mVVbZ+eZpOg60KVw4PTnS1iBNxiBt1r1Xmz8+FA//UwlvGjd/8Gdb1IPchorYCWQT+NwE4ivp/EwE1bnSVQ/e2x9qTvCvRt13VG8EmHpmL4tAE1bmHpwHFKRrGD46FUUQL2Xh9ettKiSagvj9nG9HTLq/Vydf5xvcP5SJXDQPynSjs+QF6j/0cbHUH+i318jEeFyRi9hz66bC8VVcQfTKzF6NVyeW7HOgS0hNgd1OkanAGYhtZ7dpIqpAscaVph+O3Q5pQqyjimRdkq190O3L+EIURY1usWvU3kVK4fCAS3flXtpaRch1X3olB6B5mAPw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0e13JmdcXbMwV+EA796gSQMSy+yNGswUAisoi7rXmUA=;
 b=jnF2TYodMH8KOqkrxtQVc62Cfyi/SQ5qJKr92jSsDtcW+Hvk4XLvIaAnOjCITl0bOBJkToHIezhL4usNscOMP+xYxZbhdEJMNqBvacZj13TiQbaIfwGDW2xLSsrqrxgENZG5dEG2sYOXT2cLWrYMWzDj3uoGG/ttbYYPXuA8ZQo=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by SJ0PR10MB6374.namprd10.prod.outlook.com (2603:10b6:a03:47f::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9052.20; Wed, 27 Aug
 2025 13:51:42 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b%4]) with mapi id 15.20.9031.023; Wed, 27 Aug 2025
 13:51:42 +0000
Date: Wed, 27 Aug 2025 15:51:37 +0200
To: Andrew Hamilton <adhamilt@gmail.com>
Subject: Re: [PATCH v5 2/2] date_unit_test: test dates outside of 32-bit unix
 range
Message-ID: <aK8NabDnZjqX4KRg@tomti.i.net-space.pl>
References: <20250827021110.39065-1-adhamilt@gmail.com>
 <20250827021110.39065-3-adhamilt@gmail.com>
Content-Disposition: inline
In-Reply-To: <20250827021110.39065-3-adhamilt@gmail.com>
X-ClientProxiedBy: WA1P291CA0011.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:19::8) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|SJ0PR10MB6374:EE_
X-MS-Office365-Filtering-Correlation-Id: 3720b535-6517-445e-e158-08dde570da75
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|366016|7053199007;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?xtxEUBFPvUw7WWkpGbbuapYhWvJTtgWYZEIXhm57f5SG6JpAJkCHgq8Kl6YA?=
 =?us-ascii?Q?DATWSrtJF3HoXyodv64pouKvC+RQFdwlcOYQZM3DiFpZKHXvDqnwmpS0lQNs?=
 =?us-ascii?Q?89+AIyCC05Ea1TYxXdbeJN/JqVOtdqzEWBGAF6cpURgjhfTRR+jNCWDbnK7j?=
 =?us-ascii?Q?5kzzk8MaoRuhe8XyAkhbljhlymrooL7ljY61JICbfdcycUKINoxPR42eOIKo?=
 =?us-ascii?Q?03eKY8vmufPjDqjVJV48zc28i/pnYULt+v8WSz7vHP/YHEKva8yR3pMaRWjA?=
 =?us-ascii?Q?E+8yKvYFz7VQeI+xF4Z20ebC8P1ZiFmCkD6yu939VapNYq6Z9+tGQ3hLgoI+?=
 =?us-ascii?Q?hwPCmMs2k9UXGkdvdwtKTlbqmy8NVxA2K45VDo6LzujlIPyRKFhdqYFt3vgB?=
 =?us-ascii?Q?76XNktY3ccMNaGgg+67wECN/FCLMJEirtnDTgu+hFeCuj0fWFcnvYwHIdD9b?=
 =?us-ascii?Q?yI6pUqMdxK4H6sS1ADgg8q+ghdZJg+rM+I4lc3+1gkwYJCOitjFnUbN93SEm?=
 =?us-ascii?Q?awrwcqn8PuT3OtEVtwWiEwCimX/MUdcSckLt8YurvvRvDH2ObLmQGzeRYmr3?=
 =?us-ascii?Q?x/kc3mR2v0LgA50OlCtfDt+UqmFeo7XRTqRWyP4joR9Jh0VdloCTAMeDHUzx?=
 =?us-ascii?Q?n7ksZfFKHVfn8N13gTefypl5Z3DwTemHMu5u5pLVzR85lDk03Jso6mstNfzC?=
 =?us-ascii?Q?OipJbi6vvuw35DkmYTCrbsrqZuDw3ZXGamsodD8bdqigzqh7DIDNUyAVmw6B?=
 =?us-ascii?Q?3+VQ1bsJ5keMbucpsfPMq0mgog+ivWXOHStsZVShsgWC2AaAVv82ZJAGiTAA?=
 =?us-ascii?Q?RHJpFpHyxun4+xELzztCH1jwfHzdq/Zpb0vrN2Sd7YkKViPJucR3bYsOVRjw?=
 =?us-ascii?Q?8i/wvkGTLG1ZvipjGNRSdGLEgrQDpIsSDA8rKljQj6f0/1V8wvnFbiy7pkgC?=
 =?us-ascii?Q?d9wdB/kkF9wLI5cyL+rJ2IfCfVO0NgEiK+ag0zEM2/uHIz4nr8EpEHFZaC8b?=
 =?us-ascii?Q?+G+nVpP3Kv0wu9p32RA7RtGehdrr/EjFIffDSHtnBV/TFf9Ffnqr7yWpgKG3?=
 =?us-ascii?Q?QXoDV9SSRog6nbVH9IbKP5yNc53vapdWicP5INMspZ3Eam8+fgz4FSuq7cvs?=
 =?us-ascii?Q?oQOPcqoWzZgZli8ZMXeUjXUQjZUzZ482Urj3UtYf7amI0Oje9wO/2WS63cUL?=
 =?us-ascii?Q?IZhY06LrN+yIyDGBfBRuk04ceT1hXEd9qa30MbDlvMB0zdECOLFDpIAu6pYg?=
 =?us-ascii?Q?lgUeaJcjaAM3hbc/+c+L9GOIWZ+IqVtGV6pYcM/LSb7kInVZ+7Hx45/9vof9?=
 =?us-ascii?Q?HaOBu6eFbwBETbGjlCeeMh1QFB35ve1CdQq0Mh7l/vH8mhWZ/jOlLaKFxpJd?=
 =?us-ascii?Q?b8K7ArmmULVMo+9rpP5BNMuF7nQjTMz0ngjMft7mUrOl7bqN6a9G14OINW6B?=
 =?us-ascii?Q?W6xfKPyz0IQ=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(7053199007); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?66JVX+sMjjtx04da/LgXawjcIByLmeQXgfKXKqrR6kVWPW1FGIy6X28x4Yuf?=
 =?us-ascii?Q?iUWhkItFUglRKTD3bDHZAt5m9QYj5fistcqXD1g/f+GsURtgU+M9KldnVIWc?=
 =?us-ascii?Q?QUR1y+UcBVNSTjHGwByNzKG32ib4J0eoP2WXkiSyV8cE8O8bJQ6MMbU4DMF6?=
 =?us-ascii?Q?sIq7zZj0M+e2bAB3UNFLFcDr75Z6sWbZck4wViE2INFD4AB0WxgHBSlGJeN4?=
 =?us-ascii?Q?ybxHBs9EOiq4v7F0l8Yj+VziSJ5WRbAZHiXzuk7vrbwkyxbVXuF8vP3WSBgx?=
 =?us-ascii?Q?gwLcGf3Skxkv1bprXOljpph7YrcJPxekvwh1BYhjZxME3T35njeugAtrr17w?=
 =?us-ascii?Q?2VmFKB/DztGpZr345pyyOQK6KWsNyGsgXyAOveYxMInkexROugI4pYQjq6qW?=
 =?us-ascii?Q?b7AkYHW3NULyWAXz95bbC0c5+K4OGBzl7qogozeJmsm+38RACyP2P1SY1ZGB?=
 =?us-ascii?Q?hAeOcyw1urYjgT+osUdvSovTNMI47Bmpth2mwvEQ0wWvxpvITQzX6D7dDIJd?=
 =?us-ascii?Q?Heczs6Ks6jONWIkHy0No0/x3s2cAtScyJxA2oRxpxSf4FGLZYgV1rXmdeWw5?=
 =?us-ascii?Q?wnr0Bp3+VPfhGESDuuHhy41ge+Sv/WmOXYlSuywThLSZ/RL6qY5fxW7u6A42?=
 =?us-ascii?Q?cq4E6QT+uW4orfZXSYCnFFqNudUyYVPxo9OPKqLrqSfzZKrHjHkmAU/tJ6eC?=
 =?us-ascii?Q?SYzhHUazTuWpSqulnXV+vqvlnm5M2vNx063aMrZlyviwAjt3FNXtSee5KK3k?=
 =?us-ascii?Q?JKlmmOPp8HAw8/1wWZYMm3ibLXWgPGtG1w4oDUDgVfvQ6P2b5V2/jr5l0p1p?=
 =?us-ascii?Q?dlL35LgTGuXu3lgkUYPX7hV8rtrAQnOGL6RB0L7XtiAP6antYUmzm7uV1acq?=
 =?us-ascii?Q?5NCZIykLiJBMihkn8Yp7ndX8Mbg8NFApSpQm8KUa0bSPmUDm4rH6sVvIkcGe?=
 =?us-ascii?Q?ROPCCBbUpW5Mrh7d6QIhhYZmKRqY9+3BmMDwWGkspjcEW6mMdrTXQh+d8nSR?=
 =?us-ascii?Q?UiwmxNodTzhHukZkeJMQUa7oaYKhH3K22v5LkrlauEruzRZj9i2sOWXVERdc?=
 =?us-ascii?Q?caoHIOx0Rel8jp1ISNQ700CLD6lS8E2Ph5n3Byg3nZ+s+pm6CQpAj1HT2b3N?=
 =?us-ascii?Q?yU9oOdSPzVMA2LaXVg/OKTaho76qf0oSH0BcH8ruVAIqapsi1naswGVGgH4x?=
 =?us-ascii?Q?yWYo4uZc/k9VBxEftAcnf88uqfOgGJlmkU5JgaiRulUBEvv6iZmeh0N4VkNu?=
 =?us-ascii?Q?uoz1PQcU6zAx2jqsV95UGxjBeLqtftq+z6r4VvGG94/lQ3tSvph6LPpRAbDX?=
 =?us-ascii?Q?CZzemtU7URjJPzrZLawou37zUDL6vIu4W1Woq+fbVRqist77GbKpY5vv06dn?=
 =?us-ascii?Q?HVD0/K9GA2GLJNh6ehhhh/pfYqrVBaYbAvv/64pnq5cmAvnpQ6A/d4vtsAeV?=
 =?us-ascii?Q?UcT3e3mz+vDyCyfe4MdIVNhEalAtyFb4Jc9rRbVeW3URCUC3ZmhPnxcDyTR1?=
 =?us-ascii?Q?d5LShbm/rJvPuqKM97pBGT+g3SDEBrER0ybV8/xo22c6Zj97PkQBbw19FBc3?=
 =?us-ascii?Q?GnZlDTSDzwNTnO590iGKdL5wJ/h+dAKtwLuhZdJf?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: 0AwwSg0uoQtXa7w+ZDlapQ/mbsh8N8ihZM8Us7u6tm4Rh2esyT82Op3r6HzpSPkMbqECnjPbW8E/tdi24oE6iz6FlSLLGfIWThptd1nzcrbLsvjQrb9bF3d3J9+n0DSwvAFm1vnjTWhwDv4wrVOwqjo1w/LqtV0MVwoCdiqjRABK7K6gYcsBTI2paOW37upOdH03/NOr//sjftuj7KJP13zTCc0lIgpxcOklEajYtpgLunua7JYQzj/09lLUuNFYmAH/W0LxzYIUnNxPNRsvXen7KZVbWjgawryxD4fv1Hf7Z2HPNS6FsOZuKT679/kKtVjDXEh9mtDj2hKX7h17K1ksJhfx8MI/M0kFJ/yr5XI3dq+t0NIYyoKTS6xd2Dt+0aD2QwKCNOTM1U8ZnH0d4e61YwwoERztN/RMi5jZOsepCYVJm/sfYk/EerjOAJzGhOaHUNKf7UL8BEfmkLz0dmAYzLrTfuN/nob/1y0Is5+dGf4PQQd+xgB987AwKzccUf67CUTvIL33WQO+8BcVNAJXdhf5DOFK+hZyEnRaoxvUDX8v/E6k3z1+r/Yk2KoA5D3uIIXp8pkBvCg2B5bg9ZT39c1ryJTuEVMNwybd9Ek=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3720b535-6517-445e-e158-08dde570da75
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 27 Aug 2025 13:51:42.2584 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +9x7L1D32b5kfBRLOv11XmLW5opwQml88dCROytuTIWgQZ+sFeeYBcjIIRGyoAyYoWnzVP5wxtGpwc+0ataKcw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR10MB6374
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-08-27_03,2025-08-26_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 suspectscore=0 spamscore=0
 phishscore=0 bulkscore=0 mlxscore=0 mlxlogscore=999 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2508110000
 definitions=main-2508270118
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwODIzMDAxMyBTYWx0ZWRfXxHn/v4S4itAU
 9gqz4H0Tq5lgTPggfKvtBiAjUZeUaxhLJNiPujDF8gC3wJx5i9RGGtccX/J7WOiribyI+k+CxBs
 GmM3NKICkcammng66gGQmnEBu8aChDkDGmJERvj9dbIuiVCaxf8hBzPDQO/xf/dFoedWddVgK67
 CT5DX1/YwjRDHdkqu37dh7nIkZO+JgadKckcBl/CDcjPs/oHW1Em+l+teLYgMCQ8S4kYuvnSh1U
 HaMkfttMeg/dyoEclM8qzvXYVZuID3TQcWyt+ZzTRQ1Eg2DJwMZBUuNCXuWqH9FNzPlgUpSBwXP
 SP10H+uNGCbIl6rtYJHXoSPxk+rFeZbRn61KdieAPieG8zgo6sX0TLySB5399EwyJrDrHaatKM5
 rWgNmgELnhdEudg+G1pKsBYykAFQrg==
X-Proofpoint-ORIG-GUID: eR5Pk4YH7aswi2WgcHbSI_HjPjesjERg
X-Authority-Analysis: v=2.4 cv=RqfFLDmK c=1 sm=1 tr=0 ts=68af0d71 b=1 cx=c_pps
 a=zPCbziy225d3KhSqZt3L1A==:117
 a=zPCbziy225d3KhSqZt3L1A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=wKuvFiaSGQ0qltdbU6+NXLB8nM8=:19
 a=Ol13hO9ccFRV9qXi2t6ftBPywas=:19 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=2OwXVqhp2XgA:10 a=GoEa3M9JfhUA:10 a=pGLkceISAAAA:8 a=nTWY_-7TzxKbv1-GY8gA:9
 a=CjuIK1q_8ugA:10 cc=ntf awl=host:12068
X-Proofpoint-GUID: eR5Pk4YH7aswi2WgcHbSI_HjPjesjERg
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org,
 masayuki.moriyama@miraclelinux.com, andrea.biardi@viavisolutions.com,
 phcoder@gmail.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVHVlLCBBdWcgMjYsIDIwMjUgYXQgMDk6MTE6MTBQTSAtMDUwMCwgQW5kcmV3IEhhbWlsdG9u
IHdyb3RlOgo+IEFkZCB0ZXN0cyBvdXRzaWRlIHRoZSBkYXRlIHJhbmdlIHBvc3NpYmxlIHdpdGgg
MzItYml0IHRpbWUKPiBjYWxjdWxhdGlvbi4gQWxzbyBhZGQgYSBmZXcgbW9yZSBub21pbmFsIGRh
dGUvdGltZSB0ZXN0IHZhbHVlcwo+IHRvIHRoZSAzMi1iaXQgInRlc3RzIiBhcnJheS4gQWRkIG1p
biAvIG1heCB0ZXN0cyBmb3IgeWVhcnMgMDAwMQo+IGFuZCA5OTk5Lgo+Cj4gU2lnbmVkLW9mZi1i
eTogVmxhZGltaXIgU2VyYmluZW5rbyA8cGhjb2RlckBnbWFpbC5jb20+Cj4gU2lnbmVkLW9mZi1i
eTogQW5kcmV3IEhhbWlsdG9uIDxhZGhhbWlsdEBnbWFpbC5jb20+Cj4gLS0tCj4gIHRlc3RzL2Rh
dGVfdW5pdF90ZXN0LmMgfCA3NSArKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysr
LS0tLS0KPiAgMSBmaWxlIGNoYW5nZWQsIDY2IGluc2VydGlvbnMoKyksIDkgZGVsZXRpb25zKC0p
Cj4KPiBkaWZmIC0tZ2l0IGEvdGVzdHMvZGF0ZV91bml0X3Rlc3QuYyBiL3Rlc3RzL2RhdGVfdW5p
dF90ZXN0LmMKPiBpbmRleCA5OTc3NGYxOTkuLmQzYmY1YTcxMiAxMDA2NDQKPiAtLS0gYS90ZXN0
cy9kYXRlX3VuaXRfdGVzdC5jCj4gKysrIGIvdGVzdHMvZGF0ZV91bml0X3Rlc3QuYwo+IEBAIC0y
NSwxMiArMjUsMTMgQEAKPiAgI2luY2x1ZGUgPGdydWIvdGVzdC5oPgo+Cj4gIHN0YXRpYyB2b2lk
Cj4gLWRhdGVfdGVzdCAoZ3J1Yl9pbnQzMl90IHYpCj4gK2RhdGVfdGVzdCAoZ3J1Yl9pbnQ2NF90
IHYpCj4gIHsKPiAgICBzdHJ1Y3QgZ3J1Yl9kYXRldGltZSBkdDsKPiAgICB0aW1lX3QgdCA9IHY7
Cj4gICAgc3RydWN0IHRtICpnOwo+ICAgIGludCB3Owo+ICsgIGdydWJfaW50NjRfdCBiYWNrID0g
MDsKPgo+ICAgIGcgPSBnbXRpbWUgKCZ0KTsKPgo+IEBAIC0zOCwyOCArMzksNTYgQEAgZGF0ZV90
ZXN0IChncnViX2ludDMyX3QgdikKPgo+ICAgIHcgPSBncnViX2dldF93ZWVrZGF5ICgmZHQpOwo+
Cj4gLSAgZ3J1Yl90ZXN0X2Fzc2VydCAoZy0+dG1fc2VjID09IGR0LnNlY29uZCwgInRpbWUgJWQg
YmFkIHNlY29uZDogJWQgdnMgJWQiLCB2LAo+ICsgIGdydWJfZGF0ZXRpbWUydW5peHRpbWUgKCZk
dCwgJmJhY2spOwo+ICsKPiArICBncnViX3Rlc3RfYXNzZXJ0IChnLT50bV9zZWMgPT0gZHQuc2Vj
b25kLCAidGltZSAlbGxkIGJhZCBzZWNvbmQ6ICVkIHZzICVkIiwgKGxvbmcgbG9uZykgdiwKPiAg
CQkgICAgZy0+dG1fc2VjLCBkdC5zZWNvbmQpOwo+IC0gIGdydWJfdGVzdF9hc3NlcnQgKGctPnRt
X21pbiA9PSBkdC5taW51dGUsICJ0aW1lICVkIGJhZCBtaW51dGU6ICVkIHZzICVkIiwgdiwKPiAr
ICBncnViX3Rlc3RfYXNzZXJ0IChnLT50bV9taW4gPT0gZHQubWludXRlLCAidGltZSAlbGxkIGJh
ZCBtaW51dGU6ICVkIHZzICVkIiwgKGxvbmcgbG9uZykgdiwKPiAgCQkgICAgZy0+dG1fbWluLCBk
dC5taW51dGUpOwo+IC0gIGdydWJfdGVzdF9hc3NlcnQgKGctPnRtX2hvdXIgPT0gZHQuaG91ciwg
InRpbWUgJWQgYmFkIGhvdXI6ICVkIHZzICVkIiwgdiwKPiArICBncnViX3Rlc3RfYXNzZXJ0IChn
LT50bV9ob3VyID09IGR0LmhvdXIsICJ0aW1lICVsbGQgYmFkIGhvdXI6ICVkIHZzICVkIiwgKGxv
bmcgbG9uZykgdiwKPiAgCQkgICAgZy0+dG1faG91ciwgZHQuaG91cik7Cj4gLSAgZ3J1Yl90ZXN0
X2Fzc2VydCAoZy0+dG1fbWRheSA9PSBkdC5kYXksICJ0aW1lICVkIGJhZCBkYXk6ICVkIHZzICVk
IiwgdiwKPiArICBncnViX3Rlc3RfYXNzZXJ0IChnLT50bV9tZGF5ID09IGR0LmRheSwgInRpbWUg
JWxsZCBiYWQgZGF5OiAlZCB2cyAlZCIsIChsb25nIGxvbmcpIHYsCj4gIAkJICAgIGctPnRtX21k
YXksIGR0LmRheSk7Cj4gLSAgZ3J1Yl90ZXN0X2Fzc2VydCAoZy0+dG1fbW9uICsgMSA9PSBkdC5t
b250aCwgInRpbWUgJWQgYmFkIG1vbnRoOiAlZCB2cyAlZCIsIHYsCj4gKyAgZ3J1Yl90ZXN0X2Fz
c2VydCAoZy0+dG1fbW9uICsgMSA9PSBkdC5tb250aCwgInRpbWUgJWxsZCBiYWQgbW9udGg6ICVk
IHZzICVkIiwobG9uZyBsb25nKSB2LAo+ICAJCSAgICBnLT50bV9tb24gKyAxLCBkdC5tb250aCk7
Cj4gICAgZ3J1Yl90ZXN0X2Fzc2VydCAoZy0+dG1feWVhciArIDE5MDAgPT0gZHQueWVhciwKPiAt
CQkgICAgInRpbWUgJWQgYmFkIHllYXI6ICVkIHZzICVkIiwgdiwKPiArICAgICAgICAgICAgICAg
ICAgICJ0aW1lICVsbGQgYmFkIHllYXI6ICVkIHZzICVkIiwgKGxvbmcgbG9uZykgdiwKPiAgCQkg
ICAgZy0+dG1feWVhciArIDE5MDAsIGR0LnllYXIpOwo+IC0gIGdydWJfdGVzdF9hc3NlcnQgKGct
PnRtX3dkYXkgPT0gdywgInRpbWUgJWQgYmFkIHdlZWsgZGF5OiAlZCB2cyAlZCIsIHYsCj4gKyAg
Z3J1Yl90ZXN0X2Fzc2VydCAoZy0+dG1fd2RheSA9PSB3LCAidGltZSAlbGxkIGJhZCB3ZWVrIGRh
eTogJWQgdnMgJWQiLCAobG9uZyBsb25nKSB2LAo+ICAJCSAgICBnLT50bV93ZGF5LCB3KTsKPiAr
ICBncnViX3Rlc3RfYXNzZXJ0IChiYWNrID09IHYsICJ0aW1lICVsbGQgYmFkIGJhY2sgdHJhbnNm
b3JtOiAlbGxkIiwgKGxvbmcgbG9uZykgdiwKPiArICAgICAgICAgICAgICAgICAgIChsb25nIGxv
bmcpIGJhY2spOwo+ICB9Cj4KPiAgc3RhdGljIHZvaWQKPiAgZGF0ZV90ZXN0X2l0ZXIgKHZvaWQp
Cj4gIHsKPiAtICBncnViX2ludDMyX3QgdGVzdHNbXSA9IHsgLTEsIDAsICsxLCAtMjEzMzE1NjI1
NSwgR1JVQl9JTlQzMl9NSU4sCj4gKyAgLyoKPiArICAgKiBUZXN0IHNldmVyYWwgaW50ZXJlc3Rp
bmcgVU5JWCB0aW1lc3RhbXBzIGluIDMyLWJpdCB0aW1lOgo+ICsgICAqICAgMS4gICAgICAgICAg
ICAgLTE6IDE5NjktMTItMzEgMjM6NTk6NTkgLSBKdXN0IGJlZm9yZSBFUE9DSAo+ICsgICAqICAg
Mi4gICAgICAgICAgICAgIDA6IDE5NzAtMDEtMDEgMDA6MDA6MDAgLSBFUE9DSAo+ICsgICAqICAg
My4gICAgICAgICAgICAgKzE6IDE5NzAtMDEtMDEgMDA6MDA6MDEgLSBKdXN0IGFmdGVyIEVQT0NI
Cj4gKyAgICogICA0LiAgICAgIDk3ODIyNDU1MjogMjAwMC0xMi0zMSAwMTowMjozMiAtIExlYXAg
eWVhciwgcHJpb3IgdG8gRmViCgpzL3ByaW9yL2FmdGVyLz8KCj4gKyAgICogICA1LiAgICAtMjEz
MzE1NjI1NTogMTkwMi0wNS0yOCAxNjozNTo0NSAtIE5vbWluYWwgdmFsdWUKPiArICAgKiAgIDYu
ICAgIC0yMTEwMDk0MzIxOiAxOTAzLTAyLTE5IDE0OjQxOjE5IC0gTm9taW5hbCB2YWx1ZQo+ICsg
ICAqICAgNy4gR1JVQl9JTlQzMl9NSU46IDE5MDEtMTItMTMgMjA6NDU6NTIgLSAzMi1iaXQgTWlu
IHZhbHVlCj4gKyAgICogICA4LiBHUlVCX0lOVDMyX01BWDogMjAzOC0wMS0xOSAwMzoxNDowNyAt
IDMyLWJpdCBNYXggdmFsdWUKPiArICAgKi8KPiArICBncnViX2ludDMyX3QgdGVzdHNbXSA9IHsg
LTEsIDAsICsxLCA5NzgyMjQ1NTIsIC0yMTMzMTU2MjU1LCAtMjExMDA5NDMyMSwgR1JVQl9JTlQz
Ml9NSU4sCj4gIAkJCSAgIEdSVUJfSU5UMzJfTUFYIH07CgpPdGhlcndpc2UgTEdUTS4uLgoKV2hl
biB5b3UgZml4IHRoZSBpc3N1ZSBhYm92ZSB5b3UgY2FuIGFkZCBteSBSQi4uLgoKRGFuaWVsCgpf
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVs
IG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21h
aWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
