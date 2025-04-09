Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DEFAEC36002
	for <grub-devel@archiver.kernel.org>; Wed,  9 Apr 2025 16:11:17 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u2Y10-00080M-4O; Wed, 09 Apr 2025 12:11:02 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1u2Y0x-0007zg-4i
 for grub-devel@gnu.org; Wed, 09 Apr 2025 12:10:59 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1u2Y0v-0002gU-8g
 for grub-devel@gnu.org; Wed, 09 Apr 2025 12:10:58 -0400
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 539G1rDS006920;
 Wed, 9 Apr 2025 16:10:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=1LRS3+p/CT4PbBOxOg
 mbaQjvlSHxKcB8aYKVePmovu4=; b=Ob7ZYIn20Ti6LRuVre+V43naPYP6s5vaZG
 2Q6cCPD0dAhDly7oraeOHvQN7FO1hThMLlPLsqQuXmP10TS22ZjBbchQ3fpCi7ZX
 66YC12i3PcKQaEu+zaTaxMvqa8QQ8oEr/SaJPeIWL7wX2/2GzBfY6ILaQUdSagR4
 j29Em06nbdl6O/PX58qve7dbQq4ZM+iln3dr9iN/uQKpsZtIbf6Iw109CTxJQEqf
 Eb5xCxOwZEOw+2pxUW7E2677X+Ofjt8/GDXngL0t+Nicndx78Aahp9BvEWSqSA3p
 N5c2sTprBiiDZ9mT+P1HCR9iKmkqeWw+ZMI2sHK/lC/X2OXkN8oQ==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 45tvjcymvj-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 09 Apr 2025 16:10:53 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 539Ff1pY001428; Wed, 9 Apr 2025 16:10:52 GMT
Received: from ch1pr05cu001.outbound.protection.outlook.com
 (mail-northcentralusazlp17010007.outbound.protection.outlook.com
 [40.93.20.7])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 45ttyb0n8k-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 09 Apr 2025 16:10:52 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hSRpKnTpe7UG4nDwoQ4/HDi5DwtHJH5xAKTXYLKMiC3aQ5MyzuV4KifpG2inUcX92Y+gJZaJp8EHBzJAkTTqIQg8ms+Wqnq0Z7IsM6G4TU5T80w6e/tJIBrBY5TCjFtJP2hIREq1KRRlEtQCKWqFWEBmgsLZU2wPbYqIkb5qFJq92BAGjC9JN+JaGWQZLjakWwV5zaUbcC4SmPL7QiNeFCSK56jnLhBNg4Ku/bkS/fYXHm1JVizrxzLvHc7+KSkt3qa/bbKI0c7EtV2Va0CbKQeT5dKinIhyPDbMh/+vTH1Pfb8gQYg2aEpU4viNOLSSXdZB1UI37/j2vwPc/yxX2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1LRS3+p/CT4PbBOxOgmbaQjvlSHxKcB8aYKVePmovu4=;
 b=WcIopuqs6fd61hNJnDDLjI0relE4JMcoTSt2IknAgvzd6gk/y5u3NTG8Ug+IPMz0CvKe4XfU1xYXHAnYjgJiastvxg5nweoY/dBwRgUf48qGcmX4dK8An3h/daiFI1vsZq3QRNZ/ZD9pCgGemzLdunU0nJi+MzAItLNXIkvqmut1WJOt76z2TfvtvWoDmxgKdIAGPUT4d327EH4oQygGQGDfVWNjonA09Sc8Adf8oxaSOJIp0aXQx+2eqHb1Ir93G1xDooUwvKw9BRspw0CjoOwwYFgVmQq9icDUC/J0OW5SoP0EyfGMU4kRWfibTseJ9XXyIjsNWRbuvPUSzwSBlw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1LRS3+p/CT4PbBOxOgmbaQjvlSHxKcB8aYKVePmovu4=;
 b=NUzOWXQUsMhjzHtAd2422LkfvxBXzX+DNVfJQbBMs0nrWjEnPvCswkRaY2KIau1tf687O8JqoSVy/iQfEnJy8kb47nd32fpW0Ucr33Q9Toe1QWnob7JLd9EVqGfiPeijWuFH0wzbgX/PqqRZC7BLn/4XoVTvgjuRBlYqGSF/MG0=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by SA1PR10MB7555.namprd10.prod.outlook.com (2603:10b6:806:378::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8606.35; Wed, 9 Apr
 2025 16:10:50 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%4]) with mapi id 15.20.8632.021; Wed, 9 Apr 2025
 16:10:50 +0000
Date: Wed, 9 Apr 2025 18:10:43 +0200
To: Gary Lin <glin@suse.com>
Subject: Re: [PATCH v5 10/13] tests/tpm2_key_protector_test: Add more NV
 index mode tests
Message-ID: <Z/acA5rTT64rp7N+@tomti.i.net-space.pl>
References: <20250407082927.13697-1-glin@suse.com>
 <20250407082927.13697-11-glin@suse.com>
Content-Disposition: inline
In-Reply-To: <20250407082927.13697-11-glin@suse.com>
X-ClientProxiedBy: WA2P291CA0004.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1e::8) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|SA1PR10MB7555:EE_
X-MS-Office365-Filtering-Correlation-Id: 44536ddb-a931-4c45-403f-08dd77811849
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|376014|1800799024|7053199007;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?y2/8EKQl5Za/gWthsOHSrDQroCiCVbXOeKApnRZuT5dy7RzP2VPBv5dZTGfA?=
 =?us-ascii?Q?xPbKhNjCZv6hI6U0zKA2Z1EkLcbZvS+2u25SYWz2UP6Hji4dAkPCZHf4oa//?=
 =?us-ascii?Q?fuEWxYp4WJfSgdnCgKIHCjQ+/NYTxm9puqDBrpS3lo3IXsGoYSNAEndf73/P?=
 =?us-ascii?Q?dRUpQuA3kIX2Jva07PWnczg70dCVat1/dL3D8mpELOQ38qZy2DAlUDzIwQJE?=
 =?us-ascii?Q?66ygLFyTPDvZFFmAjTbozXR+ozghca/mU8jO4CkmW06qNzRv6g3JLTLAx6b5?=
 =?us-ascii?Q?6d6Dp9+Tg1v2rSWvFRJguhCtLN+t7mqHHS2oTPB1LMOSlIrkyzKSZj4D9Zpy?=
 =?us-ascii?Q?mh408ZhOX5bfE9Q+9rWieWNRvINXkau1xGA21pvVk9a7jfX4nILFSbOqMc9j?=
 =?us-ascii?Q?JvoxDSNRFxDWCCFoe17yGk1PKclsLmCOZcv6QwD5WAj97k8fOOhO5JqHNIzj?=
 =?us-ascii?Q?E8mKK7o2ZD5BW8tDrY8kF/0rC+YKHF87yGgNHiLVMv+x6RD9f77BoLs1cpQU?=
 =?us-ascii?Q?1vhu6I7eweiGHp6B1bPLO16k+1f9XM70T/m1rgIpAhczHM6xoKpTLNvvMOxu?=
 =?us-ascii?Q?MAPnlg6wVCVFRo1DRCnx3qCsPkLTIA1wS0lRBtKFdXrORzyWhg/VyD6IEgxQ?=
 =?us-ascii?Q?Dz9uFOc0UA9FdBa49cW3LnqAiBwe4ouhzFYDcPwrN12xTv70wxEwjMBQTWPe?=
 =?us-ascii?Q?pcHPSLyB8yIfmJvE6TifgEzbQMLqJJCQHIZ9T8g65yQWiE2XyEs1IfSqhamI?=
 =?us-ascii?Q?L8rNBYKCPxbpC+RWTjrx/7G3ZA8uzkjfi81MGDUPnouu6YRpfXYemEJgKsIs?=
 =?us-ascii?Q?ZLhHjEZUYuXwIhsQWatrcouTJj+Gg7VQe45reaKyOn44EFW5ERyUkG+CRXCo?=
 =?us-ascii?Q?WcyM3alvJjkjPDskflvU9qjdHP4qJUGV7s9GLWDBOwst1Fy+dXclfC117Ee6?=
 =?us-ascii?Q?YQTfOgz0t5kBtcnmP1ghERuDDmQ5G4DLF0zXgCSIVqiP61Mf6dbud2/JpxVh?=
 =?us-ascii?Q?n3U6N14eT+NFhRhyz3yQfKE3whZKAChpRgOoMap+qCGXE0kFgd01INiyWi73?=
 =?us-ascii?Q?dzfvxUuKEwXpGdaaYmsbPcBq5gSam3scCi2D3UbhKi4dCMz9A1Xkf3U2cJWa?=
 =?us-ascii?Q?TUg6CswWFC2HkCTeAYN/aumVEdklbFMlgKcUsZnmzIOaVV9Vv+TMHAbHwhL2?=
 =?us-ascii?Q?bJz1uvfy+uJQpH7TyYCYyr5yhGWw4tNLAuY4SvzGHyMnvUhTYfS4Imnxubbm?=
 =?us-ascii?Q?jaX4vrNsiV/opwttJQ7LCOsvsQkbk5RKqGiBTmiFFwMeAs3qeEWB0SBufrxb?=
 =?us-ascii?Q?wWSS9hMXQygPShwq0hbzdwHSKJINWA3TJRWrzBU76Cw5SBCHHuHoXL4s55AV?=
 =?us-ascii?Q?SHbOqKAHzFCQyVXsEZ9TbOuiTr8S?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024)(7053199007); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?CqcpsP2XVoI4R2a8/mXCbsDVQqZIsVyudgZGcY8Ras3fAKnK6Hjog0ZJs5Fa?=
 =?us-ascii?Q?I3TvOpEM46xnACKlXcQmJUSC9l8iBQyOM3b4dXoSNMOv7wYL81bfigUDXwWc?=
 =?us-ascii?Q?83I2PQSOk4iC1I9T9BQ56PUweVx9YXApdNCtw+gHimz04O5Jb7Hwbr2/Isam?=
 =?us-ascii?Q?Jzlwa7t0LQQ4hpLIXUz3whQ1VGth48bENe0wX+NQVIwb9ge5nDHMKguej1cd?=
 =?us-ascii?Q?YXevS+vZa/6VJXrQlwTfbinUi0I7XpK72nErGf0aYShVlYylVoR1X++CCKSh?=
 =?us-ascii?Q?leYps4Aq0a8x6rM//5KyWsxG/BJRXPhJdhD+bumEvB1pPNr+c/Y8uh1V7YC4?=
 =?us-ascii?Q?vVA4GWpYo8C4zJXEX837Ej2W6fhp6UXeXQTOVzN92uuj21lG08mF4qixaVtQ?=
 =?us-ascii?Q?DMVbSv3ZZXTI5zRIpZtj1ykQRYD4jvJ1qXpRmGqtIpApDBg/E6LkAdQdUdFM?=
 =?us-ascii?Q?vXKor4LqfvDFPpw5FiLzWtQl5K8hTLsZF0sgYTNOkbbjJrYGvvYOGLoVz2V2?=
 =?us-ascii?Q?xsfWJjageOEDt7LvPuzHbY+A3iXyXuZg+SMZyuWU2MyUC2y4dj2VwJcx2V6m?=
 =?us-ascii?Q?LZqC+gsgrGqylOw+zFybQp0S1hFBEFyswVX/cqrTnk8urzg6LkeTvtDhhh2i?=
 =?us-ascii?Q?6oU9he+l1cVqcRZtl59n2v/SIvERJ3P27IZSQy18PiDunawMD+yDOjMQHozp?=
 =?us-ascii?Q?pAxmSJwTOsZcgryaPMlE/y38HlzGhB12mDXqK22DLwtaBoPhlywxrhaANZ5U?=
 =?us-ascii?Q?3qlZxgTA0Tbbo3LmLWFi9DfdussUcd7lE4A9pttbAH0V2IcHShqy1CLskq+z?=
 =?us-ascii?Q?9higZeAyFYYDjo57p8WplQsaYVKwgXI9CjRj1ZVV/bzh6+9o8MwlFvz79hKF?=
 =?us-ascii?Q?GSivhH+ib/rTTE91b8Ug55zY/+Fpptm+oCS7Zw01+kTSgSPSd9mpjZYX2J90?=
 =?us-ascii?Q?dXzjuUDiNYj1x0zo8Bo4dc/kVSqs9G5iCcsLfvXceAq1rGWfWiVSBFQ8wQAv?=
 =?us-ascii?Q?ocOoFLlsAjkN3AWtOa2ha51N/5ZjYoQa1sxSNgFkbHCiJGovnREXuLbVrb1w?=
 =?us-ascii?Q?2IpsRjmL3vejBtouxugCCNrjgTARGxy4Eqi503ScczxGKXaWALL0CRImUdvN?=
 =?us-ascii?Q?w+tBg8j4SAKSXKJd8SINlroBJPnpOtRQw2OC97DCQMSsdPgYV8CtMGtlqJ3N?=
 =?us-ascii?Q?viKl1UgDUzB8fd/9s8uPrtiJg6wHNygkJkB4UhpMopFRrcZhlNef4ML1n+Mh?=
 =?us-ascii?Q?q2HnP54bM4idFX9y4PnmYYycSBw49L5TvIJmpiQuqmbWKWB791m+bMKoluxc?=
 =?us-ascii?Q?1hdZZxUbMp2QfHFRv3HhnAQp2NHlXEX4IaGPZCOrr3GRrK6MVoagypS4sUuH?=
 =?us-ascii?Q?goQPnq0r+XGr5JOcHrZMBAMPqelwm+S3Vir+lAvX4lHBk1HRfMa8l2LzC/WU?=
 =?us-ascii?Q?MSDVSbsJhrsnNi1W73exvfdiejo/JgbAZyHkIYxUi/v8gkwUK7TIuG98He+C?=
 =?us-ascii?Q?sTs5JS3DZ4z2qJFG8yHLyO4KTf+mvviSKtvopVVw9h5cfE5bjsAC4wVZWgf/?=
 =?us-ascii?Q?pFvxG1fm7MluBr4nngp2fI4Q3U9QHf7708K8QnFy?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: ROkLle0fpb2E+dVbNWBBkzgshlc0HBVlsR5w3f4X0y9LsHpRzEwF1R50ukyR8DvbKcVdPNXka+mUSCcKwUbfW7m0UgBEAcpKpCzvgaDlDTRH5HqgmSfvLacA/+zbWuE2gMVEU03yuFi1uIgy48t15lPvNGMHFG5uATclLptXTZT9D7DLippiW8uuzDFwIn3H/Hu+2SQ4HWB3abUMEaHcvCReQb+ElWSkwgEOnCTwK0xUQHtzNwddUKFZYoL4lx3E+vsrqZRZaS0Q+LnQI3CAe8Z7v5shvOJRyDg+8zcgS//Afu+Jhv3aEMWtLriZ5zeylqXcCl0ZIc458MyvWva75xwMHeYSELiOg3oZmakHyLJ+h5xNA03AJmlPhrD7b7hUsw7R4E2GfNYWEFJV2sIjjZm/OiBfwh1Fr4alpqQmtLN9SaWHXzmiGpuKMhgsIshhqw5JlDbbLj9SlkLriieqoE/Ul6uc3RoahYaOTGduatyTLwv2XOSmusg/R2FmMz18tFzK/EUeCB0fozaxPZ/mXwJRYm2SI0aN2KF5yLGmMqyrc52DOuXFUsdEofZa49uor5ONkoqdGM5DyVM6kWNe7bjdoN2gdsD7WYijBRA5Rto=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 44536ddb-a931-4c45-403f-08dd77811849
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Apr 2025 16:10:49.9988 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Jx0w2gjttoi106YV9cbXgNmnsAHgnvJgRzqLTPHJmQxXhBmyyj5EZJx3QXh5lA4OESi7kb1CMs4KCSAQY0FQMg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR10MB7555
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1095,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-04-09_05,2025-04-08_04,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 mlxlogscore=999
 suspectscore=0 adultscore=0 bulkscore=0 mlxscore=0 phishscore=0
 malwarescore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2502280000 definitions=main-2504090103
X-Proofpoint-ORIG-GUID: VcFtQz4L4hfCJpJ2t6TreXvHKnQAijwJ
X-Proofpoint-GUID: VcFtQz4L4hfCJpJ2t6TreXvHKnQAijwJ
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 The development of GNU GRUB <grub-devel@gnu.org>, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 jejb@linux.ibm.com, Glenn Washburn <development@efficientek.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gTW9uLCBBcHIgMDcsIDIwMjUgYXQgMDQ6Mjk6MjRQTSArMDgwMCwgR2FyeSBMaW4gd3JvdGU6
Cj4gVHdvIG1vcmUgTlYgaW5kZXggdGVzdCBjYXNlcyBhcmUgYWRkZWQgdG8gdGVzdCBrZXkgc2Vh
bGluZyBhbmQKPiB1bnNlYWxpbmcgd2l0aCB0aGUgTlYgaW5kZXggaGFuZGxlIDB4MTAwMDAwMC4K
Pgo+IFNpZ25lZC1vZmYtYnk6IEdhcnkgTGluIDxnbGluQHN1c2UuY29tPgo+IFJldmlld2VkLWJ5
OiBTdGVmYW4gQmVyZ2VyIDxzdGVmYW5iQGxpbnV4LmlibS5jb20+CgpSZXZpZXdlZC1ieTogRGFu
aWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KCkRhbmllbAoKX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxp
c3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2dydWItZGV2ZWwK
