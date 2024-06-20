Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6095AC27C79
	for <grub-devel@archiver.kernel.org>; Thu, 20 Jun 2024 18:31:20 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sKMYj-0005zc-MK; Thu, 20 Jun 2024 14:30:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1sKMYf-0005ux-Oj
 for grub-devel@gnu.org; Thu, 20 Jun 2024 14:30:53 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1sKMYc-000399-Hy
 for grub-devel@gnu.org; Thu, 20 Jun 2024 14:30:53 -0400
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 45KHAdv4001379;
 Thu, 20 Jun 2024 18:30:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 date:from:to:cc:subject:message-id:references:content-type
 :in-reply-to:mime-version; s=corp-2023-11-20; bh=57u853vUGmjWqRb
 1M1WYU2LrgynGV11u4jIltc5XER4=; b=PQfEqreMMTaZgIZbXlYr2pqBcyYFMwa
 x8ueGF/Q81BLY0J5LveJ2DtQ+VPs3QUEpJ81icL3dx3N6/1l3UuHqwiy8WuBhrXk
 Vu8nNe7NtLa0JGIW/Qi5D/kfEQtPXqZFx0NYB50iYfEZ3o6jxY3EhHmdMZtXbiOo
 yVjVHEFUUpLOmXItdaR7wwCgCxzo1uWiZqXAd0mZR9axECjiv4oWzrzBmBf0npU8
 d8nAFyNQPvavlTXIMGbwiMuMfV4XkHZmm/O9r1aRk+DP8wVos1yDsA/jPCGR4has
 2ov72Zfyz6cN0d0QjRVP96vLHc8fXYi6BzhNMjlGenueR2vBsofXi1A==
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3yvrkd0546-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 20 Jun 2024 18:30:45 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 45KHErHt019996; Thu, 20 Jun 2024 18:30:45 GMT
Received: from nam04-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam04lp2041.outbound.protection.outlook.com [104.47.73.41])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3yvrn9auyg-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 20 Jun 2024 18:30:45 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=HM8/KA25qhpyLXHXfArpcco3Gupv7DE8wu8Wq3HscGBrTZt7mGv2SUU73QI6aiIc5Hhj/juVdJmVTZp3rW7TIg9DaXJG94aIc8a2BcP2Pkv0jyJA5In55AHBtqHVeOJy0ugO3XlQowATaCiQS4jCTQKc5yF/w8eeXlcbyY+3zo1hMXECR/OEUWZUVZoeQ2mSRoHUqIO6WC6Snn3FylexLWTE3vblHf91iefTvXvG3+XTK84/AQVqt+5hfpCGism3fyWeOb1CVcjybo9B6x6KJuMfalN//fZz6vwp9eITY+ZdPaCtAJz1LsoD7Whr6fGwykbrC5o1R4/KSD4+LEQnOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=57u853vUGmjWqRb1M1WYU2LrgynGV11u4jIltc5XER4=;
 b=jX7A/6tXSrCNkTVV9aw1ZQL3gyP2qsFobmgJLhmxAEdTdx+r4o9zMTWwCZJjnf2NVIZdDCX9jqn50doIMjI28FdUcu12Al/fRO1ouizZsHURVVtluvIQDYLaqvl1kM8KxEj3EGh7DGJB4wAyvBVjv0Lv9Fg54WybLY0rPtc7ZA9abOx9Ug+8+rGTWbF05herbxEqsLfl8M3dfZ4M8CXQY+8d0kCLruYf+r4W+Zs1qTeTUEfXh8ZtdSB7g1RuWlpQYVnpq1Ql6EnWJS3dW+UzKL5o+/nRXJVoWzMgT8TY14cppwX2FAtXnl8ywHU4pX45MwTfC9lCv+K3sACRJZyn4A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=57u853vUGmjWqRb1M1WYU2LrgynGV11u4jIltc5XER4=;
 b=tCWyQa4bcjwM6/MMtVJC2aBxsEevemFYfQqmpA4tqqr/eu/1LXynCzyfsYDDdqF+Xg0xa+q6Q1Xj7nm7pFUVraKfGDzpc+h1eZlhC7wXVvy7CQ3QYF6mx3W/VsesCRvadPM8luNa1SGR6MZ3g5aCl6YihbR8ijxZBYLytOvOmdI=
Received: from LV8PR10MB7920.namprd10.prod.outlook.com (2603:10b6:408:1fd::10)
 by LV8PR10MB7845.namprd10.prod.outlook.com (2603:10b6:408:1e5::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.7698.19; Thu, 20 Jun
 2024 18:30:42 +0000
Received: from LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::c7d2:7ee3:c9c8:296e]) by LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::c7d2:7ee3:c9c8:296e%4]) with mapi id 15.20.7677.030; Thu, 20 Jun 2024
 18:30:42 +0000
Date: Thu, 20 Jun 2024 20:30:37 +0200
To: Gary Lin <glin@suse.com>
Subject: Re: [PATCH v17 10/20] tpm2: Add TPM Software Stack (TSS)
Message-ID: <ZnR1TW5jkYZgvBd6@tomti.i.net-space.pl>
References: <20240614064553.21614-1-glin@suse.com>
 <20240614064553.21614-11-glin@suse.com>
 <ZnGL24nkyEPTBRNI@tomti.i.net-space.pl>
 <20240619064113.aor5ubaibsgdj23s@GaryLaptop>
 <ZnLlf47yM8b9r+1B@tomti.i.net-space.pl>
 <20240620061302.xmyv3xnyb44nh7g5@GaryLaptop>
Content-Disposition: inline
In-Reply-To: <20240620061302.xmyv3xnyb44nh7g5@GaryLaptop>
X-ClientProxiedBy: WA2P291CA0003.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1e::7) To LV8PR10MB7920.namprd10.prod.outlook.com
 (2603:10b6:408:1fd::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR10MB7920:EE_|LV8PR10MB7845:EE_
X-MS-Office365-Filtering-Correlation-Id: dca9ef63-48f9-4e29-7735-08dc915717bd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230037|366013|7416011|376011|1800799021;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?hj8NhA2W/ACRaNW7KnjXXF6fs2KnKZYeuhXgFoyEyt3EiujmENwPYhZu9NH3?=
 =?us-ascii?Q?0rgF2cOVWMbKjRakEgtFYs4SJW9njEmMD6cejZxKqbcpMQcasFHY5Bk1Ns+v?=
 =?us-ascii?Q?WX5NIhz/sLWQHoSbCRmCscJT6O8oabBlNVibH+z7esQU0ZEvp2rmkzAwrLqa?=
 =?us-ascii?Q?P0vq9uekaMqBOpGkP8Msn2Bp+m9a6NVrcFJVvOgoswBnptEMoHM+gFR2gEao?=
 =?us-ascii?Q?bgSRqgSDpxxAdUsu8bHKaNYYCjN5kVDGbFrGd3sBhxzAoKTr10RTOjK9Ye5P?=
 =?us-ascii?Q?FeHZbitOlTxZGF7sfk7ShSIHyi4j9qqMQD4/eQj8sTdmQuxZ9mVVyJW2Y436?=
 =?us-ascii?Q?89e2Ac3PF049L+/K79iKUAOA4wXuae3RnpmTCYdcU6kcd4adDKqseQksp56J?=
 =?us-ascii?Q?bTW9qbwYdXSuyWCcZFtKUch0arDNm+cDAOxye8M+uFtDMSbcF0i8eBS1YG5j?=
 =?us-ascii?Q?0qwPqr6PLclENK88VtErJ8LZJA3h+9hA6A9XsGcSyE5iulMfEuxhZ6J3hcrg?=
 =?us-ascii?Q?ufFhdeT9C23+5As2DizRQaUWLztTr4IC09XtbouRxOEppXvAkSkeZmimVxSs?=
 =?us-ascii?Q?b902xp/VxZQk0Z1h8gaS+smptAEYGpS0JOD6Vj4vraHfdCZ6uHpdS2hlekTG?=
 =?us-ascii?Q?bi3XK5eA8R44rnfAiHFCHMy+LHXi/Y7wZ5CMUI4u8wAVQdQzzYNhcTVhFH7U?=
 =?us-ascii?Q?OGTi7FEokvsXhSQAgS0g9/0QEoC3OhSVdRj5voyqteP7RsyngQaGJaLXO5sa?=
 =?us-ascii?Q?UQAE9imsSL4+uO8Lp+5oJUo7O1bB+KNjhcXA0JWRV0ue6k2vFTn5s0iajNnh?=
 =?us-ascii?Q?HrlmUHsGA2bf/L0SrYGYmNXnjndwKtkNuZ4ifB0M5LRhRcrX9fHtWBsH+Zcz?=
 =?us-ascii?Q?8j7sKxsRBg9RWXPtQ4k3ex4ia5KTt7EdolR6k3W09KtvRA2m/am2XFsK6UwX?=
 =?us-ascii?Q?hdF6IwkrqhKkDfYbn/0FeHtLMvMgJI3oH9rIPaewA/jKj4FP7J6094i9i2TZ?=
 =?us-ascii?Q?qwCdB8p3eY1vGbDYYuT5O+MEvPjlS/1DyijwOimgIEFtV+cXZQq2oncApx0A?=
 =?us-ascii?Q?9q+vf7ycARFPJ0wT73sjDoDynEDtmq+oxEqvVPNrg3xivmIjc09/oKa2i+Mg?=
 =?us-ascii?Q?502vQZdM/hCUjgPvztFqhkn7zJ1eqMCBD35HbUzdryBMdXFUzKBqWjRQl8Kp?=
 =?us-ascii?Q?DYyyKShWZXurTmrPeG7EmQTWgYGB+ith3SFWqnOJWIyXbwWdqEBKm9rvGnqw?=
 =?us-ascii?Q?0V2PTnNpETbRvRV++guP?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8PR10MB7920.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230037)(366013)(7416011)(376011)(1800799021); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?fhqNX5HIYXICh4Y0WjtQq3IJDd6moqnOqvygozpdNuVOe401y0IOqjtsgXna?=
 =?us-ascii?Q?1XZjyicBy0DcvzwtSNYMr8Zyaz3auW/hs4b6PEfubF+Li9yhxOpBZUh5c2vf?=
 =?us-ascii?Q?9JnLa1vu6G5Ul/nfpI2c4ElqmusqJ0U8lBTtbxH11rc92jiMpxOrPajs7Cq5?=
 =?us-ascii?Q?a/0D+ZbYrZUHwYxhfxn5zTE0Y8EHH3qNQYSj0P2tTaqzPVGN59deLn03Iogc?=
 =?us-ascii?Q?Em0uZNIJarAWwNIpSMjf094ZswtEVZUYQe9Re7uUXpdOkwCqsdvqlkjJU5Ep?=
 =?us-ascii?Q?9c77Sp/YQ/wuc9ea/cqb9HfQ3yiCBzsug0bikkqMafIdEiITGbsgy93iFxkh?=
 =?us-ascii?Q?xfaVtje5F+5g8h81Gn3r+L+WPdGx98ORsse/F0Pv2Ls9Oe3fDqdIGWENeKTn?=
 =?us-ascii?Q?4yGOO86A93Xc7ChjKJ3LNtCVGOCk/paZOv4RtrvD43JckwcxXv1V3c741Lzq?=
 =?us-ascii?Q?syXIpaa489VI4AkV7f8RYdYCx1HDwny0lml7GkaKJRB3wmR1XQgtVsT7ha+c?=
 =?us-ascii?Q?0MkIrStCMYyvkQUYsgq7tGPz8Scj7nnPwATkSjqqxk0uehFWaGA/auu/Fo+e?=
 =?us-ascii?Q?EwfON6p4jdsQUvXHE1Qa05kXdrl+gZkgB7/RYjDtCiyd/SbrhYaaVoZS3BpT?=
 =?us-ascii?Q?6PdBpX4IxQdYzBImT3U7WrqFxpO34yqe0ybTPBDTxQRi5a8seYTV6zLDQTi5?=
 =?us-ascii?Q?JbEV12rRZ9b2tceR5aJOM9373X8jdm3z+ksTX6mxNYs6MyTuogW/NFxRlLSj?=
 =?us-ascii?Q?f8HJJ+GjHlAlgWTtbwFuGGHa/42gRdbC2omrgg5BLKZvk/AuuwlMxGoZvLta?=
 =?us-ascii?Q?MaWiqZ/0NUeOKcuVUSijpv//MICOCSafXmiU4WcKXZD37NQrl21JOVB6alYo?=
 =?us-ascii?Q?t32vrAcWAG5t8b8dcijQfkjKk991ENtENf2oYZ8Mbs52bLhEYcZJpzEm1uGq?=
 =?us-ascii?Q?J0yLsbA4z7i5lj6N4L/v7nFDWnje7tKiFQqURvgJSDDpwjjXcmy+HroWdCLm?=
 =?us-ascii?Q?ZnI6nSWRaryBMmrQZuD8WYdgue/hdBQR636apdtgdye2VZhOvDAzDN7Bie1Y?=
 =?us-ascii?Q?0iWHn7Qhalos9ibpXvpCy8bvNzRJgvFebDI9ZgMojjRqFaOdBpB8zyusdDGG?=
 =?us-ascii?Q?DQ5HXXojOAe7qyazgry1jYfoyDGN1YmuIo/hup8CPiYnLqTxyKU1xOrWOfBU?=
 =?us-ascii?Q?FNFnpqF0PjVB1EIDEoSPYU13CyRIqAClEp9sHofSx43P7swIXVwWO/0f0IEi?=
 =?us-ascii?Q?f2twQdpFjy5uA+N4Q7V4DO/+InQp5a/tESQgCL1L1cUdDzgXB8sqhVYq/GI/?=
 =?us-ascii?Q?Z/ledPiI0ko5ITPoWn1Cc3u/uOusQeBVQ87prKl/9Uq9mF1xXJobXY0psaOp?=
 =?us-ascii?Q?kfyuHYItdSANgAPVpnM2gbEDW2l1blZCrJeDlOqcffaSuYfEDn3KuDdnL7T5?=
 =?us-ascii?Q?pTibnuCuV5c9GqyhRlkDdZGBAkn7fIqMSGVXmCcdkSwJsL2PaLiPZtJYn2yW?=
 =?us-ascii?Q?GuDU9SqngLfsYQTr9w00Kp/23XO99XJKLU1myPvvpdAsp9MF/2fkMDsZbXH5?=
 =?us-ascii?Q?L2wXcZSpyr6MQDuVMvUM9y5iFXbDkdyNR/ipaYs1?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: q2mbxqAlF+vyrHz2nNufJgtEpbMK0altjTqBvqLL9OJrmI43ejFyNqmyuXFk5EdqCChUD0gqNAy1hBrzet+4H5PGxKw+B0Xd+Hj4SY/F5/uEHrE3S+L2rlWr8JD4Ichr8TPF/hWdT/QBHV4Qv+A56EQCLNIxwRMoVe4hUap31iu5okedZyetvMYx7uw9d8LkN+2p0ZltQ78eI/QByxRwZgh1VvDMoiEtw/LE4GVJFI9jFJkHhO+qO1NsaQ1iSL1znj9ZxD2o2q0HBePITO0KckPNI4FCl6EBR2SFAXoUeVuIAvicZIFqd/GBJqyzqFHuH1aCevfBS0/d8qCDtxhNNe+knvqI4UEIE3yRn+NgBrb2qrLzUzKuT9G6fNED+m8RV851xfapdj1e0/XvJlJElQkMnZj/eb19oRe8mrVw46zIxJuVke2+as5e5baEjbeclFKI11Ox/1lB7b6aLf2Sb/0SlVa5qlfAG6j7qQxeARPuNTNG5GohYCeK+jJmnUd9m9NkcHGO9Totke6peC1X9onRhAvzZoDPp7X/E/HwJwPksJFNlNxKuut9UH5no7e6ICZf1Fa0/CFGkMXlLgvSO9nREUPTQT+LSrvTQMUoMVg=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dca9ef63-48f9-4e29-7735-08dc915717bd
X-MS-Exchange-CrossTenant-AuthSource: LV8PR10MB7920.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 20 Jun 2024 18:30:42.7848 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1BcbYX2y7gH8d96Dir5Zv3LIIdidtglRZOHQQbJ8Dcc+vMtzqh2xgHLEThzefo3RjJJ5MxczkKHuhoYJdtHWTw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR10MB7845
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1039,Hydra:6.0.680,FMLib:17.12.28.16
 definitions=2024-06-20_08,2024-06-20_04,2024-05-17_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 adultscore=0 bulkscore=0
 phishscore=0 spamscore=0 mlxscore=0 mlxlogscore=999 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2406180000
 definitions=main-2406200134
X-Proofpoint-GUID: tch3jby-QdBGzil95Om7qsHbXp47E-uK
X-Proofpoint-ORIG-GUID: tch3jby-QdBGzil95Om7qsHbXp47E-uK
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
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVGh1LCBKdW4gMjAsIDIwMjQgYXQgMDI6MTM6MDJQTSArMDgwMCwgR2FyeSBMaW4gd3JvdGU6
Cj4gT24gV2VkLCBKdW4gMTksIDIwMjQgYXQgMDQ6MDQ6NDdQTSArMDIwMCwgRGFuaWVsIEtpcGVy
IHdyb3RlOgo+ID4gT24gV2VkLCBKdW4gMTksIDIwMjQgYXQgMDI6NDE6MTNQTSArMDgwMCwgR2Fy
eSBMaW4gd3JvdGU6Cj4gPiA+IE9uIFR1ZSwgSnVuIDE4LCAyMDI0IGF0IDAzOjMwOjAzUE0gKzAy
MDAsIERhbmllbCBLaXBlciB3cm90ZToKPiA+ID4gPiBPbiBGcmksIEp1biAxNCwgMjAyNCBhdCAw
Mjo0NTo0M1BNICswODAwLCBHYXJ5IExpbiB3cm90ZToKPiA+ID4gPiA+IEZyb206IEhlcm5hbiBH
YXR0YSA8aGVnYXR0YUBsaW51eC5taWNyb3NvZnQuY29tPgo+ID4gPiA+ID4KPiA+ID4gPiA+IEEg
VHJ1c3RlZCBQbGF0Zm9ybSBNb2R1bGUgKFRQTSkgU29mdHdhcmUgU3RhY2sgKFRTUykgcHJvdmlk
ZXMgbG9naWMgdG8KPiA+ID4gPiA+IGNvbXBvc2UgYW5kIHN1Ym1pdCBUUE0gY29tbWFuZHMgYW5k
IHBhcnNlIHJlcG9uc2VzLgo+ID4gPiA+ID4KPiA+ID4gPiA+IEEgbGltaXRlZCBudW1iZXIgb2Yg
VFBNIGNvbW1hbmRzIG1heSBiZSBhY2Nlc3NlZCB2aWEgdGhlIEVGSSBUQ0cyCj4gPiA+ID4gPiBw
cm90b2NvbC4gVGhpcyBwcm90b2NvbCBleHBvc2VzIGZ1bmN0aW9uYWxpdHkgdGhhdCBpcyBwcmlt
YXJpbHkgZ2VhcmVkCj4gPiA+ID4gPiB0b3dhcmQgVFBNIHVzYWdlIHdpdGhpbiB0aGUgY29udGV4
dCBvZiBTZWN1cmUgQm9vdC4gRm9yIGFsbCBvdGhlciBUUE0KPiA+ID4gPiA+IGNvbW1hbmRzLCBo
b3dldmVyLCBzdWNoIGFzIHNlYWxpbmcgYW5kIHVuc2VhbGluZywgdGhpcyBwcm90b2NvbCBkb2Vz
IG5vdAo+ID4gPiA+ID4gcHJvdmlkZSBhbnkgaGVscCwgd2l0aCB0aGUgZXhjZXB0aW9uIG9mIHBh
c3N0aHJvdWdoIGNvbW1hbmQgc3VibWlzc2lvbi4KPiA+ID4gPiA+Cj4gPiA+ID4gPiBUaGUgU3Vi
bWl0Q29tbWFuZCBtZXRob2QgYWxsb3dzIGEgY2FsbGVyIHRvIHNlbmQgcmF3IGNvbW1hbmRzIHRv
IHRoZQo+ID4gPiA+ID4gc3lzdGVtJ3MgVFBNIGFuZCB0byByZWNlaXZlIHRoZSBjb3JyZXNwb25k
aW5nIHJlc3BvbnNlLiBUaGVzZQo+ID4gPiA+ID4gY29tbWFuZC9yZXNwb25zZSBwYWlycyBhcmUg
Zm9ybWF0dGVkIHVzaW5nIHRoZSBUUE0gd2lyZSBwcm90b2NvbC4gVG8KPiA+ID4gPiA+IGNvbnN0
cnVjdCBjb21tYW5kcyBpbiB0aGlzIHdheSwgYW5kIHRvIHBhcnNlIHRoZSBUUE0ncyByZXNwb25z
ZSwgaXQgaXMKPiA+ID4gPiA+IG5lY2Vzc2FyeSB0bywgZmlyc3QsIHBvc3Nlc3Mga25vd2xlZGdl
IG9mIHRoZSB2YXJpb3VzIFRQTSBzdHJ1Y3R1cmVzLCBhbmQsCj4gPiA+ID4gPiBzZWNvbmQsIG9m
IHRoZSBUUE0gd2lyZSBwcm90b2NvbCBpdHNlbGYuCj4gPiA+ID4gPgo+ID4gPiA+ID4gQXMgc3Vj
aCwgdGhpcyBwYXRjaCBpbmNsdWRlcyBhIHNldCBvZiBoZWFkZXIgZmlsZXMgdGhhdCBkZWZpbmUg
dGhlCj4gPiA+ID4gPiBuZWNlc3NhcnkgVFBNIHN0cnVjdHVyZXMgYW5kIFRTUyBmdW5jdGlvbnMs
IGltcGxlbWVudGF0aW9ucyBvZiB2YXJpb3VzCj4gPiA+ID4gPiBUUE0yXyogZnVuY3Rpb25zIChp
bnZlbnRvcmllZCBiZWxvdyksIGFuZCBsb2dpYyB0byB3cml0ZSBhbmQgcmVhZCBjb21tYW5kCj4g
PiA+ID4gPiBhbmQgcmVzcG9uc2UgYnVmZmVycywgcmVzcGVjdGl2ZWx5LCB1c2luZyB0aGUgVFBN
IHdpcmUgcHJvdG9jb2wuCj4gPiA+ID4gPgo+ID4gPiA+ID4gRnVuY3Rpb25zOiBUUE0yX0NyZWF0
ZSwgVFBNMl9DcmVhdGVQcmltYXJ5LCBUUE0yX0V2aWN0Q29udHJvbCwKPiA+ID4gPiA+IFRQTTJf
Rmx1c2hDb250ZXh0LCBUUE0yX0xvYWQsIFRQTTJfUENSX1JlYWQsIFRQTTJfUG9saWN5R2V0RGln
ZXN0LAo+ID4gPiA+ID4gVFBNMl9Qb2xpY3lQQ1IsIFRQTTJfUmVhZFB1YmxpYywgVFBNMl9TdGFy
dEF1dGhTZXNzaW9uLCBUUE0yX1Vuc2VhbCwKPiA+ID4gPiA+IFRQTTJfTG9hZEV4dGVybmFsLCBU
UE0yX0hhc2gsIFRQTTJfVmVyaWZ5U2lnbmF0dXJlLAo+ID4gPiA+ID4gVFBNMl9Qb2xpY3lBdXRo
b3JpemUsIFRQTTJfVGVzdFBhcm1zCj4gPiA+ID4gPgo+ID4gPiA+ID4gU2lnbmVkLW9mZi1ieTog
SGVybmFuIEdhdHRhIDxoZWdhdHRhQGxpbnV4Lm1pY3Jvc29mdC5jb20+Cj4gPiA+ID4gPiBTaWdu
ZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KPiA+ID4gPiA+IFJldmlld2VkLWJ5
OiBTdGVmYW4gQmVyZ2VyIDxzdGVmYW5iQGxpbnV4LmlibS5jb20+Cj4gPiA+ID4gPiAtLS0KPiA+
ID4gPiA+ICBncnViLWNvcmUvdHBtMi9idWZmZXIuYyAgICAgICAgICAgICAgICB8ICAxNDUgKysr
Cj4gPiA+ID4gPiAgZ3J1Yi1jb3JlL3RwbTIvbXUuYyAgICAgICAgICAgICAgICAgICAgfCAxMTY4
ICsrKysrKysrKysrKysrKysrKysrKysrKwo+ID4gPiA+ID4gIGdydWItY29yZS90cG0yL3RjZzIu
YyAgICAgICAgICAgICAgICAgIHwgIDE0MyArKysKPiA+ID4gPiA+ICBncnViLWNvcmUvdHBtMi90
cG0yLmMgICAgICAgICAgICAgICAgICB8IDEwNDggKysrKysrKysrKysrKysrKysrKysrCj4gPiA+
ID4gPiAgaW5jbHVkZS9ncnViL3RwbTIvYnVmZmVyLmggICAgICAgICAgICAgfCAgIDY1ICsrCj4g
PiA+ID4gPiAgaW5jbHVkZS9ncnViL3RwbTIvaW50ZXJuYWwvZnVuY3Rpb25zLmggfCAgMTU2ICsr
KysKPiA+ID4gPiA+ICBpbmNsdWRlL2dydWIvdHBtMi9pbnRlcm5hbC9zdHJ1Y3RzLmggICB8ICA3
NjggKysrKysrKysrKysrKysrKwo+ID4gPiA+ID4gIGluY2x1ZGUvZ3J1Yi90cG0yL2ludGVybmFs
L3R5cGVzLmggICAgIHwgIDQwMyArKysrKysrKwo+ID4gPiA+ID4gIGluY2x1ZGUvZ3J1Yi90cG0y
L211LmggICAgICAgICAgICAgICAgIHwgIDM5NiArKysrKysrKwo+ID4gPiA+ID4gIGluY2x1ZGUv
Z3J1Yi90cG0yL3RjZzIuaCAgICAgICAgICAgICAgIHwgICAzNCArCj4gPiA+ID4gPiAgaW5jbHVk
ZS9ncnViL3RwbTIvdHBtMi5oICAgICAgICAgICAgICAgfCAgIDM0ICsKPiA+ID4gPiA+ICAxMSBm
aWxlcyBjaGFuZ2VkLCA0MzYwIGluc2VydGlvbnMoKykKPiA+ID4gPiA+ICBjcmVhdGUgbW9kZSAx
MDA2NDQgZ3J1Yi1jb3JlL3RwbTIvYnVmZmVyLmMKPiA+ID4gPiA+ICBjcmVhdGUgbW9kZSAxMDA2
NDQgZ3J1Yi1jb3JlL3RwbTIvbXUuYwo+ID4gPiA+ID4gIGNyZWF0ZSBtb2RlIDEwMDY0NCBncnVi
LWNvcmUvdHBtMi90Y2cyLmMKPiA+ID4gPiA+ICBjcmVhdGUgbW9kZSAxMDA2NDQgZ3J1Yi1jb3Jl
L3RwbTIvdHBtMi5jCj4gPiA+ID4gPiAgY3JlYXRlIG1vZGUgMTAwNjQ0IGluY2x1ZGUvZ3J1Yi90
cG0yL2J1ZmZlci5oCj4gPiA+ID4gPiAgY3JlYXRlIG1vZGUgMTAwNjQ0IGluY2x1ZGUvZ3J1Yi90
cG0yL2ludGVybmFsL2Z1bmN0aW9ucy5oCj4gPiA+ID4gPiAgY3JlYXRlIG1vZGUgMTAwNjQ0IGlu
Y2x1ZGUvZ3J1Yi90cG0yL2ludGVybmFsL3N0cnVjdHMuaAo+ID4gPiA+ID4gIGNyZWF0ZSBtb2Rl
IDEwMDY0NCBpbmNsdWRlL2dydWIvdHBtMi9pbnRlcm5hbC90eXBlcy5oCj4gPiA+ID4gPiAgY3Jl
YXRlIG1vZGUgMTAwNjQ0IGluY2x1ZGUvZ3J1Yi90cG0yL211LmgKPiA+ID4gPiA+ICBjcmVhdGUg
bW9kZSAxMDA2NDQgaW5jbHVkZS9ncnViL3RwbTIvdGNnMi5oCj4gPiA+ID4gPiAgY3JlYXRlIG1v
ZGUgMTAwNjQ0IGluY2x1ZGUvZ3J1Yi90cG0yL3RwbTIuaAo+ID4gPiA+ID4KPiA+ID4gPiA+IGRp
ZmYgLS1naXQgYS9ncnViLWNvcmUvdHBtMi9idWZmZXIuYyBiL2dydWItY29yZS90cG0yL2J1ZmZl
ci5jCj4gPiA+ID4gPiBuZXcgZmlsZSBtb2RlIDEwMDY0NAo+ID4gPiA+ID4gaW5kZXggMDAwMDAw
MDAwLi5jYjlmMjk0OTcKPiA+ID4gPiA+IC0tLSAvZGV2L251bGwKPiA+ID4gPiA+ICsrKyBiL2dy
dWItY29yZS90cG0yL2J1ZmZlci5jCj4gPiA+ID4KPiA+ID4gPiBJIHRoaW5rIHRoaXMgdG9nZXRo
ZXIgd2l0aCBvdGhlciBUUE0yIGRyaXZlciBmaWxlcyBzaG91bGQgZ28gdG8gdGhlCj4gPiA+ID4g
Z3J1Yi1jb3JlL2NvbW1hbmRzL2VmaS90cG0yIGRpcmVjdG9yeS4KPiA+ID4gPgo+ID4gPiBUaGUg
VFBNMiBzdGFjayBpcyBub3QgRUZJIG9ubHkuIFRoZSBvbmx5IEVGSSByZWxhdGVkIGNvZGUgaXMg
aW4KPiA+Cj4gPiBBaCwgcmlnaHQuLi4gVGhlbiBJIHRoaW5rIHdlIHNob3VsZCBoYXZlIHR3byBH
UlVCIG1vZHVsZXMuIE9uZSBUUE0yCj4gPiBnZW5lcmljIGFuZCBvbmUgc3RyaWN0bHkgRUZJIHdo
aWNoIGRlcGVuZHMgb24gZ2VuZXJpYyBvbmUuCj4gPgo+ID4gPiBncnViLWNvcmUvdHBtMi90Y2cy
LmMgd2hpY2ggbWFpbmx5IGltcGxlbWVudHMgaG93IHRoZSBUUE0yIGNvbW1hbmRzIHRvCj4gPiA+
IGJlIHN1Ym1pdHRlZC4gSSdkIHByb3Bvc2UgdG8gbW92ZSB0aGVtIHRvIGdydWItY29yZS9jb21t
YW5kcy90cG0yIGFuZAo+ID4gPiByZW5hbWUgdGNnMi5jIHRvIHRjZzItZWZpLmMuCj4gPgo+ID4g
T25lIHNob3VsZCBsYW5kIGluIHRoZSBncnViLWNvcmUvY29tbWFuZHMvdHNzMiBkaXJlY3Rvcnkg
YW5kIGFub3RoZXIgaW4KPiA+IHRoZSBncnViLWNvcmUvY29tbWFuZHMvZWZpIG9yIGdydWItY29y
ZS9jb21tYW5kcy9lZmkvdG1wMiBpZiBuZWVkZWQuCj4gPgo+ID4gWy4uLl0KPiA+Cj4gT2ssIEkn
bGwgbW92ZSBtb3N0IG9mIGZpbGVzIHRvIGdydWItY29yZS9jb21tYW5kcy90c3MyIGFuZCB0Y2cy
LmMgdG8KPiBncnViLWNvcmUvY29tbWFuZHMvZWZpLgo+Cj4gPiA+ID4gPiBkaWZmIC0tZ2l0IGEv
Z3J1Yi1jb3JlL3RwbTIvbXUuYyBiL2dydWItY29yZS90cG0yL211LmMKPiA+ID4gPiA+IG5ldyBm
aWxlIG1vZGUgMTAwNjQ0Cj4gPiA+ID4gPiBpbmRleCAwMDAwMDAwMDAuLjEwZWQ3MWMwNAo+ID4g
PiA+ID4gLS0tIC9kZXYvbnVsbAo+ID4gPiA+ID4gKysrIGIvZ3J1Yi1jb3JlL3RwbTIvbXUuYwo+
ID4gPiA+Cj4gPiA+ID4gSSBjYW4gaW1hZ2luZSB3aGVyZSBpdCBjb21lcyBmcm9tIGJ1dCBJIHRo
aW5rIGl0IHNob3VsZCBiZSBlZmkuYyBpbnN0ZWFkCj4gPiA+ID4gb2YgbXUuYy4KPiA+ID4gPgo+
ID4gPiBObywgaXQncyBub3QgZnJvbSB0aGUgTVUgZmlybXdhcmUgYnV0IHN0YW5kcyBmb3IgTWFy
c2hhbC9Vbm1hcnNoYWwuCj4gPiA+IFRoZSBzaW1pbGFyIG5hbWluZyBwb2xpY3kgZnJvbSB0cG0y
LXRzczoKPiA+ID4KPiA+ID4gaHR0cHM6Ly9naXRodWIuY29tL3RwbTItc29mdHdhcmUvdHBtMi10
c3MvYmxvYi9tYXN0ZXIvaW5jbHVkZS90c3MyL3RzczJfbXUuaAo+ID4KPiA+IFRoZW4gSSB3b3Vs
ZCByZW5hbWUgbXUuYyBmaWxlIHRvIHRzczJfbXUuYyBhbmQgcmVwbGFjZSAiX3RwbTJfbXVfIgo+
ID4gd2l0aCAiX1RzczJfTVVfIiBpbiBmdW5jdGlvbiBuYW1lcy4KPiA+Cj4gVGhlbiBJIHRoaW5r
IG11Lmggc2hvdWxkIGJlIHJlbmFtZWQgdG9vLgoKWWVwIQoKRGFuaWVsCgpfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlz
dApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGlu
Zm8vZ3J1Yi1kZXZlbAo=
