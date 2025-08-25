Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5E869CA0EFA
	for <grub-devel@archiver.kernel.org>; Mon, 25 Aug 2025 17:35:05 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uqb5A-00069X-UJ; Mon, 25 Aug 2025 13:34:12 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uqb54-00068X-UW
 for grub-devel@gnu.org; Mon, 25 Aug 2025 13:34:07 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uqb4m-0007lo-Sx
 for grub-devel@gnu.org; Mon, 25 Aug 2025 13:34:03 -0400
Received: from pps.filterd (m0333521.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 57PHRKvA010879;
 Mon, 25 Aug 2025 17:33:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2025-04-25; bh=9lDnto+N8tZhiGa8Qo
 J+hA3AIMTvp9fxrdZZRMmznPU=; b=fsAzsGbplBYwlJFXbkI2f0J7fEbkNcuYHW
 MhIHN4e9iDOBe/TwBD+4Y2Wai2G6yDpgli7KTeOqOlfs5MbHiOgW8v5AuK7eNEHH
 nTHzb12eHOqhPTEmjKBJexI0ybP1Caw6EcX1mnzILVQSmlJDAEL37iD/NQvAeFMj
 t6fVBNNibq+/T/Kj//HkArlEO19PP3kZw1nhqWAZfjR97IZX672DC+yp8mwLWi7A
 vF+HBOhHC5DT1mLXKUcqrFEWLpJy715VJd81M1Me+BglxgmY48ef1Cyv7QwOjnDk
 2qROr8k2YAy7DqZRLGbzs7UTWuynCykHd2bD0MPcVbNwqmXLRBvw==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 48q4jajrpc-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 25 Aug 2025 17:33:37 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 57PH5Tv8018912; Mon, 25 Aug 2025 17:33:37 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10on2081.outbound.protection.outlook.com [40.107.94.81])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 48q438j3ra-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 25 Aug 2025 17:33:37 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PPduNK+Sx95xEoFSM6mDIZ27pxyvAhBJ/EnhcBi5HhxHHZ6XRTRe/MPrAfEVt7+rdorTTHuK7+v/HbGx6TV8JdtfwNgWakigIcUlpm+nM+vftgHzMiPvLynidbe78m+ARJXBWPuHiugMqfuDCClIC4h2Nd357b/zlFNBMo5Y+j531moEolkqxu4GXjIotqfEKB7T5PG5PqLmD7nfEuk5syM12JMWv19e/CuNUDvn80D7HZViWc8EnhsYQQAuyFmG7Jn5we3fcilDZ/gpGih7Dw3Cc/um5y3K0xJxkhiGC9yznGxA1QPChmZ8SQvDeKDjJqcQTSS3RqIlgQXUMgIyWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9lDnto+N8tZhiGa8QoJ+hA3AIMTvp9fxrdZZRMmznPU=;
 b=H/Ynhuo6rMagsRP2azMetYmQFJkmzHHe+KlreZsGxpQ3YeDhZqRuUK22Q1u6G9bM9VWbglpk63/akMOMnaOBjmInn8MtUFSyNgS760miyLXpipJlubfV3MaB3V7q+BAZUHlDP1cUhWiNehtOIg910Bi7bcS9JR7iCeF8bdgpfnuM7OyDT6xWYuYbfKBWFZH6jvM/mg6CPXKr7DFeSz9CuvSDbwZBRX19FcOlr6yeitL/XqoovXFFJ+PIwlFmZefuHKcMzsEnJXQ+mWE+J092OP2UUM9zlIzivKZkSsMOGZszN5xOuJpcZaK0iuzhDBfVqPQgnfkbG5QahQwo2KsZBw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9lDnto+N8tZhiGa8QoJ+hA3AIMTvp9fxrdZZRMmznPU=;
 b=ifoeGo+eLpcHMA9KsuI4B0Tdty+JjJnY8NNLrg86D4NRxa/tzrdb1QVu4iJzJZZMchDvPNLnp3T2sof0EInwSpH5uFu9T11p8SDL68gv2IHzNEeQt5mCTLqzBLWPy9F1ghFMfxxZNsdE5s7bKyiyO4zshQ9bmvCovfqsIgnCLio=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by MN0PR10MB5958.namprd10.prod.outlook.com (2603:10b6:208:3ce::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9052.20; Mon, 25 Aug
 2025 17:33:34 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b%4]) with mapi id 15.20.9031.023; Mon, 25 Aug 2025
 17:33:34 +0000
Date: Mon, 25 Aug 2025 19:33:29 +0200
To: Andrew Hamilton <adhamilt@gmail.com>
Subject: Re: [PATCH v3 2/2] date_unit_test: test dates outside of 32-bit unix
 range
Message-ID: <aKyeabEu21BAN+/e@tomti.i.net-space.pl>
References: <20250418145400.55884-1-adhamilt@gmail.com>
 <20250418145400.55884-3-adhamilt@gmail.com>
Content-Disposition: inline
In-Reply-To: <20250418145400.55884-3-adhamilt@gmail.com>
X-ClientProxiedBy: WA2P291CA0019.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1e::26) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|MN0PR10MB5958:EE_
X-MS-Office365-Filtering-Correlation-Id: 9c4baf83-42df-4510-3007-08dde3fd8467
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|366016|1800799024|7053199007;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?kMdm0jsQwyKImSHCZIt8v3DTGtBIFMQBGCe+xNocsKANZKyLsFzvX8IAv5bJ?=
 =?us-ascii?Q?Yzo+fpD9QDJlLJH1CGjStQuX2rw0XTCL5JQH7my0dmdD7sFXH1V1U7ZE+qd5?=
 =?us-ascii?Q?qGJPhofwOui4ecRh5lRV3I+FehVptRDdJeQLkgy/YNI9FaLa/e9mk4kdd+PP?=
 =?us-ascii?Q?9BK+hO7QQykX4UjJv+Ohk8pljbAkG2EtSI9mQiGLWADtgI3+eliUXKMnEYBB?=
 =?us-ascii?Q?ZaD8JPaNXASjSlongKJ8tJuDLHFl2yoXVD/LchlEvPGTf0LObBXsU/BMyk7g?=
 =?us-ascii?Q?pyApm11amA7XVr08D3kj058s1LwE+zxMN0Ah1qQ0wfo+bVDseeiJaj7rKx52?=
 =?us-ascii?Q?1qxJDZP2bzRqMO0twOQr0I5uFqM0UpD7pTgcLLDsw0qTrboQjRT69CRvTyV9?=
 =?us-ascii?Q?Lh0naqxwTbOkBqIPmawaaT86DwokstSnKLRfh4kuHIAsuSC9dx2hJLThNu5s?=
 =?us-ascii?Q?m+zuokEg7Ljrk0U8YK+Av8Glr/dSqeCQtIratmymSAUOXSsbbmtsF/1lEhMr?=
 =?us-ascii?Q?AbyFSm7lFpB8psP103JBBM9mnrdn58zXKFqfkdWn0eqQHQMQuPTpVfRhh7TY?=
 =?us-ascii?Q?gIpyHo6EnxfGD15G/oG6sFTtlss4m6O4J8XFCjtdLaINDoxCv1C+vxfmKh0c?=
 =?us-ascii?Q?moi9gu3B06+9P0MyzG2wKhX4dXtd55zjLDMQgHaG81YcgcPIVHiKA6h+cjSy?=
 =?us-ascii?Q?TTGcL4Jq8I/SLz4HuL8aihwDPSBegtv+LSNqpoZSc8C72+ZL9dDxph/XSyRK?=
 =?us-ascii?Q?0VLEMebnZt2U8cLFib5QyEjqvt2pbA0LRPqQa3mY5rCWWwLh+agNHuWd/S5n?=
 =?us-ascii?Q?nttk85jUMDZ6UgTGyiO9PHAp50B9Bs4YmNYbNCEanyzK2h76AeOvPXchtM5Z?=
 =?us-ascii?Q?HTKM+qPBPPrhLIsbhdx4JyNYjq12pDQGNIR+b1GQRLJPdUWhSSZcSm05o4W7?=
 =?us-ascii?Q?dHj/6ozCVrZDkDblxVQHMlThILU7tnpKfsgFVyz/VXPsl2Ygj3RnvhMOeO7N?=
 =?us-ascii?Q?hrqCiqXl5SU0O5RSwVnBjryH5qZTOwZTh0vuHaInVxiJSuYTLi8z4xglDfRb?=
 =?us-ascii?Q?v5bCBM7xhxC3TyQpQArK8AafEetc9zyIFOOmQLhB0ic46ZgtXjVy8xI/Hl5E?=
 =?us-ascii?Q?YmeRm5AuD9YJJlSKKUnV1eWGrosnwDBv4cWRGwoWygjbm6gq9fRHz6ugb26Y?=
 =?us-ascii?Q?LGnzUGBu6/hMPC3xBZgYB18K1qGVVyhX4ZuQUopGHnTdQZmNfy5Xc467eUdK?=
 =?us-ascii?Q?QgRvsJZpbqwofAVQ6puep8t4VK/KEizTk8JIZ347PvmaqQnn4KGBaxf2DDan?=
 =?us-ascii?Q?jTCsV/QAtbqpnj9PwThH6As7AasZUko0o5kfFSZ2eZpajasZAyqyemnO0av0?=
 =?us-ascii?Q?8lMY87LxfLWiBdStIb7vMGyTueRH0ixYSWnCfONdfo7eqK0s4HpDwsTZ9Bq4?=
 =?us-ascii?Q?FgfLr7wnPN4=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(1800799024)(7053199007); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?sIPAS/f2Im+WdyJv/BrpU12TGoqKpbnlVJBYaepePCFCNNUBUFy1uoToMiue?=
 =?us-ascii?Q?Oc5J35t5LovRK6xRSVPsr+KpULIplwF3H4OEkvolCqeJP3FgJ0OMjDgO0WPv?=
 =?us-ascii?Q?jW8rjCbHOntiiXOrCidZ5pWesaYBqUKRdjgvbzVBQ387JXUNRjCmyH+llsBw?=
 =?us-ascii?Q?o/+tRW5034OiseeGLPOThaEpmNOUVCb2cDqMFHRt0ngE2OKC4L5dKpQeq+6x?=
 =?us-ascii?Q?6/cKT/YHlED2/7WaMDkMVLFf5+JDlfTkAY+pwo3AAbdTkzgNr2OlMigVrhdf?=
 =?us-ascii?Q?xawVUoCAnMGcs6LQfnYxX+Aqds/rHvdKmmPML9zwEAKfIqcRtLWrcrsbDAon?=
 =?us-ascii?Q?gJyHElsb06zwSIXNpVqAt4xZtZb5MuStDgOHytO8VJum+02pWX3EsFkrT3Qm?=
 =?us-ascii?Q?VCzJh86G+5FMegsIO8EhxdfeQlqFMxPCykL0462CHRQx/aVH423uCpitQKul?=
 =?us-ascii?Q?rw8CGLaT0jzH05LurBHbXp7YvcQyhhelI/u3eW8KJdmzaFvEeMxKfotcp8A6?=
 =?us-ascii?Q?0lCeVkq+0v/wOeFUqtQqgUpYLtujaYLkQAswok5fIrn6H4eAyb4myydvVSR5?=
 =?us-ascii?Q?bjIWAogkOSeGuLdcCOB+p3Z2LSFUXeSxKCIgSAzmAFW8cH9Me4FpVyUnejB4?=
 =?us-ascii?Q?EvO2IHSJLfCaXK1YKqJ0OKZ3flh+8kSgcC5L7N0l/DKk52uArndGFIgmXqEz?=
 =?us-ascii?Q?dqnxGoi+a9KazdfQjySKyHJbOO+LMP+rhWUT/B0XMz9ZM0/KOA+SJSLUh+T/?=
 =?us-ascii?Q?uL6VyxRGI4+O4sNH0iC6zzUs1hO+vNa/sH6A4BgmShsMLYfViPV1Bl5kl0PZ?=
 =?us-ascii?Q?IZrO7xdXJs9h6xbtjabOkaV7kC/1f69DnuskuD9btOlwFCh953322ukbwZMf?=
 =?us-ascii?Q?Pn3LDy3+uKm3WwecbXr9/79FDxpgkNXQF0QDoyoYMoRIsT0ysUQ5FgnNkUDu?=
 =?us-ascii?Q?FoQxLOMABZ48eJJvy959SrnVUmKqU8AyevmUjfnu8qNKj4cyctJVKK+RYp2c?=
 =?us-ascii?Q?C63u+8T0AteB48/vNKPgy/meu+8eGSALdHaYoEwUns+2Xgn725V3uDLQfUKd?=
 =?us-ascii?Q?A3zTueuBAZTQz25n10JUoJBQmd9IsiFnqMzIpfPHOd5gsUyW6h9obddviimE?=
 =?us-ascii?Q?QJmfVjm25kqAmYd73gX+DgeEiCeiyk3hVJ0J8WtNVgcVkvmIKvHXgipynQDx?=
 =?us-ascii?Q?b4b99YFx0K2hnWi/mmS+hWeRguY5LW6Zz/PaP9LuCVAo/fSeZnp/SOhgrkX3?=
 =?us-ascii?Q?FnXUIzKKw9x244lHty1L28NP5u7z967E+JMCqXjMDJdfsdLxLxOEFFwbzaBc?=
 =?us-ascii?Q?lk0LH0phtfdjQkZ1OOvPunOuAw/QlVGYG97FrA9UFip0QcMBkinF5bM1X9U5?=
 =?us-ascii?Q?yhUaCo551Yv5qndGWgaQXoqNhJSAxl9N8Gbc0uCP6+EE42+R30zTS0BXKsrm?=
 =?us-ascii?Q?k6+73GLMH7JmID8aHqdHRReQHMSujfWM+tSSyGNW6rZ3W/8tME98yEagmdqt?=
 =?us-ascii?Q?oxbsnUJeD+VlVcbmv/uWwa40A60TVIfgMH/UzRHvR0jVE2k/rMd/PidssjfT?=
 =?us-ascii?Q?Mwd8wa8f5wr4XcEpydWhTifDiz/qy7jc6ADzTNYr?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: POqimJuBDALWQiavBfaXAlYy1+am8clPpsDgfj1VHXrND25erFxhPRMwhpq8N3Og/GaOP5UP/G34fXiJO88VSiPxOmn3bv4v77LxCDaVrpzgHxOIGDs6R0AgmeZKndAvaEhykV43QDzxIo+Ks+Vafad6x+rTQmDpbk4OwwrxAOW0oynNTQaWP2yTn2czJh5sjOCZULPv0HWp74i1WIzZsTclwaDX5Jq8mXycQhjmbpaFWz/7Cv0XTQROd8uLe9czB8aLARhpVVW3CfkGcXO0pVAJaPjmUCA5rWLVKU9XX6MVeAUHS89374UBX3NbyJ+6S6wDZIzxrEIWR8zLM/wKfXSR0eVD3jyGMJ+ZI5+kbsNwW68iCJc3IEKFAMhfNUSr01Y5rGxNd4EMnB38vfWFYsLK8LOozlyuxj6xrq1VV+trAANpNq+jCpzFWUa/krq3RV5ayyqN07uffB2LoA90w0q1iPnod734/DHI2+asa18JHDzwJbjIrPQhGzsUqh8RR0kkkGwkk7Jw2NiwkZcqi+nEF9fJSfOTM7lmUc337xMV4KLcfcopsnsFnCH5CPcDHhONkUuK8X6RsObV9c2qVu83rZraCFQW34lC0ZGltsM=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9c4baf83-42df-4510-3007-08dde3fd8467
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 25 Aug 2025 17:33:34.5928 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: aUSc+AXknmv8RqYqUlQ0PSbUwPWXrMlJBt60QqCteCg45w5TWwPFtPCiVWVaDmWIUIUfXx6qbHYvIyy6RSmhJA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR10MB5958
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-08-25_08,2025-08-20_03,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 suspectscore=0
 mlxscore=0 phishscore=0 bulkscore=0 malwarescore=0 spamscore=0
 adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2508110000 definitions=main-2508250158
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwODIzMDAxOCBTYWx0ZWRfX+U1gVz2DqHkZ
 9iVHD8k3l3SX7DUWGfHJXRlXSuqQfIM/sc1ZwEEAiOE2B4y1qRBWk51v8S3FU/XwyQ8HEdpjDzs
 9hu51AdaUHihVKdAYJn0dE+CJLssE0l8MMjx/0jWT2fX+EYQKAShJclwkZF1UmGFGw2nCBgZBn2
 bx0z7kBCMU/ZTwWggkjSDTtMnItZpqCUqZZH83ovS/8Sx+tZzfv31RHjmvs9gVJvJ1pSLQm7Rfr
 FKp4W+qHEJtEHcLKAFAq7TFgmQQxur2DmgPLcD5DIHyXIKc4sZZ5FwMdpU/IFSHE2DEy6EwiSyZ
 K/vdeW4yOusG6K1DIPuIQMgSs+Vejs1ogXEi0qVXEP6qLq0VUU0hAplADF1cn9BAACOpgGYRNR1
 DlNr30lR
X-Proofpoint-GUID: --RWGzyEx7niFXmvr5HOh6Nyetv9Xf-z
X-Authority-Analysis: v=2.4 cv=IZWHWXqa c=1 sm=1 tr=0 ts=68ac9e71 cx=c_pps
 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:117 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=wKuvFiaSGQ0qltdbU6+NXLB8nM8=:19
 a=Ol13hO9ccFRV9qXi2t6ftBPywas=:19 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=2OwXVqhp2XgA:10 a=GoEa3M9JfhUA:10 a=pGLkceISAAAA:8 a=idmkp0jLdiyS5c1NWssA:9
 a=CjuIK1q_8ugA:10
X-Proofpoint-ORIG-GUID: --RWGzyEx7niFXmvr5HOh6Nyetv9Xf-z
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -23
X-Spam_score: -2.4
X-Spam_bar: --
X-Spam_report: (-2.4 / 5.0 requ) BAYES_00=-1.9, DKIM_INVALID=0.1,
 DKIM_SIGNED=0.1, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001,
 RCVD_IN_MSPIKE_WL=0.001, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
 Vladimir Serbinenko <phcoder@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gRnJpLCBBcHIgMTgsIDIwMjUgYXQgMDk6NTQ6MDBBTSAtMDUwMCwgQW5kcmV3IEhhbWlsdG9u
IHdyb3RlOgo+IFNpZ25lZC1vZmYtYnk6IFZsYWRpbWlyIFNlcmJpbmVua28gPHBoY29kZXJAZ21h
aWwuY29tPgo+IFNpZ25lZC1vZmYtYnk6IEFuZHJldyBIYW1pbHRvbiA8YWRoYW1pbHRAZ21haWwu
Y29tPgo+ICBzdGF0aWMgdm9pZAoKWy4uLl0KCj4gIGRhdGVfdGVzdF9pdGVyICh2b2lkKQo+ICB7
Cj4gLSAgZ3J1Yl9pbnQzMl90IHRlc3RzW10gPSB7IC0xLCAwLCArMSwgLTIxMzMxNTYyNTUsIEdS
VUJfSU5UMzJfTUlOLAo+ICsgIGdydWJfaW50MzJfdCB0ZXN0c1tdID0geyAtMSwgMCwgKzEsIDk3
ODIyNDU1MiwgLTIxMzMxNTYyNTUsIC0yMTEwMDk0MzIxLCBHUlVCX0lOVDMyX01JTiwKPiAgCQkJ
ICAgR1JVQl9JTlQzMl9NQVggfTsKPiArICBncnViX2ludDY0X3QgdGVzdHM2NFtdID0geyA1Nzc0
OTY1MjAwTEwsIDQxMDg3MDA3MjVMTCwgLTUwMjkxNzk3OTJMTCB9OwoKLi4uIGFuZCBJIHRoaW5r
IGl0IHdvdWxkIGJlIG1vcmUgY29ycmVjdCB0byBjYXN0IHRoZXNlIHZhbHVlcyB0bwpncnViX2lu
dDY0X3QgaW5zdGVhZCBvZiB1c2luZyAiTEwiLi4uCgpEYW5pZWwKCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0Ckdy
dWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9n
cnViLWRldmVsCg==
