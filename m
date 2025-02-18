Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 25205C021AA
	for <grub-devel@archiver.kernel.org>; Tue, 18 Feb 2025 18:03:42 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tkRw6-0002lx-2l; Tue, 18 Feb 2025 13:03:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRvu-0002Wc-3A
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:02:58 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRvs-000538-F8
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:02:57 -0500
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51IGMWZV004619
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:02:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=11CzhYqFQW8VWhNXJF
 S+hFrgfpctBkKAHUzcwQdHZes=; b=l6tjbzL3+4J37x+B2feB00Pdc0gjixGQuQ
 FhLE7hstD6UasoNWfg2GhuO3mW4YEJL9C+mxdSOvcKCmq8KzzgRjLCGVanHO2ysX
 ycyPnwoHZc1h5hKqYHy2k/incwnssQouQPZ8FKMPGnt8nMai6Dqotiy8UYtXaGeV
 JpsVgispK+sO9eB7zLsJpjbksBMqt97vdid8wZPSt/mWkK3bNyjwGh/VEhu1fOD1
 1B0hMhJK0PdZoFf/e9aN674Pl8sSZ4FyhVV4xshsRaYmMvL4rtBMg6ZBGH2lDxWX
 v6Cd7gQsldtePOoeLtSwRGSOgrAlTRRazajZGk/LLvkEtfwQCZKw==
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 44tjybyg3n-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:02:55 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 51IHfpNl028343
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:02:54 GMT
Received: from nam10-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam10lp2041.outbound.protection.outlook.com [104.47.58.41])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 44thc95w6d-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:02:54 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BIg24uB0KubxXnS21YExUex1t0Fuyf/6pph+A33UZL2s8nmv3a6VJulBgUrozBsk+gS1sRnAiGo351Fg2K5G/c6zev4jmXTT14Mm63NunDq/y+Km0S/uWtJAH4WK7ks62pzHv532ZdJtRQEV2qf3E8g2H4Q6RDDR9cMmzC45ofCQDhQHsik/IRT6QLuTVDOaK61njjYB4O58eldfkgR3Qetpy2fGM/b2exnRyc9zGkHMUymfEe34L3YM7RrK5o9PGg3iUfreVRXzlUyEY1fira+o6ikmWX6BBjIYi/bH5u+vobXCVWiapT9uU3zxqHYc1xTKQgVCqBOZyLoMkVibJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=11CzhYqFQW8VWhNXJFS+hFrgfpctBkKAHUzcwQdHZes=;
 b=aRh4I+1dbbXlYFtfKkCq/ECt+VRxAB0lY3D41yEy+8bPvUxtTpdEud7A/xVYfcznx/g4t2ZEB7NMXUjDNT4GFvTcnW8jos0zXpVXAhr9ak9hD8UvO4wPVcrs2VnqLeC9HssKQO56eefROTDRcLWwKNe7mBKy7/UvfZXnAbcRdTU26R1SlR4V40+qt531Ewt8sSS5apZxShqKswO1+xL+ne7n4a4vunwhOEHJnvH3G6kYVslvp+Xz770UHeKwiEMVanf9vx2Ui87h687A6wA6pt2bFeo8uhRctYuS0vZ6uHPZulTYI/27ASsra5OGs4GiNSwrE3656kAyTWdkhibnqg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=11CzhYqFQW8VWhNXJFS+hFrgfpctBkKAHUzcwQdHZes=;
 b=Q2vEHGCqp/kGnzsePe36HHWdU5SZUTpk4Kr9LDY6xvDZF9mw+GyGVYra4zZQKhyxfuJ+m1AWNi8qDlHANx+cATWofmir51vYeOQ0lExUfo4KWFIglzzVUtttmbhoZtTZnKNM/yJKRdBqBkkiCYVGEK57iJ34y22ZfpHsgG/GPB8=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by IA1PR10MB6267.namprd10.prod.outlook.com (2603:10b6:208:3a1::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8445.16; Tue, 18 Feb
 2025 18:02:52 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8445.019; Tue, 18 Feb 2025
 18:02:52 +0000
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 27/73] script/execute: Limit the recursion depth
Date: Tue, 18 Feb 2025 19:00:33 +0100
Message-Id: <20250218180119.16617-27-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
X-ClientProxiedBy: WA2P291CA0033.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1f::13) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|IA1PR10MB6267:EE_
X-MS-Office365-Filtering-Correlation-Id: 7c9797f2-de89-4faa-b024-08dd50467666
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?B4zCOsv5befGY+ifU7JZRI/BGndaO2lslgl/V1D2RvW4TzrcDZnQPxzk4x9Q?=
 =?us-ascii?Q?WqcpMgaaiysi7vWfSqmnwtRHMMOcXthB0AZ+qh9mPyLIutQ2MGX6jPZcpCWn?=
 =?us-ascii?Q?i69N85XPnGrdt9SArqNy47ACX4hntLnBv4moiKiu6bed3+tSuRo9lcSRgaRn?=
 =?us-ascii?Q?Fi+6ZuSsjXt0d8dLapzNxHkAwPpTNdzfPMsBjvS4Xp3XCAzqE4Uzk3wTTzjX?=
 =?us-ascii?Q?vajU1lY0cQVPHJkYzZQsAzao3s8lLIrYzOKH3B/yvPYAhNwQQskreVVC5G+E?=
 =?us-ascii?Q?2wj345KO6heeKPvsxudy0Iu49dXp4PXLnHQQBezYh6NCgh4RhP7PQ2D62zuR?=
 =?us-ascii?Q?6h0O2FJSl5xmj1nMmV/CjLbIF9eqv24RF7SBmIFJwIo4Dv3mBEJ7aRnYuiK+?=
 =?us-ascii?Q?fkU6VXjL5LtItcVZvG++vnMAMsJ9ILukCRgoLWZIGXa00+KQF9Or1Kof3TBp?=
 =?us-ascii?Q?PHLpO/EIcENX9yltaj/xX+XkUv1Zr1XIbmlwnH1tE/UOOpV9eO0/nPFIxgSw?=
 =?us-ascii?Q?bvDzC2HwGDNXCjP8e9TA+yhirnmaBzaPi/BcJbKgEXhHO80YvwkNdbHCtjyJ?=
 =?us-ascii?Q?RpzWQQXdkBHU2P2QsVSSoVruH5+O1nJkijwpmUyZj7HMOzmMqBtdMQFL5vuz?=
 =?us-ascii?Q?oY6qL8EjeWZPfAj5PgPLyQ3MNeqfyyUMCBDPVb6zeGtOPOJ6awiY8Hb/W8dx?=
 =?us-ascii?Q?aQzZsUj75gBg38G0Xqx15gKgrqT5dBkBVGgJGWGz5bF+LvKfSAbBd9vUTHId?=
 =?us-ascii?Q?nt4lp7b2tbe/ouhF9OarKqM0khSNJEy8+RMVdx4JGFRsBQgwgOsIUcpqn5tA?=
 =?us-ascii?Q?68rLp3nGpsIew4ntQSSDTfburW/0QL9LTLhXq3OsNzlTyiPdAqUfGF/4Xqyz?=
 =?us-ascii?Q?sI7DOVP3nL/kv9FuiUxv5a8VlJ25ox4BPHiBTFKg0Dw5ECMIe4qCLfy1C0Ls?=
 =?us-ascii?Q?hHh7HN9RN6e5k9WqYWj4hhhr4YM5ALXmhY5TZt5A/BaMDLQHJ8cK8S1m8f7h?=
 =?us-ascii?Q?OmpnBwaz44CXztGdv49bGLhQGOP8DvOq3ZcUv2Q3vhy+RWu/S0vsWnD0s5c1?=
 =?us-ascii?Q?Vyp+tFBqQBdKUZZJecxtvRR6E9rI0cdGi7fkFHf1XGvibZnV+Ka9S3InwYFo?=
 =?us-ascii?Q?iDxjQ6+QvkD6BalrMHO4bvUpagpx2mjHDNwOSwOe6+I+d0U+g19Ce6Cd834c?=
 =?us-ascii?Q?kr2d2db5WsIVX8puQv16JyGKwwceBwOXfj5i55YmBwdtv3uvQxIzXbWcPImJ?=
 =?us-ascii?Q?vQ/Lrz+Vai9bQ0BhaQo5o8Albu7f2xMErYLRFC1GYBhVdLSbw+o6n3VnWna/?=
 =?us-ascii?Q?KildsEeov9LfbfV5H3W54SUWsm4iSTvAO6rNKQ/KM/sGbzhJtRtcGNmbtzsN?=
 =?us-ascii?Q?6wGeP2j+tKKnxwo3WcnANu1FdQee?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?V9MDX8zxnh8YBqe60q1LD2gDtUeZSlQv6ovWBSm2FyTKUgMjYoqiDAqIPtnt?=
 =?us-ascii?Q?RRcxu6lIyxxRzoWQY1+6qQYZZKw19ZGBV9RcRDtfEuLP0IvlcKPD8wlYTzSs?=
 =?us-ascii?Q?Wi5QkQq5I58KIzcqzkcpMAPslXcZp3T5Vtp39WyPUYIxxChhNWhCvx+zdQxI?=
 =?us-ascii?Q?uuW7IMwZsg2XUwbpSPmJWshGDP6GbjH9LzCpjeUOSSFbuGkRnWyiJ9lDpiU2?=
 =?us-ascii?Q?cNhWeJXK72gX/SBk+553WliAQ96GrQoMlbK8xqqKqwrr1WdBEBYu7KXxukbm?=
 =?us-ascii?Q?qn+1jBMLVyVj4k8PAd/2LpBfBnxUrKkXX+aazPBPDM8GiTY5MaQlDoE7J6nO?=
 =?us-ascii?Q?abGd6AmSCL7I7XIb4ScCShSLg4nt/WaeqDmNc4jKBjZiyEWit9LBt+Chgnqn?=
 =?us-ascii?Q?5t0Ni2XpP6h1zKUCjwbzpDip48Uu86wdccs5tM5054viV01EwA0wTyBhs9XB?=
 =?us-ascii?Q?sB9sh9fXSO2cq6DSLeYvWGAYeY/F8pEEwCcstq9kin/CsPnwWgFovI4ZbUNI?=
 =?us-ascii?Q?Xi9ySWG5xzDYlgvP0fgwTnQcG+kF/bMVWTVXuMmb7EFpT0QkbjZb9JAl96nx?=
 =?us-ascii?Q?ynT7oYwG0veoEt42qjc/zgnyKN6OkztyOUPw/LzReTWi79z0LiWPd7OhpXKZ?=
 =?us-ascii?Q?cFsKCPZJlDmBvZ3Bel3G0HYAoTtXah9DM/TMxcHnexMLBll0guP19CoF9ZMm?=
 =?us-ascii?Q?/srmsafW0uwHaCNqrjvClG7vFo5XjTcIUcrunNkP4u+T+hM+XiEQ1jjG4rXU?=
 =?us-ascii?Q?rJxlRy5I818CzAjQUdSJptkY4v34s03rqxcoFadLHiCPAX21KLTNUqOn7Slx?=
 =?us-ascii?Q?8NOf5GAgthGB75jLelXcj6Rrxzcs5dB3mAvFkrKan4yRDYN+Nmv4S993DOYZ?=
 =?us-ascii?Q?GB1YHSfSYf5Kcl7mo92QFcMoBYVJrkIMeRJ8ohlNq5ImIOXCB9vuCdScRlpo?=
 =?us-ascii?Q?GZInsRSeMvGC0Y3APysrIHfCTPb4sI88BaG9Qazpsru6BANEqMGVaV0bnfzc?=
 =?us-ascii?Q?XXvpzW9ePZjIrC3TEHv8dIxBiu1H6aeWLbAymvcdpXGZYYKV/35d9xbMPcRN?=
 =?us-ascii?Q?eC8chDV0AwO5uwrRIq5/f/NfPT/QgZoYx7jACEWJhfAZtqy114cWRfQ4pily?=
 =?us-ascii?Q?SQ5aIDor+1H1qClatpf/G+MbCskZJ5zBvXnLRkCxeZNleyIbN1eaSMLxVynQ?=
 =?us-ascii?Q?1oN3up6A1kd6m56C0Pg/IMnbcX6NYIS52hJnlddMRrczCEmzCorHPLkonW4H?=
 =?us-ascii?Q?OHyCRGO1YnxSYBQ+JkE2dQUhsGzPGrLj7ceST/+9g0QRpyQP2hUMeMOvh0Jp?=
 =?us-ascii?Q?aRDBAes65eoGulffU8wiZuyliA/juZ8AINwox3HOUEA6ZvBW9DYBaDZMJh8E?=
 =?us-ascii?Q?Qlvfc5hAsy/W9vtKOGt+xDyC0fFzc4Yl9XeIj+la8I5QP3G36u2dSPnPhkZ5?=
 =?us-ascii?Q?SSSVFBmd71k39JgJ+Wu53EuQXt1QUlClEvIK/jsAOeF1hJuYn7Vj5gzeDahT?=
 =?us-ascii?Q?HO9teO7LFmLG71x0gE5iOJxAXfhqU48r6hCVDlHSZ7GB02MYM+dp5ne1mD2N?=
 =?us-ascii?Q?EkQy99zvkJ+eGZLIrwLhCUztXx1mwU8xJDIp5CZIWfl6bnhDEIYG+BR1F/6y?=
 =?us-ascii?Q?mw=3D=3D?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: hl+7AeuDmI/xzmH5jie39CiIlj4IDTT7BHeOX2vqOgHsXW7hFeBC907SW0ZVHKEU1Lo64w8hqVX2m1LMSbP2yqUzXXgBADKn4Qz1nLlMINC/CVLAWlDMwJVgMaBVDpEGJRiXXYJNNNIsPE4m8NocrtkvNB2hXVyLQxkaoS0f4jysXYUWop3M+UN8S4kylpisOgKavYV5eoKzAKPGjcVOrEDpxIuibHar/j0hmaUgsk4GSeGs9JgagLrcULMUdAF/bqlqrSNxlfz5DAIpXT5lZanBwBfmdFRqDZkPPTEFrjMYhSoxCD0G5jWixg+oqti3b2lCdy7Uxz91wLaTAewCSfmTvsSnuqBr22hppKJn+uokAkhtraKTGBdiM17sPvZnvgYfIPEE3iD6I8P5FwB1GdxX/v2ouDD8Ko1w/95PcT/gsMSFArOuziPCL8j1bqiWfcbR7q7tdsQIi9zI4Z7BiYbl0O/vAiUuJTox0Ek3VOQTp+7WzBWSyNatJCyHKBRJHhHdUbPlpeEi+4raybcTFqlxsPuUX3Rv9NP65871/6BqGkReWIJOX4sdEPdNbUQ06rcftbua5DKcQ6kqhz6kWgcyghKJSbkbOlAfcKpNC1s=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7c9797f2-de89-4faa-b024-08dd50467666
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Feb 2025 18:02:52.1485 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: n5f3QOmUWO1bXuDZsx0Wfwv15+b5tDOjSr2i4yCMfnXYqJQfjbE58jSJa2YZOsVobnlLE+GgRm4SJFmeIph8gQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR10MB6267
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-18_08,2025-02-18_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 mlxlogscore=999
 suspectscore=0 phishscore=0 mlxscore=0 bulkscore=0 malwarescore=0
 adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2501170000 definitions=main-2502180127
X-Proofpoint-GUID: fS_hI80rfDJHz9dU-Z-xfUrq5fOZpEbQ
X-Proofpoint-ORIG-GUID: fS_hI80rfDJHz9dU-Z-xfUrq5fOZpEbQ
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

RnJvbTogQiBIb3JuIDxiQGhvcm4udWs+CgpJZiB1bmJvdW5kZWQgcmVjdXJzaW9uIGlzIGFsbG93
ZWQgaXQgYmVjb21lcyBwb3NzaWJsZSB0byBjb2xsaWRlIHRoZQpzdGFjayB3aXRoIHRoZSBoZWFw
LiBBcyBVRUZJIGZpcm13YXJlIG9mdGVuIGxhY2tzIGd1YXJkIHBhZ2VzIHRoaXMKYmVjb21lcyBh
biBleHBsb2l0YWJsZSBpc3N1ZSBhcyBpdCBpcyBwb3NzaWJsZSBpbiBzb21lIGNhc2VzIHRvIGRv
CmEgY29udHJvbGxlZCBvdmVyd3JpdGUgb2YgYSBzZWN0aW9uIG9mIHRoaXMgaGVhcCByZWdpb24g
d2l0aAphcmJpdHJhcnkgZGF0YS4KClJlcG9ydGVkLWJ5OiBCIEhvcm4gPGJAaG9ybi51az4KU2ln
bmVkLW9mZi1ieTogQiBIb3JuIDxiQGhvcm4udWs+ClJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIg
PGRhbmllbC5raXBlckBvcmFjbGUuY29tPgotLS0KIGdydWItY29yZS9zY3JpcHQvZXhlY3V0ZS5j
IHwgMTQgKysrKysrKysrKysrKysKIDEgZmlsZSBjaGFuZ2VkLCAxNCBpbnNlcnRpb25zKCspCgpk
aWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL3NjcmlwdC9leGVjdXRlLmMgYi9ncnViLWNvcmUvc2NyaXB0
L2V4ZWN1dGUuYwppbmRleCAxNGZmMDkwOTQuLmUxNDUwZjQ1ZCAxMDA2NDQKLS0tIGEvZ3J1Yi1j
b3JlL3NjcmlwdC9leGVjdXRlLmMKKysrIGIvZ3J1Yi1jb3JlL3NjcmlwdC9leGVjdXRlLmMKQEAg
LTMzLDEwICszMywxOCBAQAogICAgaXMgc2l6ZW9mIChpbnQpICogMywgYW5kIG9uZSBleHRyYSBm
b3IgYSBwb3NzaWJsZSAtdmUgc2lnbi4gICovCiAjZGVmaW5lIEVSUk5PX0RJR0lUU19NQVggIChz
aXplb2YgKGludCkgKiAzICsgMSkKIAorLyoKKyAqIEEgbGltaXQgb24gcmVjdXJzaW9uLCB0byBh
dm9pZCBjb2xsaWRpbmcgd2l0aCB0aGUgaGVhcC4gVUVGSSBkZWZpbmVzIGEgYmFzZWxpbmUKKyAq
IHN0YWNrIHNpemUgb2YgMTI4IEtpQi4gU28sIGFzc3VtaW5nIGF0IG1vc3QgMS0yIEtpQiBwZXIg
aXRlcmF0aW9uIHRoaXMgc2hvdWxkCisgKiBrZWVwIHVzIHNhZmUuCisgKi8KKyNkZWZpbmUgTUFY
X1JFQ1VSU0lPTl9ERVBUSCA2NAorCiBzdGF0aWMgdW5zaWduZWQgbG9uZyBpc19jb250aW51ZTsK
IHN0YXRpYyB1bnNpZ25lZCBsb25nIGFjdGl2ZV9sb29wczsKIHN0YXRpYyB1bnNpZ25lZCBsb25n
IGFjdGl2ZV9icmVha3M7CiBzdGF0aWMgdW5zaWduZWQgbG9uZyBmdW5jdGlvbl9yZXR1cm47Citz
dGF0aWMgdW5zaWduZWQgbG9uZyByZWN1cnNpb25fZGVwdGg7CiAKICNkZWZpbmUgR1JVQl9TQ1JJ
UFRfU0NPUEVfTUFMTE9DRUQgICAgICAxCiAjZGVmaW5lIEdSVUJfU0NSSVBUX1NDT1BFX0FSR1Nf
TUFMTE9DRUQgMgpAQCAtODE2LDcgKzgyNCwxMyBAQCBncnViX3NjcmlwdF9leGVjdXRlX2NtZCAo
c3RydWN0IGdydWJfc2NyaXB0X2NtZCAqY21kKQogICBpZiAoY21kID09IDApCiAgICAgcmV0dXJu
IDA7CiAKKyAgcmVjdXJzaW9uX2RlcHRoKys7CisKKyAgaWYgKHJlY3Vyc2lvbl9kZXB0aCA+PSBN
QVhfUkVDVVJTSU9OX0RFUFRIKQorICAgIHJldHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9SRUNV
UlNJT05fREVQVEgsIE5fKCJtYXhpbXVtIHJlY3Vyc2lvbiBkZXB0aCBleGNlZWRlZCIpKTsKKwog
ICByZXQgPSBjbWQtPmV4ZWMgKGNtZCk7CisgIHJlY3Vyc2lvbl9kZXB0aC0tOwogCiAgIGdydWJf
c25wcmludGYgKGVycm5vYnVmLCBzaXplb2YgKGVycm5vYnVmKSwgIiVkIiwgcmV0KTsKICAgZ3J1
Yl9lbnZfc2V0ICgiPyIsIGVycm5vYnVmKTsKLS0gCjIuMTEuMAoKCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0Ckdy
dWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9n
cnViLWRldmVsCg==
