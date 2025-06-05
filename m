Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8E5F4C5B543
	for <grub-devel@archiver.kernel.org>; Thu,  5 Jun 2025 12:38:12 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uN9qP-0000H2-EL; Thu, 05 Jun 2025 08:37:18 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uN9qF-0000CP-Mp
 for grub-devel@gnu.org; Thu, 05 Jun 2025 08:37:08 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uN9q8-0008Dy-Ea
 for grub-devel@gnu.org; Thu, 05 Jun 2025 08:37:05 -0400
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 555AtUBv011492
 for <grub-devel@gnu.org>; Thu, 5 Jun 2025 12:36:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2025-04-25; bh=Kir3cE+VMZgJ6+lRw/
 1LTlPnyaeefRC4rYFSO57SiTk=; b=aXBVAAwYY6AxURRWnyX/n746KkmbdCUF5A
 aLqGQR8P97gQL3Eba0IZOHbGIYvXtBKjsKf9pfplny5HbkCCzUQYypLbL2L69uQr
 VjaJpSa34tyitJsWAgmrfEeDbSLV/l8L8ua6UXu5D7hmFlv4AEhdtmCYTUC4tcUy
 TrPqg24LhFz9s0+6LnwcXpmmGP+6k4QDHnra909qhoJSGOb9GmVjPi5sEuFiPL6I
 DcIyt2r7r63mihr4OKQid+58J95008AVaYDUdntOFgjVWmvWeR6hAJc8oGFRrtjl
 C9lzP0gkZI387Xv1p5uYGZp4ENzdlC2CyNI14RYaGefnSKhtgDTA==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 471g8j63h2-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Thu, 05 Jun 2025 12:36:48 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 555Bdxw2034888
 for <grub-devel@gnu.org>; Thu, 5 Jun 2025 12:36:47 GMT
Received: from bn8pr05cu002.outbound.protection.outlook.com
 (mail-eastus2azon11011043.outbound.protection.outlook.com [52.101.57.43])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 46yr7c8ujp-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Thu, 05 Jun 2025 12:36:47 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wXNyinW3ddwbyOeA/y87Od/X1hshbPcQEOqNgNeVBKNtrvcfi+20ncyBiTAt0tNCTu3n0eUhT2IxFnRfOXJ9+1XXfGO6g0EgFGWVyb6kiM1NKUbgAfu55d1IAyi8EjEhdNvbEWnsyab31YXlSmYFsg8j6t9jGUN8rDL2drkGtxUOFw0O6fzSLgfryMR3KChA+eTENDVXAWYTtFn+UasGnVM8KdSqYj+9VpOpI+/7abPnUgfRU8c1aAgPxhss6rN6hh7AEaGpM42j/rXDlfqpPROl8g14WCE1vxbWHueB2fZqb5ezeDkYFudFXhoqrhFEP8C2VUXOmJ2hnXlMX8gAgg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Kir3cE+VMZgJ6+lRw/1LTlPnyaeefRC4rYFSO57SiTk=;
 b=DkQ4vO5FSE4pZvE+D/E4iUXpmu7N/y4mq9hhxEO3+yZZ+fcdnVcejyywon9mRsJsB+Fl9UZC1+mr1Sd2wTtLWfCCsWpfkAk5ZJAKjUoOc8msV2Pn0o6WK5Vxp+FcaekBsf81YfX7H0SGjBFrcwPe2y3OSGIYJxt5wzUhpHBGUZ1wrWfwU3eJDArTV5hT9+ykIdGwcXVJiWNCHHL5rl9lgJfDgBi4pxsWMh3vtD2yYj3w2I6fzkiTt0vMk4SC68q4/+VwrrTEumSN683ck/AGqkuPArM6cYxVxi091kF6rU1qHYqqYpJJ3JT/pvl5f1L+XaKEyvgKH2K6rGUT8eIwzw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Kir3cE+VMZgJ6+lRw/1LTlPnyaeefRC4rYFSO57SiTk=;
 b=Wem7g8QbDucQtj8xiUqvkaTBWZaA90VOHG6iYMoRSNZGj7QD3qiLmM/EZHxs6nsL6AKKh4X+7nC+waeX7s5taXIJg7KTtnR6YxRYEDXcPpk8hPGHsdjudYppk6IS7l7buVphFiFM8HiO1LRtLR2qZKTTB0OLy6KoyBbFO7q70A8=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by IA1PR10MB6051.namprd10.prod.outlook.com (2603:10b6:208:388::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8746.41; Thu, 5 Jun
 2025 12:36:44 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b%5]) with mapi id 15.20.8813.020; Thu, 5 Jun 2025
 12:36:44 +0000
Date: Thu, 5 Jun 2025 14:36:39 +0200
To: Lidong Chen <lidong.chen@oracle.com>
Subject: Re: [PATCH] unix/hostdisk: Fix signed integer overflow
Message-ID: <aEGPVzIc6pb5rLJx@tomti.i.net-space.pl>
References: <20250605050319.1569976-1-lidong.chen@oracle.com>
Content-Disposition: inline
In-Reply-To: <20250605050319.1569976-1-lidong.chen@oracle.com>
X-ClientProxiedBy: WA2P291CA0013.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1e::14) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|IA1PR10MB6051:EE_
X-MS-Office365-Filtering-Correlation-Id: 0793a755-9cb9-493f-c155-08dda42da146
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?WIdQpjKvij+Nq7fyTlaNIJYdbfSHOOA++oIqABOeDyA4UEXYmoRW5sYntVYQ?=
 =?us-ascii?Q?9YHrHjCwtwaj6XvGJpgYJSM5kT0es/vELnXj0se4Tnvu78K/0hx23tH3Lp+a?=
 =?us-ascii?Q?qDN11HGRsi7Q0iU0PTVVs3WOCyK7Ludzq1an3SsBVZR5own6WsGQn6I1RHVM?=
 =?us-ascii?Q?kHNCtpFd63DTwrXDedQcuAxK8NIp+CTRID6YAcClnR26rRej54Qb+P6LyAu0?=
 =?us-ascii?Q?5wY20ujvEsJmdvc/FUxV6omKu6dGVU0fqIHs4y9eCczjKSK4tdtC60GWZhOB?=
 =?us-ascii?Q?3z2i+8izbpw9HbgffGa+Iz2dpU6fG6Ra6b0INoxosZfiODfnbeLyDIZm1CRC?=
 =?us-ascii?Q?XKDu+J+Xq+mSrkfqYqx7JmfYM9q7AetfQ0/Cg1b2u6h5ABPa1BNc4jvLdsrL?=
 =?us-ascii?Q?Kpkv0B7oLU7haTsAQAja3wa1gVsvWANnmf8wQ2ZeiedQz7RA3v/tK67Mwa6A?=
 =?us-ascii?Q?TWlEDPO0ZgFMAfIFIkI6ZMQYM1cSlGgdIeeTdHLREw6XSAUe66lUTEMAy5l6?=
 =?us-ascii?Q?OoDapSFPyitWHO82cT8DDN1xsSwezEueG94FFoaU0C2BzgsRUM/cnk51+J/0?=
 =?us-ascii?Q?hPzVnUbP3daFP+7dKduKSg33+1ucwK2vwdsg7qqzPUzyR3B8SrmZokl8hfNa?=
 =?us-ascii?Q?qGQZhnzLIMSs4yEO0NlVmdC8+Duoq2/RtgoGGKvdeo/V/ZFd3yqRHNFj/c3M?=
 =?us-ascii?Q?ooDt+mYZJcYYFCB85mNV3aFdIOQI3Tqmdc3oAYJeNiFuXVbPJ8q8M9O9YMBL?=
 =?us-ascii?Q?1W6RwYMqzDlaaOxCLCu7qpRWInUwLoNN5oh2g5XS0KgLtrP8qTlQQ5JW5ur9?=
 =?us-ascii?Q?2sJyiXJcOlQAzQ8CwXovhOdanYsoe/vyleRAyuNzJqu8kEstaXyyulF3OPyp?=
 =?us-ascii?Q?rrGF0N8+nmSKR4rPeIJeoy6QTFtLNELyjFt1DTncqNHKBtqscB/nUpq62tKl?=
 =?us-ascii?Q?WgUSzM17AKUldvTfedy6PU+pv8YMj48tj2FnNwp7N/3PannZGszXPyRJilXJ?=
 =?us-ascii?Q?Nh8NetGrGM3KbwO9S0cVcRpfyxCEE3KYfJpVCUXNx27nid89Zba9JKENaDG2?=
 =?us-ascii?Q?jBDGKdAVg51/t0dSBlxerUDQvkUdprYztJkOvcYexhqg+dRmITvdriZ/mTs2?=
 =?us-ascii?Q?a7OQqtIZDxGWRlw6YbdX2HENREmiotQATX0tIn4R2Zg93MaMKtmjeBnWaWU6?=
 =?us-ascii?Q?kwqkGRZ271Y08NE2gmBowSjx/RtIHtjJlHSqPE7g21IWz16qMjW/jTwg+MUQ?=
 =?us-ascii?Q?AZM0d7dN9FJ/JRn3KwFVesDHWfHtIfndO1AGtxVuLLgVmEjlUqKR30FN/mMO?=
 =?us-ascii?Q?/oaDCd0jpt620SMa2wTVaQ+MfKOs0zYn9mxM/ZViEkEVv0c5a/xit0AbvgXI?=
 =?us-ascii?Q?wGjDYqmQlvYRw3aGJShVhxpSinqvscP3px3qIcQ/OEjFmGF/WTUL1sUyHkXH?=
 =?us-ascii?Q?aoCejRoTU0w=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?FnEqqdKvWaJoQ9X0bwlUq0CnsOcvmCb+PWZxlZ8RcKAFgvKWNkKjBuyNUQXm?=
 =?us-ascii?Q?I5HMkxC7hF2HaCeNnSnK+vJMZHoB1uAmn0Dnv+B6G9np2C7ON9DodtV6PTMc?=
 =?us-ascii?Q?iSxC6VeRScOePACqqp+2ISOUxImNJl1PFE4HptAmmW6ba17np7EjRj7nhKJ1?=
 =?us-ascii?Q?Z9tzbnz841YwQqSuuhrFIPWljnGd+YHOKWjdkwX1LDZoKo+Zc7rMX7wgH7nu?=
 =?us-ascii?Q?DzLrFuYFavoWLa7AohjwRhTpMMi+WTcqIZl2D+dyrRORvB7gj9KCE1hUqTJa?=
 =?us-ascii?Q?p/c8VWJY1Gr0xySSaS9u47/CymKAHrRtLGYlsjMtpzyPIFlgPMeQbcYFkRLR?=
 =?us-ascii?Q?YMiN5s6+Pi/Q0PAuXtji/h3/Vu/aojjJd0R2TtZMKBABsAKey8MjDdrh9TDb?=
 =?us-ascii?Q?vOZ9b1cY/bthsIpR0o97qGeAj2KKphbIjQ+DO3wgmqAH0SIoIFxij4p4tSSQ?=
 =?us-ascii?Q?NYafL4r3mPHpEAiLG0ElqTzv5MPZ7AKddT+IDzqx0FeVfY0O9mui7m3ciThx?=
 =?us-ascii?Q?wADEG4D3HcB8Ts8fyxbPZnQoWvOKlU2B8qp8loSTMaM/gRnOjy5Lyt//nvwX?=
 =?us-ascii?Q?X31Bx9R9mQ3B3xUOzwaIfZQajF/rMAnYKYiSyGDD7ktTKxHYS/kqfQCJpFBp?=
 =?us-ascii?Q?ERhCNJ85OOadZf8B7WV3ZxmmZ8LGMwU4rsf85qvvT5d95WzFIoEHBTiB+bJ1?=
 =?us-ascii?Q?4eDzce+L/suUHSLSUYmmYyf65dNfqa8UoHRuKsUrFbWsg1Lme6TuZjX/viez?=
 =?us-ascii?Q?jMgTL5b+MU4q7PkfKJaSYm9Cvu1IU+ERh560U4kn4okUCOnyPdJDrC9+zCRi?=
 =?us-ascii?Q?fZTBjFAoUIEz24Ko2UzCyh4eLrJ6tMHH+D0BOshuiMATixkC0MuzSzf6SdXt?=
 =?us-ascii?Q?oi5H4QCyn/xTcrbdXspVC76IwXhLD99zCDMt2nk8zRJFuyCO5kG9qAXc5YIy?=
 =?us-ascii?Q?58kx2noWD6YQ7O3HKfb3A7ipIK81R34jyO8KmendvPqkaGu6D3g9T26myY9v?=
 =?us-ascii?Q?zrBIuguQgxUcdomJ3BAC98aWwV0LC2v9KaF94MXpJh3Emxlw1CP1PqdC5Jhp?=
 =?us-ascii?Q?GiIYKfQKIGGvzXUAhqr3IhcVa/UBypYhNpxtxeQXo20s5LehjZOuuPhdkq0a?=
 =?us-ascii?Q?FBAMPvP35Ogkpu3MJSpqeu8gEZ6X+6gMYe0twO3vkrndGGKr1w5wqOqF6NNA?=
 =?us-ascii?Q?//5iLQxK9jMiCYdiHG+tRYw0EIjMNoOREx2bm7ovC+T/xkp4rYLR2CphHCI4?=
 =?us-ascii?Q?FycfG8aoTVLWVcenK680SKHXofnOvTxX23Y6qaLiyJw/fTzGA3L+bGg1BzoZ?=
 =?us-ascii?Q?0RX672237DvL/1jQRM3xi8jSol4UaQav1iCwijxGrT7U/XhOfd5C7YStn7u2?=
 =?us-ascii?Q?A9hpLvMp1+uNTUSWYgkYfQFm0BQPdt0NSeIqfo+HLjqvejO55NkMLPD7p4HT?=
 =?us-ascii?Q?/UlbR1VzFWWLqdwdBh8VKDUZ+gi2s2tcfdPqJtdeG35m9LpDZynu9TUH+AB3?=
 =?us-ascii?Q?iO95MrEcO+eoBwTjmDqj3NcVcNZqw273bwpz3fjTrheJ1kyew/n1lBShRiaD?=
 =?us-ascii?Q?MIE67WtGQxv8wqvuA3tbeB5HnQMqEqAhfIKpDXjB?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: uZlry54sLPbMyMndvhuahTZliDiKMNv5wHfKt83gSaY+dFUUg5DY9sTC+o2dfA5EFLm0BPCtyJaznKmJaUniSC9PoXPhk407xg3XxPCR62lPNqKtAlt2hkOj/19OUHuOkaghNT0agam0zoy9g8LHFX8E0QVy7jUPvpRW8usQw2QMkH4umX5mWZrxZg58Va4bil57CPuzbQC6ad5o+L2P+Sjn9Q0IJJw+bxR3KQpGvMLa4uI4hT2EM4mrg2HZ78D9Uo2HfPW9cEX6XVgG0MvzMYEzNUvTccJWn4+PNcTgBfHnlQEahNYEO40m8bcmbh9f/xhdu0h0REUU7ZbKrbg/ihTUVd3tUmSGo1BBvgHClEeogEKH5wZkF+SKM5sn1LHlC21VOt1XN22qHSq3sBVvLHQLRVwZt2PC+pbWMbnNdq1SapkoNI8l+n9DG0Z/tfH4CyVpVjyf7Lk/GClRKMyx2FX2EbbaJU+fxp0hQc8rY+aoAYs6k/YreCy6xbgGZJ1KrGkafhy9JJuT9IOaDu+rMd/BpRxU6et0QI4Orba/mAeULtgx1LlDD3JR8XyvGav5Jcthre4l2NFqaHb9JXPXaUmE6AVjNnX60pp+UVHGweM=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0793a755-9cb9-493f-c155-08dda42da146
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Jun 2025 12:36:44.4230 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GdPw5hj1JHN1zv4iI4yi1TFgYweKYkdhQlvC95ApRKtGJi7GmRK2mBfcjJTM5ot8vdYcm9LtdyPJVdIxMByAcA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR10MB6051
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.0.736,FMLib:17.12.80.40
 definitions=2025-06-05_02,2025-06-03_02,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 mlxlogscore=999
 bulkscore=0 spamscore=0 suspectscore=0 malwarescore=0 mlxscore=0
 adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2505160000 definitions=main-2506050107
X-Proofpoint-GUID: mmpqBdqjcJ0ZQetzALYC4MTTrqaKeini
X-Proofpoint-ORIG-GUID: mmpqBdqjcJ0ZQetzALYC4MTTrqaKeini
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNjA1MDEwNyBTYWx0ZWRfX/HawlRuCF2Tt
 hYyjJSDl9HRbsS6YRSHhH74HNClsREfdFKP9S0zJq/GZpF/ql8gdD4YjzSx5PwNrz+rScWSsxcG
 SPcdx3A5TrA+1tboI6pg5PZsqNeJWR0598IDymTD77QgtW2dmtoSPnIIkFpCYz5es52SFnwiXco
 wgAsbEF8j+Aq/fjxea7LfTcjCykNhJ0rQtlw4GSO8KTeChLRSHLh8xBfhc/c8AxjVoOMm6MbONw
 UABePov+YNJVwRs+exhyww9qEYFyXXHzQTiTa+msqm7+A/dgHtG5ypR4DatruvMOl6hypQHN05B
 XSNjoNmHrSNLVAk2uDmKwxwBKzWcw/VMEzOhXX7I+Jf5bPtXFssrKLlx9l4PrX03ncuTacbIXtO
 P6sQdocY62M3nzbzvrE9oMt45V73Lk8DTNY3U1hA5OUMtiIWOEztalw6Vzcu5YGMRlZiWdjJ
X-Authority-Analysis: v=2.4 cv=QI1oRhLL c=1 sm=1 tr=0 ts=68418f60 b=1 cx=c_pps
 a=WeWmnZmh0fydH62SvGsd2A==:117 a=WeWmnZmh0fydH62SvGsd2A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=wKuvFiaSGQ0qltdbU6+NXLB8nM8=:19
 a=Ol13hO9ccFRV9qXi2t6ftBPywas=:19 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=6IFa9wvqVegA:10 a=GoEa3M9JfhUA:10 a=yPCof4ZbAAAA:8 a=JoeiNQbFve1SHX4HDcAA:9
 a=CjuIK1q_8ugA:10
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
 ross.philipson@oracle.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVGh1LCBKdW4gMDUsIDIwMjUgYXQgMDU6MDM6MTlBTSArMDAwMCwgTGlkb25nIENoZW4gd3Jv
dGU6Cj4gVGhlIHBvdGVudGlhbCBvdmVyZmxvdyBpc3N1ZSBhcmlzZXMgYXQgInNpemUgKz0gcmV0
OyIgYmVjYXVzZSAnc2l6ZScKPiBpcyBvZiB0eXBlIHNzaXplX3QgKHNpZ25lZCkgd2hpbGUgJ2xl
bicgaXMgc2l6ZV90ICh1bnNpZ25lZCkuIFJlcGVhdGVkbHkKPiBhZGRpbmcgcmVhZCBzaXplcyAo
J3JldCcpIHRvICdzaXplJyBjYW4gcG90ZW50aWFsbHkgZXhjZWVkIHRoZSBtYXhpbXVtCj4gdmFs
dWUgb2Ygc3NpemVfdCwgY2F1c2luZyBpdCB0byBvdmVyZmxvdyBpbnRvIGEgbmVnYXRpdmUgb3Ig
aW5jb3JyZWN0IHZhbHVlLgo+IFRoZSBmaXggaXMgdG8gZW5zdXJlICdsZW4nIGlzIHdpdGhpbiB0
aGUgcmFuZ2Ugb2YgR1JVQl9TU0laRV9NQVguCj4KPiBGaXhlczogQ0lEIDQ3Mzg1MAo+IEZpeGVz
OiBDSUQgNDczODYzCj4KPiBTaWduZWQtb2ZmLWJ5OiBMaWRvbmcgQ2hlbiA8bGlkb25nLmNoZW5A
b3JhY2xlLmNvbT4KClJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFj
bGUuY29tPgoKRGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6
Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
