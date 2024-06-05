Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7E392C25B76
	for <grub-devel@archiver.kernel.org>; Wed,  5 Jun 2024 14:45:54 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sErtJ-0003Kx-1n; Wed, 05 Jun 2024 10:45:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1sErtG-0003Kd-JD
 for grub-devel@gnu.org; Wed, 05 Jun 2024 10:45:26 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1sErtE-0004tS-ES
 for grub-devel@gnu.org; Wed, 05 Jun 2024 10:45:26 -0400
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 455C9Qhm002345; Wed, 5 Jun 2024 14:45:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=cc : content-type :
 date : from : in-reply-to : message-id : mime-version : references :
 subject : to; s=corp-2023-11-20;
 bh=cS5czD9ZTOQlYsEjn0uL/OF3RgvSblkRHhtMjSn6+qc=;
 b=EgUsxIU1t5LX9byIudyOQmso0h5c0rPqG72NXTO7nIqGOLDJKp8BEJzz4kWOaPdMy1KF
 GoZ21weU79hUZcFVVMzEkFni2jB/dn6PMH8eGc0F5hn4HLxpe7bkaetLPOjzeykNERu+
 cGFMYZ2oo6mJ8TWcRPdrmfgSnNrMHJ26h1NZzCJl6jtOYypgCerc4D3NNEtes8BFngsn
 NCiZeRAbrxZ2qwyB4Jl5ONnBD6ULk9QaLV44O3diHbiReLrReAv32fuSLJcSWVF6kEN/
 d3WtHSjn2w6YUHwDkhPymOeUbEwVMb+6rY+VLzik7MnyUW/8+e6muAtGYCLdClTn9jEg KA== 
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3yjbsq1fxx-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 05 Jun 2024 14:45:20 +0000
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 455EKv6A025047; Wed, 5 Jun 2024 14:45:19 GMT
Received: from nam11-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam11lp2168.outbound.protection.outlook.com [104.47.58.168])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3ygrta4vre-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 05 Jun 2024 14:45:19 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=c1r17IrsUs5gTRm/d48JFRhpki8syjDFCXj5V85z1fYgDOOeY9Z9nWk1ZmXCFLZexWzp9Ipf4HLHquz/6BqPrcdOqo60qyiXNqf02PHsntxGFqW5XcRNLBWt5wwZ+KU9THI+I6Qdjtv3G8wL82g77RbcUKvWgxA+bLQgTqDK5pG+di3rL6gVzrHYXjg26ApOIe2EkDgg5kPN73x5LOt/OrCPcdSWlBvOGuInZwzYcgkOHvm2j9XsK7yk5lQbJuBX3cZtC+KJUeHApflaw6XCsG+xREzf9Cd8e/NfrHbfhelq9gFATS3TnquGUunSgJz5BzfdeJvUjYkw8aAPNMdoLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cS5czD9ZTOQlYsEjn0uL/OF3RgvSblkRHhtMjSn6+qc=;
 b=BVVCsomFnNpx01FdWVAM5YqX2N7baistmz2+2KOk3K6EMrnNa4jwgluGT84NFU0JKCE6biWlY6/cp92GKVrDqMko1pVAaKDhliEU1xeYV9HnqHKoTHWQCTDVbuDlLZJo0OxNKWvgYVUOuiwshSpGVzkGN7J2fcetUSt2fnFFmufA/CFBAHmytCZ/kUo7XQUZmapu75IAlNMWKosiaSb31vNYwe0/Lqv7CnJr8ctocbGjanLuZQW2i92RpV3bnzJ7n3+Y6MPXKUyv8j/ZTckvyVySneqk7t8U+6Dpi2k8yiT4EEQJq6YMQS3TsNXoofvJJzczsOYTe6bp3Od7bBcoRw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cS5czD9ZTOQlYsEjn0uL/OF3RgvSblkRHhtMjSn6+qc=;
 b=raaxIzMekAdsgiz9EDENvd+rubpjYkCY6yqNa/xlly4/t4lbxX5tdvohoDFDV4XR4KBgKxLs0KwxR2SdIxYLmWjMmLyfTP4bCf7zr1PWb+JkHgDPlK39Sw84O/x2ABKRLAo7y/hIfkNgsSHVAuLZWQq/D+Q+qpDdLIP6vbQ3aoE=
Received: from LV8PR10MB7920.namprd10.prod.outlook.com (2603:10b6:408:1fd::10)
 by BL3PR10MB6258.namprd10.prod.outlook.com (2603:10b6:208:38d::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.7633.24; Wed, 5 Jun
 2024 14:45:16 +0000
Received: from LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::c7d2:7ee3:c9c8:296e]) by LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::c7d2:7ee3:c9c8:296e%4]) with mapi id 15.20.7633.021; Wed, 5 Jun 2024
 14:45:16 +0000
Date: Wed, 5 Jun 2024 16:45:07 +0200
To: Gary Lin <glin@suse.com>
Subject: Re: [PATCH v16 01/20] posix_wrap: tweaks in preparation for libtasn1
Message-ID: <ZmB58x7S+QNt54tZ@tomti.i.net-space.pl>
References: <20240515050712.21495-1-glin@suse.com>
 <20240515050712.21495-2-glin@suse.com>
Content-Disposition: inline
In-Reply-To: <20240515050712.21495-2-glin@suse.com>
X-ClientProxiedBy: WA2P291CA0027.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1f::18) To LV8PR10MB7920.namprd10.prod.outlook.com
 (2603:10b6:408:1fd::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR10MB7920:EE_|BL3PR10MB6258:EE_
X-MS-Office365-Filtering-Correlation-Id: c00e67a1-b3ec-438c-bfba-08dc856e1d2b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230031|1800799015|7416005|376005|366007;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?PHbt0jOO0roHsG7+COkbHuWY6H8ttEt37/ErqVEcF0GVGhNcAILgwc2Ul41n?=
 =?us-ascii?Q?FsdDcv8+4UQ1CrOBWLsXkOjKbGHwXnfLEzWg7QPMj9BG84DBNlVomT+vRVRl?=
 =?us-ascii?Q?OV9GjAv8jz15GmDY0eqzTlsklNSGlNmwmnfhpXY2IZEVFQfaTJuf8dZUKvmo?=
 =?us-ascii?Q?UlooP0VoW2rWR0RmaDHpVUtVSv5tfLx+J0EquCE9R4dvPkmnKF6jyFVJvQjl?=
 =?us-ascii?Q?isIbNBX2WDhKzD/lUapUFezHyXYIfra41YYqNsmsExr6VGbbT1tF17N8br8m?=
 =?us-ascii?Q?pN0ziIe+rPkNtEzfXb3GoBRBGSWnQDuP/mJmUqR/Ua+ui114B2toskioWA0x?=
 =?us-ascii?Q?hxktnOuSerS2gdbKuz/RKanglVIC9LqFnh/LgwwIaHK+vdJEx01CrZtuDsPP?=
 =?us-ascii?Q?Hnl44eUPLM5veGb/GP0uyFyGPeqnMBWnR1dXkMSWulGi4KleDhOd3roUfHO1?=
 =?us-ascii?Q?rBebfYJJeo/D3XR04yxIizoikNCAGAhoikWnjQNMq9CinguukxlTFUTDmf2/?=
 =?us-ascii?Q?kLAUuPlBwZDOIRTTpXnLj3Z+iWLMSQkRy8Z89LgNu2Kc5xfgoyFXagbNyM60?=
 =?us-ascii?Q?YiiGGI+vP5cW2ZILuTadovCpwSyXkPVTZtr7E6H/zrJbR/0nQlk4ZQANnnqA?=
 =?us-ascii?Q?LJ4aZ/5zTuqiHp6nKlxlBu5nYV1H1XDBVpaUbKUBcyxF/5aYxZhtz0ejipcc?=
 =?us-ascii?Q?5AkHVxntNtzBkbak0NZX8NawlG1t89pcEpwYuc7jPVMD+Fyg6P66oT5FIXQH?=
 =?us-ascii?Q?qXzNSHv7NBow0GUVC+61AqZjNUGpw5GPNsNdg8VeAhdDr3zrl8cXWHCPOI/K?=
 =?us-ascii?Q?63Lq2ABPGy/RE1LpxTqVDkJ8nTHOVNnUMWemUn5F/KLuMXmajEI4fQYhQMt0?=
 =?us-ascii?Q?iOTE8Y9iE0ApRDAgcuMZr0lJMXsnFJfivUB+9CEN71pVjw4OFgu+wq0YIX4x?=
 =?us-ascii?Q?UCbs1xbknk0vg68KgDcy+IxNzKUP/PxLjfKDPk91JKRSFaAWEu5z5PV3bdnV?=
 =?us-ascii?Q?93vg8CV+mgYBUBvJVrSFpjN9fKfBvE3w2gK3EeWhT3XkdhIp9BGbkTI3749B?=
 =?us-ascii?Q?CiJWtbWIAHDpiXtt+vapqHZ9Gnjh3r7WGTRuZvbGHXttpBt39SwAlhPGNg6r?=
 =?us-ascii?Q?zKi3JHR9WvKIJxS9bvvkNoV0f+bN2lBqVMtCQ+Ze3duAMdhE0ywfKNE8Mw9h?=
 =?us-ascii?Q?BHraCWDMgtG6pfFqXhdot+p+9DOGlpzLsz2ouaTdHp0QUmPDkhYjI+wpHDEX?=
 =?us-ascii?Q?FT2l/5jd+FC1h8td2VnVK8HqOd0bFT8wjWlWJtfEuz7k2CyD0RJZwoiWSyOX?=
 =?us-ascii?Q?vuY=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8PR10MB7920.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230031)(1800799015)(7416005)(376005)(366007); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?XVEVrEUtd31vet0jFUEfiUFn8g8XhVGDwiCKoBBPAVzgMKIxMLKEyHBdmT6P?=
 =?us-ascii?Q?CZiYyf9NOADs+OktxJgr575WWkr2Uy2Q2Hy/V4Md7a9btmy7naWIrgjOiYbA?=
 =?us-ascii?Q?3LLp0HR0618Zz8f0kebH0SsfypCMvnHiI/gt7n5pmSz8BOT0djJRDCuiy4Vy?=
 =?us-ascii?Q?dVw/OMDnWWjIRB2t4ETBl+/VBMCbBA4eemfbbuf8mdtys1Pb5uWtGmzbA6Le?=
 =?us-ascii?Q?VUdtQu54/f9rm2nul+My9BJ+N1HYwEVAkZ2MnsVd9G1UjGUgavL01387gEs1?=
 =?us-ascii?Q?HmrwFEWz8eY79yfFSVQ8yCePtrNRcGZt36G2gF5ZeXNm4ECauW2DED2+6gn6?=
 =?us-ascii?Q?wfuQ2O1+v+g0EQVG7vJirWzBrPCx4sd0XvFYrxjjpig9vQt8H8XyuFRl55nb?=
 =?us-ascii?Q?DofNYhL8+1/N/0Osm8QmXKENSybn5ATg9fysmqoMq50HJq+lJ3MTCWaQzj4v?=
 =?us-ascii?Q?d08k4zqleYJjdTB4drQ8tB7kFCqULmWidV6aAa+QGU9D9QNiz/SiSawIj5+K?=
 =?us-ascii?Q?zSB/at+iDkJglbwULIvvv42Svs6Acr53IenspqRWLcvMCfzbKiuc+cTjz9Cc?=
 =?us-ascii?Q?p47/9V7YD+12A5m9jq55svG4NiFLTl+U/It9rsdBeoCNHgPr+8KUh2wkArUc?=
 =?us-ascii?Q?iwH4yykWla/vUsQl98xJKNwZdFb4WigqzmmYLbI7MIpaET7OeDgiqa3j5bt1?=
 =?us-ascii?Q?0zHFcyDZ54jRCeXX+Cwh75JMKjM3HBwF6uNTpPu6uZq5vLF2bKbWSx4dUQJS?=
 =?us-ascii?Q?cFE5iy/FfFU9ASCl5a2IEBeYbjpKVcR+OXijGptqq+G/3dC/6wcaTrCh4SU6?=
 =?us-ascii?Q?RbzbUnWQXOdQ2GAEjpz4TunffASWg+ZSfgdRoA5/84uOkEgSrbuRT0/LNmoj?=
 =?us-ascii?Q?6/9H6JLoXjaI6QWYdWp5cvPlMaTNwDf4OS5wxsybi7zxnycTSqTYfCoF3G7X?=
 =?us-ascii?Q?I0KH3IN10e+rxvXbyZyURjm9FsCG7GEb13X0CQh299XEp2ssHTyfPmw96Jkm?=
 =?us-ascii?Q?5BDngl6hfjXL6ekwB+CBaXYpb2Ck1K+NpbUsCIQ4x1eXZOxpS2RQbHBKERwf?=
 =?us-ascii?Q?Obc5sgJy6nxkNGcid77QFoQNPV20rDjpiZIn+HCkRNXcEX4aD6ukFGURJ8kw?=
 =?us-ascii?Q?yZ7+AvrD/hPHpM7IMN5/W6+wElJs+ndht3cdE5r3iNLNWphKcriGvybiLHXo?=
 =?us-ascii?Q?68bUhVP1MKBp5YDpOi95aLqNEXpXJfHGDwahNHK0JtSuj6MgWrLpObESP92u?=
 =?us-ascii?Q?eSXgYrDrPh4Ch3vHneyCMobRCWNLCfpaPDTF/FTb2847S7B1AOC3UeYlz87C?=
 =?us-ascii?Q?aVPtNT7Q8LQRNLdKkz/8JGA01YWKHFRgi6ZSQ5Y5owqpYlVsaxHsgOEXpxn4?=
 =?us-ascii?Q?xo5ZnxYeD5SG6boUO66zm+ruF/BinJhpbmK9bjzCfoQvu+YcIhlK2s5uU8Ou?=
 =?us-ascii?Q?25lzaJcWTVn/BO9MlLhMDv3wpfp126Mh9L/UUvyEr8fiuKKuCPqDAfJtqhjD?=
 =?us-ascii?Q?WeDwe33fdVTx+1FbqjNz2Z4JiZXwebdiMOxjG+YaYKWgcZflyTok3VWfvdCc?=
 =?us-ascii?Q?jLAT2HBS7MKuiAymJMUe6fC5bEtMAdNeG70FXIs4?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: lN6JVL2KvKfl9vXUMhySix9RObxG5L4F86Ed2u3IXI24mJn37xKwpfc5rsXchqHaukxtipC8d4n2Al5JJhgvivFB4GKcjuhBmRRsLptOFgBQur6Y4gSrHolm910MBm/w+vvxpCWDpA9iyqS8dsouF84Z62BCtqtY76HwKy2QwDEuPgHWN0BftDXJX6roXE4n58zlXgcKLbmArw6RZl0WBO1RXJxazlwuHRuxysAHr2MGoyOHzSpLEiR6jIQuMa57zEcALxkhVteMq8Z/Iq4GuZ8+kmM+rzpc0yJRqg2Z4F7dUrbz8KZt3am7ns553afnIOXzPvFvu9lWg7SCPDO56b566qotDHRIXek37fhE2126mXDG2FcTA/EHV+nIORBtArY5sLYbJlepT56htarsl3W1fTkCeeGzgJ51UwHqiS1LCJ312BUmEvmvFOrO7qp96j8P6DsDy6euohEFAuDd3FamrUQPaFtHRXmusNHpp3Sgnk+XEWFVtDQxeh7Dncro1FrqizkjqwIvvgtklPW+NC2I+Ys9/e85NTUpZO4Z2BuEL7DU8xN2MtDGnvQlADrlI46x80f+U7ymfNPMb2Jwn6PX0i7XcDpvBOsyJ2NDTM0=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c00e67a1-b3ec-438c-bfba-08dc856e1d2b
X-MS-Exchange-CrossTenant-AuthSource: LV8PR10MB7920.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Jun 2024 14:45:16.3230 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8d/Kc9srONlzVCNiEfHqtzpLvvqkrAuV5FZgVcS+To86NILGcxBTjr4dEYJLwh2N9RRKcDnxlKRuWHqvWXv01g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR10MB6258
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1039,Hydra:6.0.680,FMLib:17.12.28.16
 definitions=2024-06-05_02,2024-06-05_02,2024-05-17_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 bulkscore=0 spamscore=0
 adultscore=0 suspectscore=0 malwarescore=0 mlxscore=0 phishscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2405010000
 definitions=main-2406050111
X-Proofpoint-GUID: DJyidhf2PGyPT5LMYT31z1sY2UnD_8A5
X-Proofpoint-ORIG-GUID: DJyidhf2PGyPT5LMYT31z1sY2UnD_8A5
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
 The development of GNU GRUB <grub-devel@gnu.org>,
 Hernan Gatta <hegatta@linux.microsoft.com>, Daniel Axtens <dja@axtens.net>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 Vladimir Serbinenko <phcoder@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gV2VkLCBNYXkgMTUsIDIwMjQgYXQgMDE6MDY6NTNQTSArMDgwMCwgR2FyeSBMaW4gd3JvdGU6
Cj4gRnJvbTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+Cj4KPiAgLSBEZWZpbmUgU0la
RU9GX1VOU0lHTkVEX0xPTkdfSU5ULCBpdCdzIHRoZSBzYW1lIGFzCj4gICAgU0laRU9GX1VOU0lH
TkVEX0xPTkcuCj4KPiAgLSBEZWZpbmUgV09SRF9CSVQsIHRoZSBzaXplIGluIGJpdHMgb2YgYW4g
aW50LiBUaGlzIGlzIGEgZGVmaW5lZAo+ICAgIGluIHRoZSBTaW5nbGUgVW5peCBTcGVjaWZpY2F0
aW9uIGFuZCBpbiBnbnVsaWIncyBsaW1pdHMuaC4gZ251bGliCj4gICAgYXNzdW1lcyBpdCdzIDMy
IGJpdHMgb24gYWxsIG91ciBwbGF0Zm9ybXMsIGluY2x1ZGluZyA2NCBiaXQKPiAgICBwbGF0Zm9y
bXMsIHNvIHdlIGFsc28gdXNlIHRoYXQgdmFsdWUuCj4KPiAgLSBQcm92aWRlIHN0cnRvW3VdbFts
XSBwcmVwcm9jZXNzb3IgbWFjcm9zIHRoYXQgcmVzb2x2ZSB0bwo+ICAgIGdydWJfc3RydG9bdV1s
W2xdLiBUbyBhdm9pZCBnY3J5cHQgcmVkZWZpbmluZyBzdHJ0b3VsLCB3ZQo+ICAgIGFsc28gZGVm
aW5lIEhBVkVfU1RSVE9VTCBoZXJlLgo+Cj4gIC0gSW1wbGVtZW50IGMtY3R5cGUuaCBhbmQgdGhl
IGZ1bmN0aW9ucyBkZWZpbmVkIGluIHRoZSBoZWFkZXIuCj4KPiAgLSBJbXBsZW1lbnQgc3RybmNh
dCBpbiBzdHJpbmcuaC4KPgo+IENjOiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWls
LmNvbT4KPiBTaWduZWQtb2ZmLWJ5OiBEYW5pZWwgQXh0ZW5zIDxkamFAYXh0ZW5zLm5ldD4KPiBT
aWduZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KClJldmlld2VkLWJ5OiBEYW5p
ZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgoKQSBuaXQgYmVsb3cuLi4KCj4gZGlm
ZiAtLWdpdCBhL2dydWItY29yZS9saWIvcG9zaXhfd3JhcC9zdHJpbmcuaCBiL2dydWItY29yZS9s
aWIvcG9zaXhfd3JhcC9zdHJpbmcuaAo+IGluZGV4IDFhZGI0NTBiNS4uYjBjNTkyOGQyIDEwMDY0
NAo+IC0tLSBhL2dydWItY29yZS9saWIvcG9zaXhfd3JhcC9zdHJpbmcuaAo+ICsrKyBiL2dydWIt
Y29yZS9saWIvcG9zaXhfd3JhcC9zdHJpbmcuaAo+IEBAIC04NCw2ICs4NCwyNyBAQCBtZW1jaHIg
KGNvbnN0IHZvaWQgKnMsIGludCBjLCBncnViX3NpemVfdCBuKQo+ICAgIHJldHVybiBncnViX21l
bWNociAocywgYywgbik7Cj4gIH0KPgo+ICtzdGF0aWMgaW5saW5lIGNoYXIgKgo+ICtzdHJuY2F0
KGNoYXIgKmRlc3QsIGNvbnN0IGNoYXIgKnNyYywgZ3J1Yl9zaXplX3QgbikKCk1pc3Npbmcgc3Bh
Y2UgYmVmb3JlICIoIi4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3Jn
Cmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
