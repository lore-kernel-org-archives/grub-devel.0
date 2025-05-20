Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D034FC3ABDD
	for <grub-devel@archiver.kernel.org>; Tue, 20 May 2025 15:30:28 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uHOuk-0002pc-BQ; Tue, 20 May 2025 11:29:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uHOui-0002pA-H2
 for grub-devel@gnu.org; Tue, 20 May 2025 11:29:56 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uHOuf-0007QQ-TX
 for grub-devel@gnu.org; Tue, 20 May 2025 11:29:56 -0400
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 54KFMv9L007039;
 Tue, 20 May 2025 15:29:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2025-04-25; bh=6/+iZwoaUmDq07V+wE
 X+S1iMw/Z2Jzw92hoXDkX0z2Q=; b=rsRH9Izga76+14Rb0c9vT0EyWaP+Qzwopg
 7Py2n9iSmr5bIER+TqZ3w9nkismdEbJZSLmvsPUut8KiQV5ti1m5UPJ6oyA19AMD
 AKlnWvzmcPTnfcaLycp/t4DrlPHt3bTZsnozPZTPAgnP6jIgPfuiV2YQNQTiGWbr
 t7pctLzbHneIJRqW2HZdYXQ8ChPsbu/SXkIqhpn8Xec+Zg+kgOKYewbSdAjeOp/O
 NNlzdIkQ3sHlUSPD1UkJ4PVBjZcjJnLwDZw+8jukuyjFYHr+pjaC68yZrCGRlgqc
 AVecMpo4wrh0fjsjeWLAl1RWtAX6PTUHK7c3axV2ZFjgGQXOAXTg==
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 46rvahg0jn-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 20 May 2025 15:29:50 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 54KF32Hs037137; Tue, 20 May 2025 15:29:49 GMT
Received: from nam04-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam04lp2047.outbound.protection.outlook.com [104.47.74.47])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 46pgw8x4dc-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 20 May 2025 15:29:49 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fICv517fRkS1FXdN6qPVGbEUeveNs3Q5y7hQCR6Ry/S9y0XPpJxCWUGH5x5mh2mhRl4JwQWoSdyFBen1J7sNyUg7Ccw9RZ7BEQj9hy3Ysjkf7PkMwxdl2Kpx/fPq5xzEm6ltkgbPzuxG7bnG0KRKY2La4YRcgDyfwH3Bqax8V2o0ccEy6DUmSlRSge+/FZTJo/L80XYYGAQrMDHj7WgNhFuCYagvlk/K4BOX0aFpX8UmLYonNYZcLm/V1Je9++9zbbWu+iGlTFihqoQw9AbskDT9M7pQr79Hl0+9NDafywhTcDAVIWfZTzTu1qdXuUh5K5vIfr7rtxRJ+xSFGRmksA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6/+iZwoaUmDq07V+wEX+S1iMw/Z2Jzw92hoXDkX0z2Q=;
 b=OPcSwiLf2zRLMwdwPrl+ZZut97QKBL1dUcCMuWb9XpQTv3XRXxZKa8FdjUvL/7bmJctZWYv6oWfxlzjx+sD9fmFdssgH9ASDVvrilFjIM0WBqy9HPw+/96SOBe5k8bV+KuD69YIkft25IgeiV65s+ts/hT6uknSaIs4wSQ9kqAJLYyeYHIVvFlXfBVqPSsu6e000Mb8Ry+Ln9rOw8/8NCpbJjZwxs+/lh2WikAssWfWWGIvG0xRCNr9YIKC90x8NTfb1g6scSB/0UZTSsDu61i7bs9+6ufsM8cmjlNlwgKNsoMhz8u4OTuLysdnU7NrlTzwaxrJ0qvn7OQyizYHizg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6/+iZwoaUmDq07V+wEX+S1iMw/Z2Jzw92hoXDkX0z2Q=;
 b=X05+ij4EA/3FjF8OHwSkrSmXsRn97JY3unUeM8ZIhm2HJpi1D225SS5/Cx5RB1x7Q9nTI6lOH6VtG69IF8QZ4zUgrtugutuDPBULCuwERB/snxm99TD0E3CMMQMqlyL4jCSPy90JrAcdCwDldZheRyYGIoCIyDPaklovCXY+YVM=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by SA2PR10MB4668.namprd10.prod.outlook.com (2603:10b6:806:117::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8746.31; Tue, 20 May
 2025 15:29:47 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b%4]) with mapi id 15.20.8746.030; Tue, 20 May 2025
 15:29:47 +0000
Date: Tue, 20 May 2025 17:29:41 +0200
To: Andrew Hamilton <adhamilt@gmail.com>
Subject: Re: [PATCH v2 1/4] fs/ntfs: Correct regression with run list
 calculation
Message-ID: <aCyf5WxSV2qe/rWa@tomti.i.net-space.pl>
References: <20250520020318.24602-1-adhamilt@gmail.com>
 <20250520020318.24602-2-adhamilt@gmail.com>
Content-Disposition: inline
In-Reply-To: <20250520020318.24602-2-adhamilt@gmail.com>
X-ClientProxiedBy: WA1P291CA0018.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:19::25) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|SA2PR10MB4668:EE_
X-MS-Office365-Filtering-Correlation-Id: b4cfda87-b8f0-4942-2cb6-08dd97b3276a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014|7053199007;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?crx/DYNM72je0irVpQh2pCf132QlysdXwBMnFf4hTk4AEIsSqCH2252zOv0p?=
 =?us-ascii?Q?O3MqEd4kDFGboXR/yaXFk2WgM5KiTrVauwJjwmfnjKBsqROxMUyBy4ytPOSr?=
 =?us-ascii?Q?pveADO99tveMIZYxo4NV11+aHITaryePsoelx8qb8AH5+6S5K+PCGy1h7876?=
 =?us-ascii?Q?TaRM46kdB0111je/1ABjDRb84Kbizh4sj8vAliY4oyzYcolzE7H0FCwgx3qc?=
 =?us-ascii?Q?+Od6fQoJzDpT/gouzyP3Jl2RltGzwlOZX0Q5gPH3amqeJdwQ04k35JVL8XNA?=
 =?us-ascii?Q?Sla4DUyPpyWc47T008Cf4C1O+JM5jad40SLZ+JRQCPgp8DMKwZvPoqZQ2RUl?=
 =?us-ascii?Q?rZ/gQZJdKaBAgG5Juu/gLtvvioEyU5KjtzuOJvSWnpRBeEK7Fwo5OH+kk/Al?=
 =?us-ascii?Q?NDUG7zhRlzSJ9d5EuSiZurNSOX+doa8qTUOSc7J4dBljaPAmiZW2aBsyB1fM?=
 =?us-ascii?Q?CpMP8NB8+QDxdSy/UqfU64Nj88SCRNEusLyWhteHHS6TF2CSzDD5uUOEfYs5?=
 =?us-ascii?Q?+x47x0TNe75G95cbYp0W6FJfFHEN+PO3hd9deGrbX5DTsCnVI6VpZhQ+oNjy?=
 =?us-ascii?Q?7uDZC6Eml7pXtJPpPDuJz/WzFInMR8aAvKS97SDcq3X+ccTIEKbX9+0YoBGG?=
 =?us-ascii?Q?6up2j2WA/pI+iNC29WbYlVGsLk3I0adgyDsiUeEfuV5cSZzIRSJ5YK1hMbVM?=
 =?us-ascii?Q?X3D+ThRgxNRPnPZjiCkJqhaxHujX2zeH0ajW90+/Kjl7H70QEdGMlpCsSaat?=
 =?us-ascii?Q?I4WumB4OO9qC53Gx2Vz2IJ/w99QEZ7ZBQ1kepaFJqoiXFFC/hY0ChectykPG?=
 =?us-ascii?Q?VfLdIHFjXKIODniX2dg0w7fzdMz6/t4O2nYGahXQCbhaQU0EY3l9eiVBRSVe?=
 =?us-ascii?Q?cC/3yRm7PA3VDvnwTa0vlXbDMKgm7v18gk6R21m53wQR28VN2zMjz3132fr+?=
 =?us-ascii?Q?ET9KCYV6nXeCgfWXW0E+Ca0a9SHi7XeS6C+RPXbwu4A9jhtG1O8Sb5BRWRtU?=
 =?us-ascii?Q?VnK4Fg5uz3snX2HQOQeKJG4dl05hEcPGKMyyDnXWeTNQ2Zr9HMax2ROqhYHm?=
 =?us-ascii?Q?eJrrkQeeLfhAAlJ0o8U9OaN4FBUfYtY1u4q/hGWu0e3c8EGQiJ8Xs60P/V6e?=
 =?us-ascii?Q?NfOWRkBfj1tSh/vPj8861SOzxCIRc3YMiaJIhCncsYzJOFEglFHZij2cvzlJ?=
 =?us-ascii?Q?mOaSPHhxiA6kXS0KFN0YKb9jVICrQE4YMtcFfPzJ5tYGwD4w5OnmDigNFcaM?=
 =?us-ascii?Q?wuBfwkS7srChjA2asVamJ9JfBmmtqrTpZfVzKds9b9dg1rsdKg4oKKXiH5d8?=
 =?us-ascii?Q?JdzaDbtWuhYgBbsD8MeHmDZRFjgGZ2Gzcwyzl3uQs7E5/vK0fcwjV6sCli+r?=
 =?us-ascii?Q?9PDPMPnC4uqJnSQ4hIH37ZGMlwH118AiDx76omjSoQPlAAviZ8ekxbvMlYh4?=
 =?us-ascii?Q?oq/QJ3ooRE8=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014)(7053199007); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?WTtNLE7s7ub4tZt+gsTmDyO6RdGAT1neH5RsOAQtN3TWdv9bgNg4Fnofchun?=
 =?us-ascii?Q?AXoPBN0h5kaEsLoH7gBr08LBbWJT0Wl5sTPgagyQRB0louPRejoyaIdzoIZk?=
 =?us-ascii?Q?LebScDI+wizMSq76n9ouWH6/WiuYJFzY6lXhRFoEI3W+LGojv886DHohC8GM?=
 =?us-ascii?Q?5DR1lmXFGm8OI/PuvVBKHgpzZ0faIJfnNk4pREr6HRV9HtrP00WbNM07KZnU?=
 =?us-ascii?Q?tTEp5B1zk03RnIAKEqrpoqrwTQtw3i67IxZwdz7U8DQPuDMKii9lJ13Vqe76?=
 =?us-ascii?Q?d/MEjhJr83cpmkYThLckVxrgxkCg4EdtKv8Fhkdxs2cMi6uZoFIWQ1Ik0poJ?=
 =?us-ascii?Q?VKBeW/bV0Hn5EiqTlIgO/xRe+bZq5Iy8WrXF7n09LzPwOi4IEyRD2ejylvjj?=
 =?us-ascii?Q?qljGlFyvvcKslCd6y5VJU4evjqjQBuxJE9s+bzh7OQHAlXGLVx2GFkQjxXdN?=
 =?us-ascii?Q?eSgb0XHpFL9t57TgxHn9RAnQUXztnRKT8nQSxIIZ+EQ83lc4bri52yTgMKWm?=
 =?us-ascii?Q?6Vdj4nQmIEPpN5Wm2eadmQb6YS6mBWIc2fRd4v+QjIKZCtyrG/kHhK5DrKkW?=
 =?us-ascii?Q?N9x7TS350g2jAgcl8+UogssWRNhP8PYQ+iwVVKSUzs7V5N25ciRWBUcBXIuv?=
 =?us-ascii?Q?hP/qQS+WKj9khxRh/kZCyT7KpnedKmCgGpZ/JGEfv0KHfuV+JyP5ATJt7Pbo?=
 =?us-ascii?Q?C2cEhTsWqVZXyTUEe8DjM3v/foL/YPYcZWgp29wDPnrqebnIU0ZZ0xIZl9tp?=
 =?us-ascii?Q?mRgiu3/xnx/RUSe+Awm0jg+GeW7enGcFZV0l/ZWiCwp5zIDS+zh2W+waCJB/?=
 =?us-ascii?Q?jI5Hehi04xld6N5L/6XHJMiq8PbjsFWTAia9GiHGGgr4sTf1i9BYpzOAxyro?=
 =?us-ascii?Q?u6mPUtPIc1dPnAaxKViP5MF6I3DqNUFeXMSZ3tzYPR2bGORd7mlxRcUrtV0l?=
 =?us-ascii?Q?sN6oX9fWBYE/jMbDRmFzPUhGkdW13+qsD+ygweMdctfJyweKj/smsrVl1ljX?=
 =?us-ascii?Q?qGzChTcyN+HSeA6IagPhGHSlxcHFSg3M67WKLgSltD1VQ24D7aw7E1B9KVKq?=
 =?us-ascii?Q?sC/Inbg54BQgW9bP2qEhB6pp+ghizkDSqQ5Q8tOyjUbo2atGQgyf/Tza/rWP?=
 =?us-ascii?Q?jmEh60DRpUZ3kjZi7MkQdHhyh4luGeUuJoqFinrV0DLZJH3M0XaOQxY7i794?=
 =?us-ascii?Q?CVDdBTYr1SZJDcymYcAO3Wlo37/7lFyElNyU+eHAKLGHCKlK49Li0Hp8btfo?=
 =?us-ascii?Q?feQN/zVhevLSJ3BZO80lu3RXdQ5qQinqAgD/LyCJue5T0TSnN7Xv07RQQxxt?=
 =?us-ascii?Q?MJFgmcyYf1fPfoxbxVaS73Jpii5p1jc+agspHpusrl4xHCmy+m4lbcrzTma0?=
 =?us-ascii?Q?1lHzYahsmby+yX/fWxr/1rM9ALSwgmaecl8tbJC9epolEG6skcOXGVVEIsqC?=
 =?us-ascii?Q?gh9bM1MqSmM8g2CVkcG0/q0x9o01nYxp13Ygrutc6yVGAZu5RUDSgFz06Jtc?=
 =?us-ascii?Q?bZAfh7BV8HVAJ+eVvwIKdU6nARwpyycB70765XVK5f0YRCJjmJxZip/RTns5?=
 =?us-ascii?Q?EefUMw6xz81L6ty/Rx5iZDMz0ghmR57JOucwfWuF?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: zr9zCe0v8ez+w//tK3cx09gl2SMgMhiCotHPwc3Htn+SBcZyFdJHWkoze6hOSO6oBoTcLUtsJX1CDF4bz27RLIb5NHrNkU83fK6ccIQei0y1jaE2h+EpFPr+DMc+Lo4L61nYvlLGJU1yiA8htWVVjCTIh+Ndc8grwFYYpyFnmalCQ5e4dpsgdDeh2pE887kFM45ImYf1RtO7/R2cW3Se8+KLCJkRX2vX1unsF1IeIRLIigPfSUS075/rnTmg7Eu2gvpd3o9/Xgs/Ro3kkdqLB/S1Fsn+n8CB9KkZMbDpmKHIO7gjP8MW56oC9YqKEAA0E/nGyPvrjL8jhQ0stxCLypNoV/qcQQaM9BwA0+B+cf242hVvHhadu9hd1mdzp0lRIVtdL/alYtaPvFDEMra4sPXf8E1EPwXtLcqSxzMux8nDQYrB8tsey3R8kqyXTi18jOfdblbaWP5KF7mJXAWZ/fKQrhaGNjW2iUY92KzUE9GGrAlGdXDqbucGQaZXJYH4V1kaiYPZZdBGi0WRIkdhh34L2RFmm/p9uitin72lcVJfGTiKkq+li84YbRLNp3wpqPpUG92i8Ub3tqqG2YAf3eoGmVFwNue4HG1WvFNuncQ=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b4cfda87-b8f0-4942-2cb6-08dd97b3276a
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 20 May 2025 15:29:47.4397 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: eKM150oGL8sOcIw4gmEwdI6Mz25P8GMLGbA9HDqRUrQZpIPIDoxxJLFLrrj/raAHA0xoXK1YFmXSs6+KUEPfdQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR10MB4668
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.0.736,FMLib:17.12.80.40
 definitions=2025-05-20_06,2025-05-20_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 malwarescore=0
 mlxscore=0 adultscore=0 spamscore=0 bulkscore=0 phishscore=0
 suspectscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2505070000 definitions=main-2505200126
X-Proofpoint-ORIG-GUID: mdKMPcvjqzH_OwXUezHIS2r-4_TF3nS9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNTIwMDEyNiBTYWx0ZWRfX/ClzF8P9pVcm
 2/1Ggh0K/NlE/uSvlvVvVkuup6hZilBlV/uvuUsgpKY/9UMRwdVPuk11VLnfhcw6sGkVfaxE2ep
 fZ/4iTy0XPqu0l8zx6oeqGkSamubNtlKN/gAnGryqdWXyhTVGkO8Gs6Y7NV9UpFFx/G/MCWuRjz
 SDDSS3RMhHLtXYjTmZ3a+BGN/u0saYa7zxcMMnjZblCTssEmrsmKSuVgW/YqydDK4s5idayJd5M
 BKb8Mt70qUoJTQaHrUt2VCsg+71a6sEKta8xj5Jn5y7hcsYbt7BkzW840Oo9MRbdJn0TGrnjbnD
 1E0bTKvbpfl0kiCDIDXpvRspjAvTNfPI4eYqUaTMUCcYtzLuPs70Xuz5C1mpErvbw7lOP7JyTTE
 /FOIEayNUjhzdA11blAyB1192FCuWwp3Ej06pJLg7VVYscjXEMZfJfYhsw4IhCBstDSs3YsS
X-Authority-Analysis: v=2.4 cv=Qupe3Uyd c=1 sm=1 tr=0 ts=682c9fee b=1 cx=c_pps
 a=qoll8+KPOyaMroiJ2sR5sw==:117 a=qoll8+KPOyaMroiJ2sR5sw==:17
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=wKuvFiaSGQ0qltdbU6+NXLB8nM8=:19
 a=Ol13hO9ccFRV9qXi2t6ftBPywas=:19
 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10 a=dt9VzEwgFbYA:10 a=GoEa3M9JfhUA:10
 a=pGLkceISAAAA:8 a=v16PGBcAo1-ev43BqgYA:9 a=CjuIK1q_8ugA:10 cc=ntf
 awl=host:13189
X-Proofpoint-GUID: mdKMPcvjqzH_OwXUezHIS2r-4_TF3nS9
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org,
 phcoder@gmail.com, development@efficientek.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gTW9uLCBNYXkgMTksIDIwMjUgYXQgMDk6MDM6MTVQTSAtMDUwMCwgQW5kcmV3IEhhbWlsdG9u
IHdyb3RlOgo+IENvcnJlY3QgbnRmc190ZXN0IHRlc3QgZmFpbHVyZXMgYXJvdW5kIGF0dGVtcHRp
bmcgdG8gdmFsaWRhdGUgYXR0cmlidXRlCj4gcnVuIGxpc3QgdmFsdWVzLiBUaGUgY2FsY3VsYXRp
b24gd2FzIGluY29ycmVjdCBmb3IgdGhlICdjdXJyJyB2YXJpYWJsZS4KPiBXaXRoIHByZXZpb3Vz
IGNhbGN1bGF0aW9uLCBzb21lIGZpbGUgc3lzdGVtcyB3b3VsZCBmYWlsIHZhbGlkYXRpb24KPiBk
ZXNwaXRlIGJlaW5nIHdlbGwtZm9ybWVkIGFuZCB2YWxpZC4gVGhpcyB3YXMgY2F1c2VkIGJ5IGlu
Y3JlbWVudGluZwo+ICdjdXJyJyBieSBtaW5fc2l6ZSB3aGljaCBpbmNsdWRlZCBib3RoIHRoZSAo
YWxyZWFkeSBhY2NvdW50ZWQgZm9yKQo+IG1pbl9zaXplIGFzIHdlbGwgYXMgdGhlIHNpemUgb2Yg
dGhlIHJ1biBsaXN0LiBDb3JyZWN0IGJ5IG1ha2luZyBhIG5ldwo+IHZhcmlhYmxlICdydW5fc2l6
ZScgdG8gZGVub3RlIHRoZSBjdXJyZW50IHJ1biBsaXN0IHNpemUgdG8gaW5jcmVtZW50Cj4gYm90
aCAnY3VycicgYW5kICdtaW5fc2l6ZScgc2VwYXJhdGVseS4KPgo+IEZpeGVzOiAwNjdiNmQyMjUg
KGZzL250ZnM6IEltcGxlbWVudCBhdHRyaWJ1dGUgdmVyaWZpY2F0aW9uKQo+Cj4gU2lnbmVkLW9m
Zi1ieTogQW5kcmV3IEhhbWlsdG9uIDxhZGhhbWlsdEBnbWFpbC5jb20+Cj4gLS0tCj4gIGdydWIt
Y29yZS9mcy9udGZzLmMgfCA3ICsrKysrLS0KPiAgMSBmaWxlIGNoYW5nZWQsIDUgaW5zZXJ0aW9u
cygrKSwgMiBkZWxldGlvbnMoLSkKPgo+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvZnMvbnRmcy5j
IGIvZ3J1Yi1jb3JlL2ZzL250ZnMuYwo+IGluZGV4IGIzMTE3YmY5Mi4uM2ViNzAxMTFiIDEwMDY0
NAo+IC0tLSBhL2dydWItY29yZS9mcy9udGZzLmMKPiArKysgYi9ncnViLWNvcmUvZnMvbnRmcy5j
Cj4gQEAgLTgzLDYgKzgzLDcgQEAgdmFsaWRhdGVfYXR0cmlidXRlIChncnViX3VpbnQ4X3QgKmF0
dHIsIHZvaWQgKmVuZCkKPiAgewo+ICAgIGdydWJfc2l6ZV90IGF0dHJfc2l6ZSA9IDA7Cj4gICAg
Z3J1Yl9zaXplX3QgbWluX3NpemUgPSAwOwo+ICsgIGdydWJfc2l6ZV90IHJ1bl9zaXplID0gMDsK
PiAgICBncnViX3NpemVfdCBzcGFyZSA9IChncnViX3VpbnQ4X3QgKikgZW5kIC0gYXR0cjsKPiAg
ICAvKgo+ICAgICAqIEp1c3QgdXNlZCBhcyBhIHRlbXBvcmFyeSB2YXJpYWJsZSB0byB0cnkgYW5k
IGRlYWwgd2l0aCBjYXNlcyB3aGVyZSBzb21lb25lCj4gQEAgLTE3NCw4ICsxNzUsMTAgQEAgdmFs
aWRhdGVfYXR0cmlidXRlIChncnViX3VpbnQ4X3QgKmF0dHIsIHZvaWQgKmVuZCkKPiAgCSAgICog
VGhlc2UgZGlyZWN0bHkgZm9sbG93IHRoZSBoZWFkZXIgYnl0ZSwgc28gd2UgdXNlIHRoZW0gdG8g
dXBkYXRlCj4gIAkgICAqIHRoZSBtaW5pbXVtIHNpemUuCj4gIAkgICAqLwoKSWYgeW91IHVwZGF0
ZSB0aGUgY29kZSBiZWxvdyBzaG91bGQgbm90IHlvdSB1cGRhdGUgdGhlIGNvbW1lbnQgYWJvdmU/
Cgo+IC0JICBtaW5fc2l6ZSArPSAoYXR0cltjdXJyXSAmIDB4NykgKyAoKGF0dHJbY3Vycl0gPj4g
NCkgJiAweDcpOwo+IC0JICBjdXJyICs9IG1pbl9zaXplOwo+ICsJICBydW5fc2l6ZSA9IChhdHRy
W2N1cnJdICYgMHg3KSArICgoYXR0cltjdXJyXSA+PiA0KSAmIDB4Nyk7Cj4gKwkgIGN1cnIgKz0g
cnVuX3NpemU7Cj4gKwkgIGN1cnIrKzsKClRoaXMuLi4KCj4gKwkgIG1pbl9zaXplICs9IHJ1bl9z
aXplOwo+ICAJICBtaW5fc2l6ZSsrOwoKLi4uIGFuZCB0aGlzIGxvb2sgc3RyYW5nZSBldmVuIGlm
IHRoZXkgYXJlIGNvcnJlY3QuIFNvLCB0byBtYWtlIHRoaW5ncwpjbGVhciBJIHdvdWxkIGV4dGVu
ZCBjb21tZW50IGFib3ZlIHdpdGggZGVzY3JpcHRpb24gd2h5IGFkZGl0aW9uYWwKaW5jcmVtZW50
cyBhcmUgbmVlZGVkLgoKRGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcK
aHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
