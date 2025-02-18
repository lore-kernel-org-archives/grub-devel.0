Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9C6D8C021AD
	for <grub-devel@archiver.kernel.org>; Tue, 18 Feb 2025 18:02:05 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tkRuh-0007cJ-9u; Tue, 18 Feb 2025 13:01:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRue-0007Vf-Iy
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:01:40 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRuc-0004r5-Ra
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:01:40 -0500
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51IGMV00021183
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:01:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=VjPuQC05m1rKoEKegF
 zAUDpZLz9axzA1/zTrwZc0Alg=; b=iJ97MBwUU4PgdnFtkPf+zm7hFciNShjh6G
 yfdYmE5s7mQCGaGPnWabjG1/8GSucxBSkMmXqJt3+djiWd+nEzsLieFVZL4zfNO5
 B3aOslGkfoE9I4cCrMhndYxhXSoUB6zrIgu1mDeE/XoimbqO7+isQCSTwpmybc1+
 /kk4MB+80WN0IpOMKwtJW51NJQerXSAFxyCBwpEYYzT/caYEbsVHq3MY6NHETv0s
 XBEBkjwlLIs2FtfJ44VkYj3ORBUycpDOqe+8aLbuG51WZM6Id2a5xMx5xGj2ytpM
 ADg5POlcCxCx5tsQPili2l+2Qgr3opaD/IEud6xX52tLwMIff6hg==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 44vw5agbrk-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:01:37 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 51IGRDuF038551
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:01:36 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2047.outbound.protection.outlook.com [104.47.55.47])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 44thc9c8kg-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:01:36 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FAR2kKpuT3SyZT3UfASxmkTBu1xf2pVzBzMyEU4hUOvUHBg2Iew4sIWkC/cDER9RlJJJQkjR1flognJPnzn5Gg5eKS7eGnX0p6oaI3Oak9ldTElIw9Eq1eq7ppDFFVYk4P4wDSmw4Xc8hXS5VYGkNC4+Z9Z8+W21nOEtaYwYWPcL0UEx028K4HM9cX+NWzw2q7b9KwJ3ex9g5bJBb7xKPO9iCPQJi8ecEYfYYPj06s5/V7bzIG4dvcV0ENnqRuRc8+TCk+7IpWFzW0ArLlWMqVAoXqz1QPTQULmMu8YakvhYchTUtPbdUjvUaVkOvBwLD/Glx2CI+To+xvz2FJtmhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VjPuQC05m1rKoEKegFzAUDpZLz9axzA1/zTrwZc0Alg=;
 b=JXVgbDxGECz50fCq7iFa72+pnMxi//EEFpikFPgER+aUf1HRqzD5hwYejov3SvcBaM/I2NDPKwgc/3C703ithbU+V5+eqWCFkNtzV+IZv1kdNVZ4IgtlJtZGFJRbsgFuG7H2FLmnGJWMRzatrTHUr/ZjLdp9Iw2RLfW2BQiaXMot5uwOpU5RA1+2zk7y84AVKX/KOqQhqqY4AlIH71bUKcS0zPmnhbJo5MAgtFObtVWqmizKWk/r4gLYMxGkjoPVBPiyAxNYajpgTyy8IPkurAF0esMVIHlfuFPW9IpPf6XWtojn+aKpaK45MsuMlh5Jk9drHgadr6HUXPEriu9RnQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VjPuQC05m1rKoEKegFzAUDpZLz9axzA1/zTrwZc0Alg=;
 b=mxK+SOiInq0OclSyTkVghVD2wyE8bUrNwQMqwnZuzBor/F7FMo+9GhsDYW3eAES3FVQvVlbD5HHOOelCZsyUZN6xkV0s1nW8L9D8o2ESzOmv4LjuRDMjy/DchnakVtyvC1UFruWI2cKwCW+6ds3TXPSmcjeo/aMolkgSIDk4ISc=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by IA1PR10MB6097.namprd10.prod.outlook.com (2603:10b6:208:3ae::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8445.20; Tue, 18 Feb
 2025 18:01:34 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8445.019; Tue, 18 Feb 2025
 18:01:34 +0000
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 04/73] fs/tar: Initialize name in
 grub_cpio_find_file()
Date: Tue, 18 Feb 2025 19:00:10 +0100
Message-Id: <20250218180119.16617-4-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
X-ClientProxiedBy: WA2P291CA0022.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1e::24) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|IA1PR10MB6097:EE_
X-MS-Office365-Filtering-Correlation-Id: dcc9a4db-7c70-4948-5e89-08dd50464826
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|366016|1800799024;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?0Hpz/O2ZhhDYD87Tpu7q8rtoUyAGtoTpDipsyY2D6pHHFaUts0r2jVV6XOZZ?=
 =?us-ascii?Q?s0IC72Ks77Rvxv6iG1h16PsVkdmACiOSqf4EEPwmYajUg6SzB7OPMvIjSToe?=
 =?us-ascii?Q?477rNKtyO6LfzoWrbFZf8GtPY+htVGVpXu/qdnx+6KGDHSLsFPc4VV4wjHM5?=
 =?us-ascii?Q?my/YhBCZPKvEcss9PXUxf+bOU5ekCSkaRZs3kLuOKhx4a7uOYEMCEXxhSvR/?=
 =?us-ascii?Q?k45c/0VGjBC69D55xPXIT03BD9x91S05eyiaW9qPw1AnDhAfGokPkO1cMk4L?=
 =?us-ascii?Q?oBcZq3Eu1TMZWPM9rUMuj/6P+NkA2/9pfCwsOEat5iTuRla8ruQKa3oHDocH?=
 =?us-ascii?Q?JwUCt4AypVEiW3Dkk/VyeGZdOb9iQRzBznpRgsNeXDHNl91geeqV4hiCsMgK?=
 =?us-ascii?Q?B4EvEHpswPO27lznB3d0CCCfk8FjoVjQnPg3NsohjHCeYr4gB/YKQCcfx/cD?=
 =?us-ascii?Q?Z9Wrxdy/q/H/8NWZV7Z+WCbwVRgkvaVz72g9kN79AlY9GX2s4cD+9LvSfJya?=
 =?us-ascii?Q?AFElsl9mDihy+9igVt5q6KVTaDwpYrHTnLYdJ/J8IQ1KMr9btQCC38jL6jIT?=
 =?us-ascii?Q?xyxTzZhEohc5efhko6Q87EY45f6hyuHsFCMdoVXNY3/fjPHdwxJrugTjSX9l?=
 =?us-ascii?Q?OGj5NE7I8o36c/S63iWdFE9jpQtK03lI6NlZMve42kGUxRbRgxdvdMIjvIFh?=
 =?us-ascii?Q?c4Kot3JPklE+QLEkiPfIITmzvegUZ6gkEjazpj25dqdW9AnuYck7z0cqJeXE?=
 =?us-ascii?Q?+la09XloBDCkkn+lQGZKLUCiwQlW0ILpsgXUdX0tYNWGnnIEM/QXAb1PXAIY?=
 =?us-ascii?Q?wq8dUKT3iaKlVVHFziUbWyk9MBrK3f9foWprg+Gm42E0f7WycCziXmCN0vwq?=
 =?us-ascii?Q?SaWz6SGffy+LX5NIjzZ7A9yMczspHlWMI4xmL6hFjPVWyIfRjErvYHiIpvIC?=
 =?us-ascii?Q?Xs6rQis1kjBKgzAMKinwwhadaIDQ66OgYkl2UZSuUNl0N4aNhcdDL3TEO6g8?=
 =?us-ascii?Q?QLono7v2CQN+XGPXaLFxhV/fEUYovoGyrGHVIs0yRnX6dlR6HVwG+/GmtORa?=
 =?us-ascii?Q?UFjQXQDtaoP/OcvbhoSivAT5pUMt+iFe5vKQuO9Rn7DOPpUHSswFpnotEyfV?=
 =?us-ascii?Q?h1txA2LOIag3lNg+qR4OEYC7mym2lZnvyJz9Kld3zvew1w/j1ZieO5OeJuZ/?=
 =?us-ascii?Q?y8+zsNcKzLXGj/aOSj4PaiKxeAASVMPGY7CR15VP1rAqDcZBoY33XpyeLzaD?=
 =?us-ascii?Q?3DM5lllwv6FwYfDYDHm812Uou5GiYY6Qa8Z7MTVdxa2eCOM/tz6O2kQUoseO?=
 =?us-ascii?Q?2SezS4Qpc7s2Z4VOWIr95k7SIaJ5T5wWOplS2t1Yhyh3rGWbvwrnDHm11X55?=
 =?us-ascii?Q?c5+S+7Ujo6oH6jgAbwjfMNzzyUDW?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(1800799024); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?kU379x9tKPTKNL7U7kBLTeVHyEhCW7q31zbLtEx/T01fFb/jIgRBIBRk14qe?=
 =?us-ascii?Q?WMoSHQQxXIR9Tmy1us2LlimtEwHCow3ALbLNah7y6Qcwq6fpA6Jf+y3mqO8g?=
 =?us-ascii?Q?BEXkyAo3V8AeNwcDft0u0FESA2EUmPSlczKDABYSk4PQfzW1x+6cu5Fj6xei?=
 =?us-ascii?Q?Q49g48PBhlr7rWFsdWBpn1wq84bflSXRwKRDVCZRjTn3nm1Kk3XlYrzmsNau?=
 =?us-ascii?Q?UOKMWkkenNlNQh1VtGoGZ0fbTR7+FOC7DcoY6FOHoE5TTWI+P9Dy388+Kt2/?=
 =?us-ascii?Q?cSzMmCZSVqk65x7cUiBZ3nk/dwfCoK/b0i4A2wCRUkMx7WA3Fq7dmJL7VB+L?=
 =?us-ascii?Q?v3h0XfdsfDQ4iw0Kcky+RfIRnSDbTMObL8SoR+RGvKDLs0gdnX0DoDbA3k3r?=
 =?us-ascii?Q?boyj1EVRjsOGs0llsJHRNCD1Tlx9H4vEQhBCaVi8R09v9N8sEDVSlRAQr8u1?=
 =?us-ascii?Q?EG9Du7+9iGA7xlR8loiFjsxpuD+zFRdAs1cx7agxAdstGJQSwbm3UhRzM3ox?=
 =?us-ascii?Q?W+dzT7wt3bsyebSr8hXKdGqljlmuG7bBhd2eeyw5F72UnTE8ZqjT2Q0jaHaM?=
 =?us-ascii?Q?R0SI8a7p/MReOLedQ86aMb+imUte5dmvaeKiMD8BE7E6JK2r4S8VemzvfOFG?=
 =?us-ascii?Q?REoAokmBCDB9zuKqiHqMlcU9BLbB5aJAqykXyPKV97yGg4FrUeuXxP8n8jNM?=
 =?us-ascii?Q?Wlw0g8URHO8WPzDMeK/1WbLsmkONM3uKYuoBsr7eElwkbVORhkFV1bOWfPQI?=
 =?us-ascii?Q?NmLdlvkHWhtM9fcNYLUGMY3GQH+hQfeIggWODiEpS+w2i2tF12kdGZFovWq9?=
 =?us-ascii?Q?7ppOpk/wCHoUoFpD7ve6SwAJ2pzfnoeSIThXBgQkr6Zyir0XGyCtEM8dxmp9?=
 =?us-ascii?Q?F5iImTnUPoDTvkwyioQPvkSc6cTDFAjvz//VJjb6Cm7EHuToBftK1Z4uigg2?=
 =?us-ascii?Q?CnP/9anifvATF2eBoq6UfvZC7V2SyyJEMNRamLj1d+K2aNvkNfibJtEdyz8C?=
 =?us-ascii?Q?IIKDQPds5ASznjTPQlb685uD6btsPsMPUTSIPkANHmDKtxbajAdPuExagaIc?=
 =?us-ascii?Q?JdtzUOyD45XNEmRe8msBxEi1pyciZgJ4vEEydWk3MSq1IQ5CHYlBG9AgboAq?=
 =?us-ascii?Q?15NvVwnOQz2UpTPx0U+e7V/xuXONsPcJJkA5WXI1BwpSc1p8J9Z+hnHFKrW6?=
 =?us-ascii?Q?L7XyvHYqWT1IsZYseqz2LicyovvVmzDC3aN4xqTe8eQLUGlsd8AO8+/ak3Tl?=
 =?us-ascii?Q?/R/b0hzzg8WGR4JeyqFD0fEGT1Hi9UTYTuH6gqIz+44MG4dAvMCUGyPyV9ok?=
 =?us-ascii?Q?/e8DF9vcDhiK7Nh2teHsOKGClnb4hh33EpQ9qCV2zv/x10ZF9IUBPSyxjwIY?=
 =?us-ascii?Q?RoePYZ5u/9gd1yZB0uFsD1keg3HiYhWfh32iit8hkIucIurpUlAm5X6Eg+FH?=
 =?us-ascii?Q?nCE8/U7N/ffdzW6r7h/uDo3PJmNw3kGiCQUsnr3QfOwNidgGT+T1Kc99BdLg?=
 =?us-ascii?Q?EdmFLUoz6YMnT0aiYPmMk45d5Q1aMKH0nbeN3/xotzst0E7upPkglaB/N2co?=
 =?us-ascii?Q?ORklwf6PyqX4fMWs/gPkHLLCsslT00vFeg+G9aQS?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: XiqKytSnPKmNjB1vYv9sZxYqlM3sGnzwy7UD0ZXNr3GN8Y5eUxwAhhS8GhHLtS/EdYeitUk6EWOtrdxCyMxYnwET9aSd1mqwbkgfQDP0gyjPoUf6Ud2Aal4GeXBMJSniozGPS3Aivt+0t4Yap0Ag8hnfHIr1DOApNwD/kAAi7mRCrXLEu3OZVivfgzq4iYcG/rjF/TGGFAsqoM0ig8YKgawgR3Fb+5fIW/3GXPlrd8qzuRiy/b2QYr45Ir8h/aq1G8uFqUpZMy2nTzLooQYD/k8z/ua8eK3CrJ9/7E0s/pBF9T4jwH/kk9ar5iJb6cIrOcUcONKBXG9uRwnvOvzNwkCvUA/cy07Nq/+NM9BSY9/ivd4SahCKOC1pfM4sFYSycCM6RbHRzZAC+cKL0hDC7mLZumQ4l/RpjvgD3IBeJGIUZdTLGyEBRzfcCX6dNXlw1hBQoJvG4qgrN8CPwq4Rjmpi0oMU0DEI7viPYsdP1QiWQaoAFVMxEZQ5EkQl2YgSLkxBqZSNPiIA5v84Uh/WAkBvBl7AMHzcKOsSPXMuKUdKOGx4WXHHHsRhwY/vr1WzqcIJnxCzJ1ErIDKU+tqtu4ZM2yIFLAd8+DZbnBzcWhY=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dcc9a4db-7c70-4948-5e89-08dd50464826
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Feb 2025 18:01:34.5937 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9XFBUKoka1psUnWEi3QM84WYysXIt/iq8GLYHVBACJv3pAcbJ4kp6uVVYTkRTx2eZjlO2HR/KdPuCT9zrdMpLw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR10MB6097
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-18_08,2025-02-18_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 mlxscore=0 adultscore=0
 spamscore=0 mlxlogscore=999 phishscore=0 suspectscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2501170000
 definitions=main-2502180127
X-Proofpoint-ORIG-GUID: lHW5refwxZKs2B0XheURrpa0mW1Zt9vi
X-Proofpoint-GUID: lHW5refwxZKs2B0XheURrpa0mW1Zt9vi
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

RnJvbTogQiBIb3JuIDxiQGhvcm4udWs+CgpJdCB3YXMgcG9zc2libGUgdG8gaXRlcmF0ZSB0aHJv
dWdoIGdydWJfY3Bpb19maW5kX2ZpbGUoKSB3aXRob3V0CmFsbG9jYXRpbmcgbmFtZSBhbmQgbm90
IHNldHRpbmcgbW9kZSB0byBHUlVCX0FSQ0hFTFBfQVRUUl9FTkQsIHdoaWNoCndvdWxkIGNhdXNl
IHRoZSB1bmluaXRpYWxpemVkIHZhbHVlIGZvciBuYW1lIHRvIGJlIHVzZWQgYXMgYW4gYXJndW1l
bnQKZm9yIGNhbm9uaWNhbGl6ZSgpIGluIGdydWJfYXJjaGVscF9kaXIoKS4KClJlcG9ydGVkLWJ5
OiBCIEhvcm4gPGJAaG9ybi51az4KU2lnbmVkLW9mZi1ieTogQiBIb3JuIDxiQGhvcm4udWs+ClJl
dmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgotLS0KIGdy
dWItY29yZS9mcy90YXIuYyB8IDUgKysrKysKIDEgZmlsZSBjaGFuZ2VkLCA1IGluc2VydGlvbnMo
KykKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvZnMvdGFyLmMgYi9ncnViLWNvcmUvZnMvdGFyLmMK
aW5kZXggYzU1MWVkNmI1Li42NDZiY2U1ZWIgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9mcy90YXIu
YworKysgYi9ncnViLWNvcmUvZnMvdGFyLmMKQEAgLTc4LDYgKzc4LDcgQEAgZ3J1Yl9jcGlvX2Zp
bmRfZmlsZSAoc3RydWN0IGdydWJfYXJjaGVscF9kYXRhICpkYXRhLCBjaGFyICoqbmFtZSwKICAg
aW50IHJlcmVhZCA9IDAsIGhhdmVfbG9uZ25hbWUgPSAwLCBoYXZlX2xvbmdsaW5rID0gMDsKIAog
ICBkYXRhLT5ob2ZzID0gZGF0YS0+bmV4dF9ob2ZzOworICAqbmFtZSA9IE5VTEw7CiAKICAgZm9y
IChyZXJlYWQgPSAwOyByZXJlYWQgPCAzOyByZXJlYWQrKykKICAgICB7CkBAIC0yMDIsNiArMjAz
LDEwIEBAIGdydWJfY3Bpb19maW5kX2ZpbGUgKHN0cnVjdCBncnViX2FyY2hlbHBfZGF0YSAqZGF0
YSwgY2hhciAqKm5hbWUsCiAJfQogICAgICAgcmV0dXJuIEdSVUJfRVJSX05PTkU7CiAgICAgfQor
CisgIGlmICgqbmFtZSA9PSBOVUxMKQorICAgIHJldHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9C
QURfRlMsICJpbnZhbGlkIHRhciBhcmNoaXZlIik7CisKICAgcmV0dXJuIEdSVUJfRVJSX05PTkU7
CiB9CiAKLS0gCjIuMTEuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRw
czovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
