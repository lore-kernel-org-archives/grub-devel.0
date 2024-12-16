Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1CA29E77183
	for <grub-devel@archiver.kernel.org>; Mon, 16 Dec 2024 16:10:58 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tNDfu-00066R-On; Mon, 16 Dec 2024 11:10:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tNDfq-000669-Im
 for grub-devel@gnu.org; Mon, 16 Dec 2024 11:10:22 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tNDfn-0006n7-Sl
 for grub-devel@gnu.org; Mon, 16 Dec 2024 11:10:21 -0500
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 4BGEtri7031915;
 Mon, 16 Dec 2024 16:10:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=iGWIMmIpDEciuy5x0j
 VzldUsrgYmr0dkyvPhTUjsywo=; b=AoaC7i2GzRLPrnj5AVz8BNLxIYRzdzTMXp
 jWOTVKzn2LGuMUKfU/QF57MviAylYNbVPGEvW/gx3KFYzKYRJk9Noruo77Beo76m
 Yzq5Uu97HcrMz82VVYlmtThW/3kiuZZ1lctfNVPf7P/2V6ga517qr4CbohC0pPOl
 SX3zcgHO1XAxMCNPrqqrYq/Egcy5Ctb2CZqesSuYvR1Volls6BkweYcOFUo/g5Gk
 Nd4K19DS2XqSL95sp1NwEGxZuPxOc/Qn4+qaiEn743f7Fe7Op2EVm+PpicqeRrWm
 iNo1Sq4sZYDknPDRPtUjbUIDse768j8yekts8iV5PyDXvum0UNnQ==
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 43h0m03mse-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 16 Dec 2024 16:10:12 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 4BGFSTpo006384; Mon, 16 Dec 2024 16:10:12 GMT
Received: from nam10-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam10lp2045.outbound.protection.outlook.com [104.47.58.45])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 43h0f871r1-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 16 Dec 2024 16:10:11 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UwKsdduL9XycfY0C8GgAbtzjhXssdpPwmKG8UWuhAdIv1UfdrKHa1xjvlVbtzZgWBN+GWALL+OywaBTiL8iDSd5/c2A0kWJefX7A8VALlVX0X0MSIE1I2iqEMOrYBaEnzWZslYdKmFdgzIz43yP4u29yVx7RXeSNUwYo/Z00FZQ+ljcCjibXKmnHKp33zgxY17I1ol7HYPk+NdDSdX6bZSQNHToCdhSObWhUkrMvKuclQj1x9veIaNYLo8Dcqlfqb5laFEGBlG62yz4GQXWpOn2Adk3+vvZZyGyu/tXuqm2uxpd4YeAs67K+dh9ns0vQgMAUDAxtgpqg/X8nsHtpIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iGWIMmIpDEciuy5x0jVzldUsrgYmr0dkyvPhTUjsywo=;
 b=VSOJm1WLwcII4jBAQApyKzlTmfFsW5S4JMYqBJO7qcwtee51/gIuUVSn5mUHylkw8qtsKmCzhZYpTbLQIOAhsFAf1tXma73E1i+zqYXOdsYhvYpxAgmxP1kJJCP0x87JFkooXYoRGmrIQ7wOoekdQwkpvr/TAxEN2nnQjSujLbwZxtLhTENo4w6zbsi1dY1V7iLkTMpZiyez80/fssspWoA4fD3Ijz2m/Mj4ovtyvyaa92K1/uTpI5NZ5MxAUro0SGwSkD+jlJr9BmAGMYMEk2mMYA0eswGiLPa82eT5rWHL/YLiuVTODEsCDsYT5NBY6tQ9Pd5EdE1RIE1yAktXQw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iGWIMmIpDEciuy5x0jVzldUsrgYmr0dkyvPhTUjsywo=;
 b=uiFQMZf+q/xgamRtbDe2W10RRkaWG9ZyanUmzvsZHr2bjwqkoPcatkS0Z8fKZEOr1UIWCA/R9x8AaPiMKAnj6Yk6Sdxgro13NEtARGe+43aEE/bC/FLHvMID2PhWVkHoVNU4wQamq/PM3dUeWqx16Q+KLpnkD4yUiCXfXEkXVxY=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by DM4PR10MB6278.namprd10.prod.outlook.com (2603:10b6:8:b8::8) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.8251.20; Mon, 16 Dec 2024 16:10:09 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%6]) with mapi id 15.20.8251.015; Mon, 16 Dec 2024
 16:10:09 +0000
Date: Mon, 16 Dec 2024 17:10:04 +0100
To: Ruihan Li <lrh2000@pku.edu.cn>
Subject: Re: [PATCH] Reset grub_mm_add_region_fn after exiting EFI services
Message-ID: <Z2BQ3HmBLVtqGPXo@tomti.i.net-space.pl>
References: <20241216042708.749547-2-lrh2000@pku.edu.cn>
Content-Disposition: inline
In-Reply-To: <20241216042708.749547-2-lrh2000@pku.edu.cn>
X-ClientProxiedBy: WA1P291CA0004.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:19::15) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|DM4PR10MB6278:EE_
X-MS-Office365-Filtering-Correlation-Id: af9dae23-19e5-4a37-0aac-08dd1dec1d24
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|366016;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?MOx23KRSQ21tb3mnaUzs6JcomlxV6eDvgMmwh8RELtVajNUWL2D8lDYWBvvu?=
 =?us-ascii?Q?/gBYDUImtnfnrn5kncwv07Av/Wa83PNBohBMMkLCXh8PEaPoCnvTFCoO7S1e?=
 =?us-ascii?Q?UBD5iezULXEeQ/q4xJ/GpSxVKeH6qb6MUTJpTxG75YDN+BPV9Eh5vWMvA2M3?=
 =?us-ascii?Q?fWNxGQEfXJizoHeqX/QA27DXiYnpnz0iqPSeNKH+L68f+RpmevwfpXy0qye2?=
 =?us-ascii?Q?6uOWjNBpRLhXQldjo27OmxXgidHU99ojbvPcyeALWqRnjbUY57bLI4ABr4v3?=
 =?us-ascii?Q?FY58BUmJuLe9VYsNWlHGalnI6raubSCNZhrG3W/hkpZDVWM+iTsvi+vL0lTb?=
 =?us-ascii?Q?mbjYPnxnyHq6NdiILe4DoMIvz9EIHixYuHxXSxRPjhZVP62Srvbl2WaOWuVv?=
 =?us-ascii?Q?fTM4NhuozGp+xEfh89j3bxkon6NH+Ww4L2hLoK8JW9JXTCMhSZSsF98s1zkI?=
 =?us-ascii?Q?zwrCFrDkwstEbjmP+LP5k8Y5MP7wncLoeVpki55d0oeIx6XJdSTW0z+dOIep?=
 =?us-ascii?Q?w/9qmSkF0PnRXzqkPLPEP5E4w0tP5cEIgDTzlBWCEwW4SQ3VdSv3Ue2FExLl?=
 =?us-ascii?Q?cRYYQ2BOPZNpBHH3JZjVP5S5hU3ZZj8Lec3sDXlmpyC+/k9Y2L2thTVgxCZz?=
 =?us-ascii?Q?JBKDpupPL+Sgb6alztaCNQ9fRhMaTPAEDiClGqUkIZ428HtiZDhuPfMeFi9f?=
 =?us-ascii?Q?ZCkEGG2ru2ZSQNJ5/tkcB9ET8kZ6I5VDBba6liEfe1H298ROetuCRID/cTD+?=
 =?us-ascii?Q?lcRHKwnbb8YPuf44x9ynaMA0v40cGZ9oIKHXMx11xLFTMu6ZaL2SpIlL1Z1c?=
 =?us-ascii?Q?qC2Z2kYWyrapvOx/KrJqQ929/PpLfLbGBbBeYyvmRaUo3RrgKI54pzyL9m9G?=
 =?us-ascii?Q?c6DDV8Osu/OFShGWgSyn0ybJjErdIcQuD3c7r27OBYUBAYHvDDCPh4/w/46m?=
 =?us-ascii?Q?ZpWGdpZ/rpDH1sqlH6I4sf/na5nrYH7ZlyaKjagEtoHTZc4wPlt+sKo1ClT1?=
 =?us-ascii?Q?5fBZKM9gcdjQnYjWjl+CQS8ubhwFyZz60ZaFXeqQ2aiHDIxAvhSVxG4rf+8t?=
 =?us-ascii?Q?6hL6MJQgVO7TtxQsUPp3RoKxBEQWJ25GTEixoABKyBjliKI7+/buLQksvui0?=
 =?us-ascii?Q?UthYJ/EGNwtQBRAv96mZKa5RnxIX3ZqBJgwG34+xJ0LZalf7+TZ15TA9VMxC?=
 =?us-ascii?Q?3KshWU6/7PlVReg+/tFheUaZlNLV99BpORG35N7oJ77+wmHHJOKnX36jN10Y?=
 =?us-ascii?Q?2m849hwkPN1fL+PFvtV/Kc5eXOmaL1KkCfJKNpieNqAUWf3IWVF7bSdladX1?=
 =?us-ascii?Q?YUKuNIlUD1JwB8kFM//ei4zro4zULikc4qidirH5s8cBLY2/edN61zXLeBzi?=
 =?us-ascii?Q?zK3iPIihwQkLfgCzay8lbYdCJpq4?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?LzrWJPR3wlo9V+l6FhqBXnplxRUCN2P5xzjORoERYFtujwaSd+1yVl9d8SBq?=
 =?us-ascii?Q?O//f/90dBENsrJObOq/MGHxdVTamRkY34Q/zxJK296JrSi4Fuq03ELighV6n?=
 =?us-ascii?Q?Gmyj+5e+RSzOdARbMkjmF1hzRzczUwx9jEOfMSeN6kvu5fJpmq1T25qWFxv/?=
 =?us-ascii?Q?IpBWlYre4+QekaImqobC/ruo2oqL/05BW0RlznWf7jEGIFawnCUSJOL6p4Vy?=
 =?us-ascii?Q?26AFmNt0FU7uFg/gtxmU9YwZKXM+ChgMK/O7wCiXWlT5bE8L4JSnNoWiqhI+?=
 =?us-ascii?Q?nNNn8QaTEdhNHsT4VyTcq/9gzNPbMVkBhgiAgYLxXqbZLD+Ib0smoHnoxEgy?=
 =?us-ascii?Q?gEcc+PEQnJxJ2ZRdzXzKW7RZWjjYdoN/gweBswQi12BFflN5qZWXDlMTvaxA?=
 =?us-ascii?Q?qXJB/l+O8A+khcV/vB4IX7Qhe4XU2dGx19M4lQngwhQ5cCjafpLXAmF5x0EV?=
 =?us-ascii?Q?gLW1xWtMgJIqnVgMsPE5NsZ+CpYPXUtyTpIYVTysbXH3yWc8FzMcTDLGP8eI?=
 =?us-ascii?Q?5OUFmWtc84YiH6SQBlnknsngz5c9S7DU11Alsq/CaQrOpIVL20KTWzEXH3O2?=
 =?us-ascii?Q?fRj8oC+w5FbhTuoOOHp3G2DwCkZFq/F4h3IdYNRo2edNPgmSfEsVeG83IROg?=
 =?us-ascii?Q?6QdBaEbQZg0sBkMqrwcK4baOUE+nsWoA6ThL3Ej5NvDAgbrYRG8IiZQ3Zs3a?=
 =?us-ascii?Q?TBwqDF2Uy974h1XXCbsnO0cfqeMDkVminwDrCk6+QwYSZepzi2f3m6Xy2JRG?=
 =?us-ascii?Q?6PzwzBA9JJPfrdaUn3JlQOs4YdGPYV3laUqCNqt75rrKnYYE+Q8K4e9gSUZy?=
 =?us-ascii?Q?FOh00HHSxbF8D2+JTBrXG0hppGrdXMqTgt30F+KpEjfHuw5PWHwBcgyBmZw+?=
 =?us-ascii?Q?qsJnWs5mZjIlLoxQB33SskPVOVLyn/2B3k9ItZx4pqyck/9qJ9HzvBe+IK4/?=
 =?us-ascii?Q?GcctiTzhSRxsUGuMWFvj9sC4Pl13qiOxoLboSA+CEcRTFr3/1O+gh0V2RqjS?=
 =?us-ascii?Q?e2GVXjo+1BBX9XkgcK4R2h/Dd36HEwba24EEaNt+Ri3GZD/tpTT+YRW+OFa+?=
 =?us-ascii?Q?xbk+AAYg0+zGdcytVzasz9Vvo7tWe8w88a3jz9Wt6eOPHjSE1KajxCO1+Utp?=
 =?us-ascii?Q?YPD0+ns3NMH5SV17J495fytgYA2jugZxVq8Qr3T87m/n6Yj7y+X5tLyMVEjo?=
 =?us-ascii?Q?ivvu+QiKiT3rMPgtgX9NA5Hy3+FBMROKC4xMZAbYwWhADKVnU+H88+Kazo7x?=
 =?us-ascii?Q?MscuyDJhlt+EzaUjQoGEA/mgtQzsY8oHzVuHPTKFpO0RvqwWk+OVHRFM5vfg?=
 =?us-ascii?Q?whhlLxXNaZaDeFbylA0X/8Je6ccbpu4L0mo8obSOMRWPBGFL2IZo/Sr3MzE/?=
 =?us-ascii?Q?J8B6pOQ2/855HA5k0jUWO/s5oFTP+E3zBUUeO6ey1P+kN6nDzBpquoRv7Tgl?=
 =?us-ascii?Q?TheAiFfZfgy2wO2+NEyjK4Sl+TY85c6HJXhewgI2u3qsZPIylBzNiu/iHzH0?=
 =?us-ascii?Q?SDvB7F4bBT2Offf0SpkRveHprbfx7YjxlfwPQ+OzqxjrtpDHz5GSkC+y+5yV?=
 =?us-ascii?Q?CoNeuzpFG7yOafxuOFC8Lh/qjRMCezXtZ55N4UF8?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: Cheh9luTJoFS269p9cOnKTzszLTDXhrNiO17ZAk186d4Pb0LU3Gzo90OlD1hqE75p1VRzzxMjmr54zyAogkIcYMbV+rHdzPyVe44r72kA65FJxPckPRj4pQefcAxJmQHnaoIG6+SfaAKEFvwOos4SXs/oSmqpSuNLIkZrGxktP2l3GjZbc5l9bgfX1TWtssZ2UPUDXrYsOfa7nh+k8PkH3oogbL6Ld3CrUV2gRg1Q9UjFWymEgbl89OTqpauWaYN6MFwWrgUIxXjJxVaCd6RGvVoXB0aMxsYPQ4kj4OZVbmZuSvjZeRfrHQpm7nXk7KEM+8l3P0qo8WMXeqbJo5t1gBJmiPpQVACF5ibGAI+XfQ7aj+oOs6hYFKp6bNLOXA/SXGbgHGr31JDxuL/ubGpiw2BpoEG71z97vN3Tl61e55BVa1Tr+PHqwCFj1lFH4N5EVFLfnVoVjddGZVzdJcLZrVfnujyoiXZgyDnzgHKXQURvQcM8DrP85DuzQ+V70GlrLb9p37wm9PZYUQc/0T6Y0SkDcvphLcqlihL+o6CMzqFj6gqKSiqSVNug1NbJJrAe2KENiuTHNHguJd90i1R0viPxQ/MpBWXHRxWtlJgS+A=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: af9dae23-19e5-4a37-0aac-08dd1dec1d24
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2024 16:10:09.5872 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NZGR0u3WChjoP6EmY4h03oUL1n86tldzHT8iUmsX0rBnEfvFe5lGzbk5hfTH1ILe5xvY/azuaz69tBiiKmBiZw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR10MB6278
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2024-12-16_07,2024-12-16_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 phishscore=0
 malwarescore=0 bulkscore=0 spamscore=0 mlxlogscore=999 suspectscore=0
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2411120000 definitions=main-2412160134
X-Proofpoint-GUID: NgBb1Ar741nft2yq0qBZgy3BQ5QSRzax
X-Proofpoint-ORIG-GUID: NgBb1Ar741nft2yq0qBZgy3BQ5QSRzax
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -38
X-Spam_score: -3.9
X-Spam_bar: ---
X-Spam_report: (-3.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-1.13,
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
 Mate Kukri <mate.kukri@canonical.com>, Vladimir Serbinenko <phcoder@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gTW9uLCBEZWMgMTYsIDIwMjQgYXQgMTI6MjY6NThQTSArMDgwMCwgUnVpaGFuIExpIHdyb3Rl
Ogo+IEN1cnJlbnRseSwgRUZJIHNlcnZpY2VzIGNhbiBiZSB1c2VkIGFmdGVyIHRoZXkgYXJlIGV4
aXRlZCBiZWNhdXNlIHdlCj4gYWxsb2NhdGUgbWVtb3J5IGFmdGVyIGV4aXRpbmcgRUZJIHNlcnZp
Y2VzLgo+Cj4gQW4gZXhhbXBsZSBjYWxsIHN0YWNrIGlzOgo+Cj4gICBncnViX211bHRpYm9vdF9i
b290Cj4gICAgIGdydWJfbXVsdGlib290Ml9tYWtlX21iaQo+ICAgICAgIGdydWJfZWZpX2Zpbmlz
aF9ib290X3NlcnZpY2VzCj4gICAgICAgICBiLT5leGl0X2Jvb3Rfc2VydmljZXMKPiAgICAgbm9y
bWFsX2Jvb3QKPiAgICAgICBncnViX3JlbG9jYXRvcjMyX2Jvb3QKPiAgICAgICAgIGdydWJfcmVs
b2NhdG9yX2FsbG9jX2NodW5rX2FsaWduX3NhZmUKPiAgICAgICAgICAgZ3J1Yl9yZWxvY2F0b3Jf
YWxsb2NfY2h1bmtfYWxpZ24KPiAgICAgICAgICAgICBncnViX21hbGxvYwo+ICAgICAgICAgICAg
ICAgZ3J1Yl9tZW1hbGlnbgo+ICAgICAgICAgICAgICAgICBncnViX21tX2FkZF9yZWdpb25fZm4K
PiAgICAgICAgICAgICAgICAgWz0gZ3J1Yl9lZmlfbW1fYWRkX3JlZ2lvbnNdCj4gICAgICAgICAg
ICAgICAgICAgZ3J1Yl9lZmlfYWxsb2NhdGVfYW55X3BhZ2VzCj4gICAgICAgICAgICAgICAgICAg
ICBncnViX2VmaV9hbGxvY2F0ZV9wYWdlc19yZWFsCj4gICAgICAgICAgICAgICAgICAgICAgIGIt
PmFsbG9jYXRlX3BhZ2VzCj4KPiBUaGlzIGNhbiBsZWFkIHRvIGNvbmZ1c2luZyBlcnJvcnMuIEFm
dGVyIGV4aXRpbmcgRUZJIHNlcnZpY2VzLAo+IGItPmFsbG9jYXRlX3BhZ2VzIG1heSBwb2ludCB0
byB0aGUgTlVMTCBhZGRyZXNzLCByZXN1bHRpbmcgaW4gc29tZXRoaW5nCj4gbGlrZToKPgo+ICEh
ISEgWDY0IEV4Y2VwdGlvbiBUeXBlIC0gMDEoI0RCIC0gRGVidWcpICBDUFUgQXBpYyBJRCAtIDAw
MDAwMDAwICEhISEKPiBSSVAgIC0gMDAwMDAwMDAwMDAwMjAxRiwgQ1MgIC0gMDAwMDAwMDAwMDAw
MDAzOCwgUkZMQUdTIC0gMDAwMDAwMDAwMDIwMDAwMgo+IFJBWCAgLSAwMDAwMDAwMDdGOUVFMDEw
LCBSQ1ggLSAwMDAwMDAwMDAwMDAwMDAxLCBSRFggLSAwMDAwMDAwMDAwMDAwMDAyCj4gUkJYICAt
IDAwMDAwMDAwMDAwMDAwMDYsIFJTUCAtIDAwMDAwMDAwMDAxQ0ZCRUMsIFJCUCAtIDAwMDAwMDAw
MDAwMDAwMDAKPiBSU0kgIC0gMDAwMDAwMDAwMDAwMDAwMCwgUkRJIC0gMDAwMDAwMDBGRkZGRkZG
Rgo+IFI4ICAgLSAwMDAwMDAwMDAwMDAwMDA2LCBSOSAgLSAwMDAwMDAwMDdGRURGRkI4LCBSMTAg
LSAwMDAwMDAwMDAwMDAwMDAwCj4gUjExICAtIDAwMDAwMDAwMDAwMDA0NzUsIFIxMiAtIDAwMDAw
MDAwMDAwMDAwMDEsIFIxMyAtIDAwMDAwMDAwMDAwMDAwMDIKPiBSMTQgIC0gMDAwMDAwMDBGRkZG
RkZGRiwgUjE1IC0gMDAwMDAwMDA3RTQzMkMwOAo+IERTICAgLSAwMDAwMDAwMDAwMDAwMDMwLCBF
UyAgLSAwMDAwMDAwMDAwMDAwMDMwLCBGUyAgLSAwMDAwMDAwMDAwMDAwMDMwCj4gR1MgICAtIDAw
MDAwMDAwMDAwMDAwMzAsIFNTICAtIDAwMDAwMDAwMDAwMDAwMzAKPiBDUjAgIC0gMDAwMDAwMDA4
MDAxMDAzMywgQ1IyIC0gMDAwMDAwMDAwMDAwMDAwMCwgQ1IzIC0gMDAwMDAwMDA3RkMwMTAwMAo+
IENSNCAgLSAwMDAwMDAwMDAwMDAwNjY4LCBDUjggLSAwMDAwMDAwMDAwMDAwMDAwCj4gRFIwICAt
IDAwMDAwMDAwMDAwMDAwMDAsIERSMSAtIDAwMDAwMDAwMDAwMDAwMDAsIERSMiAtIDAwMDAwMDAw
MDAwMDAwMDAKPiBEUjMgIC0gMDAwMDAwMDAwMDAwMDAwMCwgRFI2IC0gMDAwMDAwMDBGRkZGMEZG
MCwgRFI3IC0gMDAwMDAwMDAwMDAwMDQwMAo+IEdEVFIgLSAwMDAwMDAwMDdGOURFMDAwIDAwMDAw
MDAwMDAwMDAwNDcsIExEVFIgLSAwMDAwMDAwMDAwMDAwMDAwCj4gSURUUiAtIDAwMDAwMDAwN0Y0
NzAwMTggMDAwMDAwMDAwMDAwMEZGRiwgICBUUiAtIDAwMDAwMDAwMDAwMDAwMDAKPiBGWFNBVkVf
U1RBVEUgLSAwMDAwMDAwMDAwMUNGODQwCj4KPiBJZGVhbGx5LCB3ZSB3b3VsZCBsaWtlIHRvIGF2
b2lkIGFsbCBtZW1vcnkgYWxsb2NhdGlvbnMgYWZ0ZXIgZXhpdGluZyBFRkkKPiBzZXJ2aWNlcyBh
bHRvZ2V0aGVyLCBidXQgdGhhdCByZXF1aXJlcyBzaWduaWZpY2FudCBjb2RlIGNoYW5nZXMuIFRo
aXMKPiBwYXRjaCBzdWdnZXN0cyBhIHNpbXBsZSB3b3JrYXJvdW5kIHRoYXQgcmVzZXRzIGdydWJf
bW1fYWRkX3JlZ2lvbl9mbgo+IGFmdGVyIGV4aXRpbmcgRUZJIHNlcnZpY2VzLCBzbzoKPgo+ICAt
IE1lbW9yeSBhbGxvY2F0aW9ucyBhZnRlciBleGl0aW5nIEVGSSBzZXJ2aWNlcyBoYXZlIGEgYmV0
dGVyIGNoYW5jZSBvZgo+ICAgIHN1Y2Nlc3MgYmVjYXVzZSBncnViX21lbWFsaWduIHdpbGwgdHJ5
IHRvIHJlY2xhaW0gdGhlIGRpc2sgY2FjaGUgaWYKPiAgICBpdCBzZWVzIGEgTlVMTCBncnViX21t
X2FkZF9yZWdpb25fZm4uCj4KPiAgLSBBdCB3b3JzdCwgaXQgd2lsbCBmYWlsIHRvIGFsbG9jYXRl
IG1lbW9yeSBhZnRlciBleGl0aW5nIEVGSSBzZXJ2aWNlcywKPiAgICBidXQgaXQgd2lsbCBleHBs
aWNpdGx5IHRlbGwgdXNlcnMgdGhhdCBpdCdzIG91dCBvZiBtZW1vcnksIHdoaWNoIGlzCj4gICAg
c3RpbGwgbXVjaCBiZXR0ZXIgdGhhbiB0aGUgY3VycmVudCBzaXR1YXRpb24gd2hlcmUgaXQgZmFp
bHMgaW4gYQo+ICAgIGZhaXJseSByYW5kb20gd2F5IGFuZCB0cmlnZ2VycyBhIENQVSBleGNlcHRp
b24uCj4KPiBTaWduZWQtb2ZmLWJ5OiBSdWloYW4gTGkgPGxyaDIwMDBAcGt1LmVkdS5jbj4KClJl
dmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgoKSG93ZXZl
ciwgc2hvdWxkIG5vdCB3ZSBnbyBmdXJ0aGVyIGFuZCBleHRlbmQgdGhlIGhlYXAgd2l0aCBhZGRp
dGlvbmFsCm1lbW9yeSBiZWZvcmUgRUJTPyAxIE1pQj8KCkRhbmllbAoKX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QK
R3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2dydWItZGV2ZWwK
