Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C353FC3ABC0
	for <grub-devel@archiver.kernel.org>; Thu,  8 May 2025 17:04:15 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uD4f3-0002zb-Ia; Thu, 08 May 2025 13:03:53 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uD4eg-0002HK-Lu
 for grub-devel@gnu.org; Thu, 08 May 2025 13:03:30 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uD4ee-0004LM-3B
 for grub-devel@gnu.org; Thu, 08 May 2025 13:03:29 -0400
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 548GqMc6023058;
 Thu, 8 May 2025 17:03:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2025-04-25; bh=wNybnWgALgyy3zv2rX
 rBg74njxIxQWE+H1/5aBquVDg=; b=erqxsRV7XT8HbxWIXnUrsfE6HuMR1ntR3K
 OCT3ifaohx9smHwu0SwzHtXeaOyJs5R+uQu5Ayu7R4/6bB+roZOZJwCmoIV0g0Ds
 UU1ZmaSAn3an5FLl+QbiRLvTEUub6qvb4anqv4x6tT6kOY3dDGfOtlgaUHMROu8i
 /Pn/S7nm4FzZhn4WRyCsok42g2UO/Sp1O/jnQdrkFUEER8ZIr+M86BpfKbaycpRp
 tl7+CzqtdoIcqggKf/M/e9dgYPzygYnKYUJlDT1IjL8oaA0vryvyG0gGYTfcpp/L
 YjjwWIzEoumtdurf3y5DKbNEaeXZui08IEfJafy7ThVijW8Apy/g==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 46h0gr80uv-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 08 May 2025 17:03:24 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 548FsAmo037649; Thu, 8 May 2025 17:03:23 GMT
Received: from bn1pr04cu002.outbound.protection.outlook.com
 (mail-eastus2azlp17010022.outbound.protection.outlook.com [40.93.12.22])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 46d9kbppw5-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 08 May 2025 17:03:23 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JwoRQtdxPA+kzSCMwBKnSychXu/HB4xyg/dI5mM1DaV4DUNQOCg6RPmYeH7utKzRnpkVqui0TUW7k19Xy4J/sWTGNZMNGBniTZZ1zgHRlx5pDU5aPJGHGROWJqa9sdXRB1nAmV26yaKaZRAD1gBItJk46x7/Cz7B5MJRoQqNuXTzTvJQLrcnBI+G9767wNsDrIxCz59h0y5M2OR0oHG95/QJ9rS7f2H49iAHk72P8R3kpfS20fHyfNUmBc4a/ht897vc+rFIRSjlsyxRiQR/uCt58E1joCd85C7xTV+Svb2IZKf4QspqnXoZGc+ue1gODjzdIEDrjA3iHLXLRsd6Ow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wNybnWgALgyy3zv2rXrBg74njxIxQWE+H1/5aBquVDg=;
 b=MSbUxPkTx0civfMe1aEMddun4/8GLy2oIIIUjilg+0X9+wTUjedojZIQCkRmjYnBmYfQPXqjUroeGOfy2aoITNdCZtLljhSLuOUUoAAujXyr1f2eUNoh1G9OjZStQbPat4lZHnj0mIcj10/sUq/e1bedeFg4eWAwCegQF22N/F+C7SGepWMkr9hEHPq3ygAj31Ilb2HILP6vMA23C8sRHp7mILMAKUWrxwu1i/577Od9sKdffVGgJQ+DoUDS25t9VK2fIvgCsyOVsQzKuDF2vTYYMARwQyzAkhB9f9AYgv3X+Q72kyK6TwZMrUBz9VjyFuQQhQV4bMEYeCrRYfXD5A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wNybnWgALgyy3zv2rXrBg74njxIxQWE+H1/5aBquVDg=;
 b=K61L8VIjnJfrI8xwIrxMrZZRJeghwEqwaLO22rVVNUzKmlScwi+eYrM3odfwH8DrGnv8dB/SECwPwrpGvXPVPGuBVWEGl70Qu4SmNVHq6EfMd+4l7yQ7hhGfr5b9qYor8DDxkE4KhLN3l7GTCK1ZhyD9tqiPyXZ0bY0KRTGYO58=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by DS0PR10MB6246.namprd10.prod.outlook.com (2603:10b6:8:d2::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8722.21; Thu, 8 May
 2025 17:02:44 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b%5]) with mapi id 15.20.8722.018; Thu, 8 May 2025
 17:02:44 +0000
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 7/8] disk/cryptodisk: Wipe the passphrase from memory
Date: Thu,  8 May 2025 19:02:13 +0200
Message-Id: <20250508170214.26577-8-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20250508170214.26577-1-daniel.kiper@oracle.com>
References: <20250508170214.26577-1-daniel.kiper@oracle.com>
X-ClientProxiedBy: FR3P281CA0044.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:4a::7) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|DS0PR10MB6246:EE_
X-MS-Office365-Filtering-Correlation-Id: 3c9c5b1e-7078-4d13-c152-08dd8e5226c0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?qTqJYxk6i9kz8rTAPHdTfWIBstXKLWg4CpeV/pp2Kqb9ACT9R3KeOL7r879S?=
 =?us-ascii?Q?KNtwUTWr4qDYeiScwgBxxdTGGbylfenUPy1YYjT9DSkQXdv43e2HKAeWwPia?=
 =?us-ascii?Q?4OsLPySTwh3tygEXp4nKBpZ04LCV4CuNbplW0EwM9EfYI639+cVb1wNpwTah?=
 =?us-ascii?Q?XoPUY6EvDzxsKvBI8vYYSsISBjWIDVeWChqTlRgclJ7Xj7JjUHhegS/F9n7a?=
 =?us-ascii?Q?qwrXmpIiaAkdj8hff3CpTf/qomOFWOBXx2xB4kFUO+f9VmIBN0HzwUOTg9y5?=
 =?us-ascii?Q?8+0nhh0JaZ7yCNc52pMIGWOOUkGFx2rfEebtxj4v4qnOcQQpX7PXBhiPXueb?=
 =?us-ascii?Q?REeeSXKS7XDOzKLZ2+fxlPn+Z27+/yjDrf0VGgJNFQFD+mYts46Fqtnp3GC4?=
 =?us-ascii?Q?RYkkWKTUPvALSc7KiXb1X+vTqJ+eCvFv6MEm+u7Lb+/XjqxiA4Rxq0HFFovE?=
 =?us-ascii?Q?+lw+7pZ6VBKJrqL1EXiHjV9bnT5Sn3ofTXYUTYc1Kam5ueyeTLZi/cGBmfxa?=
 =?us-ascii?Q?ku+gvP0PfGxSvYek+/BRk8OX4Ro02pFJu3c6o+3pwBDwLA3dLt0GwlLMUOYf?=
 =?us-ascii?Q?zU2mNSTUnQbR2Rx+IfSbB1IZWFY5cPhmJhXaZwJebhAike7tSJgORg7FXfPN?=
 =?us-ascii?Q?UzWyGmiEau5ZdpB8+NLwHTWNt2EfdRTuR3WkEHGbNLQRvsH1OvFznEMwYNZ3?=
 =?us-ascii?Q?ospHx08IVG913p/c/00kMNki26vPxj6AIa+odUpC14EQiVXuSeMkkUA5CqnD?=
 =?us-ascii?Q?VYnE4aMjQNn3tPSyyudt0gx7kpM4quO+AWcRUfi8oskTKVCZUkX1ZFx+/ZiC?=
 =?us-ascii?Q?dLjDtvHO2DScmODajDb8nBINLFoX+W07E0JjKrWSf+Zf2yeIYlfCPt/46jfP?=
 =?us-ascii?Q?Y168chJTL5zl2OypTVN7b8E8WNaAqxmIVbFKZZi3sO0cue3JxzA95jKT2JM/?=
 =?us-ascii?Q?TbHoQfJkOaMSKcgGDaAJrp+uuZWKxAyfk+7omirRM7Po7KfHlv3z7f92dZCz?=
 =?us-ascii?Q?JLt8q4PEpeNBRw4mUr2YF5dBVYq2y6v37KH2g3fzkO+acfmffmULR0l3NGID?=
 =?us-ascii?Q?oxt7Ct/Y+LG6v859LYMbPvi3eEzh1MR2xcG9/gDkY7ul4srY1LVo57XdOm3c?=
 =?us-ascii?Q?I8vB/c81D1UNs16VGiTMTGEBY4EwRHzhWjJaM3CfMXJxoxnRyiH0SmzU/T58?=
 =?us-ascii?Q?xrSWaMmEDvQwcujPgujYDl15rRAg4wpAGMl9fbwOIbsNb27PQ9YRgjeIESrj?=
 =?us-ascii?Q?Xt0VenQMIyxwdKmsTlpw/zSMhPeGHIGIS7AvLJm8EX1XjMniyaizSnNG+cq4?=
 =?us-ascii?Q?2kNhRc+zGdaOCY4OPa3iTDZ7T/nuNfAQ5QwUKtHXczuwEZlqnkoU6Zts3nFz?=
 =?us-ascii?Q?gUFoWqF8OsTTZng7ESFytA20yLK7H4hBZ2ocSog1TJO9mVTxSJNwkl1pNexQ?=
 =?us-ascii?Q?upIGqLCuu0U=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?2QFYa7KnHyihIp8oVCSnIt8FeokEy0wX1j5HzaDZveTCqaduGIvHb/BiQ7ZT?=
 =?us-ascii?Q?DaOOvFwn4dMWzo/jqWZ8vFFVW+msJv61aHW5Ar2NEP+zppPqrjvZRGJN81u3?=
 =?us-ascii?Q?r/4tPSgDVLwiLOz+Y+tDaY0Xi6qloQur4Q2B93aMdW3TShkxAgDD5gxFrs72?=
 =?us-ascii?Q?MnvZyWDa+/O4S3zkVw+QDw7mCUflZANdSlw3rMA7GlbMYdcr37QfW1AGI+fs?=
 =?us-ascii?Q?ziK8PpZs6HWM5pQEonE5MbSToVY3cKShx9gOIJp3NnweddErC1MZDuIkJmBs?=
 =?us-ascii?Q?ykR3PzvHiRN7FBRKITNg9+xS3+V7exspHH8UiMTzEhrRHnsVPbzD5OVeRf87?=
 =?us-ascii?Q?fhrCaIekVtd0miNAmEk1pc2QFnNNd/1aCeC2EF0PxTryL6XAqbaBt8C21SO2?=
 =?us-ascii?Q?FZE2MSDE0msQMXaYKBF+r3YeT2qIEr7r2DHMW+nFvg3UyA9aFUdQ/6DMMzYb?=
 =?us-ascii?Q?USrhQQdKvxiZg18t3pKr4HRO3vwMn+OwosS8JDtw4rgQFKrvk/o2kKH/w8Bi?=
 =?us-ascii?Q?hs6mvsidtuXiQr11MqlySWLRbHZsdUz0/pAq3BEBwHIFSSdXgL6LpRSD2UHR?=
 =?us-ascii?Q?jjPDx96rJWbiarOS9gvZ0blOEo2B2voybP12cYIXGhJrsnOYfhHMQlJSI9Od?=
 =?us-ascii?Q?HQ5cXVpsIgwXnoOvC/+rXbmKQZIuYAP9mPoiP9yzgpFDDpprHDhudwZgwMu8?=
 =?us-ascii?Q?ztDVtPyIZ6CUMWNs2whiaMUjTVYXht7/xYO8+5zYeWqk5ZOawock69nbdKMX?=
 =?us-ascii?Q?njwqogkEMFCEsU6gD/giFtzVWbRVOVQHWPIolVrB7utrTr44ezbGhBKvw/Bi?=
 =?us-ascii?Q?e3fVyFPSGfoN2EY3j3dAnYg9ljInu8uFZ8y/5Njqkkl/w+4iDBsK/ROVM3G6?=
 =?us-ascii?Q?tIW6x7+ZtbW9hpGI7QvIL8o3AN18SIbhQ7GKYM0baJxrMvaNP7bE4nVfv5c/?=
 =?us-ascii?Q?EHdkOPWc3HMDc88wzPO2q3st7zEd57t+UiBrTH0rfjVsvYNfRUBCmdf5voFw?=
 =?us-ascii?Q?j4ahg7kN8Z3UTbRFdG3T0W1GJaaaAuYjipHQBb17WtRk9CHE1RPpUMV69rNu?=
 =?us-ascii?Q?f90CYEOYWudVMtheYd2XKbdEw7naEO+4vONmJDObNzWaYpTx7XOEqpAHy4V9?=
 =?us-ascii?Q?f1nj28TXPQ+B+pApdhganPLuubdnIJ+3lSSo2y3UaBL4+vk9PSV/z7D8daVb?=
 =?us-ascii?Q?0Gz1g0b0x5pnv2V9QCZS5E9FtyM5vrMnnFwtq1PtbOjQZ6wnnuZGYnww2DXp?=
 =?us-ascii?Q?bJSdp6STuWjo1s7uH2D2GnLu2ITDJY6P3zMz16cpQIGNaltfM9BB9TlHFKhv?=
 =?us-ascii?Q?KnkGIXYG8OwtwIOsKV0RyYaUcbggGltHn+C+l3OldNuYdVvHhNppz8D7/mxh?=
 =?us-ascii?Q?dvF/azU1FDFdD+m2Ca07i6fZn2VAZ0W4ZZVAX68xJ7XW+dpeHcZtFnZtR7eH?=
 =?us-ascii?Q?/gpX8JSwjYMKJlZ7s0VJXIRI0CZpXIGWSlcO80eSE6MHJBTLGoVuft9xl+Rf?=
 =?us-ascii?Q?7H6GeuFRoL4z5BTAQ7I8lUrCGfHh7U+lsBdV6CHfcmvAHcvjwXT+RJnTfqcx?=
 =?us-ascii?Q?Wy1OPshSF79J7Swg3PwKJoVFz8Ao7c3j817WGNKo0cz7/6WcAxL72bF4wgDC?=
 =?us-ascii?Q?6w=3D=3D?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: OquUZMveX6Fn7bG81xpdvucneJS7q2mlLq1casEIh4UWwmOdPTXkPl8yYIfyNrmAai6rvae45A41OvG5kZBj2PXxGeFfxoAF/NS19zIxWjyf88y9GOauSPaKrpQFEq4UrBi18mCmGwusg7M6R/YLrNM6kREGqTvXHwAK1LbDwCMPE+ADcPAr8MYR4qa/d8oxL/cRMfavoG7KS23tGyDCPluxco6W3Wto+BB2LXOBXfxXN+Uw3RK9PIxmjB7mJo+oV8WVUcAjRkjE21fUtgbBE0kVhRY8boSlAYI3wV4TkpSsEx4PhgZZPQpAxkWmxOtvXG+rUXAsfnQEQoKAtxiq5DWFZuOxEZ6i16tqqGRGJpD2xd5LV/fcwja/BP8I52YpwN/W2RtkVmhiU2iQ0jCHXyz64mtLJAqAYULs/VOKUSL2P47QGYg6JktYkA/Qbv+VNC9jQe97WAKjdJIb5diiF8cMP/uWGFhkRPTg78ZtbPzi2eHraoDMcpzxzKXGDx0MkirXGfxD3RZ0fGOxiJbUy11NK18zcPh0Z6QvaWv9YJSsOHbc/jhziY2hWIuExGKnqKUtdzhcvikxWEuIbszRi5SjjNGk4N3r0u+A6X5dFG0=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3c9c5b1e-7078-4d13-c152-08dd8e5226c0
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 May 2025 17:02:44.6137 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CDDzrtuloIwAn4gETLgPP6UFkxbljnBN2BKDv094rf09gR1FPwkfU0DPd8iMTvRrZAiIU8WxgZ2oQeUs7TyVsg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR10MB6246
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.0.736,FMLib:17.12.80.40
 definitions=2025-05-08_05,2025-05-08_02,2025-02-21_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 bulkscore=0 malwarescore=0
 adultscore=0 mlxscore=0 spamscore=0 mlxlogscore=999 suspectscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2504070000
 definitions=main-2505080150
X-Proofpoint-ORIG-GUID: jMvvEIgsOgscpJwhXaZiz1kDbcJOoO8Y
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNTA4MDE0OSBTYWx0ZWRfX7+1huQVCHgFZ
 9rc1pyyykDJ3SPFqr2Z795aKV1tXQf32sfmaVNPtuXG8ibzilBRx8OMIMY1ysp+XFiWYDfJIhXX
 2mdbLx8EVVLX7NMO0vcjlDveKYhTlO7YTJRhUlpzo9wBjIvvhZSngovLSsJwN1ZWzT1UjEuxB3d
 /5nplBDOX6MnRnhz8XS1hyksqXBIlMiwt0qV24JW0X2OUovUzHSJwvtIhef0aRzDfe6jLi8Xqjm
 aYi/leWa6wjWtEBkJ52JXddr0lkdsT9wqWES4kO2LZe/kJ2QDRa9zpNs5U2kg4rJWduDzdTAp4N
 5wFRffDpouuGgRUTlzcUSM9T/BkhCf0lcWh9kKZZyIjKFBbOwu57tS9JUVbSbyupdAVsKeKX+6n
 qO2L+YYs2HNPwm9dJVQ3EcGyNH3tk0Pd9lpxoaK4JY6fq80tlnshUeGKW6mtwSHdPAhBNBaw
X-Proofpoint-GUID: jMvvEIgsOgscpJwhXaZiz1kDbcJOoO8Y
X-Authority-Analysis: v=2.4 cv=XqL6OUF9 c=1 sm=1 tr=0 ts=681ce3dc cx=c_pps
 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:117 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:17
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=wKuvFiaSGQ0qltdbU6+NXLB8nM8=:19
 a=Ol13hO9ccFRV9qXi2t6ftBPywas=:19 a=xqWC_Br6kY4A:10
 a=dt9VzEwgFbYA:10 a=GoEa3M9JfhUA:10 a=pGLkceISAAAA:8 a=yPCof4ZbAAAA:8
 a=kUC4LSZkJp2w1NxtiZYA:9
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>, dfirblog@gmail.com,
 eworm@archlinux.org, glin@suse.com, mbenatto@redhat.com, mchang@suse.com,
 meissner@suse.com, tpowa@archlinux.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RnJvbTogTWF4aW0gU3VoYW5vdiA8ZGZpcmJsb2dAZ21haWwuY29tPgoKU3dpdGNoaW5nIHRvIGFu
b3RoZXIgRUZJIGJvb3QgYXBwbGljYXRpb24gd2hpbGUgdGhlcmUgYXJlIHNlY3JldHMgaW4KUkFN
IGlzIGRhbmdlcm91cywgYmVjYXVzZSBub3QgYWxsIGZpcm13YXJlIGlzIHdpcGluZyBtZW1vcnkg
b24gZnJlZS4KClRvIHJlZHVjZSB0aGUgYXR0YWNrIHN1cmZhY2UsIHdpcGUgdGhlIHBhc3NwaHJh
c2UgYWNxdWlyZWQgd2hlbgp1bmxvY2tpbmcgYW4gZW5jcnlwdGVkIHZvbHVtZS4KClNpZ25lZC1v
ZmYtYnk6IE1heGltIFN1aGFub3YgPGRmaXJibG9nQGdtYWlsLmNvbT4KUmV2aWV3ZWQtYnk6IERh
bmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+Ci0tLQogZ3J1Yi1jb3JlL2Rpc2sv
Y3J5cHRvZGlzay5jIHwgMSArCiAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKykKCmRpZmYg
LS1naXQgYS9ncnViLWNvcmUvZGlzay9jcnlwdG9kaXNrLmMgYi9ncnViLWNvcmUvZGlzay9jcnlw
dG9kaXNrLmMKaW5kZXggNTQ0YTMwZDYxLi43MDY1YmNkY2IgMTAwNjQ0Ci0tLSBhL2dydWItY29y
ZS9kaXNrL2NyeXB0b2Rpc2suYworKysgYi9ncnViLWNvcmUvZGlzay9jcnlwdG9kaXNrLmMKQEAg
LTEzMDIsNiArMTMwMiw3IEBAIGdydWJfY3J5cHRvZGlza19zY2FuX2RldmljZV9yZWFsIChjb25z
dCBjaGFyICpuYW1lLAogCiAgIGlmIChhc2twYXNzKQogICAgIHsKKyAgICAgIGdydWJfbWVtc2V0
IChjYXJncy0+a2V5X2RhdGEsIDAsIGNhcmdzLT5rZXlfbGVuKTsKICAgICAgIGNhcmdzLT5rZXlf
bGVuID0gMDsKICAgICAgIGdydWJfZnJlZSAoY2FyZ3MtPmtleV9kYXRhKTsKICAgICB9Ci0tIAoy
LjExLjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpH
cnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5n
bnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
