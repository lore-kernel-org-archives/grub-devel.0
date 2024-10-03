Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3B3FFCF34A9
	for <grub-devel@archiver.kernel.org>; Thu,  3 Oct 2024 14:57:03 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1swNFm-0007UB-Mh; Thu, 03 Oct 2024 10:56:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1swNFl-0007To-3U
 for grub-devel@gnu.org; Thu, 03 Oct 2024 10:56:29 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1swNFj-00042p-6x
 for grub-devel@gnu.org; Thu, 03 Oct 2024 10:56:28 -0400
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 493EfXJQ005660;
 Thu, 3 Oct 2024 14:56:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 date:from:to:cc:subject:message-id:references:content-type
 :in-reply-to:mime-version; s=corp-2023-11-20; bh=Ld3fjsIIk4x7rPi
 uqxCwYNCOGVDs3CpvqJHfUW86WuA=; b=KsuksUZpIHL4/dLa39qxWJHYrrcSrFi
 IuQCmer9AgTChsrjeRa21PsM+PtgoMghRaCdFgf9xW2arqfEDESnfHim8NLi+ban
 SouuDaeFjwpr8U9NWF2+0HKFu2zBlCPNmzg4xB4Dvfuqsv0F/EmFPPEvTGgAEgzJ
 Jyes56fq8HEsR9Tsk9yd6ZUCWo7W+B9aPuUwAlk1JVjEtdUng+4iltAbe80sBBBr
 cBuYmyt30m7YnP/jx5XZomCVmBfvmf6fhbCqU+3EzmvSLDiGu/jTxdvnSJ6US3S3
 hbSkQLTO/tiJHnOWmu0upKG4KYEzKdlXpHu+wiYtVqDoAoJQRA3sJmw==
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 41x9ucvmmk-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 03 Oct 2024 14:56:17 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 493Dti0Y012511; Thu, 3 Oct 2024 14:56:16 GMT
Received: from nam11-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam11lp2174.outbound.protection.outlook.com [104.47.58.174])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 41x88a3rpx-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 03 Oct 2024 14:56:16 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oRCbVIjI1G2t1xhOg7AToVkTzgMPhpMKVef5ZtHuQabe/OXaXxMQj0zhW7lqnBb19H8mfDTWaayjkzIHFTAZnuR+yqdiRx2ZZYzlwowtIl/aSb/jYP9kupBhCVoD8/GlpNkE0D6KppPt4eKnkdJl21HdD8SwJ85cF9aPUO7bf43lsGpZmg24uWzs9kuxP8lAHRd/A3LxRhkfM+OQqsWNuuPgOV+jEOFoBYhGCPqtzz1xJXIJn/HjHo/6XFNnTu2Xhn/sb9uumpqUfOftueZUSCMN8bq9B8uMEXny9E1of95/EFTNRTXKW5C8oJhKRNKmDdFriNkDZpGHHCkf1bhCdQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ld3fjsIIk4x7rPiuqxCwYNCOGVDs3CpvqJHfUW86WuA=;
 b=CMLtkVt+idnzpJ/j5yvSMaPoZAQ4yFgdil2mEAzSj1rfyYYtRq3IHQBGXUNCdmHLhBqp7/NR2zcvPlAA/YwgU9UHv792H1vtS/CpOGovXJA9adIiBW+2wimi8EdNrkZnCxRRA1TlB6KV0hJIc3i8NgWUx7fn6TJ2Jg8pA1CoLsou0tkO+Nnguy++uPskbYT7bglTdRSJ0ZIAW7Dab404+5xf2qBCK9sAKYE55mEMsRI3XSguFQo9Mk+iReZMzEMYQa1RBNHTyJhc27MMRwmJcewbEkkfQTeo5QManCpD1WQQK0mvjhQ3c0RuMnM+75vuLOFquvKxPw78qlSFv/H93w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ld3fjsIIk4x7rPiuqxCwYNCOGVDs3CpvqJHfUW86WuA=;
 b=PwCJ7HfTdI6C6yYAHVOs5lcKacbH2gJ17cvHfC6rmIrZ9cZRsT3eL95InfQaPEp3gTUXn3dZKZUJi63EBdBmZ+vxqa1EE2zbrZAp22lfTt0XT6loSHCIAR7q3BOTSeuMk4Cze7NMdGnZz4HlS1BFO0NBalTwPDz0Sv9wtrT9srs=
Received: from LV8PR10MB7920.namprd10.prod.outlook.com (2603:10b6:408:1fd::10)
 by SA1PR10MB5712.namprd10.prod.outlook.com (2603:10b6:806:23f::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8026.16; Thu, 3 Oct
 2024 14:56:14 +0000
Received: from LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::c7d2:7ee3:c9c8:296e]) by LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::c7d2:7ee3:c9c8:296e%4]) with mapi id 15.20.8026.016; Thu, 3 Oct 2024
 14:56:14 +0000
Date: Thu, 3 Oct 2024 16:56:10 +0200
To: Sergii Dmytruk <sergii.dmytruk@3mdeb.com>
Subject: Re: [PATCH v3 7/8] mmap: Add grub_mmap_get_lowest() and
 grub_mmap_get_highest()
Message-ID: <Zv6wihqgHikkO7x1@tomti.i.net-space.pl>
References: <cover.1727025231.git.sergii.dmytruk@3mdeb.com>
 <5f5091b047916a4cab5d59716faeed0b2d519633.1727025231.git.sergii.dmytruk@3mdeb.com>
Content-Disposition: inline
In-Reply-To: <5f5091b047916a4cab5d59716faeed0b2d519633.1727025231.git.sergii.dmytruk@3mdeb.com>
X-ClientProxiedBy: WA1P291CA0015.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:19::13) To LV8PR10MB7920.namprd10.prod.outlook.com
 (2603:10b6:408:1fd::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR10MB7920:EE_|SA1PR10MB5712:EE_
X-MS-Office365-Filtering-Correlation-Id: abc712ca-5845-46ba-4ba6-08dce3bb8722
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?Zp+ATsXG6hjR9P81FWG5G7lveTX9x40NN9allh67+6fjrs7RfyVdxJjij7pb?=
 =?us-ascii?Q?4Tnv4RoKXFAPsNRRD72hUYW6diOXhxpmHnVmvJ38Bq3k1Bo1pxtUCurrVwQM?=
 =?us-ascii?Q?WGzZJfR0d9T+wcsxB31mDr02512apromR45sQwJedRHbqrV5OJWwocB9Us8r?=
 =?us-ascii?Q?xa/1ArvjwoLq3Zs0coGeMKAes1W7EtukIucE85ArgXD7DRWnZ9lMi64Zri3Q?=
 =?us-ascii?Q?J3NKQo7J+xE/4HHeKYlPOXLSP7NSs2kXoGyrIsHyoNCFaV8r3AdyWZ6jblpV?=
 =?us-ascii?Q?4v2IJzRwWIl0LQOJ5J2/hqUG15meOxbdJWL3PnFwA/RCB+faGB4KJjpgHRFr?=
 =?us-ascii?Q?9zwt3MO3V8J6/7VP10hLmUtCkqN3w6QG/WkpNbWHWeRP9wK/sBcpuHICsHZX?=
 =?us-ascii?Q?+ud/8KPxY1Q6FeEmHJjAhrMN0m0ulZ5W6hJ3RjHEfrC6IeyOquQtKhcBf7oe?=
 =?us-ascii?Q?gzFtFyup90guaxojSpDXEqQfez0jWD3n4U8tJCRQmPEu0/LZu8pjjUKpnmWw?=
 =?us-ascii?Q?4fKxLkY9KuC0Lq1pSvDslDuuBkpydgb46TXaia6kEsbPLCKPdCEWyKyXNsPG?=
 =?us-ascii?Q?Lu4W2n/yIcHhl980HyA1Hus4z091vuok7xtyCWucGC7tVkn4jWONi42dgztq?=
 =?us-ascii?Q?9IP21dLgtO1q+eUUEh/Tm9oipvpmQu5E59n1wid/L5ZQEH2SnCc/f4knNGPS?=
 =?us-ascii?Q?9zpjBLhHqV6SsXd5SgwS7Sybs1idZgj9bGX8HzsseV/jYGAvB6BY8Absvtdj?=
 =?us-ascii?Q?WXQME7FdHS4cgQIthj2cE9vmdgzkk5GTR+6Bnl91qM/SwQ6laacNL8g53qM6?=
 =?us-ascii?Q?ZwOZP287cIxGAe142828RFGeh++jWmATl9GVK2Rrj8EpCILk2qHmNBIjrqkw?=
 =?us-ascii?Q?KGaQvtXgR0nC7FR0S9+ndSL9kZUk//rFRM9UmhO+4cXO5EKvstl+89DYSZyq?=
 =?us-ascii?Q?B5coDKKuZ9sd0GYuoW+c9zCB3XuOw30Q1gpltKRqcg8tG5Uytm2LixXKnm6m?=
 =?us-ascii?Q?fg9/b40T9c0Y43zDRZEQ/v+7ctAf/MpFSxM0eXfBSKIVPyr9Q31jw09SFWJm?=
 =?us-ascii?Q?1Y6HBwyyBFIFro4Y8rcboN9cCWvT1E6ZezlXbVxyzR7Ni+5V8+vb8/264/hd?=
 =?us-ascii?Q?KkixUy9pxY3XW9OvOOv0PTHoUTitq6YlFh4p6dNLcwGBQjnczk/C39aUlbnD?=
 =?us-ascii?Q?MeAepYb7tg9KrvDL0KhfjksUSDphymu/CYr+HcDktjOeC/9YwFgWtJxZ0hHK?=
 =?us-ascii?Q?1nW5PbnlDrGq2QR17aX/vhY8B7uCc8E8qOctUXCKFA=3D=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8PR10MB7920.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?/PU8iojGns9EMA3Uvewy2j68dbCIEUff9rFZsLBOpFBxKfwr3ASjhp/5xDCP?=
 =?us-ascii?Q?Gtct7UjZoO3swaeGBmmhVrsG+gy/PvE9w4yeTgfwgqi0+jWPkgg7nvBMajMp?=
 =?us-ascii?Q?Y732OgemQIToBE5gyAt5i6yKSoFBpg5eSZ/2brmmHoftAb//uJGORAhtbuSC?=
 =?us-ascii?Q?/LDDzBSb3SelP/zVzOjMW0t948BDPRT9/5flGCSEsci3+fjd80s4ofKcg4GY?=
 =?us-ascii?Q?/qP7bOvrG5TymlnwHTUiDw4y83nqD0eI77yMnOrB0Y06CepGOfSH4hVSIzNn?=
 =?us-ascii?Q?DlTypbCMCXtEjma9uSPlZt92FWy2aKtj8iNZC7+lGKDtZTdU4fF9Ogv6mY+O?=
 =?us-ascii?Q?5/ioepTWeMgi3iDKRz9/XY8o4Yhwvg2qq0FNhVw7z4ClqzUE+NP2kIY1O1uo?=
 =?us-ascii?Q?jsPAquKcttUtjHp1gfnKvOy1apKONqddc5E/EpQc7PWTsCL2l+5uWoj3VzOF?=
 =?us-ascii?Q?JM4oAA5cYzj2PydTjEBcZqwiYx714fzjVbqAQcbCvGklJz+kLs96xwACMx70?=
 =?us-ascii?Q?yvG2QjFt9TXe+sKgxD0LQ4JXKQs73Pwhq8Rtp49+kl2a3I/ud5kw/cX/kQlI?=
 =?us-ascii?Q?HwG9fzx0z6tXQQLiHJcsWBvDLUKROuRVxS09rBUekPsOjHJ1XTzR8K0gKTbT?=
 =?us-ascii?Q?3QvwkqZg1EAsaKqCcLdBncEVzOq6IrZG3roLo9YB9Bmx01RjzOxMa8p8w8zU?=
 =?us-ascii?Q?eDwvwVhw5wKyIFoUybIP0MRdIFszh42Vywpkp09lnCbJHWIaf9p0H05O4ZHr?=
 =?us-ascii?Q?p6GmIYXmTAYuLBPyS9myKHwagupg1PzF6R1T+b5rUepPpxkEHSq7Y0QidGSM?=
 =?us-ascii?Q?l3u7fX2yurkqOpyqAZfHXgJhJyud3c1Qbxr8pCSwmR5ovMQKSitQyxV6xKiW?=
 =?us-ascii?Q?Qgk9+8qPfhIP2FPweMKpmyTMmHeosBp28vWUNh0XWQVle3RDfmLm0o/k1D1J?=
 =?us-ascii?Q?BO25Hz9LmvfLV/DDKsE0j+Xg7uRg4IWci5N5LpW179d3vTZkD7DSGblHaG6S?=
 =?us-ascii?Q?HSsrVgG+K1P6Vkv3NPg2dp7AUdpymha1bf3jQ1HIyT+oA7HtwVy2Ivt1lFKz?=
 =?us-ascii?Q?yWgdpbzJR3YHrWIT6qOm5zEL3M7N134mNkFKRapXaub4eUPHad+bO9ZS2z9Q?=
 =?us-ascii?Q?aZAbn8H78bcB1RgAqf1KUAD3LzTlkmI89hQi5w3TnB7+KutZzoXFT453Zts3?=
 =?us-ascii?Q?coqEazsx8voLuuXLG1KqkPJBBWSmMCLLPs3ZFMODLA3vREY1aXzNk1rGFJ9e?=
 =?us-ascii?Q?mCouxJlAySGzNR4hWX2++fnoOCLWfPLqHG+X5+hpFLuFf2YSlIsv7qUWnLPZ?=
 =?us-ascii?Q?77RiPEUPBUmTjillvWf4qqDb1XKjCqZjXBfjb+Ok6LFu/xFclaHkcLo1vfcM?=
 =?us-ascii?Q?n7r+O6ee0DD/8b/WbgM9cbkrM9fASb8Fev+WVUo6anM6odicI9mDcyZEo/qc?=
 =?us-ascii?Q?5oWCZAIB/+aDAP6ipH5WP42ovOki+rDZwcV6xW73/TVNol6wisOVWz6iZZu3?=
 =?us-ascii?Q?MH+jFUT5O1hLcRGooLzlM7/BvQJ41hx5Hxyu+lUsTa0+V4iA6AU7ZRSQj9hu?=
 =?us-ascii?Q?TDMly0KqQm/8hVBxvF7KB4Dp4wgwBXT80IeNl9Z5?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: 2NlCH9n/70vB8Lv7Yg6eenWx5hehVtG+Ec7xSGczT5h2cWiyhEGYUIlynzVAayfwTDVnR/IY+3FKi3n77IsjBlz11JqAqpDX5ezNXtGGwZSXcAVB7TCuIr03YX3OzNUH3etP2b3rr9DYAj+WyA9CtXvsHSbJhtHRyztDXPgSR3jR6IsHmvGeOIf7eoQ8cTTeKRA7Cl9VROcu+SiSs2HFuInX8/L2X+nWAv72z8gXmClQdzJXBPI57WVls6IxVcd+qTTLoYPjC9Lr9wrpvWRH2NGSplTQY2T6peJkQV7qPYtqyw1Zr+/k/MsXfsS1slVuvIfw8syXj/yyjgkUW6+BE8/uZYVVVJG3IdMZ9PJ0uAc+hLjiv9Cvb/cJ41mUS4Xu238K+ekDR/gaWe3tPpFpKSEpR9HqkBYk9umsH/6gno35P210f/VaPNk5BofvHhslJAGvbiHATOgl9UdZXNeeoHwBmWXjyGv0KiVYI+VombVFcgBRWYCQok5MsKGnQcadiJ43y2qLuX/9zo2YSbJht3qHK1IkSQnNPMSQPjfDKhEOmrZ8b0SxsvMjJluFr1glqSGFRc110d8PDINX8yvT9ApXbtdzFSfIPLrHC1HyTT8=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: abc712ca-5845-46ba-4ba6-08dce3bb8722
X-MS-Exchange-CrossTenant-AuthSource: LV8PR10MB7920.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Oct 2024 14:56:14.6368 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4TtIIJpfhhq+nUmyMgydrxQ+xX7CvrzjXOf5OcP9pzjF4q3erYd1TxhBXJPBI3OV+Q6PIlsLNVard7jqitDnkQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR10MB5712
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.62.30
 definitions=2024-10-03_06,2024-10-03_01,2024-09-30_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=680
 phishscore=0
 malwarescore=0 mlxscore=0 spamscore=0 suspectscore=0 adultscore=0
 bulkscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2408220000 definitions=main-2410030108
X-Proofpoint-GUID: sHPzrPKRcDzGTrYKp7swXJ7fQ0vb8pjn
X-Proofpoint-ORIG-GUID: sHPzrPKRcDzGTrYKp7swXJ7fQ0vb8pjn
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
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
 trenchboot-devel@googlegroups.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gU3VuLCBTZXAgMjIsIDIwMjQgYXQgMDg6MTc6NTNQTSArMDMwMCwgU2VyZ2lpIERteXRydWsg
d3JvdGU6Cj4gRnJvbTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KPgo+
IFRoZSBmdW5jdGlvbnMgZmluZCB0aGUgbG93ZXN0IGFuZCBoaWdoZXN0IHZhbHVlcyB3aXRoIHJl
Z2FyZCB0byB0aGUKPiBwYXNzZWQgaW4gbGltaXQuICBQYXNzaW5nIGEgbG93IGxpbWl0IG9mIDAg
b3IgYSBoaWdoIGxpbWl0IG9mIH4wCj4gY2FsY3VsYXRlcyBsb3dlc3QgYW5kIGhpZ2hlc3QgYXZh
aWxhYmxlIFJBTSBhZGRyZXNzZXMgcmVzcGVjdGl2ZWx5Lgo+Cj4gU2lnbmVkLW9mZi1ieTogRGFu
aWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KPiBTaWduZWQtb2ZmLWJ5OiBTZXJn
aWkgRG15dHJ1ayA8c2VyZ2lpLmRteXRydWtAM21kZWIuY29tPgoKVGhpcyBwYXRjaCBhbmQgbmV4
dCBvbmUgc2hvdWxkIG5vdCBiZSBhIHBhcnQgb2YgdGhpcyBzZXJpZXMuIEkgZG8gbm90CndhbnQg
dG8gaGF2ZSBhIGNvZGUgaW4gdGhlIEdSVUIgd2hpY2ggaXMgdW51c2VkLgoKRGFuaWVsCgpfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1h
aWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxt
YW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
