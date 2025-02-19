Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1FE7BC021AA
	for <grub-devel@archiver.kernel.org>; Wed, 19 Feb 2025 12:04:44 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tkioM-00055Y-6g; Wed, 19 Feb 2025 07:04:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkioI-000550-0L
 for grub-devel@gnu.org; Wed, 19 Feb 2025 07:04:14 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkioE-0005UE-C8
 for grub-devel@gnu.org; Wed, 19 Feb 2025 07:04:13 -0500
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51J1tVEB000353;
 Wed, 19 Feb 2025 12:04:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=0D/lBqMfZfQq8w4Rfn
 DMAIZ/w5vlfnkyMc2PeLBueSc=; b=Vd6//GEtXh3+yx+BBK+UaAS59YDEKDAnJf
 xQWwLjj1zGhPfSn0fSxVkDxdsl/j9JK7YCdecxTm2pCb3nN+wZGJh4WGg0ouCL8T
 2M8nALyzYQfBV5mVPtvlkj+hKHv4eQII8zlCJ5hF7VXe4OmWJ55OZ5CB2SDk2zit
 FQU2Eu5LaYoOmACYJnGfEA0fH1xZ5uvdRZBjwdqsc6GTQdx6DiAkSLL7JbmFPAr0
 jNAvV+LfhWA2HTFqnB08G1bf4K65jY48ycXdEk+M3BXcTvXKM7XkSr9mT8Q5VXa+
 43nxuSE2pIgpFgqC77T4rbanE4SCh2T9OjhhG/6OJj/RKe+lIwkg==
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 44w00n1g85-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 19 Feb 2025 12:04:07 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 51JBl565026448; Wed, 19 Feb 2025 12:04:06 GMT
Received: from nam11-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam11lp2168.outbound.protection.outlook.com [104.47.58.168])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 44w0snvcr5-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 19 Feb 2025 12:04:06 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jil083V7JkW+Yo86QmbGl1k6npecrAw6SK+XwCj3f7gkP4AQQt9Dsayt02Mix0PRdlYaVDcrQS27b2wXB1cdqXhs3DTXqoLu4DJsfdR5BeA+j5ez1LpnU8QDyTYWtG7TI6leynpa6qXrW+9g41UUbShHO5Ufm3STApOoF8bOLDiRWWKCos9OKgNCHer9igXgidQRuN6zwUOJIO6/5OtiSH/1Xjc+xx42RKHIS5GUsqUVj7kK+CM89bme9dJLMvOlAV6x8vZnEDbKADpuXwfOffEn7AnTIuicY3XXV/iQD/S9PLwZk93HgudpXc1YbeThxfr8rtk4uD9Ap/eDPNSx9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0D/lBqMfZfQq8w4RfnDMAIZ/w5vlfnkyMc2PeLBueSc=;
 b=krMDkDY8f6sgNsk2wcNVGtrfX1g/ZmjhozWpmaGYahOu8vU39NxXzSLLjsqk0WQVgC4W4FqDgl43DZ5/3KGjYxGxcKlBYZwa2UpItP4w9JkR79kw12xsjhWDrpe1xJ5khpbVSERmOmMcYfokwi1LWw3+qyUfF9uS7PlEQ61FwWpNQtn8YwxipPo8SB2Gf7p3ZDidmUs8e6DIl+pO1lxUs1LCxSWwtMBsalTgvGSIEvYxoumHhU62n1/CMQ/wRy4A7xbudjPZkTvGHKEZMixsVWgfT4IGl+CC/7nqsY9MKEwzXKMeRw58beHMZHd0eZtRb7unTg83pmwfZS1+ZB8lNw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0D/lBqMfZfQq8w4RfnDMAIZ/w5vlfnkyMc2PeLBueSc=;
 b=U722ORkdqcf58cTs7QvhLctloEBuogcISIsaslMow3gIJin978PxoMLhJey6mmd1ds6QwWb7uCA25CV//6RJXWRhkYWOkMvzCWF70s6fXu/UFLHjtyBO5RH0MZcOjR2k/fy6HzljO+lfiAlt+CHYru2T37CLtzKGQBRnLKFPoy0=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by SA0PR10MB6427.namprd10.prod.outlook.com (2603:10b6:806:2c0::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8466.14; Wed, 19 Feb
 2025 12:04:05 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8445.019; Wed, 19 Feb 2025
 12:04:05 +0000
Date: Wed, 19 Feb 2025 13:03:58 +0100
To: Didier Spaier <didier@slint.fr>
Subject: Re: [SECURITY PATCH 00/73] GRUB2 vulnerabilities - 2025/02/18
Message-ID: <Z7XIriA8BbIe/fWb@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
 <c0641ba4-a20f-4276-a4f5-19c2e4f2272a@slint.fr>
Content-Disposition: inline
In-Reply-To: <c0641ba4-a20f-4276-a4f5-19c2e4f2272a@slint.fr>
X-ClientProxiedBy: WA1P291CA0011.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:19::8) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|SA0PR10MB6427:EE_
X-MS-Office365-Filtering-Correlation-Id: 9a559e56-6d80-47f0-962d-08dd50dd818c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|366016|1800799024;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?MuPvexI0pIMFZyxRYP9aQbACMreFNH/sWy+Ur+mBWTqF7THqUTIAwHBMJojh?=
 =?us-ascii?Q?6XukNZgF1TwO2v4/9T+rqziAFzEvKqerj+2F6Ri9pkD6oMP9WGyMwYQ1o7BW?=
 =?us-ascii?Q?/y2gkURZjlEzV/QbD/1hy2c97eORJFYxjL2KllJhCoZ6KYQsR9C85wtu8n7V?=
 =?us-ascii?Q?/52W/+miYrAPT+ZsThrOtKwr/3Xbq/4W1aKsda+gLFosCkRHIwhWEf5An5X+?=
 =?us-ascii?Q?NiKmO92pJfPDP6Aiml2tTTgYDBIS25TrV02TpP6DZBX036BUufVVSrbz3/8H?=
 =?us-ascii?Q?mqIhDSDKrnhjkIj8h5tR6gUT/yUQ7311iHyJdGtKLZgxLL7XgsJVjO9P76nw?=
 =?us-ascii?Q?8Zd2gr6/z/Ce2TPL6VjbYtx0+gBXQNQ70GmkGiCkhISvD9R3Dy9svd8OV4B8?=
 =?us-ascii?Q?cFRVtGbasj30pLwp8o9L4NJblvKTnPM4ceDzSwFBYaAKJ6vrCsaLjkVh0s69?=
 =?us-ascii?Q?8l3CNjpnt5ABdbJkAo4M5FIfBYCpl8vhhjyLmx64fTBp0i5K1dW5mYjfCHk4?=
 =?us-ascii?Q?ampRAEOuZ7MAD9EahA5iYTOtPYDf/zncxNwNimxkh0oS6jJGVMpniv84tMim?=
 =?us-ascii?Q?MjJIZbk1M/nWN/hfNCGwhTRNycVpsfU6Mhn77VztUmVBPtUDM2VFxjU2aAnm?=
 =?us-ascii?Q?fETcMaVyUg5fV71LBgj5AoPXMcdQRXQAZSnpmVqTi7PAxKJKwIBRselF/8Br?=
 =?us-ascii?Q?yrDu2efSGS5nRxhneIBW879az44ILRED5cXt/OkK9z46b/qTLc9FzWPAp2i5?=
 =?us-ascii?Q?puXZUpLIv/wVw86rneFK7UfP0fObN3369KnKh3vHL0y4vD4hREEIfzElgdlI?=
 =?us-ascii?Q?t1dpQRo6mJU91M75IwXmxznwJlbDRrVB2TddmH4aDWAm6l6Z5/dnwfBV9i8N?=
 =?us-ascii?Q?Ie05KCfUqgOALb1gHWX+k1k3A993dU69+quxwj3EhCYW4YglbI2QAtdNzhId?=
 =?us-ascii?Q?ilp6c39eTqhew/G+O4fSyp4xu50DaGbOrzcEtK9Xn91VU6uWxPjmtuuS271S?=
 =?us-ascii?Q?E8v5c1ys4v8dVHt8j3JR75j4/nTQWmMCtgdPuCdy8SLw59WbyoBbNu2I/zBh?=
 =?us-ascii?Q?HiQwPFwkNjluaog4N2hLNjZtf32qumBcpGC6ZU/YnfbaMShPfG5HSwpToN0R?=
 =?us-ascii?Q?Gqu2Wef/GN+bssFbJ7BLcWw445N+s88cyl5scVGfHGvjfpY+twl1iyfr6HtR?=
 =?us-ascii?Q?Xx/JSFG+bsJNk1MBOkcJ3sXe/RlfUq1cI6HZXgWy3+xuxzQyzyW/mo0vsot8?=
 =?us-ascii?Q?wtoK2wh/AmH8wD+rmIEYxbQY5wraPuCECrLWIwW5zHwkx3AFRp6oOHjRYT1Q?=
 =?us-ascii?Q?Sn1u6dalaKe/xKI8Pxv/txF2QTXQa8DTgSVtof713DhC9NWYMymB7wJXaLMe?=
 =?us-ascii?Q?nRAe1a01VfOhQsTvqL4iS/4SmXUG?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(1800799024); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?zRrw61MHyBzJ0uVIj058RAhTZpN7sk1vQrs3Y5MR6ZliSA9lTCaKD6Ktjjjn?=
 =?us-ascii?Q?nLSnu4JxQUyHxTOgLlhdQoDThQW9qkCbtD9aHO2csuTqLk/ObOQpwjbqzPS0?=
 =?us-ascii?Q?X3wdH+P2Y1kYIhku/dqGrm8OBvuS3Fzq4Tq3UrDKHPBZ0cZVgMs9C6T4a3h+?=
 =?us-ascii?Q?TB2AG8Iwn7ZlxLXRC2a3hYjHNz88OrfGcwEvws4lOi1VvTDElxIEXjI4rV/s?=
 =?us-ascii?Q?0JYcc8azmad9soSt1ermYc+Ll5Ru++AP6f3EcwU602SYWJFzMZs0jDZTs3GJ?=
 =?us-ascii?Q?Cwq7bNt7FQBa/SjEPC/8CgrehSTVNTGh8Brj2GqllPMjuSbbJJ02WbBuFyLH?=
 =?us-ascii?Q?5RaK0mavmfQzGCkSl6lUqA8p3/hQ/PJyPl30cZAvjwH1bUx/WGKCIkUPjWlC?=
 =?us-ascii?Q?WqL0YnMjhQVtkn84waAl55avVsNvyugkgX6l2GmubBwN2XJbA+6VwIYp+ajn?=
 =?us-ascii?Q?X0MS5Bif4qdX4YnCZq+been3svhjdULgrDOBTajCKRWG4QUw+8rvwYUTIsCX?=
 =?us-ascii?Q?GmLqAjnk6qykLCrsWmJkR+5T2rIgDfyaoT6jOV+vuylFGSPJIsYlTw9p3iKO?=
 =?us-ascii?Q?zwNGWOXqgJe0D/9rc9kzbxR1HkJ2TvYoOI2Qi1BHtEQkRyXr9gzXANJzpq6t?=
 =?us-ascii?Q?+AluC+/ElH8mr9Izl/xe+vA3eFuTrhzZFVwSXkZh2JZKwllAFvd0mox7WIKa?=
 =?us-ascii?Q?YWRpDJoQ0ufz0O7j2z8mf3tOirY8Eby24KBaRCtb4kYggqI9r3bw0GxEJOLt?=
 =?us-ascii?Q?HqWFtc3ElAgVV6uNWcUimkwIbj9UWOdKqalIV+kJ3zZJXeeGsLXIoLcVij+F?=
 =?us-ascii?Q?CWvnPODRedIMLuHSl8C9sDHQ58v6HZM1dYRHljVGMuCYjKJRo2MVfTrCghKL?=
 =?us-ascii?Q?/9drYJN4r+fcHPsXcsyyUfze5KNpcALz7AtP9N/aZQ7rALkF2ffcclI2GnFg?=
 =?us-ascii?Q?0uhLDw1Tp2fDHAxlmfHVEQ0aVtq859LKlT5JpnHZPA2BTCBMF2Q9rK7Cdwii?=
 =?us-ascii?Q?3hRDMULteD22fXiu540wD4TYJTUdRzUqqiuKXkeaLigP2bKa++5gVBfyP5Ji?=
 =?us-ascii?Q?wEpYL15f5Ike2eLkA0eSQ97WE1Wll+9jwLxUlrn2kh6a/myWJRXIh1zCdLrM?=
 =?us-ascii?Q?GUpTjIV4AvJgLFtJNO6PzmZQvbMwq+9Sn1f3kyKzLeQqIwbzmDXYNwa4l/ZT?=
 =?us-ascii?Q?aKYH+hBYy+cQK1C6K708q+cJIKgAWY67i0z8omOY1nDUEnPIFxi+hG+y0nG2?=
 =?us-ascii?Q?QgaxtdyssH/Bybct5Etp6Ymsh3K+5LnwB3XTs60nObbMhrw68ruD6nBb4VXq?=
 =?us-ascii?Q?m/kv7am4e/YIDmfYzckzKlBl9Xw6y1ifz4gEydMkm/mspItfIhlGsQ73Otvr?=
 =?us-ascii?Q?VQI4J2hIgieasWbm026ScGSNuGXtGD38j7pWCPJI5kCQ8VNT3FUjjEEZBuM+?=
 =?us-ascii?Q?2aT3k/cc9Vcnsb9hyoAbg20RqDjSYLf+96OwtWJbcmLc+MDzI/V4vYFIXef3?=
 =?us-ascii?Q?bTmPnYpliG/XtFhEeFTyf28NdRP0GWEmPytEFw8wyFl5oAXyaHA1MQHXAnxI?=
 =?us-ascii?Q?3hJmArGBDVv3Gb/0sqejKj/kuCLiWsPiJ8gm0uby?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: hGPzaJBFIaCjzJIytTGZ5vRRwU+HWZHkt75Dicp7mr9wiZ+joZjFK9O65yPH+R3oktmKPGHkDm3bXVoXFDHk4jTZqNFaW2aMUtZJyCeLqSG9OOBj/fDlUOMsNVng3ERq8OOw3lyLCs+8uNh0XOMSC7jTgGfscvaIdi+0DSZj0n2u1q8JeIsfDoe0lQ3LVfnWykj34xKVW5y897PdGJvuXYMQKyhfsRFraccYOExX5DYeTuERW1E2bf+aZ0z0T4HMKQgp1DCpXaTWMnC3uua+1iNzqI884PajAUUuJAL+z4FDVaLZQ7AQdcnZ1n3JyubfBeX00qBp6kzudyKJijtv8jUNKDXOIgvFdzpdd0+6/uW2k0OW4FrTfmGOWpAJsZSuicHhPrIkPSCmETnjlSPWFXAPP1P6P7VFnJwb/pQvMaoVfD/eMAyvRsHcwfjBJtwtp63MUeQDTRWZ8zXx6NguUKP8YGn4wtamxEohpwh2pSEzklq+MBoKqBh513SbhiEMpUuOsvtebaiWr6F01PvFPhdsVVFumlzsPyCC1TWvAPexX6MHYEvgBGlNC52u6TcKH4wW/55Z2iF0I5RiYttLomIXQKMG94prU/SstPmvdvk=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9a559e56-6d80-47f0-962d-08dd50dd818c
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 19 Feb 2025 12:04:04.9471 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zb4m8asCp5NYOcfcEket2xdLOmnib/6nECbT64IzpNLob/jinoCoODHqeo7ngM1sRMn9PSDtky5eSIzI9u/bEA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR10MB6427
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-19_05,2025-02-19_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 bulkscore=0
 mlxlogscore=999 phishscore=0 spamscore=0 malwarescore=0 mlxscore=0
 adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2502100000 definitions=main-2502190098
X-Proofpoint-ORIG-GUID: ENRz4pSX9sfbXTL9y5f4wecegZXQ1Amb
X-Proofpoint-GUID: ENRz4pSX9sfbXTL9y5f4wecegZXQ1Amb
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 The development of GNU GRUB <grub-devel@gnu.org>, alec.r.brown@oracle.com,
 b@horn.uk, dja@axtens.net, jan.setjeeilers@oracle.com, jonathanbaror@gmail.com,
 lidong.chen@oracle.com, mbenatto@redhat.com, mchang@suse.com, nils@langius.de,
 ross.philipson@oracle.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SGkgRGlkaWVyLAoKT24gVHVlLCBGZWIgMTgsIDIwMjUgYXQgMDc6MzM6MDNQTSArMDAwMCwgRGlk
aWVyIFNwYWllciB3cm90ZToKPiBIaSBEYW5pZWwgYW5kIGFsbCwKPgo+IHNvcnJ5IGZvciB0b3Ag
cG9zdGluZyBidXQgdGhpcyBpcyBhIHF1ZXN0aW9uIGFuZCBhIHJlcXVlc3QsIG5vdCBhIGNvbW1l
bnQuCj4KPiBtYWludGFpbmluZyBhIGRpc3RyaWJ1dGlvbiBhbG9uZSBJIGNhbid0IGFmZm9yZCB0
byBjYXJyeSBhcyBtYW55IHBhdGNoZXMgYXMKPiBEZWJpYW4sIHNvOiBjb3VsZCBwbGVhc2UgbWVu
dGlvbiB0aGUgY29tbWl0IHRvIHdoaWNoIGNoZWNrb3V0IHdoZW4gYWxsIHRoZXNlCj4gcGF0Y2hl
cyB3aWxsIGJlIGFwcGxpZWQgdXBzdHJlYW0/CgpBcyBJIHNhaWQgaW4gdGhlIGVtYWlsLCBhbGwg
cGF0Y2hlcyBhcmUgImluIHRoZSBHUlVCMiBnaXQgcmVwb3NpdG9yeSIuLi4KCkRhbmllbAoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBt
YWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWls
bWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
