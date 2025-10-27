Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2A01DCCF9EF
	for <grub-devel@archiver.kernel.org>; Mon, 27 Oct 2025 17:06:38 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vDQfP-0000qa-1p; Mon, 27 Oct 2025 13:06:02 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1vDQfA-0000oq-KF
 for grub-devel@gnu.org; Mon, 27 Oct 2025 13:05:46 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1vDQf2-0002R8-GF
 for grub-devel@gnu.org; Mon, 27 Oct 2025 13:05:43 -0400
Received: from pps.filterd (m0333521.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 59RDYFnE012300;
 Mon, 27 Oct 2025 17:05:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2025-04-25; bh=PIFFRPjRmqIwgz8baw
 5+UNG+qZpb8VsK2ZRGht7HFL4=; b=kAcsLnqPxTgX92h0CjqjOR8KuedlNst/KU
 G3MEczIq9+3HKQ6uWKvjMJzngrcSvzfCLKqMjT2PsF5hh1yqOkgjmFF67+wZZZVH
 rxnVAKy9aTDaVsUSKo2JM++8hDBKCxBU+z/rw8e6rdriOmWc5ZvI7m1qUTbl+9Er
 iMOknO4MrWJHOxHGcxt00HVGX3BQuBcq7+sk6rOKr1ISyCzVKuYxR8WhWsbGc+Rp
 4N5AgqbaqQ9ZPP7IbtpRV3zHuk1ZYGWR2eOzxRzPk1UObiHfZ+BNJdj6zeR5kjvj
 ASESaz/c9ltA4kRSV5UBzHDpdW170HyL+LBs1HI5lTpYmDwMY+Sg==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4a232usg38-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 27 Oct 2025 17:05:27 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 59RGTVrR025790; Mon, 27 Oct 2025 17:05:27 GMT
Received: from ph8pr06cu001.outbound.protection.outlook.com
 (mail-westus3azon11012032.outbound.protection.outlook.com [40.107.209.32])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 4a0n07a6yx-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 27 Oct 2025 17:05:27 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=p0Ei7Qn6b6U3Ep+4LK1ur4ymLBkxEDuSoplUYaTcYbzF3ozgvM+JYQX6V4QBgO4K9EqCYWfbYOkqICiEohhkrxbVmgEnsFZ/u2XSfNBGUkaFlx79AAYfSnmIVtGzt3dLDHzHQxsuGxHRS99gIZyU6dZT3ztyQLKUFgxllv2PPFxJ219uyD98gFtNf+OLj1fjcMH3Jg3Nr6Z3ZlNcXBRO3mKHu7jYfvPhE/K9urFUvHJcEN+kS7iBz+DXBNhXbWhl9a3f8DDlNbXuYKcv4ZdVphx7xdE+0E81/YwNQCikczBhTaIIp2p+da+CgJUzDGVeRvhHmTsb7okW1YwW4EOpKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PIFFRPjRmqIwgz8baw5+UNG+qZpb8VsK2ZRGht7HFL4=;
 b=JVd1le5UWdUzdXxTQhZaa0Nv6lBU48WY0qb8Xx99fmNzPlvkwgC9rsiZP8mUSoR9zp1QU0QnHBhySazkXIcigTFSPfNpUrSH8YFhtdXo9MEzsvRpt8QSYJlOH0orBZvwCvyFqzNQS4FPk96d2t4+tQ8Z+1dMWqc2uEXPlDFazb0t5f6ALp/vGL+eQj3paG/l3snvL5AyeP4ojS08RRZeaYZOf3cWxARQ5aLOTBi4SIg/Hy/G3fUo58yLsIZYlv0s+zitcDUB+xY+iEuXcX13tQgU0g4ehqNwr7ZlJU0AOOHJd2p9SQU5IN5850YnRW829j6iDA2jfjP0nKYtTyZTzw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PIFFRPjRmqIwgz8baw5+UNG+qZpb8VsK2ZRGht7HFL4=;
 b=f1FZGsLYl/qQ+I83ZUrqkOlHxo4ysMHjQ44+0IrsOwxlXs6DQT6b8X6ImMoLF/00BVfENVqU5XJpBFmr17lRfX8lYR7UG7PgwehpV5P+uwD+P9vnAZejJ/INM+9I6+0C5zEJoYKIohHig858izJOApBhAxbTkUhvyGlYcpLe0yI=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by SA2PR10MB4812.namprd10.prod.outlook.com (2603:10b6:806:115::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9253.18; Mon, 27 Oct
 2025 17:05:25 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b%5]) with mapi id 15.20.9253.018; Mon, 27 Oct 2025
 17:05:25 +0000
To: grub-devel@gnu.org
Subject: [PATCH 1/2] windows: Fix relocation sections generation during module
 conversion from PE to ELF
Date: Mon, 27 Oct 2025 18:05:01 +0100
Message-Id: <20251027170502.18214-2-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20251027170502.18214-1-daniel.kiper@oracle.com>
References: <20251027170502.18214-1-daniel.kiper@oracle.com>
X-ClientProxiedBy: BE1P281CA0069.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:26::10) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|SA2PR10MB4812:EE_
X-MS-Office365-Filtering-Correlation-Id: a8701601-8e6f-4ef8-53ea-08de157b058d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|376014;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?pRgc79lCAbE2SoyY2blnS1qLIcsoyoDovkm+NYgw0ST2v7lGB17hbBaafEGm?=
 =?us-ascii?Q?Pe3Go10OMOTZfdNjIKbc80HjotdzzuV9V2DwiMUGJi8MsMERbqydw+Ssx58X?=
 =?us-ascii?Q?UtWI+bq22LUOjkIthI8LnHUuURz7qFETuMW9YvFuvTQ9he37PRjLEcM0PxmQ?=
 =?us-ascii?Q?WFO+f60A0KuIMyRgtgePjJVLDNmtuxKSZUdw24tFkxu2dQY9+F+n4YLuelUb?=
 =?us-ascii?Q?lfKOBvKKihIuJZGdVIYYhAe75dqqzuu6a4AvvTu418GSacwXWL3eLi6SysBC?=
 =?us-ascii?Q?ZWz8MsedX9hMdoTeK/CoPuOG0OVXt4vxjL65nSCb9LAEbPQDL+nfbS++TPgd?=
 =?us-ascii?Q?E1WewttkjP0er8CNFvSdWfetHJECnpyvKfWFc8cPfP+RnhrpmmgPYnemm8jD?=
 =?us-ascii?Q?Oux/1FTrtUbxaUyprNqaNCGTpfOweOBRbSEgacp9cyT7FXN6vZdhqUCmVqTW?=
 =?us-ascii?Q?SicVSufjGib06QS7l3PbAvuhWREd9IYN7lpFOM0istFkq1Vzl79XaKwNmcF4?=
 =?us-ascii?Q?6BsUmetc2+9CujPT+6QrKGAQd/BRfmRkcOqquRYOXZvfk/ZNCa8achgCOcms?=
 =?us-ascii?Q?sVKkqTB6oRe9QQpiI2AIlNGk0vBSaAiAIJSk0RpyYsHnZJGPdzEn5XeNcd83?=
 =?us-ascii?Q?9nrpp7jmg3MRBjkLOKt15whF9I3VBEV1YNbLb6c/cQ7BiWVyAzDW3CYnxwCB?=
 =?us-ascii?Q?PqWx+grr/lyqSXUH0SXl9l/TI8KcQnshogocwaF6xyDZ5Tf35eFjThrX+nWD?=
 =?us-ascii?Q?E3n6vgNNgGnmUgErY84wOZtow6EPatLNmQdybaR3VFN7besTSJ7r12VNxAUz?=
 =?us-ascii?Q?CqquWpdGluBHrqgSsWAYfd/k2w6rjl2e1u1CQp8/pOK2cB5ygYuQFn1ZTDdE?=
 =?us-ascii?Q?bJ/G5+SmzT+xAmfjE4PqyOl0W4K3z/XEhz5jvGUlRewT9bMeCo4anSj+EzNb?=
 =?us-ascii?Q?bm53nrFmMLegR5WdDiOJMQGrLKtEpLuOjIqTAT5+pCVko6Wiud4WHXIPV+Ve?=
 =?us-ascii?Q?pfwzsJ4/6LhmGdfRdczsOAU9bOtr5eUmQhUQ2egrb32kq/gds7FcjHYBA8oo?=
 =?us-ascii?Q?Lq/VXtOxbWzW7HMAmlQTuFnryvzQmNNT6cuwuTdNHjXoFaAlnnqG49cSzEud?=
 =?us-ascii?Q?Ygef/Ttv94UfPsdYbC0FUxdq89c4oRRCv1fR/J8S1SCBxEGLryYp3SxNDuZ6?=
 =?us-ascii?Q?DGqo+wB2mTkZxuXixW9PfvOWZPqWVZwCoFfpbwaAUpQEx+Mb25cy7dTD6pQL?=
 =?us-ascii?Q?CpJpUdPQy2irC/hjlhqgaSaB7NLo3uOl4khUkh/iSMKqmZYbiBzUA3T8ASzy?=
 =?us-ascii?Q?FIF6wjwHQIWbcqzj6RE6Vf2IoIvOBXKGkLP1slarG1YMIIqOC2jpyZeCg60l?=
 =?us-ascii?Q?la/Kg/pLcRz9ObqFFTuPPOgmdRg8vuNceb6T/vp8uELvWj/pRchwVpr4REfd?=
 =?us-ascii?Q?EtlAQgF7SVTOwSk564ZXwSBsWVHWlCuc?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ESsuvnjdVsTNnBtPvbGfaNtdrtWB2xPxtxhWBbDze7HGtOgzBqJ/p8fbK8js?=
 =?us-ascii?Q?379fHm3bbvRiBux0PiWEa68Jv2hLQTZgvV0nIR4GYP13vSh5gQiTw6YHKvxv?=
 =?us-ascii?Q?o40cXwS60DNKgdhTIa3TkupQITVyuxvNMDEfvHEUYZIClp7aeKtgtPBIMOCf?=
 =?us-ascii?Q?SrlHiADoheY+6vQvuDKNu+uqXES8mhkWlaBpT0EUmdKJly8+QLUnjxwT2+X0?=
 =?us-ascii?Q?Qmq9qRnrQ8r6BFKX4fo72wJ4cX2YMut7KaqJpNdISUUW1pUw4Fhp9qrh2MXD?=
 =?us-ascii?Q?f4R5wxdiedFt1yjzFdduW8JOOyVHqC8GGEyUuvZl2c7V1Hnltq9/Xs+zGxQn?=
 =?us-ascii?Q?ZYN9YPlwp2di2lsD3Kwjv9Y9VIsAcJ+OGDXE/4ZEUgjSMvcIq937DyQEkyDH?=
 =?us-ascii?Q?VQ31FqErlMvCYGXjWFmXP7i7AoDa9hh3iK0Q7Cu1yKRkDafUeZZlyV9a2Jw+?=
 =?us-ascii?Q?WaMdw1mzFEz4k3bWc//1f256Eb/d9DgLd1txc8NrgKZKPkVZ1h9llIyxgdh6?=
 =?us-ascii?Q?y0pWTqzqp623JX1H4yF0Ir/PiyiuXI9HrfrTObZAB3mj5fdfqrdauyiWH7CL?=
 =?us-ascii?Q?5Qegg27yonI6EgLcnR+w7Q+sLQtXuxgRoExiopt5VjFS26Quyl37PBsXNSKv?=
 =?us-ascii?Q?Ld3vxA/7YGcS4VltS9q3/2/xWBkbqQZxb3P8dN3y0LmEjuk9L2UIUazLo5Ff?=
 =?us-ascii?Q?v7ZWvME8J5czXMTngs9LmpCaSlVIPLOLanqWihZTEaAoFua5LjGG/0hRIVyr?=
 =?us-ascii?Q?FyQSYxQyCAvGC0HOTaic8T8q9yX2kYalQh5toZfipYyF4CfKVafVT7O/A/be?=
 =?us-ascii?Q?BIzixJERrKCv1uxwnt6VknKyEA3Ikd6DpmHgWHUpZJCplqurZOtMkLLgFDgF?=
 =?us-ascii?Q?KZBxPdPA0ow1wTXd1EPLIijwQCWt7lDQ3ik/UrfUU8HnvrmHIPnDMrk0rHie?=
 =?us-ascii?Q?mP/HN3FmlOR+31Q4bX/azbxBHTrbYQy2+5+S6OqVRGJWihlZaTNeo0vLr6wV?=
 =?us-ascii?Q?D1PvBWH50ayYynrPjhXCAXS9TA25Z1ZzJkxrHySp5VPTMC8VKDmYVf9RAJlg?=
 =?us-ascii?Q?yzknl8peKiXQAd6q/KHlSAQ0Wt9uy+k5rV6KHuzFjM7W6W3fbPQEdO873JWG?=
 =?us-ascii?Q?PJ344lIMgd69hjuFs7s+luIU4wgrfp9CImHs8io3gWzbHtwcRAMIVfjPC032?=
 =?us-ascii?Q?IZh9mdIuzbTPmbkIvAt6RXq04tKopJLbR16vvrL1/gW7s2CS2aa/BoLo8+57?=
 =?us-ascii?Q?duG+u55dKUnHW5EHEVSFnAAlYJqZaaXKilLqM2TN/EhbDLKNUrF1VcnnV8dW?=
 =?us-ascii?Q?uN9F0zDszEUFPJi9xfBTUopR4ugCXcwWQWE4FoehZ44CKU9zHh9eD1tP/IL7?=
 =?us-ascii?Q?5N+CwrdZF2yqYliH9Ho/yOTxmD1w0HFgeguSFKnN9w8Yi6q035h7gpQDlZK3?=
 =?us-ascii?Q?mV/eLqO6SnVzI6CKNsk16fsintfTcd05XHcDIFlHJECttBOyPsLj1tJwynEi?=
 =?us-ascii?Q?oq9l8YRr/mYz7A+LmDfZedocKQRB1/soeU6/PZdozXHvMMxRdkMDmadyzxbl?=
 =?us-ascii?Q?oIcpVDGeDOlK9/6aAD51AANZAEuKSEZKAlv++iFr?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: xRoUPOhEGBWUF5bJOknfm3a6uvBPs46idFTqmEsSqX8nGCH6w/rbKiD+qEb1hVjl20jAnx3fFYxxpY2pWmdtrud/yxkjw/TJm8g+jBcbs9MNoyE2tLWxdm/4t1P7oWzz4MCO7U1QnI5K/rkJNFGJOOiThtMwoLZlqfqjYw8FhiKuA29BfUvpicsjUIXVbYJ4TywZBtAa5vsMl9f2FAo0pi3Ys03lb1TQMgyYIehPjIH9XG7u4bYljqbiDk6plKs0Ew7y2+XfXkCNYqmlS/EIeHtO8P3IElQolx6YVzfn/Xb4szJRb7H/jV4CJ6xZOdmQ8Mmvga/lEY1hTu2x+DN7i0TrlcTKP6nxlKu89UCaP7TN5HDJ/SuuBRF7fEAaPkGeWNwCJI3k1JZ8I4ax5GtnXeC0SswaTK+81F0mNRsXFCXpja9d2ru0CPqTd9R5RXffatLB51g9PVOjQPBDEbLCybNnex2Y0+4Z13lK1NvLUA4eB77nyKamDOCm3GyGbcOvP/G5f3OJyR2he7b496G45X7zURYnPaKtKlE/RhmyShMAyLuA1JqgMnLGTwVME5kMPRLxpEzcbA6cG5/VjnsfjQ4ClW2soe+bNFlCchFQKTw=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a8701601-8e6f-4ef8-53ea-08de157b058d
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 27 Oct 2025 17:05:25.3672 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5gFgKLC+ckrtrczDbnkhLChcB1RztG+5v1FAbUKdyoZBodsWB8PwLOHtvo2A/w38cAWuhaIDRzp69ulP7v9yjw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR10MB4812
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-10-27_07,2025-10-22_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 adultscore=0 mlxscore=0
 phishscore=0 malwarescore=0 spamscore=0 suspectscore=0 bulkscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2510020000
 definitions=main-2510270158
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMDI3MDA1MiBTYWx0ZWRfX2xb/+qF66DU1
 MwhbTbT3EbwQGJwYOuwt79GTkM5/dYv+CsWTVqB4DC1YAlIyv7GwVt2/+piYCt4cjfuwrTWlfwZ
 eYSdko5VGKJFpq4Z0ysJlJdbuIgTXnXL6Ik7fN6s4Z7R09lccGhv+/Z3PILlI3IBichqGaHIGuA
 7vb20HGEBjfB6xkQ/19QbCgoevYuCtrQFwC0/4RGCN1Fi0UxmJozqor7nJnBh9AMEk0k/Vt5SyV
 b+DZpGYanqQmKsxD2bjSTNKQk5r6wkmHMfjSGKkHhzw6+ByngBPcvrhoiBVFZW8F/OHm2qkyNyN
 foNwZeLTCZyUI+rKDn6EL2Fia77OFVf7QCP/mhf9v42tSMut41SLSnNXlbYYpexHELWB3FLghRh
 5B+pkTLYBObtX7b/3bHLwLnUBl71CQ==
X-Proofpoint-GUID: pWRRU58109C3VUeQVtiE55Ad504_w8uH
X-Proofpoint-ORIG-GUID: pWRRU58109C3VUeQVtiE55Ad504_w8uH
X-Authority-Analysis: v=2.4 cv=abVsXBot c=1 sm=1 tr=0 ts=68ffa658 b=1 cx=c_pps
 a=WeWmnZmh0fydH62SvGsd2A==:117
 a=WeWmnZmh0fydH62SvGsd2A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=x6icFKpwvdMA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=yPCof4ZbAAAA:8
 a=xmPovT05t73A3K_o-SUA:9
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>, alec.r.brown@oracle.com,
 phcoder@gmail.com, ross.philipson@oracle.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhlIGNvbW1pdCA5OGFkODQzMjggKGtlcm4vZGw6IENoZWNrIGZvciB0aGUgU0hGX0lORk9fTElO
SyBmbGFnIGluCmdydWJfZGxfcmVsb2NhdGVfc3ltYm9scygpKSByZXZlYWxlZCBhIGJ1ZyBpbiB0
aGUgY29kZSBjb252ZXJ0aW5nIFBFCm1vZHVsZSBpbWFnZXMgdG8gRUxGIGZpbGVzLiBUaGUgbWlz
c2luZyBTSEZfSU5GT19MSU5LIGZsYWcgZm9yIFNIVF9SRUwKYW5kIFNIVF9SRUxBIHNlY3Rpb25z
IGxlYWQgdG8gaGFuZ3MgZHVyaW5nIEdSVUIgbG9hZC4gVGhpcyBvbmx5IGhhcHBlbnMKZm9yIHRo
ZSBHUlVCIGltYWdlcyBnZW5lcmF0ZWQgb24gV2luZG93cyBwbGF0Zm9ybXMuIFRoZSAqTklYIHBs
YXRmb3Jtcwp3ZXJlIG5vdCBhZmZlY3RlZCBkdWUgdG8gbGFjayBvZiBQRSB0byBFTEYgY29udmVy
c2lvbiBzdGVwLgoKVGhpcyBwYXRjaCBmaXhlcyB0aGUgaXNzdWUuLi4KClNpZ25lZC1vZmYtYnk6
IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+Ci0tLQogdXRpbC9ncnViLXBl
MmVsZi5jIHwgMSArCiAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKykKCmRpZmYgLS1naXQg
YS91dGlsL2dydWItcGUyZWxmLmMgYi91dGlsL2dydWItcGUyZWxmLmMKaW5kZXggMTEzMzEyOTRm
Li41ZDhkOWMxZGUgMTAwNjQ0Ci0tLSBhL3V0aWwvZ3J1Yi1wZTJlbGYuYworKysgYi91dGlsL2dy
dWItcGUyZWxmLmMKQEAgLTE4OSw2ICsxODksNyBAQCB3cml0ZV9zZWN0aW9uX2RhdGEgKEZJTEUq
IGZwLCBjb25zdCBjaGFyICpuYW1lLCBjaGFyICppbWFnZSwKIAogICAgICAgICAgIHNoZHJbaWR4
X3JlbG9jXS5zaF9uYW1lID0gaW5zZXJ0X3N0cmluZyAocmVsbmFtZSk7CiAgICAgICAgICAgc2hk
cltpZHhfcmVsb2NdLnNoX2xpbmsgPSBpOworICAgICAgICAgIHNoZHJbaWR4X3JlbG9jXS5zaF9m
bGFncyA9IFNIRl9JTkZPX0xJTks7CiAgICAgICAgICAgc2hkcltpZHhfcmVsb2NdLnNoX2luZm8g
PSBpZHg7CiAKICAgICAgICAgICBzaGRyW2lkeF0uc2hfbmFtZSA9IHNoZHJbaWR4X3JlbG9jXS5z
aF9uYW1lICsgNDsKLS0gCjIuMTEuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9y
ZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
