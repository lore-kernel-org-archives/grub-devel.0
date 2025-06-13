Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 523DDC71148
	for <grub-devel@archiver.kernel.org>; Fri, 13 Jun 2025 15:20:55 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uQ6Ch-0005Ji-KB; Fri, 13 Jun 2025 11:20:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uQ6CM-0005An-EY
 for grub-devel@gnu.org; Fri, 13 Jun 2025 11:20:14 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uQ6CK-0003GO-3f
 for grub-devel@gnu.org; Fri, 13 Jun 2025 11:20:06 -0400
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 55DCtcnG007753
 for <grub-devel@gnu.org>; Fri, 13 Jun 2025 15:20:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2025-04-25; bh=3ocgkBtekVzNBurZq7
 sURFfSn8WDQbQFmT+r9X9LU4U=; b=LvLyGZs/ebci61zeUHnTWwCvRH9kT6PKsS
 wLoWXGPTQenAnIfqnzrRiYCWbp8SygUdq7LQSWN4dNc1ni057UCn1Wfp752pzFEa
 YawPd1XVMeeceNOVjXxk4y7uTTq9YP8XxM8DdQyWOYaB9ccAHrbPPuv65lcOGEkx
 Bd72RVu09n56zt0jsTjApzA8KUKMwrofrMgPN+by357c56nFmOeKxV6/L83WwPaO
 ERGmJ8ApfLfM/4+PVuxC4OWWk+LVbO4cQmNbXOkmpOTPffxXCLGi2h3x4xFn9tuK
 5P/Q+abmouhhysV2UMKLzBQvLoJnL1rQ1EN1cd2ER+GVDoGtmoNQ==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 474dyx3v7q-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Fri, 13 Jun 2025 15:20:00 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 55DEH9YA013342
 for <grub-devel@gnu.org>; Fri, 13 Jun 2025 15:19:59 GMT
Received: from nam11-co1-obe.outbound.protection.outlook.com
 (mail-co1nam11on2045.outbound.protection.outlook.com [40.107.220.45])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 474bvcspbv-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Fri, 13 Jun 2025 15:19:59 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KdZ1lOeTctGdsWNViv0/UDX0VcmX7NkR1KWUW/qD+6cTFMAzOfzGNrWbh2s1LvTVpqRJ7kCEB7jUR7ctIIS6NShbEj+dpdGxCJLNw19ARQjpRs7K8yPa/u5dD4LN76h8DAPG42lygHO4VLykhVLf4BXpKXVTP3tRrV/Ev2vm68AHNQJPX+AjN+gczExa/1ChOWeBtF0wzGRYGeSkHBm8Go8y0kepvCM+EubxHjtnw/5bCUKGsejuYahvD7rU88nd6u+Ep3L8q9gFzjQvUJKMXXs/aIN58lR04+ovwywzUmxOKiYDxK4Fr++GiX1t3xKLiSXj2ORjg2yoBUgBNxdC0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3ocgkBtekVzNBurZq7sURFfSn8WDQbQFmT+r9X9LU4U=;
 b=AnFsmuL82iDB0BvhZIv22Jti6FJHHD9wZWB4EAC9PkUSFkyG5QAkXhHzhbH6d7fj/FuoKUJjkiTmb1mmZdqGcN8vVNp5/8t9DcKMnkXsVq4brjEiF7p2zjqDrWw69ByV7yaQ9BHPZSnpPBmSvH6PyYmXbMqSBw/fsXp8gwj4d5tNSyfR/a/owNa+qqyavioZEuFsvnumGHO8l/7pbuFvEhCUqahcS7srzNknSRf0B6/yzD42dJJeUflSLaKQkQsz7aGEN646qVe/SiJIIUvjZ+6FG/Yy2vaDIXZ7Po+7pe5ssgOLyVSdjiHuDhA6YqUY45ry6rbB+QuGiW6ovEIwDA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3ocgkBtekVzNBurZq7sURFfSn8WDQbQFmT+r9X9LU4U=;
 b=X4wQSkJ/cVhFPIxHFoNY7ZlHXtyy6uO9MSJVV/C+lKemRtRcCEjkAfcInDcAA69cLXtz3YOrITYJRV2fM8McSmnhcTOb45FtBE8qmupz0pT/ddozwT/BBN3keEC10+0s9eXmjNs7W4CRbrXlOR8hYfbXU4Qcz75OBrfulFcIvEA=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by PH0PR10MB4677.namprd10.prod.outlook.com (2603:10b6:510:3d::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8835.19; Fri, 13 Jun
 2025 15:19:57 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b%5]) with mapi id 15.20.8835.018; Fri, 13 Jun 2025
 15:19:56 +0000
Date: Fri, 13 Jun 2025 17:19:52 +0200
To: Alec Brown <alec.r.brown@oracle.com>
Subject: Re: [PATCH 0/2] Fix resource leaks in gnulib
Message-ID: <aExBmP7o04xsrYuh@tomti.i.net-space.pl>
References: <20250610151945.2533808-1-alec.r.brown@oracle.com>
Content-Disposition: inline
In-Reply-To: <20250610151945.2533808-1-alec.r.brown@oracle.com>
X-ClientProxiedBy: WA2P291CA0018.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1e::13) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|PH0PR10MB4677:EE_
X-MS-Office365-Filtering-Correlation-Id: de2ef9b5-3267-456d-36e6-08ddaa8dc153
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|366016|1800799024;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?BEU3SjmTx4AQURUw7coEnaxrM6HDjpjZ2Mupd4eXLQZp52osT26++nb7a8oF?=
 =?us-ascii?Q?ByZ/xUS9qyztLdJ+bzUmpma10S9Wg38nqdEEM4jZEwVvr+9dDSA1g9J31PTV?=
 =?us-ascii?Q?ExHPJVDChV3NeaMO0p8Wv445DYHKo/QtwrtDNdt8qUK+AzeFNZPzXskavGYD?=
 =?us-ascii?Q?aNOMUT6oqCpjpt9hdM/qfSXkoa2h45F935z6KKW2wvjGSjtZ6EaNnhBY5DZR?=
 =?us-ascii?Q?yDa9rC1pW/ghSia0l/KuWTOhHd2lhAwCQA4Ws0vmulxjwKyfCsJ4v4JvK6BY?=
 =?us-ascii?Q?U6qA8eQ3p0soUQrL8LSbClTeei+SasPHnj69U4d5JjsB24ndo/LNrbuT2PbX?=
 =?us-ascii?Q?Shxfjk4s0hwgSTqYMfKhT7M4IUa7JqiCWH8iKbwvIohjiO+fCUcXcQDE1pGC?=
 =?us-ascii?Q?8BXJCc3R3kHZZLE6bJ3SQTp5WjnOmnUmAzFZ98VFzK7P8Wrqa7K6r1mQqC5x?=
 =?us-ascii?Q?i+WM8M3wQ1dpDf4KxJoX0E1cyG3qQDrmLH3f9XriY0C5Q80mZlLvDkm5GCTr?=
 =?us-ascii?Q?6xJJa4emJybe7SDsI+EmuMSdQDSAJrqpcjS+kNUFWbTPPHGq1zJv2kxC5Ai9?=
 =?us-ascii?Q?Qjf+MrFnvMy8NNpDZ3ooMDrj5H9XeJps4F74f4VFHA/wqbYkItf+F5hkF7Dh?=
 =?us-ascii?Q?m76myGyIyUIHjcpOurjvTo5lAqutQ7rG9+ktLSnkq5bRlhjIJ1AtH+P46oMZ?=
 =?us-ascii?Q?LX/ywcMsa/zB2k7/YpV5usccutUgfo2G6TSX5Y2/NR6egDn34wNAslg/7xp8?=
 =?us-ascii?Q?sOSQMQFgmO1NRSpFXPyceGYnH+4So0iS2cT32id8mTeUeQHTCTe/N7nfDfpp?=
 =?us-ascii?Q?SDDdrzPfIyoe2iZCKOwrmWJSX3KePHFneB+UkS2mZkL7nYCAxdIJrmZ/gAXq?=
 =?us-ascii?Q?s220h4PB7scScD76SQO9NRt8P5tXUk86wv1BuwEmCrUb5tW/ahKc8MPyWfSr?=
 =?us-ascii?Q?6x7WlvwNlf6s5rCWb6qvzCpYcZdY/1uXsvQoEZG2FE/8LAgcFghEiAiRBkNy?=
 =?us-ascii?Q?QsAJy6gZFoTlYcS6pwhqLw/usOnK4Dyfy0zKN4BE6sIYgERwo6T0MHMEFC9A?=
 =?us-ascii?Q?5qHpD6NZPxxYaK8u42J9yWRx1pIjEb5kBbyaRWH+UPI+vxzjTOvliMHLC9+N?=
 =?us-ascii?Q?RjD05jfvtwDRAWAimTzMDhmsJIt7gnZ1yzE1KVOVK18PpQ3dzbHFyfcjX1RX?=
 =?us-ascii?Q?ophvj0gafiTrPruePAXrsmnky3ZCEmOQinm5x7/DYCIcxlp2MxV1iZjMvQBB?=
 =?us-ascii?Q?cs2DVwjwKykV/EX6+TUeHpWkzq5oIZuF89gE0trFSpQXEZW1LsY58TVUJwhZ?=
 =?us-ascii?Q?80oyyN6XncJP5WISZJeEnQG7edVC58SQldDYaYzNuQ4s6yQIXC2gY7t3P7mb?=
 =?us-ascii?Q?FXpAtZDk+oEQZqMZiGbIoZv7d18tIyvD5Hkf63CqiJsQmevqFikQ36EU5Jv9?=
 =?us-ascii?Q?qtzIBndsQyY=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(1800799024); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?3j0lLHjvXstvuQQvxr+aKN74DRJ0Kvuype43+AWfjSicGJvwyBlNhhnLDCSd?=
 =?us-ascii?Q?ewh6O4s/xbEIgclO5x8zS4SgOWVPUQTesdsAhMlNd+egz8m3hHGuVLSw9qmE?=
 =?us-ascii?Q?8sbvtQl+bN8IGS9Kgn16LslL67mQx0W+5iZbD7IAnLQIsR4y1q9a36ySSxsJ?=
 =?us-ascii?Q?uWKg1rEGZDjrqjhPonDNzP3T9Z3lMLUkR6KwlSTqh5A4K9Fhps5H+N0leSEs?=
 =?us-ascii?Q?2dK1hF0tIwiDDyEcp6Hc5oAaAncvXZNGwbZINZJmD2tTe0mA4xvCFN9Ndm5n?=
 =?us-ascii?Q?Zhmg8b8ZVcnUK1Ik7PBieanQTpFVkd0mninBfxSxxma3qaB/1qDqMVN3yJXc?=
 =?us-ascii?Q?UQ3yStH1I9h+FuntXipUTUOP/sGZrlNpGunc6mOQ0NCEznR7MzvGPjhJMEDJ?=
 =?us-ascii?Q?WIaZN39DwBpvzuikSiHo1dLy4cuyl+kZfecAbaFBxrab003LuTsv7O23c4+f?=
 =?us-ascii?Q?3w9H7ZG1fWQWwv3lyNxarqSEzu6d/I6V2ZSfvCx8+bh7CA30FD8Ww0kSfgog?=
 =?us-ascii?Q?zHLiUHw671/tVYwZRIKUPb+NZgzUZdWDGFX3j3Ui8mgBTwoFfN3GXCDtoZHI?=
 =?us-ascii?Q?mk7/AuCVHBB56edMW1L5zkk+7raMO238S/K8N7VCMQItt08Wx6eiPS/w/A8L?=
 =?us-ascii?Q?yUbNOffRUdL3JMt8nrQxupkt+WBfE+ULn08YXqPbkkjQVI3vL6EMxK7C/N3d?=
 =?us-ascii?Q?BkW2AgqywJrlrjtbt9OPR3mXmYoCYS7JUKoPh60erQtd1tMtC8RmhyPnanwn?=
 =?us-ascii?Q?860PDibkN0BXm+w07gBsz2Y8T6OJtwJXXKVt4V1sBE5ZwdkRH9JHQ0Qb5QrI?=
 =?us-ascii?Q?XRyxnUYVTqvno4h/cSzfIdZjnenuTr7a55o7kpu9cuxHagTFlJ5XIvNM04Dt?=
 =?us-ascii?Q?my9h5q0YQjRw5xw31/sD1ikVh8pQoojfrBquY+JerUSMpIU+uK56cq8pYW2a?=
 =?us-ascii?Q?vYfg4UkUEarX4uXvBIAY4ybuD/c1CqGTwmBU0KB/AvJNslVL1XO7JGuXtIwJ?=
 =?us-ascii?Q?vtrRGkWmn6QlcG2obpMt4U5X9cMyr3ly9GzhpwJA73f8JU/YkdPojvoMSBHM?=
 =?us-ascii?Q?8XO+1chlmue4inAKPjfIOiZOuOFs9Y51yNYnrwzq8rcptuO32bFQsI90uCH3?=
 =?us-ascii?Q?dX0dok9U3igMk1A6jtxpsh1reVglNN2UB+MIQoPjv65/clatZoxWW5t6i5mi?=
 =?us-ascii?Q?hHDEsAz3ITSf+O6wO3Q971XZp1PMw9Mi6qeA0dQ7FtsrNGNSiFbnjUw312vD?=
 =?us-ascii?Q?BUXVjdg1RQZWPAb34TcFRy25epVK6tykI7xfxsDC3Fc0FcSOkIxRUOc2auJY?=
 =?us-ascii?Q?AjKg6huqBSEwuEn/UmsgaeigiiDi9O7evChyYhwBnPIdd5d7SKTrUtXoK1fw?=
 =?us-ascii?Q?AP8R0+joNnl+wyynFlU3Rl8sOrCyySZIuBJGscbi4WPitFAkbR13l4+6pL4I?=
 =?us-ascii?Q?rCubRuXVHH1ApaOibN+ozWYp4xMTSdfmfGn/BWs+jZ+lnMXzIFJccvnSrVmI?=
 =?us-ascii?Q?VbEbESKuUXbex6i/wOIvXOgvmnsZfowDaN50hJ2M7JQ4BBGp0BiqEmyeyezY?=
 =?us-ascii?Q?zSwZOwg4cr017Bxr7y1tJS+jJoekE9mAzuy6EhY+?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: 3rnvM0FhMRl/Yc7UuWUKW2SCJ7sds/jTl4ttpIcs8yFhtUnYAcK9OVC6zofSV2gwtfATxSk0uSsVrifYHRCmSlWuNB1lULAZ8fXV3LKiWQ7VU7ut08vavnMV1ij898TO6K/cqbKW1vSKRpAVIfdZf1VoaZ+xPuiAAq8WdHSvjJWyYRhxj/ad8ZGHyYt4pnGWUFVkd7n6QS2xLL7HkJpnaxQ8c+Us9mMpv2+ipD0MjbZvQNadNZSQvbI0xIHz2ZNddr3u1VN7zrQE2ZTD4Q7xr/TQe2CE+AzN6GH/kE2xC/Rl9nlo28D0A86JrlYAUfj4k5R6ynI7fZb2IpOlbPr3/PGiSH7SRROs3D8tWUl7rcHBQ+TsUpQgmeVZ3XlB4Ayrpim69B4thWlpQqn6ru1cV7RQ78kN7o8QLQwiljSP42+O93lWYZ3IL42TvwKQznT6ru7iyYZc6crf59DTrjfeWZdqLcDfdMjun8whBKHd9f5NJk2ALig2Cakhxyzd74l5cPNRxs01d5H4QO3e7pyt7yTwHIRjmjPlvyptKEoVt8BeJo1nwp7AoEXpXmg0o0LZYbmfC7xnJN2o8CFnRj4Aiw5Fxm4BGGEyLjFUj3u0CLw=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: de2ef9b5-3267-456d-36e6-08ddaa8dc153
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Jun 2025 15:19:56.8278 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: bQil3qtJfhEQpH4dfg/ibCM/F/Qx0bSeF2pHj5rEgfwvopJjTxSXwKoUt33Te6NLCOh+2MONlWlIYMIGm51FJw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR10MB4677
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.0.736,FMLib:17.12.80.40
 definitions=2025-06-13_01,2025-06-13_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 phishscore=0
 malwarescore=0 suspectscore=0 spamscore=0 mlxscore=0 bulkscore=0
 adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2505160000 definitions=main-2506130110
X-Authority-Analysis: v=2.4 cv=fdaty1QF c=1 sm=1 tr=0 ts=684c41a0 cx=c_pps
 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:117 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=wKuvFiaSGQ0qltdbU6+NXLB8nM8=:19
 a=Ol13hO9ccFRV9qXi2t6ftBPywas=:19 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=6IFa9wvqVegA:10 a=GoEa3M9JfhUA:10 a=yPCof4ZbAAAA:8 a=ei5Lqbm4V_dFiT3qSioA:9
 a=CjuIK1q_8ugA:10
X-Proofpoint-ORIG-GUID: UGS7PPPUk_wmSkyJ5IXxW4tKeYp3n_3O
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNjEzMDExMCBTYWx0ZWRfX+/R1iEa2e8kN
 0wm2AaNfnhVkEcIUcJrnqZNdHphrizlQmyRdAGn9xxsIpQHn3ragyVxcKfmnO9Q2nw8Xj0yL/g1
 fUriiqE0tN3erwiKLosl9X0YgIzaYCQz6sKNud4jcLZ2KEMluiZk4aZDkUD0fSfGNrxYCnUkIid
 wJjld5ktNAlFM6PsVqQhDoOUwjqr7D0ZquGuUJHB/SEvJ3IFmaOA8nrBd6SutXGKg9UbmFQP3FN
 K388xaTpglsf7cW+2Qqnf9RGs4PWYsmY+rEuRSD+QaGeuOeFqDvDujSfZEiQz09rlXW7ZiOvVd9
 PF/A7QQ2qND97Afsf3EJxnyEgrTafX17aLwv1QZMGo/455c3sRbgmbZVDM9CX5EXdIWk7sQ9fep
 hKv8wCEPVu2DgOGAEtbRa/voGOOKQ70XyRKA4BTNnL8oa483jHTA9AnSnbWf5jQ3/I/IMAoI
X-Proofpoint-GUID: UGS7PPPUk_wmSkyJ5IXxW4tKeYp3n_3O
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVHVlLCBKdW4gMTAsIDIwMjUgYXQgMDM6MTk6NDNQTSArMDAwMCwgQWxlYyBCcm93biB3cm90
ZToKPiBDb3Zlcml0eSBmb3VuZCBhIGNvdXBsZSByZXNvdXJjZSBsZWFrcyBpbiBnbnVsaWIgY29k
ZSB0aGF0IHRoZSBHUlVCIGlzIHVzaW5nLgo+IFRoZXNlIGZpeGVzIGhhdmUgYmVlbiBtYWRlIGlu
IHRoZSBsYXRlc3QgdmVyc2lvbiBvZiBnbnVsaWIgYW5kIEkndmUgYmFja3BvcnRlZAo+IHRoZXNl
IGNoYW5nZXMgdG8gbWFpbnRhaW4gY29uc2lzdGVuY3kuCj4KPiBUaGlzIHBhdGNoIHNldCBmaXhl
cyB0aGUgZm9sbG93aW5nIENJRHM6Cj4gQ0lEOiA0NzM4NjkKPiBDSUQ6IDQ3Mzg4Nwo+IENJRDog
NDczODg4Cj4KPiBBbGVjIEJyb3duICgyKToKPiAgICAgICBnbnVsaWIvcmVnY29tcDogRml4IHJl
c291cmNlIGxlYWsKPiAgICAgICBnbnVsaWIvcmVnZXhlYzogRml4IHJlc291cmNlIGxlYWsKCkZv
ciBib3RoIHBhdGNoZXMgUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9y
YWNsZS5jb20+Li4uCgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpo
dHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
