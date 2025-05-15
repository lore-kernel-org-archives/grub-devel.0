Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 03EEFC3ABC9
	for <grub-devel@archiver.kernel.org>; Thu, 15 May 2025 13:54:31 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uFZ28-0001AG-Hh; Thu, 15 May 2025 09:54:00 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uFZ26-00019k-2l
 for grub-devel@gnu.org; Thu, 15 May 2025 09:53:58 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uFZ23-0007D8-DR
 for grub-devel@gnu.org; Thu, 15 May 2025 09:53:57 -0400
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 54F7Blq9015549;
 Thu, 15 May 2025 13:53:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2025-04-25; bh=Q/B8B/N0uCOruTUzZB
 hDzsPgC4JT7DZTHLd190qzvUs=; b=p+SF43RNTKfDsfWvy9xj1RLjBIa3mUP1Ds
 vfxuubzdMhdWg/hTEO/4bePQM80OEC7KigUHFM/Q9nwLdE2UlVOVLPYEq7XNlS8E
 B0KTFEiIVxXZYJf2Zb5EQ/6msgoA9C/alzEjztY6l29mDbls7b3pqyIVu3vlHZ+g
 o6Sd0pwtdEETaA0I3jV1HwbnqaZCgR8HNcMuNQwV1TNvwMfD0NwTiUsuJGA1Erox
 SbiH6tkapPooJf0k+7cAF0XgWbI0pVoO3C37Gsnq0MXjkwBUt7Cs+/7eDtkuXpCb
 Mt0SIkfp8OqymPURUY9MfpxR994EUWd/Jnl93zN0XFYk55mi6KxQ==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 46ms7btvwm-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 15 May 2025 13:53:22 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 54FDBYQD005596; Thu, 15 May 2025 13:53:21 GMT
Received: from sj2pr03cu002.outbound.protection.outlook.com
 (mail-westusazlp17013079.outbound.protection.outlook.com [40.93.1.79])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 46mqmde9qd-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 15 May 2025 13:53:21 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=W0RUMqJMSMM/7SM7q0OnvgoExNfrAe/UQdSv52Ku+oijK63hWRHRvOJL8+8Pnh/syT5aoYvAcTOO82m2F0wMbplc5M6e/myMw9TWOMAWMNuUXC+hoxQCBPG0fTWqFC1JyK6h7fZ3Ymw4N3ak97h7q2IlJWwWP5g+9Oin7gM1s2dYsoN3flAosy/QiWU4WXZg8sUC3pHlLiHeaLsK4Ur7n17JB2D7E1QQtdurkefAshEtA9yNMAQdjtIV7ePC3DqOO9p3tCERjKZBclkMhr+Q6yljMxUguJv7bqnRXhJI8m8iCflXiY1Zn1v9eUQnLNF3lUTgoIu0SJ5UyhLCcSUU+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Q/B8B/N0uCOruTUzZBhDzsPgC4JT7DZTHLd190qzvUs=;
 b=lnkv93cJoWlLyEUfybxfpo0vagpuFFA6UeX9SSDEUh1m9iEQVAzPkEDewSRQFr+PKZzfesZybRvwqb8e2YxNgjA0TF29blGfvLT0nQYr6LgiIN8O+9E6SXOPFOPdKDhG6arIPk7jXAYdy1egJUvD279QaC2QJms4iIzt6o3xA9J9Z5uW3+3J5+Z3ZieESZPSePTwY0CUfrMbEpMR7CcksfrgTA29kZSpFs/2DSAY8w31dYtQNO3yjL6JY+kz/4RjTI2+SKdwRi7rKa1ToebyaoFJ46WVho+uLy6Imky/FNFXnGKlQoIQHIVahReuc9c1XPOEXKImu617LxyjqFcSJw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Q/B8B/N0uCOruTUzZBhDzsPgC4JT7DZTHLd190qzvUs=;
 b=iMHz8lcta5BWO4omV1Pn+1gXGYdBY6O79tQSyAkA3487GfTMbeQOaHg9/9FmcbVgpUYiHXIIbRiEUB8B0h16h9WVz410NJ6KLu3BBB/e8vGI6hYqKaGRZjv1kjYPewipIkkQTuaaX/a2pMUZRtOLkvSUVbejMgO1OvnLK6x6pX8=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by LV8PR10MB7845.namprd10.prod.outlook.com (2603:10b6:408:1e5::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8722.29; Thu, 15 May
 2025 13:51:26 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b%6]) with mapi id 15.20.8722.031; Thu, 15 May 2025
 13:51:26 +0000
Date: Thu, 15 May 2025 15:51:21 +0200
To: Shreenidhi Shedi <yesshedi@gmail.com>
Subject: Re: [PATCH 1/2] envblk: ignore empty new lines while parsing env files
Message-ID: <aCXxWYH9r8Uf+dfX@tomti.i.net-space.pl>
References: <20250515071428.10738-1-yesshedi@gmail.com>
Content-Disposition: inline
In-Reply-To: <20250515071428.10738-1-yesshedi@gmail.com>
X-ClientProxiedBy: WA1P291CA0018.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:19::25) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|LV8PR10MB7845:EE_
X-MS-Office365-Filtering-Correlation-Id: 60c0984c-003f-4348-5c77-08dd93b795e9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|366016;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?8OK446tGUKgp+IXAEEwguj9BTmD1kC61go3Z57IEqfsEGcLG4RQm/Ho7MshZ?=
 =?us-ascii?Q?pZUM27gjrfVvwROB2LDyUbYnMkNkL3+oibN0uuHdXzL+Ak+a8wZrZexayozS?=
 =?us-ascii?Q?bvzCbHXs3xtvJ+isujXupY5PiPQEggncric6prsbyYNCjKllgJBJfqniMI6i?=
 =?us-ascii?Q?m3/oRc1Ruenc2hMVQy8YP3/yz8DXbSn2zM02a2yrgyQZ+yKlTmcZDJ+g1Oqp?=
 =?us-ascii?Q?Br3R6zxCs6yC30Xug6b1VgpNXeXiCADFe4bD3ehwF/b/wiDr87MKlqavERU2?=
 =?us-ascii?Q?8XqHMzlkCgZT/pNtnmrKo/vnRzIc4DkbGq0I7n7zW4zoIsIDeF+74M70DoSz?=
 =?us-ascii?Q?Xgr7scvmwXcYbbd++otVHHCs2CtKlD7wFFxN+tyd4Ecpjml7f3/RS4IOGV/C?=
 =?us-ascii?Q?Vyf7FMfnY7g7zX+a0jn1+wePbM3dyV2YrS88Vn9wp0b77cSFD5EbgdlGQFFx?=
 =?us-ascii?Q?9bGpHyB2iDTc+2euMMeYzAg45T98Sh1CDasUp2tV7oonwYiiSa3otd93mfrb?=
 =?us-ascii?Q?osqJd2vL7wwapGxOSGmHwAlcnbojfy0MigoqNn4hSb1mTIDtGAxymOtTQ5Bz?=
 =?us-ascii?Q?go4T67/wiL+fiOpT4MRa/tMyFILFn3ydAc6lrUaennEOPqNrF3nGMK1PrVNI?=
 =?us-ascii?Q?bwxLW2MSDqJNMlIsk9uvXhXlyy62XtDk3Av2keXn0NXQx+N0Dsi+V5d3GdSo?=
 =?us-ascii?Q?gLUp3ghJRl4vzXFbQfxaTwtLwCf/4iji+aob1whjY5s11lp18o89W36D8uzA?=
 =?us-ascii?Q?7iPS9tf7Dvza4KPC+04d4TfyzkwWcbXKy6eq8g+qFQwOce0ffRekqPoW7XmX?=
 =?us-ascii?Q?aoJn7OPa5qDkssoJ0aH4gj/lOdiC8DkvVab/YW1Cpk7y463aaXnG3ng724mO?=
 =?us-ascii?Q?gaIqCpnfprNVuYSppJj+rCOrEAajsEkUZd0fE/tTaywi/DKYWy5t4VBZ0aOw?=
 =?us-ascii?Q?wW10kEhIDoIu6JXXF9Akca2MkwCE4H4IQNHiG9g0dI1z5bv98cWiYeYTpLvb?=
 =?us-ascii?Q?Gp+60JGkTnSUJBcEOS4M5IE7WSdIwK0ksa1Px+gQM6Rh+ELveGgtlQT1pyQz?=
 =?us-ascii?Q?xf3QGF/jQ1LlPDKylFh2AdIJH3WkdC5R/kZBDIa64W6WiH5EexSKezSYw74G?=
 =?us-ascii?Q?0enEkvnQk9jpGhxjzriMzR235N00Zx5as7d+Bit+BaVyrXar4RMxvFzofCEn?=
 =?us-ascii?Q?bATy7bVxAI98qr2eDYg7jJdPXnnNVUQCboym7CNc+b4P99uIX5OUJFAN1OGM?=
 =?us-ascii?Q?4+tvHk6hrJAbHMAmrGl0aVz7wNewfAwmoOOnuRFPSPF+k6eHASkBWlTKpEij?=
 =?us-ascii?Q?RXZ7eGjljBHzdRW1XhbKpeakrd0UCbeRVZ1eENoudh3CO8S+Hli6DW7BltrG?=
 =?us-ascii?Q?FVvTlGqjp47zONmA+E0z/hGnktnRGPjL+7gTG1HROa19qX/zM7ABXHjMHxQ2?=
 =?us-ascii?Q?XceyPkQPu/s=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?8ptwyHWfJ3GJBCIjkrJ97AGmTtPLDz3evCHfKNUCk0Buii/IbRW6EapOu/TV?=
 =?us-ascii?Q?33Ln0WAKUbA8/sq8W1KFxz260y02wRxRrq7+DW9Zm7FUmZYJLT0mHeqvjdH9?=
 =?us-ascii?Q?ndsALpoXR5L9hiwmGxVEqO5BWOjJyjgI8UONwTKvzT4v9VFtStw7s3BtKSG4?=
 =?us-ascii?Q?Bp4R4x68rMJSdrcOecNJ80Cx4+DzsZKkejNk0IXcLvUMGlqmBAiss3Jw0EVt?=
 =?us-ascii?Q?rne2jxK2Ikxw43pU6+kt8KOsAL8eZp6Jl4QivnBbb4YaQTQzMfAKg8gLD+kh?=
 =?us-ascii?Q?KtpHghvQTS6WoUbAEUI6Q9gJM5EmsPIwrmTFFZZ5EiUu+fKTgOJmONM3G4EZ?=
 =?us-ascii?Q?rPSl/atShKrWTUE+18Xqt+4cD7YIMxFh3jqitGMel7ZVOY90DCX1Rfl/E7JZ?=
 =?us-ascii?Q?i4tmv+9PW8qtn0p1bY3l846SIFPhvRrRLhFJhMOm+QL96C/IzFsY/qhnbMLg?=
 =?us-ascii?Q?WL6C1kGbpNCXMnEr5z36qKHNurXoWIx8RtGVN2BTnFU3GvGmPhRcjdVK+kQ2?=
 =?us-ascii?Q?eNf0H8LVH2APWv5bJeEhcq3rb47Vjl0dbBhhLJJHAztKt1lxDH1xpZBBT5cP?=
 =?us-ascii?Q?cUnPJe7JOaQSFz0JJLRqrGFtFBo41c7qTzzO0MMfit01r0c0niFyhZlrQSmN?=
 =?us-ascii?Q?pj+ciA8s56c/2oLXJGIlgD2S9sQLqxBtfpv/WZ+KxM7dCur48G5Nc4VuwIra?=
 =?us-ascii?Q?28e38p9wsKfX5SEcBB+9bce7c9LGyEFYIERGJpJ5/0DRbINlIpSBkSy4etZB?=
 =?us-ascii?Q?DZeyCgM9tIT9f6/nhXfSTTT0rXgbnvTX2bGTDFTTRcStuv1qipgmwcKkLnmd?=
 =?us-ascii?Q?6NOmDniINT61i3WWhcOg3x0j8vkaRDtlMjhwE23JJifiMhIPv815RZgjH0Kc?=
 =?us-ascii?Q?gPzzGqlxCmk54hczZrqk3Y6l3WgZRytXAweGFaDX85+oU4wXzNUqLnVLcV+E?=
 =?us-ascii?Q?oUXD0W9tNcR66h+4yYO5LOrXz8nCnzw1De0mdCyp5tUG7BxOUCjVcpt8oFNt?=
 =?us-ascii?Q?b6Jiupanu/y5MpdqoAW/fOUhko+LtrspVHuGmcmm/B9S8VSTyaWWoe0ag1Gz?=
 =?us-ascii?Q?AVcas3L12F+79KKjMeY0cLnW2CKARqHRioekxzDuKyY5YB+UAQJZwenyil12?=
 =?us-ascii?Q?QXASrSXeq2DEd3EoE2QLHlnkKqS7RY1g/TOXSry8XT16gzX9jTeuU6Xo+xjx?=
 =?us-ascii?Q?vrc+6p/Oq8ncAGKNG3CfXQZwHT7jkPWaR0kgDupP2nIGQQDfiDHjHoR2PRNJ?=
 =?us-ascii?Q?8piPZbtJxqJPT7qOLQLyTx+nhzHRmLBr/LG7HA2ySmb14LAIbyJYsKgzCiM4?=
 =?us-ascii?Q?5Gq6NSTExBR2bAuxskBYHmyyQ13OH906l4IZ0x4/OOLjacDW+ltqnaoQvSSH?=
 =?us-ascii?Q?sKQDQT2JE9febUsEHi3x9aZO9j9ReyHfRQE7k+QmC8MKEt2ypYpoNnQl7CWw?=
 =?us-ascii?Q?wb+ec+BBMTpnxgh/3V5/fIuyrQcluZp95BoIA7ETd7/0gDxYuqDoqVSvnNh/?=
 =?us-ascii?Q?nwVC41Fewgf/UzJmnxxW9idP+BYIxGGH5HfpJujleFgC4BrlAGHpco7gavCn?=
 =?us-ascii?Q?Y4jS69tDvRgmJmVFXu1S+PWdxVBMaU6yLctgO7g6?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: 7AIiVy5lCFOnUNVZE4kTEO9riVzzniS85lX3jpcrnLCGCUCK9hbK02mlyYB58JF7ky4P4MiXa+LiGPOk0cSIeLAylHaUU7Q98qeL/wjwHi7aTSbisHU2jjzfEwIEPCmdbLgIEgMbaa2hIziqHwtSIiml6WqVZw5oZp6Nte/yluNQsyvLpVUkprvASLE2ywnMxrFUv02Q743SpomX8RMRXi4MOjAqVqcNJ4VkbLfvMbLz5aDpmh7LfVzFLkurx7n3Q+V5Lqb8JM9EJQoh2TpnemYKm55BfapkSzYgBIouS5b5ZSMjyPlpkFXfeJ/pVAJBUwj+co75zXOrVgr1I3BtofN58i+vTHPSVg6+NIsSuAV20bTBZD8JadRXwv1HWvrRn/KdW8IpmkuYq26Qnhh2x/2esT0mPe7hOUDCoa40AX4x5PokmTDAKTkKkXWFP6wG28O+ZJbVsJWgyvQl+gGJ1LpCnaebSUgavLghVGRv9SF44EXUcEd8W9rSo52crIqo5LEh0y0Aat/1yoCoCZwXxIM96tHRxJntx0kpD7hTXFxVcFbFyWcliAoisx9nH06twyyjA5oXY/E032/r8JXL4O5jMqqBEel3O+zpBsc0/rs=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 60c0984c-003f-4348-5c77-08dd93b795e9
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 May 2025 13:51:26.0963 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vO9/Hlwwp1aM6QiLYcsuT0vj8TPqp9ZHxDDCvsmjtnuN1aZVIaxg1LjehibCkiY7P7FfbXSoV9rDDAYx/hV3uA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR10MB7845
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.0.736,FMLib:17.12.80.40
 definitions=2025-05-15_06,2025-05-14_03,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 mlxlogscore=999
 mlxscore=0 adultscore=0 spamscore=0 phishscore=0 malwarescore=0
 bulkscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2505070000 definitions=main-2505150137
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNTE1MDEzNyBTYWx0ZWRfXwKhYHp0hEpIV
 JojSWlxSdWjUI1/LF2MaiarPiIEJuSvZm2QJOjCBlFf6fQ8MPl4SY9+pSLZL6HVVfNQdBUg3hG4
 SyeYk16VRZR1oqshciA2Xyh1aNNQ4k0FYKBaT8iAbLC9rljsGnw9Ofl65HhRaTz/U++hw26uAWh
 W/cL3Ihyuu6ncv9OuvT9r7BsTJ9VmcSDn8R+DtmOuIpAE4/3+oMxdZtAxsR9U7w/wdGRqx054Hg
 2QBE7JJprda4y4HL00FDWSQQ2L9vkIB8u4xr/wwmvwKNC3UkpuCfb9RRMeiYUK0a3jVCLr47PK1
 GMnkHBOyVm7FEiKJdZWy1p6BbIbwufnOfTKNw1OHz76Pe7EUCRC/WQNVZrYX1foIgDJNU+N8MmB
 Udep4G9kKLSkkc4W0Af3XfcXJjgoojuzR84umpqedA7cb7JO6Fa6ma2PWUPxB/ouqRUN6aWg
X-Proofpoint-ORIG-GUID: ZOkDaex1SAPGGgHn_Wjy7dZG_O2DEzag
X-Proofpoint-GUID: ZOkDaex1SAPGGgHn_Wjy7dZG_O2DEzag
X-Authority-Analysis: v=2.4 cv=P846hjAu c=1 sm=1 tr=0 ts=6825f1d2 cx=c_pps
 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:117 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:17
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=wKuvFiaSGQ0qltdbU6+NXLB8nM8=:19
 a=Ol13hO9ccFRV9qXi2t6ftBPywas=:19 a=xqWC_Br6kY4A:10
 a=kj9zAlcOel0A:10 a=dt9VzEwgFbYA:10 a=GoEa3M9JfhUA:10 a=Q-fNiiVtAAAA:8
 a=k34_94OlTMwlK1xTqAYA:9 a=CjuIK1q_8ugA:10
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
 alexey.makhalov@broadcom.com, Shreenidhi Shedi <shreenidhi.shedi@broadcom.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVGh1LCBNYXkgMTUsIDIwMjUgYXQgMTI6NDQ6MjdQTSArMDUzMCwgU2hyZWVuaWRoaSBTaGVk
aSB3cm90ZToKPiBGcm9tOiBTaHJlZW5pZGhpIFNoZWRpIDxzaHJlZW5pZGhpLnNoZWRpQGJyb2Fk
Y29tLmNvbT4KPgo+IFNpZ25lZC1vZmYtYnk6IFNocmVlbmlkaGkgU2hlZGkgPHNocmVlbmlkaGku
c2hlZGlAYnJvYWRjb20uY29tPgoKQm90aCBwYXRjaGVzIGFyZSBtaXNzaW5nIGV4cGxhbmF0aW9u
cyB3aHkgdGhleSBhcmUgbmVlZGVkIGFuZC9vciB3aGF0CmtpbmQgb2YgaXNzdWVzIHRoZXkgYXJl
IGZpeGluZy4gSSBkbyBub3QgbWVudGlvbiBjb3ZlciBsZXR0ZXIuLi4KCkRhbmllbAoKX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWls
aW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2dydWItZGV2ZWwK
