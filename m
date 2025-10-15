Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D9B33CCD18E
	for <grub-devel@archiver.kernel.org>; Wed, 15 Oct 2025 13:32:24 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v91bd-0001nm-W4; Wed, 15 Oct 2025 09:31:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1v91bY-0001n8-JD
 for grub-devel@gnu.org; Wed, 15 Oct 2025 09:31:49 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1v91bM-0004dE-AD
 for grub-devel@gnu.org; Wed, 15 Oct 2025 09:31:47 -0400
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 59FCuCLj004904;
 Wed, 15 Oct 2025 13:31:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2025-04-25; bh=mLFaDBYj5v+jxnFF+l
 3DWx00iomxe29MrBuL1GU6Z68=; b=gXVHbw+0Cfrp+3gEVw8HZAQiTHlxDHePAf
 8mzeLc9uJ0q8ew2XFDMJBH62/COPZS1iqHkii01FrnwhRDzc/K2NSdVj3b793VXi
 30Qi0otLChFC4wHFLnKM5ONuTQQC6zMyn6SYEdq/QXkTugivQ7FjaFH+l5eQKFGH
 p4EyYjfoKqbSSexMPRi923UIKvstJ9AYhgv5fqn+xAaV69QPMIfevynOlS4tKBB1
 wvMo7wCGViPZM/u12XPNdkvrM43YJgS/mPb0M9oQaJgnPLierTFEYmbZhMsSpwUd
 xmA23oiiFHTf/KRJP3KBoptC9r4j8A2CD+nfu7u1tn49DZ/SX9Ug==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 49qdnc6ngt-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 15 Oct 2025 13:31:04 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 59FBoDfM017408; Wed, 15 Oct 2025 13:31:03 GMT
Received: from dm1pr04cu001.outbound.protection.outlook.com
 (mail-centralusazon11010061.outbound.protection.outlook.com [52.101.61.61])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 49qdpa3t4y-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 15 Oct 2025 13:31:03 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zVNFYucw7xlkrFlyr+uBPPaIJ7y2m3lQGHnGqt6IT7Oo8qidITKIkBMjxTi7V6fco0Irs3wES2eZuBkE1kYvWZSkXMZGlXKf623P8BDs2afoG3aiiLxSQn7Ct2tfDBC47z8g2uuuQvXAzQ9fQiiVyMPflyHqnKb33BkUHwov9Ud/26a0ztLWkCKQukNjU1S8n+K68mlOjVbMAcP/dVxPIDTcTYcfsZGOQkswuS56+UvLTbaIfRKHeCcrtzMu4a8uqtHhBv1CxPvvr7dA7yW0RC+IjkXW9lr2ovjzm4ii746KazYhhx5jFhtQ5IZu7A1aEt1UsduQdudFDKERTsYbhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mLFaDBYj5v+jxnFF+l3DWx00iomxe29MrBuL1GU6Z68=;
 b=AuRM1zpm2HTU+lujep9KtWGml18v2lCO1VOnwvXiuztQScY3qsy8iW+e5yNZ7z2dwAuyNFVTJuwgb9Zt4s5dXoyyTKsYWlA/cV9jCpTGMHyUKT0rvLgJk3VCnFI+aM5KGx3W6iN+7dcyl+Q1IabqxWJEoKfnOV2Xk6SiugIHxGD4DMJprWqpcznjJVuIphsajCUzI8Lo3D/Pnr5J+veP0zwzLqK3NEoyNSZPAURO0esBspU6rKA/p7+pC/FBmV2J3FN6q0sG4Rd9UuFWYcwkdtO9XiUkt0LHXnJqcz9sZcLgbQiz7YQ9wjdyBEYOzOV1AJ4zr+yBeoz0tmEoadEyfw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mLFaDBYj5v+jxnFF+l3DWx00iomxe29MrBuL1GU6Z68=;
 b=gZ9ZzR14hMXsgsKd3fHFRZMMQxkBygFgDuJcqQlIXo4qs1eGwvNJXPUGtQ/rUGGIC6QpASNCNpNtA/xvRb1huWUZYQfA545kOWWXQNcKjJBtyRuYkc6ovwrSbq+tkhj/Hn0tkk97GOeZM1jDmT45cflBFtTanhDd7Z2bkaggPyA=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by BN0PR10MB4918.namprd10.prod.outlook.com (2603:10b6:408:12e::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9228.12; Wed, 15 Oct
 2025 13:31:00 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b%5]) with mapi id 15.20.9228.012; Wed, 15 Oct 2025
 13:31:00 +0000
Date: Wed, 15 Oct 2025 15:30:53 +0200
To: Andrew Hamilton <adhamilt@gmail.com>
Subject: Re: [PATCH v2 0/1] Correct Video Corruption for EFI Plus Bochs/Cirrus
Message-ID: <aO+iDXshBP5Mxnkm@tomti.i.net-space.pl>
References: <20250930022340.146838-1-adhamilt@gmail.com>
 <20251014085926.27196-1-safinaskar@gmail.com>
 <CA+04=DaY8DRLGpDTTgQ3sihCC5YuCHbuoDCSGCeAHqP0ttXNPg@mail.gmail.com>
Content-Disposition: inline
In-Reply-To: <CA+04=DaY8DRLGpDTTgQ3sihCC5YuCHbuoDCSGCeAHqP0ttXNPg@mail.gmail.com>
X-ClientProxiedBy: BE1P281CA0290.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:8a::11) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|BN0PR10MB4918:EE_
X-MS-Office365-Filtering-Correlation-Id: 6ad28499-091a-4448-73af-08de0bef13d6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|376014|1800799024|7053199007;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?kW3POjptvem3wRS4PQHj5jjyIlEUUTLHHO5MgPUavcaG7TGY0/4lEb7RwRQR?=
 =?us-ascii?Q?BKjb3nTU5dQcDU3TMQ3WirD0vrUS/WyFIc6qf1fEsU+LcsQAMKO4FK3IuOIv?=
 =?us-ascii?Q?2SbU5jfiKSGnpqdK69QPencn5Tf6cZofXJAtBaXO7XB5K0BIIAlxUSgg/ahc?=
 =?us-ascii?Q?FloXd4506HfH1fyo7FVG7xK2kvlt0VzBu25Ath4veyXVovWRDG6aQCQOA9Xz?=
 =?us-ascii?Q?memrdLDjWfRmYmzM2z7pPLT7UsU0rlajQl3L0+Au0I5Cv9yLyp5bBrY4qVr6?=
 =?us-ascii?Q?2SkQRcBmDiUC0VrFKbJro31JsQtE37lX79s7f6GWDNVh0Opd1pg/cas98C2W?=
 =?us-ascii?Q?swVD2OF/kgA9UuVSuFn6KL2RmJyRcdlKMszrUA4Vj8xDQP9NPP1EXBPcEky4?=
 =?us-ascii?Q?tEGht0r3ISk2hyfcGSgGjuXQwthoEI3YiL58MqH1sV3P8k2JHFknueF2W6oZ?=
 =?us-ascii?Q?Emkp+xA77xFnbjku+VQjRLle3btgXAJlAVcDjo0SK0e149kTFN7nEFfTBffO?=
 =?us-ascii?Q?kSr3dIaVK2EmlCZVa1bJemUM9Nd6/nS1AKGCjQWhPdpo/oaj08lTlCusiQb4?=
 =?us-ascii?Q?34C79TvlY6yjaTCpYDelpyzUOUGIzvjiTMe4oI42KJZLzk6fsEb2QIiom2sL?=
 =?us-ascii?Q?VnhFjp+M1nsjxoYxELF9ccTK2m4LnKLs9NU3FDCzfTZ0wOpQhVymK3SBoHY1?=
 =?us-ascii?Q?u/zypOiS6j5dTLW7Q5UsaE3avuRmHT7Brf1VggoblJOF6Cfyxm1pQu4kZ8Zp?=
 =?us-ascii?Q?h7TTxEKWRMYZvEhkx5shxQHqGu/P7rnKDa76L9E+jBLoy7+yuxvnX8fVlD7X?=
 =?us-ascii?Q?1kyKyq7lYAXQ4k/L1wFjMy20hVG7F0mx4cIGERA9yi8y10LpCnjMsN8RsWxe?=
 =?us-ascii?Q?Sp60AeAp5xU/ge3rJnnWYP2nRi2lV06QUrw0shnaiisJPlSG6RwWMtdTG9ip?=
 =?us-ascii?Q?fIv4MYYffic3ZfMcu53TxcxNKuOiTYVFx6QfXHMQJucqhvCJzImZL0Meg06/?=
 =?us-ascii?Q?8cK7agFEdy/4RpYeZySLUcjgDKOSb07XyBDtaa5U0W2JJhiNyz727rbzQoCp?=
 =?us-ascii?Q?yWKKnePr/EwbrijZrj2RSoHJGXw6kiZsC23rpSxt76VRYTEynBAwSL/XU2rf?=
 =?us-ascii?Q?XTLbSoy+tJBcl8WW4c+xxUxSJNFefngueRx+rcBoz9S4DNXGKEep4YcAPP29?=
 =?us-ascii?Q?+Uh/QGShJzX35if6B1JiDPGborIp/EbyE3YM6wjbXs+TcKphffyaWzYn1V6l?=
 =?us-ascii?Q?VRnj3KwK7UNylFmqlnPRNJmGICNMUYN/hypa/7aYxWk0MnZbQRqqygQZLGtp?=
 =?us-ascii?Q?MRlIj+VxyJDw2W9BXgxx6LVvM8U6+t+nYmJ85rwK8CIqXnxqeF1aKrZguyDE?=
 =?us-ascii?Q?iICApBkq0JcivUM1K+FRRBCx+AkVN0cqNrMLD1jzoBiU4gYvrKhX3X0WKnk/?=
 =?us-ascii?Q?ghABMs8Sk4Cg1XI/mSkTsNs7kQYgBM1P+iOi+ZB//+aNABRNts6XXQ=3D=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024)(7053199007); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?nDTHMl+ythGNmxtfxz+TxOe8rR0UyLVsQGawvGpYXotiBfpOWYFRRfAwhhaq?=
 =?us-ascii?Q?bEEl3xjrAwSGkwPhmZFn4x9ANTqAmG98I5vIjaDDRHH/kKDdjGx/EY4Fsp6J?=
 =?us-ascii?Q?TQZOfo3hS0b1SGa8ofquLZqi86wcDMwywUBH7V1HI851G3sPxU6jzuTO1tRG?=
 =?us-ascii?Q?u06s1EP6+MLodqStFSqMdBuo3xo4xNHJPusXQR5o37DOw/2xTToORdUHgd9D?=
 =?us-ascii?Q?X7cVaqQvdfkLb9sl8ICn21rAoCZ2ZexA6jVHVmZNR6VYqA53o56IXMSdoyQa?=
 =?us-ascii?Q?ZUfI0Saa9UowKaAEumUB1DG/21uJ5ra30N84i4B4BH4SizEywpYjqhNw8XVl?=
 =?us-ascii?Q?dv4fwLd8gYXrUBgk6ZZYL9cZ/2dis+wAdPSReYZ/hNwoijZMGNrTBioAcb48?=
 =?us-ascii?Q?d+b+arwVDrZQ7Lb6gZrArB7bOaQZtNX3WA8mzl97cnE9V/Jb9ZhJEQ/kr7dP?=
 =?us-ascii?Q?2VwtxJw35wY+sjtJ64wmKo8/TWXnatKpC58nSAkHqG6siycbfQTJNzjw6Erj?=
 =?us-ascii?Q?bntf5Z+THcRb/Mhsp5yF5+RjF/T2L9/m+YmEex2pw1qVFahiO0uE81rA5kih?=
 =?us-ascii?Q?d5Nwwkgggk870JZF72x/Zeeok1yQFTDMTkJRRHo4kAqVoQBtiyH/5l/cuaic?=
 =?us-ascii?Q?RyBElreLf7/5VH1xGT9V5ZXKLepx5jnUQ665z3d+8jqGVjo3MtOKxParDsk6?=
 =?us-ascii?Q?urOpSA4xahp9heZuAV6M/9xpGpfYZb/vKDMFcSLWuPcnMYm8BHUnvEyKU9ox?=
 =?us-ascii?Q?PCg6z3l1sr9PhItNHtlEj4avHimCTp7btCKv317v7s+hhXCKyIeR0RFavhpN?=
 =?us-ascii?Q?lhBfXqMAyxKr7TZkll2L1LQdhXljnp5XQdM7OGdxSkI3acm9dEV5pKZYb2MG?=
 =?us-ascii?Q?tX9zOjiukxNwbysHjaBmn1f94iiSNbDjgVs+AvAGV60TQxPgGMD2GnfqMsBK?=
 =?us-ascii?Q?APtTES7vELwJh2RYgXw8vPcxyVPLOH4yV4/75RrQVrJX2svNRRkiNHdgxnf2?=
 =?us-ascii?Q?HfWFAqCTfApf+cpFESgtmEjB2BSRsfzT/zhzeOcFgPkffeH7FUTTVEYqwn11?=
 =?us-ascii?Q?jgB5WMld3HSIdIovIs+aC5xi3YAVh8LQQsgC8GfVsM88Azlc3DdWl1hPFV2e?=
 =?us-ascii?Q?yTyNvw310/wx9dSFVpZ4W9SR3Z3xhLdOXoo1Wb6ajmFmUBOm8b3yCG1dcJoQ?=
 =?us-ascii?Q?1lZ+sk8I09SuP4qIyfQqfdTHn2gNrT87DB7oVQqabWlAqbFmn9IpyUHDSbNG?=
 =?us-ascii?Q?kxaNYXKauUt/ZYJHXcGjiUEvnvST/ThuQtpT1O8eyzuQqfFmcKz8lkvfsVkD?=
 =?us-ascii?Q?yGrbB9ahDCbUTPaMbuStTLcCuC/Ft9pC2myLt6D5wqUlsDZyAAyDy0rQKuzf?=
 =?us-ascii?Q?8xzR8qJT7grWNi5HBD7iMql+4vpJJAolRxRZeO74d5j32nFfbLYOWOkDPYfR?=
 =?us-ascii?Q?I3xAf+88PlY6iR+sVheqXPnc63vs+2uB5kePFkT9fKEWD5O7oABvGvk+9uMf?=
 =?us-ascii?Q?mbFjUWs2x6TwEDuNh2ulV1aiuZRh7mCxazXbx30f63DfEwsN5a3Ht5RUe8cQ?=
 =?us-ascii?Q?+Ezi2a+Ll8eNA+f8vX2Gf7r4jhQTVa2liCLNu8TN?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: 7FijlctOju1Gyhy96ubl/I0WhZNpRAxahuJtaaxrBqurwR7IsO4fc+ruRKN0CA2N2icizmEgsEFY0PmD0/tzTvXKrxhYBlzn5vM+6soLUt0QEGn6ZXNMPYVG3g/YOj1Z6gXxON7Ese3ZMJGqQCgDHDPXH6iQIfvrWu66yBFLqrRPwnWCqmlljNFqgCx98zObpaaDlYOB7kjHr47WBY9rA7q3m/n2bfjM0U9cIDkIg65JMjaFCsjMqHiP5+SkjQBAQtcTjFR4PcEC9JKuO+cA2YE9L2mTv0zJgsTU7qZ87sbbzhHWmoMT30Bw5ur1ZEl8c3F+tlwAtPn/iEfOMR1NUTlbapg4GXR//NfP786rdmpSLZQvP0hGbdTzecNdsFDWkFYHlCIt+WVpbP/yGksxaOQKXMXZ3Pi6ZkzexDZGRF2Qu9d5pcfWLbCnP07sukfMItcsRyRoUEkifrIAYc01dJ82KMTbiqJBU9pDoC4Lyn0mP1pU47DKGmIVJz02N6gc9DSBJQIckPQh7gAac3421/Jqan6TLaB8g9h5m0Hu/XlWdwigfKvoZ74SFDA3BwjtA5Dc1jrbbFGXcFqBSkWzUDT54j5XqutmtL5yifkRarU=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6ad28499-091a-4448-73af-08de0bef13d6
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Oct 2025 13:30:59.9033 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XPhjP6tqhKo4xC9CJBvYakuIaI1TigIdxEM+W2Cgchw1m0JqKqwfBUFjp0HBoXo70YbR2/vlQpPtq7xppBAfpQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN0PR10MB4918
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-10-15_05,2025-10-13_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 suspectscore=0
 mlxlogscore=899 adultscore=0 bulkscore=0 spamscore=0 phishscore=0
 malwarescore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2510020000 definitions=main-2510150105
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMDExMDAwNiBTYWx0ZWRfX8TUz/e8jiID2
 wlOEHtydV+Lacx6rQuCxr5E/ZBAhAc+MWuG6aHuCvG9R+xdSdQIfOWsOHfmFLhGuK15TdMoxPEr
 C2Ki/h6zAo7qUVKql8P7deMm8CaHSEB6WQeCc7vZkh2xj6iL+LQKdwPMxFMqJC59fgw95Bav1OF
 BvadSW/URqW/HAB/wPLO8MrSUUnfYhpCm8ONwSv/VjWiqL6Cok0r7wrLnTXXRPSJG65sI0LNmRm
 gSQdauCxVNiqGhcAba957/+tQeK5CbZ3Ns79XJM12Unk0TaJG4iRrzD4tzMXEGnAvaYKBOQhOPI
 eHML9OvgRQLSLDYZsPCmYQQwluiIaZDcnENU5ObNTFs3UNwXApWmbAcwpgRloMAXhjrzay918N9
 i1gF0Rtgz7IYu0tJ2BStPsCJwAHQXg==
X-Proofpoint-GUID: qvTRuN2Ac_t4NWodkmNtRMm9XOLc0jup
X-Authority-Analysis: v=2.4 cv=ReCdyltv c=1 sm=1 tr=0 ts=68efa218 cx=c_pps
 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:117 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=x6icFKpwvdMA:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=042ZKnkSl80gHUZYyd8A:9 a=CjuIK1q_8ugA:10
 a=cPQSjfK2_nFv0Q5t_7PE:22
X-Proofpoint-ORIG-GUID: qvTRuN2Ac_t4NWodkmNtRMm9XOLc0jup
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>, Askar Safin <safinaskar@gmail.com>,
 benh@debian.org, bluca@debian.org, grub-devel@gnu.org, kibi@debian.org,
 safinaskar@zohomail.com, phcoder@gmail.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVHVlLCBPY3QgMTQsIDIwMjUgYXQgMTA6MTc6NDVBTSAtMDUwMCwgQW5kcmV3IEhhbWlsdG9u
IHdyb3RlOgo+IERhbmllbCAtIGNhbiB5b3UgdGFrZSBhIGxvb2sgYXQgdGhpcyBvbmUgdG8gc2Vl
IGlmIHdlIGNhbiBnZXQgaXQgcHVsbGVkIGluIHRvCj4gaGVscCB0aG9zZSBhZmZlY3RlZCBieSB0
aGlzIGlzc3VlPwoKSSBhbSBub3QgZW50aXJlbHkgc3VyZSBpdCBbMV0gaXMgY29ycmVjdC4gSSBo
YXZlIHBpbmdlZCBhbmQgQ0MtZWQgVmxhZGltaXIuLi4KCkRhbmllbAoKWzFdIGh0dHBzOi8vbG9y
ZS5rZXJuZWwub3JnL2dydWItZGV2ZWwvMjAyNTA5MzAwMjIzNDAuMTQ2ODM4LTEtYWRoYW1pbHRA
Z21haWwuY29tLwoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlz
dHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
