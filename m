Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8274EC87FCB
	for <grub-devel@archiver.kernel.org>; Mon,  4 Aug 2025 19:17:14 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uj0fZ-0008NY-1y; Mon, 04 Aug 2025 15:16:25 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uizkA-0005qf-Dg
 for grub-devel@gnu.org; Mon, 04 Aug 2025 14:17:23 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uizjy-0004Nt-MD
 for grub-devel@gnu.org; Mon, 04 Aug 2025 14:17:00 -0400
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 574D6ZCk009197;
 Mon, 4 Aug 2025 18:16:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2025-04-25; bh=GKmCUn788MLI9mJbA8
 F65dhMYXNkp+mw6X+Lo7N5wIg=; b=NUGDg5pP4e1TecDbDHUwJSXlja/Rcxml1b
 a3MwLj7+btXvON1YCfgVK9zL+E0zs/3kD5k1geuCOAEpyLxDvJdjmsalP9ZjzedF
 0KXtx2PaQBkqiksAoRMgQnDwdPd7/Cs+zBqubU480IeGXnKA21wOOdz5AI41ysYi
 Lm2t5afuI7KKfwtu2f3Rmn/na2qquZW0lxSkVnk/8FZE1ls7ftULVDrGUxXlMW/U
 HLIvXFrxhHVBAvtaUMmGipsPdV6CaJ937AFS2DQ1A/HFCDz/sEHQeuxYaC9f72jA
 /ZCLEWbqczarIf11YsOzlws8uU9o9LS4sNmeVZ8rY/lJFJtXqmeQ==
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 489b7xk6dn-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 04 Aug 2025 18:16:37 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 574I4DKC014815; Mon, 4 Aug 2025 18:16:35 GMT
Received: from nam12-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam12on2060.outbound.protection.outlook.com [40.107.237.60])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 48a7q10um1-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 04 Aug 2025 18:16:35 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NQ3dQ3BnB5d+QqwIrvlaS1vrToLUIpz5cvhC0DwR8/xneMM1AlG8x/VRq62JOY9l6o1MqAojGhlKIkmhMBFuXsFL8Iznn3lS7aUuxZJ+bAyxucPzXrgG85E93MBNtC7T5U0U4lgbco6ZFifOv9E2mTgjw00/Ldc9QBRTE59aHjGJrEiOghadNs3m8/wqoDXRuabGyt44NY7PrzT/yDyVOebCtJUwJW81OB1vPYWmtu6uAOl20TUdN1YuP1Xe3gDeFwUdkKvJ02MLvUxA92J/kAANBiAaJJT3U0IBUT0//ewYdr0hrTKTywIQEwrtMlMAEOTPLfiq/AOoulmrYuBQ4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GKmCUn788MLI9mJbA8F65dhMYXNkp+mw6X+Lo7N5wIg=;
 b=kvFy9v+i9xZ4mCDg+OpHNr1zTFQZFHetgwbJFjdFx+AxRYOFyMg6qaSGeNOdHH6OZIVxk1ZWigz1RYdohvB5Vioj9JwyE4Z7vhUd4GnvqDkapf421ehpgSIytsgEfDkgbUPObPhYTooFECG4zq1S/CLLnzRJB+EZBWMQlhEFlZkGsCYVUHZs8s/iQHrPVceYt3caInIclK6UDJrPNowZjVl4AsOipbufKk6FnLDyLUW3zzfE/+4t43kMqzgaRg5k6Ucda21wtNX6YLRcFB2TCEY6IbFoy0sQrRO9Dx/eEZdz1oc++hvBKlP8sF215Sxg+fyH5waoSFEYPvh/wUX+5A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GKmCUn788MLI9mJbA8F65dhMYXNkp+mw6X+Lo7N5wIg=;
 b=gVJ7+RyK89QUyBS2fhasLX35DXn9mCfKGvprEAQ43WTHgdlJwsVRajz/Ct4psf6RnxpQYYcRNMf+Ez+2UfW0UXRbXNWu41+Rsx6ap0VNEtZE09f0tOie9n90gbWxpjNV5IRHpPDk/bC3m3pdhU01Ft9oacZdK5vuY33CMbnQFN8=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by SA3PR10MB7093.namprd10.prod.outlook.com (2603:10b6:806:304::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8989.20; Mon, 4 Aug
 2025 18:16:34 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b%4]) with mapi id 15.20.8989.018; Mon, 4 Aug 2025
 18:16:34 +0000
Date: Mon, 4 Aug 2025 20:16:28 +0200
To: Alec Brown <alec.r.brown@oracle.com>
Subject: Re: [PATCH v5 3/5] util/misc.c: Change offset type for
 grub_util_write_image_at()
Message-ID: <aJD4/AiEJzyUVoTE@tomti.i.net-space.pl>
References: <20250727015436.250101-1-alec.r.brown@oracle.com>
 <20250727015436.250101-4-alec.r.brown@oracle.com>
Content-Disposition: inline
In-Reply-To: <20250727015436.250101-4-alec.r.brown@oracle.com>
X-ClientProxiedBy: WA2P291CA0013.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1e::14) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|SA3PR10MB7093:EE_
X-MS-Office365-Filtering-Correlation-Id: 21409d99-384a-4228-f2d6-08ddd3830afb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|376014;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?31TBkBzfasVWDJO+/DzgV2DN8QrBqQPojxFPZQKkG2p9NvQ/c3g+MNGW/zLD?=
 =?us-ascii?Q?Sdpzk1i8WAFWpOECx8mV5+7YQFi/UF8tqJpxcHEamuIomEdCNpqbIkJUxtIh?=
 =?us-ascii?Q?dRHalnCAIXXsdFugMRylplSD39q2LFCQpj5Z8MW6r9z+30HLUOyNSVcOwWmt?=
 =?us-ascii?Q?X1qp98CkIN/LE8YcsewSyW7gYabIwMh1CZyk8ekQguT2L9TBZ8XRWTlSezYH?=
 =?us-ascii?Q?uKx6KQZ1iwPk+K6VtgzFcDYaVvZEJmXLfaOs7ZJUkOsbTf538uA/U4bnnBnW?=
 =?us-ascii?Q?gI4Co1Jnt5VmD7uRPN0dhbF2NV8hi+IjOGW33mmVK/h3TjS1p3nzLezgVyVF?=
 =?us-ascii?Q?7aY53MFkdtDir2MZZp3b+lyIYDscd4UgmMyCUENXzuzs+fsaPYRrM3q8177H?=
 =?us-ascii?Q?UMDZJfaOTvVpxBZ/3fyE6mCzBsMiL5nPvARTIo5dxzZ/zkuxJcP0NtsALSTy?=
 =?us-ascii?Q?lU5KcSRtcXj/w+zaFTMHkjy0Ia6r6tsyoFhQXigMGFVp+d4iXW3+2/Y4TFhp?=
 =?us-ascii?Q?Dn93BvriN6mgeBshE8eqALr5Y+lfAj8u23LTtLvfc6n/bxBrSYkRN81/ee2k?=
 =?us-ascii?Q?vm//oPh+RTVYur1PA/NDLOUoDbm7hh9sBBLG2Qcyvy378CtaNuueIWG60u2Y?=
 =?us-ascii?Q?RQ2O58R0Y4mVlQECzLj6u6lQqi5K0HgTg9hYOQV7mXrrbB9L7Dwiefd3jzBm?=
 =?us-ascii?Q?MnuZyQd9RIT+xYRFTE2c3EI+6a0F0YHiypaWfVKzgWvS1kq+Kxj7zhs5sNgW?=
 =?us-ascii?Q?gZ+woTg2nKvQWzVbNyV2oPPtufcUgWIH1WX8FNf11skGYu41X7XwYosNDAgv?=
 =?us-ascii?Q?G38+cRbfMWZPUbG3xiWRNgSdzdlJaPLA9NLVVXnF0inLtR3ayCsyaPRSPQDv?=
 =?us-ascii?Q?EqapjAb+xO4STLTruTlbMJGlJFT8n/zL9MkPubfOquwaDglTWrjnK/6FNdXI?=
 =?us-ascii?Q?2M7EwuH4pCkl01pcryWvyrp7qDT3RFbmpCAIRtZTVVhEalXQ1m3QtYpdet+k?=
 =?us-ascii?Q?fBtoQqQRoByUaxhx/Be+NZ9WLeITZAptFvUBpar5GT5pZ5IizxTW2aL2AB81?=
 =?us-ascii?Q?a22chMnVjgTXe4rgeXzC2wA/V6zft+c8h0cXtOT5riPesSwDaGQnXunx+2wk?=
 =?us-ascii?Q?IRRANVrC8P/yoaiL2IeSmc4GE1mQs8G5hR/hOtBGMaBECFuygmOsk2hRofzT?=
 =?us-ascii?Q?nEYVberjqXhDxjzPQyo4VZI6u44hkj1h3iR4m7xeHXmYVicIBqZ7ak3KVAHV?=
 =?us-ascii?Q?C3ShPN8tT5TrDEuPvBem3DsoLJJf35yfsBRls8vYBl/VlUSvP9I9FuRwJrEt?=
 =?us-ascii?Q?4o2uJoeH0k4rx7noaCHrB9xPXk3ZFxOpkBo0ztZXXNluAcva9U5byzhtMC9w?=
 =?us-ascii?Q?O8nxRipauvARk7rpXs1yylyj+vaVrGDM53/OSkTiWtKV1lK660ECO5SH7fy+?=
 =?us-ascii?Q?q0FrZWe1w/U=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?l1c4bantnFc8MBjOE8L27fEhOw+I+JvGWhQGRJNRAO56TsjxVix+kpkWXxlY?=
 =?us-ascii?Q?mXait0txwgttmy1K1RiLbd/u2JR51xC0mSDk1StM2Th4fGMtEqXAVisPcnyj?=
 =?us-ascii?Q?AbY4swuK79nwxzlCJGO6UH/+HcQWq2v/z0s6U6z5DXxpSIP/mInlaqrEDjve?=
 =?us-ascii?Q?O5mAoCY2xe583MuMV3aa4kTC3++Ri6eRLByZvNjzlhCwCvawt4KO7rzohYuw?=
 =?us-ascii?Q?lrn70q04twKuIci7Vc82fTtHfjFK167mlMYbwUH4WgC/KV4ziRgocjWFb3WD?=
 =?us-ascii?Q?7NkRsAUxrgA2QcZyR/KTWuESWcAs2vDPT15Wh0XHBKBr1y9YZNSMADmVT3nm?=
 =?us-ascii?Q?Fb634AOQHhjJESYCM+Je1Pk5gB0OuirxnobMHxQo25wD5PVW1t1dWjjEX4U9?=
 =?us-ascii?Q?hl1l45xJUiIc2wyJ8G6j7sulujOmqwP6kjgIlIzQ4hTfoKQB8GwyPhfeBpLT?=
 =?us-ascii?Q?0nCu0nqCKxXvCvmOQVp3utudeBJg75rq22/pvHuLGUxp6kfcNldNLLB1+jz8?=
 =?us-ascii?Q?M9QVz696z0aBBlekPApELe2UFF7o3akfXnhzlSsPAN9INQGJfhYGtWRQ0UrN?=
 =?us-ascii?Q?YON9lZPjtOkR4Zavl+ig7BMPPCgHquWKeTIIy3HGU7lvJWZX2kOruWx8sBqP?=
 =?us-ascii?Q?DvT0RVQ00rl7EQ3eHBS2hCjGjWgtXS55Zu8DQp+mLrhMfQkgol7K/E1siCVX?=
 =?us-ascii?Q?3ncKPZvnGrybqdqsmLun1E3ze8WKdwxmBXRce73CGBLeMXIZ9FXwrjJKRU8R?=
 =?us-ascii?Q?RIpa//ZUMRTOsqQkHlyOR54w+JKxWxB4doOkpBG2iMfC47CIFUXfVLUeneDR?=
 =?us-ascii?Q?3C4PO2Rot6NXnQprXYrPyBQTpzggWBfwkms/GMTUCoMGaVy4Pi+I4eJIdGaS?=
 =?us-ascii?Q?TtbrS/JQEx85Ct1p7ykqRRPeOTkNb3KZxYL8PYkU86Hzhj7lUSzVRjOvMeyn?=
 =?us-ascii?Q?Dd27z3BuRnj+sXDCItT2p5/zK7t0+VoNOOmtldXmC1Buxzkt5lGqzSq4k9DK?=
 =?us-ascii?Q?JA5qlPQNGTYw4UCiZgav4+WhotGzK5T4Zp2gW3G/t75ZAHBH6rwFmw2PZXKi?=
 =?us-ascii?Q?KymhBdl2HlP3/16HGTuiC8DHAe9feyhS44+GX+kgMjh69CYgljUInS5xDmNY?=
 =?us-ascii?Q?t2rEizEQN7j+z3jnZd2EWS5IsF9t2bk7kt4qQ7YlduCa63roAbWMdL50bdRq?=
 =?us-ascii?Q?fLQhETDaI1f27SF1mUtR3r3qvoP7+END06+ppxgjAP/c99hV20G0NlbPsV8M?=
 =?us-ascii?Q?BFwPFHYmePTslOaCYT1tmpEC4uNltLr/EDONZOOQCXLenqVBO2l/N3GmX0dI?=
 =?us-ascii?Q?6JHL2zVXZUcS4MHHJ/mkkzNFz4G4O2qyi+3IlLuSmZQsHfmeJ7qAmCCAYa5J?=
 =?us-ascii?Q?W6OKwIQYSW8llDLare/dcfiXnwX29CaAevGVc6WVnPLwnbg1SqJthsowHXBT?=
 =?us-ascii?Q?Ced8qsq7Wg3cLL7/LrsiXm5jcRY6Gawcp0WoAaUDv2sqsLiQmuxsutSgQqA9?=
 =?us-ascii?Q?VqqD7wzYo9Xd5HRX9N0FbBu5Eal63DBev8ojY9wbyO4rJ8SO1CNkjEvriuUi?=
 =?us-ascii?Q?CDH9iF1khmlBqk2eMMllXsTbLtjZ/D88sBku1bPF?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: FyvpFE3jKGo+MGMEJrZxcFDJ60h4HbEb5PwkesnDsFCjW9xSzs1kl6Ra/6INcstJoOvSnTcB7I2XbfWUmH9O7upegm1D8Nx0INA8Zo/kv3ZxKkCJkDl9wXgExjPe3ilQ/50GCT/YFE3FvNMmcfNPNom5z7OVsYl7duCTIdJmksCYdPSKmTmisrkdm2OxeuWi9pYeyoSKy/7k1yC8IDpGq4LL4OPEoBYCVUKc7VPnvl+tMR2CsnWuaebTrWUMfCzea8zJY1sp5Vsn0QDKdfQtrSh69i03p7hipE0y2DiR+1+FUdU8Rs5zEVzx9M29BVBPRPaYGEhMAmQ94+unALuGEFu2FZTuHrA3NOyxHW535687Nd1fSBesJot7Un+eaCAsN8IboQIvUYNI4ac80SsgekompjDZsGSdrvQSXVrywxL6d6W1y7a0+aCivhlyM8u42wLmOkGqC0wRHh5JHe9Hi6vKdUh2UYUe748+QPB6IknL/y4+72Qs1hqdNumz02jt9wjxhDEjZ/9pmO5Or60kM73RjLSnERQYLo1arxDCbdg6FJ2SQWG5N81JYNATtb2HcTdxIvliaUFocbXQOIAKduNwsrQla1SVwIgP/GIIC/s=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 21409d99-384a-4228-f2d6-08ddd3830afb
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Aug 2025 18:16:34.0006 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BKn++j6pI5Pn3keUzvJxzaENwC++LCHmQGw2/mNqQeXEbS2yr7bwHOHoxwPHYRTQnc45Q7QqwMUZxrPVY955ew==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR10MB7093
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-08-04_08,2025-08-04_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 suspectscore=0
 spamscore=0 phishscore=0 mlxlogscore=999 mlxscore=0 bulkscore=0
 adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2505160000 definitions=main-2508040105
X-Authority-Analysis: v=2.4 cv=MdNsu4/f c=1 sm=1 tr=0 ts=6890f905 b=1 cx=c_pps
 a=qoll8+KPOyaMroiJ2sR5sw==:117
 a=qoll8+KPOyaMroiJ2sR5sw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=wKuvFiaSGQ0qltdbU6+NXLB8nM8=:19
 a=Ol13hO9ccFRV9qXi2t6ftBPywas=:19 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=2OwXVqhp2XgA:10 a=GoEa3M9JfhUA:10 a=yPCof4ZbAAAA:8 a=azCnDa-818J4SUBs97wA:9
 a=CjuIK1q_8ugA:10 cc=ntf awl=host:12066
X-Proofpoint-ORIG-GUID: J7NhjXclprR4KMWg8JoIXBtDFR_uPOFA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwODA0MDEwNSBTYWx0ZWRfX5NmAi6LFIcwM
 pdIyklkQSPmbV/RUobvvQygkk8xR9FCb9NVrZE4L0nuRoTjdLfcPriqXOV7Ye76gixK38T2HsUC
 fPRx3d3NU1tOn7m7Dwywq1LbJeZuZvcj+1QsjetnlnOobu3xfCovNcVMvtUrrWlrYXObIb3AMMb
 KXiuSDumW70atbH9+EZmxlprdrOHJuH3dORmOp1qHRhCaMLzcp4lfL+fLlJ2S5+8tQYrTFIfTia
 +jE3EvKxeYOoBUqEclJ43/DHIw/+Z63GXEaUj1wxmbTs7q292dhsWYbcBqyVtfjF1QibcSkKH2J
 IloEyKGugOYWNS2lIr5rM3w5EmNq6+V6XLgFVowJ/dgbuYq7z/uVZtB6DHyHqO+NZ3evr8745OO
 DcoSPfm397/H4alOWSd3Z/FahMFURIBUpjp6wxGFErrWIuJoEtc4LguGJGssxY1Dmwf4xLMd
X-Proofpoint-GUID: J7NhjXclprR4KMWg8JoIXBtDFR_uPOFA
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org,
 christopher.obbard@linaro.org, jan.setjeeilers@oracle.com,
 mate.kukri@canonical.com, pjones@redhat.com, lsandova@redhat.com,
 mlewando@redhat.com, ross.philipson@oracle.com, 93sam@debian.org,
 phcoder@gmail.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gU3VuLCBKdWwgMjcsIDIwMjUgYXQgMDE6NTQ6MzRBTSArMDAwMCwgQWxlYyBCcm93biB3cm90
ZToKPiBBZGRpbmcgZmlsZXZlcmNtcCBzdXBwb3J0IHRvIGdydWItY29yZS9jb21tYW5kcy9ibHN1
a2kuYyBmcm9tIGdudWxpYiB3aWxsIGNhdXNlCj4gaXNzdWVzIHdpdGggdGhlIHR5cGUgb2YgdGhl
IG9mZnNldCBwYXJhbWV0ZXIgZm9yIGdydWJfdXRpbF93cml0ZV9pbWFnZV9hdCgpIGZvcgo+IEVN
VSBidWlsZHMuIFRvIGZpeCB0aGlzIGlzc3VlLCB3ZSBjYW4gY2hhbmdlIHRoZSB0eXBlIGZyb20g
b2ZmX3QgdG8gZ3J1Yl9vZmZfdC4KPgo+IFNpZ25lZC1vZmYtYnk6IEFsZWMgQnJvd24gPGFsZWMu
ci5icm93bkBvcmFjbGUuY29tPgoKUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtp
cGVyQG9yYWNsZS5jb20+CgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9y
ZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
