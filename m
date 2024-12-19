Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 00DC5E7718A
	for <grub-devel@archiver.kernel.org>; Thu, 19 Dec 2024 20:03:06 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tOMj6-0002Jw-7n; Thu, 19 Dec 2024 15:02:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tOMj3-0002JE-Vl
 for grub-devel@gnu.org; Thu, 19 Dec 2024 15:02:26 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tOMj1-0006K5-Qu
 for grub-devel@gnu.org; Thu, 19 Dec 2024 15:02:25 -0500
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 4BJIMi8k029775;
 Thu, 19 Dec 2024 20:02:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=g210MhmiDXawZJqJrr
 IDeKKjDhl3zmg1aIX7wJj79T4=; b=bmcPXjwd3WbsxxS6VGY9OZBe9knNyP2D6o
 dcpls+/sbTE9Zk6bzMyPuGFreAuN8BTa8qV6ue7YElu++W0LhZXqOImdsGmzYxSk
 XgVOjI80qQP8AcF/W/EPGy2RmG9caLJaVrdUwZ2yt53LxEdzIsFMPPh7Ay0lBwf2
 IFZndBysjDC9wiYJslOsJn0SBDNSfvNmoLuF/aHFlQhCqQU5ot5PRNKYxVMciSNy
 SVdfuXgE9FF+aKT2GWgqImOUjF5FraScWdnC5eqy+gPuXbupSSMEvuou6grI+kA1
 zwfVPq7q4PHpSz+GRmxOjL9QMfZR5boHNwTAPXm/uecvfzjz1axA==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 43h22cuvnx-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 19 Dec 2024 20:02:21 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 4BJJnvYH000596; Thu, 19 Dec 2024 20:02:20 GMT
Received: from nam11-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam11lp2176.outbound.protection.outlook.com [104.47.58.176])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 43h0fbscv7-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 19 Dec 2024 20:02:20 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jTTf78+X4gToQrsg5oA23SWVRUbSX9UjJVcwMWVRHlDYO7I0JGFiRycaGgDSct/5yA8l9Lh7nuqj1kSrx/nhGzY+M+uPKPG6YDChverFmM6y7E0rcPMOSQUNb5EI9bS21Jpy6BuTSKpP5K65gpS20gkUHeZik33vyHJpRaRppUkRlvbVDd8LJtLooV0cig+npTLvmaHqHW/q+iKS0eMcYrEs3sNvuq78hucYLfW2pCpoDn5S95YJK/T0IvrlGox1Je2XuHlEYZVhYcOoEIH3l7sWaztsZpdd8iubnhkcnlwBgj5AkJ/yGyV3gAd+fYNGDqjEhw4Xt3ceN1EaKHFhPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=g210MhmiDXawZJqJrrIDeKKjDhl3zmg1aIX7wJj79T4=;
 b=Zav8aJ/ptPyUpfWklbs8hzu6xRmVyWmT9niw7XAv5q9Ak7pp+Vk884Ywo2+HpXwmG5A3tgFAIdZgeTdWx5vozP5WeWirJpO4vfi1g6UQUilHLCukNmL2N7ZmBfXlVVq3J5meeUr8i2qmjbdXOxgCGk+wJZoSEIZMJNtp4YnONQEqi8D+pD5nUyA7oxji+IvhPiItlGC5foSgRuv+fb4XhCLtwEZCL0TlJART+WrS1ZxY901ycQbZkATnoiwYfIMV5LDz+453jOR600a+PZcJnIxYxmkXH8bsO1c0nNDqt1F592s4Jyw9NgPgOoMzZQqb2midwFyZcYAw32ZlmGINSQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=g210MhmiDXawZJqJrrIDeKKjDhl3zmg1aIX7wJj79T4=;
 b=uscCuE0rMtyB5raegO6TJIfGFzyCCPe91O9TtD4cYzLCCtXuX7YpPfVMWA1N7povFfKNSXKFJbjJVC8TWoxbytfiCQEEl4bNHrLDIwmWx91DNxvbSxKScBP9BBDhzhsM+JFi9iV1Iqjgn9e30qyCu17xaYZeNIW0H0kufRTLUSM=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by CY8PR10MB6633.namprd10.prod.outlook.com (2603:10b6:930:57::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8251.21; Thu, 19 Dec
 2024 20:02:18 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%6]) with mapi id 15.20.8272.013; Thu, 19 Dec 2024
 20:02:18 +0000
Date: Thu, 19 Dec 2024 21:02:13 +0100
To: Andrew Hamilton <adhamilt@gmail.com>
Subject: Re: [PATCH 0/3] Implement virtio-net Driver Support
Message-ID: <Z2R7xfshCqZfkcpK@tomti.i.net-space.pl>
References: <20241128184142.270109-1-adhamilt@gmail.com>
 <CA+04=Dbv4Z7D8u99JKr=7d17WfSrovSPTxS8LCXGmKhJCD3kpQ@mail.gmail.com>
Content-Disposition: inline
In-Reply-To: <CA+04=Dbv4Z7D8u99JKr=7d17WfSrovSPTxS8LCXGmKhJCD3kpQ@mail.gmail.com>
X-ClientProxiedBy: WA2P291CA0025.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1f::6) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|CY8PR10MB6633:EE_
X-MS-Office365-Filtering-Correlation-Id: 8831fb80-a84d-489c-667c-08dd20680a68
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?qfTQRsiLQDcx/Fm6bkZTyLp3ALmX7YtLzZE00UJ0QAPpd5UNpiZD+OWLln6V?=
 =?us-ascii?Q?Uy2Mm4erP5pEFpsOxObWJ8jmO7PC1uZHrTh5dpH8KxK1i0crnBF2/ArDuB8+?=
 =?us-ascii?Q?dq5I2vGf3lOMjzqRC46NhtNNuOWYgZALSTVZyxdct3SPrXX9DQn1cQW+7tEM?=
 =?us-ascii?Q?Ca/ODFLLhUlu8P/fAlEQ2KBxj7r5/6upmNYhQtVce3nYFe1z69A3szCu0pgR?=
 =?us-ascii?Q?gIiE4xHPtS1fe2BC6s17s6MvFjneNQcITqqk7J4DwotAzkrnilhYr7leSGg3?=
 =?us-ascii?Q?Y8aZzG8QlxA02HNNMBYEp7LPzLZeYqaqjyiOc9+or6WknMwHuii2+KAVbK1Z?=
 =?us-ascii?Q?OeJCOEhcsRwd1c0uJQmzCKo9mSqlychO/8IqyJhacXnnt9FcAuzkzRbVm0d9?=
 =?us-ascii?Q?oTGjPfKngZx8qwYWKdhOYL2U7PLsLajzuAvQ/FT+rZA8mq7zZVuKiptYtKAW?=
 =?us-ascii?Q?q/INyeGmuNGSe/bvm4r93ZtUxl3sV3VkbP4ROtUit09NK5e3XPZ0ni8jM7Bo?=
 =?us-ascii?Q?sMJpxZvhDo9TqKTZ8EsKnrvtZ833Bv7cTuh5P8SJfTiq2dmV4emCSDo7tv2S?=
 =?us-ascii?Q?+9U7Forz0yaBwR4htG43yfoGHgPjZAN0Isi6rYSlsm5pkPdGDd4dttsWbr7V?=
 =?us-ascii?Q?IqvKuIRxiAM2E+TnKtgUrm+iTMHkv7ZGer9J1YMEvu5x1EIhl6nOeXlGj0yu?=
 =?us-ascii?Q?LyhhwjBz5hrZjx5d9GVukZ/S8lbwsFO0FDNLU7XjxOO5VE/vF4bUOw5YgFea?=
 =?us-ascii?Q?nxfw5LGsASINlGvHa/e9oRHazI8ldtQtdNYxGswHQ5AWQbwY1Ba8OFaNQ9sf?=
 =?us-ascii?Q?8/vvrRhBg7HO4Da/h3Slz5A2lfxJLiBWXMRfu9nrBiLBtmcy2rAZ81ct4KZS?=
 =?us-ascii?Q?rcUmgDVE19vaw26jEOVUSxp2enxip1f+Zrij613iTPKbjwRXYDkkHaD+MYvq?=
 =?us-ascii?Q?KbdGkjRrkbmfkRP7Yx31Rs907bE1zcFGG0WiSGFIA8xX2SgiRYd1Zh72AMFh?=
 =?us-ascii?Q?KGZ1xK3gfcXQgd6BclOendAR6+KldXs2cYLbw72fdz8cORiu+zbtvj8O36kF?=
 =?us-ascii?Q?d99STr+yDBEi9qpGh2Gs5TJ7wz+vvscNie+qv41DYKhjs5JsVKF6kQQCXfMt?=
 =?us-ascii?Q?24Ep6zH3PFVF0RJgyik3Dfm5rg0L2REh8v9sOgooMw1yk67gQhLj5uspLzHG?=
 =?us-ascii?Q?wQut5YcXpY3OFxbxdLCgri+FdnhGQvswhrxm98MAMEmRVno6xujq8BZNLK2Z?=
 =?us-ascii?Q?yk60sXEl5y9jJk1xHvd8po46Vo9OmfjYVjELrH+Seaez7cc8lKYNaaNINAML?=
 =?us-ascii?Q?nhvW7gbpC05lYAwzX0fWdG9jixucQtNp5J9TyfVmXO6r4qBkgAbzVxl3Fq57?=
 =?us-ascii?Q?fygsunlNmOl4YEBQZ2U8mw9cAGT/?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?zQuD+mMdqHxbxznXdjrq+xYjF5oSu0LHxVGMvllF2SPgMxc6wE9epcV1/EMQ?=
 =?us-ascii?Q?bK7pJcddBbh2H0Xz2aZ7CHcKF3SvsMPpj/iTo6fF3ib8Afokmjczme3TuPpd?=
 =?us-ascii?Q?F88yqvv4jSqHe5U/LZO2l7oM0bPO4qcEKokLW5oOV+5Uk5WMkossC8t/rOFd?=
 =?us-ascii?Q?p4okCxkYmTC/58VOn36ayGhIUMGFu+SAj2OorTVHnSFmpK97g+/svU5bpz2f?=
 =?us-ascii?Q?n5/9Y0mvdr14JomZid19qmpWZeSb6ahBnilMuGYRoyYGkIWZwQQU0V6evp85?=
 =?us-ascii?Q?L90bYjKs0PjtojTfU4UxsM3ejDvDQ4f3JP1JsBnZmopyQ3gXUXrZj1/Y/NKw?=
 =?us-ascii?Q?RxXgGBYjP/cc484kYz8VkdkDn4qmPsL/nEfe1tjLFWOFut7OnDir9UUq2iYr?=
 =?us-ascii?Q?IJH3i+/5wemAkRPNra6Y2/DLBURn6sCEyJy//q0PRh4cMAZanpZf6eqcHLcg?=
 =?us-ascii?Q?P7wmS+ictnz0aYGkgQ/5MtJk3bUFjGUewTgSBO041PyPvcQBARZ9DAe40/T5?=
 =?us-ascii?Q?1U0qwsPF1IHCAgAAfIlNRMii29xX9KaFteWlDVs0qaS6sfT5ffJGa0aTtBcG?=
 =?us-ascii?Q?YFYOkLz+yXzNsG/xGTsaLsuwk995WpTSXb22hgypcQ+Es+MPTW3aSGIQqJMW?=
 =?us-ascii?Q?s1jiCCtKL7RvMXrSEx70jtpPusVNUZXQJxKRz8HkOGyIWthBweezaqn2SKAH?=
 =?us-ascii?Q?F7R4F+Xr3CADP/lpY0TPKzQI/4lNTrouFssjPIbDT2MBSOS8ZME7O4e0qddH?=
 =?us-ascii?Q?GdHw/j6KEKDAuyI/7PLQLWRXVcdibNtpskbAJdOCSnmmjGrwNtqC6yQbni1r?=
 =?us-ascii?Q?9GGAQt1HBaGOcJugRj1o/Mygurmj/4wP76oPIlGuUnStFpG6s0LNnznpEWyK?=
 =?us-ascii?Q?VugOgZNrsqmdFtE1599xXMA1huG19Gu6nD9eNOmIGlxaWTbTnYIM1M3T7Rte?=
 =?us-ascii?Q?5WIyzlciJ/wWCqjnAT8HWiloZW7soBDz0xNs6Oe1SY4mbG4UZufANQjXFUjn?=
 =?us-ascii?Q?DkwBIE/BMGnaWmWCkpsVdesr9R0RTpqzFJ2+0CAQyG3EPK8KTLtR5wc8MxbW?=
 =?us-ascii?Q?D1LhmgBF6LOeRuIsTc8nKag58QBgk4tYiD4cht8/zB1AiBR2Hh2QqpdVgnUE?=
 =?us-ascii?Q?JtFKjrKYKR8p/dftfkD8dIjX0LeY0EKBOUj7OhNPc5xHa4GG3vqKkFbkmbdR?=
 =?us-ascii?Q?4Xhth4M+jWjvrjotDDi7ycdtn+DR0j8RukJHWzIRjT/0FCH3XkA1+bqLv7MJ?=
 =?us-ascii?Q?0g+WQye4xMmmaMFJwVaE9bLjfAWMSZaSWN0mtV808sLcxxm+GCrnSniL2mur?=
 =?us-ascii?Q?qi2waCwVeX4qBLfXf4ZDikczetb6l3JIvhQnLOBjEuVvkyvi8Wd4bS0cy5Oy?=
 =?us-ascii?Q?8FItfi25teqpzJAkWF6QwssRcoyzofT102lCUQShKrriSZPzn7Gw99dFusI0?=
 =?us-ascii?Q?8J5N6TuhHezOCjTB9iawnjyWfzLWUpQq63sJj16GUneiSLTiHVb/QHDFhbfa?=
 =?us-ascii?Q?mxUZLT6wxxwzGZJ0ah+8Q1/xjzHCJzX29+lTmcOH/xpLMggsOtefyXQft8oX?=
 =?us-ascii?Q?6u4hibgiD9Bfw/wQS9WyrrlnVQQLUgrMLoZgFqYD?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: y5rgaShcHT64Ruz8zxKqdtvfH7vHc/QfyvnKzJv/yQxkxzs03UizEt5kBpucZ34D7p6EAUWFeVKSHZnFohwIZZyH7OeuUi1qt6+RNn2IEGlcPAEIeAxVTt/L1R/gncDRk0/9MRRkORmrt7AfRuUTopfwLlXTbaRzrkLRjlkurxVPn2g8SKz3WZTgomX21khv2osqwEUV4iRMTcYzI5VOTn61oga3n3QYNArFnxypaZ8ZfQh5NoFaK7r/DPcKPyDRjqbxBL5nFwtRwRBqaXGDzm6H76kT7BMKNNFclCXh13+zJMTiJcPdpLKDCLL7fQzRGpgoKJqMOGVlxUsfUNREE/3vlvD64/ktebLShV4I0y27IL8BI5ryqWDZCX4bPOXTzvEd1f3hv2DNQqQzS5/pfS1fSifNDokpfy6v1SC+ZGsAn6QVmEOjSP2aV9caI3J4LVsoE9TAhLkTccoBeVZfVeymSQcKdybqDclBhLVzY7r2kXwtdXXCs7s53+PGpGzSxQrmCbczwgDVTZxwnN7Azo6koqFaERajVxWl7Bg1W3usBJy0dtucfUrlI7erwwaoXwp9LNnyGBX9F6bhC6R4D2Prj4piJhgG4eSTSKPiycU=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8831fb80-a84d-489c-667c-08dd20680a68
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 19 Dec 2024 20:02:18.0945 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +xxI38XHfwDATw1pdyVk5psVorGdWAfureLI+PMorSPdKQKP7dvJQnuLV8/4K151C/GZa0SYRZTFsBSuYQSxAg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR10MB6633
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2024-12-19_09,2024-12-19_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 spamscore=0 bulkscore=0
 suspectscore=0 malwarescore=0 phishscore=0 mlxscore=0 mlxlogscore=743
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2411120000
 definitions=main-2412190159
X-Proofpoint-GUID: Mr3sKbbvUpA3-lT64ebDhbu97DKyWy5Y
X-Proofpoint-ORIG-GUID: Mr3sKbbvUpA3-lT64ebDhbu97DKyWy5Y
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVGh1LCBEZWMgMTksIDIwMjQgYXQgMTE6MzI6NTlBTSAtMDYwMCwgQW5kcmV3IEhhbWlsdG9u
IHdyb3RlOgo+IEFueSBpbnRlcmVzdCBpbiB0aGlzIHBhdGNoIHNldD8KClllcywgYnV0IGR1ZSB0
byBob2xpZGF5IHNlYXNvbiBhbmQgb3RoZXIgdGhpbmdzIEkgd2lsbCBub3QgYmUgYWJsZSB0bwp0
YWtlIGEgbG9vayBhdCBpdCBmb3IgYSBmZXcgd2Vla3MuIFRoZXJlIGlzIGEgY2hhbmNlIEkgd2ls
bCBoYXZlIG1vcmUKdGltZSBhdCB0dXJuIG9mIEphbnVhcnkgYW5kIEZlYnJ1YXJ5LiBTb3JyeSBh
Ym91dCB0aGF0Li4uCgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpo
dHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
