Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 414FEC021AA
	for <grub-devel@archiver.kernel.org>; Tue, 18 Feb 2025 18:02:31 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tkRun-0007jW-5k; Tue, 18 Feb 2025 13:01:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRuj-0007gn-H7
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:01:45 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRuh-0004rT-Qo
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:01:45 -0500
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51IGMY6F008512
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:01:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=getDRldynFBsATH8U1
 kuErJBnQyRmLbVLuaT7YLY0/c=; b=fOmEV4VGIa/3BJmc4ISwRh8IitThfR9XkL
 9LqZ3DGNQ5jxVtfB9CapM03jjZQwjJxB9Sfahz+dMBTEup3+3cwRqkWFdgYWORnJ
 13auqFblshRFKnt/tcPdsMxHX6DiDXhHH2gepOpeGvaZUb53j9xqz46EQCEzYq+P
 t0QqgqNSzlQk2SUu2eLzM67Av/9vdxslV+vKlqR/ZSsKdjEnxPCn7AhoRX6WYXpA
 zMRyTAb6KH5mqbpnW/LVd/ChQ5SF4MpGs4V+Kdt7ZuNXOjXGZeKgKVy7GWOoycsC
 Fg3v9CaO8AfzZZBVhx59dpzc6mP+wVT/qMzjTYPBLrVe/C6M4yPw==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 44thh077ss-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:01:42 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 51IH56c8038759
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:01:40 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2046.outbound.protection.outlook.com [104.47.55.46])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 44thcanfax-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:01:40 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QPKsLLDhvIgtzI/KEhA0mK9iggo8p6L/Qet9BQuojhZ6j5dF78Ghv9ySclnMysG778Mtgvu9gofXxLIbAhAoati9b8vHzvh1IXmqp72oGr2SsGPYsPt++dVq3rv+/LGkrcIMXs+OtT2TRAYcI7yTPd075a6v7yZeSQjWTDF0lNOmDetEZ130PaFlDKOZYbiJacWt9lccKUP1u1llE6Ih98hjGKpQN4df1algLwyeh8nr4xagLIPsJBxKZq45pXbGQ6E5nYOx+QwlzO+IJFw/1Xz5vYWK0RTBCaxY6PcSZIMN2KCJF6Gsyi7IKrFYAHIV8gqM68L3vrCPSqpWICnKPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=getDRldynFBsATH8U1kuErJBnQyRmLbVLuaT7YLY0/c=;
 b=bXz6CFklkj1RsQmT0+k1sHXKZx3hvh8TUOnHtxLkeZS2JoMkG9xiMoByiHni+/IkwVVV5A9v7dS1v3GmChHImBVjtzDEG1Na1t/yuq7XI23djx+dTezyQZ87qpA9BXsHa6bWytjL127kYCPbqUiXXSy5BfQuQf0r1Wy4HYiJwtuEZP6io5acdUZb5ZoREKpqDX4s/l45Tp6u09OvcpABA/PtdUitoU+bes8ehjkQXWAXUiyTWN/LlS5PwGE1mfEW5yMk6jVvDUtoW/giuPrKxEG/m58FSYxH3FFaIZmmCrn7xg99MplaB2ZHI0tw6xjNGwg3bQ9DY37fIVMUFPxPCA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=getDRldynFBsATH8U1kuErJBnQyRmLbVLuaT7YLY0/c=;
 b=TwQjCby4U5GDj2Ud2mYOfzuhYoOyJVyaWQgEVWeG2/Y2LJoevvECL+LNIWwoJL4RQnI9BJqfJPy0ITXvtgZpQS67SEnA0mp1U1JkR3Si6uoWYw3K/dJkuQY76KK42YrQGIHVa40/wcqMKT5MkTRWb/7AG5wby7zmTstvo38eZPA=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by DS0PR10MB6847.namprd10.prod.outlook.com (2603:10b6:8:11e::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8445.19; Tue, 18 Feb
 2025 18:01:38 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8445.019; Tue, 18 Feb 2025
 18:01:38 +0000
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 05/73] fs/tar: Integer overflow leads to heap OOB
 write
Date: Tue, 18 Feb 2025 19:00:11 +0100
Message-Id: <20250218180119.16617-5-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
X-ClientProxiedBy: WA1P291CA0022.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:19::29) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|DS0PR10MB6847:EE_
X-MS-Office365-Filtering-Correlation-Id: e69c95a4-d9a8-4279-733c-08dd50464a2a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?sbF2EuGXdkbbH8CEdoXipRL7BcgN8crpTB7dFh9IGWcSUnofYUq31Ir0Rr8w?=
 =?us-ascii?Q?oP+hLgQHYofuz9Y8X0qJBqI90fnIGSOxZ/tM2bySQM84F4rlWCQEZY7D/mg4?=
 =?us-ascii?Q?+///3uThWYdMDUO3wBzT9iJBAn/BuFOOl2oPf9h5poxRdlQYN2qei3TwPFJ7?=
 =?us-ascii?Q?SWBUThHn2OVvWr8KInB3bkMlKQTbkKdQz48ihuAI1udWly8FkcgLaBgPJSC0?=
 =?us-ascii?Q?3np6wicmR+iIKI0qK99E5ViQX1jkf6fjXIBjUt18PFV8DfusD1pjiG8aNq2E?=
 =?us-ascii?Q?VoZqgNge9I9Ca8YtssMKxbTyOP8qx3E6FvK/YJbaYoybPTfxQ0hxRmL+TAYl?=
 =?us-ascii?Q?wOd4t+4mO1SZIpfcjjByK3RXUGZfFaWa+40WYLWB+wVEHcoC/Sw+KD4iAuKi?=
 =?us-ascii?Q?Ai3XxR53WW4VjYeRg23X9jO+6JbJskY57lQpf4LrkPZXu5RgJlYbE0i/DlaC?=
 =?us-ascii?Q?7M9XDTVDWDv98Ws+KC18hrnEBupevlSxobgu4eSAtwWE+/P4cCPZ6LWPpBYF?=
 =?us-ascii?Q?9eAprc99kdKIzad92K0gf/VbuX57VmsUzmWxX0IVubRD7Bj0SkhxU1VbvfGD?=
 =?us-ascii?Q?q7EMfE0fQ7ByYCRth2UKOrNnh1OIh4uMguw0fgYw2jZEDCSETmRYEcskmpsy?=
 =?us-ascii?Q?E2XzubGWgJz1iKVYdslzBR3+9zX8W4uati13I420z6EupNv+W7RNtoG8F5+5?=
 =?us-ascii?Q?kUQCfFm8ICRyVmMbHbQZslZMDZeUGjplIejEmCZjaexhx9ptMbLiKBvW25le?=
 =?us-ascii?Q?VCXsD3fuQY9IqVZNs+qli0YBQXLzhhEjn1GHnpQ+nfAqLMmAf4Om/jiOilFK?=
 =?us-ascii?Q?+fHCQz6scQkO+g8eRPU8FzMlE9A6RpM46D+7zCAjvW7QymVddC0SpKNLv3EC?=
 =?us-ascii?Q?Oqh9XRloH3UZjn/xM4HLDUDBh0qCAQ7qHopYFcooT8vhP2Ve00Wnc3vjB881?=
 =?us-ascii?Q?fc7aWrlKqpN3Tnah/S3onCkE+mUFG5npnqAkjpW0JCNor2oKNdmEXkO9AF9J?=
 =?us-ascii?Q?GoD0MCJA9gwpdNczqXIMsXliBE4jnMCh8wil4AUV5BgbQqtmJxefv1DO0bfC?=
 =?us-ascii?Q?uP1mn2d651CpQxsjVE8LinKfSqEj1nYmpURJc44NxhXwhyFj6tyPdke+wwSw?=
 =?us-ascii?Q?WBJose7pyZJGe8TYQJ+5eXHhat3uTl93LyNdXmgpE9R92ExY+I8DfILuCW67?=
 =?us-ascii?Q?lhvbHNnnxrggk2H8En2+F3sGKAFvT4CXAY97O9rVypT5kGkCjM3JRoCNPOK4?=
 =?us-ascii?Q?OB4kMCnhBZVnVStpRBVQHUDcCydjH3SgVjCXULS+qRR8QXM2ccHSIzFCdxXe?=
 =?us-ascii?Q?qNP/T5HuzLr8zyV+2md4iaLqlcHi5rsAZYzpQbZwwds2w8MxFGexyuTfgfZe?=
 =?us-ascii?Q?Fs8EMQYA3w3uXui31afFP3M0hEOb?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?YkrbJDJAaucV7vadJvqmS9mLWkBAPM5rlz4c7F8C207FJ2tEtQbwx07lc/aw?=
 =?us-ascii?Q?T5WENKvJ0bVZBjjWmfJg0TQvRof39iQrQkBgWfiGjidourjOXv0p+lSv0Ual?=
 =?us-ascii?Q?hgubbispR+ED9SjOcWrUmhBc5PGXwnIyichA9tTpIF5S6CKO6EfnUqQKz6jV?=
 =?us-ascii?Q?E7sxuXh9CUp7hr5IAy4hbAjijt3eopsNnVxcp04VKK8aRdw3bZWwToGRo7pf?=
 =?us-ascii?Q?T2W5pHg8xBQlpDEgjRjvuctefdFvViZQ55kJLKLHMvCa8BImYxwSYMHd0KqW?=
 =?us-ascii?Q?ZvQnOHOOhnJeChCeu5Z8teoqLHdO03gAZzJN+Iuaj8KbfgMX3PLMavAHLO/Q?=
 =?us-ascii?Q?wLAwP5fnTVlaJNuTyguA+elMO0E0VnDedLK/XfeNyJ5Xao9lV/EyeiGws4FB?=
 =?us-ascii?Q?pzWz7iuMQRMOSKKTP5GdQoTWjCAb9Jc2UxKDQ1w951BED70FWDmFXS9y4OaE?=
 =?us-ascii?Q?mCgXYMSKm64Q6fcJkmUPvJBkWs63qisbzgjG+jFOGWMmaQjY6AnAQlHPvG2T?=
 =?us-ascii?Q?0lSyeVZF3glj1ipKZUkrWk8yKiV+2092rx94ts7Jhdz78hsQ5x1c97oB8tdy?=
 =?us-ascii?Q?KCLRoWGgMIb6cGEFNYLtdJo2e+JTaOwphauNf11v3X+wbGvm37mTmWx15Dt/?=
 =?us-ascii?Q?Y4xA/XfAB+riRTv5e4M8xaEnh5W9Fqfe+mzG5zGfIzJqxxvejEIpVHmpvqLa?=
 =?us-ascii?Q?geV/tOyx1kwaDtwyyVx95sN31q0CiN8luCDjbOpe65AHHsZvbT2+WOsVxp7q?=
 =?us-ascii?Q?3sW6xhVs/7kPjmVYYwT2YFCbJtpISBnVtSmyNgx+BgBAmRmJQYcZzbHD9Oej?=
 =?us-ascii?Q?X5Xmm8U5ixeIcCyZaCXJDeJ5YMz68m//rybEV1inHJlVPiJfvEVjCAjgZWc1?=
 =?us-ascii?Q?X7H6Ex/qrSojzs+Hx50aEAnm7eFRyEMzaT+rcZ/D8QF9XuGPnsAfucn2NcTN?=
 =?us-ascii?Q?5xYaeGu1l1NgUw3DQN+MUrITpmHzSJh5B/9VTY23rAIpjaBz8ko7bu3IlR6M?=
 =?us-ascii?Q?Los7wdDOHnBzP3XwM/aaHhYnlEbHSjy9dptIQuPeytHjmA3N8E45589MYE/A?=
 =?us-ascii?Q?zSM1ZR7PPnNiVVKypSBWGjj8K0+HoFtkTG64O2yNLgQuWojKaLHoaj0/xM1O?=
 =?us-ascii?Q?euW35Kfgkxb9h7L8xdQitgurOZS7dqbDf2c+Ah0qPwkYXv/CzUiliZ496MJv?=
 =?us-ascii?Q?Z+Am/ipwSYzB8JSmUTpbhRDLiyKWRW+DAdt/trL/tf3IR3O8vq1dDUOcN9Je?=
 =?us-ascii?Q?szOkrkrmDZm6R7U0d34xMVhViq6ohoxsGEuhJ0NrPPJDpUn6yTRkubHF/JKt?=
 =?us-ascii?Q?ylZsaocc4mkrXaXq4Hv74iI+Ud1cFK5rOAOpbfjFp9/QLbGPIVsOaotgq+iI?=
 =?us-ascii?Q?FTtLQ+NNHnATPsW/O+FuFDsmdwRrwxdOhfS/O3wEbw1jXGWVd06m1F4AciQr?=
 =?us-ascii?Q?klOwuqoUT1kC8RJsnjGKyqZv9Kz5eGSfLLbrIh4bh/bSmPoKTmZUHHqWoLK1?=
 =?us-ascii?Q?X1PREMeFKFJY2i71KBrl/CSgLAFysPbfjhRFL24RJbla1oBPEKmJlfZwoq+M?=
 =?us-ascii?Q?t0VlwqbroOl6kfvFvsg/ex6LeU1yW3GKCEYKBmfS?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: BEy9SmO3VJuKER2QgqQ2x1OZ6Yp0UvXpAW0n2XDL/uq4zO23SBJXzGDUQ4GpWR/PTNiUS0VlfOdGm+Qwkxm+qOs0IQMjWtp5/CRmxWrFsYwYP3KkF00AYE3FjKwrIzYwBl5i55UfgeMdH5mbKRWhXn1zZIQjQUagSYi0NBlKH0zCxZyqqm1RAw+WljKOhM6F8X7+XgIb3qovU4DhEvJhWb6UZ1rg09KTLksbGfXT2zktZuAwVv+cVut9M++PUlZFuhhH4z13tlCxdbNv5mZJJ4XcQQZDrOlJrsdNDlNBMkbxLl4TpXyFwTZFJhqpnrG4ZgcP3S3PO5LaaOLMQLhMSkBZBq6F3fVI1xAtIuTUI5JAKX8tQ/QTlR/0TEA3TWeBz8I1KPhOyzYfrLaoi/6CwGBplY8AakRqnPAujjWZyFCFtRM+I3IqFQosFlVFI7T4QvhGsGejroRzeUMt7uPFUO4al1SjDK8FrAN4JdmYgbQU0mo65ysw9s4e/pXR/0wIbVatXqDIIEsqSVpnBlceP+OQz2y5VV5sSysDyQUmdNcDMbXGkdZeb4p5JEbJ8k1Oh2d999t0wPFWdgfKATh9oWD2BzGI9mFaE1Y48Q3OHHU=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e69c95a4-d9a8-4279-733c-08dd50464a2a
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Feb 2025 18:01:37.9615 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: uvqsdvIKb8bBHar/dbY6GdrpAsK9G4fkRFQcWTi0QmoricUfe8XlciEw8cP/y+9ucd7qCL+bHtehp+G/71eLPg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR10MB6847
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-18_08,2025-02-18_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 mlxlogscore=999
 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0 spamscore=0
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2501170000 definitions=main-2502180127
X-Proofpoint-ORIG-GUID: nKRbajmSVg29-RVyxCC1Dix6qMmpLn9-
X-Proofpoint-GUID: nKRbajmSVg29-RVyxCC1Dix6qMmpLn9-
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

RnJvbTogTGlkb25nIENoZW4gPGxpZG9uZy5jaGVuQG9yYWNsZS5jb20+CgpCb3RoIG5hbWVzaXpl
IGFuZCBsaW5rc2l6ZSBhcmUgZGVyaXZlZCBmcm9tIGhkLnNpemUsIGEgMTItZGlnaXQgb2N0YWwK
bnVtYmVyIHBhcnNlZCBieSByZWFkX251bWJlcigpLiBMYXRlciBkaXJlY3QgYXJpdGhtZXRpYyBj
YWxjdWxhdGlvbiBsaWtlCiJuYW1lc2l6ZSArIDEiIGFuZCAibGlua3NpemUgKyAxIiBtYXkgZXhj
ZWVkIHRoZSBtYXhpbXVtIHZhbHVlIG9mCmdydWJfc2l6ZV90IGxlYWRpbmcgdG8gaGVhcCBPT0Ig
d3JpdGUuIFRoaXMgcGF0Y2ggZml4ZXMgdGhlIGlzc3VlIGJ5CnVzaW5nIGdydWJfYWRkKCkgYW5k
IGNoZWNraW5nIGZvciBhbiBvdmVyZmxvdy4KCkZpeGVzOiBDVkUtMjAyNC00NTc4MAoKUmVwb3J0
ZWQtYnk6IE5pbHMgTGFuZ2l1cyA8bmlsc0BsYW5naXVzLmRlPgpTaWduZWQtb2ZmLWJ5OiBMaWRv
bmcgQ2hlbiA8bGlkb25nLmNoZW5Ab3JhY2xlLmNvbT4KUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBl
ciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+ClJldmlld2VkLWJ5OiBBbGVjIEJyb3duIDxhbGVj
LnIuYnJvd25Ab3JhY2xlLmNvbT4KLS0tCiBncnViLWNvcmUvZnMvdGFyLmMgfCAyMyArKysrKysr
KysrKysrKysrKystLS0tLQogMSBmaWxlIGNoYW5nZWQsIDE4IGluc2VydGlvbnMoKyksIDUgZGVs
ZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2ZzL3Rhci5jIGIvZ3J1Yi1jb3JlL2Zz
L3Rhci5jCmluZGV4IDY0NmJjZTVlYi4uMzg2YzA5MDIyIDEwMDY0NAotLS0gYS9ncnViLWNvcmUv
ZnMvdGFyLmMKKysrIGIvZ3J1Yi1jb3JlL2ZzL3Rhci5jCkBAIC0yNSw2ICsyNSw3IEBACiAjaW5j
bHVkZSA8Z3J1Yi9tbS5oPgogI2luY2x1ZGUgPGdydWIvZGwuaD4KICNpbmNsdWRlIDxncnViL2kx
OG4uaD4KKyNpbmNsdWRlIDxncnViL3NhZmVtYXRoLmg+CiAKIEdSVUJfTU9EX0xJQ0VOU0UgKCJH
UEx2MysiKTsKIApAQCAtNzYsNiArNzcsNyBAQCBncnViX2NwaW9fZmluZF9maWxlIChzdHJ1Y3Qg
Z3J1Yl9hcmNoZWxwX2RhdGEgKmRhdGEsIGNoYXIgKipuYW1lLAogewogICBzdHJ1Y3QgaGVhZCBo
ZDsKICAgaW50IHJlcmVhZCA9IDAsIGhhdmVfbG9uZ25hbWUgPSAwLCBoYXZlX2xvbmdsaW5rID0g
MDsKKyAgZ3J1Yl9zaXplX3Qgc3o7CiAKICAgZGF0YS0+aG9mcyA9IGRhdGEtPm5leHRfaG9mczsK
ICAgKm5hbWUgPSBOVUxMOwpAQCAtOTgsNyArMTAwLDExIEBAIGdydWJfY3Bpb19maW5kX2ZpbGUg
KHN0cnVjdCBncnViX2FyY2hlbHBfZGF0YSAqZGF0YSwgY2hhciAqKm5hbWUsCiAJewogCSAgZ3J1
Yl9lcnJfdCBlcnI7CiAJICBncnViX3NpemVfdCBuYW1lc2l6ZSA9IHJlYWRfbnVtYmVyIChoZC5z
aXplLCBzaXplb2YgKGhkLnNpemUpKTsKLQkgICpuYW1lID0gZ3J1Yl9tYWxsb2MgKG5hbWVzaXpl
ICsgMSk7CisKKwkgIGlmIChncnViX2FkZCAobmFtZXNpemUsIDEsICZzeikpCisJICAgIHJldHVy
biBncnViX2Vycm9yIChHUlVCX0VSUl9CQURfRlMsIE5fKCJuYW1lIHNpemUgb3ZlcmZsb3ciKSk7
CisKKwkgICpuYW1lID0gZ3J1Yl9tYWxsb2MgKHN6KTsKIAkgIGlmICgqbmFtZSA9PSBOVUxMKQog
CSAgICByZXR1cm4gZ3J1Yl9lcnJubzsKIAkgIGVyciA9IGdydWJfZGlza19yZWFkIChkYXRhLT5k
aXNrLCAwLApAQCAtMTE4LDE1ICsxMjQsMTkgQEAgZ3J1Yl9jcGlvX2ZpbmRfZmlsZSAoc3RydWN0
IGdydWJfYXJjaGVscF9kYXRhICpkYXRhLCBjaGFyICoqbmFtZSwKIAl7CiAJICBncnViX2Vycl90
IGVycjsKIAkgIGdydWJfc2l6ZV90IGxpbmtzaXplID0gcmVhZF9udW1iZXIgKGhkLnNpemUsIHNp
emVvZiAoaGQuc2l6ZSkpOwotCSAgaWYgKGRhdGEtPmxpbmtuYW1lX2FsbG9jIDwgbGlua3NpemUg
KyAxKQorCisJICBpZiAoZ3J1Yl9hZGQgKGxpbmtzaXplLCAxLCAmc3opKQorCSAgICByZXR1cm4g
Z3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFEX0ZTLCBOXygibGluayBzaXplIG92ZXJmbG93IikpOwor
CisJICBpZiAoZGF0YS0+bGlua25hbWVfYWxsb2MgPCBzeikKIAkgICAgewogCSAgICAgIGNoYXIg
Km47Ci0JICAgICAgbiA9IGdydWJfY2FsbG9jICgyLCBsaW5rc2l6ZSArIDEpOworCSAgICAgIG4g
PSBncnViX2NhbGxvYyAoMiwgc3opOwogCSAgICAgIGlmICghbikKIAkJcmV0dXJuIGdydWJfZXJy
bm87CiAJICAgICAgZ3J1Yl9mcmVlIChkYXRhLT5saW5rbmFtZSk7CiAJICAgICAgZGF0YS0+bGlu
a25hbWUgPSBuOwotCSAgICAgIGRhdGEtPmxpbmtuYW1lX2FsbG9jID0gMiAqIChsaW5rc2l6ZSAr
IDEpOworCSAgICAgIGRhdGEtPmxpbmtuYW1lX2FsbG9jID0gMiAqIChzeik7CiAJICAgIH0KIAog
CSAgZXJyID0gZ3J1Yl9kaXNrX3JlYWQgKGRhdGEtPmRpc2ssIDAsCkBAIC0xNDksNyArMTU5LDEw
IEBAIGdydWJfY3Bpb19maW5kX2ZpbGUgKHN0cnVjdCBncnViX2FyY2hlbHBfZGF0YSAqZGF0YSwg
Y2hhciAqKm5hbWUsCiAJICB3aGlsZSAoZXh0cmFfc2l6ZSA8IHNpemVvZiAoaGQucHJlZml4KQog
CQkgJiYgaGQucHJlZml4W2V4dHJhX3NpemVdKQogCSAgICBleHRyYV9zaXplKys7Ci0JICAqbmFt
ZSA9IGdydWJfbWFsbG9jIChzaXplb2YgKGhkLm5hbWUpICsgZXh0cmFfc2l6ZSArIDIpOworCisJ
ICBpZiAoZ3J1Yl9hZGQgKHNpemVvZiAoaGQubmFtZSkgKyAyLCBleHRyYV9zaXplLCAmc3opKQor
CSAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFEX0ZTLCBOXygibG9uZyBuYW1lIHNp
emUgb3ZlcmZsb3ciKSk7CisJICAqbmFtZSA9IGdydWJfbWFsbG9jIChzeik7CiAJICBpZiAoKm5h
bWUgPT0gTlVMTCkKIAkgICAgcmV0dXJuIGdydWJfZXJybm87CiAJICBpZiAoaGQucHJlZml4WzBd
KQotLSAKMi4xMS4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8v
bGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
