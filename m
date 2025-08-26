Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 47BE1CA0FE7
	for <grub-devel@archiver.kernel.org>; Tue, 26 Aug 2025 15:07:19 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uqvFw-0001qp-18; Tue, 26 Aug 2025 11:06:40 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uqvFs-0001q3-Ma
 for grub-devel@gnu.org; Tue, 26 Aug 2025 11:06:36 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uqvFk-0002j3-St
 for grub-devel@gnu.org; Tue, 26 Aug 2025 11:06:36 -0400
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 57QCISw8010273;
 Tue, 26 Aug 2025 15:06:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2025-04-25; bh=oFfFgNOBF5Oix+UYxS
 OEkbtcawwgKLfopuAr8G2vs/Y=; b=fmeOJc+gLIBmNjZT0h3puF2zAAkC8xWw0X
 uGO2axv6FcnqvTcP7cAJqv3xbwDNSoCWO1ZSdGFV4WcweC5sfzVLVfnsGMQy65d5
 I663QtsfyQ3uwqBjrzmqhUa67dSSpDK6/aQAE/BfGpXiuTGm1Ns6wxaycQWp3mjR
 dj3BLSPfcaAYGu8+cK6pcaJ1CgqgzWaol1pI+Giadbr88UuTTtIcq4Gy/ywJj9TI
 xLJ7n0WLA4L6X7MUTgEruKNPG3JEr/1JnQGPAHB0rWDKPqDYQ0NQ5Kn58IcR812G
 d2pDp+kEohXHGVj8r64dCUQE7MJjGOVsmxGjCrXFWP3yx6grGRow==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 48q58s4n3d-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 26 Aug 2025 15:06:16 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 57QEVotK005047; Tue, 26 Aug 2025 15:06:15 GMT
Received: from nam11-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam11on2085.outbound.protection.outlook.com [40.107.236.85])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 48q439u02w-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 26 Aug 2025 15:06:15 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HqqZRbhiakE06icX0+/H9y6QbxGj5iaiphJdEoURfziMqioUbbppK50KGVvMZSRKTNDSMnxrjjuxJ3r4ILuxHBd9RjjahD2Fqi1JdDOyiLLUM4J9nUiNtkC3JjXEjMDps49ZBJVg3t+fNE2sRlV+XQcps4qp5dapw+HdWNzNFziCo7DQZu9OC5VLD4I9kBBihNeXaM6kR7bASVCz40POJrJfNmfAtVb/rw0AXZjcVnBF2TDBATWZrEboh5gw/un7B2OW0ux6pPVkeUZeN27q7SQ8Z2IngWApbT6bYX1bB2bXSlv3mG6aQA0c5YUSMFAL/cT1LlRkgfi5/VJs77gy9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oFfFgNOBF5Oix+UYxSOEkbtcawwgKLfopuAr8G2vs/Y=;
 b=DaEHtKpZ0WAT+GJQ9kx54qLNu/n+SOll88J3wFAwN1drRT5NFx/WVd6Sv+hv4mMfx49ggTDwJETKah6hic05Qf9gIjYAsSSN+RKmD9b+PpHv/BMX3nZzdFbo5lWI3RHKBm5Vk/1ALrtHQf3bqWvJroyfEuzXXI+HSImiTTNoHebUPMBXUmJSqML+uBAc0TU7zIMa0xHksfBfBbQacvt51g+DGsiSjxLWYvXjfs5Ey4eiCPi7KRnAXT2zgzonusoVJ4pfJx2bn6QdFhsXJXWWPITeurfGjwM36sAgafNvr46bYxIyA/erXeg70Z3vtfu4vUfzY6LGKMmZlEAmMXgRog==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oFfFgNOBF5Oix+UYxSOEkbtcawwgKLfopuAr8G2vs/Y=;
 b=QsBy7x5R5qF9sQMkwoH8t8EYlmfk7VRF6Ft64/wvMYve6OAeWg5Pd+YyvDFTmrC3b7woy8SRZosaS2i9GmWREJsWStqSz/OmKnjTTMQG+mMM8uTkEAIuYBCUaC4HVIgYG5JrdV4QM2syuV1MTd9mWG8Lih0sMoVr6cFpK+zLj9w=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by DS0PR10MB6995.namprd10.prod.outlook.com (2603:10b6:8:150::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9052.19; Tue, 26 Aug
 2025 15:06:09 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b%4]) with mapi id 15.20.9031.023; Tue, 26 Aug 2025
 15:06:09 +0000
Date: Tue, 26 Aug 2025 17:06:05 +0200
To: Andrew Hamilton <adhamilt@gmail.com>
Subject: Re: [PATCH v4 1/2] datetime: Support dates outside of 1901..2038 range
Message-ID: <aK3NXSnGNzsbY0PG@tomti.i.net-space.pl>
References: <20250826031738.86977-1-adhamilt@gmail.com>
 <20250826031738.86977-2-adhamilt@gmail.com>
Content-Disposition: inline
In-Reply-To: <20250826031738.86977-2-adhamilt@gmail.com>
X-ClientProxiedBy: WA2P291CA0048.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1f::10) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|DS0PR10MB6995:EE_
X-MS-Office365-Filtering-Correlation-Id: 788acbfa-c070-4730-b41f-08dde4b216cb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|376014|7053199007;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?NkaRMrxnSd3MZ+GdNTfDhgiZ7AbB3k5wui0UWG2N3T9jreO4mLeDZJT9+8tu?=
 =?us-ascii?Q?T4Zf+PviTIc3B6Q1XZlNvwKYqwZn3VvbYdjxd7kP9ZwZpJWHK+Y9NrCBwlhL?=
 =?us-ascii?Q?MO3xkcw8Jf0bYMhU+gyqS/Kd1j95KDTpv7bhpsPD2h+DFa6oX1R7pn4FIwgI?=
 =?us-ascii?Q?zZ2OrJVoaCJGehRUq3scgdISEWDyFoIPXAZml64REGEWTbO4HXqLEk9B5h1o?=
 =?us-ascii?Q?gMbwDRHJU4NnAetrUfp/cVIaGIvpVtyHRn/gJBvbQE5W4C31A4a/y0plh+Ty?=
 =?us-ascii?Q?HmY7EwvE8vt5erg2/3hIPgQcZznGRcYOE6Brf3qdefSorBvcoqMh/7PO6eUr?=
 =?us-ascii?Q?/W819MjH2Ud/h8gpustPp2umQ0idvus0ASUb3cIDR32+Kl3Ji8tn9GkL7evE?=
 =?us-ascii?Q?Ew22X7xN43XHqxmHvMQ0CCO9srenIZ/FhGGN0D1Bfj4CO9EQv9P2TGyDV5ul?=
 =?us-ascii?Q?wKXz2f2Cn1iIeswUflpi7o6WdbsvTMqOExdxuw0ll7+H53iRlGthAbeePQej?=
 =?us-ascii?Q?Sr+4OzRO3IYcP6iqnAtPcL51sY2x1g9+pAVBURsGTY3cVhmFzUOEqlSiuT6h?=
 =?us-ascii?Q?Fj66rl2A0NoFP7rWA45nrxdblW0BvX0PiBlAwV7OJal0jgXyRZxx/pB172kG?=
 =?us-ascii?Q?gaD0x4HgjmV2Hps5kifkgO6DIhFTx4pG+t8LUqxZLTB0qzlsd9gc4bIAsZHk?=
 =?us-ascii?Q?Sc83v5J5I4wjlk+/oZKqe+Vgr7Bmt90Qo2ivIhCz6RnVgimus75pSiCnqVWL?=
 =?us-ascii?Q?cq8PYmtYvnY3G0kHEmOdvtNX+tmoLaZKDXyMVKq/RaV7w43JPx0eg7eMocWs?=
 =?us-ascii?Q?/moKzsMsF7VVSgW4e5EeJLXsRHfeTmBnrpJ2pIVuWtGW+9juhtOFsgf9vD+J?=
 =?us-ascii?Q?BH7jbnOU9zt92UnU9RTuNL9ih6lJ/4Tf0yzNTLMWIcsMYxVBv7Pg6m83KSea?=
 =?us-ascii?Q?VCkpOIsZDQjUEMIpJQIOXfiao5nhKrrKFFU9io1Ya7irN72M7nza2aHNID7M?=
 =?us-ascii?Q?JtX1Z6cr98va9fVlxWmiSZSYFSOIwk/OyddOgO8M1gpkvL9/Seo/7l1ZUgrj?=
 =?us-ascii?Q?uGS00FJ6pH/eNp1PMIHMjK1I6J+wby5DYlXpvbk/BKtCgtT2cfcyLBIwWj4E?=
 =?us-ascii?Q?puu136hVuzy2ZL3WmCO8O2Jzin0F4bdQ3jBixX1hK2hUyGVXUJpEVVRmA/dh?=
 =?us-ascii?Q?nHnRwcOauRXX2c35a+fV0tg8JsKM862yVMQPMcvC2dPz+0nmO3fxM65kEouY?=
 =?us-ascii?Q?Rtg0WmvYRD4nBB6gH3GLrnI9gI0+cf81tfPsb8WiEshUNvqhSg/ErP63/vne?=
 =?us-ascii?Q?jWQZHg2Lq9PUjQQLPEQBda1vfpBzs4sEyZaSCYdTF3V4JJ4kSRXuyHhkq/q+?=
 =?us-ascii?Q?7PcBWGaheoNiYCmOANsm9Rl1dn+6Gr6eG4tKGdwVisBhj7RUF2Xu8aBROclH?=
 =?us-ascii?Q?5mHyP3eLOPw=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(7053199007); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?o+vMQsuLXaaOcdYl8cn57RQ0zRmhGO0zYMDotIOWZ5Enc6MZ3wANZqP0DCVr?=
 =?us-ascii?Q?QxVBL1cMteQq4yeiY34Ge1J6YzkxK3ZgsFvnstRilnuns9YPJEDZM9K4B/bQ?=
 =?us-ascii?Q?/iPdoIRrRoaQMjnpj9tDw21JdcJroAvTzi+7r7V8/F9NfJzTLujqvEu3v3Ns?=
 =?us-ascii?Q?+9wPID3UI3R4VOZoAJh1xP7+Rd9O7enlCFFtdaKu7eAePegGi8zQyj4UJ7Ly?=
 =?us-ascii?Q?mS8k17VSbSLHYMrZ7AhmYwB2waDIGb/9x/gC5fKxR1BrZuKmb1PFblHudpbJ?=
 =?us-ascii?Q?+mWiNdk8UHYSSCf43D5ZQtslMmuBodAHw2LFU2Cnh+89bnurpTqv/WL+EWW/?=
 =?us-ascii?Q?dce3qX3MOAunJH9lI+Q0GyWI29spWeiy/BW4NH0S/DwICy+XCWsCPmH9gX/L?=
 =?us-ascii?Q?ShlKe0sJDFyrHEgjiTjAvpbRN+DvhZ25LR32W8KFaY3dftBTFV+fMqlt87Qi?=
 =?us-ascii?Q?1eYEr/aUkb9fpTn7OsYfFNQzoSO1Z1IaL4fghemS+7e5X+M9ybOcStcps+/V?=
 =?us-ascii?Q?f8isqUFx44obBEe26vmYoiLh21jzS0+hxUDZbQpCTNviBZ+HJH/s5umg2bLf?=
 =?us-ascii?Q?hVultl5ZMYRcsW7EPZSkIjy15Qn3H0gRO4nTdnN8zTnACeKIt/ywuy42zdaf?=
 =?us-ascii?Q?8nEI7nffJftbwhKO7blLGRrS3qkXa1tlOkNgM78NezNaGYRu4xcvv8dqPbNF?=
 =?us-ascii?Q?I0ioY5Y5bOthOmfC0vCR/caeHee9UhBObJI7wza2bo/Usl1x+7jGLlXH8zK9?=
 =?us-ascii?Q?u8cVsfxDeGy9SNGPABav5X6aPX0EZOU50e7yZDFhaF2VDgfGrg8OcdODrZ9A?=
 =?us-ascii?Q?taf7n32Q2a/yjmeA6hL32iLX3+Xup+l4/Fu2/IsMwLNruzxD/Tx5TMFkeH+/?=
 =?us-ascii?Q?QaAnR+AkyyxA5U6w2JB2tEh6P2Z4Jt3nPQZ+quQrHb5K5l8N06J8kH2en2FP?=
 =?us-ascii?Q?fZh5v6EWwCOOn/bATvDbiVFybzHGmtuPQSaOWOlrb8vF7k2uuIgrLmzkIcUx?=
 =?us-ascii?Q?gMK9kgWWxIvI0CJU1SJOLuvkm1Ql9fbpgrBY9zTgNdWQwCPDZk8m4N8Ef0IO?=
 =?us-ascii?Q?Y8M0i9P2Nn7iX+zXMqpNXu6MZDMN7Tc95f54NKJthLckb+6O6tT0ICEHpBJA?=
 =?us-ascii?Q?XAEjosmX2/WB0XehDzz0xArecYq5dLDh2GiYXlWWbgzNfRx7h9ObL8Fq7JqK?=
 =?us-ascii?Q?RLsl2cpCAPj5kOeeCw0Xe3b5G0cxEmxZijfEI+HNf8W+AW48l6A5Mop8bWPu?=
 =?us-ascii?Q?QHNQlqX+UZHeVUpaWhBgVllsJQhbRCu5TA3DsfH7N13CVaASNOnJCLl5IQ5+?=
 =?us-ascii?Q?WUgplvlU1F7RCpA/zlHXNwZj7nEnN27j60p3ns43jKNoYnXKr2DQe2zZt2Y5?=
 =?us-ascii?Q?8zmKwVWf1MjlTPST/C/UBMiofpbLYSHPF3H7TMIwB7PIn7Ae31yqxDRRkXWU?=
 =?us-ascii?Q?6+O4rzsoFowcovlw7niipAqKVgibmMzyKQMBF38k8N9QJ9Ky/7Hl+AaLPy9Z?=
 =?us-ascii?Q?G6R11nrH1vqyQBgCKZeQHawdvGhbVS9XpcHwQDkDnssysIFFcvaPsJs9PO4a?=
 =?us-ascii?Q?33FBkBch/b64HMvJGh7q9zs5jKG4jCPGq4Fa3UBl?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: f/NzOgC/8BiWpVt7YW4C8ShJ8V/gjvysjcCESw+fXiESqp3OpJvA4X3tZLi0KPSopfpyytLYlFKJi4b5/+Jv/hNc75krmkHAtzg49zGcqGNlCqBKkhJDerl4bTyRi0m3wjBMglfBIDm50RknffypQrept96E4oSEJk2u1BEdAFde1tBrmXpjlgcIwTZqxnz05kM0sWfx3/ufEGwsqemw03CSZrjYkPlYxjdH/h71JmtsCbQevy5LVBJoZbf6e88hC0spT07kSd+jx1epwqe9v5k4gHjAQ0AV3GjXtQIfI+7Pwe2su+iqw7KU+IyO45JIynrYfUAtbLqO8jrW3iXeh00gamj/jcXf88CJ4vsPSQYq9vFkJ6E+boQVO/yeQMbdpiq01mbiCa4WFT8eQoUr0spG+d/qQ+yVLv3Rj5P1wdlDcoj4LkY7kWw92VSXQNu8SqCNLwKpEH16M1R/q8xoznPJ5qoIJXBIKX43rPhqa8Kap/Kl1z8L3erUr5hik1QFzVChDxWTHBYkHZH1y1E46qgk/ycZUslyqHj4QfGXwYcjmeC+IQH/pCizAraAu9kaBh2nIzkxPAfxQ/NwvRnJpKUCvZ5DNREiuKi2+Jd8+Go=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 788acbfa-c070-4730-b41f-08dde4b216cb
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 26 Aug 2025 15:06:09.5958 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mSttWHRALF3+ZIx4V1DJlGbE+1KJfzNiOj4UoUQxnie8ple2AR9XFmdVQJO4cuaMHAkFN9Tf9CrJVNu5/vI9cg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR10MB6995
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-08-26_02,2025-08-26_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 bulkscore=0
 mlxlogscore=999 spamscore=0 suspectscore=0 malwarescore=0 mlxscore=0
 adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2508110000 definitions=main-2508260132
X-Authority-Analysis: v=2.4 cv=J6mq7BnS c=1 sm=1 tr=0 ts=68adcd68 b=1 cx=c_pps
 a=WeWmnZmh0fydH62SvGsd2A==:117
 a=WeWmnZmh0fydH62SvGsd2A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=wKuvFiaSGQ0qltdbU6+NXLB8nM8=:19
 a=Ol13hO9ccFRV9qXi2t6ftBPywas=:19 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=2OwXVqhp2XgA:10 a=GoEa3M9JfhUA:10 a=mDV3o1hIAAAA:8 a=pGLkceISAAAA:8
 a=NoU4beGt6jRDxTtScy0A:9 a=CjuIK1q_8ugA:10
X-Proofpoint-GUID: yVYisMCBIN8rENHad9wT0V2vmTE4bjHX
X-Proofpoint-ORIG-GUID: yVYisMCBIN8rENHad9wT0V2vmTE4bjHX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwODIzMDAyNyBTYWx0ZWRfXy/a+XfvX6rb+
 O/4JGPtAMiPtjUcpuXLBNxYhKyB8HJ+rAoUtz2LHSU4BgWkUNL5evwhBivlg9u6edMIvmj2cRVq
 yqnZzWdWBfLNuqpyJhI5d/1dohgS37cw4E09T5RPz1jj6dHKo9C3DDIB70Qc+UgsdDjUNdzaTQh
 +Xh9APzY6SksDDmGpYl3peBhivupgZ+UsrxOtgJvqvFU11I8c+xJ48JCWNMEFCe0NrpzkujjwWE
 FuoUdxCFREMQx6iLlaQ+ONMJT3t+D2cZjdB2Fjrn0mw5gePj+0j7gpxNVJHmMXd7TPuDXnn3HWv
 TLmNEsBkg4VL+QIgv3aSb0FObz/fbmmScgEE+ZU7HYHgHtnG/FMi6pogQmdleOh8fNKsKjoh111
 v5FtQmpw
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

T24gTW9uLCBBdWcgMjUsIDIwMjUgYXQgMTA6MTc6MzdQTSAtMDUwMCwgQW5kcmV3IEhhbWlsdG9u
IHdyb3RlOgo+IFN1cHBvcnQgZGF0ZXMgb3V0c2lkZSBvZiAxOTAxLi4yMDM4Lgo+Cj4gRml4ZXM6
IGh0dHBzOi8vc2F2YW5uYWguZ251Lm9yZy9idWdzLz82Mzg5NAo+IEZpeGVzOiBodHRwczovL3Nh
dmFubmFoLmdudS5vcmcvYnVncy8/NjYzMDEKPgo+IFNpZ25lZC1vZmYtYnk6IFZsYWRpbWlyIFNl
cmJpbmVua28gPHBoY29kZXJAZ21haWwuY29tPgo+IFNpZ25lZC1vZmYtYnk6IEFuZHJldyBIYW1p
bHRvbiA8YWRoYW1pbHRAZ21haWwuY29tPgo+IC0tLQo+ICBncnViLWNvcmUvbGliL2RhdGV0aW1l
LmMgfCA2NCArKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKy0tLS0tLS0tCj4gIGluY2x1
ZGUvZ3J1Yi9kYXRldGltZS5oICB8IDI3ICsrKysrKysrKysrKy0tLS0tCj4gIDIgZmlsZXMgY2hh
bmdlZCwgNzEgaW5zZXJ0aW9ucygrKSwgMjAgZGVsZXRpb25zKC0pCj4KPiBkaWZmIC0tZ2l0IGEv
Z3J1Yi1jb3JlL2xpYi9kYXRldGltZS5jIGIvZ3J1Yi1jb3JlL2xpYi9kYXRldGltZS5jCj4gaW5k
ZXggOGYwOTIyZmIwLi5hMGY4NGQ5ODkgMTAwNjQ0Cj4gLS0tIGEvZ3J1Yi1jb3JlL2xpYi9kYXRl
dGltZS5jCj4gKysrIGIvZ3J1Yi1jb3JlL2xpYi9kYXRldGltZS5jCj4gQEAgLTY0LDcgKzY0LDEw
IEBAIGdydWJfZ2V0X3dlZWtkYXlfbmFtZSAoc3RydWN0IGdydWJfZGF0ZXRpbWUgKmRhdGV0aW1l
KQo+ICAjZGVmaW5lIFNFQ1BFUkRBWSAoMjQqU0VDUEVSSE9VUikKPiAgI2RlZmluZSBEQVlTUEVS
WUVBUiAzNjUKPiAgI2RlZmluZSBEQVlTUEVSNFlFQVJTICg0KkRBWVNQRVJZRUFSKzEpCj4gLQo+
ICsvKiAyNCBsZWFwIHllYXJzIGluIDEwMCB5ZWFycyAqLwo+ICsjZGVmaW5lIERBWVNQRVIxMDBZ
RUFSUyAoMTAwICogREFZU1BFUllFQVIgKyAyNCkKPiArLyogOTcgbGVhcCB5ZWFycyBpbiA0MDAg
eWVhcnMgKi8KPiArI2RlZmluZSBEQVlTUEVSNDAwWUVBUlMgKDQwMCAqIERBWVNQRVJZRUFSICsg
OTcpCj4KPiAgdm9pZAo+ICBncnViX3VuaXh0aW1lMmRhdGV0aW1lIChncnViX2ludDY0X3Qgbml4
LCBzdHJ1Y3QgZ3J1Yl9kYXRldGltZSAqZGF0ZXRpbWUpCj4gQEAgLTc2LDEwICs3OSwxMiBAQCBn
cnViX3VuaXh0aW1lMmRhdGV0aW1lIChncnViX2ludDY0X3Qgbml4LCBzdHJ1Y3QgZ3J1Yl9kYXRl
dGltZSAqZGF0ZXRpbWUpCj4gICAgLyogQ29udmVuaWVuY2U6IGxldCdzIGhhdmUgMyBjb25zZWN1
dGl2ZSBub24tYmlzc2V4dGlsZSB5ZWFycwo+ICAgICAgIGF0IHRoZSBiZWdpbm5pbmcgb2YgdGhl
IGNvdW50aW5nIGRhdGUuIFNvIGNvdW50IGZyb20gMTkwMS4gKi8KPiAgICBpbnQgZGF5c19lcG9j
aDsKPiAtICAvKiBOdW1iZXIgb2YgZGF5cyBzaW5jZSAxc3QgSmFudWFyLCAxOTAxLiAgKi8KPiAr
ICAvKiBOdW1iZXIgb2YgZGF5cyBzaW5jZSAxc3QgSmFudWFyeSwgMSAocHJvbGVwdGljKS4gKi8K
PiAgICB1bnNpZ25lZCBkYXlzOwo+ICAgIC8qIFNlY29uZHMgaW50byBjdXJyZW50IGRheS4gICov
Cj4gICAgdW5zaWduZWQgc2Vjc19pbl9kYXk7Cj4gKyAgLyogVHJhY2tzIHdoZXRoZXIgdGhpcyBp
cyBhIGxlYXAgeWVhci4gKi8KPiArICBib29sIGlzX2Jpc2V4dGlsZTsKPgo+ICAgIC8qIFRyYW5z
Zm9ybSBDIGRpdmlzaW9ucyBhbmQgbW9kdWxvcyB0byBtYXRoZW1hdGljYWwgb25lcyAqLwo+ICAg
IGlmIChuaXggPCAwKQo+IEBAIC05MiwyNyArOTcsNjIgQEAgZ3J1Yl91bml4dGltZTJkYXRldGlt
ZSAoZ3J1Yl9pbnQ2NF90IG5peCwgc3RydWN0IGdydWJfZGF0ZXRpbWUgKmRhdGV0aW1lKQo+ICAg
ICAgZGF5c19lcG9jaCA9IGdydWJfZGl2bW9kNjQgKG5peCwgU0VDUEVSREFZLCBOVUxMKTsKPgo+
ICAgIHNlY3NfaW5fZGF5ID0gbml4IC0gZGF5c19lcG9jaCAqIFNFQ1BFUkRBWTsKPiAtICBkYXlz
ID0gZGF5c19lcG9jaCArIDY5ICogREFZU1BFUllFQVIgKyAxNzsKPiArICAvKgo+ICsgICAqIDE5
NzAgaXMgVW5peCBFcG9jaC4gQWRqdXN0IHRvIGEgeWVhciAxIGVwb2NoOgo+ICsgICAqICBMZWFw
IHllYXIgbG9naWM6Cj4gKyAgICogICAtIFllYXJzIGV2ZW5seSBkaXZpc2libGUgYnkgNDAwIGFy
ZSBsZWFwIHllYXJzCj4gKyAgICogICAtIE90aGVyd2lzZSwgaWYgZGl2aXNpYmxlIGJ5IDEwMCBh
cmUgbm90IGxlYXAgeWVhcnMKPiArICAgKiAgIC0gT3RoZXJ3aXNlLCBpZiBkaXZpc2libGUgYnkg
NCBhcmUgbGVhcCB5ZWFycwo+ICsgICAqICBUaGVyZSBhcmUgZm91ciA0MDAteWVhciBwZXJpb2Rz
ICgxNjAwIHllYXJzIHdvcnRoIG9mIGRheXMgd2l0aCBsZWFwIGRheXMpCj4gKyAgICogIFRoZXJl
IGFyZSB0aHJlZSAxMDAteWVhciBwZXJpb2RzIHdvcnRoIG9mIGxlYXAgZGF5cyAoMyoyNCkKPiAr
ICAgKiAgVGhlcmUgYXJlIDM2OSB5ZWFycyBpbiBhZGRpdGlvbiB0byB0aGUgZm91ciA0MDAgeWVh
ciBwZXJpb2RzCj4gKyAgICogIFRoZXJlIGFyZSAxNyBsZWFwIGRheXMgaW4gNjkgeWVhcnMgKGJl
eW9uZCB0aGUgdGhyZWUgMTAwIHllYXIgcGVyaW9kcykKPiArICAgKi8KPiArICBkYXlzID0gZGF5
c19lcG9jaCArIDM2OSAqIERBWVNQRVJZRUFSICsgMTcgKyAyNCAqIDMgKyA0ICogREFZU1BFUjQw
MFlFQVJTOwo+ICsKPiArICBkYXRldGltZS0+eWVhciA9IDEgKyA0MDAgKiAoZGF5cyAvIERBWVNQ
RVI0MDBZRUFSUyk7Cj4gKyAgZGF5cyAlPSBEQVlTUEVSNDAwWUVBUlM7Cj4KPiAtICBkYXRldGlt
ZS0+eWVhciA9IDE5MDEgKyA0ICogKGRheXMgLyBEQVlTUEVSNFlFQVJTKTsKPiArICAvKgo+ICsg
ICAqIE9uIDMxc3QgRGVjZW1iZXIgb2YgYmlzc2V4dGlsZSAobGVhcCkgeWVhcnMgMzY1IGRheXMg
ZnJvbSB0aGUgYmVnaW5uaW5nCj4gKyAgICogb2YgdGhlIHllYXIgZWxhcHNlZCBidXQgeWVhciBp
c24ndCBmaW5pc2hlZCB5ZXQgLSBldmVyeSA0MDAgeWVhcnMKPiArICAgKiAzOTYgaXMgNCB5ZWFy
cyBsZXNzIHRoYW4gNDAwIHllYXIgbGVhcCBjeWNsZQo+ICsgICAqIDk2IGlzIDEgZGF5IGxlc3Mg
dGhhbiBudW1iZXIgb2YgbGVhcCBkYXlzIGluIDQwMCB5ZWFycwo+ICsgICAqLwo+ICsgIGlmIChk
YXlzIC8gREFZU1BFUjEwMFlFQVJTID09IDQpCj4gKyAgICB7Cj4gKyAgICAgIGRhdGV0aW1lLT55
ZWFyICs9IDM5NjsKPiArICAgICAgZGF5cyAtPSAzOTYgKiBEQVlTUEVSWUVBUiArIDk2Owo+ICsg
ICAgfQo+ICsgIGVsc2UKPiArICAgIHsKPiArICAgICAgZGF0ZXRpbWUtPnllYXIgKz0gMTAwICog
KGRheXMgLyBEQVlTUEVSMTAwWUVBUlMpOwo+ICsgICAgICBkYXlzICU9IERBWVNQRVIxMDBZRUFS
UzsKPiArICAgIH0KPiArCj4gKyAgZGF0ZXRpbWUtPnllYXIgKz0gNCAqIChkYXlzIC8gREFZU1BF
UjRZRUFSUyk7Cj4gICAgZGF5cyAlPSBEQVlTUEVSNFlFQVJTOwo+IC0gIC8qIE9uIDMxc3QgRGVj
ZW1iZXIgb2YgYmlzc2V4dGlsZSB5ZWFycyAzNjUgZGF5cyBmcm9tIHRoZSBiZWdpbm5pbmcKPiAt
ICAgICBvZiB0aGUgeWVhciBlbGFwc2VkIGJ1dCB5ZWFyIGlzbid0IGZpbmlzaGVkIHlldCAqLwo+
ICsgIC8qCj4gKyAgICogT24gMzFzdCBEZWNlbWJlciBvZiBiaXNzZXh0aWxlIChsZWFwKSB5ZWFy
cyAzNjUgZGF5cyBmcm9tIHRoZSBiZWdpbm5pbmcKPiArICAgKiBvZiB0aGUgeWVhciBlbGFwc2Vk
IGJ1dCB5ZWFyIGlzbid0IGZpbmlzaGVkIHlldCAtIGV2ZXJ5IDQgeWVhcnMKPiArICAgKi8KPiAg
ICBpZiAoZGF5cyAvIERBWVNQRVJZRUFSID09IDQpCj4gICAgICB7Cj4gICAgICAgIGRhdGV0aW1l
LT55ZWFyICs9IDM7Cj4gLSAgICAgIGRheXMgLT0gMypEQVlTUEVSWUVBUjsKPiArICAgICAgZGF5
cyAtPSAzICogREFZU1BFUllFQVI7Cj4gICAgICB9Cj4gICAgZWxzZQo+ICAgICAgewo+ICAgICAg
ICBkYXRldGltZS0+eWVhciArPSBkYXlzIC8gREFZU1BFUllFQVI7Cj4gICAgICAgIGRheXMgJT0g
REFZU1BFUllFQVI7Cj4gICAgICB9Cj4gLSAgZm9yIChpID0gMDsgaSA8IDEyCj4gLQkgJiYgZGF5
cyA+PSAoaT09MSAmJiBkYXRldGltZS0+eWVhciAlIDQgPT0gMAo+IC0JCSAgICAgID8gMjkgOiBt
b250aHNbaV0pOyBpKyspCj4gLSAgICBkYXlzIC09IChpPT0xICYmIGRhdGV0aW1lLT55ZWFyICUg
NCA9PSAwCj4gLQkJCSAgICA/IDI5IDogbW9udGhzW2ldKTsKPiArCj4gKyAgaXNfYmlzZXh0aWxl
ID0gZGF0ZXRpbWUtPnllYXIgJSA0ID09IDAKPiArICAgICAgICAgICAgICAgICAmJiAoZGF0ZXRp
bWUtPnllYXIgJSAxMDAgIT0gMCB8fCBkYXRldGltZS0+eWVhciAlIDQwMCA9PSAwKTsKCkV2ZW4g
aWYgaXQgd29ya3MgaXQgaXMgbm90IGZ1bGx5IGNvcnJlY3QuLi4KCmlzX2Jpc2V4dGlsZSA9IChk
YXRldGltZS0+eWVhciAlIDQgPT0gMCAmJgogICAgICAgICAgICAgICAgKGRhdGV0aW1lLT55ZWFy
ICUgMTAwICE9IDAgfHwgZGF0ZXRpbWUtPnllYXIgJSA0MDAgPT0gMCkpID8gdHJ1ZSA6IGZhbHNl
OwoKPiArICBmb3IgKGkgPSAwOwo+ICsgICAgICAgaSA8IDEyICYmIGRheXMgPj0gKChpID09IDEg
JiYgaXNfYmlzZXh0aWxlID09IHRydWUpID8gMjkgOiBtb250aHNbaV0pOwo+ICsgICAgICAgaSsr
KQo+ICsgICAgZGF5cyAtPSAoKGkgPT0gMSAmJiBpc19iaXNleHRpbGUgPT0gdHJ1ZSkgPyAyOSA6
IG1vbnRoc1tpXSk7Cj4gICAgZGF0ZXRpbWUtPm1vbnRoID0gaSArIDE7Cj4gICAgZGF0ZXRpbWUt
PmRheSA9IDEgKyBkYXlzOwo+ICAgIGRhdGV0aW1lLT5ob3VyID0gKHNlY3NfaW5fZGF5IC8gU0VD
UEVSSE9VUik7Cj4gZGlmZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi9kYXRldGltZS5oIGIvaW5jbHVk
ZS9ncnViL2RhdGV0aW1lLmgKPiBpbmRleCBiY2VjNjM2ZjAuLmZmODQ3ZTg0NyAxMDA2NDQKPiAt
LS0gYS9pbmNsdWRlL2dydWIvZGF0ZXRpbWUuaAo+ICsrKyBiL2luY2x1ZGUvZ3J1Yi9kYXRldGlt
ZS5oCj4gQEAgLTU0LDggKzU0LDkgQEAgdm9pZCBncnViX3VuaXh0aW1lMmRhdGV0aW1lIChncnVi
X2ludDY0X3Qgbml4LAo+ICBzdGF0aWMgaW5saW5lIGludAo+ICBncnViX2RhdGV0aW1lMnVuaXh0
aW1lIChjb25zdCBzdHJ1Y3QgZ3J1Yl9kYXRldGltZSAqZGF0ZXRpbWUsIGdydWJfaW50NjRfdCAq
bml4KQo+ICB7Cj4gLSAgZ3J1Yl9pbnQzMl90IHJldDsKPiArICBncnViX2ludDY0X3QgcmV0Owo+
ICAgIGludCB5NCwgYXk7Cj4gKyAgYm9vbCBpc19iaXNleHRpbGU7Cj4gICAgY29uc3QgZ3J1Yl91
aW50MTZfdCBtb250aHNzdW1bMTJdCj4gICAgICA9IHsgMCwKPiAgCTMxLAo+IEBAIC03NSwxNSAr
NzYsMTEgQEAgZ3J1Yl9kYXRldGltZTJ1bml4dGltZSAoY29uc3Qgc3RydWN0IGdydWJfZGF0ZXRp
bWUgKmRhdGV0aW1lLCBncnViX2ludDY0X3QgKm5peCkKPiAgICBjb25zdCBpbnQgU0VDUEVSSE9V
UiA9IDYwICogU0VDUEVSTUlOOwo+ICAgIGNvbnN0IGludCBTRUNQRVJEQVkgPSAyNCAqIFNFQ1BF
UkhPVVI7Cj4gICAgY29uc3QgaW50IFNFQ1BFUllFQVIgPSAzNjUgKiBTRUNQRVJEQVk7Cj4gLSAg
Y29uc3QgaW50IFNFQ1BFUjRZRUFSUyA9IDQgKiBTRUNQRVJZRUFSICsgU0VDUEVSREFZOwo+ICsg
IGNvbnN0IGdydWJfaW50NjRfdCBTRUNQRVI0WUVBUlMgPSA0ICogU0VDUEVSWUVBUiArIFNFQ1BF
UkRBWTsKPgo+IC0gIGlmIChkYXRldGltZS0+eWVhciA+IDIwMzggfHwgZGF0ZXRpbWUtPnllYXIg
PCAxOTAxKQo+IC0gICAgcmV0dXJuIDA7Cj4gICAgaWYgKGRhdGV0aW1lLT5tb250aCA+IDEyIHx8
IGRhdGV0aW1lLT5tb250aCA8IDEpCj4gICAgICByZXR1cm4gMDsKPgo+IC0gIC8qIEluIHRoZSBw
ZXJpb2Qgb2YgdmFsaWRpdHkgb2YgdW5peHRpbWUgYWxsIHllYXJzIGRpdmlzaWJsZSBieSA0Cj4g
LSAgICAgYXJlIGJpc3NleHRpbGUqLwo+ICAgIC8qIENvbnZlbmllbmNlOiBsZXQncyBoYXZlIDMg
Y29uc2VjdXRpdmUgbm9uLWJpc3NleHRpbGUgeWVhcnMKPiAgICAgICBhdCB0aGUgYmVnaW5uaW5n
IG9mIHRoZSBlcG9jaC4gU28gY291bnQgZnJvbSAxOTczIGluc3RlYWQgb2YgMTk3MCAqLwo+ICAg
IHJldCA9IDMgKiBTRUNQRVJZRUFSICsgU0VDUEVSREFZOwo+IEBAIC05NCwxMyArOTEsMjcgQEAg
Z3J1Yl9kYXRldGltZTJ1bml4dGltZSAoY29uc3Qgc3RydWN0IGdydWJfZGF0ZXRpbWUgKmRhdGV0
aW1lLCBncnViX2ludDY0X3QgKm5peCkKPiAgICByZXQgKz0geTQgKiBTRUNQRVI0WUVBUlM7Cj4g
ICAgcmV0ICs9IGF5ICogU0VDUEVSWUVBUjsKPgo+ICsgIC8qCj4gKyAgICogQ29ycmVjdCBhYm92
ZSBjYWxjdWxhdGlvbiAod2hpY2ggYXNzdW1lcyBldmVyeSA0IHllYXJzIGlzIGEgbGVhcCB5ZWFy
KQo+ICsgICAqIHRvIHJlbW92ZSB0aG9zZSAiZmFsc2UgbGVhcCB5ZWFycyIgdGhhdCBhcmUgZGl2
aXNpYmxlIGJ5IDEwMCBidXQgbm90IDQwMC4KPiArICAgKiBTaW5jZSB0aGlzIGxvZ2ljIHN0YXJ0
cyB3aXRoIHNlY29uZHMgc2luY2UgMTk3MywgMTUgaXMgdXNlZCBiZWNhdXNlOgo+ICsgICAqICAt
ICgxOTczIC0gMSkgLyAxMDAgPSAxOSAoZmxvb3IgZHVlIHRvIGludGVnZXIgbWF0aCkKPiArICAg
KiAgLSAoMTk3MyAtIDEpIC8gNDAwID0gNCAoZmxvb3IgZHVlIHRvIGludGVnZXIgbWF0aCkKPiAr
ICAgKiAgLSAxOSAtIDQgLSAxNSA9IDAgKHdlIHdhbnQgdG8gc3RhcnQgd2l0aCBubyAiZmFsc2Ug
bGVhcCB5ZWFycyIgYXQgdGltZQo+ICsgICAqICAgICB6ZXJvIG9mIDE5NzMpCj4gKyAgICovCj4g
KyAgcmV0IC09ICgoZGF0ZXRpbWUtPnllYXIgLSAxKSAvIDEwMCAtIChkYXRldGltZS0+eWVhciAt
IDEpIC8gNDAwIC0gMTUpCj4gKyAgICAgICAgICogU0VDUEVSREFZOwo+ICsKPiAgICByZXQgKz0g
bW9udGhzc3VtW2RhdGV0aW1lLT5tb250aCAtIDFdICogU0VDUEVSREFZOwo+IC0gIGlmIChheSA9
PSAzICYmIGRhdGV0aW1lLT5tb250aCA+PSAzKQo+ICsgIGlzX2Jpc2V4dGlsZSA9IGF5ID09IDMK
PiArICAgICAgICAgICAgICAgICAmJiAoZGF0ZXRpbWUtPnllYXIgJSAxMDAgIT0gMCB8fCBkYXRl
dGltZS0+eWVhciAlIDQwMCA9PSAwKTsKCkFnYWluLi4uCgppc19iaXNleHRpbGUgPSAoYXkgPT0g
MyAmJiAoZGF0ZXRpbWUtPnllYXIgJSAxMDAgIT0gMCB8fCBkYXRldGltZS0+eWVhciAlIDQwMCA9
PSAwKSkgPyB0cnVlIDogZmFsc2U7Cgo+ICsgIGlmIChpc19iaXNleHRpbGUgJiYgZGF0ZXRpbWUt
Pm1vbnRoID49IDMpCgppc19iaXNleHRpbGUgPT0gdHJ1ZSAmJiAuLi4KCj4gICAgICByZXQgKz0g
U0VDUEVSREFZOwo+Cj4gICAgcmV0ICs9IChkYXRldGltZS0+ZGF5IC0gMSkgKiBTRUNQRVJEQVk7
Cj4gICAgaWYgKChkYXRldGltZS0+ZGF5ID4gbW9udGhzW2RhdGV0aW1lLT5tb250aCAtIDFdCj4g
LSAgICAgICAmJiAoIWF5IHx8IGRhdGV0aW1lLT5tb250aCAhPSAyIHx8IGRhdGV0aW1lLT5kYXkg
IT0gMjkpKQo+ICsgICAgICAgJiYgIShpc19iaXNleHRpbGUgJiYgZGF0ZXRpbWUtPm1vbnRoID09
IDIgJiYgZGF0ZXRpbWUtPmRheSA9PSAyOSkpCgppc19iaXNleHRpbGUgPT0gdHJ1ZSAmJiAuLi4K
Ci4uLiBhbmQgSSB3b3VsZCBkcm9wICJpc18iIGZyb20gdmFyaWFibGUgbmFtZS4uLgoKRGFuaWVs
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRl
dmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3Jn
L21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
