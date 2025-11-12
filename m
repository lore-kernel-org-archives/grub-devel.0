Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D8B15CD37BB
	for <grub-devel@archiver.kernel.org>; Wed, 12 Nov 2025 20:28:52 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vJHRx-000862-Is; Wed, 12 Nov 2025 15:28:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1vJGtk-0005MH-9T
 for grub-devel@gnu.org; Wed, 12 Nov 2025 14:52:56 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1vJGth-0006T3-8B
 for grub-devel@gnu.org; Wed, 12 Nov 2025 14:52:54 -0500
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5ACJpFXn014776;
 Wed, 12 Nov 2025 19:52:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2025-04-25; bh=H4N2fhJMjp6MExTsqS
 MbS6o8YrgyH+mMkVu4m2nSnF4=; b=SLwq4Gt/NFtk3k9yipU0lT3d9Mt6ekfNwN
 9Eu2cgG0sOzSEamfOr1M+lBRmrJnKpqg2NR5UZH6Xxh1uBUNxdh7Kfgwy5X2dc7T
 f4M2h56jDklt1Tnrtz12a4VAMIbKA1gVXmpQ2TDhncnzG4Xqpt5vb9A2Xry8m6JW
 oriHmXhiNCXUQmU+1Sc8eouNoPEEh4w8E64VTZocV5vppuiU3l8EXjT28K1k750f
 8GS+17MPVeOTpfa6jURangCGYuDZKCsFiHjUlA5irJfwqo5s7nlxr7BMhhM/C4RG
 ztOSVxRodYHdiMGHE7x73536xQDrjgc8/YUkgRuq2HjYPHnujmLA==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4acxpngak3-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 12 Nov 2025 19:52:50 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 5ACHuexS009957; Wed, 12 Nov 2025 19:52:49 GMT
Received: from ph0pr06cu001.outbound.protection.outlook.com
 (mail-westus3azon11011061.outbound.protection.outlook.com [40.107.208.61])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 4a9vabpn1c-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 12 Nov 2025 19:52:49 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WdXPeMuwyU12YibcCEGoN6xMRGZEQD35lLSacTmnVy1qlalQkzs3p6x+tC/SllIN/8FifN5q8aPuXic50GPSaCj3lHHLMJIRul88UWekqZHz9JheiPxuytDgw5/zuhDDhZTGN4ITmejDEloH+1sRFW2d6pNCQHpMC0NDX5D7OSMXcH8wvYsF7k5sIT2XmrFMyiWn88IxBQ6S1ygKsV0f38t3agUAyKlqULoxGtS1+fYAoiOujPZfO9nObwUEX2I+5sh20bivlj+R+L+0yrdK4JGqYbSfVgUoc/LNfLh7EobbQpnM4sa+WrQUPIgHStu6VX6ye+QlTjCE2Zenhi0o4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=H4N2fhJMjp6MExTsqSMbS6o8YrgyH+mMkVu4m2nSnF4=;
 b=b24QD+S0IVeB9Qt2nH+JBUhZyq+keSzOMti08WbmXFYQvurIY4sYc9IjiqzN836zWOj1pONpJv9YFYJwS6zodjKSwzZ0tzvp4GTZTi6uSpR0hAxxEwJ5CuOncoGS7iLYPfDMq7mE/rcsWIfOWUxXePFm2JbrceUtMqlztErwC8b1UowM3kU1ooOAp+PjxAES2ta+KB0OF2m35uNVrvQzjXf/EUKo6IMNjL5iOhMImlpGYWPZfJv6LWeEPX6P++w7A3uFjK6D733GUC6A+ojDTphMIjabHYots81y5EgkeD9UGWfiYyU91CFCcoH4F4YTSgQ28oGgSFAKcP/AUgLoPg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=H4N2fhJMjp6MExTsqSMbS6o8YrgyH+mMkVu4m2nSnF4=;
 b=p6QB6iLBbwvmXzborUP8Mp5VvjSG8WhG3R9dMM8I5Hl1xMFdIq8VM+Y2BPO+dwALQl7Q7WzzZ3/r7XBBXYJz/k+HUoLmQ4Mp7JIOet0S7WaDLMMCE082O3c+9YFOx+re8ry45hXxxzOdo07Z7Ad9+2+HDA/xtcnRv9rNBJJXqyQ=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by SJ0PR10MB6328.namprd10.prod.outlook.com (2603:10b6:a03:44e::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9298.16; Wed, 12 Nov
 2025 19:52:43 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b%5]) with mapi id 15.20.9320.013; Wed, 12 Nov 2025
 19:52:43 +0000
Date: Wed, 12 Nov 2025 20:52:39 +0100
To: Glenn Washburn <development@efficientek.com>
Subject: Re: [PATCH v5 1/3] tests: Split ZFS ZSTD Test Into New File
Message-ID: <aRTlhw3Nh0JxriSH@tomti.i.net-space.pl>
References: <20251107034141.578535-1-adhamilt@gmail.com>
 <20251107034141.578535-2-adhamilt@gmail.com>
 <20251108205548.0886f2a9@crass-HP-ZBook-15-G2>
Content-Disposition: inline
In-Reply-To: <20251108205548.0886f2a9@crass-HP-ZBook-15-G2>
X-ClientProxiedBy: WA2P291CA0039.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1f::25) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|SJ0PR10MB6328:EE_
X-MS-Office365-Filtering-Correlation-Id: 493ea1aa-5f3e-44f6-7689-08de22250b63
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|366016;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?uV9N5tDMT3CJ6Tm+G2x89TaUjlaFPXodEKQxh+gVum1PcewHv6RCumAa7mbl?=
 =?us-ascii?Q?V/PjlJrP5jG4OMDs/YVAMumO6C/PeoLDGy6X8NcpzozO+rWiYeztrj4bm55x?=
 =?us-ascii?Q?ThmJ5nJNBTPWKoEB5qoJNCHYymWBjvNQTl754Y8cdsRkx+rPazqnluHBJxdJ?=
 =?us-ascii?Q?wfp5jHz3+s5pQJeydU/4+qnNP6GLpf5hEB56G7l3Rzu+PKG5J1gpDrTHTgdA?=
 =?us-ascii?Q?m5x5u1/JhArZ934j8vvPwLtnDzbPa3izoCVzFEUl33crOCYu0ofK+W4g+9HW?=
 =?us-ascii?Q?VBk/pjawjivOaTJN7kiPehcBYWZ8OLkKhZgV8AnJom5Qxl7dHJR1svZBYpcX?=
 =?us-ascii?Q?wZ7TmV/7DTrnHv8o0KTeWRn6fiN/XgGr1l+VD09/c8TsctkCIXxSSp4BTXuT?=
 =?us-ascii?Q?g4DkR8Sskeil+ftU0QHkwCe6G0L51xDp1bC6tSvhPcfCrq6hEolE9uv7vezR?=
 =?us-ascii?Q?6KrqBMqHAB2eeuvE5Z2KHJJxRZavhPcpnD3C9ZtQDNV1364IYX7ju6CB/UxI?=
 =?us-ascii?Q?q3weN8Dy76xuqKgBpeeYpYBYLdNvIk9t8mCbkrY5GJYax6ZNmLBSnZbogQKz?=
 =?us-ascii?Q?v6TvlGM9QOzG0Xr1bGdbt3WOj6HKvlSvq4I8FqMtRIPFxSidJZUMQUVJg0n6?=
 =?us-ascii?Q?8mdKEXjamBkJGrTFtwGZMhNMSc9UNqtkep4VmLBWrZeS+XTLaZey+Jgt6nA1?=
 =?us-ascii?Q?SmZR6RXOMfeIexgl3kVw5t9Pf5zyWvXoXZDjkhvw31Ww/3XqjVvKDcxKwS5t?=
 =?us-ascii?Q?tkjGc8zrstBYA5wpJDwrM8FTW3CA0IpVAy1D2zRpS8Hx5Nx7q8jHI9Gd0K/c?=
 =?us-ascii?Q?2TFKqujdAcHXNvvcYEirAT+rj3r9kncs724hK3GZ6AqjNtzlApU+fFWqAMJ9?=
 =?us-ascii?Q?K2tLIlbLH3AeIQBwcoNrBZQEzyH1YlsXGttNAfK+daBIzMH1bi4QSdwhCRMb?=
 =?us-ascii?Q?MuVwz4sx7TB3kvArqOMLLN7Z5M10Q1zAizbgOCiOJgekelifcdukfi+PC/Rq?=
 =?us-ascii?Q?nYK/6k4VwhVU1KYt5YXGXHkOezycRXtQ7DhYzwnyywhyO68t+8kM9xjfOgNR?=
 =?us-ascii?Q?vMo8cw/uSjvn4GqGJ/EfzYS69qTZWOc6UnQ6C+j5TAEAcGlIozrCdmVOnpe4?=
 =?us-ascii?Q?mpGzknnzgKgO8WBFKhs6HCZqJKyVbCB5UTWnbOP2a+JJjKuxdZmb9yD4ctKK?=
 =?us-ascii?Q?Kz0QJuKzwo1GVfKwtACDDrCduTF1LTKEfPU44ulTJ0VCUVvomTByjVaTY9R+?=
 =?us-ascii?Q?+f4JXZaPzpMrLt5h0yys68GSePbYhnFUq5rThukbqFTDly4hzRoGom9Qtmls?=
 =?us-ascii?Q?nEkTuHFhNnarpCS/qprEuoBk2NkDuuQ0XS9WCScWHOyAf1jYgwi0Sroh1izX?=
 =?us-ascii?Q?fh7y53N+CyamZ4sVST4WuMgdlk2t5D+W9/t7Jc+Wcce2uOBfO5TlewkgFGFZ?=
 =?us-ascii?Q?mjZXWNLZVFI1knV/hJoyvEeMJBerd+1/?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?errz2Rx3cqJjCNXCaRFB5OBJLwyJGYwJCpBOcr5VUd+1iU2iCG//QipmIwHX?=
 =?us-ascii?Q?ivHOw+o7Iz4S4BR8T5JFT8qT8b/yzGJCOCIRl1F3NiGY4iAdvE9oLrtVX2aP?=
 =?us-ascii?Q?JmVHJWBWp3J3nRVaM0V8zE7hChDssBhUJ4m5tcDapu4nvOkH064FnFSzkm/m?=
 =?us-ascii?Q?evuQzIQRXRMklFR6bpNnsWIacsMVBw/5R5WAragrVUKcQqdH1vU4sr8OoHo0?=
 =?us-ascii?Q?PpKhCHEeuqQ8DR6FgI8x48MVFAOfIe0X5MHH43pbbjJwJXt+GsGQsG+6fK9O?=
 =?us-ascii?Q?P17AmZvFLw+JHOdHTZxlt25oXES/2G2nQ6gXgV2DkNKdsuyay66p7M+MgK7j?=
 =?us-ascii?Q?8Lb7f0GrClWElzA9jBwnSgNPITSHbywlTrpSsivlUbob01Ewrlt4ro+y77By?=
 =?us-ascii?Q?1+K/jzgXIE2l+pY7spbbCbw3EVEpuFllSpVG+PsPl++GQf6SqKq5Fa2rIKxd?=
 =?us-ascii?Q?qdwuhP52cFuZ4TX1rlrROQRYPbYcghLipElBnoMnYDoOgmwOU5yjvoZ1ML1N?=
 =?us-ascii?Q?OlhiWWgjniOrhvnLMje0cyTinD+NVhIeja4vZVybGyhpIZDlGRjX/2VIs7oq?=
 =?us-ascii?Q?294Omq2o6LSWbQrYmB0s0PHN7ZPD7rmOEzdeeXL34QzZtaV1O8HXL6UgVYP2?=
 =?us-ascii?Q?U6mjUl/no5Ni5SODz42Yv3G4nUQ1M/vDcFdrLRmeSMnq3Vtga702cAMgMhqb?=
 =?us-ascii?Q?SPotZAjUMnrI8uUnh0XmZytJpZuyrhNdNRMKVPjWyeneVU+BZ+iXr3msJL+k?=
 =?us-ascii?Q?mlbr68JpoRNL4YBS4JAs/Xfl2B5dRweYrUDkBbTmXlAEBCOc1/AKguD3EWbK?=
 =?us-ascii?Q?q/tMqL+aCBZo/e1ssWCXaVHtqqZDSGLbtxBGQZXnUjMv/w9Qzm7AVh573tck?=
 =?us-ascii?Q?M5JHtfgo9DTb2PH1JU9LJ8mEnENcrBGD1m6GPWbAQJ9jdq4x4EmNebIQQhOV?=
 =?us-ascii?Q?UmgnY9gF3p5/YPmpOx3EkciT47TaZBmGF/dkHN0iBF91AJDCxqW2nFOlphKG?=
 =?us-ascii?Q?gSP6n5SHSaMA6F/Wjqki9QBISH0r/UthzK8oZi6+VhSgyQYjdoIar7k5Fhp9?=
 =?us-ascii?Q?ua5gQpZevtiawI9qjviulwBoWvtgTgpY8kYg6BEqEEzAsaU3FNPW5i5Pf3h2?=
 =?us-ascii?Q?PseZOc0Gjjpex35JZuJV/XTRoWuOxe1IwD5MYc89eibRVjm70OcO+JTm/F5x?=
 =?us-ascii?Q?IneOjQ/mv1jAF5PDG/sToUfqc9IkA4V/XOFWAzqtXSc79+Qd6h73lrqAtvHt?=
 =?us-ascii?Q?h4j3NjKaQdInAnVLrN/Qnp19Nl8DbDLp//lMLkPvBI87yrPSmV6qfmM5Z/1T?=
 =?us-ascii?Q?hLBaOahQp8wordHqtQReV3kyViqxqcFu+ajh7AFu9yIfpkYJ63g74Jh1Dkkg?=
 =?us-ascii?Q?MLhxtYp/DHjM90ZyqdPk9kAqf20elSqplf/UlWx69R2+dHWYGLUGqzkGp7bO?=
 =?us-ascii?Q?UtTGto60MW8IOaq0vD6cnWtoM1BHBPcqpd7W7NetUdImf0jkeVHMzvnbVGbF?=
 =?us-ascii?Q?UxFyPzJopXND7ptt3qJtpJ06SgLuENoPtI23RgwQ456yp3az7fRCqqqR3GF/?=
 =?us-ascii?Q?gReTFUQldIv3uCmE+P8mX0YjCTiWVHvNJDj6LCln?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: C8jfHzVIkc7pWrJWbkbufpeIXC/n1/axlFNWZEY/gpA5uA/HJ0xI6Xq+4qNQuZUE0mdYXtQTkr35OZRJdt6LNYS001RKcLEMGEh1CvjfUBnvedFpS++BVavYs0/aXOwwBteCy230G4jXkCaAwyRaGfrMafykVouHUaOcpryz+qRuxbcBNZdwTrPg/6U1bJTGMDSSMvhF5l4ZLD1yiN+Jb7AMJOVoONg2PLvkHYQAGCaq+h8EMJb/tSisgkcwa9ige8C5gdn2PS0mE0s+B6vXJkqeDA6VoYYPu+G4cagARlY1rpAIzO7ssdKNOqIlZy+7AjZnHTg7fPmT2aayLG8c1pFkHM8lbf8x81Suq5b0BFOT+u817Y5ZjYV4vQPcMDLoOgMpXE3zoOiau4FMPnT6c7jxhFAFRX5KrS/zY+rxO8WvtKky2acoDsrM+ZQI/Q46kTjMkYvBBCnNKDzReaPNR3GL6IRIZgcU4uM+JEiyFy2Swpopk2hNT0ClLFG6n1Oq58kP/CiEIx5v8w6/bJESJVbmAnWDfpsxpaSo2oDVFXqg72Y5xUu5kQfZ+SPDSruqnC+K97Ly/IFaNeft683UFXscVJMxam/YT3IB+2nQY5U=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 493ea1aa-5f3e-44f6-7689-08de22250b63
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 12 Nov 2025 19:52:43.4813 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QY8W7JZ3dw4taCWTPNfMga/PrIvwQFJ1VkOd99oEsamKvJwox0xgFVnALvpjLQHxCQfnVLF1P23ZKyr36JvnYQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR10MB6328
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-11-12_06,2025-11-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 malwarescore=0 spamscore=0
 mlxscore=0 bulkscore=0 suspectscore=0 mlxlogscore=999 phishscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2510240000
 definitions=main-2511120160
X-Authority-Analysis: v=2.4 cv=Criys34D c=1 sm=1 tr=0 ts=6914e592 cx=c_pps
 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:117 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=6UeiqGixMTsA:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=pGLkceISAAAA:8 a=yPCof4ZbAAAA:8 a=uo4JpanHzsNG2DecAFwA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-GUID: NACcjFjd-TdwJeA44GIPDohDOTjcyCMG
X-Proofpoint-ORIG-GUID: NACcjFjd-TdwJeA44GIPDohDOTjcyCMG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMTEyMDE0MSBTYWx0ZWRfX5geoPuvoUe86
 zQGk98dqVCo01lGnbPuXG1r/BoXkgWZCR/xlnWbcaKHjfdgmxw8eD/YOZBXqgXd86pMXZWAboUn
 9i9w4Mmnomd7iPdyeRd5GsxudtqPfAoYRDd/zY7xF+csEunVHnK6IqUA0+iUPEsG42sTQvDh+cJ
 gjtPXAQNbNPs7hp1WM/yavj91OX/9/wSKJS1UoPp6sOIKyXX5sqedxskc4zfacdwp+kBfoyZql7
 dKU6SfyBBMHbOmHYhy5kZCTdtaGFg06Yn7VOlCVLLSA4liJIl4UzowjAmLd/9F3mOCDTFUXoflu
 2kukZWe1ztw46tS9Yam6BJu8MaNlJiQbMTBJMEdxdhFkvdEwA9ADPhqbzeiZgPKA5j/6Imay7Kz
 84Nf4Ha1hIQw5YwEjlds+Vx9wKUolg==
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
 Andrew Hamilton <adhamilt@gmail.com>,
 The development of GNU GRUB <grub-devel@gnu.org>, lsandova@redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gU2F0LCBOb3YgMDgsIDIwMjUgYXQgMDg6NTU6NDhQTSAtMDYwMCwgR2xlbm4gV2FzaGJ1cm4g
d3JvdGU6Cj4gT24gVGh1LCAgNiBOb3YgMjAyNSAyMTo0MTozNyAtMDYwMCBBbmRyZXcgSGFtaWx0
b24gPGFkaGFtaWx0QGdtYWlsLmNvbT4gd3JvdGU6Cj4gPiBTcGxpdCBaRlMgWlNURCB0ZXN0IGlu
dG8gaXRzIG93biB0ZXN0IHNjcmlwdC4gQWRkIGEgY2hlY2sKPiA+IHRvIHRoZSBuZXcgdGVzdCBz
Y3JpcHQgdG8gc2VlIGlmIHRoZSB6ZnMgdXRpbGl0eSBpbnN0YWxsZWQKPiA+IG9uIHRoZSBob3N0
IHN1cHBvcnRzICJ6c3RkIiBjb21wcmVzc2lvbiBiZWZvcmUgcnVubmluZyB0aGUKPiA+IHRlc3Qg
YW5kIHNraXAgdGhlIHRlc3QgaWYgbm90LiBJdCBzZWVtcyBhdCBsZWFzdCBzb21lCj4gPiB6ZnMt
ZnVzZSBiaW5hcmllcyBkbyBub3Qgc3VwcG9ydCB6c3RkIGNvbXByZXNzaW9uIGFuZCB0aGUgY3Vy
cmVudAo+ID4gdGVzdCB3aWxsIGZhaWwgaW4gdGhhdCBjYXNlLiBTcGxpdHRpbmcgaW50byBhIG5l
dyBmaWxlIHdpbGwgYXZvaWQKPiA+IG1hc2tpbmcgb3RoZXIgdGVzdCBmYWlsdXJlcyBkdWUgdG8g
bWlzc2luZyB6c3RkIHN1cHBvcnQuCj4gPgo+ID4gU2lnbmVkLW9mZi1ieTogQW5kcmV3IEhhbWls
dG9uIDxhZGhhbWlsdEBnbWFpbC5jb20+Cj4gPiBSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxk
YW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KPiA+IC0tLQo+ID4gIC5naXRpZ25vcmUgICAgICAgICAg
ICAgfCAgMSArCj4gPiAgTWFrZWZpbGUudXRpbC5kZWYgICAgICB8ICA2ICsrKysrKwo+ID4gIHRl
c3RzL3pmc190ZXN0LmluICAgICAgfCAgMSAtCj4gPiAgdGVzdHMvemZzX3pzdGRfdGVzdC5pbiB8
IDMwICsrKysrKysrKysrKysrKysrKysrKysrKysrKysrKwo+ID4gIDQgZmlsZXMgY2hhbmdlZCwg
MzcgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQo+ID4gIGNyZWF0ZSBtb2RlIDEwMDY0NCB0
ZXN0cy96ZnNfenN0ZF90ZXN0LmluCj4gPgo+ID4gZGlmZiAtLWdpdCBhLy5naXRpZ25vcmUgYi8u
Z2l0aWdub3JlCj4gPiBpbmRleCA1MjRmMmU2ZDAuLjY3YWQyZDI2ZCAxMDA2NDQKPiA+IC0tLSBh
Ly5naXRpZ25vcmUKPiA+ICsrKyBiLy5naXRpZ25vcmUKPiA+IEBAIC0yODMsMyArMjgzLDQgQEAg
d2lkdGhzcGVjLmJpbgo+ID4gIC94ZnNfdGVzdAo+ID4gIC94emNvbXByZXNzX3Rlc3QKPiA+ICAv
emZzX3Rlc3QKPiA+ICsvemZzX3pzdGRfdGVzdAo+ID4gZGlmZiAtLWdpdCBhL01ha2VmaWxlLnV0
aWwuZGVmIGIvTWFrZWZpbGUudXRpbC5kZWYKPiA+IGluZGV4IDkxNzIwZTYyNy4uN2I5MWMwYjYx
IDEwMDY0NAo+ID4gLS0tIGEvTWFrZWZpbGUudXRpbC5kZWYKPiA+ICsrKyBiL01ha2VmaWxlLnV0
aWwuZGVmCj4gPiBAQCAtOTE0LDYgKzkxNCwxMiBAQCBzY3JpcHQgPSB7Cj4gPiAgICBjb21tb24g
PSB0ZXN0cy96ZnNfdGVzdC5pbjsKPiA+ICB9Owo+ID4KPiA+ICtzY3JpcHQgPSB7Cj4gPiArICB0
ZXN0Y2FzZSA9IG5hdGl2ZTsKPiA+ICsgIG5hbWUgPSB6ZnNfenN0ZF90ZXN0Owo+ID4gKyAgY29t
bW9uID0gdGVzdHMvemZzX3pzdGRfdGVzdC5pbjsKPiA+ICt9Owo+ID4gKwo+ID4gIHNjcmlwdCA9
IHsKPiA+ICAgIHRlc3RjYXNlID0gbmF0aXZlOwo+ID4gICAgbmFtZSA9IGNwaW9fdGVzdDsKPiA+
IGRpZmYgLS1naXQgYS90ZXN0cy96ZnNfdGVzdC5pbiBiL3Rlc3RzL3pmc190ZXN0LmluCj4gPiBp
bmRleCBlMWNiNzY2YTUuLmNkNTQ3YjRkMiAxMDA2NDQKPiA+IC0tLSBhL3Rlc3RzL3pmc190ZXN0
LmluCj4gPiArKysgYi90ZXN0cy96ZnNfdGVzdC5pbgo+ID4gQEAgLTE5LDcgKzE5LDYgQEAgZmkK
PiA+ICAiQGJ1aWxkZGlyQC9ncnViLWZzLXRlc3RlciIgemZzX2x6amIKPiA+ICAiQGJ1aWxkZGly
QC9ncnViLWZzLXRlc3RlciIgemZzX2d6aXAKPiA+ICAiQGJ1aWxkZGlyQC9ncnViLWZzLXRlc3Rl
ciIgemZzX3psZQo+ID4gLSJAYnVpbGRkaXJAL2dydWItZnMtdGVzdGVyIiB6ZnNfenN0ZAo+ID4g
ICJAYnVpbGRkaXJAL2dydWItZnMtdGVzdGVyIiB6ZnNfcmFpZHozCj4gPiAgIkBidWlsZGRpckAv
Z3J1Yi1mcy10ZXN0ZXIiIHpmc19yYWlkejIKPiA+ICAiQGJ1aWxkZGlyQC9ncnViLWZzLXRlc3Rl
ciIgemZzX3JhaWR6Cj4gPiBkaWZmIC0tZ2l0IGEvdGVzdHMvemZzX3pzdGRfdGVzdC5pbiBiL3Rl
c3RzL3pmc196c3RkX3Rlc3QuaW4KPiA+IG5ldyBmaWxlIG1vZGUgMTAwNjQ0Cj4gPiBpbmRleCAw
MDAwMDAwMDAuLjFiOGEyMDIxMgo+ID4gLS0tIC9kZXYvbnVsbAo+ID4gKysrIGIvdGVzdHMvemZz
X3pzdGRfdGVzdC5pbgo+ID4gQEAgLTAsMCArMSwzMCBAQAo+ID4gKyMhQEJVSUxEX1NIRUJBTkdA
Cj4gPiArCj4gPiArc2V0IC1lCj4gPiArCj4gPiAraWYgWyAieCRFVUlEIiA9ICJ4IiBdIDsgdGhl
bgo+ID4gKyAgRVVJRD1gaWQgLXVgCj4gPiArZmkKPiA+ICsKPiA+ICtpZiBbICIkRVVJRCIgIT0g
MCBdIDsgdGhlbgo+ID4gKyAgIGV4aXQgOTkKPiA+ICtmaQo+ID4gKwo+ID4gK2lmICEgd2hpY2gg
enBvb2wgPi9kZXYvbnVsbCAyPiYxOyB0aGVuCj4gPiArICAgZWNobyAienBvb2wgbm90IGluc3Rh
bGxlZDsgY2Fubm90IHRlc3QgemZzLiIKPiA+ICsgICBleGl0IDc3Cj4gPiArZmkKPiA+ICsKPiA+
ICtpZiAhIHdoaWNoIHpmcyA+L2Rldi9udWxsIDI+JjE7IHRoZW4KPiA+ICsgICBlY2hvICJ6ZnMg
bm90IGluc3RhbGxlZDsgY2Fubm90IHRlc3QgemZzLiIKPiA+ICsgICBleGl0IDc3Cj4gPiArZmkK
PiA+ICsKPiA+ICsjIElmIE9wZW5aRlMgaXMgbm90IGluc3RhbGxlZCAob25seSB6ZnMtZnVzZSBm
b3IgZXhhbXBsZSkgdGhlbgo+ID4gKyMgc2tpcCBaU1REIGNvbXByZXNzaW9uIHRlc3RpbmcuCj4K
PiBUaGlzIGlzIGtpbmQgb2YgbWlzbGVhZGluZyBhcyBhIGNvbW1lbnQuIEl0cyByZWFsbHksICJJ
ZiB0aGUgWkZTCj4gaW1wbGVtZW50YXRpb24gZG9lcyBub3Qgc3VwcG9ydCBaU1REIGNvbXByZXNz
aW9uLCBmb3IgZXhhbXBsZSB6ZnMtZnVzZSwKPiB0aGVuIGZhaWwgZWFybHkuIiBPcGVuWkZTIGp1
c3QgaGFwcGVucyB0byBiZSB0aGUgb25seSBaRlMKPiBpbXBsZW1lbnRhdGlvbiB0aGF0IGN1cnJl
bnRseSBzdXBwb3J0cyBaU1REIGNvbXByZXNzaW9uLiBBbmQgdGhpcyBtaWdodAo+IG5vdCBldmVu
IGJlIHRydWUsIGRvIFNvbGFyaXMgaW1wbGVtZW50YXRpb25zIHN1cHBvcnQgWlNURD8gQSBxdWlj
awo+IHNlYXJjaCBzdWdnZXN0cyB5ZXMuIE5vdyBydW5uaW5nIHRlc3RzIGlzIG9ubHkgb2ZmaWNp
YWxseSBvbiBEZWJpYW4gKGFzCj4gb2Ygbm93KSwgYnV0IEkgZG9uJ3QgdGhpbmsgdGhpcyBjb21t
ZW50IG5lZWRzIHRvIHRha2UgdGhhdCBhcyBhbgo+IGFzc3VtcHRpb24uCgpBbmRyZXcsIGNvdWxk
IHlvdSBmaXggdGhpcz8KCj4gPiAraWYgISB6ZnMgZ2V0IDI+JjEgfCBncmVwIC1GICJjb21wcmVz
c2lvbiIgfCBncmVwIC1GICJ6c3RkIjsgdGhlbgo+ID4gKyAgIGVjaG8gInpmcyB6c3RkIGNvbXBy
ZXNzaW9uIG5vdCBzdXBwb3J0ZWQ7IGNhbm5vdCB0ZXN0IHpmcyB6c3RkLiIKPiA+ICsgICBleGl0
IDc3Cj4KPiBUaGVzZSBzaG91bGQgYmUgcmV2ZXJ0ZWQgdG8gcmV0dXJuIDk5LiBJIGV4cGxhaW5l
ZCBpbiBhIHJlcGx5IHRvIHRoZSB2NAo+IHBhdGNoLiBBcG9sb2dpemUgZm9yIG5vdCBjYXRjaGlu
ZyB0aGlzIHNvb25lci4KCkdsZW5uLCBPSywgc28sIEFJVUkgeW91IGFyZSBPSyB3aXRoIGVhcmxp
ZXIgdHdvIDc3J3MgYnV0IHRoaXMgb25lIHNob3VsZApiZSByZXZlcnRlZCB0byA5OS4gUmlnaHQ/
CgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3Rz
LmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
