Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D1A30C2BA15
	for <grub-devel@archiver.kernel.org>; Wed, 19 Jun 2024 14:05:31 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sJvvx-0004zy-QL; Wed, 19 Jun 2024 10:05:10 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1sJvvu-0004zV-Pu
 for grub-devel@gnu.org; Wed, 19 Jun 2024 10:05:07 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1sJvvr-0005Ty-Vy
 for grub-devel@gnu.org; Wed, 19 Jun 2024 10:05:06 -0400
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 45JDZ75C031291;
 Wed, 19 Jun 2024 14:04:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 date:from:to:cc:subject:message-id:references:content-type
 :in-reply-to:mime-version; s=corp-2023-11-20; bh=3wgdj2Yc5bT/8/c
 x0hRPgwWhHAob5F5LWw+N7JAn1zc=; b=Q/cEVbakKW9E+XWsrbHoqdQgMVS6tIv
 yXcZdF5WouWgq4u5YXFeE7WX4Lhcvrbr3v+PnA28I5yZ/rF1YR9yj5VMhDeOr9Bt
 Y5Gryh9DOK5QfBQgcYA+Rvyv022tNX9qxkWme4gSDMtMco2nsQs1DAe4A8V7ocHj
 YrDglSmo9+wcbkAQJG48ozEBdpOkPz1pi645f4oJxLpoyRR7wj/0YFaselyegYj4
 aTfvy4bZSeWQvPoQe1DzdtzTMZiAxZr6smwvx6J7Q0HU7elGRep3uzicx4dk/LWn
 h95tjZLf9ANaqxTVXTYqSO79I3KwXMvHwZX7RmPfPxCWSNAQtVtyLXA==
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3yuja01a6v-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 19 Jun 2024 14:04:58 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 45JCxFtm034815; Wed, 19 Jun 2024 14:04:57 GMT
Received: from nam04-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam04lp2040.outbound.protection.outlook.com [104.47.73.40])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 3ys1d9kmym-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 19 Jun 2024 14:04:57 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=Se9BswSqJpmBINomtaMFOGp+vMiFSy1I1eYkRxizj98bK73wAJ5gGkktoia8b6wHEZp3bsT0JmqEuwbjchZycSp3BIYmTrvkxB4033ymU7svVamOhXY74tcnsw3XLSGO6YSYiGa0r4SIralq9IACH/F76gCNa/1tfGjsPVZl9NSgBz47KBBGCCWzQlaUcKAC9n1Km/Ng8pASnw84HIGtG9WiqodR2LS8ufviEe9q8DB3SdgaSgKbH1YTnVUz7JpnYN9PJ/LP9NeTKYJ4fc9VzbhOo+IZJF6nWypPQ2XF9bZAWOqlfTapErFFBLvBGr+PKXcw02mwgF4FE2Z/qQw/Tg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3wgdj2Yc5bT/8/cx0hRPgwWhHAob5F5LWw+N7JAn1zc=;
 b=Z7Fl74sq/RjO3tVpupwrCl6QyIL0Q9Og3XAAz7C00Ggh6g9rElkqlGZg8o6KTfCiDR8efbKpItivpeuy1WvmqBXXu3PDrR621GAeA3XXV3f8r01hoGWrAz+pfRbIb2G3s+H60Umjc4NtQi2zkyiZ7vTN9WdwOonDn6kaclXxJll95rNqLufIw996+hHsK8f+tGaxSdL7zHnc7kfuvtU9d2XXZCtmqcBGdcHytUj3qlWWah8L6fkNnjtvGBeKusrol6ChyqJoTpdgBHyfmKdLLeWbLb+xhlXxP/2mpxIk1qiZga4vAU9Cpz6xUrePrm2brTZE9xkfHNlSh6sY+EI/gQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3wgdj2Yc5bT/8/cx0hRPgwWhHAob5F5LWw+N7JAn1zc=;
 b=SWFBfWWydJNUa6Vln4efbUpJs8S7RxS4JNo5+bffBxzupjKlkLFGVsiw3VRrD36sf5A8Q+0MfUijNbjWq+uK5dkzkw1hecwYQxjOfDNGo+4k2BR/ScTxx5cikmh8CmcGjEnVspd5YhesDSZFE/m9AWOiK85bENGRMASVfd2GWks=
Received: from LV8PR10MB7920.namprd10.prod.outlook.com (2603:10b6:408:1fd::10)
 by SA2PR10MB4473.namprd10.prod.outlook.com (2603:10b6:806:11f::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.7677.31; Wed, 19 Jun
 2024 14:04:54 +0000
Received: from LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::c7d2:7ee3:c9c8:296e]) by LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::c7d2:7ee3:c9c8:296e%4]) with mapi id 15.20.7677.030; Wed, 19 Jun 2024
 14:04:54 +0000
Date: Wed, 19 Jun 2024 16:04:47 +0200
To: Gary Lin <glin@suse.com>
Subject: Re: [PATCH v17 10/20] tpm2: Add TPM Software Stack (TSS)
Message-ID: <ZnLlf47yM8b9r+1B@tomti.i.net-space.pl>
References: <20240614064553.21614-1-glin@suse.com>
 <20240614064553.21614-11-glin@suse.com>
 <ZnGL24nkyEPTBRNI@tomti.i.net-space.pl>
 <20240619064113.aor5ubaibsgdj23s@GaryLaptop>
Content-Disposition: inline
In-Reply-To: <20240619064113.aor5ubaibsgdj23s@GaryLaptop>
X-ClientProxiedBy: WA1P291CA0019.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:19::23) To LV8PR10MB7920.namprd10.prod.outlook.com
 (2603:10b6:408:1fd::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR10MB7920:EE_|SA2PR10MB4473:EE_
X-MS-Office365-Filtering-Correlation-Id: dd761d5e-b3be-4dac-5696-08dc9068cb42
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230037|1800799021|366013|7416011|376011;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?YjwXa3DBsIHC0pckOn3p880v9B6Tj7NzCNcaXSj7AQCzNUVB0Tyl2yhGCT33?=
 =?us-ascii?Q?BYQQRc5C92gNKuSppAutjEAXNe5Ibq69TTyZP3WYLiZ8TVGjhcFsS6Inikqb?=
 =?us-ascii?Q?/0zWksezlM/Kvki6CTOsohgyNoizgUaMBxMZel8ylRqVN2EbHxWYMj8UJ4Xy?=
 =?us-ascii?Q?xi+sJvWhFiPC1bV9BRfaCK+HRRGrqUf5L5CYLnCp4rmt/v+g/5GQSfFMEPuo?=
 =?us-ascii?Q?W89fVictjrWFnm6y82ngTZxXIEoW7ynALLLCx9TpvtXUR4/bZGsHpI/af9nq?=
 =?us-ascii?Q?TcGuMNka4mxB+gcaggSHS+ZkNd0SwnYM+vfMem9+1NYWTrkowdi9Yw0YEour?=
 =?us-ascii?Q?BV/e8b7sPMOvblAYpap+h3ow654PJcVhjHr+NEZxc9I8b9NYmZ8gjXOM88FK?=
 =?us-ascii?Q?lT0QzESbQwsBwKI3u4lZIHrSTy2P/pkhsqVOppRgY6IH1geYvNVUvQIDiZvE?=
 =?us-ascii?Q?v5/uaY9++ABdJA0/a0uI2syGTakhE9KS69jpM6lPJ/jPC07eWn68jmRqIv+l?=
 =?us-ascii?Q?2heqYmPHbC975xGU8JMvu6ICOG3ztLW546Zla5Okhh9BA9EPVXrDh7dpo77v?=
 =?us-ascii?Q?q0LPDXySkIlEWfgL6BiPLVwlgkVrpVfauDnF3ai+7ZapVRMK/WBVsrGS+REH?=
 =?us-ascii?Q?gX9uiKWiOANkWXHjupTvPxwa5BR6o/cckT1ktCq9AiraFGm87ILwMrBfnm4F?=
 =?us-ascii?Q?wy6MhJcLYGU0XTRmtv/MPRExF2noGyp3kVQtRPGcxyCeJ/28HyG+Wl+UJK5m?=
 =?us-ascii?Q?MKUOymEw9r7LT15dS/jVsjD7lAGuJVnwJA18E48Gej7M9NDRrhMtS1Xnrscc?=
 =?us-ascii?Q?oUOr128R8gg4BKK99gWqgwnca8xzCVc0d2rJvVD8axVeN+zJGgmHUTmRdySq?=
 =?us-ascii?Q?jPkujVxVXiqi2CUgk/xVYjtD9HLk/M4ueCsgZrxQosaWpyma4+c3wtLFvfH6?=
 =?us-ascii?Q?FSuJqbzeHiD6oKEIUxhxvb5K4ql/C4Pfbo+j7Hw+aA+ZQjPO1Ac6D0jOExva?=
 =?us-ascii?Q?VLXdJ+T4R2V5nNiMMDUK/qRrqaeR69xH29E0i0xNESNUKeIzBKp7GQaOzLiZ?=
 =?us-ascii?Q?Y8A3WKkp5JPOteFsj+Y/4IkeU047LuakrUOFFVAvUnX6bZX/wZLrfCQbFLrs?=
 =?us-ascii?Q?uhihmPMbcAOWLXbN/aHTAZcPUbeIGNwrjn2DAqevzIgYkNsUcp187Mgl7OoU?=
 =?us-ascii?Q?GkC8TO1CKdj82rWhdyYqFcXMahHBiOLd6MyC5lJz0eay9a9avGyfsdZ15Ure?=
 =?us-ascii?Q?9mwQufcTmv+HYpzLMi0wdyXNYqk80MEOYRdRVQHZHA=3D=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8PR10MB7920.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230037)(1800799021)(366013)(7416011)(376011); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?NgX5ZgOugH6wO+nid+rvYdLfIk56R8opkuSoA0c0BoawnlkTLTCPlHfU9KeZ?=
 =?us-ascii?Q?kDy1dpdztdCk/WiVqaDaxD0ly6dRPQ+IJJdXZWp6HjF1Smoi8krEimbo8BI2?=
 =?us-ascii?Q?vDxHbNzZBj/czlPaOrfG61X2T4tsvHxJKYhBg/DWGJk4a5qN6UJXsxNkl90O?=
 =?us-ascii?Q?tjySS075BKKm4V9DXo6h/4P68swd1UVh7qxG+6W6Qx7plR47RB0Dy1TNPmdf?=
 =?us-ascii?Q?eetf/LlabY8gfrv3SismXYqbn13rOSrEt/xSDHshkPA+VZWtpcaHEYSb/pRC?=
 =?us-ascii?Q?G1iwqQcgad0p5xpjJGiHfE1uBFhT491lMkAUl2hdg6ZR/ErS2H4ly9F1Upsh?=
 =?us-ascii?Q?SVq1dDmxHagjtDeDTHwBZe9Fc92U/EJI0QVfET64o2zId8MYGx+NzotXN6fP?=
 =?us-ascii?Q?nkX5appJ5gpkaC8l/p4MvCrD8Y47vHqeQtldejH/ACZ/yLp8TLp3nuWO5GUj?=
 =?us-ascii?Q?qsFOc0tbE7Zr78NeNC26GlGFVQnvdKCXP3JTkIqSt3PXGEYJmcficik+bYXR?=
 =?us-ascii?Q?I8dw7k5y9pCUgaDgC6VqscCKuXFh88HQP4KzNCaeSgg36G6l0zqZeyRKkS7Y?=
 =?us-ascii?Q?Ax3YV6aammSvQOQqVfVdAlfJOYtE+6NtXoeVp0TD0K7R1pMIN/2GGvHgToec?=
 =?us-ascii?Q?fV9sGqiykXIubrXi/JQRnPMYZjr4MKMPxw0qReLyyZ/cnB7vD8HwuePB8L+T?=
 =?us-ascii?Q?QhSRZQr4/Stkp7xgqbOloG5fQA9uI64lFPjGXduXmGt68EYazh3+K4Pyu2YX?=
 =?us-ascii?Q?ZxjJVD9BnWqK+BCl4Ve3embEUzFL9acJspo0M1l9c7yFqFvA+mxxFvf16zSv?=
 =?us-ascii?Q?zhJXgyVoIzTIad+k097cTKeLOqqYyI6oY99s4yW+VGnbARoy8XPgwB89Sij3?=
 =?us-ascii?Q?EqGMIlKxyNAbGQt1F00DOroXpsD/hSTNevIe8TntiQo7xusBJeh3oFHK9RIK?=
 =?us-ascii?Q?l2fwF0vNvgGmc5E83CRc5lGougCKiX4ZsEPXTlD7C+F4n6kZ49xLA4xtOzMk?=
 =?us-ascii?Q?84+2+1tCny029SDlTfj+n/BtIpRxJ2Vua+q4Eb5epT+zNDDLpzxoD8ckY4Mi?=
 =?us-ascii?Q?EvTF8qM9jPOfms0bKmp9DDza0BXyeu7RXKZ0Ifpq7OlAAdSVLxRuDAVE3TEf?=
 =?us-ascii?Q?dpZwXXBwVPWFLXnJgBeJgv6m1os4V1nzdYRwdRQcm9mCxDtNeCERjOUzFWty?=
 =?us-ascii?Q?u8JOH9baQY872EbNZp0wPb+yTEgdHhj3rPtoKNK0pEHEKCIYXfDGHSCd5Gch?=
 =?us-ascii?Q?kh9Ha80x1eNPOq2+FQ0gSlvQvGO6FPx/PProvP8o9ZOdI6tSBe6bQQmtBURf?=
 =?us-ascii?Q?tJHY4N8Wg3DeC3hVpXXw3Tjk8LIsDKRrkDbdEuHReUaDAKyq2FJES0hBd6a4?=
 =?us-ascii?Q?Cy9rMamZJZNP1Jvpl01jRU8i9oyOmEYRMlY4ecRU0T9jbsxeUOHGuPf3Nz1I?=
 =?us-ascii?Q?7U//+bNT5Fhka2xan1+TO5NX4rzpcMkd2Pk6XB7yyEyr7CNEq4xxwrLwPMwo?=
 =?us-ascii?Q?oZBlA7Bf3I9xe2RA7SW7tOU4g6ngGUi1JoIQf+mAlENffFilf3hYLh8Ko1ax?=
 =?us-ascii?Q?Gsh7K3WOvzhl6+4eTCkBUMkinigvCQOiSUcOrWo5?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: CCSRdIeLXulvrXjsOGnmaQC6BDPK36Fsoiu7bB/vx3LinM1aue5GURp/lyLLfh4lvFhYdSTnhHU0h9WbXenQ5tqBeDKAW/kRLgMJu28axA9jv215DAp+w8z7Z7OjHxrjcLsbpNqxS5lcwCWhktTihlCslVDkXrEDr2uNh/qDcpnE8MpaWKkbU5QrBTehg0rfBD0biVoINqB3ZH3MDnEBMJmxgU97KBP3zLu/oJn/P9//m2LnDLr/2FJItLtYhk8cecJfWsnyKBlQDzMMOfZsqcNlS9fj2LlArrA6TljD320bKJtXRjwXN5dziMta8EjuMQttU/rA0Cg3z0zlTG9VsN9IgwQ8M+4Tmx7LlPrI0UBM4dwmUjlKkGs4byD+eIWs3ZW22zMfjiGHbTmI1LfpsXNJ/z4lrUrgoT0lAD7v642zdTxzYxiYBIUe04PCa1/GSHMsKIhv1iFS4BD3qhSkJYbnDq0q1MNMCKzDPR/BJgl2jblh8gW7cXVWjKdxlJBUvGOV6dTmhElKyEBkvGTMT0tHCizQBTZgKJZ/Jp8/giqagSoGZv0eMgTvFw/ORaekqLib5XMQ31A8MGrPY7JLs87/5XKC15MMNXPzDqVMp1Y=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dd761d5e-b3be-4dac-5696-08dc9068cb42
X-MS-Exchange-CrossTenant-AuthSource: LV8PR10MB7920.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 19 Jun 2024 14:04:54.2316 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: o9wCU/TGfG/sBegPttknd7zVEviDhW6jB0aqe40o6nOqmmFvvfFtwOB5FvoUrhB4UQCsLZIM2tVBdrzP2iON9w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR10MB4473
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1039,Hydra:6.0.680,FMLib:17.12.28.16
 definitions=2024-06-19_02,2024-06-19_01,2024-05-17_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 suspectscore=0
 malwarescore=0 phishscore=0 spamscore=0 mlxscore=0 adultscore=0
 bulkscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2405010000 definitions=main-2406190105
X-Proofpoint-ORIG-GUID: gfJbE_c3WAKC2Oz-BRssHruSGWbH3-90
X-Proofpoint-GUID: gfJbE_c3WAKC2Oz-BRssHruSGWbH3-90
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
 The development of GNU GRUB <grub-devel@gnu.org>,
 Hernan Gatta <hegatta@linux.microsoft.com>, Daniel Axtens <dja@axtens.net>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gV2VkLCBKdW4gMTksIDIwMjQgYXQgMDI6NDE6MTNQTSArMDgwMCwgR2FyeSBMaW4gd3JvdGU6
Cj4gT24gVHVlLCBKdW4gMTgsIDIwMjQgYXQgMDM6MzA6MDNQTSArMDIwMCwgRGFuaWVsIEtpcGVy
IHdyb3RlOgo+ID4gT24gRnJpLCBKdW4gMTQsIDIwMjQgYXQgMDI6NDU6NDNQTSArMDgwMCwgR2Fy
eSBMaW4gd3JvdGU6Cj4gPiA+IEZyb206IEhlcm5hbiBHYXR0YSA8aGVnYXR0YUBsaW51eC5taWNy
b3NvZnQuY29tPgo+ID4gPgo+ID4gPiBBIFRydXN0ZWQgUGxhdGZvcm0gTW9kdWxlIChUUE0pIFNv
ZnR3YXJlIFN0YWNrIChUU1MpIHByb3ZpZGVzIGxvZ2ljIHRvCj4gPiA+IGNvbXBvc2UgYW5kIHN1
Ym1pdCBUUE0gY29tbWFuZHMgYW5kIHBhcnNlIHJlcG9uc2VzLgo+ID4gPgo+ID4gPiBBIGxpbWl0
ZWQgbnVtYmVyIG9mIFRQTSBjb21tYW5kcyBtYXkgYmUgYWNjZXNzZWQgdmlhIHRoZSBFRkkgVENH
Mgo+ID4gPiBwcm90b2NvbC4gVGhpcyBwcm90b2NvbCBleHBvc2VzIGZ1bmN0aW9uYWxpdHkgdGhh
dCBpcyBwcmltYXJpbHkgZ2VhcmVkCj4gPiA+IHRvd2FyZCBUUE0gdXNhZ2Ugd2l0aGluIHRoZSBj
b250ZXh0IG9mIFNlY3VyZSBCb290LiBGb3IgYWxsIG90aGVyIFRQTQo+ID4gPiBjb21tYW5kcywg
aG93ZXZlciwgc3VjaCBhcyBzZWFsaW5nIGFuZCB1bnNlYWxpbmcsIHRoaXMgcHJvdG9jb2wgZG9l
cyBub3QKPiA+ID4gcHJvdmlkZSBhbnkgaGVscCwgd2l0aCB0aGUgZXhjZXB0aW9uIG9mIHBhc3N0
aHJvdWdoIGNvbW1hbmQgc3VibWlzc2lvbi4KPiA+ID4KPiA+ID4gVGhlIFN1Ym1pdENvbW1hbmQg
bWV0aG9kIGFsbG93cyBhIGNhbGxlciB0byBzZW5kIHJhdyBjb21tYW5kcyB0byB0aGUKPiA+ID4g
c3lzdGVtJ3MgVFBNIGFuZCB0byByZWNlaXZlIHRoZSBjb3JyZXNwb25kaW5nIHJlc3BvbnNlLiBU
aGVzZQo+ID4gPiBjb21tYW5kL3Jlc3BvbnNlIHBhaXJzIGFyZSBmb3JtYXR0ZWQgdXNpbmcgdGhl
IFRQTSB3aXJlIHByb3RvY29sLiBUbwo+ID4gPiBjb25zdHJ1Y3QgY29tbWFuZHMgaW4gdGhpcyB3
YXksIGFuZCB0byBwYXJzZSB0aGUgVFBNJ3MgcmVzcG9uc2UsIGl0IGlzCj4gPiA+IG5lY2Vzc2Fy
eSB0bywgZmlyc3QsIHBvc3Nlc3Mga25vd2xlZGdlIG9mIHRoZSB2YXJpb3VzIFRQTSBzdHJ1Y3R1
cmVzLCBhbmQsCj4gPiA+IHNlY29uZCwgb2YgdGhlIFRQTSB3aXJlIHByb3RvY29sIGl0c2VsZi4K
PiA+ID4KPiA+ID4gQXMgc3VjaCwgdGhpcyBwYXRjaCBpbmNsdWRlcyBhIHNldCBvZiBoZWFkZXIg
ZmlsZXMgdGhhdCBkZWZpbmUgdGhlCj4gPiA+IG5lY2Vzc2FyeSBUUE0gc3RydWN0dXJlcyBhbmQg
VFNTIGZ1bmN0aW9ucywgaW1wbGVtZW50YXRpb25zIG9mIHZhcmlvdXMKPiA+ID4gVFBNMl8qIGZ1
bmN0aW9ucyAoaW52ZW50b3JpZWQgYmVsb3cpLCBhbmQgbG9naWMgdG8gd3JpdGUgYW5kIHJlYWQg
Y29tbWFuZAo+ID4gPiBhbmQgcmVzcG9uc2UgYnVmZmVycywgcmVzcGVjdGl2ZWx5LCB1c2luZyB0
aGUgVFBNIHdpcmUgcHJvdG9jb2wuCj4gPiA+Cj4gPiA+IEZ1bmN0aW9uczogVFBNMl9DcmVhdGUs
IFRQTTJfQ3JlYXRlUHJpbWFyeSwgVFBNMl9FdmljdENvbnRyb2wsCj4gPiA+IFRQTTJfRmx1c2hD
b250ZXh0LCBUUE0yX0xvYWQsIFRQTTJfUENSX1JlYWQsIFRQTTJfUG9saWN5R2V0RGlnZXN0LAo+
ID4gPiBUUE0yX1BvbGljeVBDUiwgVFBNMl9SZWFkUHVibGljLCBUUE0yX1N0YXJ0QXV0aFNlc3Np
b24sIFRQTTJfVW5zZWFsLAo+ID4gPiBUUE0yX0xvYWRFeHRlcm5hbCwgVFBNMl9IYXNoLCBUUE0y
X1ZlcmlmeVNpZ25hdHVyZSwKPiA+ID4gVFBNMl9Qb2xpY3lBdXRob3JpemUsIFRQTTJfVGVzdFBh
cm1zCj4gPiA+Cj4gPiA+IFNpZ25lZC1vZmYtYnk6IEhlcm5hbiBHYXR0YSA8aGVnYXR0YUBsaW51
eC5taWNyb3NvZnQuY29tPgo+ID4gPiBTaWduZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNl
LmNvbT4KPiA+ID4gUmV2aWV3ZWQtYnk6IFN0ZWZhbiBCZXJnZXIgPHN0ZWZhbmJAbGludXguaWJt
LmNvbT4KPiA+ID4gLS0tCj4gPiA+ICBncnViLWNvcmUvdHBtMi9idWZmZXIuYyAgICAgICAgICAg
ICAgICB8ICAxNDUgKysrCj4gPiA+ICBncnViLWNvcmUvdHBtMi9tdS5jICAgICAgICAgICAgICAg
ICAgICB8IDExNjggKysrKysrKysrKysrKysrKysrKysrKysrCj4gPiA+ICBncnViLWNvcmUvdHBt
Mi90Y2cyLmMgICAgICAgICAgICAgICAgICB8ICAxNDMgKysrCj4gPiA+ICBncnViLWNvcmUvdHBt
Mi90cG0yLmMgICAgICAgICAgICAgICAgICB8IDEwNDggKysrKysrKysrKysrKysrKysrKysrCj4g
PiA+ICBpbmNsdWRlL2dydWIvdHBtMi9idWZmZXIuaCAgICAgICAgICAgICB8ICAgNjUgKysKPiA+
ID4gIGluY2x1ZGUvZ3J1Yi90cG0yL2ludGVybmFsL2Z1bmN0aW9ucy5oIHwgIDE1NiArKysrCj4g
PiA+ICBpbmNsdWRlL2dydWIvdHBtMi9pbnRlcm5hbC9zdHJ1Y3RzLmggICB8ICA3NjggKysrKysr
KysrKysrKysrKwo+ID4gPiAgaW5jbHVkZS9ncnViL3RwbTIvaW50ZXJuYWwvdHlwZXMuaCAgICAg
fCAgNDAzICsrKysrKysrCj4gPiA+ICBpbmNsdWRlL2dydWIvdHBtMi9tdS5oICAgICAgICAgICAg
ICAgICB8ICAzOTYgKysrKysrKysKPiA+ID4gIGluY2x1ZGUvZ3J1Yi90cG0yL3RjZzIuaCAgICAg
ICAgICAgICAgIHwgICAzNCArCj4gPiA+ICBpbmNsdWRlL2dydWIvdHBtMi90cG0yLmggICAgICAg
ICAgICAgICB8ICAgMzQgKwo+ID4gPiAgMTEgZmlsZXMgY2hhbmdlZCwgNDM2MCBpbnNlcnRpb25z
KCspCj4gPiA+ICBjcmVhdGUgbW9kZSAxMDA2NDQgZ3J1Yi1jb3JlL3RwbTIvYnVmZmVyLmMKPiA+
ID4gIGNyZWF0ZSBtb2RlIDEwMDY0NCBncnViLWNvcmUvdHBtMi9tdS5jCj4gPiA+ICBjcmVhdGUg
bW9kZSAxMDA2NDQgZ3J1Yi1jb3JlL3RwbTIvdGNnMi5jCj4gPiA+ICBjcmVhdGUgbW9kZSAxMDA2
NDQgZ3J1Yi1jb3JlL3RwbTIvdHBtMi5jCj4gPiA+ICBjcmVhdGUgbW9kZSAxMDA2NDQgaW5jbHVk
ZS9ncnViL3RwbTIvYnVmZmVyLmgKPiA+ID4gIGNyZWF0ZSBtb2RlIDEwMDY0NCBpbmNsdWRlL2dy
dWIvdHBtMi9pbnRlcm5hbC9mdW5jdGlvbnMuaAo+ID4gPiAgY3JlYXRlIG1vZGUgMTAwNjQ0IGlu
Y2x1ZGUvZ3J1Yi90cG0yL2ludGVybmFsL3N0cnVjdHMuaAo+ID4gPiAgY3JlYXRlIG1vZGUgMTAw
NjQ0IGluY2x1ZGUvZ3J1Yi90cG0yL2ludGVybmFsL3R5cGVzLmgKPiA+ID4gIGNyZWF0ZSBtb2Rl
IDEwMDY0NCBpbmNsdWRlL2dydWIvdHBtMi9tdS5oCj4gPiA+ICBjcmVhdGUgbW9kZSAxMDA2NDQg
aW5jbHVkZS9ncnViL3RwbTIvdGNnMi5oCj4gPiA+ICBjcmVhdGUgbW9kZSAxMDA2NDQgaW5jbHVk
ZS9ncnViL3RwbTIvdHBtMi5oCj4gPiA+Cj4gPiA+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvdHBt
Mi9idWZmZXIuYyBiL2dydWItY29yZS90cG0yL2J1ZmZlci5jCj4gPiA+IG5ldyBmaWxlIG1vZGUg
MTAwNjQ0Cj4gPiA+IGluZGV4IDAwMDAwMDAwMC4uY2I5ZjI5NDk3Cj4gPiA+IC0tLSAvZGV2L251
bGwKPiA+ID4gKysrIGIvZ3J1Yi1jb3JlL3RwbTIvYnVmZmVyLmMKPiA+Cj4gPiBJIHRoaW5rIHRo
aXMgdG9nZXRoZXIgd2l0aCBvdGhlciBUUE0yIGRyaXZlciBmaWxlcyBzaG91bGQgZ28gdG8gdGhl
Cj4gPiBncnViLWNvcmUvY29tbWFuZHMvZWZpL3RwbTIgZGlyZWN0b3J5Lgo+ID4KPiBUaGUgVFBN
MiBzdGFjayBpcyBub3QgRUZJIG9ubHkuIFRoZSBvbmx5IEVGSSByZWxhdGVkIGNvZGUgaXMgaW4K
CkFoLCByaWdodC4uLiBUaGVuIEkgdGhpbmsgd2Ugc2hvdWxkIGhhdmUgdHdvIEdSVUIgbW9kdWxl
cy4gT25lIFRQTTIKZ2VuZXJpYyBhbmQgb25lIHN0cmljdGx5IEVGSSB3aGljaCBkZXBlbmRzIG9u
IGdlbmVyaWMgb25lLgoKPiBncnViLWNvcmUvdHBtMi90Y2cyLmMgd2hpY2ggbWFpbmx5IGltcGxl
bWVudHMgaG93IHRoZSBUUE0yIGNvbW1hbmRzIHRvCj4gYmUgc3VibWl0dGVkLiBJJ2QgcHJvcG9z
ZSB0byBtb3ZlIHRoZW0gdG8gZ3J1Yi1jb3JlL2NvbW1hbmRzL3RwbTIgYW5kCj4gcmVuYW1lIHRj
ZzIuYyB0byB0Y2cyLWVmaS5jLgoKT25lIHNob3VsZCBsYW5kIGluIHRoZSBncnViLWNvcmUvY29t
bWFuZHMvdHNzMiBkaXJlY3RvcnkgYW5kIGFub3RoZXIgaW4KdGhlIGdydWItY29yZS9jb21tYW5k
cy9lZmkgb3IgZ3J1Yi1jb3JlL2NvbW1hbmRzL2VmaS90bXAyIGlmIG5lZWRlZC4KClsuLi5dCgo+
ID4gPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL3RwbTIvbXUuYyBiL2dydWItY29yZS90cG0yL211
LmMKPiA+ID4gbmV3IGZpbGUgbW9kZSAxMDA2NDQKPiA+ID4gaW5kZXggMDAwMDAwMDAwLi4xMGVk
NzFjMDQKPiA+ID4gLS0tIC9kZXYvbnVsbAo+ID4gPiArKysgYi9ncnViLWNvcmUvdHBtMi9tdS5j
Cj4gPgo+ID4gSSBjYW4gaW1hZ2luZSB3aGVyZSBpdCBjb21lcyBmcm9tIGJ1dCBJIHRoaW5rIGl0
IHNob3VsZCBiZSBlZmkuYyBpbnN0ZWFkCj4gPiBvZiBtdS5jLgo+ID4KPiBObywgaXQncyBub3Qg
ZnJvbSB0aGUgTVUgZmlybXdhcmUgYnV0IHN0YW5kcyBmb3IgTWFyc2hhbC9Vbm1hcnNoYWwuCj4g
VGhlIHNpbWlsYXIgbmFtaW5nIHBvbGljeSBmcm9tIHRwbTItdHNzOgo+Cj4gaHR0cHM6Ly9naXRo
dWIuY29tL3RwbTItc29mdHdhcmUvdHBtMi10c3MvYmxvYi9tYXN0ZXIvaW5jbHVkZS90c3MyL3Rz
czJfbXUuaAoKVGhlbiBJIHdvdWxkIHJlbmFtZSBtdS5jIGZpbGUgdG8gdHNzMl9tdS5jIGFuZCBy
ZXBsYWNlICJfdHBtMl9tdV8iCndpdGggIl9Uc3MyX01VXyIgaW4gZnVuY3Rpb24gbmFtZXMuCgo+
ID4gPiBAQCAtMCwwICsxLDExNjggQEAKPiA+ID4gKy8qCj4gPiA+ICsgKiAgR1JVQiAgLS0gIEdS
YW5kIFVuaWZpZWQgQm9vdGxvYWRlcgo+ID4gPiArICogIENvcHlyaWdodCAoQykgMjAyMiBNaWNy
b3NvZnQgQ29ycG9yYXRpb24KPiA+ID4gKyAqCj4gPiA+ICsgKiAgR1JVQiBpcyBmcmVlIHNvZnR3
YXJlOiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5Cj4gPiA+ICsgKiAgaXQg
dW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBhcyBwdWJs
aXNoZWQgYnkKPiA+ID4gKyAqICB0aGUgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBlaXRoZXIg
dmVyc2lvbiAzIG9mIHRoZSBMaWNlbnNlLCBvcgo+ID4gPiArICogIChhdCB5b3VyIG9wdGlvbikg
YW55IGxhdGVyIHZlcnNpb24uCj4gPiA+ICsgKgo+ID4gPiArICogIEdSVUIgaXMgZGlzdHJpYnV0
ZWQgaW4gdGhlIGhvcGUgdGhhdCBpdCB3aWxsIGJlIHVzZWZ1bCwKPiA+ID4gKyAqICBidXQgV0lU
SE9VVCBBTlkgV0FSUkFOVFk7IHdpdGhvdXQgZXZlbiB0aGUgaW1wbGllZCB3YXJyYW50eSBvZgo+
ID4gPiArICogIE1FUkNIQU5UQUJJTElUWSBvciBGSVRORVNTIEZPUiBBIFBBUlRJQ1VMQVIgUFVS
UE9TRS4gIFNlZSB0aGUKPiA+ID4gKyAqICBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBmb3Ig
bW9yZSBkZXRhaWxzLgo+ID4gPiArICoKPiA+ID4gKyAqICBZb3Ugc2hvdWxkIGhhdmUgcmVjZWl2
ZWQgYSBjb3B5IG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZQo+ID4gPiArICogIGFs
b25nIHdpdGggR1JVQi4gIElmIG5vdCwgc2VlIDxodHRwOi8vd3d3LmdudS5vcmcvbGljZW5zZXMv
Pi4KPiA+ID4gKyAqLwo+ID4gPiArCj4gPiA+ICsjaW5jbHVkZSA8Z3J1Yi9taXNjLmg+Cj4gPiA+
ICsjaW5jbHVkZSA8Z3J1Yi90cG0yL211Lmg+Cj4gPiA+ICsKPiA+ID4gK3ZvaWQKPiA+ID4gK2dy
dWJfdHBtMl9tdV9UUE1TX0FVVEhfQ09NTUFORF9NYXJzaGFsIChncnViX3RwbTJfYnVmZmVyX3Qg
YnVmZmVyLAo+ID4gPiArCQkJCQljb25zdCBUUE1TX0FVVEhfQ09NTUFORCogYXV0aENvbW1hbmQp
Cj4gPgo+ID4gcy9ncnViX3RwbTJfbXVfVFBNU19BVVRIX0NPTU1BTkRfTWFyc2hhbC9ncnViX2Vm
aV90cG0yX1RQTVNfQVVUSF9DT01NQU5EX01hcnNoYWwvCj4gPgo+ID4gSSB3b3VsZCBjaGFuZ2Ug
ImdydWJfdHBtMl9tdV8iIHByZWZpeCB0byAiZ3J1Yl9lZmlfdHBtMl8iIGV2ZXJ5d2hlcmUuCj4g
Pgo+IEFzIG1lbnRpb25lZCBhYm92ZSwgaXQncyBub3QgRUZJIHJlbGF0ZWQsIHNvIHRoZSByZW5h
bWluZyBpcyBub3QKPiBuZWNlc3NhcnkuCgpQbGVhc2UgbG9vayBhYm92ZS4uLgoKRGFuaWVsCgpf
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVs
IG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21h
aWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
