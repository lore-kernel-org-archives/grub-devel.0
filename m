Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BE328CEACEF
	for <grub-devel@archiver.kernel.org>; Mon, 17 Nov 2025 18:05:47 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vL3bS-0007Jb-9C; Mon, 17 Nov 2025 13:05:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1vL3bH-0007IV-6s
 for grub-devel@gnu.org; Mon, 17 Nov 2025 13:05:15 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1vL3bE-0000V8-Vc
 for grub-devel@gnu.org; Mon, 17 Nov 2025 13:05:14 -0500
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5AHC9Cpe019471
 for <grub-devel@gnu.org>; Mon, 17 Nov 2025 18:05:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2025-04-25; bh=C/wn0AvsiAirhEyjXu
 8rHQUV6rLl4Q/mRwgSrmMrsW0=; b=gNxeoNbetwP3pUXH1m5LGC+c548c814ncn
 +S2c53jTHJy8oJjP6ic2LNAWzJm5nRPhGUzShgLalpx/Jm0zHgvsp1hhHRmF5MMs
 ib4kI4rPzHxOBreIbWYaLr1Ge4Zf/XzJACT7uW1B43xT1cNx0czMpCXDxldkzWji
 oSXH8nNVIPr2QoHwk55rrKLI78FbuO/f4KmZhVS4m6v2KbPApKY2fcJTkcTBS0MM
 OjBbU4oktblHs+E6WM73d6l9X1A58xsjYU1iAHGUgGAVmfBimYxBmBXlcwJEx2nH
 56ZZX0H66cY8qrQhjThe5u6sMFavJr2CQJKD/F0IRv3DXHswRCHA==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4aejbpu13b-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Mon, 17 Nov 2025 18:05:08 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 5AHH5GtX009766
 for <grub-devel@gnu.org>; Mon, 17 Nov 2025 18:05:06 GMT
Received: from ch1pr05cu001.outbound.protection.outlook.com
 (mail-northcentralusazon11010043.outbound.protection.outlook.com
 [52.101.193.43])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 4aefyc242u-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Mon, 17 Nov 2025 18:05:06 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=w1M8b0X/n6d4jX9i4Nia+Fpur+HpdXRDDIpc8mr0Tror2T0L4mAtp2GGEDx190MSqXfPmERpwU7GtWJbxekvAKBFBDL73D0RG8m0mohTYdVqDNuCgAwlYJvX135fMcnS2ZPo4bfRyqL6lUc3xcb9Ay2UsWakQeZ3hv3HgkbWMlUWpexFpfKuyIAai0HCdo7yIZA38ZVrFLfhnBOl54IVZVKOxC3Y2xT/RHxQ4ivzIkF9lvDV8CI5TuwLph1brC5isXBJtth6t2Ky3pFv0X1cpmLeezU9X7vOePKkEoTOMCGRc2tHpFICHIZpdbh37/J//zALQQLOhLwBA/qxHxLocw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=C/wn0AvsiAirhEyjXu8rHQUV6rLl4Q/mRwgSrmMrsW0=;
 b=zDNK5KFihvTLn10G2BZ5wTDqP41SX0BmIo6uKEm5WJYWG5er5VgpmJ3SOpfrNBmmYkcHvJIuWNYIodJVpqHS/QYh1VyzpcZqNrcCIgCo5zl3+loUougATb2xsMqSg+linyKCqSQFyulj9qPV7MWmGVJI6VDMsZQJWbwFm8DvFpdOXppLfYZECE7bsAT9gWpzo18IhO/K7ebU9Op8SYVgDfWQE9LVC4uUJUqmBP/jQ33PFMXIURc0CV8uyi/c92E8p0V1AILCx6zVx0jp0sQxdNg6aRlJJSOXhVW2cBHwV/1qPtgCuhxzmW1JY1CK7szVdfQFO9q0n8RsS+BuAg4MJQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=C/wn0AvsiAirhEyjXu8rHQUV6rLl4Q/mRwgSrmMrsW0=;
 b=ou/cq570HpbV7xAJnjWyUzs9jHbhf083B29whvNsMONuGVpHkfwoX6tCVLf+n6vvAQUj+6QRBvSz1aa2MMO+lvpZixAScplTHJxdLAG4tng3JQmXtYbqj4zV7+vuHSwYWj2k5QLTnMQh4dKg4x0ODmbOzzSEkRP98fcfrmj5tXM=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by DM4PR10MB7506.namprd10.prod.outlook.com (2603:10b6:8:18b::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9320.19; Mon, 17 Nov
 2025 18:05:04 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b%5]) with mapi id 15.20.9320.021; Mon, 17 Nov 2025
 18:05:04 +0000
Date: Mon, 17 Nov 2025 19:05:00 +0100
To: Alec Brown <alec.r.brown@oracle.com>
Subject: Re: [PATCH 0/2] Fix misc. Coverity issues
Message-ID: <aRtjzCg5gYvB7hYl@tomti.i.net-space.pl>
References: <20251117071115.4029271-1-alec.r.brown@oracle.com>
Content-Disposition: inline
In-Reply-To: <20251117071115.4029271-1-alec.r.brown@oracle.com>
X-ClientProxiedBy: BEXP281CA0003.DEUP281.PROD.OUTLOOK.COM (2603:10a6:b10::13)
 To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|DM4PR10MB7506:EE_
X-MS-Office365-Filtering-Correlation-Id: a4623173-a4d7-4a1e-a8bb-08de2603d5b0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?QgJq6siyYTDtZUY1IMSNVf95lKelbk/XSQYlCa4jszO9JSY9DF4s1f0+3O4I?=
 =?us-ascii?Q?MHlzumKBgGLeDJOfqKgSSKVOPfIjCKh9woPAY5y0MSooc4JIxTMwwwg2GlbJ?=
 =?us-ascii?Q?/Qj6wGbPXylYgaRIhu40UBR9e2jVVnQLKQVDdsJ8dDTXMKweGEeTqjAuyYjT?=
 =?us-ascii?Q?5/qnTtd4fNhW2JChhTOzbAG+1KML/LKRJZQryqvVL137cCqjj1PIfkr4EOvH?=
 =?us-ascii?Q?OPjEJmCPxRePBd/BK9HPJWXn6r2yE0JHxdIePW5HdUN3MW6Q33EswAGezs2Y?=
 =?us-ascii?Q?FB7FM6kGK9VcFe8Jtt13IWrmuAp4IywWow9vsTXzFfFz0wzgXTTifhqyd4sQ?=
 =?us-ascii?Q?Y+gK7m7P6i6joU+u8hJLVkCvI3i00X3IHfwnqdrN/WuZ1Vam41FGo6jLqQE0?=
 =?us-ascii?Q?lNegVkKphLLfGNuSwgCX/xqAYzjn72vSpB6g3AetWZagr6ltJ2ZLCBjI7BoX?=
 =?us-ascii?Q?Z3m6g5kYDDqmADNGgflBFfCdq3i7MzQFiv/lf/T30Af+xdzSqy7gJP8Dulh2?=
 =?us-ascii?Q?89l50O6xoMt0OD30iFdpPXQJQiDnwQ7A5oO6k6pHGhrMKe5nmJeZprOmDILm?=
 =?us-ascii?Q?A4UOWFqDH/sCsnudGS6XenYxDWMB3pzDs62auFjSq6uxdTwjbmBldKobtGXx?=
 =?us-ascii?Q?SRCI4DaQRcnDD2lqK/AV/lXSDOpMdj/7uwg+OOt9IUs4rligoqf36MRb97Kw?=
 =?us-ascii?Q?hEa1lUtnAwuCJomtVpm2+8gdm71Tq1c6kiKr7F57x8zTQk/cFI6L+bx6ppCg?=
 =?us-ascii?Q?qTJU/PrqouZiwLgIgGDdCYCKGXVzv2LK3qsjHFqLSTtGLjbo5O01prt18OEQ?=
 =?us-ascii?Q?fOWaHUT0B3W5cd0xzJaFT9SkdykJOyEnZyn3Cj/qKGn9Yv3qn2X1AutbK9Nh?=
 =?us-ascii?Q?bf0AFJ100uw0u8/s1P4iSSdjrGIUGEsZZVpkWOS/dY4aAa50wd8eFh9zUEzt?=
 =?us-ascii?Q?7f7NrdK/zk5IptSMT+mkFDGpEbNM6CugZDzpU8lSoQ/pl8qwP6kqWSxYjH5s?=
 =?us-ascii?Q?/+M98dJoyiM4Fh9eE5pv1y/IFhcAverdv0eQhjt2h2f+IzA0zDRPtFyOWVGX?=
 =?us-ascii?Q?0tQFSkizWTYpjYZKW4eJGHVKiXCuKLwdiLWr13j3EQacoJopezGHZv1KfTzT?=
 =?us-ascii?Q?vLt+PofAd2w4AA2Ksq5FAuzIgOmwG/AJqUvkMH52B7mrAX50e6/jvBQ4savN?=
 =?us-ascii?Q?P2ACDoybA1KOL4dVMfeX/NPBUbos0ezpy4QcJUQx5wXaTEJUAvIclntFtndc?=
 =?us-ascii?Q?O3R7qYzNN7JJl1WnsM5xiIdMwIK6ZDlaFwfVlFgxfd4Q5Vc27VN4wdRY/qDe?=
 =?us-ascii?Q?dE5a7Nd4vUjHWjVLrFlByXqnb7lGIsjb/J2Wy9aH2V3XkNWB3qEADtpe8O87?=
 =?us-ascii?Q?zQJmlCo7b2u55lCdbDgrt7LEbrVozKnfkakIG75k4XqE1JiHw4yRCshT1Z2/?=
 =?us-ascii?Q?L9wDJUr/jIik1znjc39818cEbEpVBt+l?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?OhnaypxOFlzZGzvYrp7Xsv5hF5zcCIZ2JytFD0Nl0zZkcgBusnj8vLKhqmDE?=
 =?us-ascii?Q?C3/Fp7ggSkq5bdTWF7wvQaogOUHHzLtkSmPfRwQVcVhP7nuCcsJlI8sdG3kA?=
 =?us-ascii?Q?lum1l2ZVMuIdGC0GKVeZir6HF1j3sR9rWSR0kaFUGldP2kKmPGW5KXnE8s+I?=
 =?us-ascii?Q?0LGocfYRhdwXv2C9CS7WOLiHwStWBSxZJLcLHMVu/CEJ8uynFZhVndJ+GzR1?=
 =?us-ascii?Q?LQga3p0JH7++bLzzwvWJP7k6aUX1m1p6sV5TRCduNYTAUBEUM6qsFYt0/d/L?=
 =?us-ascii?Q?5McgA6j4hIxjLigV4aHzdZSqdq2+//ujME84BBB8nZ0WCID6t6xPQ3s1mSyt?=
 =?us-ascii?Q?xIOt1GTlJT3k0zdAJYBZb9eJMBDmLzN0LQLqSlhQUjo6d/d8zy0LEJW4dbW/?=
 =?us-ascii?Q?MkMjkUXJFPHMh/XeWUblxb14mxsi467jFidmRFtLFbV0gyD6LlOwl+cEaduU?=
 =?us-ascii?Q?g07ro7wn4Ln640/k6SFpOaR1pOWuP2lbgnluWS40nPveeaphXOZ7mathghWh?=
 =?us-ascii?Q?MQ8CJGizwuLbWsYSLKcZdC5c377Uoqt07sbAI/gClY+E9u+F5YgVCN8ZrIhT?=
 =?us-ascii?Q?jaNvzMK8JNvPufERvHwtSFeMCbnBouogE8h/NXWxY6dLW+kJS/CrRqxns8Xk?=
 =?us-ascii?Q?3Pd91+vK6A9bSM3l3FFGtZv50qqB5UO7Y/nH8eW8xWaEMwzJyVI1ZIOz7l4a?=
 =?us-ascii?Q?3ewaTRLsWsPsVi1lKmk6usxvPc/XhaIed7ms6iStxlOKcQ/sqtdE1/E1UTsE?=
 =?us-ascii?Q?rFYok5jk7rBCHeSuehdfT7P5J569xy2jSQHt665b1slf/qRWDP7L+o9ACKxb?=
 =?us-ascii?Q?WPQApOe0VivN5OqDFfIH/fvq2UfNbHq2E0R8871QCVRXRUg8h/WZWARjlpO/?=
 =?us-ascii?Q?M1M9/9/icSBV0wkoTOp1UeOF6QBUzRCeYKxA8eqHt0Q/qcL1/l7pp+pYRnwV?=
 =?us-ascii?Q?MqZndSG+jkOfA9Qmxa5P3JY6RZND+5Y/jqUPZx8uBwqef7fimsK4KngWmfHl?=
 =?us-ascii?Q?AR/IQmv6pLkwBa31YWu5J3R8vgKbBulhxngpfuRr4OE0bNXX+OVN1isTy7k7?=
 =?us-ascii?Q?Yu7bD/Dx9MTnQh2jAuXpm9fYYOdhuYezfNyn1tzyn4Po0rWIF+jBeY0O37v5?=
 =?us-ascii?Q?02GuyK0bHz7/SFj3FfRckoDnYZjfTYn+PQ3dfZRTxlJJy+wqPZ3kwyOwyBSo?=
 =?us-ascii?Q?V7LfGMzUd2MIuu+lYAj4cA/u3cM38xuOTJz2JtnHXlLKXJknjxBh0T+uZRvr?=
 =?us-ascii?Q?Gq/Fxbozo18BwQK7aMrb52wa5jfNtKXfZs6BMr036TFxku4XNKYCQufmiESU?=
 =?us-ascii?Q?u2IZFU3nUclQ/Ovxq/HdS78NfHRRtbnd2UJOsOf5TSWk5YHCg0c4p83bYvCe?=
 =?us-ascii?Q?8QkjLFkNKDDSIqouAyT+li07oy73W7CAXWQbCWhA6WxH3q5mnAtW0FwHRjLc?=
 =?us-ascii?Q?/kZgcx+Q+44Ky/scSLTHUmQLKFisolU2fiDfpn7SVf9izLKC3RKzYsRXhEFa?=
 =?us-ascii?Q?dBc/3VMIkAQcmaLJamJQBNPJYiQCynOpy8x1M8l1j6gjT+bRL+PmPFmtJ63J?=
 =?us-ascii?Q?Mi40jMfwd/x+QBFVc58NyM6h3npmIJ4NTHWscdys?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: RhI7wG4QmO9dCCnyIfdP+aLbmRpkoitzRViJNnRvKQ8LzHReRJJjMAXWf1x9xXATvydVF+eLH4LUNIkdB/TlUlKMv/giqj/Lp1VSZdrDFGclgeKFBObjRfLZPIhFLxoMGUSudwOZLLGSDxHtcXD5ErPkWvOs/+VlcRE5yle2h+mwF93xzbhN0EqBPkdDrqsLFfIy1Y32rAU58Jk0ThfCW2dJ10U21ML8CXfJM+74LGYjBD9qgUlbxIkcOFUru0OmbBsOn7E8kgXD3zaRoVeBNesUM+7NumMKrVWfE8ysDZdfOTqxtqOGFTu8JPhcda3He9jsr8jRIE23Ov0bTjAxFK1gOYFf4wAZWrRof1Pjmvq7Q4bvfaC2fSeoLSuS2GWOmb7WdPmYyAYeLdtLgQf3SVjOQTlFeUdz9O7IQpeAnxCNUb4y8Sa0bp0dbQKoCG8MqL6yIinefOPbJciojSseNKUQ2ZQ7S6hGqkxinyk68tQAyK65KcMmODTEWALJav/WFiV6tAYlXC/FYV/EZ2kIl1W5/NqLBVcfon5xTCcN6ERjVGp5vxeZTwUd8h2XVGf3FgwehGcRgdoeGjeG3gSYhICpQpRv6jYCBlqa9GF2fWA=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a4623173-a4d7-4a1e-a8bb-08de2603d5b0
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Nov 2025 18:05:04.7246 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vwjzJ+2ExZ3sxWTW6wF9qQ9EeW0Tpj1iM+VuJZX+axeyvyFd+HInBAMeezGK6cI9mI0TszhwxwvBfrODW6dMeA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR10MB7506
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-11-17_03,2025-11-13_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 phishscore=0 bulkscore=0
 suspectscore=0 mlxscore=0 mlxlogscore=999 spamscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2510240000
 definitions=main-2511170153
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMTE1MDAzMSBTYWx0ZWRfX/avdFYuKlcw7
 Oc5bgUuCc0nRWztWkjJOiRGx1V/kd1NbMuDG5dE4VnnNLgQPK593OyhU+2KokLEMkMpLpSbumw4
 vG4aFEjH3Jfqg0ZGi+XpK8xYDRkhz8vQ2V5NuQYU3cV52S0imDpV5IPl+DIr9TnNv4+ENDFya53
 +cNzR6eAsmQfS6XJwJZIrsW10w9+Nq0dZqZu4f1qZ7Di1wo3Qe/QFtUWl4gPYoUxMURAsY2DV4S
 47Cw9dny606VG8enp1oaIycamKjzZ1Y6KLGqi8Y22jgwd2UCx489/HTHCj8ohh2LLae7r9uNQPM
 eWYYqTVeWgaXsmcKS+C1dGTF3d4sM0JU31EwQ/9vdbNX6k9XWxd1bxPtfgRz6Xej351uEpGM39+
 u72uyyNl1c40JqFhh5FWpjLq1DXald3z1dyAfLLN6QBNdHmSNk4=
X-Proofpoint-ORIG-GUID: YB6of9kZPSYBEfgtZ30cSt39pyIc6ha-
X-Proofpoint-GUID: YB6of9kZPSYBEfgtZ30cSt39pyIc6ha-
X-Authority-Analysis: v=2.4 cv=a+o9NESF c=1 sm=1 tr=0 ts=691b63d4 b=1 cx=c_pps
 a=e1sVV491RgrpLwSTMOnk8w==:117
 a=e1sVV491RgrpLwSTMOnk8w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=6UeiqGixMTsA:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=yPCof4ZbAAAA:8 a=UtK46o2Y8iYCKEpJXg0A:9 a=CjuIK1q_8ugA:10 a=zZCYzV9kfG8A:10
 cc=ntf awl=host:13643
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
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
 lidong.chen@oracle.com, ross.philipson@oracle.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gTW9uLCBOb3YgMTcsIDIwMjUgYXQgMDc6MTE6MTNBTSArMDAwMCwgQWxlYyBCcm93biB3cm90
ZToKPiBDb3Zlcml0eSBtYXJrZWQgbXVsdGlwbGUgaXNzdWVzIGluIGdydWItY29yZS9mcy96ZnMv
emZzLmMgYW5kCj4gZ3J1Yi1jb3JlL21tYXAvbW1hcC5jLiBUaGVzZSBwYXRjaGVzIGhlbHAgcmVz
b2x2ZSB0aGVzZSBpc3N1ZXMuCj4KPiBUaGlzIHBhdGNoIHNldCBmaXhlcyB0aGUgZm9sbG93aW5n
IENJRHM6Cj4gQ0lEIDk2NjU1Cj4gQ0lEIDg5NjMzMAo+IENJRCA4OTYzMzEKPiBDSUQgODk2MzM0
Cj4gQ0lEIDg5NjMzNgo+IENJRCA4OTczMzcKPiBDSUQgODk2MzQwCj4gQ0lEIDMxNDAyMAo+Cj4g
QWxlYyBCcm93bgo+Cj4gQWxlYyBCcm93biAoMik6Cj4gICAgICAgbW1hcC9tbWFwOiBGaXggcmVz
b3VyY2UgbGVhawo+ICAgICAgIGZzL3pmczogQXZvaWQgcG9pbnRlciBkb3duY2FzdGluZyBpbiBk
bm9kZV9nZXQoKQoKRm9yIGJvdGggcGF0Y2hlcyBSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxk
YW5pZWwua2lwZXJAb3JhY2xlLmNvbT4uLi4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1k
ZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWIt
ZGV2ZWwK
