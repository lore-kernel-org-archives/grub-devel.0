Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3CCA8C021AA
	for <grub-devel@archiver.kernel.org>; Tue, 18 Feb 2025 18:05:53 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tkRyK-0003nz-Sf; Tue, 18 Feb 2025 13:05:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRy7-00036C-3N
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:05:15 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRy5-0005mb-B0
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:05:14 -0500
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51IGMZd6023809
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:05:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=f4gtG9BWlp/OLqWLHy
 0csMJsQGjBuieiFxaYKIQIMDY=; b=Q7FxM5m+7Lp5c24qTtGRyiq1tp8poWXugV
 oc71uesKWRzPwaGSe12vkihCx8YZVusw7F08aceVlX2Z5P3CVzrKO3WMAXXTANlQ
 7ekKGx/WIA6n+DA5AbvUCdOgk2psVw6HiEWjGlO7fjycAw9F2khJU28yN9x/9M6g
 VxfdCyuWbBTx6oyGA+ESRVbOuBthee6plamNLyMapd/ldfrkMmjK1twTJsfdTDtB
 5daNSKiI5t6a/S1hMP9PQXjOcqHalHc8e25AJxl/HPM50y4izQdOKdg1sWfoHjj8
 jVgbdVL2tJHXluviKdMzIf18N+uWEDQpWslRA1Aci4Cq3S4VIG0g==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 44thbcf5qa-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:05:12 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 51IHjRGQ038813
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:05:11 GMT
Received: from nam10-bn7-obe.outbound.protection.outlook.com
 (mail-bn7nam10lp2045.outbound.protection.outlook.com [104.47.70.45])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 44thcanmyy-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:05:11 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GYH7Eg6UZ2gUgpvGjs0LCvjSuUYuhKiL6VQPq6lxLXm4DEx42hPG92aa/Pij3KVLqFMlooZK1TP8GNB+nYAH5DlNq5Y9R81WXGl+nAoyFTgee8Awx2I0vfSZWh7IipffO3NyR+76k96aRqTRAytba6hodHJVk33vSxaEu36dSo0rpoR46bGoIVWSc3JQYbE/xfSTooPWiWcNBEZqbYvl9J42gKYQgNwkgp0gxI/jc0d3YdVTRzt+mdM4OC9d84bf98FCVPQ+KYkf8tjVYWf/r+UWM1Euwce7SVuYrzg3Bp6czX7z2SB1RGb0G+qqpTov8tt8vi2MoP12uiw4VUQ5yA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=f4gtG9BWlp/OLqWLHy0csMJsQGjBuieiFxaYKIQIMDY=;
 b=SeslOslGpadOKMwX9HKTlCqXUbTdjTTmZKOo5+aR0Co/x55r0yrEGu8UnAk3ewd3PFLNFEwFLtM7hGbs00Of7QzzZJE5y+S5vm20ItZQQYGIRT6YW5v3QRe3FQggmNY8scG6yN0arxn3AoV93XFEF4KAjZQKD9PI77wNG6zbeNz3M54EVPpOyt3vCrub5xqgtLDzNQkOyIeEHJDlM1wRbzoQu8/PZQJfW0JFcBvcYQdfMvD5YKH06McAMJ9p88LBR0AERjWor0nvCJxmSy39CO4qPTviHn5/MH6aWcGH02AvW+mhRBYHdPRTj6Ze0ife6cCeksixJI17oDLMCwplHQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=f4gtG9BWlp/OLqWLHy0csMJsQGjBuieiFxaYKIQIMDY=;
 b=SC+6O6LOsK/wHnxgncXC7FzI9vf26eaf6JowYbyTzMb7MtfU98G+I6Bc8qJiiu8y5eT7w9uigkLHHQKdJJiOuKyt7LX84zx26aq/nFxULFEYq7Ef2TeSa6sQOJTlpeEE9JJI5kf0cMWtzGkZpVe8jotp0NjD9q/+Sf5mliNU9Gs=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by CY5PR10MB6094.namprd10.prod.outlook.com (2603:10b6:930:39::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8445.18; Tue, 18 Feb
 2025 18:05:09 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8445.019; Tue, 18 Feb 2025
 18:05:09 +0000
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 69/73] normal/menu: Use safe math to avoid an integer
 overflow
Date: Tue, 18 Feb 2025 19:01:15 +0100
Message-Id: <20250218180119.16617-69-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
X-ClientProxiedBy: WA0P291CA0019.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1::21) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|CY5PR10MB6094:EE_
X-MS-Office365-Filtering-Correlation-Id: 3c5d9e97-b7e5-45bc-e027-08dd5046c85b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|376014|1800799024;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?jE+tbTPvP683BOCYd8RrUOesb1amx2Yf6RC9PnBeQPomud5AhGdo32SVwYR4?=
 =?us-ascii?Q?++ZdiEGtmG0KNt2zxXRGvsetDabxhng5tJMi5RYMYRFfaPaIsUCIBMHYqURO?=
 =?us-ascii?Q?/e3p+4UjvKA8RhGH3BZ2A3hejrXjMGfki9Cf+cmyAdTTTwo+z+VFS0btY0V0?=
 =?us-ascii?Q?ilXKMped2amL5jgZ4YnpzNP5NZ/gwOhgEi4I8LSNFVTWu6VSWWELdH5Ylsiy?=
 =?us-ascii?Q?Oq/6JL1Q3KYkrlYgz4eG8++3TfMWtKIvG6ry1tWZa3ZnIP9SYYeRaw2swkmz?=
 =?us-ascii?Q?fZ2d+nhqfQWkfVb922d3XibdKlAca3gw9sENjShSLSZXp4aoichA+Y/qBClx?=
 =?us-ascii?Q?sV0CWcqDHqDkNS6qOY13M2/70/Yv8+vA10yJvz7q9WV0tO164f6696+TK+UY?=
 =?us-ascii?Q?ngJVG1ffoNF+CesYuQUy3qvdF53bHhpN7v7g83y5k6StRYjYwg/wje+VkZAf?=
 =?us-ascii?Q?U1TsawY7NJDyIyolYxuSrzLlclA8yKzowY5wfgNfNLPETf5QuS2ECc/q364e?=
 =?us-ascii?Q?4RWYkZef6Dwxgkwzqq8NtbGV3MtKJwzTqWvn7u5RtzSWMqH9nykp5O5vq8Rr?=
 =?us-ascii?Q?pGjE9q6EK3HHVq7DCXdMwRrEkjNtERCm7aobNX3k3H0H5HjSeqD/Se+cqRed?=
 =?us-ascii?Q?vSEdY+EkRGU+1wGMlbgs58hX0A8OMpXW6PkybtYma1m35bq9h8ZG6TBLgXj9?=
 =?us-ascii?Q?nuZQpg7De0uyzpWTR6PeHbAlI96AD9Dwv7jzJxRhEgUFrP+R5aWvytPd6I1K?=
 =?us-ascii?Q?w6akfjADOyQIrw2XPzoQaFVSyyq2e8hxxshKDuwIZCXDK2hJ6QIWLqN/TZDR?=
 =?us-ascii?Q?3FmWsiBpwJBkAZulCJKT6VT+Os+BMbQyANVraclQ7LAzrlYDVcHGaPCITHLd?=
 =?us-ascii?Q?at/XT4q9rp5j88sCc+S8SUUXzLjcyJomDKlVNsRiKg99SkweAfASjhqgG/bu?=
 =?us-ascii?Q?jAw09wBPgYrv09AdyMtyjmMTFpukzaV8qhLznBRex2Y5CWCqYWvA7YxJ+6gf?=
 =?us-ascii?Q?91pokJYpFLuseiyIy7vIX1qn46jO4mitJ7yzqsZ9rvhcMjo84gRr3MDlokRA?=
 =?us-ascii?Q?5mXd/EForI29JHu3jH+MGfSlhBk6tKx8BlBfujrSRL0zJ+sBqP5LmEQBqxdD?=
 =?us-ascii?Q?sJjU3amNzNFpKubInS9jyY/vy2Ux9UdM0Om+smNKlS4GtPJtXp93q978s8dd?=
 =?us-ascii?Q?rv7JIPiwxBpaqRFIts8qYTYOo0SoeQ7uHnIU44MtTH6+E2091FYNhAHcyuDW?=
 =?us-ascii?Q?wHZUDcXGM6h8QRsvjnW0WvRXgTX2jbuKMYE7pFr3JztgVfeu2ItIvM/Ssjjx?=
 =?us-ascii?Q?XQ8GVUK/XsAYhQqvOjtmYkZrVONw1mGbX8c5Dc30y5krS1N4dEQiQpwwKEbj?=
 =?us-ascii?Q?r51H+hU2OLXJJaVBcFBUQhtY4tVl?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?+K0tBpSXj3PSPGh93Cu4Pj7uw7CtTLlRpyG/Qj3M1w3PLuR8Jithwgl9aQhw?=
 =?us-ascii?Q?4DGWVbSWck166DD9f9UMhIZ/zGOrK5OS6B5tFwt03skh1sw63b1g3jUTt6GN?=
 =?us-ascii?Q?EN590G9pQd//ikslQBQEra5TYZYt62ntqUU+SLMCIUuOHGXN3S8OOeDzM3LQ?=
 =?us-ascii?Q?QXHNkTmezLsUurmE/GYi+nNxjsLDyeYGzFZ6XgKuoxyTe3gY+R9SVEMpRsXX?=
 =?us-ascii?Q?PoaZlKyULz4+j22iYyGEOBhVJknJtqfaWPkn7Izy91FpnbJ0ODvx9bOrIpXZ?=
 =?us-ascii?Q?xIqgMLme+EwUH/i1F4yCyYmNxCi927OhylY1xD72vYpV+qy3bhTAD1uieyGM?=
 =?us-ascii?Q?PkAyvmjbiNmG9gquVWf0D5dIGa1YsMuHQ8M4QxsfniHY0CaHgNUb9C3ZNhzi?=
 =?us-ascii?Q?nG9trQBS3S/jUJAO0jx5UBCr8IgeJ6DqL1XMohl9P3I3spB327v54hgsR1kv?=
 =?us-ascii?Q?JicY3627kWuP/A9uhuoVFZtbfoYCbtCiz8rQ6SZov4zVvc1YTtWCPpInjjab?=
 =?us-ascii?Q?+1VAiOTbWK9LWaA1Om+sjiCJWWAhwsibFJupdLgIe34aM52kgtugP4bJ2kbP?=
 =?us-ascii?Q?odNleyV6lCO+dvq1cLY2b+6RNMOLkd4F86UGbNtIMj/o03evXVqN9NKRm6UV?=
 =?us-ascii?Q?0uP3y0NSqoC9eOEGwaCGA8nVf+3DDyAcYBCaNSNl++IStuNaBaFj/U/paCCl?=
 =?us-ascii?Q?KM2SeOUw1pTWE2wyekYzCakjEGgbTq1utb2Drs+OoC4rDYaGWP+fq+9dlXqF?=
 =?us-ascii?Q?2dNazZ0jk6QxSqWF4SOaFNsXtuxcEdtP8S9t74LLaWgYRjD7Dm4m2jHDXHb4?=
 =?us-ascii?Q?tSi7OGw3EFW9QHSyq4mvL6jMjZdotxdRXtdPVoKZC4RVeya2hBTOaTl+6rO2?=
 =?us-ascii?Q?saWbINEUv33GqVvbggOkYdOW3bKc7FPuyTHswKiRr1k0d2vZEgnoUYrhumLj?=
 =?us-ascii?Q?PMHMVVuZTxHtjjDwXrfD2lcsktS2/318luPvfr61T6W0eIDlNF7WyxRzyiek?=
 =?us-ascii?Q?tQw/RE7O8zcLAK/N4atoXjcvyqF2UB8ecK5+ubngfXwZAzSBiLPRV5vAuRha?=
 =?us-ascii?Q?m178+yLCuWv7arwK+sQ+hnCRKY5TwZx5ilG17GLWYhoPrgjckb74uIWc5jZv?=
 =?us-ascii?Q?uLjqNiExq0zRZPrrTXzB8UC7HUm7woSAzHgRvIKN80t/DiL+qErLyZxlkPWT?=
 =?us-ascii?Q?bbXWlQPAvtxq/cy3bplRSsEnDE/skR1pN/Z+28J1dyZlplRs9BHNV7uMuX1L?=
 =?us-ascii?Q?9VW8Upz3Cv/apgNqFqzKpAuqUroVdqbNJx37uSzM4k+3vrAe0DGsLEGG6c3d?=
 =?us-ascii?Q?G1UHz2P4dZ4Vko2yS+uNBOJOIq+ZXrs1NwMZIN2IqHrbP6TmOa2aGg9twKBD?=
 =?us-ascii?Q?kP0mr10tgTolCanQfsMrllt3o70LRQZEwM9HmDbIK1F9UJB8jmU7IiD3ta8t?=
 =?us-ascii?Q?D07Yc3VTLiKmuFsnETrhDz2aA7DGmaipohDZmRFHHQsGF/OaBstt3h2KxRAP?=
 =?us-ascii?Q?bwGXFdOrJ8txfVYfUGy7NwPQ82s3VRxnYLsNklWhrMD1pc+0KlPEbDIk33ol?=
 =?us-ascii?Q?uYOIH1HgGJAnpPCjaQi/uMx/XpWzdpcDasNOdGpiELjQygMrbYILZWYTKdIa?=
 =?us-ascii?Q?xg=3D=3D?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: Fwe3M7363UDH73rmwpeW0/liHE+fq4U35sYGCRG6jicZ/KaxWGDwUyVbv4ARkc0/iiapf+uBK8x+aDWft+2jpZnBt/5FIRGV6lh5qbdWwC/ZsNZEyhKqb/QuF+bc+uxvtRJPGC9gXYaY5Je/HSTeJwuTO+UZF7klfvb83zBM3bKvbFQdNAJVesUeyoWHBM2ZC+MRaarYRHHrVoN2lKTyIGUcpbYhk4BLfyZUrGw6BmEWZ+A7wQZZ+CUNTW5sDUcDVEn/gDgAgqgfBxPS3ASEwKu6XvgN/rgcLZnWiY99QILJMW2GHEH1N14svTWku2UOfgtcxK2JVaIh4s+9JskI7BD/DkVA+WFUR6pCnElDQNXR1Elf0dqiwlgkSTrNFFo7f8YE+OKO/sQCueqeEcrIR8iqjJW9n7mpHPFxL/lNTIDWd5QND2pR72E5Na3KregL6X4dkfGIen6s8Wv/OliLVGdaMsSbzTlyLOVOBvFedkk2rrabJy1vX8BmFT3nVrfz6Ch9xzer9qUIPTvjUd1jk/mc6yGgZsK+ShNt0vyUDSiAgsDEoZ6va9MrA4TqcfWkaJM3Te6D0Y84ZFwpOH9/pGcSReGmtQWEPcsqozjnVU4=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3c5d9e97-b7e5-45bc-e027-08dd5046c85b
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Feb 2025 18:05:09.6714 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kRxcecdppCUNW4ieqVT41NL+EkQj/mshcQ7H/EG3P4zga09mWUUEw89duDfjzFEAUr6bTSjxXCG1S1D0ojOiKQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR10MB6094
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-18_08,2025-02-18_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 mlxlogscore=999
 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0 spamscore=0
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2501170000 definitions=main-2502180127
X-Proofpoint-GUID: VcgV87YHK9iyXQLwSku_5a_3ATaqf4Yl
X-Proofpoint-ORIG-GUID: VcgV87YHK9iyXQLwSku_5a_3ATaqf4Yl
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

RnJvbTogQWxlYyBCcm93biA8YWxlYy5yLmJyb3duQG9yYWNsZS5jb20+CgpUaGUgQ292ZXJpdHkg
aW5kaWNhdGVzIHRoYXQgdGhlIHZhcmlhYmxlIGN1cnJlbnRfZW50cnkgbWlnaHQgb3ZlcmZsb3cu
ClRvIHByZXZlbnQgdGhpcyB1c2Ugc2FmZSBtYXRoIHdoZW4gYWRkaW5nIEdSVUJfTUVOVV9QQUdF
X1NJWkUgdG8gY3VycmVudF9lbnRyeS4KCk9uIHRoZSBvY2Nhc2lvbiBmaXggbGltaXRpbmcgY29u
ZGl0aW9uIHdoaWNoIHdhcyBicm9rZW4uCgpGaXhlczogQ0lEIDQ3Mzg1MwoKU2lnbmVkLW9mZi1i
eTogQWxlYyBCcm93biA8YWxlYy5yLmJyb3duQG9yYWNsZS5jb20+ClJldmlld2VkLWJ5OiBEYW5p
ZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgotLS0KIGdydWItY29yZS9ub3JtYWwv
bWVudS5jIHwgNSArKy0tLQogMSBmaWxlIGNoYW5nZWQsIDIgaW5zZXJ0aW9ucygrKSwgMyBkZWxl
dGlvbnMoLSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvbm9ybWFsL21lbnUuYyBiL2dydWItY29y
ZS9ub3JtYWwvbWVudS5jCmluZGV4IGYyNDU0NGIyNy4uYjk0NmM4MzRkIDEwMDY0NAotLS0gYS9n
cnViLWNvcmUvbm9ybWFsL21lbnUuYworKysgYi9ncnViLWNvcmUvbm9ybWFsL21lbnUuYwpAQCAt
MzIsNiArMzIsNyBAQAogI2luY2x1ZGUgPGdydWIvc2NyaXB0X3NoLmg+CiAjaW5jbHVkZSA8Z3J1
Yi9nZnh0ZXJtLmg+CiAjaW5jbHVkZSA8Z3J1Yi9kbC5oPgorI2luY2x1ZGUgPGdydWIvc2FmZW1h
dGguaD4KIAogLyogVGltZSB0byBkZWxheSBhZnRlciBkaXNwbGF5aW5nIGFuIGVycm9yIG1lc3Nh
Z2UgYWJvdXQgYSBkZWZhdWx0L2ZhbGxiYWNrCiAgICBlbnRyeSBmYWlsaW5nIHRvIGJvb3QuICAq
LwpAQCAtNzUxLDkgKzc1Miw3IEBAIHJ1bl9tZW51IChncnViX21lbnVfdCBtZW51LCBpbnQgbmVz
dGVkLCBpbnQgKmF1dG9fYm9vdCwgaW50ICpub3RpZnlfYm9vdCkKIAogCSAgICBjYXNlIEdSVUJf
VEVSTV9DVFJMIHwgJ2MnOgogCSAgICBjYXNlIEdSVUJfVEVSTV9LRVlfTlBBR0U6Ci0JICAgICAg
aWYgKGN1cnJlbnRfZW50cnkgKyBHUlVCX01FTlVfUEFHRV9TSVpFIDwgbWVudS0+c2l6ZSkKLQkJ
Y3VycmVudF9lbnRyeSArPSBHUlVCX01FTlVfUEFHRV9TSVpFOwotCSAgICAgIGVsc2UKKwkgICAg
ICBpZiAoZ3J1Yl9hZGQgKGN1cnJlbnRfZW50cnksIEdSVUJfTUVOVV9QQUdFX1NJWkUsICZjdXJy
ZW50X2VudHJ5KSB8fCBjdXJyZW50X2VudHJ5ID49IG1lbnUtPnNpemUpCiAJCWN1cnJlbnRfZW50
cnkgPSBtZW51LT5zaXplIC0gMTsKIAkgICAgICBtZW51X3NldF9jaG9zZW5fZW50cnkgKGN1cnJl
bnRfZW50cnkpOwogCSAgICAgIGJyZWFrOwotLSAKMi4xMS4wCgoKX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1
Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dy
dWItZGV2ZWwK
