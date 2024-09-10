Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C5335ECE564
	for <grub-devel@archiver.kernel.org>; Tue, 10 Sep 2024 13:00:05 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1so0T1-0006xq-V4; Tue, 10 Sep 2024 08:59:35 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1so0Sy-0006im-20
 for grub-devel@gnu.org; Tue, 10 Sep 2024 08:59:33 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1so0Sv-00079T-Ti
 for grub-devel@gnu.org; Tue, 10 Sep 2024 08:59:31 -0400
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 48ABMX1k016453;
 Tue, 10 Sep 2024 12:59:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 date:from:to:cc:subject:message-id:references:content-type
 :in-reply-to:mime-version; s=corp-2023-11-20; bh=EzE3GRWmM7otiF6
 pvUncLO1qtc2xNesLfeQmYWQf3Uo=; b=Jzindtw1QLrtL3w+vbtLyDx5eKxfi7t
 nB/kIf4xGJPbzzcI9XaS6TszRJ6/y9AcbgdCIl6+2Qfa0ZMGbBkdRDOur9/ucE7c
 RoWxOgIJMi1Uv6yzgcjj6VEsx83e/bIQ5JICrjxc7BANphVUfcpVkFV2M2f651FT
 zefMZ5f48iZOBvWLDteFQd388avjXEd99a26X+5i/fLnFTGC39feUWehoOD79OKo
 GMl/5Cgh+/5J4N9FyMjY1HU/1++LyBuCkfyy6WixoXoLxvoctQgcRBbk1MlfGhu7
 0PvkTcRkAScWoYH7Wt+HoCkUZLS8oedxyunC3iwlULb1e7V4hiX5clw==
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 41gfctde8w-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 10 Sep 2024 12:59:21 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 48ABbKGa031622; Tue, 10 Sep 2024 12:59:21 GMT
Received: from nam10-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam10lp2100.outbound.protection.outlook.com [104.47.58.100])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 41gd9913uq-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 10 Sep 2024 12:59:21 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=duWXHPB+5RmZJbtNMpvebdrcHnoNyXrNiByU5oLpQEjWHzOKCiQBNsqStbu0N1l9vrLdNStr/Txmz8Ji6WUZO+qLg/xgaQ3y01sPvE9AQ372MWUhvCEdw6g+2ZL/xJwXR43CaNjXiOu0rkz7lPKiNAa009mwvPcq4JebDTXXPiz6vnwaOdwt2yCcMgRbclB6RzGl26Z+5BSF0s9XrqX1fILqFqxMjg7fEoTrlWNMnVJgumqSAaB/riZOcGYWWOzQaICwI7umYMlQTHJx+0QXk01FHNn8fKUCJ3EQDrerRkofJbsJ5Oggb6Ahh/YwLZdhlrVwHT0+zOTXRrolydGzXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EzE3GRWmM7otiF6pvUncLO1qtc2xNesLfeQmYWQf3Uo=;
 b=a12gBzqNOZrb2PrAKMaebBJvjWGmdkvYNyufhsXLh5Ezhc9EoygBXU3D2OS3Hw9AnzIcLp7UMkDJbD7wzalAcz0d73lm3Ne3MFqIY1MU8rY4pxFI2sL1Vkb8Ky1TaqgR0XcZbsypfcqNIxgPh1VyGj46ySap1l6P7wc3mlc9lcxM6wfhgQVznKhUUPJj0WNRsQ3SRVEXgsrHmR2EvoU1edfMtMTUCOSGatYIPGhXNSbQd3Mxbr7n/e6gzbf0YbqDbRqo2qQjRiJe53HLGvFdFR+S4u5s4K9Tla/oEuP/3rhbc+czUIabYFiM9hylDw+6p3nnIZafHWmG3unY4zlz6w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EzE3GRWmM7otiF6pvUncLO1qtc2xNesLfeQmYWQf3Uo=;
 b=W+ckJvIMABrOvwjX2COsNllFD4bdcgq6Aa0Ph+VdLdakl2JTLMQ4qtng2x4aV/nakw5WJHIkrsMwuH1WiFaJV5V5z1iLF2ozjcrdeeDAvE9V78P+BXR2xd4jX/o9vtXVVmOKa8eqc7140ZXANLi+ySDG62lKbE4sFEQXfgHhGq4=
Received: from LV8PR10MB7920.namprd10.prod.outlook.com (2603:10b6:408:1fd::10)
 by BLAPR10MB4866.namprd10.prod.outlook.com (2603:10b6:208:325::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.7962.17; Tue, 10 Sep
 2024 12:59:14 +0000
Received: from LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::c7d2:7ee3:c9c8:296e]) by LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::c7d2:7ee3:c9c8:296e%5]) with mapi id 15.20.7897.032; Tue, 10 Sep 2024
 12:59:14 +0000
Date: Tue, 10 Sep 2024 14:59:10 +0200
To: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
Subject: Re: [PATCH 1/1] riscv: use time register in grub_efi_get_time_ms()
Message-ID: <ZuBCnhtWf++LZqrN@tomti.i.net-space.pl>
References: <20240812141318.276757-1-heinrich.schuchardt@canonical.com>
 <ZrtlOAVwpTA1d0f5@tomti.i.net-space.pl>
 <aaf71bc1-5ede-43d8-bbbd-bf8b7806c13a@canonical.com>
Content-Disposition: inline
In-Reply-To: <aaf71bc1-5ede-43d8-bbbd-bf8b7806c13a@canonical.com>
X-ClientProxiedBy: WA2P291CA0047.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1f::16) To LV8PR10MB7920.namprd10.prod.outlook.com
 (2603:10b6:408:1fd::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR10MB7920:EE_|BLAPR10MB4866:EE_
X-MS-Office365-Filtering-Correlation-Id: 2b7d46d8-086b-4def-b688-08dcd1985f06
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|366016;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?BL0zj7vXPGOTv5ZCUvnr3QnJd7KDkKarSezlmPMQa9QYcrF+i3dZWpmv09dX?=
 =?us-ascii?Q?wlQizFdjfoUbcWtH7MSoLm1lQkbnJgzSQcKFy+Fz1snWS6dezhzArm1+wb4v?=
 =?us-ascii?Q?V0zfE+xkw6WA38cdwj12V/79qadA64I20uBiU0eXTgwxfk2vUq3DK68v9/94?=
 =?us-ascii?Q?wQfm5Zifc1/VNA+zO5k2z29P5QiCwLU5wClPIEmaI36GjIWKfq2kVxLHnMLB?=
 =?us-ascii?Q?AJaIY3UAGYhPXHJOmdxeX95yTnYhR90xw/wK5bphvwgESTFE+d8yaHwV3yzx?=
 =?us-ascii?Q?8mRbbd651r1ZoFg3xTGutXq+503hwKu3aIzTE5PFt5fzDlXdb2go8ICk1DvM?=
 =?us-ascii?Q?nk3u4mAvdPg7T30IpBiU0oq+MZWIxgI3liOZJ3V7A21PZZjPJR4EPKptSgji?=
 =?us-ascii?Q?yanB0RWqyI3kxPGLdWX242JcA74Y63xT5jeqZxC099JzNAkMmlqEU96NBzae?=
 =?us-ascii?Q?3zyDpkbu91KC0zm3ldM1rnKLJJsRr71ArgatTHhLudnIDu1vZXB0pR8EMNfp?=
 =?us-ascii?Q?YYxep0QD9OUdnSfEX/OVD6K9tb+fWDFmeXAJLCZSxdsogA4bBRaLz2XUFUAW?=
 =?us-ascii?Q?NNDGGRVQcuwK7rpbcre2UHo7W/KpLLrY6Yk5bsfkUljYLcge9NKQHeXl+9hK?=
 =?us-ascii?Q?4e+dKOTnPUN2RHtQMqvgw8rorif9egWUAc/KkQrNJ7/MX+Xfc5jT0WSmgm9g?=
 =?us-ascii?Q?cq6gxXVyuFHr27gQd8nUrK1mB26GJ7gA1vOHX0m60satKm5up2TKNaUhwQx0?=
 =?us-ascii?Q?GVjmVbVzMiqTuPLb7eVo2bLnwTbpzPs6Nf4sOokA2eZ7nDwZzezghNBOcjkt?=
 =?us-ascii?Q?0QZ+ibD59eEOAInaWDbMAZMXARULoe1CapY4rHWi5Hklv15LPxWE7xQXBOPz?=
 =?us-ascii?Q?g+h2jaXzqfAscaTi1kf36lmIzA84m+n/vxgEsR1mmV3vtfUzhMXgJQQiluWf?=
 =?us-ascii?Q?37oA6JCKYNLkSIR72IM0FoVjPOvaSgMBc6gaW1z85GnxD8435OjSD1+jHy4d?=
 =?us-ascii?Q?hPUTxwtUSnSOn40gYWZyO/OwfurwNYFVyHa+pNZX2fQJL64OwCI+WkMufWf+?=
 =?us-ascii?Q?J1J4TGK0/nwqn6XC6YyyyaJYCYmhrbWu6ZYJtwTs1sY70r49+R8+vWpi795g?=
 =?us-ascii?Q?5Rm0Sz1B7gfG4YbYCjhhSVcOuBfcfERn/ljQEYeAJumSyhyWpOM1Mp9eVB8j?=
 =?us-ascii?Q?PQWiXbPpJ42MYvG/xUHn5nnAjyvr2+h8CcFPx7jpua1scDTnECeauKx6vg8v?=
 =?us-ascii?Q?X2R6jNcoiEHvKj/g06Kssums08gh9F8ClTtzqLlrb07k7BcI7i+lY0fDD7ho?=
 =?us-ascii?Q?rfiVntDDesqyMT7gFOn0WNy7+XaMWMhdnRoNkHqWiO9gTw=3D=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8PR10MB7920.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?XAGpO+1wJU836rMFwFl4yD6OvyLjHED2ZmTGpK7vScLWg6l24mDMP6jET35B?=
 =?us-ascii?Q?xglCwtO9A0klApClOJ2DzwbLlKuqDXzqOP1uKTLmzNMTjlyXMB7Yz5XG7AyF?=
 =?us-ascii?Q?G+yEaUa4hLhCZiRa1NRyDxrFiJMR+D1pYjG56D60aZJBzOkueg/PSdzAmwlR?=
 =?us-ascii?Q?n0WGzGHv+STqMZE2MlGGmo2pM3o2fKeefz5p1yjiSPNvK7allhJNni+kp/ZN?=
 =?us-ascii?Q?9NeBUYapGRS61PR4qMFr4d/ToMvb24cKsz3yV6/NmV/E6RPFPL2fRm+FqViR?=
 =?us-ascii?Q?NDzlgCO43mXnMltQ4cH3WztxFMaszYlcYCgQ1I/vaZd9waHbSuhwK0SyDV66?=
 =?us-ascii?Q?q3IluTLZtJnvhFg8/p4mUPJnfKZqmiG5kh+nRJdmvVUb5AamYuz1UkyM/9XC?=
 =?us-ascii?Q?oJ/lyOFNDNy7je/AapGyIe1fNvcC4ArR4Fssvaca6REzlB4aIQy6N90ISn/g?=
 =?us-ascii?Q?QPAVn8qHPboYnq+Z7XhfSsNeu9WIRC6vxILoVLqR1cxcJtkFiiJ1m3XXecIG?=
 =?us-ascii?Q?pNywIeK0++3XbgvG/WjQJAHSJbarr7gu2sFTFpjoQ95XplqkJK5iPUtZgIEJ?=
 =?us-ascii?Q?p7smKNp8nNsJCR1QtAuRQ5hkymiTgM6DERIIPjolYYtnV2FlB9I9p+OYDO54?=
 =?us-ascii?Q?7NCUzqvmaGVARaCpG/bt2GhSEW3c7jV0Tmhf7ECz9ifQYrkz5pXSOTYxxNio?=
 =?us-ascii?Q?J/N6azcuK6M4BWpqS6CcHTpJI8CFRjoGprN5Bkt0To80F3dCf2q9yiAnte0D?=
 =?us-ascii?Q?oJ9eVRmGCNuvJFUnMFQv81ORemkHQcrEhOZutgm//5BUwLECXwYxyrL3YVF2?=
 =?us-ascii?Q?v1ZBaeNi0AkgdzMLkqljrD1V0KUBFgB1ADykFX1fmJlcPl6qTbUrN8OHQqcS?=
 =?us-ascii?Q?tFCt3j/QoCS7PWws+Y8HUJjMri/UzE+ixhlCywHXZx2ZsfGUTjMfTbojT2nc?=
 =?us-ascii?Q?8nVTHtLxX2uZlX+NgNVWqtlG+qxjmiWIXBaQpijB9epf+J9xet6OrN/EKGJI?=
 =?us-ascii?Q?g/KGxjUsHK8RuYyrPXJOZny0v7Y14Op4y2TgzQK8zSRCgRUuSAoIbu5QXL7r?=
 =?us-ascii?Q?io4nRlYboPYexSOSdSWsxp9M3ias1daIw92uP01ihdxsYfVeGACB9orsEgLq?=
 =?us-ascii?Q?H5BLUjDqNZZxrDL8Q4FplFWPA46lG+IO+AypUbQqfJp8RbtXG1lMqgU3lEcT?=
 =?us-ascii?Q?zEOoAMTO4rqIlXqhre+Mtvp3aTcJ0/xlH5iH4SPipAfm1l2nALp2VhxB5sAM?=
 =?us-ascii?Q?wl8gEE6TsggJG/HH8BoMSjGz9rnM3u9vLgqNRJ9WypoFwfTABv8/4t1ceY1N?=
 =?us-ascii?Q?d/eG0VQJApS5KfghL9tRBEUBFje743eX/zwwVlIfyq3bRxf9kkwdfmmuaLEh?=
 =?us-ascii?Q?WN9aKx+dM5ZTQ1U1+j8xQpAj8EvJkTvz6hxVTTw1gcZpJxtd9I0LX1Vg3A1f?=
 =?us-ascii?Q?qp+Peq4CODemnWV1Mjsm0//+65pCNkcHPnoHrwONz81l74XaqoudZ4fIO7zs?=
 =?us-ascii?Q?4wmyXrbnl4TszU4ZesgE9GhPiAMzgHVFp2yV3jD8f2KXoFpQw1+EEfLnTlBl?=
 =?us-ascii?Q?wfE6qgsBlELlFuKPAAk5pbRyo41TA5YYEmLt7l/kqLSQd3Ib/BmRGPSC9n9e?=
 =?us-ascii?Q?oQ=3D=3D?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: oTD/v5c/pcykchX0Q+aByEDo0u8rygjqthI+v2dvwgJqA3CFTP9Ek+J+cTSEk4mV8Q7Lt5kmRd3bzuxYL0xZrzPszdIowtfFTz4yrlh9mw2vjo1pJvlShn35XNCGnM+oZDEwJsQT0GhUCBZxKqFu5mn1E6qbxkXjojNXtsWnuS/ajec6f/IwWcbvSOiASCn13OHc9byqmmTsmZm6bfhVFp1M1of8HWkUgeIxMzQbWm6M/KwTQZJ/32dTpJq10Vujtqc7fYSDwkL67PniP3eCEiba9H+w4+psAAn1Y8uCed8WUQuF9xlRcjx5cmmvBVT8rO1JHq0xs9o5a070LXQAZdr4zbTg8Jk26ORq/dl7z5S6MxBbBqviHnKxc6HqUYaNddaI3Xb3PQk6CmtCDYSxMCLoMhbSYVPhQdWjs0bNc19pjpbx15z1RupMd8E3ntYDQ2+Wfx+NCgUakhtv3dOl1ZoyNHHYG1W60/PF0+iaa73xMwA0LEB0jbO/t47WDJkIBdXLFxJu/nXTl5HVdrhGe+b2CMIX8dLhU9C9RBoGtiI5gu35gjZTijJgb4iA0hobzY807HnQLRJesbI9VTUaD6B8IGNXb6YsZ1PGkPkHXK8=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2b7d46d8-086b-4def-b688-08dcd1985f06
X-MS-Exchange-CrossTenant-AuthSource: LV8PR10MB7920.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Sep 2024 12:59:14.0287 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: IPJs0b0XPPHOyiuy50vPgHypxxBTCUcUvOSRnDaMNQgwcyh1M6qbrR7tTxJIhp70aPxo8qfaETcfnKAzHEtrHQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BLAPR10MB4866
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1039,Hydra:6.0.680,FMLib:17.12.60.29
 definitions=2024-09-10_04,2024-09-09_02,2024-09-02_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 mlxlogscore=999 bulkscore=0
 suspectscore=0 phishscore=0 mlxscore=0 adultscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2408220000
 definitions=main-2409100096
X-Proofpoint-GUID: spGtgbMo1oTQ7iV0__0ARuTVmu3lRxSX
X-Proofpoint-ORIG-GUID: spGtgbMo1oTQ7iV0__0ARuTVmu3lRxSX
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
 GRUB development <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVHVlLCBTZXAgMTAsIDIwMjQgYXQgMTE6NTQ6MjBBTSArMDIwMCwgSGVpbnJpY2ggU2NodWNo
YXJkdCB3cm90ZToKPiBPbiAxMy4wOC4yNCAxNTo1MiwgRGFuaWVsIEtpcGVyIHdyb3RlOgo+ID4g
T24gTW9uLCBBdWcgMTIsIDIwMjQgYXQgMDQ6MTM6MThQTSArMDIwMCwgSGVpbnJpY2ggU2NodWNo
YXJkdCB3cm90ZToKPiA+ID4gVGhlIGN5Y2xlIHJlZ2lzdGVyIGlzIG5vdCBndWFyYW50ZWVkIHRv
IGNvdW50IGF0IGNvbnN0YW50IGZyZXF1ZW5jeS4KPiA+ID4gSWYgaXQgaXMgY291bnRpbmcgYXQg
YWxsIGRlcGVuZHMgb24gdGhlIHN0YXRlIHRoZSBwZXJmb3JtYW5jZSBtb25pdG9yaW5nCj4gPiA+
IHVuaXQuCj4gPiA+Cj4gPiA+IFVzZSB0aGUgdGltZSByZWdpc3RlciB0byBtZWFzdXJlIHRpbWUu
Cj4gPiA+Cj4gPiA+IFNpZ25lZC1vZmYtYnk6IEhlaW5yaWNoIFNjaHVjaGFyZHQgPGhlaW5yaWNo
LnNjaHVjaGFyZHRAY2Fub25pY2FsLmNvbT4KPiA+Cj4gPiBSZXZpZXdlZC1ieTogRGFuaWVsIEtp
cGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KPiA+Cj4gPiBEYW5pZWwKPgo+IEhlbGxvIERh
bmllbCwKPgo+IFRoYW5rcyBmb3IgeW91ciByZXZpZXcuIERvZXMgYW55dGhpbmcgcHJldmVudCBt
ZXJnaW5nIHRoZSBwYXRjaD8KCk9oLCBJIHNraXBwZWQgaXQgYnkgbWlzdGFrZS4gU29ycnkgYWJv
dXQgdGhhdC4gSSBoYXZlIGFkZGVkIGl0IHRvIHRoZSBxdWV1ZS4KCkRhbmllbAoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5n
IGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2dydWItZGV2ZWwK
