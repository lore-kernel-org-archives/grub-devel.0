Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6D1EEC27C79
	for <grub-devel@archiver.kernel.org>; Wed, 19 Jun 2024 13:44:36 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sJvbZ-0005vy-Bh; Wed, 19 Jun 2024 09:44:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1sJvbY-0005vq-BZ
 for grub-devel@gnu.org; Wed, 19 Jun 2024 09:44:04 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1sJvbW-0001BJ-0V
 for grub-devel@gnu.org; Wed, 19 Jun 2024 09:44:04 -0400
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 45JDGx6n031146;
 Wed, 19 Jun 2024 13:43:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 date:from:to:cc:subject:message-id:references:content-type
 :in-reply-to:mime-version; s=corp-2023-11-20; bh=AcMT3REbMG/Hyu7
 1rymxI698zlXw11d6Q1EQixe8Ii8=; b=S42z4sy38Wrod/CQxoxYHimmRzis5Bn
 b99CgmOUn5oLAMCtN0r7REl4eTZQXhqCvS2+B1v7S+2j6ONPpgClRKHiTf76HdW+
 k5wtiSaBEitY1Enl8PwDX9lpSpFd6FOxmv8DtrMOVvcYjKjlg+XsH4Y0+VV9Uon8
 2MdhYMW0zh1eCyy1e+/Q1G0/2iUy1YFBSV+yTT5l1Q8jwiBbjrlDUjRL9MYbHvlX
 QWzZt0K9+RBISykB92yMIjVaGybMiayEP+ciB2wx/Y/n2VkA0SHT/jzO4XrOosNR
 5lsnyuoEgmQvIe2ndh1t8CyhoTmkvJDda5ZBP/mZ6eRp+n6yuRVEkCg==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3yuj9gh9vr-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 19 Jun 2024 13:43:58 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 45JBrtP9034667; Wed, 19 Jun 2024 13:43:57 GMT
Received: from nam11-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam11lp2176.outbound.protection.outlook.com [104.47.58.176])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3ys1dfvd6h-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 19 Jun 2024 13:43:57 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=hfoVRf3g+GfHok5Mx9ktGmWDrXCjshMjCrhOasppJfsh47gTb7ml6+6TzMN7xIDoU8fceiLSb5yuILs5TTi+o/kZ1WMe+WXuzAOENjduBXm6+og+begmhggWMKjMBNZ0ItlKUOYkRpS+md0yv5HZEJbgQdgOAVgCR6jp3wNsUaZoORRCkR/8OwCbU1Lcg76HEfQK+1lrHcbLhLQ/ZwCMBP8Im3CM7I+DfWO0xaLVcDxB7IwfEAiUfX8TyRj98TIK+5Bn3OVJxhzdwmsZEYxf6oJP47sqE4fHKAmU22e+yNI4+ssDsqAAd5w5QJIMJsEp56KE1brr7UYSHlz0I+3aRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AcMT3REbMG/Hyu71rymxI698zlXw11d6Q1EQixe8Ii8=;
 b=GJHLXeqFUbFjKhGkGzLMkZho2GK87+gRyhsLmCUXOk+wwiIhU/BPjzmXMGmAbQ32c9htFW8R7CYtFohF92WUmZE4GEfikFnNpT4Vlo1uv82lVUPmk/kXXhEpHJoSbdj+YKCgo03ZFXFjFISihS9BxANChYHvPao4LaNF5UpEPzlXKXXKc6DI7bghVptM80nvq01g73JyPVdQgnL8GPhE8zPLQoOBsj9LguVReheJD0QCKuvWKfnkXWgdQNbBIG/M4hwyvjHj4zBfVNyRVouDiA7vVgQ534DbDHl1EbcF5H5PZGLrG3kpBtYCv5/k8Bo/RqzySE5ntOMP5xHkn07Yyg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AcMT3REbMG/Hyu71rymxI698zlXw11d6Q1EQixe8Ii8=;
 b=AxPcSqUr0FE53irpctjEmkyIl70tGSlavpyJV1RdWOFbix0HrZNXs/18X+wZpIyZ6q7ldneKaq29dnelqcdSAQNhwVGP6Es8aTPOfxbcvNMS+Hant/BvVALllSeDl5j1TeEytM6ZaIgCkm59vISr9IPpd3YvC/+2rNdU0RuixaE=
Received: from LV8PR10MB7920.namprd10.prod.outlook.com (2603:10b6:408:1fd::10)
 by SJ0PR10MB4703.namprd10.prod.outlook.com (2603:10b6:a03:2d3::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.7698.19; Wed, 19 Jun
 2024 13:43:51 +0000
Received: from LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::c7d2:7ee3:c9c8:296e]) by LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::c7d2:7ee3:c9c8:296e%4]) with mapi id 15.20.7677.030; Wed, 19 Jun 2024
 13:43:51 +0000
Date: Wed, 19 Jun 2024 15:43:44 +0200
To: Gary Lin <glin@suse.com>
Subject: Re: [PATCH v17 10/20] tpm2: Add TPM Software Stack (TSS)
Message-ID: <ZnLgkH6+nHx2S0bN@tomti.i.net-space.pl>
References: <20240614064553.21614-1-glin@suse.com>
 <20240614064553.21614-11-glin@suse.com>
 <ZnGqmSIJaresl2Hg@tomti.i.net-space.pl>
 <20240619064308.uyb6svgr2ach57xb@GaryLaptop>
Content-Disposition: inline
In-Reply-To: <20240619064308.uyb6svgr2ach57xb@GaryLaptop>
X-ClientProxiedBy: WA2P291CA0034.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1f::7) To LV8PR10MB7920.namprd10.prod.outlook.com
 (2603:10b6:408:1fd::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR10MB7920:EE_|SJ0PR10MB4703:EE_
X-MS-Office365-Filtering-Correlation-Id: 315a248f-34fb-417b-d810-08dc9065da66
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230037|376011|7416011|1800799021|366013;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?36DJDAbPLQMG/2QfBV3jOVF9tT/NVTGQHves2bb4i7WvDfrPVhAwuD3EIHwz?=
 =?us-ascii?Q?PXMg9udFeVkDL3PtBTfyrtp3AphPp64rU0Z3yI4+HdtPXlo2cpq7YNEDtUcT?=
 =?us-ascii?Q?jy4wJ0SAKJNl1zOyRLkrBaCYAiaRqXJq334nBPNRlxG5DOelwdp8tnYisgBu?=
 =?us-ascii?Q?KukwvRcC59XM+9ZviyRruukBmEh3+Nmofi/DnrDQolYvrT4XaLlFQyUyiXGR?=
 =?us-ascii?Q?alBIbRTeHoDiWMK3L5Wp5KNAqQFa73McTQsSunE20CZPjjb71seD7Bed1GOB?=
 =?us-ascii?Q?aym3qQJPiCadkr8xZRHHPgTO/e6voJtOTsc+2rQpKbeVqDqJQXyuicyK4+GP?=
 =?us-ascii?Q?a2i+UzaLr/GuMiMRup1Ltzp1e5HlQx/UdfaCRofT9s4Ug0Rk7Z5UzSBoL7nT?=
 =?us-ascii?Q?BZo4unqdoIplUDytVKEXyaBxyf8CugVgN6XqGSVSU8T7XdQCEhg6pnjLlJdZ?=
 =?us-ascii?Q?smUM2sDmYFpCoc+dmwc2D5Y4Ip07l45Xg7wuCJKS7QoFdR2KPpPknNVXNfwT?=
 =?us-ascii?Q?IoLD7APWyFpgOdPDeZRBvM/vlwQpan5274uqCmzJGrisOoA3JjCZF76u7zDv?=
 =?us-ascii?Q?co1dvFVoCeKeOSXv0qoHEI+PiMJDl/SoiX44t0uSPZUELTy8xsracaNQSF1n?=
 =?us-ascii?Q?9uLjk9mXsQVfBU8W2N185C3nwA1wJYhvkR6uY85YVKvv1lJKbQb2kFM4Xp8D?=
 =?us-ascii?Q?ADdc1PEtIGyu0NnLq4guQLH1KSg5We5ncK1AeXQCgHBO0DPC4FB3Pl8Lscoz?=
 =?us-ascii?Q?fzB+BRF2D0yE2lB3edsmgtOs0ouvSELa+ypGxMYfzqyNp4LeQsR7uIgXFR1u?=
 =?us-ascii?Q?1+OT4ji3Ivt0S4KsU+IcYPqY0e/h7tXdL01RvmV5xTHjWaJaM5+BgWMN5Jhg?=
 =?us-ascii?Q?SXOBXq/9O3CQG90C33YCnxODlsb+3TVrxN1qYxehXMR6NDCYJOOncL1MokaQ?=
 =?us-ascii?Q?7T1QLY/Zb8egGLvETGpcPzxFfUNcp6TAaRpvINs2gDWCLkEMy98xyc+HFsI7?=
 =?us-ascii?Q?WoLM9+wXMi7ZCoj3181J5LdokafUrw2KlF0P+78RmHy4rA9M9rKjqxMbmOlq?=
 =?us-ascii?Q?35RrdLjeo2O8RqFKEcQ9j4bJwj8TXchL9tRs5q3Dj0HIYrpJ6IoePNJPTgBH?=
 =?us-ascii?Q?xSnW+PFAMudoBxppZEfhyrlehudkjRZWgL8Tk4CXzpBJIYjdLoyjYGHrhlSw?=
 =?us-ascii?Q?ZydlJ8sB37uQQVwgeBKyDWIuHoDExovsQDwOUkvjMcgoaxKPfmq8EvM5/ZJo?=
 =?us-ascii?Q?SRUM609qqB84kD8vUkptr6iWp5BOjwEOchsAqquj4s4JoBsIGy8EkCDUiLJl?=
 =?us-ascii?Q?FlOI/xgtsgMTmPHtLW9JC/43?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8PR10MB7920.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230037)(376011)(7416011)(1800799021)(366013); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?nVYa58NnUaLmzYKBFUHt9PCs8IjjQr0cbdUhoK8uwlpLu33qv9uOsbWhZv/d?=
 =?us-ascii?Q?msBXaqJ5LYoaECXpAKnv7s3gPVyKt+qxIQYdyEoVQNegZJgBheThp0nVnXbr?=
 =?us-ascii?Q?1C+2Q6t62LtnR/Fmrem8hSlakfa0EuM1FBgPi/vVeQz82BhUqWX7GxTdltKC?=
 =?us-ascii?Q?ZKClxxJzWpto7pOkyoVuy1hcc32pV8a0xi0GchNYLV2FzenRq4n3mFeFskiY?=
 =?us-ascii?Q?8z/TbcM2e0hYv6qkDziMambA1ZLYSGM+ZZhPz27Z2ghhVMH4XXQsBqBPe/4I?=
 =?us-ascii?Q?THzZoF8rtxQn/YHLyIM7zMvZzY3fgrg7lf03NM4lg2IKuIvEA7L5NmCqG2T3?=
 =?us-ascii?Q?K3dpmy2bB5ImEH38stUrfc/hIhVB2tgLORCkPkEjfo88yP77IJB5t29Diksx?=
 =?us-ascii?Q?ADysGSCKNRYAjSVap1A3hS7YC04yFhBYQMQJKHA3nZMpsGlhafy/TvAU3K00?=
 =?us-ascii?Q?AsZfOsxqIEGokFPO7bZTA0aV0lzaDZSLv2H53U+/I6dabcizo6jhukV1xWUC?=
 =?us-ascii?Q?iTFWZ7GilInnOKf+pKvKF47htatggGPZmpoW7x2SCY1F7WwYGIToV1kYNmkB?=
 =?us-ascii?Q?mFnd4a3kTPkWykpIt4EBGN9PIdbg/IsnHUeY+Qp8POj0lAJuMeZnZ9BjYJoj?=
 =?us-ascii?Q?vQqWq0lLlvZDpBbu4KHhFQTd8ZQQxGMBf3XAIr8zP9rtigJ+V5UvTc46dGVU?=
 =?us-ascii?Q?yR5i1oNJiNiKADwr22xEaZ7wxXfsHb2OKrMBmu8SlajBuXb8uEgJWy+aX4Ey?=
 =?us-ascii?Q?I5GwwPNBEhEz1MA3auZja0zp3FlcBvH2XJ5kg+MIwXSfQKgZn4ktVbs1McEW?=
 =?us-ascii?Q?uyuUU6yk04YnZbFmp8nIVRrvV3F9y3V/wdxAn5+fchfwCcSOuirPVcXHGNcv?=
 =?us-ascii?Q?iUbei7k1G5pkZxIasvsMqjyBPWUFjkHY1MP+PJs1ubWgkTUFIRdGeHvYS7jo?=
 =?us-ascii?Q?jxP7sA/4xcu1yXnKG37rbYRGS1zWIthvpkpt4303DmVzQLX2nB8XkzVGfgRe?=
 =?us-ascii?Q?Gzq9IYAxkt1QzqwLwqw5aM/rnxw2wvmcFIqnTs4C9XbQo8j5ACqa7UhxRR7W?=
 =?us-ascii?Q?IHa7/5mM6F+9lOX89Px2L9t7glfoY1XoDVIwpVp2J6FTkhwTDiHCSY5tuKIL?=
 =?us-ascii?Q?YPMbkjBRgwqWYroAwR2S9y7wO0qXs+WBzfjoz1LDVvKp+qBgQYBFP4NSPStH?=
 =?us-ascii?Q?xPJYHtZ9yxI1JfovlbyqtXUCxiXEQSxStNpM5oJnxwcJLTCGde3dOOpn+N5f?=
 =?us-ascii?Q?mWkQsbV5CsGGnbx4mmXD7+1r9NqQieWSfTSeNrveqvmud5/tWxkXxLEq+0gm?=
 =?us-ascii?Q?WO+rr1ZHvPIcW4LRMfCuE7La3wIIzykwb27ptq1zuoRXi1OfigmrWZ3JSALZ?=
 =?us-ascii?Q?7cN039bjvkaYwtZqb/At2h+2avd2cCZXdK/Ko1pKH53qzmfUiXN3NPuVz0kX?=
 =?us-ascii?Q?xXLmW1TzVbKCgJZAgWS4aa9EdSrRYtBVyC5S3XTNqVjcbqkr4WeGaEsuS1uC?=
 =?us-ascii?Q?OALvF7HQfqIF33TcI4tU2gAxrtJf7rFbebF8Ad6j7+G6imzojqTRgaJJpLI1?=
 =?us-ascii?Q?WOGT5jW/0NqkQO4mj+llZQkqWvLBo3iquYqzhRX9?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: w5wkXp/veMCMjfHp8pE06hPjQOHNNAaugzw33OAduROcrGv6O0v7i4PrfBf34P7UVoZxPFod3WRu1EwrdiM4sEzSZMNDlyGRvBarqwkC7hTK4P9L8duHlT3h7GAce/HO18wVLTyK5PigvQ/bIGSUZhxNEMaNKihRlIApf0RI5Cj0g9nYdzieZ/sO7xajc8pcUPEpXpXWvHCzw1gTAXTDDs4HuBlCeE7HG/nIo0ME5+O8mSu7VRbv7qsQqcs4zGXr9HNByFZagQp4Pl0+e0/8o/b+obCyZqj/cRTURnIOdCchgIjpG9CmpzzvIZr/Qwdi+3snqGEG0L34Gv5rmPRz7c1TOfnmyOhNdcsPYhoZjcfBLJia1nIMryoYfMTYoimBKbHibIdv4mkZpIKeLA1PNQTOyFk1qsbA7KbloRIKY2y0TRoo0I3eWTz9SKRtUMpw0ippnIcrQOQLb4a6mcaD6iUht2snP9k9TE8NjkzMyqszdrXJw6ZyL431OfU3k9V6DbjV7X4FArcajTaUDdGP4x3rUowB4Zadvp8X9BEDzdkd/5d0yC6TUmPbGFAxWVaT9BDwsCu55JyEZfRlMkMyhyOmyygUq6Ln/feR7tPKWVY=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 315a248f-34fb-417b-d810-08dc9065da66
X-MS-Exchange-CrossTenant-AuthSource: LV8PR10MB7920.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 19 Jun 2024 13:43:51.1563 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: IddyOAgmoC22wO9X5fKeGqYlgQxSs5LuZBabVL1oqbWpTI5R9BaGMB7JUqj2CzcjWAnA8FCH/8gUPJZUQaBL8Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR10MB4703
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1039,Hydra:6.0.680,FMLib:17.12.28.16
 definitions=2024-06-19_02,2024-06-19_01,2024-05-17_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 spamscore=0
 mlxlogscore=999 adultscore=0 bulkscore=0 malwarescore=0 mlxscore=0
 phishscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2405010000 definitions=main-2406190103
X-Proofpoint-GUID: Ph3_hDldKbHVF87_X_Xp8lFUv93AsiOK
X-Proofpoint-ORIG-GUID: Ph3_hDldKbHVF87_X_Xp8lFUv93AsiOK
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

T24gV2VkLCBKdW4gMTksIDIwMjQgYXQgMDI6NDM6MDhQTSArMDgwMCwgR2FyeSBMaW4gd3JvdGU6
Cj4gT24gVHVlLCBKdW4gMTgsIDIwMjQgYXQgMDU6NDE6MTNQTSArMDIwMCwgRGFuaWVsIEtpcGVy
IHdyb3RlOgo+ID4gT24gRnJpLCBKdW4gMTQsIDIwMjQgYXQgMDI6NDU6NDNQTSArMDgwMCwgR2Fy
eSBMaW4gd3JvdGU6Cj4gPiA+IEZyb206IEhlcm5hbiBHYXR0YSA8aGVnYXR0YUBsaW51eC5taWNy
b3NvZnQuY29tPgo+ID4gPgo+ID4gPiBBIFRydXN0ZWQgUGxhdGZvcm0gTW9kdWxlIChUUE0pIFNv
ZnR3YXJlIFN0YWNrIChUU1MpIHByb3ZpZGVzIGxvZ2ljIHRvCj4gPiA+IGNvbXBvc2UgYW5kIHN1
Ym1pdCBUUE0gY29tbWFuZHMgYW5kIHBhcnNlIHJlcG9uc2VzLgo+ID4gPgo+ID4gPiBBIGxpbWl0
ZWQgbnVtYmVyIG9mIFRQTSBjb21tYW5kcyBtYXkgYmUgYWNjZXNzZWQgdmlhIHRoZSBFRkkgVENH
Mgo+ID4gPiBwcm90b2NvbC4gVGhpcyBwcm90b2NvbCBleHBvc2VzIGZ1bmN0aW9uYWxpdHkgdGhh
dCBpcyBwcmltYXJpbHkgZ2VhcmVkCj4gPiA+IHRvd2FyZCBUUE0gdXNhZ2Ugd2l0aGluIHRoZSBj
b250ZXh0IG9mIFNlY3VyZSBCb290LiBGb3IgYWxsIG90aGVyIFRQTQo+ID4gPiBjb21tYW5kcywg
aG93ZXZlciwgc3VjaCBhcyBzZWFsaW5nIGFuZCB1bnNlYWxpbmcsIHRoaXMgcHJvdG9jb2wgZG9l
cyBub3QKPiA+ID4gcHJvdmlkZSBhbnkgaGVscCwgd2l0aCB0aGUgZXhjZXB0aW9uIG9mIHBhc3N0
aHJvdWdoIGNvbW1hbmQgc3VibWlzc2lvbi4KPiA+ID4KPiA+ID4gVGhlIFN1Ym1pdENvbW1hbmQg
bWV0aG9kIGFsbG93cyBhIGNhbGxlciB0byBzZW5kIHJhdyBjb21tYW5kcyB0byB0aGUKPiA+ID4g
c3lzdGVtJ3MgVFBNIGFuZCB0byByZWNlaXZlIHRoZSBjb3JyZXNwb25kaW5nIHJlc3BvbnNlLiBU
aGVzZQo+ID4gPiBjb21tYW5kL3Jlc3BvbnNlIHBhaXJzIGFyZSBmb3JtYXR0ZWQgdXNpbmcgdGhl
IFRQTSB3aXJlIHByb3RvY29sLiBUbwo+ID4gPiBjb25zdHJ1Y3QgY29tbWFuZHMgaW4gdGhpcyB3
YXksIGFuZCB0byBwYXJzZSB0aGUgVFBNJ3MgcmVzcG9uc2UsIGl0IGlzCj4gPiA+IG5lY2Vzc2Fy
eSB0bywgZmlyc3QsIHBvc3Nlc3Mga25vd2xlZGdlIG9mIHRoZSB2YXJpb3VzIFRQTSBzdHJ1Y3R1
cmVzLCBhbmQsCj4gPiA+IHNlY29uZCwgb2YgdGhlIFRQTSB3aXJlIHByb3RvY29sIGl0c2VsZi4K
PiA+ID4KPiA+ID4gQXMgc3VjaCwgdGhpcyBwYXRjaCBpbmNsdWRlcyBhIHNldCBvZiBoZWFkZXIg
ZmlsZXMgdGhhdCBkZWZpbmUgdGhlCj4gPiA+IG5lY2Vzc2FyeSBUUE0gc3RydWN0dXJlcyBhbmQg
VFNTIGZ1bmN0aW9ucywgaW1wbGVtZW50YXRpb25zIG9mIHZhcmlvdXMKPiA+ID4gVFBNMl8qIGZ1
bmN0aW9ucyAoaW52ZW50b3JpZWQgYmVsb3cpLCBhbmQgbG9naWMgdG8gd3JpdGUgYW5kIHJlYWQg
Y29tbWFuZAo+ID4gPiBhbmQgcmVzcG9uc2UgYnVmZmVycywgcmVzcGVjdGl2ZWx5LCB1c2luZyB0
aGUgVFBNIHdpcmUgcHJvdG9jb2wuCj4gPiA+Cj4gPiA+IEZ1bmN0aW9uczogVFBNMl9DcmVhdGUs
IFRQTTJfQ3JlYXRlUHJpbWFyeSwgVFBNMl9FdmljdENvbnRyb2wsCj4gPiA+IFRQTTJfRmx1c2hD
b250ZXh0LCBUUE0yX0xvYWQsIFRQTTJfUENSX1JlYWQsIFRQTTJfUG9saWN5R2V0RGlnZXN0LAo+
ID4gPiBUUE0yX1BvbGljeVBDUiwgVFBNMl9SZWFkUHVibGljLCBUUE0yX1N0YXJ0QXV0aFNlc3Np
b24sIFRQTTJfVW5zZWFsLAo+ID4gPiBUUE0yX0xvYWRFeHRlcm5hbCwgVFBNMl9IYXNoLCBUUE0y
X1ZlcmlmeVNpZ25hdHVyZSwKPiA+ID4gVFBNMl9Qb2xpY3lBdXRob3JpemUsIFRQTTJfVGVzdFBh
cm1zCj4gPiA+Cj4gPiA+IFNpZ25lZC1vZmYtYnk6IEhlcm5hbiBHYXR0YSA8aGVnYXR0YUBsaW51
eC5taWNyb3NvZnQuY29tPgo+ID4gPiBTaWduZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNl
LmNvbT4KPiA+ID4gUmV2aWV3ZWQtYnk6IFN0ZWZhbiBCZXJnZXIgPHN0ZWZhbmJAbGludXguaWJt
LmNvbT4KPiA+ID4gLS0tCj4gPiA+ICBncnViLWNvcmUvdHBtMi9idWZmZXIuYyAgICAgICAgICAg
ICAgICB8ICAxNDUgKysrCj4gPiA+ICBncnViLWNvcmUvdHBtMi9tdS5jICAgICAgICAgICAgICAg
ICAgICB8IDExNjggKysrKysrKysrKysrKysrKysrKysrKysrCj4gPiA+ICBncnViLWNvcmUvdHBt
Mi90Y2cyLmMgICAgICAgICAgICAgICAgICB8ICAxNDMgKysrCj4gPiA+ICBncnViLWNvcmUvdHBt
Mi90cG0yLmMgICAgICAgICAgICAgICAgICB8IDEwNDggKysrKysrKysrKysrKysrKysrKysrCj4g
PiA+ICBpbmNsdWRlL2dydWIvdHBtMi9idWZmZXIuaCAgICAgICAgICAgICB8ICAgNjUgKysKPiA+
ID4gIGluY2x1ZGUvZ3J1Yi90cG0yL2ludGVybmFsL2Z1bmN0aW9ucy5oIHwgIDE1NiArKysrCj4g
PiA+ICBpbmNsdWRlL2dydWIvdHBtMi9pbnRlcm5hbC9zdHJ1Y3RzLmggICB8ICA3NjggKysrKysr
KysrKysrKysrKwo+ID4gPiAgaW5jbHVkZS9ncnViL3RwbTIvaW50ZXJuYWwvdHlwZXMuaCAgICAg
fCAgNDAzICsrKysrKysrCj4gPiA+ICBpbmNsdWRlL2dydWIvdHBtMi9tdS5oICAgICAgICAgICAg
ICAgICB8ICAzOTYgKysrKysrKysKPiA+ID4gIGluY2x1ZGUvZ3J1Yi90cG0yL3RjZzIuaCAgICAg
ICAgICAgICAgIHwgICAzNCArCj4gPiA+ICBpbmNsdWRlL2dydWIvdHBtMi90cG0yLmggICAgICAg
ICAgICAgICB8ICAgMzQgKwo+ID4gPiAgMTEgZmlsZXMgY2hhbmdlZCwgNDM2MCBpbnNlcnRpb25z
KCspCj4gPiA+ICBjcmVhdGUgbW9kZSAxMDA2NDQgZ3J1Yi1jb3JlL3RwbTIvYnVmZmVyLmMKPiA+
ID4gIGNyZWF0ZSBtb2RlIDEwMDY0NCBncnViLWNvcmUvdHBtMi9tdS5jCj4gPiA+ICBjcmVhdGUg
bW9kZSAxMDA2NDQgZ3J1Yi1jb3JlL3RwbTIvdGNnMi5jCj4gPiA+ICBjcmVhdGUgbW9kZSAxMDA2
NDQgZ3J1Yi1jb3JlL3RwbTIvdHBtMi5jCj4gPiA+ICBjcmVhdGUgbW9kZSAxMDA2NDQgaW5jbHVk
ZS9ncnViL3RwbTIvYnVmZmVyLmgKPiA+ID4gIGNyZWF0ZSBtb2RlIDEwMDY0NCBpbmNsdWRlL2dy
dWIvdHBtMi9pbnRlcm5hbC9mdW5jdGlvbnMuaAo+ID4gPiAgY3JlYXRlIG1vZGUgMTAwNjQ0IGlu
Y2x1ZGUvZ3J1Yi90cG0yL2ludGVybmFsL3N0cnVjdHMuaAo+ID4gPiAgY3JlYXRlIG1vZGUgMTAw
NjQ0IGluY2x1ZGUvZ3J1Yi90cG0yL2ludGVybmFsL3R5cGVzLmgKPiA+ID4gIGNyZWF0ZSBtb2Rl
IDEwMDY0NCBpbmNsdWRlL2dydWIvdHBtMi9tdS5oCj4gPiA+ICBjcmVhdGUgbW9kZSAxMDA2NDQg
aW5jbHVkZS9ncnViL3RwbTIvdGNnMi5oCj4gPiA+ICBjcmVhdGUgbW9kZSAxMDA2NDQgaW5jbHVk
ZS9ncnViL3RwbTIvdHBtMi5oCj4gPgo+ID4gQW5kIEkgdGhpbmsgdGhpcyBwYXRjaCBjYW4gYmUg
YnJva2VuIHVwIHRvIHNtYWxsZXIgcGFydHMuLi4KPiA+Cj4gVGhlbiBJJ2xsIHRyeSB0byBzcGxp
dCB0aGUgcGF0Y2ggdG8gMyBwYXRjaGVzOiBidWZmZXIsIG11L3N0cnVjdHMsIGFuZAo+IFRQTTIg
Y29tbWFuZHMuCgpNYWtlcyBzZW5zZSBmb3IgbWUuLi4KCkRhbmllbAoKX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QK
R3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2dydWItZGV2ZWwK
