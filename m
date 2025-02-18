Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6639DC021AD
	for <grub-devel@archiver.kernel.org>; Tue, 18 Feb 2025 18:01:58 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tkRub-0007QT-6l; Tue, 18 Feb 2025 13:01:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRuZ-0007PE-QL
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:01:35 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRuY-0004qi-4t
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:01:35 -0500
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51IGMVrm021179
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:01:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=ESsjTnFkkPaH9Wxce4
 xhCUq831yzG5hquXIdVR0kOQE=; b=IPyk7bkZhApZyoIV5rZnkj0Pe+CnWKmjTS
 flOnj9L5adhXice03+rk5CfavFcjoQUtfbMCNR9YM/4knWKmrMntKPykokNtNiWR
 DPgdgb/VhzKEsTgUd1jrkbBNnZW4hbAAv7PR5FJM4+MmGT0E1uV/vXBossKrTIYI
 cqryDlqa4Pkyvj2yJCXxVxCBspSZhgyrWZ0TimdnJzjBezr1Als76lnF9imqwofI
 p64+5CzVenMkSRjBhbpfY9/piX4Adeyy7Xm1yLcxNBapBFkBR/Jss75s/K3SVB/N
 sfRY4RCYfBp2/Gp3KEm3vjIsSw6lzGKcGgIi94uUeIDH7OSMh02g==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 44vw5agbrc-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:01:32 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 51IHZ8FS024810
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:01:31 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2049.outbound.protection.outlook.com [104.47.55.49])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 44thc9chk3-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:01:31 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bKvhBvGbDzwCRAL+7sjKXhIu6rvHp80J52aYXuyvM1rnnJMJr64ox5C8gM/NV7ODrAf00P7H/Vs5sozV439xC3/+ez+PuE68314805vNeW2+rVdHBsYNLqJTJbD6ogbdiHGRHcHrC6hHtXEGt9XFbMdZdVyTDuQUYg7kMgPYhawOjeTE8cMwIIsqidgjijsDheNUet2JwJEzX/VTBJ40u2Hr5bdClZYONqVPyBeM32AoyBPpvROb8QD59qxwC8b8uHJKprC/qd9cPfb6ya0JunM2qWYO7aMtkhF53kChuqPDuKc8hf2KuD/49B8vjYlIK3tmVtQcjZeZKkzuv2+vQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ESsjTnFkkPaH9Wxce4xhCUq831yzG5hquXIdVR0kOQE=;
 b=iXlTbtNscl79fP43j07i2PZNRHICfAmAjIbisN9ZHP51nYJI09uFTX98bxjQeDDqTCion9yEwxGU7H8kjP/dO63qBgon0UrjGVYO/SJQiQmRL4faQIIIAqkZT8d13PqYV+u7inIRgKDk6ueWglDwLXwBojUj7p5da1cQBO2amBfuiKsu09Rycq1LwacKnGU71AT7+wVrA+F0NUW9tqgvTUPnOskWZGi7ANmeBcuDC9s/V1PuyxeDYyEak+DU06P3G1rsOhp4LH7dyDizL3ZqrrCrk4Nz18YZn2hDG7uNvQ3Y4wfycjj5S3WQS2knPRymjXkI6ta2aRDZ67VVB79SFA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ESsjTnFkkPaH9Wxce4xhCUq831yzG5hquXIdVR0kOQE=;
 b=g2pve6R6qUvObo6rB8fK5YWHqGRvOWBHVOoLG8Q8lcXGYJeztvszkUtASFuyZRWH5nbbFDGbQGmuv1QmdQpzqFQQ6iiueeIqz2ywLvo13RS0kmE9fP3M2EsnG16qQtu9xwTcUp5IA2S0Qrorz6pw3TbiJ7Eqbe8AheIPepYZ31s=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by IA1PR10MB6097.namprd10.prod.outlook.com (2603:10b6:208:3ae::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8445.20; Tue, 18 Feb
 2025 18:01:28 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8445.019; Tue, 18 Feb 2025
 18:01:28 +0000
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 02/73] fs/ufs: Fix a heap OOB write
Date: Tue, 18 Feb 2025 19:00:08 +0100
Message-Id: <20250218180119.16617-2-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
X-ClientProxiedBy: WA2P291CA0044.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1f::20) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|IA1PR10MB6097:EE_
X-MS-Office365-Filtering-Correlation-Id: 5c75da85-337d-4f51-e85b-08dd50464442
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|366016|1800799024;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?0auW5LQxFXunrBcs7AIzp5HFr/lalo2lErBEqiOZa8viN4/ufGhxtPOdLFVU?=
 =?us-ascii?Q?wzUONrX82auvd35BtT1A2N5ac7rnMCPn1V0m44BxfwaKBjphyh+CZwvZNR8b?=
 =?us-ascii?Q?ffuWRlcOErncZ+w3HqwenbIkS1k1xgNP2vIFfnjGxMxsR7JHASQ0ofycvYeu?=
 =?us-ascii?Q?Ak1oDjkpPXOk0SxMc66gzm9uX59Vzan8nqUlZ/NJTiS80oUT+QSx/gT+Jl2F?=
 =?us-ascii?Q?X8gVrK36jEkD1y5cQfwH40anbwusohHstfh7/Sz7jOzWXCKjkTKfQfyQ/rtZ?=
 =?us-ascii?Q?FnPhAmWblR3FfCXhD1ZsUtck21/+XUe1mwogx1GsZ5FzDPPfXgt6MdXNMlxp?=
 =?us-ascii?Q?4B2eAokZSpcAGEpSoom7clPoWtFcu80mlV7hCqSlXBO+YKKDp13Jf4VMDO47?=
 =?us-ascii?Q?crKzQttPMdgjQiquqM+h7Va9nIhJq6ozGO6AOwz4CfIuZxSor+LzrPBA4fKS?=
 =?us-ascii?Q?QkCetT9/s2aAjtS/DSp2qdR5lOS32l+6k3DVzCcNs5J3aPq65krCwo4FrsPz?=
 =?us-ascii?Q?3ZuoMwcsOFbn84DxRBM973Ve+r+bYDe9nqiEyPL0RDT87/VeXey0aeDr668i?=
 =?us-ascii?Q?5rs4GSvGOuxTHgU5KeOpKKbrT6IS9g72iEBsi7wRxqoBHgJBp1SL74XMWVo3?=
 =?us-ascii?Q?/Qyfw5LoIQWCzRL6mjk0WFJQL7CriP+znlrUak7TlN/U9t90kVBx4QT25GCD?=
 =?us-ascii?Q?W7Us3Hm5XtDxN6YoQmqxuBa1P3iG6qG7Smckyx5v6e1V6xrby1gLzo73biHV?=
 =?us-ascii?Q?VHteajhL1JNCRmPlxfeqpRarBeYgamBMnpFtku9CUlcGAcXmdnLl9wnp92GU?=
 =?us-ascii?Q?w0yVDqj/rbuekzrqZSr1a6U3eQ9Oym1tEvLe79ieWinVPrhaLevTHJz1g/Az?=
 =?us-ascii?Q?sjEkdifre/UZgFwryD7q7Zps7+K2inVpKWHG54IEJR8yvnW1F75zk1vOwuUR?=
 =?us-ascii?Q?C3HPdFnbk7LM3JxTd5Nuqj7A0UhOE5DYW3km9xIR39kn7JYlQblpSXwoaFOG?=
 =?us-ascii?Q?KT0U1KQSPUWeN01s7WiLX1/1aFRg1Z8upQq2YAEdULkVrsyjS9SqNwzURdpm?=
 =?us-ascii?Q?+3CekQaZ6Ytq9oNhr3On95PwygAtZr4fzTBVojRSj0V55/emgjPodgIXJ0Ke?=
 =?us-ascii?Q?O2ELdS1115XyIjUiKlzhnbRyvqvXNe/BhXp4QZZ0VzwBPaRvks31GSmXMQU3?=
 =?us-ascii?Q?RLegH257V0cpBscetuGeP75XtFXtdQhQjuMf3RkBjxRqr8PfTN7vnG6D+Aqf?=
 =?us-ascii?Q?M0wYospMp6Pw2RpVoJgfMJEFj+43R0gsO6WDsFQmOV65jYMCag/QqSRJO5zI?=
 =?us-ascii?Q?U7EC5GA7WC6OCP2e78ZOlqwewGA5HblD13ezInobx5p1GAsJzuz/2MfgTVsw?=
 =?us-ascii?Q?af7xzXNamBYgyCkmdNy5undS8cMg?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(1800799024); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?fM4pYce5Q9MZQENxV24I1zH9dgZBvhkbhmCUNCXj0RftDo0uGWDQLMc2f1S+?=
 =?us-ascii?Q?n/Mkop3j1y804YS+yP7QDGMCuPeawEl7SfI9akrwtt88ESTc2lGM3Cpigrq+?=
 =?us-ascii?Q?Z1R96TCkbYxVAYlW8+wtDeiEY3V3h8dOW0zaHxejK9tknwdDUrFxFjfV41n7?=
 =?us-ascii?Q?zPnUMw6c8rfT7gtVmpaEmwn79i7WyXfKSVL37ZlE5zlZ+7/Fk0J4xlLFZkEC?=
 =?us-ascii?Q?jJ7CAuryQCnUeptESIGrDyeJBzBtZ5cfXe17k/wr+YuVT2XUy4B36rS4prMh?=
 =?us-ascii?Q?OQTNTfNd7QkzWA0QHF0/BchHqNpAM8ytgHxBO/hpKIjyU6GD4yNXY6cU7XSi?=
 =?us-ascii?Q?GBBN4p6+pGhfBzi7doT3F2YytirhtsOrApcIT+CndubQwr65pj9he4A2YSKu?=
 =?us-ascii?Q?jOxyatNxA0nZ6PNFT6Hjwy+AOJsKSdtuFnrVarkF2u4RoB+1s2WVGyuOo2Dj?=
 =?us-ascii?Q?k9Z+9jMs5QliprtfV9939yE+m4sSA2XkV538j6MBYqaBjSN2i/r3OhAHExZo?=
 =?us-ascii?Q?8EL0o1c/AwhJ7niITf9wNAvHRWwRCpHpSLok+7ai7RNPdzhu3X4YMLtE0g0r?=
 =?us-ascii?Q?0zZUwlfUQESnqAXBPds067V4+B5END8hA/4+AB2AfkQ5tz4y8kbJ3YOlLyx9?=
 =?us-ascii?Q?9SKWZyG8bZr3ZEWwWwfDRUoqU9GT7rokCO/SI9+izMoY4sBKYrGAfPARo/+N?=
 =?us-ascii?Q?AIyCPtpnRGZp3KCFB8v3wF6oJsA6vbtTCFS2u8IrU7q55tR2rwM1HuGcdkJW?=
 =?us-ascii?Q?nd4HuX/ZzHSXELb1tfe2PywYLQg8momzkSRsiFqowxicV125g9dlt3cA7upV?=
 =?us-ascii?Q?5zuunw2bYJLgVdCFEv1d86SnFFnkrGCIYN3bufJNa+oO3O+QnlUT4KXSC7Ni?=
 =?us-ascii?Q?MXYrCQZg0nD22OKk6cuUMGyIeWvNVg9D3/FnhuNzc2yT5A46582LPxuJuBEo?=
 =?us-ascii?Q?3NclGgsT0d9bcLQjyJMn26pt/mYUXjX3xHQAhbtp6b3Cu1quPm1+GVft0ZSn?=
 =?us-ascii?Q?0AMkDeBfd+PGMTpO82ZuCaBFaq3MqKK/jQC+MkKEyJfIJ1t4tWP58+nu4uuj?=
 =?us-ascii?Q?bJte5q9641PFkhci+txozjyHm+5W1ZvmUAHytSG9xkTe8GhT6s1eJF2b00jt?=
 =?us-ascii?Q?Xe6EkucWMRgucMTsage+M9Yj2YOjiUA26+qin7RInV2EelSNbWQ/500QRDur?=
 =?us-ascii?Q?QDytAairc1TMRS2IkXC8TkCkybgoXYRTRD8zExtHwDKDcDg3hQAjClmKA2GI?=
 =?us-ascii?Q?k8g/f/1aQiMQjMj/0UlJd/htqoagASGoTubUTKLf9JW6yftHEx5CMLHAS6a6?=
 =?us-ascii?Q?UkVWNLdBTBzS4qsR7GNHEqL31JYejLYHCAACI7gP9u/ecIxhtXn6pMOzRQDb?=
 =?us-ascii?Q?ELes9FXQQoCkUxaE+pw5NBQPdXfJVKw1G9zfDHTK1o/WnkMkf2d4YLDS+lPi?=
 =?us-ascii?Q?2EUfEv08C1HOozyCLWinsxEBMAplDn+S3l7YFwOLIgqPb4xLlLfGj1rPRHs8?=
 =?us-ascii?Q?B0xYLy7uzqaXPWo0PG3T+aaqJKUkAJdJP9md/LFuUyCDqFqVU2l4e+49NpZs?=
 =?us-ascii?Q?UI4xJSGGX+eBmgccDtwguautfqWJ1xTK0lCBXb5Q?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: PRuoR8fq/VLQVyRKwpTGNZf5fD6HtKMf918x/1sZwThDofIkLSKDcaQD46boIdChrMffMmiiM+1XSYpQOipky55KcNqTmAKmaf4chSBvCMGSs7SHNpikFgDmwGohDJN4aWc55cTkhwgMB4CXLx31DgnV6HAFt0y2q95P/5PsWuKhldl8/GdknotEH7UOvSTFG45uEcEwEtgE1MawBJGA0QSgZ+RO5SEKoHN75ql1+Ci2siga48SqnUQ1Rvj5b11W1V9QwMJ1UBXXr2OHD+pXYmmTo/oCHnwPiOAQyqT2dm81KAvEbhncFuNlow4HjlTa6zeOCpYRHiPn0giBVbvIEWOkKfiJ+BV5qgvIJB0AgKS/XvazNKkPcsSGW5M3R5S+6YF3z5bpCPKqQUJSWvit9JMlwhnG2RnUD+YM+X8fAmIHJEYQuW30dVQxar7dnnNq5RiX50JkGT3ad+w4WMFHcGSaenwGq23fSyGCxMt8h8OtnXbqk5tLxtn8WgqBfVeBAVA6gvKe82dVSSgnzR//6wnQYgVY7br/evUqxFHsWKBhQ1iojYM++g0YJDqYrGdqVGOsaT2XgfYtYjQxgjSFovOSmrSv6DQ5qCGYIS88a2Q=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5c75da85-337d-4f51-e85b-08dd50464442
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Feb 2025 18:01:28.0693 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VT7z00WiVdRSrJibR2xjX/ETjFPnHiJW29DurfR1jodjzH8xkPs7qraAf22ROL4nPMXQN2oZ2k4xm81szN3zIg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR10MB6097
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-18_08,2025-02-18_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 adultscore=0 spamscore=0
 mlxlogscore=942 phishscore=0 bulkscore=0 suspectscore=0 mlxscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2501170000
 definitions=main-2502180127
X-Proofpoint-ORIG-GUID: b12-aE3nIE-T-yY96RMHoJJQ9VgdhS1_
X-Proofpoint-GUID: b12-aE3nIE-T-yY96RMHoJJQ9VgdhS1_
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

RnJvbTogQiBIb3JuIDxiQGhvcm4udWs+CgpncnViX3N0cmNweSgpIHdhcyB1c2VkIHRvIGNvcHkg
YSBzeW1saW5rIG5hbWUgZnJvbSB0aGUgZmlsZXN5c3RlbQppbWFnZSB0byBhIGhlYXAgYWxsb2Nh
dGVkIGJ1ZmZlci4gVGhpcyBsZWQgdG8gYSBPT0Igd3JpdGUgdG8gYWRqYWNlbnQKaGVhcCBhbGxv
Y2F0aW9ucy4gRml4IGJ5IHVzaW5nIGdydWJfc3RybGNweSgpLgoKRml4ZXM6IENWRS0yMDI0LTQ1
NzgxCgpSZXBvcnRlZC1ieTogQiBIb3JuIDxiQGhvcm4udWs+ClNpZ25lZC1vZmYtYnk6IEIgSG9y
biA8YkBob3JuLnVrPgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3Jh
Y2xlLmNvbT4KLS0tCiBncnViLWNvcmUvZnMvdWZzLmMgfCAyICstCiAxIGZpbGUgY2hhbmdlZCwg
MSBpbnNlcnRpb24oKyksIDEgZGVsZXRpb24oLSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvZnMv
dWZzLmMgYi9ncnViLWNvcmUvZnMvdWZzLmMKaW5kZXggYTM1NGM5MmQ5Li4wMTIzNTEwMWIgMTAw
NjQ0Ci0tLSBhL2dydWItY29yZS9mcy91ZnMuYworKysgYi9ncnViLWNvcmUvZnMvdWZzLmMKQEAg
LTQ2Myw3ICs0NjMsNyBAQCBncnViX3Vmc19sb29rdXBfc3ltbGluayAoc3RydWN0IGdydWJfdWZz
X2RhdGEgKmRhdGEsIGludCBpbm8pCiAgIC8qIENoZWNrIGFnYWluc3QgemVybyBpcyBwYXlsaW5k
cm9taWMsIG5vIG5lZWQgdG8gc3dhcC4gICovCiAgIGlmIChkYXRhLT5pbm9kZS5uYmxvY2tzID09
IDAKICAgICAgICYmIElOT0RFX1NJWkUgKGRhdGEpIDw9IHNpemVvZiAoZGF0YS0+aW5vZGUuc3lt
bGluaykpCi0gICAgZ3J1Yl9zdHJjcHkgKHN5bWxpbmssIChjaGFyICopIGRhdGEtPmlub2RlLnN5
bWxpbmspOworICAgIGdydWJfc3RybGNweSAoc3ltbGluaywgKGNoYXIgKikgZGF0YS0+aW5vZGUu
c3ltbGluaywgc3opOwogICBlbHNlCiAgICAgewogICAgICAgaWYgKGdydWJfdWZzX3JlYWRfZmls
ZSAoZGF0YSwgMCwgMCwgMCwgc3osIHN5bWxpbmspIDwgMCkKLS0gCjIuMTEuMAoKCl9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGlu
ZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9s
aXN0aW5mby9ncnViLWRldmVsCg==
