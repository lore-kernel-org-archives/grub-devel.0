Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1C4C3C04FFE
	for <grub-devel@archiver.kernel.org>; Fri, 17 May 2024 10:23:30 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s7ujo-0004Uv-HH; Fri, 17 May 2024 06:22:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1s7ujl-0004RC-Vk
 for grub-devel@gnu.org; Fri, 17 May 2024 06:22:54 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1s7ujj-0004M5-Eg
 for grub-devel@gnu.org; Fri, 17 May 2024 06:22:53 -0400
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 44H9Nb6E005779; Fri, 17 May 2024 10:22:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2023-11-20;
 bh=CoMwiafuDZKQpt/C/NoVHZ3XasSpA9L2w87E1Be7MHo=;
 b=P39oiWll5lYl1miBxIRHP3sH33rumiG+9bKtjwgZcAgqhLm7mCFFBoF9ITem2C/n2hxG
 vpeM4TeRgPOZzCDJCJkdYfGjzX/g6HOeSHzDU6T/JecLa3nq1QR1gNHMB5nop4JQl0ky
 Wakz1PzLej/emOYSGXGh7GYsphFAp9axffwFpOwrt96JshU4bs6er7BajF7iKllLQRW3
 25GjPgK4crW7WSio3hPPUfngg8GYMXXMpNP8z9p93ujhHIzq6r6fyHzNgT5TrI+bKpiR
 fUZpAmjMBFZrarYBUna2IW30Vr8TeH8brCZEYo03lHnnCDuL5+E3Ib675X7Zl60xlmRb ww== 
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3y3rh7hmnk-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 17 May 2024 10:22:47 +0000
Received: from pps.filterd
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 44HAAoQr018221; Fri, 17 May 2024 10:22:46 GMT
Received: from nam02-dm3-obe.outbound.protection.outlook.com
 (mail-dm3nam02lp2041.outbound.protection.outlook.com [104.47.56.41])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3y1y4hnd1t-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 17 May 2024 10:22:46 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=DUE0zEH5sLjL/u5vrHv1Wttdstys1GulaFkHmUXVhbwAvekzNnnbZrclhkog55oxvXXuH1EagovDIn4vZgBkWqJacsaMEfUoE9ShHtNz3yEq0AsPGC1VNg4fd1FRUVpba8TzHq1irlq4XidRGyE2+XC1+ZTU5Efb60mxCMEsyr6IDMCGKUg1gdUWsA9ihqXrKLKo0XTb7dx46WTNSZQqNUB3x768k9mfPJ/QnYG1IR3hqqggjBdWqiuanxQmNONkbwvHyD1cY6mvoucOGL+RBpd6zbDBrRIrTofPzNrcMNbHh4npsV25994RS6KEwe97Gk6iF8wv73CWUBAsORfq7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CoMwiafuDZKQpt/C/NoVHZ3XasSpA9L2w87E1Be7MHo=;
 b=W69nL2dovcV+QKObr6Wz5ze/2kZdi48U9dtsRMdMaqeyDNjvilpYUCK5fie8Sl7CPkqsCICKkgPM/Mlv2fhfLA0JjR4YzZcC1TWV3tnhEHwntDPsJYGtmlYv2+Dr4w/hWyN3xhc2cJsZIDLPvalXY8r2PjQA4wSDNsHa6kZZ8WTFsRargAVtzNg1V3UMz4L/tx51o2YU/ZNO5QblWS9dIJ/kK2QvFTM8PuE/GTYqFtgq+0yHI9w6TuhkKchLTIeC2H3g5mLsdlvhNtAhcT4fZFXGjEYkubX4ngEeAOlAzNYyBpkkrbemWd8HVUeF7uiPSwk4d5ck9DY673eHwxRN3g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CoMwiafuDZKQpt/C/NoVHZ3XasSpA9L2w87E1Be7MHo=;
 b=xPi0fOQCwqAMo7T38kadylkzoX8JwLhsNCFS9WooO0kfkR+c/Jhm0QvWON4sHbk6tbSZjT00Xyx4ArwQ9paALjA+K+J7u39lfc83n0inz9OHY8FB6+l+d7Z9MIc1rr2PlIgfukMcPYX7T3PSMunpJg3Fv4sgjlLUVWGNW1a/ZZw=
Received: from LV8PR10MB7920.namprd10.prod.outlook.com (2603:10b6:408:1fd::10)
 by MW6PR10MB7592.namprd10.prod.outlook.com (2603:10b6:303:242::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.7587.25; Fri, 17 May
 2024 10:22:44 +0000
Received: from LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::46e1:5367:3b8f:f3f1]) by LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::46e1:5367:3b8f:f3f1%6]) with mapi id 15.20.7587.026; Fri, 17 May 2024
 10:22:44 +0000
Date: Fri, 17 May 2024 12:22:36 +0200
To: Gao Xiang <hsiangkao@linux.alibaba.com>
Subject: Re: [PATCH v12 1/2] fs/erofs: Add support for EROFS
Message-ID: <Zkcv7G7MJBg8sKiE@tomti.i.net-space.pl>
References: <20240517044054.2752375-1-hsiangkao@linux.alibaba.com>
 <20240517044054.2752375-2-hsiangkao@linux.alibaba.com>
Content-Disposition: inline
In-Reply-To: <20240517044054.2752375-2-hsiangkao@linux.alibaba.com>
X-ClientProxiedBy: WA2P291CA0023.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1e::19) To LV8PR10MB7920.namprd10.prod.outlook.com
 (2603:10b6:408:1fd::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR10MB7920:EE_|MW6PR10MB7592:EE_
X-MS-Office365-Filtering-Correlation-Id: f0e1cea3-93e6-46ce-1b2e-08dc765b4a50
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230031|376005|1800799015|366007;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?GfkkpzArslvziFAATMWS6H09uljAa+XBy5smJ+DyaVJPIoq8I84uYwN9KOoG?=
 =?us-ascii?Q?rU6IzI2rAoxs13f0i3hVVmZl7Hv+cdtPCgKQ9Xq/9xaDkoarx5Sr9FyGBXfs?=
 =?us-ascii?Q?BbCmaYA3QczlMftt047o+g+NlVDQaYGhuc5O7Axv2siSfbqn5zeLqj5zWB/8?=
 =?us-ascii?Q?0+o42R4QRGK/TnXRckJJdN43sFZQVX3kuEmoOkUe2UOiCd9woqJxZDyziDbZ?=
 =?us-ascii?Q?XM+H0SUw2Ulyb7orv3ghQgVqgGEGiAPhOFPvYMf5lGu/fIxlGocwcfNrMZAN?=
 =?us-ascii?Q?cDAX9PhgKTYG37ZW6HehOXt72tsQRq03Ap0PeTGAMtAshbNzD93CaN/ypggM?=
 =?us-ascii?Q?idQpuNzRXe0jO5XLg9MTLh8Jjiko/lJgzTuhgc8L/96DChYE7gT58tmlFBmB?=
 =?us-ascii?Q?j7EHgJQUZfbi/kQt2CtsfzwjIWWO0/9z+34I2odn464O+Xz/ZOSwfKSWL5FX?=
 =?us-ascii?Q?nj1qMDDWTVs/TB8o4scK+vqps70NgGOYU+mQTSja+kutbYtnpSS9hrODE/C+?=
 =?us-ascii?Q?CvfaWwp4d5ZmLoC9Nr9AaZyqgix5WTLipMLM+kyMWMA7ftQ64AKRMp6me+QE?=
 =?us-ascii?Q?q/JSsy3O5uiy6IlKGwDIT9/joi4xSba0Mgd9snVfUHJ5TSB2bSmP7uC90TVn?=
 =?us-ascii?Q?kwelcYvHZNZToWx6D/YIDYbt1D72Q0FiW9VmAcCnqM0H0ej3q8tqkE1aKuIC?=
 =?us-ascii?Q?po2pDs3NSlk0dOdxWsDDMmebWzA9S8vr37oOzwoIaPrUdPpP+WBCG75AGsCn?=
 =?us-ascii?Q?MTcDwGzkRwCMQbp7tStHPLQ96O4+mRy4b+HxOj0UfUYh8ghBJYs1RrWyH6DR?=
 =?us-ascii?Q?VL4RUQ2dzJO6mz9h5oxJ0hefnYgz3G3BDu+Fn9pvql9Nj2emILgH/dlUZZ8M?=
 =?us-ascii?Q?C7Zde9gji3b5NcSNfJdYdAUSHtx8CZjpzQ1hAVf+Sos0u6bz7TJfOLgVushr?=
 =?us-ascii?Q?yf5tTq4QkmAC2CsBMrA9buINpdQ/egsxYk4eRfN5VGS6yy89Wl3QX7opiYuM?=
 =?us-ascii?Q?k6ue7S7zQEYaEWwZE5V6i2uszlVk4beXisIPBpkh9XfpLZEg9FB5ivA7WlZ2?=
 =?us-ascii?Q?9OQ4JEePLZ+x1TyngFoEyMCoBPx1+hhsnVgZgFaYSRKvML6PlmI++Ai1RRB0?=
 =?us-ascii?Q?jPwrXgGST5zxepL1X5VveuNqxzjt5p0ySTjEh2gzcIAqvvE8y+KmZKCQWknJ?=
 =?us-ascii?Q?bQwIBUiziTgeC1cMXYK/S7z+lVU/3KxxaUnvrbRfBvrgNl+JI+/TZEGcDP0?=
 =?us-ascii?Q?=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8PR10MB7920.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230031)(376005)(1800799015)(366007); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?5LFZo5PlnrBRdNUW6Jn0QA70hutAQMWx6c5OP/kfX1HdmlOVjlmPZpsrCBG6?=
 =?us-ascii?Q?6auPmV++3ulnTrEJ138KSU59qbfILH1R4Sinz259oLfP5WlLIex7jFRIZ3AB?=
 =?us-ascii?Q?nAC7m5D5ezz77c0xxWdxAdjF9O3qBUmzXV++IpRkdFVaWSg5aMb56VPQkGS0?=
 =?us-ascii?Q?duJmbR6TV+FfE4xrXxkMXdm5goZI1WHTljCqs1+oJOMPxhjblKaxUKBJ0TeH?=
 =?us-ascii?Q?tHIcxmzPPZXiACfDDw7I9xrenm17oxhhLn2LxPuY0bc3dbXXhFgM8PounNP1?=
 =?us-ascii?Q?Yq2WXpgCpxfKwvDpn0oT29UNZlxNWANISeFDOKSau+wAX+DVtwiIX3rfqIuX?=
 =?us-ascii?Q?z2Qd0btHab2lciXxQBQitG5Z1qqrXM4DvDw/kTCg3GHqK+GNd+q6pmjLa56Z?=
 =?us-ascii?Q?VxDGIx+W85JYO62UYx7lHJKwgpUN8FK0TF5L2jXX7dIsyAvH2xzjsx6161fk?=
 =?us-ascii?Q?EdJqwSHmLcDFALxYakVEALXCcekmskx0kC4co+dRnNsd8GvDXLmDVZfmC0Qm?=
 =?us-ascii?Q?+EO8HGHpeI+qNmg47QKmMLv99kCcmnzu/E8QuXO7TuatP57KvoHBZhRdEiFS?=
 =?us-ascii?Q?/KI7WcOa9PAFZJ2H68oAQOaIFZOL5UjDiKa1YyBS8h0Wf+IJOqKpL8DOZWSa?=
 =?us-ascii?Q?b35MEWwYSjgm6LSUpkl5ULwprHx8n0EMC6eb+1UoMWq4Aq8Hr49EdlUpGxDP?=
 =?us-ascii?Q?VRMbr1UQfJIAJeWX60iECYhFKFKuzbH4qy88+AMbqtb3HJMi7hlhpdkbWWNf?=
 =?us-ascii?Q?MFDBo0ksKk826OJ6oXXIEFB75rdiEgEfVQrTkEX/jcFMI+FxLvmhRotYZvZe?=
 =?us-ascii?Q?DkE0zPcZwkKI/QWrLjP12uB8noAXt8hLUkCgMlcW9VVM18UUmTE/RadJnesY?=
 =?us-ascii?Q?5NXuyGZuJgSglhVFb2v66E4uAghaQNNdCCEwQZXM4GEJwRXbFNht7eymBZ7G?=
 =?us-ascii?Q?SwNDN5T5GbO1UzVuqfXzrk+DUIizZjzXvVq7rfLgWYKPJwpxhtkt9EN846gx?=
 =?us-ascii?Q?GQ7a4wzD/fj8L/ObypI55oPgfoeSQtsryG5M31vBiHOlPejH8uY53l/a3Rds?=
 =?us-ascii?Q?DQw+vBblSQ0Hq5+Nrx/5U/Tu9fNPgkEVvfQTcMqRyk+SbRx1o1sOvwAVWpdO?=
 =?us-ascii?Q?cNhAhUCt6zK4YQQksol4vTNFPUfqT39XoAZhqfx5jhQ4mbXzWh0wKIWD97MQ?=
 =?us-ascii?Q?tpefB20hL5kSwU749KQQcXEyHtQj67hpqythyvjBk8l3Cp/+mgniCHUD0Yu8?=
 =?us-ascii?Q?cvApU8PxkI12hFQSPKroh6gPcynqXwRRtvs3EWLLdJNwm16GtggcT4fXzz9r?=
 =?us-ascii?Q?HI/bUsE0N8XYvfAI7j33V2J4kKBNZzv9XJltTsSbuRXsJl1s/BK93AnqtDtc?=
 =?us-ascii?Q?iaIn7jFDWfZBilkPo5E4tgiH4RuqBTvYvHpTlTcipdxeqDTGhTOpPPgXQHHf?=
 =?us-ascii?Q?uypy0rFWBJSDYk5I0dOc88kn0oE4uUbZ5maZnfVl2B991/G4Gw94P8xHP1FN?=
 =?us-ascii?Q?L5XZMJYxOM35l3KuDh30k0rBurQhb482sVOC6rONnxGe3QAPkdCc5pZ18gV+?=
 =?us-ascii?Q?vZrvqg2QICUp6hho7BZOVb7XlCDsS9DYyAgJWrwn?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: 2LbcAWruVF8Goj6J4yfTMLTWtbqFSf/8631WJYQz99240QVIBtmGgDG7dK0hkvDjc8aYMNFXSVt+1KFsKB6NmeEiBuZuXOXRWn0CYgVS26A44u18CftflEdPv5FR8+lhPzlBjp8550LI5GXe3h/+ZkqM5HiA3lCf2sS6XEzRZDNtnNlJx4moVNic/4fUtUUcPRghViWhoZO7OP2tVwDrAPdmveiDc3nDpatqcaj6BxyV+W9gCr/EW3a+Ukj03O5hFt+tqt+8lk0m9DxtQwDHtlByt989hx7AEIDXXyUROxDwxC2Dy0xdL1POTm85R7s4eaqyfAgFpjthdVO22VHRafPn+nC+mT5XDOWp/b1roHGVt79ku8tKiamrJ0S2+VIQG9+qV7l83QQTBef3CkqalYlhKSDDyhOeoDrCOTBBznNOUd7+1mQiBZtf3AyN1z+MdlJCgOdSQOb4QZr+QkBMRIXTRKOtNqp1M0VJ6YnVjgRkpoVcbCbmNSwBV+gIMVPHR88/XCmswXTnmROYrKYsxyCGghHEGVoz2YUqRP/Lv0OK1PY5J78xMsvDzWbOGEF7g9JlMLFfDddiDQYysCRDi64ff3S4jx6nKv91gc6RZjk=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f0e1cea3-93e6-46ce-1b2e-08dc765b4a50
X-MS-Exchange-CrossTenant-AuthSource: LV8PR10MB7920.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 May 2024 10:22:44.1982 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tq3oFRYM3S4j5rialDmcXG/YXnWrGuponCQJVtmJL429kngf9UrwUr/d8wGNyqHiKAiNxR4x2jvxHbT1zYtsuQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW6PR10MB7592
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1039,Hydra:6.0.650,FMLib:17.11.176.26
 definitions=2024-05-17_03,2024-05-17_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 mlxlogscore=999
 adultscore=0 mlxscore=0 spamscore=0 suspectscore=0 phishscore=0
 bulkscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2405010000 definitions=main-2405170082
X-Proofpoint-ORIG-GUID: qmlZhuvSESzby3YLzkgHYUsrzgV9VmC0
X-Proofpoint-GUID: qmlZhuvSESzby3YLzkgHYUsrzgV9VmC0
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
 Glenn Washburn <development@efficientek.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 Daniel Axtens <dja@axtens.net>, grub-devel@gnu.org,
 Yifan Zhao <zhaoyifan@sjtu.edu.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gRnJpLCBNYXkgMTcsIDIwMjQgYXQgMTI6NDA6NTNQTSArMDgwMCwgR2FvIFhpYW5nIHdyb3Rl
Ogo+IEZyb206IFlpZmFuIFpoYW8gPHpoYW95aWZhbkBzanR1LmVkdS5jbj4KPgo+IEVST0ZTIFsx
XSBpcyBhIGxpZ2h0d2VpZ2h0IHJlYWQtb25seSBmaWxlc3lzdGVtIGRlc2lnbmVkIGZvciBwZXJm
b3JtYW5jZQo+IHdoaWNoIGhhcyBhbHJlYWR5IGJlZW4gc2hpcHBlZCBpbiBtb3N0IExpbnV4IGRp
c3RyaWJ1dGlvbnMgYXMgd2VsbCBhcyB3aWRlbHkKPiB1c2VkIGluIHNldmVyYWwgc2NlbmFyaW9z
LCBzdWNoIGFzIEFuZHJvaWQgc3lzdGVtIHBhcnRpdGlvbnMsIGNvbnRhaW5lcgo+IGltYWdlcywg
YW5kIHJvb3RmcyBmb3IgZW1iZWRkZWQgZGV2aWNlcy4KPgo+IFRoaXMgcGF0Y2ggYnJpbmdzIEVS
T0ZTIHVuY29tcHJlc3NlZCBzdXBwb3J0LiBOb3csIGl0J3MgcG9zc2libGUgdG8gYm9vdAo+IGRp
cmVjdGx5IHRocm91Z2ggR1JVQiB3aXRoIGFuIEVST0ZTIHJvb3Rmcy4KPgo+IEVST0ZTIGNvbXBy
ZXNzZWQgZmlsZXMgd2lsbCBiZSBzdXBwb3J0ZWQgbGF0ZXIgc2luY2UgaXQgaGFzIG1vcmUgd29y
ayB0bwo+IHBvbGlzaC4KPgo+IFsxXSBodHRwczovL2Vyb2ZzLmRvY3Mua2VybmVsLm9yZwo+Cj4g
U2lnbmVkLW9mZi1ieTogWWlmYW4gWmhhbyA8emhhb3lpZmFuQHNqdHUuZWR1LmNuPgo+IFRlc3Rl
ZC1ieTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+ICMgZnV6eiB0ZXN0aW5nIG9ubHkK
PiBTaWduZWQtb2ZmLWJ5OiBHYW8gWGlhbmcgPGhzaWFuZ2thb0BsaW51eC5hbGliYWJhLmNvbT4K
PiAtLS0KClsuLi5dCgo+ICtzdGF0aWMgZ3J1Yl9lcnJfdAo+ICtlcm9mc19tYXBfYmxvY2tzX2No
dW5rbW9kZSAoZ3J1Yl9mc2hlbHBfbm9kZV90IG5vZGUsCj4gKwkJCSAgICBzdHJ1Y3QgZ3J1Yl9l
cm9mc19tYXBfYmxvY2tzICptYXApCj4gK3sKPiArICBncnViX3VpbnQxNl90IGNodW5rX2Zvcm1h
dCA9IGdydWJfbGVfdG9fY3B1MTYgKG5vZGUtPmlub2RlLmUuaV91LmMuZm9ybWF0KTsKPiArICBn
cnViX3VpbnQ2NF90IHVuaXQsIHBvcywgY2h1bmtuciwgYmxrYWRkcjsKPiArICBncnViX3VpbnQ4
X3QgY2h1bmtiaXRzOwo+ICsgIGdydWJfZXJyX3QgZXJyOwo+ICsKPiArICBpZiAoY2h1bmtfZm9y
bWF0ICYgRVJPRlNfQ0hVTktfRk9STUFUX0lOREVYRVMpCj4gKyAgICB1bml0ID0gc2l6ZW9mIChz
dHJ1Y3QgZ3J1Yl9lcm9mc19pbm9kZV9jaHVua19pbmRleCk7Cj4gKyAgZWxzZQo+ICsgICAgdW5p
dCA9IEVST0ZTX0JMT0NLX01BUF9FTlRSWV9TSVpFOwo+ICsKPiArICBjaHVua2JpdHMgPSBub2Rl
LT5kYXRhLT5zYi5sb2cyX2Jsa3N6ICsgKGNodW5rX2Zvcm1hdCAmIEVST0ZTX0NIVU5LX0ZPUk1B
VF9CTEtCSVRTX01BU0spOwo+ICsgIGlmIChjaHVua2JpdHMgPiA2MykKPiArICAgIHJldHVybiBn
cnViX2Vycm9yIChHUlVCX0VSUl9CQURfRlMsICJpbnZhbGlkIGNodW5rYml0cyAldSBAIGlub2Rl
ICUiIFBSSXVHUlVCX1VJTlQ2NF9ULAo+ICsJCSAgICAgICBjaHVua2JpdHMsIG5vZGUtPmlubyk7
Cj4gKwo+ICsgIGNodW5rbnIgPSBtYXAtPm1fbGEgPj4gY2h1bmtiaXRzOwo+ICsKPiArICBpZiAo
Z3J1Yl9hZGQgKGVyb2ZzX2lsb2MgKG5vZGUpLCBlcm9mc19pbm9kZV9zaXplIChub2RlKSwgJnBv
cykpCj4gKyAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfT1VUX09GX1JBTkdFLCAiY2h1
bmttYXAgcG9zaXRpb24gb3ZlcmZsb3cgd2hlbiBhZGRpbmcgaW5vZGUgc2l6ZSIpOwo+ICsKPiAr
ICBpZiAoZ3J1Yl9hZGQgKHBvcywgZXJvZnNfaW5vZGVfeGF0dHJfaWJvZHlfc2l6ZSAobm9kZSks
ICZwb3MpKQo+ICsgICAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX09VVF9PRl9SQU5HRSwg
ImNodW5rbWFwIHBvc2l0aW9uIG92ZXJmbG93IHdoZW4gYWRkaW5nIHhhdHRyIHNpemUiKTsKPiAr
Cj4gKyAgLyogcG9zID0gQUxJR05fVVAocG9zLCB1bml0KSAqLwo+ICsgIGlmIChncnViX2FkZCAo
cG9zLCB1bml0IC0gMSwgJnBvcykpCj4gKyAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJf
T1VUX09GX1JBTkdFLCAicG9zaXRpb24gb3ZlcmZsb3cgd2hlbiBzZWVraW5nIGF0IHRoZSBzdGFy
dCBvZiBjaHVua21hcCIpOwo+ICsgIHBvcyAmPSB+KHVuaXQgLSAxKTsKClBsZWFzZSBjcmVhdGUg
YSBtYWNybyBhcyBJIGFza2VkIHlvdSBlYXJsaWVyLiBCZSBjYXJlZnVsIHdpdGggdW5kZXJmbG93
cyB0b28uCgpPdGhlcndpc2UgcGF0Y2ggc2V0IExHVE0uLi4KCkRhbmllbAoKX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxp
c3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2dydWItZGV2ZWwK
