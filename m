Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 89568C36002
	for <grub-devel@archiver.kernel.org>; Wed,  9 Apr 2025 15:43:28 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u2Xa3-000090-V5; Wed, 09 Apr 2025 11:43:12 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1u2XZy-0008RP-QM
 for grub-devel@gnu.org; Wed, 09 Apr 2025 11:43:06 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1u2XZw-0006wV-6u
 for grub-devel@gnu.org; Wed, 09 Apr 2025 11:43:05 -0400
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 539Fg0fm018161;
 Wed, 9 Apr 2025 15:42:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=e+rTFj5cXHtNtwxQhw
 qnYF7EG/16AJ59WHDxjnb7cyk=; b=lep3ZGKdxbeytU693iwy7Pj2PDP/c5meuh
 bnfvEVVt9aKwTDEV/yPrSLfY6viYRUry5kcrbXcn6lMsSY54hrSeYmJMr804KrC6
 VvK6hMji+4Pko4W/17wxb1ZxE6WaBz5jlrrJmVvtPYpjY35wKN3Fck+5e9fxgzD3
 9GM6zOEFzOLeOuWVoKa85n9ZycEF5bgCFUXhmI8p+zMZAWHLRZtKCFbcUYeCtK1W
 em8enPG3K6apevgsaJd6PEFApoOfwpzLmmJd/EOWNxgQ+Dr1B8N2TlT544pXKsmA
 Y1pX/Dz585X3FSPiI+lPlBfAvS+F9GzEl6nx22Kmos6vgMOcqgsA==
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 45tv4syhkj-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 09 Apr 2025 15:42:58 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 539EPBmV023896; Wed, 9 Apr 2025 15:42:57 GMT
Received: from ch1pr05cu001.outbound.protection.outlook.com
 (mail-northcentralusazlp17010007.outbound.protection.outlook.com
 [40.93.20.7])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 45ttyh9mwf-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 09 Apr 2025 15:42:57 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xZ+3FltK26ETyuderNv+FuzDhS0knUppblOQaySWfn8fklj774PkMEtLx4aXMdJ9MMfCoW+hDvL3LZpkVhJ4U9GO252INOrKaOmCYC4GmWPNS1ma87b+yvLnCuJfT4ig6OTGd/MBmzpy6a3FERnKZCwQIzoDh3L5coLw+WnQQAUtl3t13+b3fndync7yFzzgs+QuGrI6NjPwni6ki8QWwZK9nYuw5D89jq7zRgS+JdGf5sJ3ogg3Hq6GkD0YywCO8Gbm8F1RURfyp3nXFPRk0Al1566+6rIwTnAsv2iClPQckBe26gbWH8GyEYRtjF0MQCZI/1rsb7N6q/DEOEKoHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=e+rTFj5cXHtNtwxQhwqnYF7EG/16AJ59WHDxjnb7cyk=;
 b=JzsmCmGhPc01qeFDju1VZOsX1D3bNIsVRq/Y9IGHJt7Bi4t3soE9R+MGFz8f+c52B732+gG+R16b+QyMb6DXiaBC46ZS5vKehl2B39ewMtDRqZxGeu3HnjZ3ajKNZX8rilTIUZVEvxon7PQa2xmHbEi/jQYwLGEQCRvuSD6FRI+3zbRSgfjJzkLOup9fQA3l/Em7n7QL3VDlxJOOXKfFpwoJ/DQsWNnvd4NOT2y7VeGvV9C/HJuGUbZcV9FhAdOm6bwTqWzg1RaZeUW2pAuY48vbWhw+RKhd2ZxdVUyYsVB6dGo5tYdwpbOwHEuSBJR80gVYgVtjEN7p/K9HajCPPA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=e+rTFj5cXHtNtwxQhwqnYF7EG/16AJ59WHDxjnb7cyk=;
 b=SpPtzFJVtB785poUECaGnOTwywFgbRgCKJgvtGZFgbW4VDm25YPV1jO6en2Xu9uUpxRCb0FSZrl5CSPiE6DogTlSGtnPIrQUna1piGXAtcO+4FaQ2WxwXDy+U0bbcWyFfTRKpL7kAZ9O1NVtYBIPvfhC6B8KtHPEyADb3apCqtU=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by CO1PR10MB4516.namprd10.prod.outlook.com (2603:10b6:303:6e::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8632.21; Wed, 9 Apr
 2025 15:42:55 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%4]) with mapi id 15.20.8632.021; Wed, 9 Apr 2025
 15:42:55 +0000
Date: Wed, 9 Apr 2025 17:42:48 +0200
To: Gary Lin <glin@suse.com>
Subject: Re: [PATCH v5 05/13] tpm2_key_protector: Unseal key from a buffer
Message-ID: <Z/aVeG6faw0n65a6@tomti.i.net-space.pl>
References: <20250407082927.13697-1-glin@suse.com>
 <20250407082927.13697-6-glin@suse.com>
Content-Disposition: inline
In-Reply-To: <20250407082927.13697-6-glin@suse.com>
X-ClientProxiedBy: WA1P291CA0018.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:19::25) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|CO1PR10MB4516:EE_
X-MS-Office365-Filtering-Correlation-Id: a58b7ce6-bc60-4e70-5ff9-08dd777d31eb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|376014|7053199007;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?EuWgHrFVZg+b0YJ81vpgfL8JrLeCAGW1I/9zAWQOx5E9cRTNq/CyBsaq8lvJ?=
 =?us-ascii?Q?JSL07lEYpyrdlFq1H1bB2+e25kDeuc6yqg43bUe6jrfp58QKUaSANUSk0uft?=
 =?us-ascii?Q?LNs+inN+8vBIKesa207YdnOchTBfP1rwWEM5ftwjcaOLgEzG8CicCVa8Pn0e?=
 =?us-ascii?Q?SyzGc+Imo3W3NU/nxUAklw344WOzicorHSl00+8fPeHZo5wDMW5YArreou4v?=
 =?us-ascii?Q?ZkvHZ+0CDOL5OCYZS9Yn4VrJYaWGbsdnfajV5m3ZDwq5yBc2A24YY/qPF0DN?=
 =?us-ascii?Q?zYgZVtMf5TdczRILPbQTJulmLUpET8BP5pjbS8A6q3EOGflD5a7oCioHUmGx?=
 =?us-ascii?Q?g09FpDmUDEduf1MT6/d3B/k9n+soxLV1eB3KpRejq0keFV6rGx5JYdc1r2CP?=
 =?us-ascii?Q?tXwZ+7sDEx/PWxy1NMBZzsnstWg76PyE3PN+1jOUE+M3IoD5zDGqzRVRvPVu?=
 =?us-ascii?Q?V0RxSBx5biLuX+UAB0n6I8iTIGaAM7/QR+bpawZPIMLOlGiYVgmK01Rp8rwE?=
 =?us-ascii?Q?1cVnzjUIBdBefkJJcZowt56qEKgrxUUkRCD+khQN4b/GyEJ+Vr7/ntdNWne9?=
 =?us-ascii?Q?9ZjX94FzSNIWMEs7UK5DFdjvgbpLI3JhxQIHYPFJMsw2E9q3Gl9z0N/bfheK?=
 =?us-ascii?Q?xgUR8agOaDLtyx1Tr83P91qhwqqpYVS8Io8RjuJYJSMerXGC+F58L5zwO1X7?=
 =?us-ascii?Q?aMLhAHhsLsCHQsKvnjR9fFgoSA/tAFw3zDWoFIUfKp/XC4oPUKIDAA1tzWC0?=
 =?us-ascii?Q?d0WzUoUU9Sln55ZFrCozm68af2SaBj9Y4OcPeYx2iWIGbjyfOpsmheM5qKTy?=
 =?us-ascii?Q?5NVoP+C1EgUPEqf5ogU6+OtIELpaaVabBwddw5cDZoMBo4/mFuGeA0UpFClI?=
 =?us-ascii?Q?CuLi+XV2+gb7BcLtqe7TYyu8IszTyJuv1s7LxZCPrBJoeUEHovy6S28iQUzz?=
 =?us-ascii?Q?GN8XfRWhLUxgO2X4AEjboeSaCsX1hwWDQJRzYgVGovY7b4ux5XR/yMrBzZ9L?=
 =?us-ascii?Q?M9qPSKmafIWcSEeWaDqKCME0VdHHKd7RdP9BcbU3m8heMrUkd8avZg5rxy/j?=
 =?us-ascii?Q?Yx5WcNsgXQifRw8BlrFrAg4xK1Q4jIrqmboi80QeDvWBK6DTctZOVEGDBJLX?=
 =?us-ascii?Q?/bYhvrj0gnQZfKxR6cQ7zmIy39uxEI6+t0FXWb6fsSP6BwO2jndgGl2sD2p4?=
 =?us-ascii?Q?yuEimmx6p7hw92/Wc111s8m6Or8M0wRLKBJNqQZxYnDlwaIM3BBptznyWkqP?=
 =?us-ascii?Q?VHefpdeOZXQr728UMpM+gwgEFgixbY+W2r1r1nvLzeebRaFvEw8WaegDNsGc?=
 =?us-ascii?Q?RXDTzoWCxj0NFt0qhJ3cj7Ym2ZEIeuvghAdR0pOvLz49GCLYaLubCBuxih9X?=
 =?us-ascii?Q?hEaiYTTHbNdol+Yg9SbMjlihAxvb?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(7053199007); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?85agf2z5zztr/7C1Dy5vu2tOVSHdppBGOIOm2u/i8Xtfhi1yZq4knsjI4qrh?=
 =?us-ascii?Q?pGyWKRazN3yGopRJPE7STaYreIx66diYPbJ6zTgLQ5sQLCSZqg8IO3QvEK2+?=
 =?us-ascii?Q?pmqwPFW6um+pxvK7FMo3Dlu6PLHwkiIMkh62Yo5VIzGiEyIblFDSjpm3CCR6?=
 =?us-ascii?Q?rxPCHKI2bVuR7osPyNvZuYhz5qTLJ7ZFxeReD//s1DhIQ/s1mhVJ2at6jMsI?=
 =?us-ascii?Q?ytKPpZ7RNJFGmlDc9jWvTt5wO25ER31BvMhJzi9jWZD3dYGVZ7F+PkN+ONtb?=
 =?us-ascii?Q?kjaquiy4HC5pgiZALjrPwZaH1I3nMfmLRbNKmmrB1hF2O2OpcsTNGL0C0484?=
 =?us-ascii?Q?CeR4TAq0z/5hAdsA3Ztw67WovCrJCd7TJbjblyIuh1dn+DtOrqCjUk0SgjZP?=
 =?us-ascii?Q?HT2XYicNwXcib7TVruDmF2gkutpL4SHQUfvhSEEKB3C82WEVS1cp0BQZEKzt?=
 =?us-ascii?Q?F9OeO86/NkbukPyRlG+8RMJe9wnlnbTGrKKDVzQznceu2VRAds7Kcd0XuBoI?=
 =?us-ascii?Q?2v2vibrrFSuXmb1z2uTOvr+bBmAmKelu9QWl7eExpcLnSxDtRK34hfx9LnBq?=
 =?us-ascii?Q?Mgw8uFljGsb1Z2mFOZIaYMhoU8ZsXORfQHzkyUmQxwgGM4c2Hq1zAQg1Xa6X?=
 =?us-ascii?Q?DHdiF7uqqBzCEhL48tZS5BnOmNVCX4pnRJ76TWDvR8LHpii6UwFRumUVPjl5?=
 =?us-ascii?Q?G1mmj9n4ugyuh+JnvN+TyvlYe8eQ0Rghk3XpQgVf95lk0aQ+Tgnm5UUZXPBY?=
 =?us-ascii?Q?mjskW8YQEgNYFYs+YmO5o/hAO46uLKgocaeRlsQQ//ZuEbGTYBtjSWhpbIaj?=
 =?us-ascii?Q?s8rct3XVwssOHKA8ep3JtbY2ugNSCrmKemupbSMQJXWJyX1heujt4wMT4PHu?=
 =?us-ascii?Q?PTVBSNr/W1e0jiSKHBWxZ0Uz7S49vur+PZpTwAlHvxhsi8NsMYC0aUAqMcqf?=
 =?us-ascii?Q?rjP921J9bO7TskiV+9/c28zV5sN3voj/G7ICGQ/8oJ8eyBwNAnAZCF0FQg/c?=
 =?us-ascii?Q?QF6c50h0wqGCRScAxHVTrNsjPE6w0NgT0RNb3FeHqavA0fRsjaGf4FmbFHdf?=
 =?us-ascii?Q?d6IAFDzKthsBElZdOD8yluUjqA+uaPdBkYD+TRfpfk9/e+M3n6Z4hTB+SOhM?=
 =?us-ascii?Q?omg/JC2avtn9DAnJbRvTGTDwg7TJzE2yVLo89I0mGMwhz4wRLwSCfeCFxrYY?=
 =?us-ascii?Q?6gXHLGvbUg9D58ozKona3ypoY4M4ux5NXML+dteuTVyruG6X/MhloQkHTFnb?=
 =?us-ascii?Q?BC8RjJlcA6sUl491tZwZT/B9K2urh/o8VGTZ+P60dS3MFTtKLhgrLp1FztwG?=
 =?us-ascii?Q?gac5RMRm7l4Dp5LKGJso6oFHYJ8T6XwlLB520qn7Z46WzQMr0V1qwazQ8CRz?=
 =?us-ascii?Q?/baZxKww/HyLnvPyfgpvHJMu2uRWMMMw2tW9xmX5Yz8fqyfJYbCuos4GWMrN?=
 =?us-ascii?Q?Tb07dYv9cX9bBQlQODWZD0gOFs8weFmeKUlxNIsmSR8uJaPRjsiDG31WGr0l?=
 =?us-ascii?Q?R1YaP85nQdxNpHBJ8B1/iKI8eTM8CZbSytlwIXGATg1TMOx4poAi9HQ8i/Kb?=
 =?us-ascii?Q?u8XV7eqoWMAZ3U81bs2Am8U3nu/3sw44NoMRBo7T?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: fHPEoS7Ed/9RVIsxXM5W+CrHgs+sHJHBMap8M6IwpIDDGg4k2LcaMP5p5tVgs9TOquTxPQvBYf2jhW7VjoP1+hID5sWc/acPZFvDhDmzX/em2+3JcurDJF3J6pcVVOd3Cvq0nEiF0U5o/vFqELvG8DobCnq6Y1rPC07lJP4QDvCgjNvuX7BCtDumVwsUJwHtuYb2ErfEsDMTR2XR/ybt/FNQ2vpCahM8Nu27pIvgcePlLwdgO9Y3RGAj61J8/KE6xvZHh2EHGIgM/8cilN7BqLoc5vsg1SfIELMbwdATsWrPiNp6hzgSa2YZljGFuJ14vdNN4zOjvlFwzaDqk0j0/xH1+ZGshcO2LapYWdhgwXkK1iNzcHmIX/EQBwFVgYbMFmIfatG62oLqbuOIFfDqzZRIYUQNZotC8bNE+Bxr/t4ehJM78DNG2LcQSRV3D5wOU8Eql4OSDMYsoK8tEb9lNHXVJzJMF3PSZRbsqe5wyi7muf0bYSrJLwh7R+s0ZXh/hdpTsA22xOTVcekcdvD9w8yIQpS8dz+p25R45eQe2xMlVQP283klgwIVyuWG2n17qe7iMtdCCJ6eizakGvvqZ1Tq548PXRYVK0gvMmDiZ6o=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a58b7ce6-bc60-4e70-5ff9-08dd777d31eb
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Apr 2025 15:42:55.0480 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: o71N/LEjmX4E9ntbnUnPjIe04OtWJtkMdGlMkNYkui1WI1Fr0C8zf+GGAAL1AC6YvbFdNRZsHAj3SpZ7C81hcA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR10MB4516
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1095,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-04-09_05,2025-04-08_04,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 bulkscore=0 mlxscore=0
 mlxlogscore=999 suspectscore=0 adultscore=0 spamscore=0 phishscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2502280000
 definitions=main-2504090099
X-Proofpoint-ORIG-GUID: ZwOhCATs69rElPlpuIroPncJezsHMdEg
X-Proofpoint-GUID: ZwOhCATs69rElPlpuIroPncJezsHMdEg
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 The development of GNU GRUB <grub-devel@gnu.org>, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 jejb@linux.ibm.com, Glenn Washburn <development@efficientek.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gTW9uLCBBcHIgMDcsIDIwMjUgYXQgMDQ6Mjk6MTlQTSArMDgwMCwgR2FyeSBMaW4gd3JvdGU6
Cj4gRXh0cmFjdCB0aGUgbG9naWMgdG8gaGFuZGxlIHRoZSBmaWxlIGJ1ZmZlciBmcm9tIHRoZSBT
UksgcmVjb3Zlcgo+IGZ1bmN0aW9uIHRvIHByZXBhcmUgdG8gbG9hZCB0aGUgc2VhbGVkIGtleSBm
cm9tIHRoZSBOViBpbmRleCBoYW5kbGUsCj4gc28gdGhlIE5WIGluZGV4IG1vZGUgY2FuIHNoYXJl
IHRoZSBzYW1lIGNvZGUgcGF0aCBpbiB0aGUgbGF0ZXIgcGF0Y2guCj4gVGhlIFNSSyByZWNvdmVy
IGZ1bmN0aW9uIG5vdyBvbmx5IHJlYWRzIHRoZSBmaWxlIGFuZCBzZW5kcyB0aGUgZmlsZQo+IGJ1
ZmZlciB0byB0aGUgbmV3IGZ1bmN0aW9uLgo+Cj4gQmVzaWRlcyB0aGlzLCB0byBhdm9pZCBpbnRy
b2R1Y2luZyBtb3JlIG9wdGlvbnMgZm9yIHRoZSBOViBpbmRleCBtb2RlLAo+IHRoZSBmaWxlIGZv
cm1hdCBpcyBkZXRlY3RlZCBhdXRvbWF0aWNhbGx5IGJlZm9yZSB1bm1hcnNoYWxsaW5nIHRoZSBk
YXRhLAo+IHNvIHRoZXJlIGlzIG5vIG5lZWQgdG8gdXNlIHRoZSBjb21tYW5kIG9wdGlvbiB0byBz
cGVjaWZ5IHRoZSBmaWxlIGZvcm1hdAo+IGFueW1vcmUuIEluIG90aGVyIHdvcmRzLCAnLVQnIGFu
ZCAnLWsnIGFyZSB0aGUgc2FtZSBub3cuCj4KPiBBbHNvIHVwZGF0ZSBncnViLnRleHQgdG8gYWRk
cmVzcyB0aGUgY2hhbmdlLgo+Cj4gU2lnbmVkLW9mZi1ieTogR2FyeSBMaW4gPGdsaW5Ac3VzZS5j
b20+Cj4gUmV2aWV3ZWQtYnk6IFN0ZWZhbiBCZXJnZXIgPHN0ZWZhbmJAbGludXguaWJtLmNvbT4K
ClJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgoKRGFu
aWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnVi
LWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUu
b3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
