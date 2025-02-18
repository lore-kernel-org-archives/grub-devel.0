Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 73032C021AF
	for <grub-devel@archiver.kernel.org>; Tue, 18 Feb 2025 18:03:59 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tkRwC-0003DH-Hv; Tue, 18 Feb 2025 13:03:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRw1-0002rB-3n
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:03:09 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRvz-00053v-Ed
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:03:04 -0500
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51IGMYZ9023782
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:03:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=fPJTYLRdV8hVL299v8
 4pOqs1M9PIM6WRoXgU1X5CuN4=; b=KPkt5/weaedrfM/eu5xl3kMczLCP2Zuoze
 t/SaRMWanIE8MQOH2pU8Z2o7WxS7/hhQ9f54js0tKjnMJ0/rKoiBoeEsofUB5rsn
 3I1BfYGsiIdAhnuACIEnqfO6NwVpHCLQbKCiA5+tNGuqGdhyNnS/6JYNz4lKpu4U
 m4La5TFI39YRjPgeH7aU2mFSDBKi5Ru4f9fzrRQ7NiaQ9oUZXg5/Qs3GpFMSxpcB
 vXzRCnMjbgkvQg14GjvoXZw/HjS63V8w1NezIGaywmOHdMk09jfmcOX5OkEUqQk0
 ynerOx+lRmJXhplLVR81ORxnZknhWeQdHiRmtAekL1E6QSx9ugPg==
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 44thbcf5kb-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:03:02 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 51IHbmKW004256
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:03:01 GMT
Received: from nam10-bn7-obe.outbound.protection.outlook.com
 (mail-bn7nam10lp2049.outbound.protection.outlook.com [104.47.70.49])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 44thcfnsmg-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:03:01 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BL62kBTMdIyVa0LjgpezS+jkTkT1IdWXNwxmrIuKp4H2thfwWqyjO5bLMAi3/2rK7jkcsWSliyjWE7t72LBQOFkayV/WUdt9ckAj3H6s15IUlJk3fHLuKKNLyFqC45C2sjXLZvjC90VRBJg8XnJ/r9+c9zaXhKEHQWQ40vGUQhQzh8kW1Twm6p67nGauwTxO2GQRNpWCRiVT5k/A2D0JFZAX1eErpa1n9zcT+Dw9uk3Jes4msDitPV7tlamj5IYg4hnxsLfJcUlnNvTMlWSmsrrrL/pxv/pzzYHcbSGuvCNn1BRUa0GIMaB37cNiWIWRxJYyKOjPOiZ0L3S1+I0fdQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fPJTYLRdV8hVL299v84pOqs1M9PIM6WRoXgU1X5CuN4=;
 b=AGwASeEdguVNvCD8HE9fEUGDkRIyoXUBoXz3vGSG9CsGeZqRdW4NMfMRr1ndcmtSH0ktjvWQvlksKo8qauPc7zO3AZHjmWGKVL2DraL1XCpoMZUKQvRmCkPtgTFe5HTQi3Nzotf0fod5ZMCfm3YvLWnyNI4VCW/zeoHXUhfqTwI5MiwcKqA6I/EGR5p4mx+U3CW5AEYlvBLGk1buhnyBH0FS9Hd8vUuefLYvzwPc3rcXMRZKM/Y1egSgJWXyCK9H++V7xWHRwunWH9Puup2u7Dk4U/WwP9drgcTfxihc4wtMdPgWVAS7rcwxWsDe008fffoOM4cqWophGLG5uonHdQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fPJTYLRdV8hVL299v84pOqs1M9PIM6WRoXgU1X5CuN4=;
 b=RV5r0RXSyNTVPn4h68CK4ETYSZt2bdHOxOb1NVY6haMsuYBuMxTcIW+B0NPscvNR/+v6fo/9eWnImB0uvavPN0zpr8ZJwh4c9zo5D+OpfdDJDJuIkzsRFYQNHTfuOk4lmRlgHGlpbzoUBoHGaDNcI3JgVGi9rt0JzOBF5ORO4SI=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by IA1PR10MB6267.namprd10.prod.outlook.com (2603:10b6:208:3a1::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8445.16; Tue, 18 Feb
 2025 18:02:58 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8445.019; Tue, 18 Feb 2025
 18:02:58 +0000
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 29/73] net: Remove variables hooks when interface is
 unregisted
Date: Tue, 18 Feb 2025 19:00:35 +0100
Message-Id: <20250218180119.16617-29-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
X-ClientProxiedBy: WA0P291CA0022.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1::22) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|IA1PR10MB6267:EE_
X-MS-Office365-Filtering-Correlation-Id: 177fe1f5-3a95-47bd-3dfd-08dd50467a1e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?9vH/F5BTuC2f87p9sdYW6DQ+esr7nJIFUr7mMXLBozvQeQXiG2Zz2jrIVvZF?=
 =?us-ascii?Q?qgFj0pIFTuBuzVg7n6lBO//Ec+ol6XMv3ulRVnIwohxBeh2c0y5oCShARqV5?=
 =?us-ascii?Q?7AnnUYygM0V4zBbG4dsdPj9VBvdok8B6GBWxDzxlL3NpB79DDTawFiuAmLmP?=
 =?us-ascii?Q?f5OIehF4PjAS5PwhvefFGoaAkAAcflJ7LiZzk4IPTuU2KHrmIcP+W1Lmohuz?=
 =?us-ascii?Q?hb6JTII39DtL0fzP4yy3ZXuZVrVS+KJLKi5HxRJOccYZknOJXWwB6LQLZrgP?=
 =?us-ascii?Q?GMFlb5y1tfrsaFrH9E5NivCATYkypDeF186InrW7Zbw0TPFbHKu9cZrm3Ztq?=
 =?us-ascii?Q?8qI6uB2ViIjsvXV2Z5CKXNwfOyb91T61LvZ9GcXfJ9VWxYkTsg00nTV9neU9?=
 =?us-ascii?Q?1ru2Fkh5fcawJLXTZP88Zv9a5KhwNjwe558+QNcohpCwkMuA644iG8YF0pcW?=
 =?us-ascii?Q?R9+SQ3GJXcuRfD5ozS2STBnS3OHx3kbL8uAlDuS4SvsSZZuc2IzmpKvxA2N+?=
 =?us-ascii?Q?lrrESJueJLC+zVuFzjahjtaJOSfcUXQLbfkJM4WzmtJCqQxTOs4IqG7eh42A?=
 =?us-ascii?Q?wrLYFtUf8F7KPA7yzU4g9FJSwHuhU2m6y2mX04QhmFWHlJjAaP+ZXpfSIWSL?=
 =?us-ascii?Q?S1us6Z/d7MXRLp15Uyx2MrnFfTwbK1xMc7cHElIUJNxqX+DFl3Y9nCiuz7JZ?=
 =?us-ascii?Q?R2fzfdVlZ6LOYWg8+K6sC3Y1zCiQKqR6AVhKZlwVo5eD4/F3z+RZ7S9zpb+c?=
 =?us-ascii?Q?cpZaR2C0+eebDBs/hUlmuBbEQHneOSbnadIqnq5lW6/qiFMs/zM8HFeFerGd?=
 =?us-ascii?Q?BwiDmJ7tEox6NCnV3aqg1W0VD7aitw+opxSR8FiOEtMV3sVUXQLtOCQUmMPp?=
 =?us-ascii?Q?dQNv9KOo7OH8MFWojxe76PA/xDAcgr2mzDNGVEwLK1q8efmLMn2ARLb6MGvB?=
 =?us-ascii?Q?o2k9CSFmG/Y1QkHX+Dv3taPLJ9txI0ZeMLGzZC4AdYiLWPPqn6sSyO5Gt9aM?=
 =?us-ascii?Q?ZqMLfieMeoaRYcrLr1QTdujD+p92Uo54LU+82SbUAFGw8nozo7iO/VAy8pjs?=
 =?us-ascii?Q?/Fu5IXoiTKXZXGkRBsHiAMcEd41qaSk9Ppctez67Jgqv7hm3AIiKpGeWoAp/?=
 =?us-ascii?Q?a8Om72MZ/Gg6gU4B456cmOrs5HeZkT8PlAWACAW+f0U2LZU3IC0tudwPCNoA?=
 =?us-ascii?Q?LVbvusnLtPsoGWgmRvv2JH0R9W2+mTNARV+uQI8f3WrxcDeUyHHVTceU37FI?=
 =?us-ascii?Q?QgC4RdTkbm5FW4B40wK0jJdqinUwNXHkaLCYvKVKS7LVXOhQt4LC4doBTjLh?=
 =?us-ascii?Q?3mn4JyMqH7GnrdD7zqeJUI9bW/pEq6HCsJgbpcS2vV2jPV0KAmuRb/ox2TJ3?=
 =?us-ascii?Q?MuK6Z3TWrngmKuesa85yhaUUW/B7?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?I/fu6delkHkhLFSgPOEG9c5YvIL8aHo5dDBz+HKJpymjcHVrCwZNJrdOcmPq?=
 =?us-ascii?Q?yQYFDAgK7e3YfmYaoYmyjYl86CFYP9xFpu2KPCKkXQ9S2pQKAhIZkRoY2g7Q?=
 =?us-ascii?Q?rHRjFze/C91lkSLxyfYq1zpWcCmP8QHl9qSHK1N8ozkKqLPIsdRMbD5BwaHp?=
 =?us-ascii?Q?eXvrTzmMvehSHXrWiFV4I1/jucae0WxKQZEKyhMUxeFSbDyjrRYzMnAU9WaK?=
 =?us-ascii?Q?TpH6E/3wO9ZhMA7MJMTWvZnGFQRmZecUYk9t0IxoHdoF8s/QG/ROH3CD3F9g?=
 =?us-ascii?Q?biqHZ9FUiEKymnHVr7IPuhBRY0CZKMGY5E6xGEtKT/kaDihqdCtz6vnxeg5h?=
 =?us-ascii?Q?dGEVBn3zJuCgZKzAed5Tr7Rtl+f9ESq8OQ0FeFiZ2QRYUpoCMNb490S/E+hG?=
 =?us-ascii?Q?TeUYe7W6mlWcD9KPtA6d35tj0DD9h8juatZP7PMdLC8qeHolxLTJmKT36OsH?=
 =?us-ascii?Q?1D95ovMC/uxOna0z54SAa1y3I7NtRmSyNLt+/fcdS8dY/EOD98y2dBEZOMgq?=
 =?us-ascii?Q?dIJYfwhnn20+Y3Gzhbfn2jWs3AkVqSp91DumXg4yEAD7xSTLKNPmG7XuFCMX?=
 =?us-ascii?Q?UdY6WIkWTbyAnM2oVW9JUpF0QfdmNck7bQoltL0cqjIQYiPQ1665oF/lpogS?=
 =?us-ascii?Q?ZO91YjZ+Ayw1JjtpYjvJJgrFuGlH13eyuWcMAmJUjnqgRiJ+HqSQzWOy74yT?=
 =?us-ascii?Q?CJuinNEfKySu7LfzQ1NpFwJzvGWD48qfgLPlCjSpXue9JXQ3ibE0uS8O45hT?=
 =?us-ascii?Q?eM7eih7MP1MKPfDcTJDhf7K2jktNaJw6Fay5AvwsomJ7ZsMCBunmp8DjupdS?=
 =?us-ascii?Q?Jg+dL1PzhPjT4+U/HR9Pvi08V06ztQOxcTsdDnWu9yx8mM+k93wkuKRd11Hq?=
 =?us-ascii?Q?+kHNyQtzkLmtc6y7DtOLBnBMcvw8tNX8xD2fj8Y7XBXSOIn/9jyE3rL4zkYZ?=
 =?us-ascii?Q?R/kcPHAH8DiPovHeO2S9bBWfDH/pr3LvlW26DhYxf9vY7agzCsb4BR/Bq/CI?=
 =?us-ascii?Q?hGeaqE1IFUNRzP2ewdx6n6kYufXtsbof6q8Z9wbftbVH5RD+YfCJrbKrciKo?=
 =?us-ascii?Q?x7+GKIc6jzlp1gMBll3UYm0qY3Dz1kMdd/RkQCLjOcCO3kKPjsd/mrl4NzYU?=
 =?us-ascii?Q?4TJCP74DeWCHIeGa4RUbZx2XO2P+IHv7bukitWQezgIxveKM5N2wp5XehoS4?=
 =?us-ascii?Q?Ix0i6QL5OJZmvpyRbFCTe+UJhf3A7cuYO3huFdow0FMCRTE84rt+LJChjkvB?=
 =?us-ascii?Q?yitN3HBO07NIMvDOmQF8J+7BNHTOxiCDERYMQQBuNU10vUroOUQS4B29YjqG?=
 =?us-ascii?Q?3qvYzp3QIvqtBDQ4mUVwqR59RDWxuGTrTesYwh1sSfxw300v4eMzb3jek47h?=
 =?us-ascii?Q?qbKhDd2pGcDTsXKUdjbtIlxvPc1hUARVz+kx9z3j4YWEJf+oK5IbXVZ2UUe6?=
 =?us-ascii?Q?Axo5PRcSybv8cJx8JbxSx8hKPC51idwgCV6P1KJ+fog+11C/+HoOoTttuUA+?=
 =?us-ascii?Q?FxYOpuqfV5LMeYmcP9JdzCRYD7H1Ig4h4czx6UA33vv4ApRI0pioyhPnt/wC?=
 =?us-ascii?Q?U6CEhQrgFlwptSePKPwwWXDLbhGZvvUIGyABXN4iQNzChCZKy2WGnJ9buBU3?=
 =?us-ascii?Q?Jg=3D=3D?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: w4ltLXZW/XuMztAvbCB3qUePgSj+STSd0dx/yy0J/B7cGBkFJy6Ii5fElQ0/hb32mq3GTKwgq07RdJKGMsTKqgvSW2wGDnBnxZs7u/YTpwed7HOXC330MaPWR3umdVYcp2JG2dfCzZpfLmDC0gX/8RrXM4ZrIpFbVhP2Sfq4ADl9OMwMZXbF8hjgAKXIUBnNxvb5Zen62ACLwjXZOQY3giaX9aHuyZtN2vXcfc1crTJrcrh8dypPWTmL+jqAShUQBWwlW221yYPmwteyd5GphReUtVglNOoQnuuLRq1aIE4YuRTPGNdXXw4CkvaPUuGIH8WNZwIglBOTreUSli170nl3v7w44TzLia9LTQ+0FhqnRgotI3CEvTKYsBX+XMYM/KRA4I5Zjqyc215zxWKRE/09Y8/hSWQud1cJbroI+Vg8RoWl8CPnroe5ujQwOhNFO2U5xq6xC5DIr3GsZ+4oa6aAVSkUM3g2BRirMMafYLj+nPvQDYgbmt2GUlCr3xGrbzv1JLNQjtKyhKUOHDNqHp8kToxzQ1GuGajXs8bGgaLb97WuD0WnW3VCfPeTKrsW2MFVOqIYMvTnArtb2trLxZzGRePtG7TmenOipYdO8EE=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 177fe1f5-3a95-47bd-3dfd-08dd50467a1e
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Feb 2025 18:02:58.3928 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 59vknHV2rux+t0i1P9j/7O1cF2FaKaAefaiCrQNpcWPv9oA0ykX0PPDlX6W30xFud4tt1qj1hMfSXJWrcR6voQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR10MB6267
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-18_08,2025-02-18_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 adultscore=0
 phishscore=0 spamscore=0 suspectscore=0 mlxscore=0 bulkscore=0
 malwarescore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2501170000 definitions=main-2502180127
X-Proofpoint-GUID: jraKtq5YSMKGtKDQVzY7fQYWeTDMigBC
X-Proofpoint-ORIG-GUID: jraKtq5YSMKGtKDQVzY7fQYWeTDMigBC
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RnJvbTogQiBIb3JuIDxiQGhvcm4udWs+CgpUaGUgZ3J1Yl9uZXRfbmV0d29ya19sZXZlbF9pbnRl
cmZhY2VfdW5yZWdpc3RlcigpLCBwcmV2aW91c2x5CmltcGxlbWVudGVkIGluIGEgaGVhZGVyLCBk
aWQgbm90IHJlbW92ZSB0aGUgdmFyaWFibGVzIGhvb2tzIHRoYXQKd2VyZSByZWdpc3RlcmVkIGlu
IGdydWJfbmV0X25ldHdvcmtfbGV2ZWxfaW50ZXJmYWNlX3JlZ2lzdGVyKCkuCkZpeCB0aGlzIGJ5
IGltcGxlbWVudGluZyB0aGUgc2FtZSBsb2dpYyB1c2VkIHRvIHJlZ2lzdGVyIHRoZQp2YXJpYWJs
ZXMgYW5kIG1vdmUgdGhlIGZ1bmN0aW9uIGludG8gdGhlIGdydWItY29yZS9uZXQvbmV0LmMuCgpT
aWduZWQtb2ZmLWJ5OiBCIEhvcm4gPGJAaG9ybi51az4KUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBl
ciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+Ci0tLQogZ3J1Yi1jb3JlL25ldC9uZXQuYyB8IDMy
ICsrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrCiBpbmNsdWRlL2dydWIvbmV0LmggIHwg
MTEgKy0tLS0tLS0tLS0KIDIgZmlsZXMgY2hhbmdlZCwgMzMgaW5zZXJ0aW9ucygrKSwgMTAgZGVs
ZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL25ldC9uZXQuYyBiL2dydWItY29yZS9u
ZXQvbmV0LmMKaW5kZXggZjY5YzY3YjY0Li4wZTQxZTIxYTUgMTAwNjQ0Ci0tLSBhL2dydWItY29y
ZS9uZXQvbmV0LmMKKysrIGIvZ3J1Yi1jb3JlL25ldC9uZXQuYwpAQCAtOTg0LDYgKzk4NCwzOCBA
QCBncnViX25ldF9uZXR3b3JrX2xldmVsX2ludGVyZmFjZV9yZWdpc3RlciAoc3RydWN0IGdydWJf
bmV0X25ldHdvcmtfbGV2ZWxfaW50ZXJmYQogICBncnViX25ldF9uZXR3b3JrX2xldmVsX2ludGVy
ZmFjZXMgPSBpbnRlcjsKIH0KIAordm9pZAorZ3J1Yl9uZXRfbmV0d29ya19sZXZlbF9pbnRlcmZh
Y2VfdW5yZWdpc3RlciAoc3RydWN0IGdydWJfbmV0X25ldHdvcmtfbGV2ZWxfaW50ZXJmYWNlICpp
bnRlcikKK3sKKyAgY2hhciAqbmFtZTsKKworICB7CisgICAgY2hhciBidWZbR1JVQl9ORVRfTUFY
X1NUUl9IV0FERFJfTEVOXTsKKworICAgIGdydWJfbmV0X2h3YWRkcl90b19zdHIgKCZpbnRlci0+
aHdhZGRyZXNzLCBidWYpOworICAgIG5hbWUgPSBncnViX3hhc3ByaW50ZiAoIm5ldF8lc19tYWMi
LCBpbnRlci0+bmFtZSk7CisgICAgaWYgKG5hbWUgIT0gTlVMTCkKKyAgICAgIGdydWJfcmVnaXN0
ZXJfdmFyaWFibGVfaG9vayAobmFtZSwgTlVMTCwgTlVMTCk7CisgICAgZ3J1Yl9mcmVlIChuYW1l
KTsKKyAgfQorCisgIHsKKyAgICBjaGFyIGJ1ZltHUlVCX05FVF9NQVhfU1RSX0FERFJfTEVOXTsK
KworICAgIGdydWJfbmV0X2FkZHJfdG9fc3RyICgmaW50ZXItPmFkZHJlc3MsIGJ1Zik7CisgICAg
bmFtZSA9IGdydWJfeGFzcHJpbnRmICgibmV0XyVzX2lwIiwgaW50ZXItPm5hbWUpOworICAgIGlm
IChuYW1lICE9IE5VTEwpCisgICAgICBncnViX3JlZ2lzdGVyX3ZhcmlhYmxlX2hvb2sgKG5hbWUs
IE5VTEwsIE5VTEwpOworICAgIGdydWJfZnJlZSAobmFtZSk7CisgIH0KKworICBpbnRlci0+Y2Fy
ZC0+bnVtX2lmYWNlcy0tOworICAqaW50ZXItPnByZXYgPSBpbnRlci0+bmV4dDsKKyAgaWYgKGlu
dGVyLT5uZXh0KQorICAgIGludGVyLT5uZXh0LT5wcmV2ID0gaW50ZXItPnByZXY7CisgIGludGVy
LT5uZXh0ID0gMDsKKyAgaW50ZXItPnByZXYgPSAwOworfQogCiBncnViX2Vycl90CiBncnViX25l
dF9hZGRfaXB2NF9sb2NhbCAoc3RydWN0IGdydWJfbmV0X25ldHdvcmtfbGV2ZWxfaW50ZXJmYWNl
ICppbnRlciwKZGlmZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi9uZXQuaCBiL2luY2x1ZGUvZ3J1Yi9u
ZXQuaAppbmRleCA4NDRlNTAxYzEuLjIyOGQwNDk2MyAxMDA2NDQKLS0tIGEvaW5jbHVkZS9ncnVi
L25ldC5oCisrKyBiL2luY2x1ZGUvZ3J1Yi9uZXQuaApAQCAtNTQwLDE2ICs1NDAsNyBAQCB2b2lk
IGdydWJfYm9vdHBfZmluaSAodm9pZCk7CiB2b2lkIGdydWJfZG5zX2luaXQgKHZvaWQpOwogdm9p
ZCBncnViX2Ruc19maW5pICh2b2lkKTsKIAotc3RhdGljIGlubGluZSB2b2lkCi1ncnViX25ldF9u
ZXR3b3JrX2xldmVsX2ludGVyZmFjZV91bnJlZ2lzdGVyIChzdHJ1Y3QgZ3J1Yl9uZXRfbmV0d29y
a19sZXZlbF9pbnRlcmZhY2UgKmludGVyKQotewotICBpbnRlci0+Y2FyZC0+bnVtX2lmYWNlcy0t
OwotICAqaW50ZXItPnByZXYgPSBpbnRlci0+bmV4dDsKLSAgaWYgKGludGVyLT5uZXh0KQotICAg
IGludGVyLT5uZXh0LT5wcmV2ID0gaW50ZXItPnByZXY7Ci0gIGludGVyLT5uZXh0ID0gMDsKLSAg
aW50ZXItPnByZXYgPSAwOwotfQordm9pZCBncnViX25ldF9uZXR3b3JrX2xldmVsX2ludGVyZmFj
ZV91bnJlZ2lzdGVyIChzdHJ1Y3QgZ3J1Yl9uZXRfbmV0d29ya19sZXZlbF9pbnRlcmZhY2UgKmlu
dGVyKTsKIAogdm9pZAogZ3J1Yl9uZXRfdGNwX3JldHJhbnNtaXQgKHZvaWQpOwotLSAKMi4xMS4w
CgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1k
ZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
