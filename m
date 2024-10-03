Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1A043CF34A9
	for <grub-devel@archiver.kernel.org>; Thu,  3 Oct 2024 14:36:00 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1swMvh-0002a2-BU; Thu, 03 Oct 2024 10:35:45 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1swMvf-0002Zp-QS
 for grub-devel@gnu.org; Thu, 03 Oct 2024 10:35:44 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1swMve-0006dY-4A
 for grub-devel@gnu.org; Thu, 03 Oct 2024 10:35:43 -0400
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 493EZJZp017412;
 Thu, 3 Oct 2024 14:35:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 date:from:to:cc:subject:message-id:references:content-type
 :in-reply-to:mime-version; s=corp-2023-11-20; bh=PyIWis1FxtZ/ADx
 Wb8Po6LztZ9w97iB+E/tG8FvTYdM=; b=LqJiv7dYN4yCyS4BPsMCJmjmN93bEUE
 8QpBMYU8G0di8vEv6vQ/12ApyIiAEZu36pPtxc70reH2/laNK5Skw++pY6EGVMOd
 tdRJOE1GXbmhYDFVXc6bQPpuspl6RTilseSWu15Z8Q0bWvsF5Spq4o7N6b+z6ANy
 Dr7yuk9yXyIM9J6muIPp6BRXhOLhyq/3Sa6fcPImA39rwXJwbe8r0I/g7I+U82fM
 Ydl5l3IGMci0JWvsc3BSoHMlUJR7D99MhECzWmhrdBUwvcHpSbzO9qhUG4vDdovp
 na0Hv1EBTwk6amfil+EiggCSD+dcXVmw5cd7s6+++SS3Pp/vbX4V6nw==
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 41x8d1m9xj-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 03 Oct 2024 14:35:37 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 493DhM6m012531; Thu, 3 Oct 2024 14:35:36 GMT
Received: from nam11-co1-obe.outbound.protection.outlook.com
 (mail-co1nam11lp2171.outbound.protection.outlook.com [104.47.56.171])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 41x88a2x1f-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 03 Oct 2024 14:35:36 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BIi1LdgJh7KOXi+WuSd8iByQCXrI22V0i99NiOSZFs2A389wCVMbPNFXFaSRoDoLZ6IImxeMIkM0ra+W2Uq3WLl5LxZArbgCSZroykvfWAhGxesdE9618OyFBjdOeGGdPcxhjESqeEsMLZpEuVxSzBrZ07xZJIIVPIFNnnhKF2KEcZ/ldCzD/hdWkvz6xnmJaQwl9u7U/X0bVsiyTOORIYQS8zxRD+U91fJJI5oB5ubbYxryvWZwXJOg4stoU+FK1K2NiZlEMDTecgOWmADIawZv6ocdku/ffg4tEQrH0XhVgVh8tby0yayJOHtIfZbsTDlEp4gM/TtzfAF3GtElhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PyIWis1FxtZ/ADxWb8Po6LztZ9w97iB+E/tG8FvTYdM=;
 b=ANtkfHkrLrrgOzFz7FyD8Mf3GwT4XRptJ63NXSC2//YdOoPSJ3tU+Ix4L8GIIPUK+q9HCcIrpl0QFpFluCARrVIEJU+jJxvCpOw12532VgLt+rubv8kanfULEKJZf2sta0v79T5wzHR3dpkeZP0g/LkB0tojpfwA20wDtuN6qomANFwQTm18mDoChTEEpQVk6HQdure9CGvB3htFQaLGRRVncSQcpYdECNaIJRbHXQf6LoRdaQ7+iG+K9jXXsRAqxMGiHSJvCFQ62kvsylX4XFoUyv2+U9XPto0rr17K+xmAIerwOHRyEhpEZgM0a2uE9Bl4tYyZvit1sXDnpZQgcA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PyIWis1FxtZ/ADxWb8Po6LztZ9w97iB+E/tG8FvTYdM=;
 b=QTNkVYGMLZTPE6Gjr3wn3vrDMdazYgIyZeuETvBdSsfsWtGiB1kWUzkFl6vc01oe/vnMacTW2ZdwUK6YQOwC+UgxjLLYZJTS0bI1lhtIjv3PIM1J2ZwJ/mgLSEHW2+rCwu/iCDllm9E250ZO2wguHu8v2hXXmMBTiez0dZM/eeE=
Received: from LV8PR10MB7920.namprd10.prod.outlook.com (2603:10b6:408:1fd::10)
 by CH0PR10MB4841.namprd10.prod.outlook.com (2603:10b6:610:c3::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8026.16; Thu, 3 Oct
 2024 14:35:33 +0000
Received: from LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::c7d2:7ee3:c9c8:296e]) by LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::c7d2:7ee3:c9c8:296e%4]) with mapi id 15.20.8026.016; Thu, 3 Oct 2024
 14:35:33 +0000
Date: Thu, 3 Oct 2024 16:35:29 +0200
To: ross.philipson@oracle.com
Subject: Re: [PATCH v3 4/8] i386/memory: Rename PAGE_SHIFT to GRUB_PAGE_SHIFT
Message-ID: <Zv6rsXiThVd8T5LX@tomti.i.net-space.pl>
References: <cover.1727025231.git.sergii.dmytruk@3mdeb.com>
 <78cc3254d149128d74473ee6cf8c536329f36a49.1727025231.git.sergii.dmytruk@3mdeb.com>
 <7cd8078c-0831-47b6-86ac-3750935cdd3a@oracle.com>
Content-Disposition: inline
In-Reply-To: <7cd8078c-0831-47b6-86ac-3750935cdd3a@oracle.com>
X-ClientProxiedBy: WA2P291CA0026.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1f::22) To LV8PR10MB7920.namprd10.prod.outlook.com
 (2603:10b6:408:1fd::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR10MB7920:EE_|CH0PR10MB4841:EE_
X-MS-Office365-Filtering-Correlation-Id: a48fde96-5c78-4eb8-5d88-08dce3b8a355
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?kswewmIKi2cyFRLPn/T8bXg82SH8vf8b9wz8J6w2ZSB7u70wPdWXdkEBbOSO?=
 =?us-ascii?Q?+dRnlFXFVOYQ/Ehph2O35scTdumhnLD4ihF4Kx+PwnkqHTAMJYf4CKqsrp9r?=
 =?us-ascii?Q?0CBNvfa7jOAGJ44eovvj3WpcUYLidqUI+26k50zwTdU016b0TZH7lMERJ+FI?=
 =?us-ascii?Q?WyQak+aN2GH8IAiIAEBe+lGrlFjOVBo7iIYCrus6Kc0/HFxQXozqQnfZmL+b?=
 =?us-ascii?Q?zpb+8dCwmzheeVEFOMAqvZTs/6myxAui/qd+pqieZ/AICWtohuRTkfglHnpY?=
 =?us-ascii?Q?A5NnAlXbv7E1Hq2v8kX+LmT+M4Y+1DqcURJmFYQ4SUg+VRSBamre7IUZ+ovQ?=
 =?us-ascii?Q?Bi/5ziJ5sA6vA4R1Lj67dkQeOblebV/un2gOgkU45P8VvtG1YnIIUCNtFBhI?=
 =?us-ascii?Q?QCwt38SurhEbgNztu0F4aK5kD/8hY6uZXPiCGaKK4vehos6FY7pcUCa7XsMz?=
 =?us-ascii?Q?JCrTjuLgBagrJUPatATryLG1WbF7U3FP6KN4p7elQPgU7f8EhoNgfNGVqu0+?=
 =?us-ascii?Q?3+Q725FTCkOpjnCGxAEYmZS1oTSlvfI+0a6fgyBCGf5ZOEvg0pkH09wW8nZY?=
 =?us-ascii?Q?KpOXDlgxb2xNbSS8dg66d1eHSn2xWGPK+ZZtBDUC0vscErLgwBAdLrV+wLrU?=
 =?us-ascii?Q?za4CUc7s9WqayCr51bER0y64DO+NQ93qGHCoQQjtXxcw4oFCDtsLkYvLdukj?=
 =?us-ascii?Q?pg4kOHCuoBnHQJ9TBylN4knDEdDBuxePeJ0E0SF6slemvqKnn1gyyM0uXW5M?=
 =?us-ascii?Q?S3eQtDGbHYtfXFdsSxdSAeLBP9nOq9BKo6GzOs7T2WqKrKpg3JZ4La0MYpnK?=
 =?us-ascii?Q?l6sB2RzyuJYnAomJSiOiCN/b7543z+3ILifWSEnyD6+CKaaXf5VfioloZvzT?=
 =?us-ascii?Q?ZZrJISm7QcmUGWw7Bc6/TzPz4leJ4DsZ0AYhxQbFG6zzysyYfadB3lYuWQ5f?=
 =?us-ascii?Q?Je0q18PlUritT57t8xywBrJiGQhhS/ypUuS8WhGejKW1Cg5E54yKpfOwX9wu?=
 =?us-ascii?Q?2OqV1o/5kLtXRojxgRLAiVRN6Wd4Pc0YuACwvN0igoalByL/j5NnySvoRum+?=
 =?us-ascii?Q?Ya9KXgXdRY5G4LZygs+gzzlu79Ewe8O8kymJKRUVWaO0K0nj3fkQbf+xs8/M?=
 =?us-ascii?Q?JKEoLXtICz88KLqeezF26kbpTQlbCTPQPajqLpVBb7ULm/G3ggNXLPX8f+p9?=
 =?us-ascii?Q?oz5wQxArooH6ic1MaWloEoqID7kZ/zjhPvMsH6DWuNFrXUGFwFD2UuZkovae?=
 =?us-ascii?Q?BybFJ8ZEa83dmiV6zwTRAe2moju81XIuPdhTP9pOCg=3D=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8PR10MB7920.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?pJg3DNiteO84ve69KYZxO/gZjrExlTeCcQ41F6RCB0CUKVP72iaM5oLI9QB+?=
 =?us-ascii?Q?Is83o23uhbulCe6wYS6qktRUagSISN0aKPfqTMAAnDg6TfV6B4R7ZwdgxOEo?=
 =?us-ascii?Q?8Md7BJxjhQVPn3XitJrrfB2LC3oJv7/TXTTMK9PcZcsOiMxRcjnChdrRakAY?=
 =?us-ascii?Q?sxTVc8lJg8EhGvqwoiCQFcbHo/SKBCEtSa3pVQysDjW3r4tj8uO5nvIQu0vD?=
 =?us-ascii?Q?fGZIfHe26rmz79AP+4ETIh7CWokDgexGT7DIPyzqfoiIUXlHjA+A2pkOFhXa?=
 =?us-ascii?Q?EEv3jbzg6l6iZNemnXpzQJ/HqO6ReR/nrQ3Z6RcaRg8L09LWOSYs8xQOomAR?=
 =?us-ascii?Q?srQdPPb2EyXr8EdFg1lLQeajaHpL/hzonflVe13sKLFzfNpodfnJHhC4jDB2?=
 =?us-ascii?Q?VZLZflmyNjvyFt1OAmmjsMVJjJF0xIOBDzPgiI4qTS7wBEp/UK2FvLVI375y?=
 =?us-ascii?Q?ohxO7oV2fpxCQnIZRGRNFSEokYkbd+KfPkUjSgSsp7DYcalACMW+Qh6PMd2H?=
 =?us-ascii?Q?VdQhol4kbsKvgX16Mmh4AXAL8YKE3t8J6aZ+R1m5MfX9PC2MJt/sXRGQzUPS?=
 =?us-ascii?Q?cUO5pdG7Ht7yAXUdDziyL0ggid2y967/W1SlJIwlPCX/+Hb2Zb937O98ZvuG?=
 =?us-ascii?Q?r0uDPhwRySvhuZtxE322JzpKvnqzJ1yH6iEK5nzHJ9gWKBLGb3X+XvMHy/90?=
 =?us-ascii?Q?cDfFftpWdzQa4U3HvzTlEnSGwlgrEKI0ICyH3rmkVI74ygApEGIZ9vzLlCmw?=
 =?us-ascii?Q?3GYA7ivvvgxtbVxwcAzI/6/UgEwUklchlyhXn9KlCHm/NNDx34vbvCjt3mjs?=
 =?us-ascii?Q?WU08rRSkP3W/CHoBa7CgoY9zshLHBjDnSZ05h3mvS76g55eOde0YqfM37vhE?=
 =?us-ascii?Q?4Oxgw/oEgdg8LwdtCZlZNN0T7pL2VqNfRdtEMQ8fni2dnZItOzXFY8/PD+32?=
 =?us-ascii?Q?2cOz7n3ImE3lUaIoBIF67gfY1Y+ADoXvNOF8GFOBN0togywiS+XfM53gcEzv?=
 =?us-ascii?Q?LFvo3PmapbrpYds68mZ8QLhE4pWg4zOYcD8tY0NWFfdsd66qbVNttdcYCl3z?=
 =?us-ascii?Q?FwFS29cQJ9QDsKBtKDDmRUzDgH9eUQZSJOM7Wg12MzHOrQuD7cjrkOXWWozD?=
 =?us-ascii?Q?PvkAvwQOZNOWveE0go+FMEivr3noHZIFblSjx8hBxVp/ihbVhBM6gsGw/ewa?=
 =?us-ascii?Q?JXEjPx88PQ1WemJN8SJwe3Or6jl+Pz0ahkQRHO7oscLGVaJklS/ZwyajtStG?=
 =?us-ascii?Q?3YClXUOjnWpgjQx+VgHUlklsY+7UTHy7QsCerjT0ejHllr8F7oYgt9TkYGRI?=
 =?us-ascii?Q?AneYI7TkzkDWvS0w7QyFYCkl+cH3rSYJ4Z/8/duFPceBSzx/BV6KxE/zUH6v?=
 =?us-ascii?Q?b7HjFxCryPeb8J0G/Arm8IMPswh156RcR3GA6YTzy8lp1sYLNx1Al/i7kDz8?=
 =?us-ascii?Q?VMj9l0OJVFKrCUezfKc0MJ5H33TBAPN+jkd7rS1EtV5/RZ54OVbEK9Ue4OES?=
 =?us-ascii?Q?TbcQnOiko7QgfolVQyDls3OFeCz3QHKBYaaSjTXQAituRaGOT03SjWgUfcbe?=
 =?us-ascii?Q?4IOxdEp2YfePHOrsuf51NkuazYkkI6AKOgyrSJPA?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: nH4iLnVmBmSi7Uha1i5/Ibo4ZnvJqaqwbM29i/CmgCIl0OJqstpmdWeTFH66y9/8MzOnJw2w5cC7CfhcuSdc1/HTm5Efe7sdRQEzEhXgDpGZLuJRYojPEf76kxkJYsD6bdlQMR5fEm1gsSPUCqu3hCQb0S1oXHnSJ8sjIz3923c98ZfHgrJeoUedhsWnkyqtsCQxpPaeJW0ft3izkwoMEs/80a36Xt3R9CnlK6Dc6VAcwnxtveqUjvemJK/8P1ceaELtIfPPOSS2TUOO/1FGuqWnpZkxCiXFEr3wBPzQPsrNXIv/DARVbul65+G8LnZWu+sJo7pDTY3AYPg1Ov9c7dgDShx23sR99xEs48i/VG6FP7n0VgqJllgkmVHzp/KkD0OOIdzYnJeFmPaCxjCmIZlpXQlp0rvoG3nt9ayQgn48UhWPFHIXTRdiVhScXbuYJ/oPcjJ7lbcCquzwwj3sFjChBxpT0sUShtAvb4t3V2ebd7UKVQkpTCU91e0NQKOwsH1WNqL5NHjfCBmmWdKcnnqrs3T5dCFNbnIFDmAlyJKkthwSml8312hiCsOeojyZmdSijHNYLg/fHScrV+zy6MO/rBBddTjhnO+UMWtZyyg=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a48fde96-5c78-4eb8-5d88-08dce3b8a355
X-MS-Exchange-CrossTenant-AuthSource: LV8PR10MB7920.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Oct 2024 14:35:33.5228 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kR06VVvnm30CO6dzkG5v+syPSFZW08UKpBDtfedA66wnFUj4AQKd6OzN2ReZVKaQdk1+/wyUpSoPGJMZBPEpuQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR10MB4841
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.62.30
 definitions=2024-10-03_06,2024-10-03_01,2024-09-30_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 phishscore=0
 malwarescore=0 mlxscore=0 spamscore=0 suspectscore=0 adultscore=0
 bulkscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2408220000 definitions=main-2410030106
X-Proofpoint-ORIG-GUID: S4H0BVdfkbNsM_nxdAYCa5O-2L1OHou3
X-Proofpoint-GUID: S4H0BVdfkbNsM_nxdAYCa5O-2L1OHou3
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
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
 Sergii Dmytruk <sergii.dmytruk@3mdeb.com>, grub-devel@gnu.org,
 trenchboot-devel@googlegroups.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gTW9uLCBTZXAgMjMsIDIwMjQgYXQgMDk6NTY6MjJBTSAtMDcwMCwgcm9zcy5waGlsaXBzb24g
dmlhIHRyZW5jaGJvb3QtZGV2ZWwgd3JvdGU6Cj4gT24gOS8yMi8yNCAxMDoxNyBBTSwgU2VyZ2lp
IERteXRydWsgd3JvdGU6Cj4gPiBGcm9tOiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFj
bGUuY29tPgo+ID4KPiA+IFRoaXMgZml4ZXMgbmFtaW5nIGluY29uc2lzdGVuY3kgdGhhdCBnb2Vz
IGFnYWluc3QgY29kaW5nIHN0eWxlIGFzIHdlbGwKPiA+IGFzIGhlbHBzIHRvIGF2b2lkIHBvdGVu
dGlhbCBjb25mbGljdHMgYW5kIGNvbmZ1c2lvbi4KPiA+Cj4gPiBTaWduZWQtb2ZmLWJ5OiBEYW5p
ZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgo+ID4gU2lnbmVkLW9mZi1ieTogU2Vy
Z2lpIERteXRydWsgPHNlcmdpaS5kbXl0cnVrQDNtZGViLmNvbT4KPgo+IFJldmlld2VkLWJ5OiBS
b3NzIFBoaWxpcHNvbiA8cm9zcy5waGlsaXBzb25Ab3JhY2xlLmNvbT4KClJldmlld2VkLWJ5OiBE
YW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgoKRGFuaWVsCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcg
bGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi1kZXZlbAo=
