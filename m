Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id ED8ECC021AD
	for <grub-devel@archiver.kernel.org>; Tue, 18 Feb 2025 18:03:47 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tkRvE-0000OM-0I; Tue, 18 Feb 2025 13:02:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRvA-0000IB-Oi
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:02:12 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRv8-0004vF-Ec
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:02:12 -0500
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51IGMa0W008573
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:02:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=N/yR953DddtpOEBAzV
 GkndVCbtXtSwc+EVOoBLhPST8=; b=mMgDuTj/ubBn1HOQbcBUbp4c9dbXFYUHFs
 vLz0iRHDbWmcb7ESgFbetfUjI1ACjpLi67DsLoz/L2FSnuzmBHaRF5sysXTuv48J
 MZIQOkYapCJQh93nKctaiWodJi2Vf+RQ8kMz34hehVaKw8INDWYkFF+RFLAdjB/S
 hxfCE8gWHvEDQSDjJ2I2hokchWyye2sAmDWDKqq6gnhBasjkNJJUUwX02wpGJLzB
 sZ0oKqTYwcYpYAxDiu8Crod8NA2Mcw+QrCD+iz/EM1WKWueDMYEtOtSWmcBfgy6E
 iV3FB1+ZVaSQ1/9aOCr6f1F6bXgxjME3Sb1bXH7Yfm+WMt2cDspg==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 44thh077uv-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:02:08 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 51IHc7iY024903
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:02:08 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2044.outbound.protection.outlook.com [104.47.55.44])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 44thc9cjhu-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:02:08 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Vr2TD+68HXQlKJj3zU4lj2Im3Po6igchwocJJhCcxxUOiCvFQmLF8ecYYISaob4S/CK8dx0IeZCR022lB1f/akFqHEyjJxDfubaEpv9HDqNsyD+XUNThbQURFGEGnw7tHLwSDPlfdfFtmXHgWjuNYIShEwYunLyBrRi72e15SBBCJ1hRvXKhh7fHOJH6ft3hJ4Ni7jNX+GO3N0XVGwwXdiZ4jo/z8RDRrDa1Vmt+WABOZxaR8ALFmDN8KtmoTDfuRBY9CAr8M1brgQslJb94U4vn75xM2QHuywCywTXg7bdU+YlhhnK3i55KE/J3xHsC0WZg5SNCtoiwYfon8VR3Sw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=N/yR953DddtpOEBAzVGkndVCbtXtSwc+EVOoBLhPST8=;
 b=EUPsAX1PauwH2Qi4DE0dG8ucmHNYAy/XSXG3h6JsKV5SLQy6jc8nhUf7YZyDhnKlMny85Lj49uWsHaGmoBSYpr8rxHvuqk0XZ9c5e8SjiruJMKhO81TAzzmMRt76gs4RhWzXWOuO5Gjm0TwuWLgeAf8ThJjATNEGc+TpgE65ZoWHmK223P+4NSG6DcFxwi8J/wF6WdKI+xCAAvO534w8jW8JDzWObem0V3MDuEmN2Eo1NHl8NKOSN6Vro0RBbH8TejGMetkEyPgtgzOhTLwS/nCLHkSs+fk1lGLvzLWyHFFyw2mY7PWsA3940eTK4DrZjNCYxfWv771X102tWr8VJw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=N/yR953DddtpOEBAzVGkndVCbtXtSwc+EVOoBLhPST8=;
 b=GRJv8ZPxDxa6Hp0XpgDlWfhBlwBRcGS/VC6KzsI+q4QcWwlGk3bC4apZDeD769n4Ek4QsvPELGaT7ZebVXxD9lbN0L9wjwR2ZOp56wDKWix3CADnqzABJuJgD2v/u8yC/eGEFICj6rp9zgnMCFob1Wu/wm8pDOtMsVHxCyNCTuk=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by IA1PR10MB6267.namprd10.prod.outlook.com (2603:10b6:208:3a1::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8445.16; Tue, 18 Feb
 2025 18:02:05 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8445.019; Tue, 18 Feb 2025
 18:02:05 +0000
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 13/73] fs/jfs: Inconsistent signed/unsigned types
 usage in return values
Date: Tue, 18 Feb 2025 19:00:19 +0100
Message-Id: <20250218180119.16617-13-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
X-ClientProxiedBy: WA1P291CA0021.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:19::21) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|IA1PR10MB6267:EE_
X-MS-Office365-Filtering-Correlation-Id: 3a158635-a285-47cd-58f3-08dd50465a51
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?fQ16rrYcl2D7hp3axqO7vNZMfVnXG3MdG195XHcVlyCK5TNgb6KcEf2Uhp9n?=
 =?us-ascii?Q?HB8UwqihvgeYegeMCY1a67we3IJivAxBF9XFmbafW7krF4uOhSdbnlYDDbKT?=
 =?us-ascii?Q?a/woX5jqCsCy9ZHA8luyNaXjO1wB87CtXV8hHBp0w3e5fInTUYHAwmG1Qoc+?=
 =?us-ascii?Q?UQjwbgoNDCEXPnEI0vK40KypwcLa3bTep9WvPJgqjZrJYB5+D1kHhJR9/UT9?=
 =?us-ascii?Q?cIhCbB55PpNh6c2lhs6kU57UkrUIqwrMNWjP+CZ/Sgofz0QAgAz0COSQVvUC?=
 =?us-ascii?Q?caRp9mvlYb4AgaIhzXV0yKr7JWWzbRvhVMXq2l2dT0Z508Y++iwozpeI8LBG?=
 =?us-ascii?Q?fbP9tOm8B5ICBgrPap3PL+PeYA2yCOOhGXXAR2EOvN/bGa3rnir1Lfyl+tAQ?=
 =?us-ascii?Q?aYpvBw6nMJkKg8bxWi0ErYYXB42KH6qYzyc/x6OVfpHbcffKqv7Pg5CIN0TP?=
 =?us-ascii?Q?enz6Ot4OBdU6jEXDX2qjVZEIAxneJ1T7nNHK5DgCupqSYnBVJE/AP/jxLic0?=
 =?us-ascii?Q?UeJpWGIygdO5ZAb1TCc2MPSkVMBEPIXsJ0RZxN7VLU0VVsrpTM/gXetyE5Tn?=
 =?us-ascii?Q?/0v+vYrShX5Qe2VStpXhAEhY7Ge8l3aFAfOQV1bAI63ef6LjBveTItYhbvXe?=
 =?us-ascii?Q?F46LHsdjeZ2CbytEJAfT2d3DP+gbC0az+qKVGa5XmlGX60VAumDphtRdGj+M?=
 =?us-ascii?Q?lt8Dyr+ig+kmyT5PsmTqOHMvIF//Xo0Me46Io7FjqACKlk/pWamKws96W73Z?=
 =?us-ascii?Q?SXCNtomgPaqqyLhUqdvWU/PfCfEOFP2vrubbxWzDKtAnCSh/FWUNIrvdhxr7?=
 =?us-ascii?Q?PGRfSb/x9Ad8+PdiEQwLSzHZv+hx7GKanV09D2MvPHc2jaHBFMWQYEbpM5/4?=
 =?us-ascii?Q?qcFOyju7wV1KZSyOBiOAzG/5IaujwIAVYX6OFMzX9IH4l/KEmoeeZvSTa4Zo?=
 =?us-ascii?Q?I7gp+dqSZAhxsVGYP/lfowyOb3ozeMMi6J6t8eKg9Ut5VqJMj2R963XvWM6/?=
 =?us-ascii?Q?zDEB0GtRCkmn9ewJce13wIupcoagUw9Qq/IuDfcH3EGZce4UCgjHd9i5ykxN?=
 =?us-ascii?Q?X1I1JX5ymSKyHpwhJjO+ugrT/m2S6jhbkqmNUcK03HS6b54gj0qlalhES4VI?=
 =?us-ascii?Q?CYJImyUHayTGPVOen6pUqPvFI3sf1EClKjmy4HfBfyz/Cgf4J0F34aQZN83x?=
 =?us-ascii?Q?JHhQHQFXQMiCDPQmeO3Hv6HX5WmjJzK9FaU+IvQLxeTIlkpYI/EvDh4KgE+S?=
 =?us-ascii?Q?66JokV5cSuWTIbhYpNw54n7AmfGh68hb5r53ZzjVo6csMWSawFzWfJL104zU?=
 =?us-ascii?Q?m9cl1aKPL6N+aBz3UUg6pXlmDBxHORi7KHCGZN+BVgwdwPc0Zlsj1YtP7SiG?=
 =?us-ascii?Q?DhRAZjU5QKCwOgHULBHubx/k5U1N?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?mLUGlbm8gobW+glyio7nk6UK6uc4bQLBitX8z02PZBy3XCdEtrNelTreLzH7?=
 =?us-ascii?Q?1gRxp+8Ut3zCAO8R/g7eGEhWuyj8VR0g6UIUuvIMn8A1BpQXTFTN6e0nrdEi?=
 =?us-ascii?Q?DhRGZkQsZGxbsFb+yhFiAnLMDM4C6Wi+H+P1sANZtFSXw3sdzmQc0HphKNlA?=
 =?us-ascii?Q?KN9qNYF4HJT/ojUada+zypGv9na+QSjvv2hVzxumYpYyEFx4TA+++rLaS1h8?=
 =?us-ascii?Q?+r0F5WXcFcAAMfN+QmXh9RBNSsIDje8QuX/C2h37RYXcD2ikkbU/5lXXTVa4?=
 =?us-ascii?Q?slP260fpZNxdaxIX3A4/wJdXzVvOs3F8o9Ma5PG0kcU3GMGpOqyh15sxUy/A?=
 =?us-ascii?Q?YRNuWN6EYPJ50uBkDCaP8HozX6Pz0wu0whSZAhDlJ73+/TIA3MWwni4BTH7f?=
 =?us-ascii?Q?wGYXUIXZ7dwKfJAkJVd30WEx5OYwCecb7YpzJM5q6UTHffODxU9igcElVjPr?=
 =?us-ascii?Q?btsT6uC/N9nQjGDWqTqqs/aUuWJMzfeAr7nkSacm46fPI9SWzAO4C0LkgiG0?=
 =?us-ascii?Q?KPX3WiQTd5Ff2xX2kGNckCS/ylFaj1+r33d5wbwD0v7/K4xxCv+diLODIyIe?=
 =?us-ascii?Q?ululO3GD0gcnB8XxVv1+qB2wLjLyjz8TXQ7hhIv93c5YPiCspZ7bvkNIrHxI?=
 =?us-ascii?Q?AxTwK/GGsOIMJMf+95C3TOU7QAbYjnyYefd/ozmd5TloeknqZY4WAIixeBwX?=
 =?us-ascii?Q?Rs3ZPE7indVj4IusIYQqCw/DwEmMeNsxuBBk+imZqDwHT5xFvPgrfax+wuCu?=
 =?us-ascii?Q?qcx8Rll3wg8jaYOt0CnEzhZIS78mn3FwYEpoGIJFiidDwdyYJwomqSzorRBG?=
 =?us-ascii?Q?RC7Dd5qtMVXiF3ZeAjjfrfuAFV3j9u8pJp5yoCWXsZU3urdh4IkyOjeQY91N?=
 =?us-ascii?Q?7qil+Bmcys8U+tdCB4efTJI+vrfDZINHzBHxWOJqinazKr02lbkktHkd2jeo?=
 =?us-ascii?Q?zUq2rkS9bs0/ugFrC9bo//YG4fOxuFnZw9N2iVinea4O6QmFSLT24lGN1thF?=
 =?us-ascii?Q?x8+I6lVvt5+MSXM2lUVwWreFiVLCezOKKCXFi1OBjTqBhUzvFrvUTEpXzqVD?=
 =?us-ascii?Q?E3aw7N6ZGrjeak1AHnoVFUGvhnCSHaEoKwuwLXzwnUkiXvmTzsld7+3p2BO6?=
 =?us-ascii?Q?NQoV1PNTipkpOREasmW3QDPV5Q7zCT84JaiMvuVkhRjWC7x8J5/SkLxOGG/5?=
 =?us-ascii?Q?rDACaCfOEVFqFkDICJExUBruRSqu7dUBrZ8ps/rBHn8WfIZ1f2NjB9MHEMx4?=
 =?us-ascii?Q?Fi4a6IelaxnBxRPeTqBxevZKsf/KTuO7Zl9i6QIIxul3OvDwHVxO+DGgci16?=
 =?us-ascii?Q?yIW3fPEtMJ2uGdqQy1V8zeMueY4EERkcbkjZ1o+1RcuN7WEsZHk+fB/eEEfo?=
 =?us-ascii?Q?muTIM/UnILKXhrWjyZZNVT0PJl6bg9+VrDWPRM62ruVZgZ+CuABiDEASKxPw?=
 =?us-ascii?Q?QoRn+KU8LsddnJU2w/NOdYUEnFgrp/mhmSJDLUBfSx7FDOkoh+yVnOhmYPpd?=
 =?us-ascii?Q?vo33xzpATy5LR9TIttuTg/l1QwkBS0wTCQRo+CgfG2/7Lojs1xnA6SVwEkKN?=
 =?us-ascii?Q?gcuhSqm2cSxt8C+53xGTbNb0uUjA4Ugl42rwQH2xBDyI6XGCgVVFR8hGM17Q?=
 =?us-ascii?Q?qQ=3D=3D?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: wpCPts8xziLu42xM9nh3I5rVYGyU66rG4hDc8nlVM3PLuAIiz3OuEZgGNJV92QopBnobFqTtO3JEnSVK/FH6yuK9RoBtIlr41mcTNa6IaII6QOv+L1dc1Zo+3VaakmZs4U6+oJfp6mCxKVTyIV5wlY8uwgSA9jglLmhB/Qt4lDIT1nZlDqbe+HBBl6zdo12cTyfXEyVdBiqHV9y9GiQBcNN0HuLdGGDeYjmB8SSLBMqdo1WIXIer0rXlAT4doF+yR20lomaDIkJdC4or5XO7iAu7SWjwRPWJ+DNoMRDhXcoQDm1Y+bAetBQk18pDAyAk18mLjvicE3CpI0OHmsQHTeMiBfq8hoi8N506ARnFejoXFBQjeSf1W705q/VQG+iq1k9TwYW3Ke/7HTMBOLLonbGrpzhiEQnIAMYfiY0h+30NqK6OrS8uwCzsxIK8XbBZ0KHe+euKzoPT9mC7sgfvtXv6+CCq7FyfwVYakKIAVf4Of1kAcxtIFiEwVTZ4DHszoxoed6UY+B8SvhChf8cChTyBnwJlacFXI/wMuwHH4TffNhCt2DHRp7fBox9qjn/v7xWbR/74H9UZyPEWeHKVmz9w51jLAUGpH1eSToB2obw=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3a158635-a285-47cd-58f3-08dd50465a51
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Feb 2025 18:02:05.0443 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3D9JRwua2Qguwo1s7k3VvBGKpZrVAJjevFKbBr+otlUp334E9/m3UDxIqKsUKcvs9Bpqfa+iKRmqH97VC8UY7A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR10MB6267
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-18_08,2025-02-18_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 adultscore=0 spamscore=0
 mlxlogscore=999 phishscore=0 bulkscore=0 suspectscore=0 mlxscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2501170000
 definitions=main-2502180127
X-Proofpoint-ORIG-GUID: 2qCTcaouYZGLB0tvczH6yNW0W1pB_vYO
X-Proofpoint-GUID: 2qCTcaouYZGLB0tvczH6yNW0W1pB_vYO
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

RnJvbTogTGlkb25nIENoZW4gPGxpZG9uZy5jaGVuQG9yYWNsZS5jb20+CgpUaGUgZ2V0YmxrKCkg
cmV0dXJucyBhIHZhbHVlIG9mIHR5cGUgZ3J1Yl9pbnQ2NF90IHdoaWNoIGlzIGFzc2lnbmVkIHRv
CmlhZ2JsayBhbmQgaW5vYmxrLCBib3RoIG9mIHR5cGUgZ3J1Yl91aW50NjRfdCwgaW4gZ3J1Yl9q
ZnNfcmVhZF9pbm9kZSgpCnZpYSBncnViX2pmc19ibGtubygpLiBUaGlzIHBhdGNoIGZpeGVzIHRo
ZSB0eXBlIG1pc21hdGNoIGluIHRoZQpmdW5jdGlvbnMuIEFkZGl0aW9uYWxseSwgdGhlIGdldGJs
aygpIHdpbGwgcmV0dXJuIDAgaW5zdGVhZCBvZiAtMSBvbgpmYWlsdXJlIGNhc2VzLiBUaGlzIGNo
YW5nZSBpcyBzYWZlIGJlY2F1c2UgZ3J1Yl9lcnJubyBpcyBhbHdheXMgc2V0IGluCmdldGJsaygp
IHRvIGluZGljYXRlIGVycm9ycyBhbmQgaXQgaXMgbGF0ZXIgY2hlY2tlZCBpbiB0aGUgY2FsbGVy
cy4KClNpZ25lZC1vZmYtYnk6IExpZG9uZyBDaGVuIDxsaWRvbmcuY2hlbkBvcmFjbGUuY29tPgpS
ZXZpZXdlZC1ieTogQWxlYyBCcm93biA8YWxlYy5yLmJyb3duQG9yYWNsZS5jb20+ClJldmlld2Vk
LWJ5OiBSb3NzIFBoaWxpcHNvbiA8cm9zcy5waGlsaXBzb25Ab3JhY2xlLmNvbT4KUmV2aWV3ZWQt
Ynk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+Ci0tLQogZ3J1Yi1jb3Jl
L2ZzL2pmcy5jIHwgMTUgKysrKysrKysrLS0tLS0tCiAxIGZpbGUgY2hhbmdlZCwgOSBpbnNlcnRp
b25zKCspLCA2IGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9mcy9qZnMuYyBi
L2dydWItY29yZS9mcy9qZnMuYwppbmRleCAzMDI2ZDVhMGIuLmMwNmQxNzRjOSAxMDA2NDQKLS0t
IGEvZ3J1Yi1jb3JlL2ZzL2pmcy5jCisrKyBiL2dydWItY29yZS9mcy9qZnMuYwpAQCAtMjc5LDcg
KzI3OSw3IEBAIGdldF9leHRfb2Zmc2V0IChncnViX3VpbnQ4X3Qgb2Zmc2V0MSwgZ3J1Yl91aW50
MzJfdCBvZmZzZXQyKQogICByZXR1cm4gKCgoZ3J1Yl91aW50NjRfdCkgb2Zmc2V0MSA8PCAzMikg
fCBncnViX2xlX3RvX2NwdTMyIChvZmZzZXQyKSk7CiB9CiAKLXN0YXRpYyBncnViX2ludDY0X3QK
K3N0YXRpYyBncnViX3VpbnQ2NF90CiBnZXRibGsgKHN0cnVjdCBncnViX2pmc190cmVlaGVhZCAq
dHJlZWhlYWQsCiAJc3RydWN0IGdydWJfamZzX3RyZWVfZXh0ZW50ICpleHRlbnRzLAogCWludCBt
YXhfZXh0ZW50cywKQEAgLTI5MCw2ICsyOTAsOCBAQCBnZXRibGsgKHN0cnVjdCBncnViX2pmc190
cmVlaGVhZCAqdHJlZWhlYWQsCiAgIGludCBpOwogICBncnViX3VpbnQ2NF90IGV4dF9vZmZzZXQs
IGV4dF9ibGs7CiAKKyAgZ3J1Yl9lcnJubyA9IEdSVUJfRVJSX05PTkU7CisKICAgZm9yIChpID0g
MDsgaSA8IGdydWJfbGVfdG9fY3B1MTYgKHRyZWVoZWFkLT5jb3VudCkgLSAyICYmCiAJICAgICAg
aSA8IG1heF9leHRlbnRzOyBpKyspCiAgICAgewpAQCAtMzEyLDcgKzMxNCw3IEBAIGdldGJsayAo
c3RydWN0IGdydWJfamZzX3RyZWVoZWFkICp0cmVlaGVhZCwKIAogICBpZiAoZm91bmQgIT0gLTEp
CiAgICAgewotICAgICAgZ3J1Yl9pbnQ2NF90IHJldCA9IC0xOworICAgICAgZ3J1Yl91aW50NjRf
dCByZXQgPSAwOwogICAgICAgc3RydWN0CiAgICAgICB7CiAJc3RydWN0IGdydWJfamZzX3RyZWVo
ZWFkIHRyZWVoZWFkOwpAQCAtMzIxLDcgKzMyMyw3IEBAIGdldGJsayAoc3RydWN0IGdydWJfamZz
X3RyZWVoZWFkICp0cmVlaGVhZCwKIAogICAgICAgdHJlZSA9IGdydWJfemFsbG9jIChzaXplb2Yg
KCp0cmVlKSk7CiAgICAgICBpZiAoIXRyZWUpCi0JcmV0dXJuIC0xOworCXJldHVybiAwOwogCiAg
ICAgICBpZiAoIWdydWJfZGlza19yZWFkIChkYXRhLT5kaXNrLAogCQkJICAgKGdydWJfZGlza19h
ZGRyX3QpIGV4dF9ibGsKQEAgLTMzNCwxOSArMzM2LDIwIEBAIGdldGJsayAoc3RydWN0IGdydWJf
amZzX3RyZWVoZWFkICp0cmVlaGVhZCwKIAkgIGVsc2UKIAkgICAgewogCSAgICAgIGdydWJfZXJy
b3IgKEdSVUJfRVJSX0JBRF9GUywgImpmczogaW5maW5pdGUgcmVjdXJzaW9uIGRldGVjdGVkIik7
Ci0JICAgICAgcmV0ID0gLTE7CisJICAgICAgcmV0ID0gMDsKIAkgICAgfQogCX0KICAgICAgIGdy
dWJfZnJlZSAodHJlZSk7CiAgICAgICByZXR1cm4gcmV0OwogICAgIH0KIAotICByZXR1cm4gLTE7
CisgIGdydWJfZXJyb3IgKEdSVUJfRVJSX1JFQURfRVJST1IsICJqZnM6IGJsb2NrICUiIFBSSXVH
UlVCX1VJTlQ2NF9UICIgbm90IGZvdW5kIiwgYmxrKTsKKyAgcmV0dXJuIDA7CiB9CiAKIC8qIEdl
dCB0aGUgYmxvY2sgbnVtYmVyIGZvciB0aGUgYmxvY2sgQkxLIGluIHRoZSBub2RlIElOT0RFIGlu
IHRoZQogICAgbW91bnRlZCBmaWxlc3lzdGVtIERBVEEuICAqLwotc3RhdGljIGdydWJfaW50NjRf
dAorc3RhdGljIGdydWJfdWludDY0X3QKIGdydWJfamZzX2Jsa25vIChzdHJ1Y3QgZ3J1Yl9qZnNf
ZGF0YSAqZGF0YSwgc3RydWN0IGdydWJfamZzX2lub2RlICppbm9kZSwKIAkJZ3J1Yl91aW50NjRf
dCBibGspCiB7Ci0tIAoyLjExLjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcK
aHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
