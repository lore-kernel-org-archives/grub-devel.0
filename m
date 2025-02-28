Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6F409C19776
	for <grub-devel@archiver.kernel.org>; Fri, 28 Feb 2025 12:58:03 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tnzvz-0002nx-SK; Fri, 28 Feb 2025 07:57:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tnzvx-0002lb-Gn
 for grub-devel@gnu.org; Fri, 28 Feb 2025 07:57:41 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tnzvv-0006BX-8O
 for grub-devel@gnu.org; Fri, 28 Feb 2025 07:57:41 -0500
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51SCfedM008008;
 Fri, 28 Feb 2025 12:57:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=7YwOEaEwYPHqOmu3GB
 OJHMUm6I5sPx/kdy4EBLHfJog=; b=kW95+LQpWu0+IDtJBG/Ev+t8jVCulZkUdr
 UhfMEm6cYqD9ynGgo1Gy9nM1nPAKLwYMSBZDBl4u5kqgj4zFfWlJ7ZO3c7xXT6FH
 i2H7UGydxUNQB6cYDeKLEg3KcKlf+QfCoIrhGRge0csMWKfgUmK7uWauvlsuna93
 6XgwUbk3w9fcLp7LswF5F4Tix0dINPCHGSeN44OVToo80lO+Kx+RX2zn1QiBrDra
 GTWZvNa+C8VqulsLwFt29RaafRzYZSLNxx58GfzS6Xi2NAHYfTVHOsf5FNqJY5ge
 1rgipspj2E411bZcFPV4T7DEds8qhJIBSJNPqy7Pw7QOmb0lKpCw==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 451pse5g1r-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 28 Feb 2025 12:57:31 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 51SBYcXE025437; Fri, 28 Feb 2025 12:57:31 GMT
Received: from nam12-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam12lp2049.outbound.protection.outlook.com [104.47.66.49])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 44y51m6er5-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 28 Feb 2025 12:57:31 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bC3WUaUu1suNsURcu0bZDjp6kSFjb+AcZbDY8lxm7IZXud1sKZ+FRzXJRL/54Ai1HiC7rf8PmjMvs8QFrdK4ohpCL2xXYQFBZnaZWgAtKmm2ZDtBH6wHtmJsVeH7ocIQtbEly39ShLAUqvZe2nrYaKNEEE92H2SzpePO8C7aUibPsRdzOzIQspSKP8Sys+AqfKRbIBAW7kYYzJBIM5jzGl8sIIe0TtP74ZlmIaMqWbdiEQv4r6xcTgDvZie4H/Ukco9vyBWbwlBisTxcq07oQLE62IzMAC+XCMizSuWclSmqYn8hyVP6OkKVNNXvXDK9OJHIWL9a63xfOPO6FcqAIA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7YwOEaEwYPHqOmu3GBOJHMUm6I5sPx/kdy4EBLHfJog=;
 b=a/Z/fZJuBaDDnoI2YTa+1NDTdwNDQEv5+wK6ivunGKOgn34p/ej9MsgSV/rVipjZjD6CtC4znx5bZcoXwWvkTHWwLpJ7FTa8dPFkDPlZQjKW+dulpNag3T1iLQ6uftW9W4vI9b82vy8lSQ4091VA8J3jdxlMWAXeBCPEEZu6m7lfM+A9y84iMw8EEaRPaVPxg1x0+eEHcieLjqai5cV606WBg+qg0rY82Tiu/yVCBOlqxpFvRr7zrUR7+Y9gzn0pXT/Grdl4BjnFVh47wTwPOm9AlH/XPAjjc9PUVUSDupnN3/KhLuKjCqZ1naJB7m2o2xWyGxmTgBbnMNlThwaBrA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7YwOEaEwYPHqOmu3GBOJHMUm6I5sPx/kdy4EBLHfJog=;
 b=lfE5v5ve2FPKOkAV4YslGnZF45FV8SpXVp2rOliBB4gY/0vjxxme4ETKXPveAKpj7qbz6M4A2gWL9NWD3W07g4SU+i7ipp23W9gi9oATAXKCWgdc3m6huXCTp8n4J8mg4dNDAQwlCSkWTx1RsHTCP7Z6Pd2wQIfLBAwug7awDNo=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by LV3PR10MB7724.namprd10.prod.outlook.com (2603:10b6:408:1b4::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8489.22; Fri, 28 Feb
 2025 12:57:28 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8489.021; Fri, 28 Feb 2025
 12:57:28 +0000
Date: Fri, 28 Feb 2025 13:57:21 +0100
To: Christian Hesse <list@eworm.de>
Subject: Re: [SECURITY PATCH 00/73] GRUB2 vulnerabilities - 2025/02/18
Message-ID: <Z8GysaoIHU1BrYxF@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
 <20250221110654.29b597c1@leda.eworm.net>
 <Z7yDi8feZKYOQexq@tomti.i.net-space.pl>
 <20250227110344.45e8320b@leda.eworm.net>
Content-Disposition: inline
In-Reply-To: <20250227110344.45e8320b@leda.eworm.net>
X-ClientProxiedBy: WA1P291CA0008.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:19::19) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|LV3PR10MB7724:EE_
X-MS-Office365-Filtering-Correlation-Id: 147db7e2-c9f1-4261-fb11-08dd57f774c7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|366016|1800799024;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?kBVaqgICclVodnGRphuVgwt7rYEn/qQqGdeMNlZ/uM5wIoftPap19ep41XfQ?=
 =?us-ascii?Q?wGG2KdMytuCoaQLs40mpQ+jMIZrWQYBU8yFRO/eVaPWi2PoALgpdtWDgq1qj?=
 =?us-ascii?Q?Q2PVUqK6nkR3hsjPNoTWFsw6pqy1CGX8qDlOJ6SMuAr3Z79hJUlMq1stNGAM?=
 =?us-ascii?Q?zGPwFA8v5wjcjAJsfrs38T1YF/xWeHoSpWYTGB+aVUfmuvcqYC+q6W7ljNZ+?=
 =?us-ascii?Q?OXMLEjrpoQ8Yf4uGja53SYFhA3jg97guf/bZkUEQe19Io6E/dC4ulUwMEUmy?=
 =?us-ascii?Q?nl2x+RDUiddoMEmM7zY76R6RrFJPGbpnabweCbgezT+pUr7uinFekpGrsl/I?=
 =?us-ascii?Q?3UIR5mUJC24HO9O0H0wPw2jwYLT1lFR8T47vU1VBJklJ3WN/C6hzL4XOzBjM?=
 =?us-ascii?Q?nTv+y9CD4nL7UrJtXZyENl+w6rTDwFPjV1oBJdGBq1Pp02IW3b67y2w3+Rp+?=
 =?us-ascii?Q?m1Hq/lCMlatqlH7RoLmjVe0JQjmB1BF1hzla/CIYH1hQGbdtlaqnLJRghhYB?=
 =?us-ascii?Q?aDrgigMM0P+ZZVIEzh1UpCs6VXhUi3jwWGm37v0pluFCfrCoO750QUbhpp9V?=
 =?us-ascii?Q?vl1LqtF2yXb6XAb3m+0JDX7cEUqNdxJrAxeyMorNtMvRL6AMNZOl8MzFzF8n?=
 =?us-ascii?Q?fyu/13mu9oqIWmmYbW3yExqVQg4k3Fsk1nKLYrtiHGBweOhWiRcc7iVsudq4?=
 =?us-ascii?Q?Fy9pJY82HYYDwgkTgILtAK5q4xm34vNrsFJtD6cOduyMHgXw5BNlR+vCIJbU?=
 =?us-ascii?Q?ISx9g1BxZhrbb7B8p+5EHXEgYdjXG5mvuIom3A6/nzpVIUuPTEWRa4TlQkja?=
 =?us-ascii?Q?f6hTc6d385ByumsnpEQbUi4Gf7awpTycX8NFg9KHCnoy72R53SKzhiTwHYUt?=
 =?us-ascii?Q?3PE15kY4zfIoeNWrri8ZTDOKUAz6IePFCRSI0+X7DHweWvP9EgZXUSyZ+HyT?=
 =?us-ascii?Q?GzxAU2mgg5Q5LdSukn1x1sJTZKWQjF9nRKGuMkM5tTWJ6actGkDmxuPZVqkZ?=
 =?us-ascii?Q?zjnCGsawzjeeVo/Gnwq8nS+hKFE/Y1UWTFGHeiXAaZnzcHZaKECtrTsr+zz8?=
 =?us-ascii?Q?Kc8/buOQ3O9wMJU1hlL76YRyLuAEeXVYRS8ao7hYv3pReCZ5sZ3YO6X+hD2w?=
 =?us-ascii?Q?qLVIhTx+UcKa26WyugJc833DGAj/I+15CtG3AK3Sj5x8ZTNUoRJDNhAI+L9+?=
 =?us-ascii?Q?2uEhZnRfK7oYb4cS4x71B2b7C+DFnRcz18Zd8KUExvoN94dKTRLhSu52mcQW?=
 =?us-ascii?Q?M1wcJnZ9IQh9ZyjLN0KZ9bMHxi4Iq8yLHZRFkY8b7IS0TJ2MyxZszUoPDMFm?=
 =?us-ascii?Q?Niw1bDpMriY73crjzhi3bUGQFfFproj78J3quQE1nqBWmL00YlNAgrqunbRz?=
 =?us-ascii?Q?csP/X7idT8BlDea3OcqccbBl3yFV?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(1800799024); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?CRKQaxEp1PCLhowtIZECCUlCoHwNA3y+litJ10KPNet+so0X+J7m80PPTk8u?=
 =?us-ascii?Q?EizcIijhSTWw38HW5Ei4xiB2ZELc1KvcaHfiy547sxcnrdlB3ZVbKzuAxYcG?=
 =?us-ascii?Q?rC8pyRejCz2aTFEdeCuLksdOMW04mIytsWwykhkQTTe2tKPpDqD41z6S9KAx?=
 =?us-ascii?Q?nU52/sAw+Ic0UpxmQJBGGZ0v6FA/83mZ9Lia62boyEtskhvDwk7pXEgGbcqc?=
 =?us-ascii?Q?RBpiH61xIlXw6f3cXG+vi3z1/iAo9xqys4DJM1jd03ON+T4WeHAicPGnYg5t?=
 =?us-ascii?Q?3TXmeeW1/oii/HxbC6orC0cJAcI11+1IRlXrMgLeFRH18wexs4WxxEaFXs+M?=
 =?us-ascii?Q?6nmh1XOd0tYw0lR4tt5DRCa54/kx6rU9iDzQDxRntK9Z6lWIncFErfgy2BmO?=
 =?us-ascii?Q?e1jJUmBRYDqNkJT3wGYBpo5V6hNU1amtmYJSC+dFX881oBk/LcOPme+l7aDX?=
 =?us-ascii?Q?bcgPvaY6dt8ZIfx6uUy6gXtI35mwaOUnBgvfb2eyBSqkTgUwPPQzDwp5PG78?=
 =?us-ascii?Q?v2bXGfG+bhcaU0wMIv+44dHVshdUAbcFuLeCIOCc2rt43SYvRre9QVkIe6aq?=
 =?us-ascii?Q?MA45JFDwgN7v4WNk0KiULynpBR9ae81I+jnc90SJMksFqF2oug15cKHZm2xe?=
 =?us-ascii?Q?sNQdHGKGJkBgG15FaqWf728fPKnyRMGkZdXzMmZlN8yLFxE64xrmri98g9Lv?=
 =?us-ascii?Q?CrmwZRpKHSjUsEt5O9GpGp4LPnG7dVxHaaj9tXZguJAeyXsWcyNVMXx1pd7r?=
 =?us-ascii?Q?J/zI4lgxE4kANuAjkwPS8QLhuDIj+ektLyrHCjgstEat11Yj2lQ9MSR41ufj?=
 =?us-ascii?Q?IKawW4jK8otC4ixtKoTwrT15OdoJjCbTXzgVSahLKzp2w6iMOLs3FIb4N/5Z?=
 =?us-ascii?Q?ZjsibV27wutK4S9d45GDv8lhVL0QudY1xmnbktWlhwxLIo05TGCQy8StnSQV?=
 =?us-ascii?Q?8hVdHtYDFzgNhPNpHyc8syl/lXQirek5YDn5pypy7x8SiT3RJ4D3SHUxx3M2?=
 =?us-ascii?Q?f93ITA8MSCaNGxtpcH1cuWQcjKRa005Gudl5MF5yAOkLMpTgX86ggA1H+Lx5?=
 =?us-ascii?Q?Hx78fIeU4sAV3Phratqyv4aJJxi3ZYtvlHKCsspjjjSz8lRJLmxLs1v0NdUK?=
 =?us-ascii?Q?yCD8JI6Keb4h74v0Nt5NjcHt2axSFuI7nbNkFDo+WjzClkN5aLt5qMx1A5E+?=
 =?us-ascii?Q?HlI4K5TdRQQQELT1LzjWZxqQSZ3gUtOh7W/8/n8W2on0YkyuejGpAXtICNGS?=
 =?us-ascii?Q?sTMQYeZn9D22ZBdTUQQhrcV45/+nhNh/83kj4z91VaYPA/C+OpZ4zJ+oCeFv?=
 =?us-ascii?Q?fTyvS1wiHz9Mub0WFi0ljUphKl0R7n+EoOE1yVJl0BqH1NXiwtuI9Pz1Pejg?=
 =?us-ascii?Q?wp4CDD/nG44xFRIRhEcytsoYxuIUl0GPqwLOFWxvSSpZzydaPnerfIZMPoTe?=
 =?us-ascii?Q?PA5rx8i36/iyF6yPU0qiWXtI5H8xZRar+UZIaB6HI/nkNUkgt//WB+lNfSAa?=
 =?us-ascii?Q?trgweqaxclp6BA6KyTUq1bZe99cd97jOWxD7HM6GaQlb2nDV8opN1AJz37St?=
 =?us-ascii?Q?zPSafzPwuzMVsSeHHk2YuHzBNjrH1O4FkNtqTy/o?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: JSEYwgiJxOofPIEFrUgXgsfClPJ3zoLK41F/xcs6lVZGFpaWndfWqvAHeRBMAmxKngBU70IKPrzlXJu5pvTkPyqf2j3nGfYgoeiN2ehX+uH95+dAcSKvzZBQJ5/+YCqNdBUNszZ7MV5hTjVx7l31O8GnJkyMsTakgH+IgOgutXayWkiRXWx+UQhooWP8AtXLy9GB9ZfM8as0RxLIXuCSlYLW9/qXVSjHGihVWRDL2Bl3INedSk833erUHRGHXOgriDHplcEhZj1hdhSth9uiO+RkfxCX3oj2XojX5+I9UQ2myY3Wv0xdYDLgOopeEYQrkUMV6EpGRZYIpcg+440/DrV18L0NUxJLXWBq9+xthqxYvrkicsu15KW0Bc8bq5Wx7Uv+eO3yUlwRtMmFp0axggIb3xXOJO2TX1cvHembPNABVNln5+/nyEhZOeaBMy7sBuq0LOtvevuLoGRKjIjSYtYo6GGvmYhmEkMMAOLKiX5jdNAAlAJatRnChba2Z7HFHTf//uo9Vmt58wzJqCT6cNx9bEt4xjCRwfeILJu7jToolUacbWoGhQ9owLc88SncejHBifZdW6EALOLJ10H0UbxnBwgpi37Y0I9iUIVuGN0=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 147db7e2-c9f1-4261-fb11-08dd57f774c7
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Feb 2025 12:57:28.5505 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: AHA4JHtV7KMKvwGRqTjiGiQSWNvIOhKO9Z9zzmc0G1CGuUQHtieQuZWOGEqvQc3TReqlqM/A4HVDkH/zvvy/3Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR10MB7724
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-28_03,2025-02-27_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 spamscore=0 mlxlogscore=559
 phishscore=0 mlxscore=0 suspectscore=0 adultscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2502100000
 definitions=main-2502280093
X-Proofpoint-ORIG-GUID: gTWXygFnTt1eDHLOrkRUgw72-1HR-uWo
X-Proofpoint-GUID: gTWXygFnTt1eDHLOrkRUgw72-1HR-uWo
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org,
 alec.r.brown@oracle.com, b@horn.uk, dja@axtens.net, jan.setjeeilers@oracle.com,
 jonathanbaror@gmail.com, lidong.chen@oracle.com, mbenatto@redhat.com,
 mchang@suse.com, nils@langius.de, ross.philipson@oracle.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVGh1LCBGZWIgMjcsIDIwMjUgYXQgMTE6MDM6NDRBTSArMDEwMCwgQ2hyaXN0aWFuIEhlc3Nl
IHdyb3RlOgo+IERhbmllbCBLaXBlciB2aWEgR3J1Yi1kZXZlbCA8Z3J1Yi1kZXZlbEBnbnUub3Jn
PiBvbiBNb24sIDIwMjUvMDIvMjQgMTU6MzQ6Cj4gPiA+IFsuLi5dCj4gPiA+IFRoZSBjdXJyZW50
IHNpdHVhdGlvbiBpcyBqdXN0IGluc2FuZS4KPiA+Cj4gPiBJIGNhbiB1bmRlcnN0YW5kIHlvdXIg
ZnJ1c3RyYXRpb24gYnV0IEkgYW0gYWZyYWlkIHdlIGFyZSBub3QgYWJsZSB0byBkbwo+ID4gbXVj
aCBhYm91dCBpdCBhdCB0aGlzIHBvaW50LiBTb3JyeS4uLiBXZSBoYXZlIHByb2JsZW1zIHdpdGgg
ZmluZGluZwo+ID4gcGVvcGxlIGRvaW5nIHNlY3VyaXR5IHBhdGNoZXMsIGZvcndhcmQgcG9ydGlu
ZywgcmV2aWV3cywgdGVzdHMsIGV0Yy4KPiA+IFNvLCBzaW1wbHkgd2UgZG8gbm90IGhhdmUgcmVz
b3VyY2VzIHRvIG1haW50YWluIHBvaW50IHJlbGVhc2VzIGVpdGhlci4KPiA+IFRob3VnaCBpZiBz
b21lYm9keSB3YW50cyBzdGVwIHVwIGFuZCBtYWtlIGl0IEkgYW0gaGFwcHkgd2l0aCB0aGF0Li4u
Cj4KPiBXZWxsLCB0aGF0IGlzLi4uIHVuZm9ydHVuYXRlLgo+IEJ1dCBJIGNhbiB1bmRlcnN0YW5k
IHRoYXQsIG15IHRpbWUgaXMgbGltaXRlZCBhcyB3ZWxsLgo+Cj4gQW55d2F5Li4uIEFueSBjaGFu
Y2UgZm9yIGJldHRlciBjb21tdW5pY2F0aW9uPyBXb3VsZCBiZSBuaWNlIHRvIGhhdmUKPiBpbmZv
cm1hdGlvbiBhbmQgYWNjZXNzIHRvIHRoZSBjaGFuZ2VzIGluIGFkdmFuY2UgKHVuZGVyIGVtYmFy
Z28pLiBUaGF0IHdheSB3ZQo+IGNvdWxkIGF0IGxlYXN0IHRlc3QgYW5kIGV2YWx1YXRpb24gd2l0
aG91dCBwcmVzc3VyZSBiZWZvcmUgcHVzaGluZyBhbnl0aGluZy4KClN1cmUgdGhpbmchIFdobyBp
cyBHUlVCIHNlY3VyaXR5IGNvbnRhY3QgZm9yIEFyY2g/IENvdWxkIHlvdSBzaGFyZQpoaXMvaGVy
IFBHUCBrZXkganVzdCBpbiBjYXNlPwoKRGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVs
QGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZl
bAo=
