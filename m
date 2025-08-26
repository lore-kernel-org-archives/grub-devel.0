Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2A955CA0FF2
	for <grub-devel@archiver.kernel.org>; Tue, 26 Aug 2025 16:54:54 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uqwwD-0007gg-5l; Tue, 26 Aug 2025 12:54:25 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uqww7-0007gW-9w
 for grub-devel@gnu.org; Tue, 26 Aug 2025 12:54:19 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uqwvx-0006bg-7l
 for grub-devel@gnu.org; Tue, 26 Aug 2025 12:54:19 -0400
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 57QGfr9x000629;
 Tue, 26 Aug 2025 16:54:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2025-04-25; bh=phQ7p+eVrhDa7gpALD
 5BRbaHoMpCg7g5r+Nnavc9AMw=; b=l7l/erAeUpKwx6oZdw45kiX/sp7CoPL9hb
 rrnOKbFZt40rU6Ql2AyNLI9oddEK8nbMZgyhi2MTLRoCeb0OzP9N9IshV6MctCOy
 ArtvccOoiWH6goGK8ikkZ3QNbJP6cMPOyH1ZzcL5YBo1BsbN5cxyUJG4P4YhZTS2
 pz1/qY6TlHiOgBSN7IG5JSUpBoxV5I4xrF919CLZAwcVnga4mbAJG460jtCzNU9t
 RQEfPlLCQsZOBL5eZBu+ti3jpY8lZq7IoXYuss3frt1hQGZJMy9ORwz7LrGYPAT8
 /tLitriK0+MtSDCnWDuJaMq/nNfFC9dsNFVa44yRlcADkv7qB8Fw==
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 48q58s4v50-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 26 Aug 2025 16:54:01 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 57QFBDUd012211; Tue, 26 Aug 2025 16:53:54 GMT
Received: from nam10-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam10on2041.outbound.protection.outlook.com [40.107.93.41])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 48q439rnpa-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 26 Aug 2025 16:53:54 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=U3d06dDxg4q0CefxljPwJ7qScArzQvAQEXHadyTOz//D5f+SvXYdmhPSp63kSTHZDwpmFDEF/s49AGXvWSnew4wa1R+D0sb0e2B3zACxGwVdwtbWn65LCNslxrZK3ZeOmS1IqUTz+RWDL4uAYkLumyjAdcFmeKPBeMrJL5MNNkDCOO8Z7jO/QW1FEZ9zhuZF4b1xt2vxvTzaLex6bs0XauiFfV8zQ6aJV6CpAKwDBnqjNBOsT6FexFO0YQ6OIuMTeCU7wiJ+898V8lZA0Rhwu1FL5ootJ9/8PZtC7BbPm/VX6rWzLlhMQqGmsG47/P6D0wPSS8CkzOPgwShvLDlV6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=phQ7p+eVrhDa7gpALD5BRbaHoMpCg7g5r+Nnavc9AMw=;
 b=gjGq9wqbhMRSzeUdoMVJCTqfK4vkaVIwuW2VrNScyLcFwdU7U2e1ezRISiORF/9OtdqyF7vzVHROT+KKtsJ6AnM2us4jNcldMAqCCmrBCEKDcYWH97uTSeyS3T2Q1bW0I9lw2E6R52zZyYqt3lGIhZjzPZF9XDDzevkE9ZmMqS8nen2NTi84JZDXHuoy20wHukk/RYwc1Ei+Ni7p9K5oQ8TE0rAopeHClaHUzV/IFjMHW670sxNY3oEaJi42G2egfmiL5Mp8EjZk7+bEd7FEgodYTTUATlDUpGMMd23/5Waj4cW/VaF9g690+FNlNSdtsA4401a5aImwoDS+nRh7Pg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=phQ7p+eVrhDa7gpALD5BRbaHoMpCg7g5r+Nnavc9AMw=;
 b=w7ZKL6+aTt0R+1EiErVJq9dQKuulsmFntl2Vd4my3OO7VwbfYMrNTMut0UL/l9Toc1wKVPbl0lVeqaSfUNnF0poPQfRmL/SVcgtvohF15MqXaFtWnO3eKFz/thTZtgiZoQDdDltGxKzL4tXJNfPeEqizaO01h1B6syj+2hv6UJU=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by DS7PR10MB5997.namprd10.prod.outlook.com (2603:10b6:8:9f::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9052.21; Tue, 26 Aug
 2025 16:53:52 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b%4]) with mapi id 15.20.9031.023; Tue, 26 Aug 2025
 16:53:52 +0000
Date: Tue, 26 Aug 2025 18:53:46 +0200
To: Andrew Hamilton <adhamilt@gmail.com>
Subject: Re: [PATCH v4 1/2] datetime: Support dates outside of 1901..2038 range
Message-ID: <aK3mmoOm7WSpths7@tomti.i.net-space.pl>
References: <20250826031738.86977-1-adhamilt@gmail.com>
 <20250826031738.86977-2-adhamilt@gmail.com>
 <aK3NXSnGNzsbY0PG@tomti.i.net-space.pl>
 <CA+04=DaXfXQc3wWN1oxrHqZ_oCH_ZPh+QtYWivuwofH5S20rAw@mail.gmail.com>
Content-Disposition: inline
In-Reply-To: <CA+04=DaXfXQc3wWN1oxrHqZ_oCH_ZPh+QtYWivuwofH5S20rAw@mail.gmail.com>
X-ClientProxiedBy: WA0P291CA0024.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1::26) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|DS7PR10MB5997:EE_
X-MS-Office365-Filtering-Correlation-Id: 266bf9f7-844a-403f-b45a-08dde4c122be
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?eBgi9kmHwHr9RBuYK3berL/m8Tn2+kaVm/jK6fJZMPA9EU2E7Mv4hLMy1/A9?=
 =?us-ascii?Q?IzHtABw+Cm58kVQSFjLrpes7IagtiHnCGnlrp8SVmAmiXf7N4ACZwLukruXC?=
 =?us-ascii?Q?HfUZp9IskE16zwtHp/3UCxUfL4dhy1yne0l175XENgqFZCJ2qYg1sW96DI2K?=
 =?us-ascii?Q?x0tdZCjtlpBFiJRzwd/O3eXaOPpYM4Azy+bbzVKiOMJ2wIjIKEmIGVgttSZR?=
 =?us-ascii?Q?UjGiEEWT2RLEE8V2WHLfmqzAKjICVCmZR47JgLNVVJ3pMurJcYzFHETFSlE6?=
 =?us-ascii?Q?d+pYQbTyolMSBIGTAk5sm5QFBeppiRJuBXdfop66nlchu1OxyS1PvYfuK33O?=
 =?us-ascii?Q?AndAiKhx4lYRFLIW3ZeXGLROYUWxdcLns+Nhf/4/gg7fyZkuH3BfinOvi2JT?=
 =?us-ascii?Q?Gy9GLx1VOiia0xjs+yhwTXtwdbGf8ViG49VO6Q4GWntBhPkADlKn4HAcXAL7?=
 =?us-ascii?Q?NZcJOBNoZDy5raz5LomtkWfVrgUyOeEaQ3grOD75SeT9JXSdjNoRPPn2+s30?=
 =?us-ascii?Q?g7AJrvtTGvPOuODjab7glB3gSNeYEjOePvmKdqV0WLC4tpF4f4SDJIfbnJKz?=
 =?us-ascii?Q?nqo4PAZ7MHHlHEgEd4K+YCO+U8e/q1YJpsD51ZzZQGk4BTuw89f/AA6JQJI8?=
 =?us-ascii?Q?9kY8RwROGeX7NBwZhvx9rjsIgQPAjGUYvuLlnBDdcAX/eLqpA4qmb/gyUL4F?=
 =?us-ascii?Q?2OKJT/hfyYb+waTRZHEYdcqZ4mziR03JPKNek7zWfRbh72rFMOk5o179bdh/?=
 =?us-ascii?Q?h/RvjSfWXBTh22vQAuVoYooQ1h5OO3kEZQQNjKlYmH9DT3aAL+UdVNTGw0zI?=
 =?us-ascii?Q?ZgaWmBhgGnIkb+4i8cmpH/qH2RWIY8cZKtZ6gEqAYUoY4n9k9XEQLFM9sp/M?=
 =?us-ascii?Q?2AyymHznwVGtUWahNHm1fPAI4fdJVrWPWh1ZarZkua2BvdspX1ErjKwQjG6o?=
 =?us-ascii?Q?mQGVAAXmAHje8RQzY3MpVqiySPNNNIt72m6e4x9SRhWoDX5CTm5CIj4DFPvg?=
 =?us-ascii?Q?Aruo/OT2UEEYrLvDwYnebEp3vLNz3B/y2MOHvIbR/UXs+b2iwAlIIROoki3q?=
 =?us-ascii?Q?lGqLccLf1TJBfHnScGCpV6dKPGST4Faddg+mPXKgvsW6u7DCTOAfLDh77yEX?=
 =?us-ascii?Q?riRJSFZJJFoBw0y2riGzkvUkGkZr5pCF45gmkOu1iE0M0QsdR1q480IyuGHX?=
 =?us-ascii?Q?RddRDH1R9+YDKQpQ8vL89wu1Ng64/9StuMZBsg/KbDCosUrgmDvvn8GJHoLu?=
 =?us-ascii?Q?XTmujzk8JvfDW5jfF3Bm/Yb7ICBKLBnFhz6/0isl/TSilQAwMRp/VPs16xKI?=
 =?us-ascii?Q?API0vvuYaPgqVh1QGbs7GdO2RbUDV0J8kAN2ordBW4blEcqNpy56Pzzxn87X?=
 =?us-ascii?Q?p8SmeBMFmXMD1bOGQ3BdsMkCprdeiiN/Y9eiQtdePhnRouzjW38Rrs58hCIv?=
 =?us-ascii?Q?YihptAof1HE=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?fx3wiSvIj+NlgIu9++EDo2KQgZR7b0zwXAD7y6Q03y6Ub1ShnCWU+Vd4vgB6?=
 =?us-ascii?Q?bJ+TI833TnAGi0eSbVqMlQQJCg47ljaJSR+BHDnXQH8qj8aKpOKyJX2TiAdv?=
 =?us-ascii?Q?hy5xu1o5SB1C2oOF60YSsaCVxoeUGcpPfixNA3Q3Qw42K07/7iv8i+k2uiz5?=
 =?us-ascii?Q?TD0pmk+BgX2C0b0qJ02K/npSRkFJp5eWG5o+vEm77aRS1IHuGuqSUxGBWebi?=
 =?us-ascii?Q?oC76+jjJoYdMg5dC91mlASQNors9nMKLPzSnJgCd77VKStgvDIV096JmHMg9?=
 =?us-ascii?Q?Kj3/L9rCs/z2YAUCJmX/+wGCe1d9FQ5lVj5BUTigb8ClKtnC5znKq9bnbwv5?=
 =?us-ascii?Q?JIYdWHmIJaL4qhxenC+VaOdUPnFGqipL+j4lucl1UfMVZPjB/mZR3cgByzkD?=
 =?us-ascii?Q?Nzz+L3n4PqfLpY9ZsrybeAWlTQNCs/PoEef0+mZOzQKwgJAlQNuL7yt3TayR?=
 =?us-ascii?Q?fjCu4EjIsS2CfMafV0DtRRCiGNwHGKWA5qobI0YYU7AmcUonh2KWGr30/QrX?=
 =?us-ascii?Q?N9MFMEuMooYoFuZtH35/Io0VZiIWsJldNncH1VjFSZ8vGH3n1wGRF7YCfhcH?=
 =?us-ascii?Q?qkGcvOxH2HjFyMGE37B4xsOARheU411UDYHDobyndQW4GOFC34iuU9yH3Clh?=
 =?us-ascii?Q?XXzYr3fxXc2UXooxQd8rLRW6BNpClUNg+aVm8CiUAvxIUtPqHm1t+Q+1xVcQ?=
 =?us-ascii?Q?uITGwOj9U3I7MVa7rcFV+R+6RWGsTVquei/StDkrs5B46anOL4C3pMA55bPh?=
 =?us-ascii?Q?GXNNF9Q4tw/bRboLA+QaMcFGVK2MFpikGN2M8rPSTZlzpGExpsCtvAaUqjxO?=
 =?us-ascii?Q?22QyuDMbW/io/Dhkk4x92yD14cVghqoI3E8jmvo537wHlldRYCX5Inaoi4vT?=
 =?us-ascii?Q?g0nPKXbdQllqBR26hGHnboRvGudAF1G/Y0vTyK0BLdZEjZVC3YfizRO4htRE?=
 =?us-ascii?Q?5gfmfwBLHx9+hu+cej+6dy/4rmSlHBaf1K0m8VrNe6AorkENnwCOUFQUYb2o?=
 =?us-ascii?Q?e+dyk2bF72dxHX7eUhvUMqw71r2A+McWeYqVSaGMu8BLTZ9uscNkMO7WC0k+?=
 =?us-ascii?Q?PJm9CnI/qy81e6+s3Zgpxiif4htcj4pgWKYRV3kp/mefKeyNwKBdmhuXi9tJ?=
 =?us-ascii?Q?RiRXUqMl/bPuED+YNHaGgFbPnY3BBhQHji4mBbQ1L/izX1GNQ1Pj/a3royfP?=
 =?us-ascii?Q?IE2/eIgXeGlVnKvFp1hlhoHbAhvauI+7lTSP3QHlNVh3gyARbl0RO6d4UwK/?=
 =?us-ascii?Q?1u0eysHGKtswU9wLdhpPzRFPVWI5mJ5kCnZbNbn4O8zVVUr7K1z0DCPJoG6D?=
 =?us-ascii?Q?88jklR4syAVWyhh5O2Pms1ox1mEw5Prx4CPnDJhYKin5eJaL7DpffL+gEOOR?=
 =?us-ascii?Q?3wTdgFGf4C6jaPk6m3Yc/Ur+dJQbTs1SR1It8PV7tMIoc6meiOlp6R3Us9T3?=
 =?us-ascii?Q?1qMnLkvML5JqksQClMHmHsaiyy7AseD186enBhOfljlXGH9vcPJ2zNo/yvZf?=
 =?us-ascii?Q?fthiZF4THoOotpFX7qdnaytpzUU6LTBdEXvQwxToK3dPALyfK3J1zNUK3WTz?=
 =?us-ascii?Q?sZ8KI5M5TEx+6Kj2chhN7aDtI96cu4Y/Y5Nn3Pfu?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: GvmqIIbsmAsBGom0YpZZxpOy6jgoSr7CpsTMAkyug+zo48egWbveAtAVm3tMOxS4M5UMF8q4/6WLgN08enWcB4BeWDdljK/0c1+iEwMpZp9d9CcL3y5FY8qvfvFVMWWv6HVZWc6JlhyMnIKVW3GH5JVfjFBi1pUDWXKQuSLUOTY6KZOjNB29WkqqpsYJSaNLvkoA3Sx2TaT1nx+cHEMVsynDyuGOFljbXBwu+Polr7ouf1zR7P/mYuOJ18WcxkIdHthc53C3MfR4+bMUnWtPCxBoLN4TgkS5+P7Mcw0xOTH8WEf8nMRKs90kI+WieuCIJXQpW+JNvvnvSONhaRSw+y6LqXcOYMtidGxlPoOrRhk6UPsIMDRySACyLUDl+bxnaUivfV41uXnlHovtqe4qazWM3Y9T4WtxEA+naK1AsSIqIhIEhVGzmwuNpnEWuqzlM6nVexBK57fp8TMbnogqNmpd4lHFgOpJ8pD0nvMMnvR4mJTQ51mlRTgyGK5IioXXZXw+4kmUAGmgDTKHCQRXdEh32VfdSVJHJR03vf2xLYhaQbMZFV1+c7Fi627pkXe+p5GvXpXv8zaOcc5LUSS1Q0etIuys94+O2pHDOXkhZrs=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 266bf9f7-844a-403f-b45a-08dde4c122be
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 26 Aug 2025 16:53:52.0618 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: G8QRenmEAeJUoW5RBrKB9H0mTvvYzqrqEniKFfo7gkGy2kNRN0BwXwxaHiuz5snXUzhWMwgHIhYOCtm5//gwGg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR10MB5997
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-08-26_02,2025-08-26_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 malwarescore=0 bulkscore=0
 adultscore=0 mlxlogscore=939 spamscore=0 phishscore=0 suspectscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2508110000
 definitions=main-2508260149
X-Authority-Analysis: v=2.4 cv=J6mq7BnS c=1 sm=1 tr=0 ts=68ade6a9 b=1 cx=c_pps
 a=qoll8+KPOyaMroiJ2sR5sw==:117
 a=qoll8+KPOyaMroiJ2sR5sw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=wKuvFiaSGQ0qltdbU6+NXLB8nM8=:19
 a=Ol13hO9ccFRV9qXi2t6ftBPywas=:19 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=2OwXVqhp2XgA:10 a=GoEa3M9JfhUA:10 a=XbuvvoWHJO9sUMXr-KEA:9
 a=CjuIK1q_8ugA:10 a=ZXulRonScM0A:10 cc=ntf awl=host:12069
X-Proofpoint-GUID: -cwv3xwozglmPsDMCaKeFmeo4144h3GM
X-Proofpoint-ORIG-GUID: -cwv3xwozglmPsDMCaKeFmeo4144h3GM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwODIzMDAyNyBTYWx0ZWRfX5HrmjfYIUOJL
 9dwNRbVtWWM99wH2Mi0bVZ6dBJiSsCEVpNqJsF84hsf8UCrxGaY5XVPZW8ds+a7BLPF+oJ2xzL0
 +eONNCpBadtwhDuet4v0E3AGs6Eh1OKSWfTXlAnA/cemMN2lT6rUA3Or6qd0bSXWI28QCC10MtM
 HvFGz7UeV4C4ecAJ0gAqEjbK0QHMC7DLLWISXDUQ+U1hpPdyDefE7cMesPeje7e7S8EzbntHjMQ
 arIc8IBNEWmPONzZHYNmJjYufQBLxJh40NXadq8Qqsuz7FSnn9aFxkbC67mKhKtp7w7hZZrOfka
 HYMLjecV7X2GOXvouOYI0SF1TY+3zmXoVi08OlAFhdBGJGfmxD1VPJB/Z/pCa1/rGczgjey7ASL
 10GZSQSK/FC8FfKTqrDNTzYkOfXbiQ==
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
 masayuki.moriyama@miraclelinux.com, andrea.biardi@viavisolutions.com,
 phcoder@gmail.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVHVlLCBBdWcgMjYsIDIwMjUgYXQgMTA6Mjg6MDhBTSAtMDUwMCwgQW5kcmV3IEhhbWlsdG9u
IHdyb3RlOgo+IEkgd2lsbCBtYWtlIHRoZSByZXF1ZXN0ZWQgY2hhbmdlcyB0b25pZ2h0IGluIGEg
djUuCj4KPiBKdXN0IHNvIEkgdW5kZXJzdGFuZCwgaXMgdGhlcmUgc29tZSBjb2Rpbmcgc3RhbmRh
cmQgZm9yIHByZWZlcnJpbmcgdGVybmFyeQo+IG9wZXJhdG9ycyBhbmQgY29tcGFyaW5nIGJvb2xz
IHRvIHRydWU/CgpObywgSSBoYXZlIG5vdCBzZWVuIG9uZSBidXQgSSB0aGluayBpZiB3ZSBoYXZl
IGRlZmluZWQgY29uc3RzL2VudW1zLy4uIHdlCnNob3VsZCB1c2UgdGhlbSBpbnN0ZWFkIG9mIGFz
c3VtaW5nIHRoYXQgdmFyaW91cyBvcGVyYXRvcnMvZnVuY3Rpb25zLy4uLgp3aWxsIHJldHVybiB3
aGF0IHdlIGV4cGVjdC4gVGhvdWdoIEkgYW0gbm90IGFnYWluc3QgcHV0dGluZyB0aGlzIGludG8K
R1JVQiBEZXZlbG9wZXJzIE1hbnVhbC4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZl
bEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2
ZWwK
