Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C4E10C021B0
	for <grub-devel@archiver.kernel.org>; Tue, 18 Feb 2025 18:03:59 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tkRwM-00043g-FF; Tue, 18 Feb 2025 13:03:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRwE-0003Zm-Cm
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:03:19 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRwC-00056J-EZ
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:03:18 -0500
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51IGMasG001539
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:03:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=4Lr7kHT5B30pNTRf7i
 6K1i1tg4BxdXfk+t5hxjaZukI=; b=Ao+kS42I8cA2gTg4CYzqI9qj2nDhHIGCwt
 uwCG1gHUNrF8c+E7sCnOb/sh4Xs7b/VQHoUSyyEcgB6noMLHsV/ygmJz5cZu+27V
 SB5UUanPHvgxnkZFXzmKc0lZyGxsDKqm39XXO9jGs84d3f1Hy0A/0bvaFx/BLJej
 sX2Q4dgUxpyoYElxi8o02vzX+4QiDGMgGzkd6EIs8ax2K45D/55ofvu18Zzb42Iz
 cQo8VaXqSOSYQo+fxAOElvkz6EAElLHbIM5tb21pVoZCpSI79KSBdFLih7WAMLZi
 t+49TognEDdiMd9YTrCTcdKyGfjpvnUG0WnRqV/JTJOKt3GIxAlw==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 44tkft77ab-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:03:14 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 51IGTldg038853
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:03:13 GMT
Received: from nam10-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam10lp2047.outbound.protection.outlook.com [104.47.58.47])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 44thcanhuv-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:03:13 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gAuUH5zcwO6mbQGTczs/ROLuJH9nzVrNDlPaRtp60iqNAYmmbX6saQ4xzU3BQ8woVbb9xYNiknxkk/q2VKEIQBHpYnUzypiIec61HPwxoeeNmTHhZ+orsFhIuJQMoeOmPfmbudGctSpDYdUNMTyrmYuPIPy5VxxpiM1qnfT0YIEUJg7q+Rq/PK5uNa7uAkyF6/1zODRy3VfnWHMeqvs8fXSW522s7mQrw0lUgmj0iiHrKYVXZO+2W8YlzUIA3YJGcQrxER1tAm3NrXQ6fC3jOIxELNwh1WmtfrXjXWrtob1ysu+tteYybBtWB2qZ5UdyFKH7eODoTNCqMyK36PQNuA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4Lr7kHT5B30pNTRf7i6K1i1tg4BxdXfk+t5hxjaZukI=;
 b=HGlgQCI6Pz/ioNHG6uf4kUT02QMSFQjlOvftVsb0iHFQZpSQTpft60rAnmazILi/jjjv6TMc+wFtB7ts3SsqwvyYdemY1jOGHp541KjWmSa8URIEJaXgQMSFMlCkHX4daQ70GJiI99DHzxMcCQG8iaonfmhpi0bwlJzum+XPuACikGaR4ck7hUpEArzqSgdBPmSVRp7TmsGS54ZvkUWT+/dq07QrV9jUwEGBTIHtAgh3BDYnxgrnn4dID7MkgPyt5dQ1AEc9qC+aAij0pX5dCx5mb+yo2lpPYZGwRty0yU29XM88vCK1mhuNCiNPrIQEWhPKG49vTrUUK/qvpDD8hQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4Lr7kHT5B30pNTRf7i6K1i1tg4BxdXfk+t5hxjaZukI=;
 b=D23MKqxwNqR+Uxyw8tAU+AeKOFOCEX5rZ71eYORyijQoI7YDu+e4beEuP+WuFyqZjtZRaK7IMxnbXlkayfd05uG1jXDtc/ALWtBSkMnhWJe59zqRR58MW32rhhvQ5AQxSzIDqG/hQkbVjMR7g3Nnt+dDReX7EgW0xbVMBnjpghc=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by SN7PR10MB6452.namprd10.prod.outlook.com (2603:10b6:806:2a3::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8445.16; Tue, 18 Feb
 2025 18:03:11 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8445.019; Tue, 18 Feb 2025
 18:03:11 +0000
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 33/73] kern/dl: Fix for an integer overflow in
 grub_dl_ref()
Date: Tue, 18 Feb 2025 19:00:39 +0100
Message-Id: <20250218180119.16617-33-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
X-ClientProxiedBy: WA2P291CA0009.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1e::6) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|SN7PR10MB6452:EE_
X-MS-Office365-Filtering-Correlation-Id: 57cc29f4-199e-4389-ed9a-08dd504681dc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|376014|1800799024;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?JlvgNTTJu9sNuqcqnVR/4b4J0QLVX8llAxyCxsy9FlSx51+dIiZMOFrRezBF?=
 =?us-ascii?Q?ZDJxA5BAo0B6y4b6XkxbsbjFTysWEnU5JkKsKPpJmWRsiL+xnG2Uj+5Y/hg6?=
 =?us-ascii?Q?Kr9XaqkkjjHTyEAo83vHFdSHugQPfOhvE7Tgz3iDjIWpVVisRIg5RYRSNN/D?=
 =?us-ascii?Q?VcchzEHwmfQaiFJCIE8cL3+XTLkstZ+M/wnjhiIAYa7Te3OvEL7aenfwIPNe?=
 =?us-ascii?Q?j1QNCcRGxiKVMQLsZX6pDLzVYMmcUEHJHC/yyTzFRICIcl5KUJYbbdNnf6/x?=
 =?us-ascii?Q?4m0MYNmmkv5ALqusge0K+0PefTcV2q+qra/asOdP7vBnR1Etiyh0m4cW1HBh?=
 =?us-ascii?Q?aTcNEEJDav6ObEb8W1c5MVI/JLaKLz5VZ0YqXwEBj99IaT2djuvSt8PpXgb6?=
 =?us-ascii?Q?9InblevPum3W7y425GUmaEU8PbFjswslztehQmcKy9abWiSmtZvz9n+u8JeN?=
 =?us-ascii?Q?XFuGrk+yPHFCE0XfqjW9P5rWHy3hnSS287XnpQjUiqNOQ4FGUJ0FsHmKAFvm?=
 =?us-ascii?Q?zLVOKMJ1V6nvs/iJRTBdLzF2sPJMG+DgZyKcw1mCoIeo127XXwjtbmxF2yXS?=
 =?us-ascii?Q?vhl7sajOVAIUfDj3x5GvIIPhj1AeAUxek9CERkDy6BDJz8zaxXNqWcuE8pGc?=
 =?us-ascii?Q?Ba0E76/20yU6G4ifTn9HORAOaZKBau8yutKBt+y8uM/Z0Y1pbRJg78Vls4JX?=
 =?us-ascii?Q?iWEUK5zAI9RM21eV7SDzff3atyOXqnCWlaDCORnwoX2kbrS/U19oNSLk3Ywg?=
 =?us-ascii?Q?OaH2fUyvP2q2vJbdjCnJ3mS83MCTr+3Ijm17+97BmcpWIxG0pMxmZZjC5/wP?=
 =?us-ascii?Q?gTN3uLvv6sX9Z2ng6CupX7L9VTYDoqNlcA3d/Vyc1Kq+UtlWpNFz9IRIOYd8?=
 =?us-ascii?Q?DpHWKlqw+BGSryZu4JgLqoSSE+Rx2l9RvM+t6flSnvsL7UJLpKKbXlUAY+4N?=
 =?us-ascii?Q?5p8ncRrf6ing5kXdMoIO8SkeDo717JRIWAF2Vx2p4SzaxgW8PPqV052RWfbG?=
 =?us-ascii?Q?oYH0AooaCggqa8UhvNNs2Ho2nVGy4M5CJWl6Oif4S/vd1gmawxqrgtzkTsv+?=
 =?us-ascii?Q?ny2S/1HKRr9InVT4s72IVJc3cJFIJ5eJBaRSQdBSU7tEjry5oaYhamxwjAAW?=
 =?us-ascii?Q?lq2UdnpsGEAUetR0NwpoSQBEELZJvGjF3xKfjcNxcEXdt3ljK61qXLtkGpB9?=
 =?us-ascii?Q?wqO0IHEpuDykG6kDkarwMgrUr33TGwG3i+n9QovOnRpARjSBBG7XeCELYgKv?=
 =?us-ascii?Q?u1QZK4lBelqCYwJDx7viUrZfS8DIU5T3kV7FNiuEE2iaku2rfdFCjuD0Y41r?=
 =?us-ascii?Q?seBShlZnMr3jSaCjHqYKo+EGD1zdqOc2K+x5clKUJuJGlcyMQ2kIaIf2s+UU?=
 =?us-ascii?Q?lPTv4sY5emjvh1DAAw2vzYsSLs0A?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?yx0HIaN//Ed/jjykhbNNQ4F6XICzcoFY1sXngq0CcVrUl83tJlWOAJBqF2xF?=
 =?us-ascii?Q?Ra796PTAVsPF7Ut0PlRUFo2Ddbw+Y6hVsAead2DHmpvc9y216Vmx0rbXkgpo?=
 =?us-ascii?Q?GdyBZvDH4ye6JdSXq7Nu5LbQzLAszC5OyUiQB7Wz7ccdjy0AXp2r789WrkkK?=
 =?us-ascii?Q?fGcUWt6KN0oRDkuFILSZxzfc+WvgGp/ynkdOPgFinaU297P73z3RcBvp78db?=
 =?us-ascii?Q?jx1b9kdcFZi2bb3eDHjfKB9LBdouXr3Cdf495tqJE8G76FpYEQ+72BkpRTQP?=
 =?us-ascii?Q?AaNOF9yX7cIfjQZfCe2pk/nlMlxBm/+GVyhE/mj02svrhgZB5PgvIjPpvJt6?=
 =?us-ascii?Q?YP2Uw57MZU6i72+h1LuWIh1vTO2mudlWUn9ZUhPIpKGqIAWuSmrsUH4AvZ4/?=
 =?us-ascii?Q?JJ6zlHp2A+CzBuC8O8ZibzFMLSr3433Vw1twpF1+2gOb8NfYi7juYQ4UJgoN?=
 =?us-ascii?Q?PMO6vQ2IK9mQK27GisQLV8xI+RUzg6KNk5QL9B0YMKEdY6cORvcyYUYKG2P0?=
 =?us-ascii?Q?ALG8KE9RdKq8nNuA18fIknOrcTcGwvuE/2ZgQJOtcTGa77NmCILOeukFV1Oc?=
 =?us-ascii?Q?4yo/KOhCSCgGsdikWGhlhWpUYGIl34ZfUjdAfHpBq7Z7TS/MLyfvpGuLVqzs?=
 =?us-ascii?Q?NlGXNDKpcOf4Fdvo7EzaqmMufNplh+YQCPrW2Bh2NRo2qBMjnKMuLGF8eUzm?=
 =?us-ascii?Q?d9lj215/F74t+rYC66raJdY8aGaAecTpKNOKVHFtBpH8R8ZivjZKgilp3nDP?=
 =?us-ascii?Q?0GPLgRMRp7n530NfK+2BXkxfeOJYOovTybWwfgGdeUxN59gPjG8OXRX5mBGP?=
 =?us-ascii?Q?ypxTAyApYyxGA9BHmwCjXy6zBTzl1Atcj37ozl4s8FoZPTDheCJzNxmi/eVO?=
 =?us-ascii?Q?93dEBCjMaBCVPNi96/ynjTUytyFsuAZCQb1Xkb7/JcYR0od9gIGStAOdJGv1?=
 =?us-ascii?Q?MgjuYaFoDiw1RamwGhs4EvfCnklk43JQ2+4nrKXd2g0rg12uFlKkxJH8sKUJ?=
 =?us-ascii?Q?GINV9lnO+r7kz9yPMc3bFo4wjq3BziJen43R6PmhNpUEsKnAthVp7ooJ+nfy?=
 =?us-ascii?Q?fOhU7JyNw+YaKmqwToAqdRqyRiks1QCskc/FFs4QAhJZra6/AdBLF/Yatnoa?=
 =?us-ascii?Q?C/hYUWMCASP0N/XsP23wZBTYvcgGSb8YDEfL81p78YJzslaAFpZwfleB1NBq?=
 =?us-ascii?Q?H4iFsvQVUAggVmDMKkAnec/MagZ/rbESRw82EeFyb8y4wrM7kDUxaDRdEXZP?=
 =?us-ascii?Q?pqJULKsOkV+NbKPwqHswaZYQQicpNt6UmUznY7QAp0Uc44/7THYHXlICzct2?=
 =?us-ascii?Q?of7bMmvOQiOSIXNe0QsV+Z5PHdELAtNyqC04jCtNUg5fPtGPj+S2hMQmMron?=
 =?us-ascii?Q?xHfvDD8Nt3Lh4w9c0hg6zkR7hlkrXDJFlByHb26h/PCghcfdycEJS6W8Jn7b?=
 =?us-ascii?Q?0L7gaFexHaB4KnSPEes9R5VQt3WKnRHjP1xXJwuqtlPMUtj6bVVHci90chEU?=
 =?us-ascii?Q?D+MtrCd2wa+t34uuo0LH6H05DI2zJ3cqxxBkG2DeHYv3HbPuXrTe99mQPyCj?=
 =?us-ascii?Q?zFaJDAU0cIjvEdk0eGrMFIojD+rbUV2zXbtQgzv97YTwtQO4vjRhr+RWjr4u?=
 =?us-ascii?Q?cA=3D=3D?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: tn5tXsI4LCsiisnsK7c4N06qafYiT3WeUv8XBED6pVxmeapehGtIxey2H/rtxukT9voxR7QfmaXqMgBbwbwH3ia1zHndC7qQ4+BJwSklhXt4EsAL2qbSAG0c9iihQmLeZ2JNkQZhcF80TGiBbseDKmIywRaPjXa9Okddj38so/RQjRBhGPYevLHt1PwPTuTI9cSYeCEgqUL4AF7oYY1Q989OysX8DgqlzEiGhtIsl9Fppmeer3SfKp6na94VdN0Qfz6HhYoH0tTAk2MEoyYDb7ycX+YFK2XS6gW3KiBEeWTCyVGP4f7tbMtKQJX/P3wCV2wHoACNbieSt8w2hK+J+ZtmQc2WWxPOYPER1q5Fq76fW/b0l7xjeKnH9OiELbZro4Nee5u/aUm8HKMoncPTnStCySxBb0fWfpzqLmCuJxMX/nF1rUBO16BMU1keFx2PTlvyWT/2zNxo6+bgOjlomdNY2Ptfc0SznbvtmHQYER3s5/splgyEF6Xj5AvyETFVRCMSZapiKtVIgdETIqtMr0OvgfA5n8AYnz3ZNH7UMsKMbOjCiV0Jn/zLbyvEv+Z5bU62zDrPdEpzuFQonR98hfJVB0DNy31Zhk9N898XZZw=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 57cc29f4-199e-4389-ed9a-08dd504681dc
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Feb 2025 18:03:11.3922 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: aDIH9jmYm/ZwHJKmG0WlrZ99WtjlPY7gakNk/3zS+AMB7+cP1/XtVw6gFoo6jFK2EvJ+tMIDjRKUGRpXc7Yc3Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR10MB6452
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-18_08,2025-02-18_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 mlxlogscore=999
 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0 spamscore=0
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2501170000 definitions=main-2502180127
X-Proofpoint-ORIG-GUID: TQynLd0ImZu2eg4ktHcX7AbNYlcCZmBR
X-Proofpoint-GUID: TQynLd0ImZu2eg4ktHcX7AbNYlcCZmBR
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=0.001,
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

RnJvbTogQiBIb3JuIDxiQGhvcm4udWs+CgpJdCB3YXMgcG9zc2libGUgdG8gb3ZlcmZsb3cgdGhl
IHZhbHVlIG9mIG1vZC0+cmVmX2NvdW50LCBhIHNpZ25lZAppbnRlZ2VyLCBieSByZXBlYXRlZGx5
IGludm9raW5nIGluc21vZCBvbiBhbiBhbHJlYWR5IGxvYWRlZCBtb2R1bGUuClRoaXMgbGVkIHRv
IGEgdXNlLWFmdGVyLWZyZWUuIEFzIG9uY2UgcmVmX2NvdW50IHdhcyBvdmVyZmxvd2VkIGl0IGJl
Y2FtZQpwb3NzaWJsZSB0byB1bmxvYWQgdGhlIG1vZHVsZSB3aGlsZSB0aGVyZSB3YXMgc3RpbGwg
cmVmZXJlbmNlcyB0byBpdC4KClRoaXMgcmVzb2x2ZXMgdGhlIGlzc3VlIGJ5IHVzaW5nIGdydWJf
YWRkKCkgdG8gY2hlY2sgaWYgdGhlIHJlZl9jb3VudAp3aWxsIG92ZXJmbG93IGFuZCB0aGVuIHN0
b3BzIGZ1cnRoZXIgaW5jcmVtZW50cy4gRnVydGhlciBjaGFuZ2VzIHdlcmUKYWxzbyBtYWRlIHRv
IGdydWJfZGxfdW5yZWYoKSB0byBjaGVjayBmb3IgdGhlIHVuZGVyZmxvdyBjb25kaXRpb24gYW5k
CnRoZSByZWZlcmVuY2UgY291bnQgd2FzIGNoYW5nZWQgdG8gYW4gdW5zaWduZWQgNjQtYml0IGlu
dGVnZXIuCgpSZXBvcnRlZC1ieTogQiBIb3JuIDxiQGhvcm4udWs+ClNpZ25lZC1vZmYtYnk6IEIg
SG9ybiA8YkBob3JuLnVrPgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJA
b3JhY2xlLmNvbT4KLS0tCiBncnViLWNvcmUvY29tbWFuZHMvbWluaWNtZC5jIHwgIDIgKy0KIGdy
dWItY29yZS9rZXJuL2RsLmMgICAgICAgICAgfCAxNyArKysrKysrKysrKystLS0tLQogaW5jbHVk
ZS9ncnViL2RsLmggICAgICAgICAgICB8ICA4ICsrKystLS0tCiB1dGlsL21pc2MuYyAgICAgICAg
ICAgICAgICAgIHwgIDQgKystLQogNCBmaWxlcyBjaGFuZ2VkLCAxOSBpbnNlcnRpb25zKCspLCAx
MiBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvY29tbWFuZHMvbWluaWNtZC5j
IGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL21pbmljbWQuYwppbmRleCBmYTQ5ODkzMWUuLjI4NjI5MDg2
NiAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL21pbmljbWQuYworKysgYi9ncnViLWNv
cmUvY29tbWFuZHMvbWluaWNtZC5jCkBAIC0xNjcsNyArMTY3LDcgQEAgZ3J1Yl9taW5pX2NtZF9s
c21vZCAoc3RydWN0IGdydWJfY29tbWFuZCAqY21kIF9fYXR0cmlidXRlX18gKCh1bnVzZWQpKSwK
ICAgewogICAgIGdydWJfZGxfZGVwX3QgZGVwOwogCi0gICAgZ3J1Yl9wcmludGYgKCIlc1x0JWRc
dFx0IiwgbW9kLT5uYW1lLCBtb2QtPnJlZl9jb3VudCk7CisgICAgZ3J1Yl9wcmludGYgKCIlc1x0
JSIgUFJJdUdSVUJfVUlOVDY0X1QgIlx0XHQiLCBtb2QtPm5hbWUsIG1vZC0+cmVmX2NvdW50KTsK
ICAgICBmb3IgKGRlcCA9IG1vZC0+ZGVwOyBkZXA7IGRlcCA9IGRlcC0+bmV4dCkKICAgICAgIHsK
IAlpZiAoZGVwICE9IG1vZC0+ZGVwKQpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2tlcm4vZGwuYyBi
L2dydWItY29yZS9rZXJuL2RsLmMKaW5kZXggOGFkMDE1YjA3Li45OWJjMTIzODUgMTAwNjQ0Ci0t
LSBhL2dydWItY29yZS9rZXJuL2RsLmMKKysrIGIvZ3J1Yi1jb3JlL2tlcm4vZGwuYwpAQCAtMzIs
NiArMzIsNyBAQAogI2luY2x1ZGUgPGdydWIvZW52Lmg+CiAjaW5jbHVkZSA8Z3J1Yi9jYWNoZS5o
PgogI2luY2x1ZGUgPGdydWIvaTE4bi5oPgorI2luY2x1ZGUgPGdydWIvc2FmZW1hdGguaD4KIAog
I2lmZGVmIEdSVUJfTUFDSElORV9FRkkKICNpbmNsdWRlIDxncnViL2VmaS9tZW1vcnkuaD4KQEAg
LTU1Niw3ICs1NTcsNyBAQCBncnViX2RsX3Jlc29sdmVfZGVwZW5kZW5jaWVzIChncnViX2RsX3Qg
bW9kLCBFbGZfRWhkciAqZSkKICAgcmV0dXJuIEdSVUJfRVJSX05PTkU7CiB9CiAKLWludAorZ3J1
Yl91aW50NjRfdAogZ3J1Yl9kbF9yZWYgKGdydWJfZGxfdCBtb2QpCiB7CiAgIGdydWJfZGxfZGVw
X3QgZGVwOwpAQCAtNTY3LDEwICs1NjgsMTMgQEAgZ3J1Yl9kbF9yZWYgKGdydWJfZGxfdCBtb2Qp
CiAgIGZvciAoZGVwID0gbW9kLT5kZXA7IGRlcDsgZGVwID0gZGVwLT5uZXh0KQogICAgIGdydWJf
ZGxfcmVmIChkZXAtPm1vZCk7CiAKLSAgcmV0dXJuICsrbW9kLT5yZWZfY291bnQ7CisgIGlmIChn
cnViX2FkZCAobW9kLT5yZWZfY291bnQsIDEsICZtb2QtPnJlZl9jb3VudCkpCisgICAgZ3J1Yl9m
YXRhbCAoIk1vZHVsZSByZWZlcmVuY2UgY291bnQgb3ZlcmZsb3ciKTsKKworICByZXR1cm4gbW9k
LT5yZWZfY291bnQ7CiB9CiAKLWludAorZ3J1Yl91aW50NjRfdAogZ3J1Yl9kbF91bnJlZiAoZ3J1
Yl9kbF90IG1vZCkKIHsKICAgZ3J1Yl9kbF9kZXBfdCBkZXA7CkBAIC01ODEsMTAgKzU4NSwxMyBA
QCBncnViX2RsX3VucmVmIChncnViX2RsX3QgbW9kKQogICBmb3IgKGRlcCA9IG1vZC0+ZGVwOyBk
ZXA7IGRlcCA9IGRlcC0+bmV4dCkKICAgICBncnViX2RsX3VucmVmIChkZXAtPm1vZCk7CiAKLSAg
cmV0dXJuIC0tbW9kLT5yZWZfY291bnQ7CisgIGlmIChncnViX3N1YiAobW9kLT5yZWZfY291bnQs
IDEsICZtb2QtPnJlZl9jb3VudCkpCisgICAgZ3J1Yl9mYXRhbCAoIk1vZHVsZSByZWZlcmVuY2Ug
Y291bnQgdW5kZXJmbG93Iik7CisKKyAgcmV0dXJuIG1vZC0+cmVmX2NvdW50OwogfQogCi1pbnQK
K2dydWJfdWludDY0X3QKIGdydWJfZGxfcmVmX2NvdW50IChncnViX2RsX3QgbW9kKQogewogICBp
ZiAobW9kID09IE5VTEwpCmRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvZGwuaCBiL2luY2x1ZGUv
Z3J1Yi9kbC5oCmluZGV4IDc1MGZjOGQzZC4uODQ1MDljNWMxIDEwMDY0NAotLS0gYS9pbmNsdWRl
L2dydWIvZGwuaAorKysgYi9pbmNsdWRlL2dydWIvZGwuaApAQCAtMTc0LDcgKzE3NCw3IEBAIHR5
cGVkZWYgc3RydWN0IGdydWJfZGxfZGVwICpncnViX2RsX2RlcF90Owogc3RydWN0IGdydWJfZGwK
IHsKICAgY2hhciAqbmFtZTsKLSAgaW50IHJlZl9jb3VudDsKKyAgZ3J1Yl91aW50NjRfdCByZWZf
Y291bnQ7CiAgIGludCBwZXJzaXN0ZW50OwogICBncnViX2RsX2RlcF90IGRlcDsKICAgZ3J1Yl9k
bF9zZWdtZW50X3Qgc2VnbWVudDsKQEAgLTIwMyw5ICsyMDMsOSBAQCBncnViX2RsX3QgRVhQT1JU
X0ZVTkMoZ3J1Yl9kbF9sb2FkKSAoY29uc3QgY2hhciAqbmFtZSk7CiBncnViX2RsX3QgZ3J1Yl9k
bF9sb2FkX2NvcmUgKHZvaWQgKmFkZHIsIGdydWJfc2l6ZV90IHNpemUpOwogZ3J1Yl9kbF90IEVY
UE9SVF9GVU5DKGdydWJfZGxfbG9hZF9jb3JlX25vaW5pdCkgKHZvaWQgKmFkZHIsIGdydWJfc2l6
ZV90IHNpemUpOwogaW50IEVYUE9SVF9GVU5DKGdydWJfZGxfdW5sb2FkKSAoZ3J1Yl9kbF90IG1v
ZCk7Ci1leHRlcm4gaW50IEVYUE9SVF9GVU5DKGdydWJfZGxfcmVmKSAoZ3J1Yl9kbF90IG1vZCk7
Ci1leHRlcm4gaW50IEVYUE9SVF9GVU5DKGdydWJfZGxfdW5yZWYpIChncnViX2RsX3QgbW9kKTsK
LWV4dGVybiBpbnQgRVhQT1JUX0ZVTkMoZ3J1Yl9kbF9yZWZfY291bnQpIChncnViX2RsX3QgbW9k
KTsKK2V4dGVybiBncnViX3VpbnQ2NF90IEVYUE9SVF9GVU5DKGdydWJfZGxfcmVmKSAoZ3J1Yl9k
bF90IG1vZCk7CitleHRlcm4gZ3J1Yl91aW50NjRfdCBFWFBPUlRfRlVOQyhncnViX2RsX3VucmVm
KSAoZ3J1Yl9kbF90IG1vZCk7CitleHRlcm4gZ3J1Yl91aW50NjRfdCBFWFBPUlRfRlVOQyhncnVi
X2RsX3JlZl9jb3VudCkgKGdydWJfZGxfdCBtb2QpOwogCiBleHRlcm4gZ3J1Yl9kbF90IEVYUE9S
VF9WQVIoZ3J1Yl9kbF9oZWFkKTsKIApkaWZmIC0tZ2l0IGEvdXRpbC9taXNjLmMgYi91dGlsL21p
c2MuYwppbmRleCBkNTQ1MjEyZDkuLjBmOTI4ZTViNCAxMDA2NDQKLS0tIGEvdXRpbC9taXNjLmMK
KysrIGIvdXRpbC9taXNjLmMKQEAgLTE5MCwxNCArMTkwLDE0IEBAIGdydWJfeHB1dHNfcmVhbCAo
Y29uc3QgY2hhciAqc3RyKQogCiB2b2lkICgqZ3J1Yl94cHV0cykgKGNvbnN0IGNoYXIgKnN0cikg
PSBncnViX3hwdXRzX3JlYWw7CiAKLWludAorZ3J1Yl91aW50NjRfdAogZ3J1Yl9kbF9yZWYgKGdy
dWJfZGxfdCBtb2QpCiB7CiAgICh2b2lkKSBtb2Q7CiAgIHJldHVybiAwOwogfQogCi1pbnQKK2dy
dWJfdWludDY0X3QKIGdydWJfZGxfdW5yZWYgKGdydWJfZGxfdCBtb2QpCiB7CiAgICh2b2lkKSBt
b2Q7Ci0tIAoyLjExLjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6
Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
