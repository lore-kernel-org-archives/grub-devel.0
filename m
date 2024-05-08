Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6AC0FC04FFE
	for <grub-devel@archiver.kernel.org>; Wed,  8 May 2024 15:49:11 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s4jXA-00068Z-Jk; Wed, 08 May 2024 11:48:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1s4jX9-00068R-OG
 for grub-devel@gnu.org; Wed, 08 May 2024 11:48:43 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1s4jX6-0003pW-S6
 for grub-devel@gnu.org; Wed, 08 May 2024 11:48:43 -0400
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 448CPeTu027867; Wed, 8 May 2024 15:48:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2023-11-20;
 bh=ONMy4C61fK/Kitel9WJRiZ1UyT0kQHNf5bqYDlaW63Y=;
 b=WhlvyR7hBNPfa7K4fvivlzICmG5xznXq8Q1+DfRimaERbHV0aExELZHLIDM9Ad8WBxbA
 Hu3jRVYpB7wkfRXaYFPWzKeKAb2id+SpUV/bYohvYsPgaUp7O5RYZVozAUTdToqb/c41
 Ifz0Zr4mRQOn0qdQIcKV6XkJc3Rs0cO5uwj9pn1W2DrF+8plqJI22GuwSg1sRN6myWDK
 3d7OVaOSkPhWGQif/6Ifnhl7BCNYJcoqyMjxWynuY1gSt1tV+3Eh9k5ItHoIIb8vbh9W
 bWTJr4jvD+dZx06ZxvJLtTeNwnVW8cRcuQCIOmlFBgcFbh5+FS22anlzP12VHf1rr4ho rA== 
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3xysg2j40g-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 08 May 2024 15:48:23 +0000
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 448FasKj020171; Wed, 8 May 2024 15:48:22 GMT
Received: from nam11-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam11lp2173.outbound.protection.outlook.com [104.47.58.173])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3xysfm8csp-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 08 May 2024 15:48:22 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=oSm1LGvTJ75xC58z8vb5CL57xleFNF/hkq9JaEQxGh9dOvNG/wyKTTqAClJhsNpPEWbXC5+GKqIbXFpujxUS/umKi+cLvWtSbKgy/PVi+d9HGdSxkq69xuWGhPFqYT9A7uI2vcjp6ztSOJEq+RF4pWxDbSHn5HxSKspGAvegCxnTBHbsdI3nSP4tYVAlAm195C8iMTjHwi/81SSCZhOOc8qsBvcH+LF/gWlDILAmU2/JpTEJMDQFCU1S+xJbwR1y6eARowlF9cuRHG+Okw7LFZZPyPqvhbaj97nfeRcShDv+zTbctwKpdxgXTrH2w3ibrw0NysfeKHiavKTWBvfXDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ONMy4C61fK/Kitel9WJRiZ1UyT0kQHNf5bqYDlaW63Y=;
 b=Rh91sNDLWinR89TKiYh21A11YKjVxA0WgChruc4oOhzyYr2RSGNs93YFJFfga+naCHzvVZ4lQA2uC1WnognZv8IHF+J33lVmzvMSdhYmEHyb9sCm+j44r09Cjio6Ww8mo0x345TW/6yWZoki2v8QNlIg3Y2J0H7ND473Gr4k2/Hv6viBoYTsNyhr84PjPj9I4U5SIFIqqug2DOPb/AHxFwtd9Pro7sz6bLEBG5MPwK0vxNuI8tXAVVOew9PFxjkhYZ7hTrU3/DUFixz82rfAeS0djY2OHbSQhE6qhtghZ2CVkr0LOK9n/hjMeq20nesDO4JSfeGlGzcANVtgtCI0Bg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ONMy4C61fK/Kitel9WJRiZ1UyT0kQHNf5bqYDlaW63Y=;
 b=CReZLkhRWP2Pfmjl35DP0T0KDa3DNQVlk7Zlo4EJUDNn+fWVrp5efq+Himho8tw4p8Ykx+cUrBjVQZkd7NXEuK/6D6YkqlcFZFt0nUDDZ0kN9SJF6FmxsA1eSTuEEZ3ZZAAhMo4J1BcKy6w18F6uzPWqNDRlvS3X2NA5uGOnIqE=
Received: from LV8PR10MB7920.namprd10.prod.outlook.com (2603:10b6:408:1fd::10)
 by CO1PR10MB4530.namprd10.prod.outlook.com (2603:10b6:303:90::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.7544.46; Wed, 8 May
 2024 15:48:20 +0000
Received: from LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::46e1:5367:3b8f:f3f1]) by LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::46e1:5367:3b8f:f3f1%6]) with mapi id 15.20.7544.045; Wed, 8 May 2024
 15:48:20 +0000
Date: Wed, 8 May 2024 17:48:15 +0200
To: Glenn Washburn <development@efficientek.com>
Subject: Re: [PATCH] lvm: Grub2 fails to detect LVM volumes due to an
 incorrect computation of mda_end
Message-ID: <Zjuev+Uwen4x1FAw@tomti.i.net-space.pl>
References: <20240506201845.669759-1-development@efficientek.com>
Content-Disposition: inline
In-Reply-To: <20240506201845.669759-1-development@efficientek.com>
X-ClientProxiedBy: WA0P291CA0010.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1::12) To LV8PR10MB7920.namprd10.prod.outlook.com
 (2603:10b6:408:1fd::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR10MB7920:EE_|CO1PR10MB4530:EE_
X-MS-Office365-Filtering-Correlation-Id: 11982501-b973-47a1-f7ef-08dc6f76490c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230031|376005|1800799015|366007;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?HNR8X2thd2TYV3PEFGmve4IUS/dI3qWqrszTdIOeWOWWehnIQNmOWggMwYSG?=
 =?us-ascii?Q?SbwQhBgqLY+yiw8aNGo0hRLTY7Ye30cznibOAUTtzN/NH8HSklooGvRjlwLc?=
 =?us-ascii?Q?+tgFxMP6kBKsNZkfzEKfEpTlBNaivHSxQvJz5ZhlvleMKXya9FhqiZj6M0qH?=
 =?us-ascii?Q?zPkYA3LQKo09N9H7Ir1KoxaWSDg3lmDx+zUYXo28dfbfxywukzFsj+La/4EK?=
 =?us-ascii?Q?54gopfqS2Y2banonzSfC90JvWx5k1F/Sw+VZVLnSos5/l9aL0gEhx7Cd8CAY?=
 =?us-ascii?Q?S0/W0Ymwb+a+RooeBj/hhYV+WPAagQFPZEdUW+xiZY/+EkV8i1c183urwwUg?=
 =?us-ascii?Q?cxEb2lsdpU/l1NE/1pHu975UBQc6Z3sV4gat6C92KfNvwp37HukjyCrztX61?=
 =?us-ascii?Q?QDKUu0aMUgYJWc3KYgeIrUYkNn4OXX/wl+TJIdOHqNjcj2FDGqp34CR/yU2j?=
 =?us-ascii?Q?idEhlEUHwLmZ4Ue8q48iOEBiBeWLEKNd7lGgZMtmU/Iyxzgeap87GzFgFE86?=
 =?us-ascii?Q?X4LrqJoSSecDz6JawVB2SWWUGMSSOjFiMJEortXUSXAYQ91tXxARahtMlyCg?=
 =?us-ascii?Q?v2VJyn3dyd5q9lsBKDgKaoKZbx5d6zG4iLpcXywR5KxtN1wa0s4RQesjDT1+?=
 =?us-ascii?Q?AkkCJlCHuQiQzqvoCwgmXgsmFltnNzSdhzMWJr23d/E3muahYdBQRXWzq95f?=
 =?us-ascii?Q?rjh+fzlY8VWTQw9Rnh5PZcXiWINl7iVEvQu1K+CLjffoRWKImMgXhmuevbwy?=
 =?us-ascii?Q?e+DLwvFYalC56tA6cdfy0xAJjRleYo77PYOeaSRwUUba6fEh/oXKzpn3XZ6/?=
 =?us-ascii?Q?xX7ygLuNgoVWkPnKAozEQR+/g+5y+Vac8fb+gERGtCFkmUTL1fqoCPeBgk7G?=
 =?us-ascii?Q?zxUqAlI6C3WflaqtWu+obWE6nYKK1dRGi46cWCb+d+NtlDhdCE3dHvL3nFqJ?=
 =?us-ascii?Q?y8l6Lijtnlkjs10Ngn4XCW1dmrvX2NbIIrOZL44FeSCeskZ3fUVwA/MaYjNM?=
 =?us-ascii?Q?DVi3EE8lKWvIszGoakqEO0if9qfvyeKCzqIQx1d0n4T9t28Txl1DciUCz+LW?=
 =?us-ascii?Q?OSMqKR6EZ3Z0WrM8ccyyKwJujNdJzoVBEtqppwAbhlHxR6Mw5zDjVkA/+Q8p?=
 =?us-ascii?Q?nVoxa5/SHAlf9FPKa7zjwtiTWd7TIs+TRLuqwvVWeHZ8kwM0WFqwYc+S5+Ki?=
 =?us-ascii?Q?0plyPIm+aw7fT1qLgcvpNmtzF0g/QPR37g273A=3D=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8PR10MB7920.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230031)(376005)(1800799015)(366007); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?iLm8UdxFgqSBbQPEo8/L0T6ET1ZomIHka4+7QmGFgLz1KGla+veZHMtm+8Ac?=
 =?us-ascii?Q?7K5ZVAazwwYTphBHLLxspGbmNS85K+uOzcJ9z2MFbywLmxkk92J7JcXMzFuC?=
 =?us-ascii?Q?yfzH6xECgK7D26CEg/VOpOQ0iaud0wkv4oA9DNcUhI91J09pdiZ84XAoVP+0?=
 =?us-ascii?Q?EiTRoSDA/DhTxX+ASBUbMlvS6Zjy2p1lrf2m/75sDdJ8BgrV9VLkwKwVFDap?=
 =?us-ascii?Q?6BHJhvyulOFzrbZURkNkT2NQwVsge39r5P+8naYInciYp303mq6AFnj4SEse?=
 =?us-ascii?Q?Y9IanNaPQYjPerYCb5sqOQOymbQKxyFtbNRnZcXrbrGuLEIYGLvpR8uOTNgu?=
 =?us-ascii?Q?qJF7fslvMzA4bokZuZuWv0Pi7UZ+MghVlF5jOOXsjDfo/nOMv2LUP8Me1ebH?=
 =?us-ascii?Q?96Mj1hE5ZIvCe53olQthgf20nEpxlvf3YHlppi1Rn1UEJpeq2bYOdR1LG2mm?=
 =?us-ascii?Q?H6DMsCFEAWsRaiM+hDXhuti/APkOgpLWD47ffaD2RzCG6eqsfqxCgli63pEe?=
 =?us-ascii?Q?VxJ8+ovkA+zqC8M/ZcxAhwOf3aGPEszDL+qMlJ2QTh20HM5z/bKlGe47+pRZ?=
 =?us-ascii?Q?Z9JEpmXYJFjO3uTY5+MyuvjpcNpk9iDu6MkpzfdpeUFOkDaTCE5YP6V2bklZ?=
 =?us-ascii?Q?ShPOZfrBNGIJwlMy6TAOenoEK6khbgIi24583duLm5Ofy09sqRvM7vWgc8i5?=
 =?us-ascii?Q?7lQkHfcHdsNucV1mwPhk0TwP1ErtCGTqLSZyn/iJDPv30naG1qOFSLIN8DJb?=
 =?us-ascii?Q?OI8y3fAWvVNminT5eT0v6p1yddOZ7sDwtQ4H3Ok4VsooJrjuDD1iygjW8nvw?=
 =?us-ascii?Q?IY9IFCq94Q45h0hlE5zZij3OV12bixhWxogcmnrYgt5iOqB+A2Q1yoXnRCIC?=
 =?us-ascii?Q?rxSHSk7FaGgCkQ13YZhYMJ3IF8LTULh8RrQepyj9eF7rwgUrT/bAnp2Z4fnj?=
 =?us-ascii?Q?TWpTzm1ckslw4zAwOetXd7IhqJkWBcL6FAdKM3lQex5BBQ9JAKMNx1OcJXRg?=
 =?us-ascii?Q?w8L9jx+cnL214O/jFLGw1DFRUGB6OusuhKIdULUMG5MT87XNOsB1ylLa2eOa?=
 =?us-ascii?Q?aMFVQt4IvxUDgqmOKpvsOdWTuHPesET9hk2P7ACtLoGFDb80xj6ulzpt1IU+?=
 =?us-ascii?Q?nHFtEu3uJYWpCWiY9zdYUeFr5tKiGlmwfZX3jeXhnQv8lLpSUEuyneCiC0Lc?=
 =?us-ascii?Q?qhW9bF0fGTxjaaL0oZVfH6+hR3h6kT8W/1mdaRgfpzu6n++KxukkVSiJuyFs?=
 =?us-ascii?Q?rvI4wXNiEOF0ckBl1xl3MsmVs5PlY+lvhTtMMBgHEbyXKbX2uR8CeGtCsBfg?=
 =?us-ascii?Q?oy7vLflJMR04G33cyLpQTpwzwAxMRpjUxTHKEoVhDNh53qVJ51WCQsPuMmlv?=
 =?us-ascii?Q?AcIiXbK8EZv+EfqJCVqzks8bOGSlIU9hVjFBeYxQiaBkYKxbW+6si6iXvLuj?=
 =?us-ascii?Q?hI0tTtMagVm5HR4vnAFpqajwlfEJ87I/gG1swFEGfxKf0x3WhaQJhnxehZGJ?=
 =?us-ascii?Q?j1BhNFffiuQdTiN1cEPSiBAFx249Ax23sEdzXNg73HgwbBgogMG/ljqHTbca?=
 =?us-ascii?Q?p4tw4Lk2Dd0dsL/1624w25THM80oAL+3AVObDoRe?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: R9xogLfi1AGyoxXoKYP6WuGIVpBbdfteIv4SfHwVL1vk2Y9xccRQtD8Zp7YbdcQUwVY0RAVyvOME6TipMd0AHiAxHrhQ2aZIxS2AI2LQLnJIWY3fIrnCb5ixKh6J9Cn0waa7GNkwEvHmyXZXzt1moToKBOuNDDdetZnhdtknZ0QWKdUCIXnlsDY0gJZK6qYFOT+LqJdszZL5QgVD0IvVB+AOge6vQczKtmWQrNEu81RU+C+o7TvtKJJ1n9eWfZgPvoPTETiLYdyVst4bTqGeDj2NVD32OxR2wN/DBzN8BKkhEDRuweI9tW2kxVfiPFAcrQ96zvKUYLCJrXcz0OUAH9Cf7VLprgqUvfNraFKnb1qhcozk9PduVl0g9kfol/q+6kit/swePGr4OksDyzwokHv2qzq7cE21S8ibCbl/ZHKB+XHz0o9Onw1d9mV6kEg3z8nTd/GzBLnW/lp6RurhBOIdWQewpycnkfXQk2l/wGybKvcl34rhX0qJbktZB1jHk8S42i4YFygVWnGJIuWlNU20aaBMZT1DbbNWHjHvdqSjn8tGxbxsOVRg4rMTd6m49ApfPzrJCL+Mvm0ltnsDKx9gGPicxVz7LHNTPE0Lil4=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 11982501-b973-47a1-f7ef-08dc6f76490c
X-MS-Exchange-CrossTenant-AuthSource: LV8PR10MB7920.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 May 2024 15:48:20.3218 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0Q05Q6yJDKCTyrnSYbjlt0ddYxeZiyTH2sIUSdyvZJ+0tKpMsVCcxfIOeRJRUc1g34AokcZ3etw0RVuctRMv2Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR10MB4530
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1039,Hydra:6.0.650,FMLib:17.11.176.26
 definitions=2024-05-08_09,2024-05-08_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 adultscore=0 malwarescore=0
 mlxlogscore=999 phishscore=0 mlxscore=0 suspectscore=0 spamscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2405010000
 definitions=main-2405080113
X-Proofpoint-GUID: PCTJ3sb4E3TkHpenwGsxyE8U8gkAaVs5
X-Proofpoint-ORIG-GUID: PCTJ3sb4E3TkHpenwGsxyE8U8gkAaVs5
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
 Peter Jones <pjones@redhat.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 Rogier <rogier777@gmail.com>, Horst Prote <prote@fmi.uni-stuttgart.de>,
 mlewando@redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

QWRkaW5nIE1hcnRhLi4uCgpPbiBNb24sIE1heSAwNiwgMjAyNCBhdCAwMzoxODo0NVBNIC0wNTAw
LCBHbGVubiBXYXNoYnVybiB3cm90ZToKPiBGcm9tOiBSb2dpZXIgPHJvZ2llcjc3N0BnbWFpbC5j
b20+Cj4KPiBXaGVuIGhhbmRsaW5nIGEgcmVndWxhciBMVk0gdm9sdW1lLCBHcnViIGNhbiBmYWls
IHdpdGggdGhlIG1lc3NhZ2U6Cj4gZXJyb3I6IGRpc2sgYGx2bWlkLyoqKioqKi0qKioqLSoqKiot
KioqKi0qKioqLSoqKiotCj4gKioqKi8qKioqKiotKioqKi0qKioqLSoqKiotKioqKi0qKioqLSoq
KioqKicgbm90IGZvdW5kLgo+Cj4gSWYgdGhlIGNvbmRpdGlvbiB3aGljaCB0cmlnZ2VycyB0aGlz
IGV4aXN0cywgZ3J1Yi1wcm9iZSB3aWxsIHJlcG9ydCB0aGUKPiBlcnJvciBtZW50aW9uZWQgYWJv
dmUuIFNpbWlsYXJseSwgdGhlIGdydWIgYm9vdCBjb2RlIHdpbGwgZmFpbCB0byBkZXRlY3QKPiBM
Vk0gdm9sdW1lcywgcmVzdWx0aW5nIGluIGEgZmFpbHVyZSB0byBib290IG9mZiBvZiBMVk0gZGlz
a3MvcGFydGl0aW9ucy4KPiBUaGUgY29uZGl0aW9uIGNhbiBiZSBjcmVhdGVkIG9uIGFueSBMVk0g
VkcgYnkgYW4gTFZNIGNvbmZpZ3VyYXRpb24gY2hhbmdlLAo+IHNvIGFueSBzeXN0ZW0gd2l0aCAv
Ym9vdCBvbiBMVk0gY2FuIGJlY29tZSB1bmJvb3RhYmxlIGF0ICdhbnknIHRpbWUgKGFmdGVyCj4g
YW55IExWTSBjb25maWd1cmF0aW9uIGNoYW5nZSkuCj4KPiBUaGUgcHJvYmxlbSBpcyBjYXVzZWQg
YnkgYW4gaW5jb3JyZWN0IGNvbXB1dGF0aW9uIG9mIG1kYV9lbmQgaW4gbHZtLmMsIHdoZW4KPiB0
aGUgbWV0YWRhdGEgYXJlYSB3cmFwcyBhcm91bmQuIEFwcGFyZW50bHksIHRoaXMgY2FuIHN0YXJ0
IGhhcHBlbmluZyBhdAo+IGFyb3VuZCAyMjAgbWV0YWRhdGEgY2hhbmdlcyB0byB0aGUgVkcuCj4K
PiBGaXhlczogODc5YzRhODM0IChsdm06IEZpeCB0d28gbW9yZSBwb3RlbnRpYWwgZGF0YS1kZXBl
bmRlbnQgYWxsb2Mgb3ZlcmZsb3dzKQo+IEZpeGVzOiBodHRwczovL3NhdmFubmFoLmdudS5vcmcv
YnVncy8/NjE2MjAKPgo+IFNpZ25lZC1vZmYtYnk6IFJvZ2llciA8cm9naWVyNzc3QGdtYWlsLmNv
bT4KPiBTaWduZWQtb2ZmLWJ5OiBHbGVubiBXYXNoYnVybiA8ZGV2ZWxvcG1lbnRAZWZmaWNpZW50
ZWsuY29tPgoKUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5j
b20+CgpNYXJ0YSwgbWF5IEkgYXNrIHlvdSB0byB0ZXN0IHRoaXMgcGF0Y2g/Cgo+IC0tLQo+IEkg
aGF2ZSBkb25lIG5vIHRlc3Rpbmcgb2YgdGhpcyBwYXRjaC4gSSd2ZSBvbmx5IGNyZWF0ZWQgYSBz
dWl0YWJsZSBwYXRjaAo+IGZvciByZXZpZXcuIFRoaXMgc2VlbXMgbGlrZSBhIGZhaXJseSBzZXJp
b3VzIGlzc3VlIHRoYXQgbWlnaHQgb25lIGRheSBiaXRlCj4gbWUsIHNvIEkgdGhpbmsgaXQgZGVz
ZXJ2ZXMgYSByZXZpZXcuCj4KPiBHbGVubgo+IC0tLQo+ICBncnViLWNvcmUvZGlzay9sdm0uYyB8
IDIgKy0KPiAgMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAxIGRlbGV0aW9uKC0pCj4K
PiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2Rpc2svbHZtLmMgYi9ncnViLWNvcmUvZGlzay9sdm0u
Ywo+IGluZGV4IDc5NDI0ODU0MGNkMy4uODUzNWQ1YTU4NjNhIDEwMDY0NAo+IC0tLSBhL2dydWIt
Y29yZS9kaXNrL2x2bS5jCj4gKysrIGIvZ3J1Yi1jb3JlL2Rpc2svbHZtLmMKPiBAQCAtMjkwLDcg
KzI5MCw3IEBAIGdydWJfbHZtX2RldGVjdCAoZ3J1Yl9kaXNrX3QgZGlzaywKPgo+ICAgIHAgPSBx
ID0gKGNoYXIgKilwdHI7Cj4KPiAtICBpZiAoZ3J1Yl9hZGQgKChncnViX3NpemVfdCltZXRhZGF0
YWJ1ZiwgKGdydWJfc2l6ZV90KW1kYV9zaXplLCAmcHRyKSkKPiArICBpZiAoZ3J1Yl9hZGQgKHB0
ciwgKGdydWJfc2l6ZV90KWdydWJfbGVfdG9fY3B1NjQgKHJsb2NuLT5zaXplKSwgJnB0cikpCj4g
ICAgICBnb3RvIGVycm9yX3BhcnNpbmdfbWV0YWRhdGE7Cj4KPiAgICBtZGFfZW5kID0gKGNoYXIg
KilwdHI7CgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczov
L2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
