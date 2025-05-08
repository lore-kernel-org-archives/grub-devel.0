Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3F71EC3ABC0
	for <grub-devel@archiver.kernel.org>; Thu,  8 May 2025 17:03:25 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uD4eK-0001ra-7O; Thu, 08 May 2025 13:03:10 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uD4dq-0001Mz-88
 for grub-devel@gnu.org; Thu, 08 May 2025 13:02:40 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uD4dm-0004EG-Ig
 for grub-devel@gnu.org; Thu, 08 May 2025 13:02:36 -0400
Received: from pps.filterd (m0333521.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 548GlYVK020756;
 Thu, 8 May 2025 17:02:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2025-04-25; bh=Hr11sz/1o1FUjJIIrw
 qUNSWl5sdfyLHhuc/1esqXqOk=; b=ecgofQQDc5DrlqUik6h1UbDSSbhWERbAkD
 odxTgNOc8ynzm8wF3owEYVXzHpvWGBNpbS+YkTonEPWO37CPMTB3UOCRYmaSaKbn
 RlXTPu2UeszIaARaQ5EQzsL+Hj0UnZqtuv6CYmuZP+5fqWcNauNTh7qV6AwIu389
 183WtAjW8fRDsS7/RvYPlnvnFzMubK+MTuFnFN3F0Jog9hJgyCXTS24iaaG0XccQ
 4DEuxDfJ+8jMV6DC+jnhyr0h8vZEUQSSN5C9jHdUd2P+k+OdYkFiWpY3KsrGEeo8
 z2CONPnWv5aV2/HLZI1ZQkBFN3lrjM3q3OGRW36MYEbV+b2CMCsw==
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 46h0eh00x8-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 08 May 2025 17:02:28 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 548GD7qu024461; Thu, 8 May 2025 17:02:27 GMT
Received: from ch5pr02cu005.outbound.protection.outlook.com
 (mail-northcentralusazlp17012055.outbound.protection.outlook.com
 [40.93.20.55])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 46d9kj6g19-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 08 May 2025 17:02:27 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=n16vcOXp4ztd7ngWAuaZuDVE+bHyach7Vp7owqPh8kSYuOOH+Ha3+FdEchYmmgvv4uG7h/1KwbSYJyy7a9cggrJaxaQvnEoBTOpOzss1AA2WSZBwX5o99dypqsMJ7/otD3iEnE41AxBLxKv2dnvraOmqzOcSgapOwk5SEpcXmbsA7Zje0il/CSOGKO1JMaREWfxZhpM6KLJZh9eeCaKidyiJ53p9L3u97A0peM/QrHZfvofi6EZNtRFJz3H/KL6865a4hNtb832k7zY7SUrTsALSW7ZWI23f8Lw6t86r/2GdtSIBNElLL0XCsE1KrfLE86MlmDVDb+Q/3i0JrAIkvw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Hr11sz/1o1FUjJIIrwqUNSWl5sdfyLHhuc/1esqXqOk=;
 b=W/j9KJ7/4MKMfMYQ3A9f9LzdJNln1wuepcBP3Tw8ulQzvi8e7SJi3qoVm4s2/hl7zcD2LwOL/32rRJMBEQZJQLCgV8An6lt1XwsoBSDh5migjwRFiTiEu5UKtPnKgzi/ZoE1Hl4GNqAmOhMBVHMIGqJUzvgCPBDqrRVNzkKqHTu4+JQWZldF2gm5334asERaQSuPankiLeJxKqYdnxMfcVn5QgoT1WSvsy6ZUqMawfJpL669UJmcoPXl3T8ijDV8zSRFQ9iAwQSZBgGv1U2QMcqvlJxKPy+HL/VFmM3dg7TOgyyT2s/yxjZXh7kW518ulGHHC22SgOAyMvme8QGYYw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Hr11sz/1o1FUjJIIrwqUNSWl5sdfyLHhuc/1esqXqOk=;
 b=V5zo50tAaFjZNVI0grS5y6MEBgvnEX3Q4mhnpa/s7lE5T4oKFAKR0qxtNRQ+2dS9tNXyngrDm+SIG2+LyOS95Epv3T5lu3Hkb00LPMyM3G0eHO4rS+7e+S70OfSJIQKhV+Emb8E2BYP0YhQJCx8DRAty8vCTBBIjABwZv57wwhw=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by SA6PR10MB8160.namprd10.prod.outlook.com (2603:10b6:806:43f::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8722.21; Thu, 8 May
 2025 17:02:24 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b%5]) with mapi id 15.20.8722.018; Thu, 8 May 2025
 17:02:24 +0000
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 1/8] kern/rescue_reader: Block the rescue mode until
 the CLI authentication
Date: Thu,  8 May 2025 19:02:07 +0200
Message-Id: <20250508170214.26577-2-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20250508170214.26577-1-daniel.kiper@oracle.com>
References: <20250508170214.26577-1-daniel.kiper@oracle.com>
X-ClientProxiedBy: FR5P281CA0050.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:f0::6) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|SA6PR10MB8160:EE_
X-MS-Office365-Filtering-Correlation-Id: ee5b3972-4852-48a3-2355-08dd8e521ab3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|376014|1800799024;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?oVkEqllSAZoyxXlRNtOBKrPiMs5vFIU6A/GEWoKp7J3m+mTNVVAf4eP0mKMO?=
 =?us-ascii?Q?0+TSmO81dXC4Go3RpMdXtRTaudNeb+7dnXfGXkqm23F+A+xDKBJbYB2qa66Y?=
 =?us-ascii?Q?PGidjsIqmLRKcHubllGz4YNjz/f0IO9TD5d1H3RFnwbVcFnD78a46i1ScbW2?=
 =?us-ascii?Q?2QJiH/dfwjbr+Eg2KyT6jsR8GEWCLA/MlYz3j7qLAe4PQ1TnEvMyWkolDOq5?=
 =?us-ascii?Q?0X+uJcazLH0oxrlIfNhEwH7fdHwPbMiePuhHF29hFcfOTJFpyChhS2jpCoKo?=
 =?us-ascii?Q?xpbCOt4GlYETdCnwW/tih8x5XHSDAMrptJ9YM2iAGF0FOJwp2UizZbcWM/rA?=
 =?us-ascii?Q?g5JgEXW+9NfXR2o2oOdj50DPbFUU8tN1QMszj0l/ExiW1/6sVm2aDU5lSGec?=
 =?us-ascii?Q?rBs7pgrXkVrIGp7N09K8eK6txiX5/ZyYDx9hSP2EHt8x9uPafCZP/bchvFmG?=
 =?us-ascii?Q?yMfZLle7vjjtNKSrjecm1yMpyFDms7/Plck78Csag6curaRn3F9PnDZ6IBKg?=
 =?us-ascii?Q?N9ubmgfLiqQfMjeWaBZPZ3zwCWgXYL6rGiBEFbVW+AVbpnBYL0FkxM5xa5Kk?=
 =?us-ascii?Q?nUFkwP2yVafwVdSGD4XTTJlQdq8MNNHJN2JETNFkTlsdRMC6UexWb0L2wx75?=
 =?us-ascii?Q?+xWfBEjVqCJAsvd7AGNqPh4oJJWKhHbJQOAkSqfO0Mr69FodMdiTbsdfhsc6?=
 =?us-ascii?Q?2qV1G871mwNN6LKmEaJZv1FGx+Y1JqGJJwD40tLzIeZ0yb/4G3VPk0wuv3Ll?=
 =?us-ascii?Q?K66M/+/xk9zXJHTlxC0/du3omo29G1ccQEaogn047jOQU/vVz9Xp3Ltt2Gsh?=
 =?us-ascii?Q?8dL4fnQ5snigj5BsRX3aq1jjlcmQQ3pGINc/sGEOqww2fTB4ZysOa8C/X823?=
 =?us-ascii?Q?tG+uG8iJ6WUCWud3BQ3GM8sGXWN5OovfafP5Lg5+RvDVX8TVrUIchl9ZaJ+U?=
 =?us-ascii?Q?EpvyRhMt8fV2biLzBD2QQ5jiGGzEEwnker7kvBb3zaaaHG5xMXydZGD8qe/P?=
 =?us-ascii?Q?2mWO43t1Is1U+UelbDAYHXzDQKyym4RqmF8+Qx945l6HLITh8FN2QLIgkgX7?=
 =?us-ascii?Q?J7FXeuwZjZJ+bh+h9vXr7SR8Ii5qK6C6sdv8F5qfamcRdhfx+u1/5r/L9uLr?=
 =?us-ascii?Q?bvpJaO6+XqF8dn5jGTmv7AGIHvP8Iw97peZlLwqKreY0bfVeeHIomPj6QG6R?=
 =?us-ascii?Q?5QjCAbJj2YaR4obQNcar9yRKFcGiYRLx812Dk6cmPDP2jmBfT0NJ8+WZRgGf?=
 =?us-ascii?Q?ef6HocwM26zuW2OmaECJ5WSEduvt8xECh7wE/pIJpyqHoZQ7rOR1Y08tbYc9?=
 =?us-ascii?Q?ltz2D623b5Pu1KvbyPeKH4T/bU75eed1zPkZeujRU+f/JOma2bfSwkxe18fF?=
 =?us-ascii?Q?oRNXZ0EawMAC6rp7+YOJgR1oCe/VZLiM6H52uPPt3d/uKWY4Mcg8wVj4daJg?=
 =?us-ascii?Q?yh7eiE0AVBg=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?IafAcQ9kiPZW2nDjHBKAqPAlQUCqgnR7hwUQ6HIhZLNU/jwj2kQo9YArghV0?=
 =?us-ascii?Q?B2zA/aD13aTVzdOn1VcxzdtgDQbjD52gTKo96Q1L0JsbRgq1coRYtVOETkEB?=
 =?us-ascii?Q?3N3kYXQjujMFU+ifZ3594qb0gh3TTz5bgPRym/CWkkFZcj9Clz9jr18O/zV9?=
 =?us-ascii?Q?rpvIQIiLKs/+pqeRKx75oPHtPa/D+i+WPAfq0L5x0dPjHa0imemZT5Lhs8z0?=
 =?us-ascii?Q?DZXRVpMDMiZ5s7bqxdQZjzT+aHHC7KWJX7GmoBxw3urGLzApCG9/ppO9EbQR?=
 =?us-ascii?Q?wmEsMxL+fkwSWtC5eBcfF+4J42bjwSz0MnuNK8xjhN9dxr3V2ecnl5/Ywfe0?=
 =?us-ascii?Q?rSInXGsxef0fwed9jGWp9RLjfhmRn+VRj5VeyvAGQq2xtSBkaprb0yF9OIKc?=
 =?us-ascii?Q?6cJRydb/+Qt5uniaW1QzUBoBNJoSPev44YD8SmBODGbvVa+TActzGOf2V9mc?=
 =?us-ascii?Q?/0jYMlu+3/ugL/PC2py3X3hsZoPcfZ172kS99aNP772BqlKnn7g/TXI+RxUy?=
 =?us-ascii?Q?zBuCRmdNACOsYSMloOvUij/Ebj72w/Hyro1npztK71NXATTnTE3qeW3hXwgJ?=
 =?us-ascii?Q?Wtyz8o8NgnL2euqyArH0J+isYgXIKUAWeHCaiuglrjVpCWaOyGBsr5/aPfQU?=
 =?us-ascii?Q?MGyX1TZ9NAO2xwZxMd/zpXeSfnfmMJOH1VKgecdiiPLuSmTdq9duUWOMYFbP?=
 =?us-ascii?Q?Na0TjGiK+B+7PPC0Mt6e1tMTPLQBtcl06OuUA4yoDy2SgZiePIgVHPX/oeSI?=
 =?us-ascii?Q?eNVbfUdKeFSn3g+8ISxcqn3hVtA3PEkL0BgH2OZ8mRqKINBHWh9CWDaKGlM7?=
 =?us-ascii?Q?T6XYrzs0gyrlz8MR3QmbBKcsh5bb78pV5ubmjXYqUnXZpAcKYAOIPZeVttl4?=
 =?us-ascii?Q?ZnPH03tn9XIwWW45Y9NMU0TTFzk/nCLcgJKTyPWl5222J4JSgJXHsr3SoXvs?=
 =?us-ascii?Q?fUMfRgOiNdUxgQuXG0mBxYaRwlStvNvHebIdrDkHV9K6VH6rysalWa6KUMvF?=
 =?us-ascii?Q?b/FceLrMFnQb/AaNrrqxh545o68A8X4OnLczKAaIbSt0MEQGffR5wXQdZVvy?=
 =?us-ascii?Q?bsw4Er4J0nmQtuQkkUZeLDIHfsDL6m5yLrn70rVnJmOiCx5Q/jWXH4p/mx4Y?=
 =?us-ascii?Q?tYe3r/LP1qyHW2UR3EMhcFwERSFGQakD+kobczUPc3GrNPn/nhBCSH19bxwq?=
 =?us-ascii?Q?qccI7uT/u17lWAQ/Iq2AJoV80K1m4pHfdwYGfoG8y8ps0fGAmkbW5JlMAcUE?=
 =?us-ascii?Q?X8oYU2ISpbw3M0741CYm25y23ThaXEjcf8+hMgqmJU/rb3NO6QZp4S1eo0ul?=
 =?us-ascii?Q?PKz5cqV7eN7H16wUBCvbKTpmGUR525n4mPLUGLoIEMUZ1dD36fBfUHYTJC28?=
 =?us-ascii?Q?v0CQ6KokKgQcI1T2nI2vEbM2vQEEpUrvPcQ72gK3y0+jjo3i6KLlyq57hmFL?=
 =?us-ascii?Q?/i+lWQ/6es2yXhHs8AtndibFOESxJTIIYnGr01/dplrmmP898CdtsRbrkUen?=
 =?us-ascii?Q?6eWNfFXeykd3rDMm2BIfYwd9K8KB9XD0pvwxFzJMOT6xiPdujyO+IjcuoC+L?=
 =?us-ascii?Q?JCVua6vZBRaiN0qVzzOcaRDjcrEtOm/PeTMRWp5q?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: Z9SF79b3b+K+RQCjjYPsbvtsE1kOjNICpgHZhbC4LDHHPYyo6p40dr/zTrMLyD9LSImxVddajpnTFjavuenK/xl9hl7DC7Gd+NT51N+1IDxvCHtuoW6qAOcVA5Ctgpesjeg97mJuBkxnm0S6e+7hRtnp/zqJMqiayWA8quaC3512xraMvK2YU1Br8S1+K7YmjrzlxrSkvWzWgMsao7ueMmYnTe8z3ZArbbCt/JOVstNIcQvbjI18GUM0xjRyQkorP9/djhQgQbjuXDJlQ7Ev8vzd69+92ZwXPE4tdhgVtVH6Bh5g4fqHduoPP0c5omQbN5s/iXOqW+E3VqLXOomjqDnoPOiW7yUDH6wBrxx9cgMCjfrez/tGaxQY2HnBighOrd6/IV6xev0dzH/iGbHOd9Czm71nRZ88taQ9vOawoXk+QN8LR/q+DNDlqgYQh5wViO7g5NcYOYzVrnUisy+HEgwLvQVzcvelG+PV6YpMCynNCUcAIb4xOr8fa03UOve8ad1h86LkScqqD+s4/QeXvH7jahMbTwAvle9KlzUxnTc2ghdoLkJWVQ4xDcgQk5dpQNImfjYfH14CGQOckc/VSZ7/yrFiUWC4PbtxDephJQM=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ee5b3972-4852-48a3-2355-08dd8e521ab3
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 May 2025 17:02:24.6220 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CFz7CVKQYALLKiGJncHsrn41oyjzI9h9ZFRUv0FliBfqhVbqdK3LU6OC3YekzfKbhGcK8nf6nvOAi6o9CgMiFA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA6PR10MB8160
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.0.736,FMLib:17.12.80.40
 definitions=2025-05-08_05,2025-05-08_02,2025-02-21_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 suspectscore=0 phishscore=0
 malwarescore=0 mlxlogscore=999 mlxscore=0 spamscore=0 adultscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2504070000
 definitions=main-2505080149
X-Proofpoint-ORIG-GUID: L5J481bPG8W3Z58xd2AgC34CbrvWYd8k
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNTA4MDE0OSBTYWx0ZWRfXwichTltKOOAL
 TjPJseP4TwD/Hx7Mp7XMBAbUl7vN46Sy6Ntv7hXzCCIW0R2iK6lXrpLDrEaJnpGWGO6f49bYQtq
 fM2CMlHK2pgMUJJMluMo2Z7CnmFpfU7EDBFPcAABLsJCkwPtIHIUv/H2BDsjvECL8kCj6wH+cfX
 MTVd5GhBUNjXOZDvICgXgtJnscfHpiEO0YPXoKLbmwP7/8VHlJvqe45KWw5TtXP43ixj3pccHCz
 F/nYfR8+6oRxc5t/bsUKBd0Q39Rzl7keyeEJWGfmJH0uBeei95quoyPQZPFjuC0hYUQpRgcOqZ7
 LTBVx2KcQDHQd1yDuc58uX9LMAIo/OuNC2q9DeW+3sL8TlUywT1XIDwqxQ5iaxHaAKZRxDaR/J/
 ps30rxvqOQXYIDB9qI1gQQLTvn0P2Ripkww+1TLKVOL1mVBv/CBE5y5qBSaZTrmikup7cDCT
X-Proofpoint-GUID: L5J481bPG8W3Z58xd2AgC34CbrvWYd8k
X-Authority-Analysis: v=2.4 cv=GdQXnRXL c=1 sm=1 tr=0 ts=681ce3a5 b=1 cx=c_pps
 a=zPCbziy225d3KhSqZt3L1A==:117 a=zPCbziy225d3KhSqZt3L1A==:17
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=wKuvFiaSGQ0qltdbU6+NXLB8nM8=:19
 a=Ol13hO9ccFRV9qXi2t6ftBPywas=:19
 a=xqWC_Br6kY4A:10 a=dt9VzEwgFbYA:10 a=GoEa3M9JfhUA:10 a=pGLkceISAAAA:8
 a=yPCof4ZbAAAA:8 a=6LCtWNFUc-q7qQpiZ1gA:9 cc=ntf awl=host:13185
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>, dfirblog@gmail.com,
 eworm@archlinux.org, glin@suse.com, mbenatto@redhat.com, mchang@suse.com,
 meissner@suse.com, tpowa@archlinux.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RnJvbTogTWF4aW0gU3VoYW5vdiA8ZGZpcmJsb2dAZ21haWwuY29tPgoKVGhpcyBmdXJ0aGVyIG1p
dGlnYXRlcyBwb3RlbnRpYWwgbWlzdXNlIG9mIHRoZSBDTEkgYWZ0ZXIgdGhlCnJvb3QgZGV2aWNl
IGhhcyBiZWVuIHN1Y2Nlc3NmdWxseSB1bmxvY2tlZCB2aWEgVFBNLgoKRml4ZXM6IENWRS0yMDI1
LTQzODIKClNpZ25lZC1vZmYtYnk6IE1heGltIFN1aGFub3YgPGRmaXJibG9nQGdtYWlsLmNvbT4K
UmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+Ci0tLQog
Z3J1Yi1jb3JlL2tlcm4vcmVzY3VlX3JlYWRlci5jIHwgMiArLQogMSBmaWxlIGNoYW5nZWQsIDEg
aW5zZXJ0aW9uKCspLCAxIGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2tlcm4v
cmVzY3VlX3JlYWRlci5jIGIvZ3J1Yi1jb3JlL2tlcm4vcmVzY3VlX3JlYWRlci5jCmluZGV4IDQy
NTk4NTdiYS4uYTcxYWRhOGZiIDEwMDY0NAotLS0gYS9ncnViLWNvcmUva2Vybi9yZXNjdWVfcmVh
ZGVyLmMKKysrIGIvZ3J1Yi1jb3JlL2tlcm4vcmVzY3VlX3JlYWRlci5jCkBAIC03OSw3ICs3OSw3
IEBAIHZvaWQgX19hdHRyaWJ1dGVfXyAoKG5vcmV0dXJuKSkKIGdydWJfcmVzY3VlX3J1biAodm9p
ZCkKIHsKICAgLyogU3RhbGwgaWYgdGhlIENMSSBoYXMgYmVlbiBkaXNhYmxlZCAqLwotICBpZiAo
Z3J1Yl9pc19jbGlfZGlzYWJsZWQgKCkpCisgIGlmIChncnViX2lzX2NsaV9kaXNhYmxlZCAoKSB8
fCBncnViX2lzX2NsaV9uZWVkX2F1dGggKCkpCiAgICAgewogICAgICAgZ3J1Yl9wcmludGYgKCJS
ZXNjdWUgbW9kZSBoYXMgYmVlbiBkaXNhYmxlZC4uLlxuIik7CiAKLS0gCjIuMTEuMAoKCl9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFp
bGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1h
bi9saXN0aW5mby9ncnViLWRldmVsCg==
