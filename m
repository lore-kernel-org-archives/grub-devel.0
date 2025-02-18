Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 503A5C021AF
	for <grub-devel@archiver.kernel.org>; Tue, 18 Feb 2025 18:03:05 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tkRve-0001e3-Tt; Tue, 18 Feb 2025 13:02:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRvX-0001Jg-AK
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:02:36 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRvR-0004z0-7f
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:02:35 -0500
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51IGMXGB010309
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:02:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=XJHerjt0IZc49EubiG
 XRoPOAzKaam5+fEjx4cStUmzo=; b=j/aRZ4bhAutny876c4PNeEO76qoLR+O+zC
 WZxPDNARFA1PQU68GpH2KzLsmEV2EHkJs3FzXn1J/e8TOWJxc3Q3GCB+rjjIKaSU
 9jM6+SsvoKODHynHJ9KmUOU2ldR+axUgFOb02DG9P+QMqObXWL8Lg9+N8GUqy5VU
 mf0FRqwBQh4G8mJIoKJmmmzophiSfkZ4DW/oVFiQSqnWR5G+SirXQ0eICgoF5ODh
 NtsR+JIgAzr3HNfRJMLuDAmdgZ1X0eQss+lNxCLkT5qKCDFa+HX6WpbpK1h7jLp/
 couASbARa5jwm0g8e1bZcE1H8+ESuRFcU8kBKKBMW4wZBcj1h2IQ==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 44tjhsf7fd-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:02:28 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 51IH8Je8038805
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:02:27 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2046.outbound.protection.outlook.com [104.47.55.46])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 44thcangpk-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:02:27 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Hhj9Hqtm9StlBW2xiy0XuYD5rJwB8KNpqCUgMZdA4hLjDg9qU3aURXMK6ocdPIg7chDKd1zwjTqjcoOkHXmB6227/iAiYyRNWrQ+icYM+b6WbvqWIOp0QBvQBSROvy36CKI3m6B449ucjzSik9EiTC9UhmESdIM19akSPIvriEpTrXoSl5XCS/Im42F+VDu/EdhHEfHJOq2+LU/qtJc9fR84oU/EYf+fn2BGGrMN4NiP3NvrEuwoBIxypmZsCnQ/NJbFw4eZJQRE6hr9HTrNTVZPXrtcFrfL0ge0hHS5b6oq5nzzmqfo6PbwM3iq5nHBWOYZVcvbd0lBFhfNP8LZyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XJHerjt0IZc49EubiGXRoPOAzKaam5+fEjx4cStUmzo=;
 b=DJvSizmR5xhWJIHuwUI8B87cYyZx4CV0vgQ6B8XJo4EuXYNCdHYQTccqy0Gijf9wKhzqGOnuXikQcyZooJ00VyutLAymzFzO9KNE2v0gCEbc4fLBbtw9zFYI0NC9cmgTw0RFB658Kdnuo8L4/V4ul0O2xziinNbaCY5+XL+X0WIKZJoArrUmPpy9rT9FhowTR/vLKtOrHNVtlglkCuqRm38cew6ll97cgLAQcaJF8PcCPKoOtBN347R7nPkswqZb/Y7SKiKedSOuSNAG7/H1FN5BUI6Vwaf4M4DeRhSGC4KOOAby1xDuJTpdZqWmVeW0b24LFm9+TR1nRYO1wNhjUQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XJHerjt0IZc49EubiGXRoPOAzKaam5+fEjx4cStUmzo=;
 b=sONKRHN9NrVeoRX2qNponIiqjc0g6IMJoDH0dKlTSYqmcdqMFEkTcKKYz061zW8j+e38HLo3SsOUWTpxHGuY39y7lj+EBrHBBXCtI/bMq2VV9n2Bdd0GpoTINIPxhHr/t15v6WQUtzfsFIUPIl8fkFTSbcXxU4EZ+lhv0NPYK38=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by IA1PR10MB6267.namprd10.prod.outlook.com (2603:10b6:208:3a1::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8445.16; Tue, 18 Feb
 2025 18:02:24 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8445.019; Tue, 18 Feb 2025
 18:02:24 +0000
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 19/73] fs/xfs: Fix out-of-bounds read
Date: Tue, 18 Feb 2025 19:00:25 +0100
Message-Id: <20250218180119.16617-19-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
X-ClientProxiedBy: WA2P291CA0019.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1e::26) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|IA1PR10MB6267:EE_
X-MS-Office365-Filtering-Correlation-Id: d44c39a6-032e-4448-5702-08dd504665ae
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?q1owgLNfTnsJcM2uykM3davwPpP26X846UEpGcpp4f7yP9TQKp2So2YoJebG?=
 =?us-ascii?Q?F5W3PhiLvTYdW4wj+wHrkdWV392s2R0HvbmRillmKtnpCXhoThTlJf+ygxYa?=
 =?us-ascii?Q?OiSvNR5ZZLXNVye7VyCIXCtQeoqsc9/qiUxFUncVWJlFn3dcwjDFxX1Iwtht?=
 =?us-ascii?Q?+lWfqIK/sd2ri6KmnRGdHxsfqzAEExEb6W1J2eQsJgpulABet6hoXUxkjFUO?=
 =?us-ascii?Q?X8sBoam8TSblY/9V4xmWiazZ9JIBUfyHLwt/oEVvUl8G5hUEYLVKjnscEJkM?=
 =?us-ascii?Q?3IVyPIovIfViQeAjPSGobwa/NBwM68J0w6VSeSrOjVhg4YgsZ2jgn/u2JDVh?=
 =?us-ascii?Q?ci3E7hwRCE2/xww5XVnHmOR8K7ASHvWrIuYFYXwMMLeEtukruOYX+Qs0J91V?=
 =?us-ascii?Q?lMbqD0UyF/V9jBqDz3JHjCnajt3qVUiKDf96p6YAhSV6dlGWFggdieAOC2OX?=
 =?us-ascii?Q?JaMyP7aXBuirD8HaDm4NQC9pF71VyKPJJysj7Ez7VClo5DczufGjjMqfnbs3?=
 =?us-ascii?Q?IbO0iyew9hN2cRsAUqcnvuEX2zzTIvS7XCaAfHNzVTKoRGApymtHSXJlUW1c?=
 =?us-ascii?Q?OuKCElPARxXbHfULcK3P5NTrWVIN4/AC10Xk2vlL2HHzfo4tfDA7sRBqMals?=
 =?us-ascii?Q?SaAHYMKKyK1ElavRZGQXQddAyFOplDeKIPmSboJbZA9+wyQkKhm9f5QAxrpG?=
 =?us-ascii?Q?57vbX8NM8R9TvTfOaSndoaZnV5KcNGhD2XWat+q6a1S8tytabc/kdUkcaluf?=
 =?us-ascii?Q?X6m+tt+4qDW6t/nqMn2zr4zl5SxXi4lG1Wrc73vfeJJtzFZO3UriiL4oNgov?=
 =?us-ascii?Q?zmsiPztIzpqzJI4L8BEXjqNQeQE2yImL5rU/j1JmBkTFTbUlZn2HipqAoSY6?=
 =?us-ascii?Q?sbrllcExxeshhGwrQ7BEethZBW8JtsZ9OZYcwcFUxg5V5DXWyH8vsn2JDQSm?=
 =?us-ascii?Q?brl6xVQkHAyiJfg4kYt9qFDaF/BzuQ0nelnTT2KZwqWcRP8FLRikt10H3gx/?=
 =?us-ascii?Q?ouWAyGktW+sz/DBFOeT99qP/nuwwE6zrWnpXgiPRase6gPeEcP91Et588yg1?=
 =?us-ascii?Q?RrC58oNsHG/ZgSPjRHnAgTKsD4uzrN3ZX637WYjBOQQCf//ok0s1Uopla1MV?=
 =?us-ascii?Q?lCbPsJvICciVVKPCp1f0aU7bH7w0v+iGRBq11oN9lyDFljI+d0CMPbFIUjmk?=
 =?us-ascii?Q?jC6eScIgB5gsMRrj42w05vs45p96nS3bQhpy3TP6IVVMxKGj1rdYyNSaCPHn?=
 =?us-ascii?Q?9hm7H/v6wA1jGGCJ2fMKdl363BoBUMUGt8EcyEUFe+C0dxFP7TzMOPJqJQ3W?=
 =?us-ascii?Q?sDphVrcUzC+/nrXSFyyjeH7i9KiN5l5r57SZPbKx8S0QRTgog7X6HGgrsYL6?=
 =?us-ascii?Q?KujK/qif9835zYaR3XeLToQAeewT?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?DDSHKceQZKjSHs/PK9LZYfZv9cjqNHZ3vJDIyJqBP5V3XIliRkHmbKcUmJMl?=
 =?us-ascii?Q?YAyZH4KCv4wYV1oulaeLbVdlDoQjdhuFgrZny4/QXBs8ihv4EKZCGNAzmTO8?=
 =?us-ascii?Q?OFFGHyH2svkNmiO5+dI7SlITJvRtWYkKl4F1hm7EB+cD5kZ2ie0jnflgkXF3?=
 =?us-ascii?Q?6EFMHs+mmx/JxqoOVYqGF0zBcQVn6kunSfqnC7Xys1fuLU0QR9AelbMRo4ts?=
 =?us-ascii?Q?/O5O25WxHqeY5mdGB+jQkLNWx/LQMZe9eSH4VFFIhZNcDHGYAJWXOqI1EmNo?=
 =?us-ascii?Q?oStH26FdaaMn5Uc9Q0U48s4fNgmJ0K9JnDTFK4lXfVoqwl/hEut++iKzCXyG?=
 =?us-ascii?Q?P+OwZtPXAkwTmIQFOdgAq28GRxOpDH5Y20uoxvgoQQory1rh+K8EZloNQDK/?=
 =?us-ascii?Q?t6pN0THb1mRlpKUdgdU6SX4HUayAXekH7ovqw8HyJyuhxXUKEtD+Q9ONlUJN?=
 =?us-ascii?Q?M4h0PDyBSIcJVwqSn4WqtnPhM+dvizhwvP5E/kXoFp7kDUl7Da6vLFW+c3nh?=
 =?us-ascii?Q?aswySnjWGVL9NYzlbSHrcZwxIyqfbOm+xyWdL163IsPfiGnpn9w3/MZ5XbZm?=
 =?us-ascii?Q?DRce2N4xH82vla0n0LpWMH/FVJ8pwbKUh2YPqTgJ12rTOc9XtRZ9Lmz8Rk8p?=
 =?us-ascii?Q?Sj4OAkT3CwVPlx0xpKvJYSLYNC4cLZ/UOv6HvUOyTBtfXSTGmmAjB0qjvn6/?=
 =?us-ascii?Q?kHBLHb4v0xaaM7wSGFPP4rDnSQZ4XoAuwZFJu7lekDlXbxOiD7187pNX4VWB?=
 =?us-ascii?Q?feqDwZ3FgL20QyVpB8hZ/+6Lq0/hofu/Z1q1VqpNPIkJGieFMh0bvPAb2Im/?=
 =?us-ascii?Q?225Ej7e1Q/h5YBIsG9a3Xeg7vuKPNZczITvoeP+4ug9sfk/vMclipziUFbV2?=
 =?us-ascii?Q?9S8P1bl7KyVJGQaDvU0xbSQEQnZZZavxg3GVG0k3zI/7sdSaWF2wF5rzWgGx?=
 =?us-ascii?Q?PMi/cMoJchKwSfFiWS7vZ8pAl27bIWhvneQ/pFHQWMBK7VWOWFC1Mc5WnfWX?=
 =?us-ascii?Q?GgbQBU6ukEDCuy9siofw7aCnG1GI1Fo7UqvY5+sp4dmm+YwvXu1+dJY9LOGb?=
 =?us-ascii?Q?v/DwtCxoyHN/9GC/MYIQ8rREHd/OCj1lwLbun/IJIFXG2632fUO4vA2HGlmZ?=
 =?us-ascii?Q?7z29eHqqagYc+9762OYIHO18M5QPwpm5tApzvheSe/flRttDZrYD8hIt4R4t?=
 =?us-ascii?Q?RDUrMQ7qRS3BqZ/PMZKKviOIrS80pTWP7JciKSG+tzM0ijhmcV8OtNfwirbT?=
 =?us-ascii?Q?1dydakuqc8iRiAD0vAcEMuf18aPb71/9p2qx7+UpXNY6Z7JeFN6owQnqDsDz?=
 =?us-ascii?Q?jMyx2dwODv6wvwgZ7oLMc5hDXrjmSRHXuZV5/aOhv5gIOeeWtXIfCAP6W74I?=
 =?us-ascii?Q?i6YdjUrEHwrpsVVg2D6bYqR2tptWCagAIwSLNBv6IvA0rerjdDyyu+ftQbqR?=
 =?us-ascii?Q?ce3qtB7L63CtTmoBNsxmAQK46SpKo5rLzy/UBAxiTG7Qj/AjumbQl6V+LEUv?=
 =?us-ascii?Q?eXgrTtu/lyKfLSFvloFthSf/nIT3VAbX42HbOoXiuQqRH1EBdzeiOxQpaZT+?=
 =?us-ascii?Q?N67Oa9X/M68K0l5hRCNOhBfc0VuqgQE3IZtN2XLgXR5lzbgDM1bdqrbMl4Fq?=
 =?us-ascii?Q?WA=3D=3D?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: nJfdJOjRlVTSMcnjihkyl3dTGs4QPYOsXLAenyPEps/eVyRhWuDOZla9EZhwB1kLvDyKsAM4wc4V/ZUbWzD1yLY0+khK41153a4Gq6RfuvABzG/N08ZfE99DThtDcoBQn+mHg1LgPT186mmiAfSFuJNF5M3XJQ2JfNpyztNuY1TT3znS1nCT8M+QQuSrTCocTIW25J42t7MVSpw/zB1jtRdjvrlv+ocLkOMpkZ3WFYXWpYrPkFRilExmPL6VAKxXNz0BLEDDXj0QWlbKmJi1vMRo5+70HbC8mAgZssuLu6HYperZpwmti6qyY36ZKw/GMOWiJd/h+B3KLAZXHjHTKtqoWvAddldWVir+0K+SDM8/NrPZXc/b8C91OCBwNB6/szYxSHekkQHLRa4Hc+fz6dGNIOFB0ucCarTp8XsCmxr+bZMHm9l6d9R3gBI6vd1eoLU8iXUcZzta3LKz3iUYvape1gpK0DXt11721ByVBvKagJkPyMBQaEqEdRAMKVCTMiaWhZppGl7OwnBTjImkC4dhGCLfiTXJhUCdYazHAEeD3atm5UFgYYQLWHlakmYdWTAOFnrP0tuDvyqTXLsNYeMRzRsHfScUGnSQmonfGZY=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d44c39a6-032e-4448-5702-08dd504665ae
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Feb 2025 18:02:24.0983 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mLGU8FbldrHycf616ibPtut1oNWe17Aiqqlke2UYqOigw65q5kt/+xLIN894poYgjglR/um0261t6/LcKpX+3w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR10MB6267
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-18_08,2025-02-18_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 mlxlogscore=943
 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0 spamscore=0
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2501170000 definitions=main-2502180127
X-Proofpoint-GUID: 4IUadMHBLabvhiIG9WJnuLNu-rvKY0nN
X-Proofpoint-ORIG-GUID: 4IUadMHBLabvhiIG9WJnuLNu-rvKY0nN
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

RnJvbTogTWljaGFlbCBDaGFuZyA8bWNoYW5nQHN1c2UuY29tPgoKVGhlIG51bWJlciBvZiByZWNv
cmRzIGluIHRoZSByb290IGtleSBhcnJheSByZWFkIGZyb20gZGlzayB3YXMgbm90IGJlaW5nCnZh
bGlkYXRlZCBhZ2FpbnN0IHRoZSBzaXplIG9mIHRoZSByb290IG5vZGUuIFRoaXMgY291bGQgbGVh
ZCB0byBhbgpvdXQtb2YtYm91bmRzIHJlYWQuCgpUaGlzIHBhdGNoIGFkZHMgYSBjaGVjayB0byBl
bnN1cmUgdGhhdCB0aGUgbnVtYmVyIG9mIHJlY29yZHMgaW4gdGhlIHJvb3QKa2V5IGFycmF5IGRv
ZXMgbm90IGV4Y2VlZCB0aGUgZXhwZWN0ZWQgc2l6ZSBvZiBhIHJvb3Qgbm9kZSByZWFkIGZyb20K
ZGlzay4gSWYgdGhpcyBjaGVjayBkZXRlY3RzIGFuIG91dC1vZi1ib3VuZHMgY29uZGl0aW9uIHRo
ZSBvcGVyYXRpb24gaXMKYWJvcnRlZCB0byBwcmV2ZW50IHJhbmRvbSBlcnJvcnMgZHVlIHRvIG1l
dGFkYXRhIGNvcnJ1cHRpb24uCgpSZXBvcnRlZC1ieTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVu
cy5uZXQ+ClNpZ25lZC1vZmYtYnk6IE1pY2hhZWwgQ2hhbmcgPG1jaGFuZ0BzdXNlLmNvbT4KUmV2
aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+Ci0tLQogZ3J1
Yi1jb3JlL2ZzL3hmcy5jIHwgMTEgKysrKysrKysrKysKIDEgZmlsZSBjaGFuZ2VkLCAxMSBpbnNl
cnRpb25zKCspCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2ZzL3hmcy5jIGIvZ3J1Yi1jb3JlL2Zz
L3hmcy5jCmluZGV4IDhlMDJhYjRhMy4uODJlYTMzZjQwIDEwMDY0NAotLS0gYS9ncnViLWNvcmUv
ZnMveGZzLmMKKysrIGIvZ3J1Yi1jb3JlL2ZzL3hmcy5jCkBAIC01OTUsNiArNTk1LDE3IEBAIGdy
dWJfeGZzX3JlYWRfYmxvY2sgKGdydWJfZnNoZWxwX25vZGVfdCBub2RlLCBncnViX2Rpc2tfYWRk
cl90IGZpbGVibG9jaykKICAgICAgIGRvCiAgICAgICAgIHsKICAgICAgICAgICBncnViX3VpbnQ2
NF90IGk7CisJICBncnViX2FkZHJfdCBrZXlzX2VuZCwgZGF0YV9lbmQ7CisKKwkgIGlmIChncnVi
X211bCAoc2l6ZW9mIChncnViX3VpbnQ2NF90KSwgbnJlYywgJmtleXNfZW5kKSB8fAorCSAgICAg
IGdydWJfYWRkICgoZ3J1Yl9hZGRyX3QpIGtleXMsIGtleXNfZW5kLCAma2V5c19lbmQpIHx8CisJ
ICAgICAgZ3J1Yl9hZGQgKChncnViX2FkZHJfdCkgbm9kZS0+ZGF0YSwgbm9kZS0+ZGF0YS0+ZGF0
YV9zaXplLCAmZGF0YV9lbmQpIHx8CisJICAgICAga2V5c19lbmQgPiBkYXRhX2VuZCkKKwkgICAg
eworCSAgICAgIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9GUywgImludmFsaWQgbnVtYmVyIG9m
IFhGUyByb290IGtleXMiKTsKKwkgICAgICBncnViX2ZyZWUgKGxlYWYpOworCSAgICAgIHJldHVy
biAwOworCSAgICB9CiAKICAgICAgICAgICBmb3IgKGkgPSAwOyBpIDwgbnJlYzsgaSsrKQogICAg
ICAgICAgICAgewotLSAKMi4xMS4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3Jn
Cmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
