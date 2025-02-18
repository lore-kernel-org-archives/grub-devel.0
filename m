Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DA488C021AA
	for <grub-devel@archiver.kernel.org>; Tue, 18 Feb 2025 18:03:52 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tkRvq-0002Ff-LU; Tue, 18 Feb 2025 13:02:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRvn-00024I-6X
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:02:51 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRvl-00052I-Ea
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:02:50 -0500
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51IGMXKI010308
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:02:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=aDLnj2UwJNLdsRMIeq
 JsKAiSXX6lfFbE7D/0yCf/EVw=; b=F7ypShjRNY6O+EJ04PWBRVp/e46YYJqphu
 c0NjOCzrP4joLXEhGLtbw7/crRK5dS62k3TT2P0JNqs6X9BQQ33XmqyOyGb9IdCO
 E/FbT6Vr/dT2UW6Q9UbpcRUtTq8ESm8vkjcaxdHbxyCyIaCO6QlqzSAfKwp+NAAa
 RjwD3ObCiclzwKwUfzmv/7p+l/Ja/8GjLbPXDuVEQeUA6m7EzRVNuNhRM42rW9cH
 5eGUlml9mSKm5phIvVWddcK/3p59FwB9O/T6dD6D9Wk5S6HRFM/GbdkGYloZcKDe
 fHPlQrQ7Jpy9QYkG5+f0/saWXk/0X6r+rB0duObeIPcnmJXdFsOA==
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 44tjhsf7g7-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:02:48 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 51IHO4aw002115
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:02:47 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2047.outbound.protection.outlook.com [104.47.55.47])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 44thcfns7r-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:02:47 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=k3HK5qk/Y1hjidAUKR+y+OkRkS1Xo1hc3Gv4zxaNJzEiO2CgbMPrcR1SMm5ETsR1HIZXbYScaCJ9SZYddFMtlQU0CM+5HW8Kt2xuw1pp7/jalAzTOm53lc+WOX4Kzb604RtsWSEu5SHCutvTmk6g3byK/x3JcO75w5aBtR2mHK2RxOhoaLzxJ0daLjeGOeHq1weZKqc6SKzK7nEc0ib9utm0owDkKsXQMt/iLeBw1fkbsJACWEJt0G2WbflMBDaGBRCuKQnp+Vh415QJNx0xYOb9G+96XJbuByeId7rJdwUgOV/1JlTOFOMbkG7mXUrqrDkcmuoiJJKdQrcyGuMFJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aDLnj2UwJNLdsRMIeqJsKAiSXX6lfFbE7D/0yCf/EVw=;
 b=eRDG9KKw0ubEvf2Y8iqUEbmJbNC1gwV2a1/26DpuYn1KbpWo0Orz1I2YWdqxmwxx1gdDeths0/SELzajjBtJ6lwryopfS7zi2PLjKM8wgjMQgEFAXcWBMulkrm3aha8RwPshWymrpC8x4et6SRJNhW08TKIhYeLrlh9/yx95hG0vF9XioX59sJ1D8YYapiK7UUIM1ThViRDQ5dghGRBux0a6q/vsF3Hr3b+FP9m0WnWW2Q8OadVA/bXcDScRbwvh0Ff38CLhLthURiAKhFNLexyHnuw5YUsIPAUVt7seRksdAbZrpQWAJ4ixRjrdYPPuOn+Jm4QWFH+U/aJ1kP+9PA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aDLnj2UwJNLdsRMIeqJsKAiSXX6lfFbE7D/0yCf/EVw=;
 b=G5U1KgA38VkbIgxRYzD9D1RrihbuIL4ryTzLEKSyrUs/kDjdG/oiBP1eMYWChM1uYPuUwdypfobYDC9CvqyuOqdMALVwRdNEtymd/ecLlGy8/pwqaIPlFP4wT+bcsCwapZzcWY4VMMDmmz4zl2Z9r9iEs5XbQGmGwUrOAPnFYqE=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by DS0PR10MB6847.namprd10.prod.outlook.com (2603:10b6:8:11e::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8445.19; Tue, 18 Feb
 2025 18:02:44 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8445.019; Tue, 18 Feb 2025
 18:02:44 +0000
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 25/73] kern/disk: Limit recursion depth
Date: Tue, 18 Feb 2025 19:00:31 +0100
Message-Id: <20250218180119.16617-25-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
X-ClientProxiedBy: WA1P291CA0002.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:19::26) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|DS0PR10MB6847:EE_
X-MS-Office365-Filtering-Correlation-Id: 05dded22-ff48-48eb-0165-08dd504671f9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?UTNmSjYzJOpCPfedK95z0mjL4qDV8T0iW2MaYCotWZ9TTpF5hIyijeRg7cc0?=
 =?us-ascii?Q?M3pPFTaYG3i3lUj7nVAw6p/o26bpYcyRNrNkc7/yKYTJ23HUQ2txPM1L1NDa?=
 =?us-ascii?Q?Bxt3fWIyyN2LbZQ6kBVJ57mK95WZF+88bhZT+ktp60MiFGgtKW29uMiAdKGz?=
 =?us-ascii?Q?3W0StsDFKb4vOSZgH0On28E2bjaLbs7ssO8qxV/ZGRzs8UXxNQVvEMcagGu7?=
 =?us-ascii?Q?cVWbXAicSJFzU9mWaAix+gid+CGpSHN+lu1wFQPzS1ntNinanAJg+aJImiKB?=
 =?us-ascii?Q?sd9x5sPmPWwE9HCrFzFoLDeG4FS1Sw2tIAaoDqh4AsrV+R/qf0ZesSkpfwnm?=
 =?us-ascii?Q?cOSJmfRes6WBFa1wVZgv446Nx98AE9SmAvxq+e5wCODSdWOFsVOEFK16kc8T?=
 =?us-ascii?Q?CNPRsq3pCrFcbcYJAlSlWyfU175VVkqVGJSc7F8VgQeGNuode31taqlodMXW?=
 =?us-ascii?Q?4SLFIp2eYn5jfMj6tr39Bdyve2RdBkftJjCO4YGeoy8Hf8EBd49F44rQtBJL?=
 =?us-ascii?Q?+nUJvFeSjVm+FcSqFf6tHUArb+j0pwwWuO34WKpONNTKWNKE9VA8/aOWZRcp?=
 =?us-ascii?Q?I66MjMoN6qkkD4neo36i3m2pxAZsdOvTJs/4bbTZG7jd4BkgvhKj1mgY6Fki?=
 =?us-ascii?Q?16dqABx6v+yAKcJnf9m8tsHY+UNysqGI82WCt45E6ZoxzwH+UGIw5LtWxmWl?=
 =?us-ascii?Q?OWCgRCYt2hnEwEeCyOXBDxU0nVn7N68eWESS1oU1HGCg0pqFMqKemHrP6JU8?=
 =?us-ascii?Q?n6QJBxvfP8vKOqx11o9OaG5b103ZQ8/jCOVnFpKzmMMPHQ48NnEtMttKL4Eo?=
 =?us-ascii?Q?51m9TThp6/2vm/I+F+R27bzqv5St/eWnDa9H/oPEvANrIskuXuYjZR0pXSc7?=
 =?us-ascii?Q?ZqiaqiKCBX+DoJJucSj5FFfL/nhuWJJXxcSYS9I47v/8tNQUJsT7JejjVSfw?=
 =?us-ascii?Q?MkNXCDU++r9mx+yacYcndXp1bn/YtH2JdEjOho17mPPEUmOqWJLOm7xB5cNq?=
 =?us-ascii?Q?uI8FyaO57//QJHw4DmRHryXnOWp1vDjJjzWd4tfHpsuSwQbCtGtaR75lbOVP?=
 =?us-ascii?Q?f2QCOQmjw/9nBBER+AZkkOdFjfx1XhcZHqffXeRg2DiabY7cxNt8ThiG/KiI?=
 =?us-ascii?Q?mEdQ6GNGxQHYlAhgLraXNZiXApmoCSl0971YfFTqR2I38o0JCwIhhXthqQ00?=
 =?us-ascii?Q?h5G5ptEzE7SdENwNqqkbhj7kJ8RidrHA1R4xGTHJ/SNoSmVLUWMTeIhga49o?=
 =?us-ascii?Q?LA2klhG4EMTf6eMhmlPx6+Zz6Gdix/yoyEq555Yh8bfST19ApZv3Umqcb5dy?=
 =?us-ascii?Q?0061xpbIKnH3teUJtHXMnlBdhWBM4Rrs3/ugcruaabPJ2k2TtUW9wXy5fEu0?=
 =?us-ascii?Q?n7Y+MMZ+wU9A3GF0mm+KNYO7i8zN?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?U8zT5qzj48jHNDcCJz0RT6AMITRJks49QNELTq0S5WI8y5wCXE9Uur8C39a7?=
 =?us-ascii?Q?UTpcc9OS8BIwEWxIUmdS+OjB6hflKtaHuWqIER8SaBEE2CDqpsv0nIikNMK0?=
 =?us-ascii?Q?TYNS01ND+TyOXaToqyi5EJyJ3NjPyFyVEwO49c7vmD69QIhg84CHef8qDzR/?=
 =?us-ascii?Q?XmoOE8WwSMRnQXRtkL+7bCp9yEe6ak6dAyUbS9VlVppNIgT+ighE3RMvZzBB?=
 =?us-ascii?Q?OlY77Q27HoLbPkqpAITjAuP5eCND+B4z3GPBbzXA/sD+vdMJ38N0QiUfYVa6?=
 =?us-ascii?Q?TfHEl/gonuEE5vwDlqlT5Pxq+Lx6x9WyBcN6MSJn2w/lQYlu5awrOLi9QQLg?=
 =?us-ascii?Q?vD0Z4sKWDlawfFNxSiQqzdMxvR48QvZnKEeKMA5Tt6IqWRFDzMcGtjP2hFFf?=
 =?us-ascii?Q?RfwB9ll9yozZxa/A/kBZffCWldwsj7qPMCG0ybkkG06bihg4IssJrsdnb0UA?=
 =?us-ascii?Q?EZZP60Nin+M1UBx5MZQ9LQpXgI55sLH5ERdjW6YCG8x9+fXKYPVTtgGuw+R1?=
 =?us-ascii?Q?gYBNUGPgvD8WkXqhBZ3CRlHoctU5nOo9iLY54wr1LPZs38LvO8Ub8CzBXk8B?=
 =?us-ascii?Q?L3itwQr0xLoIW6H8BloN8/P9+gXYanANpSlPM7m8YEijdQwhzz7KTpN5nv/M?=
 =?us-ascii?Q?gAkSINcrdbjBsDXJrdLYLYz3vqdfBNGtMdeUqfjVpqqOxbt2mEaKwl26o/0o?=
 =?us-ascii?Q?pFKUI9Bjc6InloMM+T7ZTjAnLH69jzUygIh9ca4DXY7A7f1b53hxzs7F2RFQ?=
 =?us-ascii?Q?SJKdalK0mBkLOQpd32BnLWZ9myEN20MDAg1Uxv3BNqB3MsrdZOLXOJQjA8uL?=
 =?us-ascii?Q?QuscE+tJewW4lrvIqF6OPdpFKskt4n2xBaIe280fS+U65xT+wWiBVzfciv6p?=
 =?us-ascii?Q?jwrux1T5b4tovX7u9C7Y+0Om3pEWR0TXGV8VNj70PRaabv1thUpGmcz9VRzH?=
 =?us-ascii?Q?3ZjdVA0fPBI5Oe+OodtBd+aC8m1xTAC3SZxYmXXxFDxOHmBdAgiK+cwyB1He?=
 =?us-ascii?Q?w9EbZF2+fQZnA2cVhmrQg5lxiq+ZJ3/IyMU7iFym64iAOzAFey1CU3mKNeCA?=
 =?us-ascii?Q?S1MsRSfBQzF7CgohSD7pTbfke8UwEqgwiMUT8uDSI9QgA8lkwnouggiZ6a5Y?=
 =?us-ascii?Q?sUxFy3J24494cjrSP+CWEJD+/LHE692GAzSk0MSYHmREaMditp2/8u1rslba?=
 =?us-ascii?Q?EQ+cEI5+xzVI2vetCk7p0EhZ2QbppH00bJGa2VXAbAIAMDqG/yyytiSD4WHe?=
 =?us-ascii?Q?sObTn+qWrzLhF43FitTu+kyZweKG5b+11DXNxLeuwZqZXX0OfU7oSDiLhRup?=
 =?us-ascii?Q?MohD+7Xn6j4iuXEma16W29PkhVrLqAxAgfs9Wkw7BgkcpL7l9NubUpml9LhT?=
 =?us-ascii?Q?uoY9JepN0C1+bz+2T3gJDTpEEwuc1se+KZeeoGJzX+/1YgGAq6TsH/4JOFUf?=
 =?us-ascii?Q?1QBuhKCha0Vu3GkQcUPZIjgN7R/o4x9lec8jqOT9oxveFNyqYvWgFaLSPInw?=
 =?us-ascii?Q?j6w/N9kAqL/W3a4f5RS1wDv4/W7Ged5O67+OvlTiu0ejJDYHGxR+3Myt6gKo?=
 =?us-ascii?Q?N7GrFkSyinmyz/KKWoW12npvz7M32Y6yXE8B3AS6wBp87v6WyvQQjNzS72B/?=
 =?us-ascii?Q?4Q=3D=3D?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: Se+Zes2m2QSQDIFLRCUoyI4INzPrluro7xRwhp8Skvjv6qv8Rs0pleAFbtQFMilfoebtXtn6rrKqxSyFK/yyQwCJ4KRSWX660JAj/JIqUU/Hki1ifuTHICO4ZqIJryjsozhp4Bqfc7BHMb5nWZxYA7fdUQVWC+bmhWN1vJIb12KXPz/7NHw07u2L0i1br4/4bKlON26AuNVPa38z5mskTD0F2Z3FcE4XIlwyak3BO6mHBeo7evuV8DOgREMGVYomBmrw4mlyDcpsi48ZPFnkvaDLf+m5c1O6HkmAJgppFNrAh24YsxaAYTvOmxSVgBpWe/8JlA5z7OVOQEtz3GnnZAPgG9TFsM172WvLQRf/aSC9VH1eUTJpxUzuiYQ8LR92UNXDLAURHMOgY96jRXjCthcIe6U9iWSbwtqLxIXL2D2Sumx6S5IiXlAO4XyH1kTpSAAlqX3pHDh9F9RY8Zof6RQpvmGh8MxE10ZXqEUAlXkNz/sQ2qwMLJqT2lgP8TqgRWKHCaXSxfZOzGrcLYz12EEbELigdrIpwUulMHkglm5Gx/TV3jiD/DyLE+BHickpZmYFNDxghGNVXpov9f5ozKOIU+ziTbbkOlpkDMFvGFQ=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 05dded22-ff48-48eb-0165-08dd504671f9
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Feb 2025 18:02:44.7357 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YH6Cf2KXnyxn8UOCRiumg7CYS/QCMux4N6BQHbSl21JEBy8TcbqFnZNqP/Xj/5Nv3OhlxW5TFt5NB+OxkJa0Bw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR10MB6847
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-18_08,2025-02-18_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 adultscore=0
 phishscore=0 spamscore=0 suspectscore=0 mlxscore=0 bulkscore=0
 malwarescore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2501170000 definitions=main-2502180127
X-Proofpoint-GUID: BeVmnSC1xgxRe0RXDbGt4KvszlnaUjOQ
X-Proofpoint-ORIG-GUID: BeVmnSC1xgxRe0RXDbGt4KvszlnaUjOQ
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

RnJvbTogQiBIb3JuIDxiQGhvcm4udWs+CgpUaGUgZ3J1Yl9kaXNrX3JlYWQoKSBtYXkgdHJpZ2dl
ciBvdGhlciBkaXNrIHJlYWRzLCBlLmcuIHZpYSBsb29wYmFja3MuClRoaXMgbWF5IGxlYWQgdG8g
dmVyeSBkZWVwIHJlY3Vyc2lvbiB3aGljaCBjYW4gY29ycnVwdCB0aGUgaGVhcC4gU28sIGZpeAp0
aGUgaXNzdWUgYnkgbGltaXRpbmcgcmVhZHMgZGVwdGguCgpSZXBvcnRlZC1ieTogQiBIb3JuIDxi
QGhvcm4udWs+ClNpZ25lZC1vZmYtYnk6IEIgSG9ybiA8YkBob3JuLnVrPgpSZXZpZXdlZC1ieTog
RGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KLS0tCiBncnViLWNvcmUva2Vy
bi9kaXNrLmMgfCAyNyArKysrKysrKysrKysrKysrKysrKy0tLS0tLS0KIGluY2x1ZGUvZ3J1Yi9l
cnIuaCAgICB8ICAzICsrLQogMiBmaWxlcyBjaGFuZ2VkLCAyMiBpbnNlcnRpb25zKCspLCA4IGRl
bGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9rZXJuL2Rpc2suYyBiL2dydWItY29y
ZS9rZXJuL2Rpc2suYwppbmRleCAxZWRhNThmZTkuLjgyZTA0ZmQwMCAxMDA2NDQKLS0tIGEvZ3J1
Yi1jb3JlL2tlcm4vZGlzay5jCisrKyBiL2dydWItY29yZS9rZXJuL2Rpc2suYwpAQCAtMjgsNiAr
MjgsMTAgQEAKIAogI2RlZmluZQlHUlVCX0NBQ0hFX1RJTUVPVVQJMgogCisvKiBEaXNrIHJlYWRz
IG1heSB0cmlnZ2VyIG90aGVyIGRpc2sgcmVhZHMuIFNvLCBsaW1pdCByZWN1cnNpb24gZGVwdGgu
ICovCisjZGVmaW5lIE1BWF9SRUFEX1JFQ1VSU0lPTl9ERVBUSAkxNgorc3RhdGljIHVuc2lnbmVk
IGludCByZWFkX3JlY3Vyc2lvbl9kZXB0aCA9IDA7CisKIC8qIFRoZSBsYXN0IHRpbWUgdGhlIGRp
c2sgd2FzIHVzZWQuICAqLwogc3RhdGljIGdydWJfdWludDY0X3QgZ3J1Yl9sYXN0X3RpbWUgPSAw
OwogCkBAIC00MTcsNiArNDIxLDggQEAgZ3J1Yl9lcnJfdAogZ3J1Yl9kaXNrX3JlYWQgKGdydWJf
ZGlza190IGRpc2ssIGdydWJfZGlza19hZGRyX3Qgc2VjdG9yLAogCQlncnViX29mZl90IG9mZnNl
dCwgZ3J1Yl9zaXplX3Qgc2l6ZSwgdm9pZCAqYnVmKQogeworICBncnViX2Vycl90IGVyciA9IEdS
VUJfRVJSX05PTkU7CisKICAgLyogRmlyc3Qgb2YgYWxsLCBjaGVjayBpZiB0aGUgcmVnaW9uIGlz
IHdpdGhpbiB0aGUgZGlzay4gICovCiAgIGlmIChncnViX2Rpc2tfYWRqdXN0X3JhbmdlIChkaXNr
LCAmc2VjdG9yLCAmb2Zmc2V0LCBzaXplKSAhPSBHUlVCX0VSUl9OT05FKQogICAgIHsKQEAgLTQy
NywxMiArNDMzLDE3IEBAIGdydWJfZGlza19yZWFkIChncnViX2Rpc2tfdCBkaXNrLCBncnViX2Rp
c2tfYWRkcl90IHNlY3RvciwKICAgICAgIHJldHVybiBncnViX2Vycm5vOwogICAgIH0KIAorICBp
ZiAoKytyZWFkX3JlY3Vyc2lvbl9kZXB0aCA+PSBNQVhfUkVBRF9SRUNVUlNJT05fREVQVEgpCisg
ICAgeworICAgICAgZ3J1Yl9lcnJvciAoR1JVQl9FUlJfUkVDVVJTSU9OX0RFUFRILCAiZ3J1Yl9k
aXNrX3JlYWQoKTogTWF4aW11bSByZWN1cnNpb24gZGVwdGggZXhjZWVkZWQiKTsKKyAgICAgIGdv
dG8gZXJyb3I7CisgICAgfQorCiAgIC8qIEZpcnN0IHJlYWQgdW50aWwgZmlyc3QgY2FjaGUgYm91
bmRhcnkuICAgKi8KICAgaWYgKG9mZnNldCB8fCAoc2VjdG9yICYgKEdSVUJfRElTS19DQUNIRV9T
SVpFIC0gMSkpKQogICAgIHsKICAgICAgIGdydWJfZGlza19hZGRyX3Qgc3RhcnRfc2VjdG9yOwog
ICAgICAgZ3J1Yl9zaXplX3QgcG9zOwotICAgICAgZ3J1Yl9lcnJfdCBlcnI7CiAgICAgICBncnVi
X3NpemVfdCBsZW47CiAKICAgICAgIHN0YXJ0X3NlY3RvciA9IHNlY3RvciAmIH4oKGdydWJfZGlz
a19hZGRyX3QpIEdSVUJfRElTS19DQUNIRV9TSVpFIC0gMSk7CkBAIC00NDQsNyArNDU1LDcgQEAg
Z3J1Yl9kaXNrX3JlYWQgKGdydWJfZGlza190IGRpc2ssIGdydWJfZGlza19hZGRyX3Qgc2VjdG9y
LAogICAgICAgZXJyID0gZ3J1Yl9kaXNrX3JlYWRfc21hbGwgKGRpc2ssIHN0YXJ0X3NlY3RvciwK
IAkJCQkgIG9mZnNldCArIHBvcywgbGVuLCBidWYpOwogICAgICAgaWYgKGVycikKLQlyZXR1cm4g
ZXJyOworCWdvdG8gZXJyb3I7CiAgICAgICBidWYgPSAoY2hhciAqKSBidWYgKyBsZW47CiAgICAg
ICBzaXplIC09IGxlbjsKICAgICAgIG9mZnNldCArPSBsZW47CkBAIC00NTcsNyArNDY4LDYgQEAg
Z3J1Yl9kaXNrX3JlYWQgKGdydWJfZGlza190IGRpc2ssIGdydWJfZGlza19hZGRyX3Qgc2VjdG9y
LAogICAgIHsKICAgICAgIGNoYXIgKmRhdGEgPSBOVUxMOwogICAgICAgZ3J1Yl9kaXNrX2FkZHJf
dCBhZ2dsb21lcmF0ZTsKLSAgICAgIGdydWJfZXJyX3QgZXJyOwogCiAgICAgICAvKiBhZ2dsb21l
cmF0ZSByZWFkIHVudGlsIHdlIGZpbmQgYSBmaXJzdCBjYWNoZWQgZW50cnkuICAqLwogICAgICAg
Zm9yIChhZ2dsb21lcmF0ZSA9IDA7IGFnZ2xvbWVyYXRlCkBAIC00OTMsNyArNTAzLDcgQEAgZ3J1
Yl9kaXNrX3JlYWQgKGdydWJfZGlza190IGRpc2ssIGdydWJfZGlza19hZGRyX3Qgc2VjdG9yLAog
CQkJCQkJCS0gZGlzay0+bG9nX3NlY3Rvcl9zaXplKSwKIAkJCQkJYnVmKTsKIAkgIGlmIChlcnIp
Ci0JICAgIHJldHVybiBlcnI7CisJICAgIGdvdG8gZXJyb3I7CiAKIAkgIGZvciAoaSA9IDA7IGkg
PCBhZ2dsb21lcmF0ZTsgaSArKykKIAkgICAgZ3J1Yl9kaXNrX2NhY2hlX3N0b3JlIChkaXNrLT5k
ZXYtPmlkLCBkaXNrLT5pZCwKQEAgLTUyNywxMyArNTM3LDE2IEBAIGdydWJfZGlza19yZWFkIChn
cnViX2Rpc2tfdCBkaXNrLCBncnViX2Rpc2tfYWRkcl90IHNlY3RvciwKICAgLyogQW5kIG5vdyBy
ZWFkIHRoZSBsYXN0IHBhcnQuICAqLwogICBpZiAoc2l6ZSkKICAgICB7Ci0gICAgICBncnViX2Vy
cl90IGVycjsKICAgICAgIGVyciA9IGdydWJfZGlza19yZWFkX3NtYWxsIChkaXNrLCBzZWN0b3Is
IDAsIHNpemUsIGJ1Zik7CiAgICAgICBpZiAoZXJyKQotCXJldHVybiBlcnI7CisJZ290byBlcnJv
cjsKICAgICB9CiAKLSAgcmV0dXJuIGdydWJfZXJybm87CisgIGVyciA9IGdydWJfZXJybm87CisK
KyBlcnJvcjoKKyAgcmVhZF9yZWN1cnNpb25fZGVwdGgtLTsKKyAgcmV0dXJuIGVycjsKIH0KIAog
Z3J1Yl91aW50NjRfdApkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnViL2Vyci5oIGIvaW5jbHVkZS9n
cnViL2Vyci5oCmluZGV4IGIwZTU0ZTBhMC4uMjAyZmE4YTdhIDEwMDY0NAotLS0gYS9pbmNsdWRl
L2dydWIvZXJyLmgKKysrIGIvaW5jbHVkZS9ncnViL2Vyci5oCkBAIC03NCw3ICs3NCw4IEBAIHR5
cGVkZWYgZW51bQogICAgIEdSVUJfRVJSX0VPRiwKICAgICBHUlVCX0VSUl9CQURfU0lHTkFUVVJF
LAogICAgIEdSVUJfRVJSX0JBRF9GSVJNV0FSRSwKLSAgICBHUlVCX0VSUl9TVElMTF9SRUZFUkVO
Q0VECisgICAgR1JVQl9FUlJfU1RJTExfUkVGRVJFTkNFRCwKKyAgICBHUlVCX0VSUl9SRUNVUlNJ
T05fREVQVEgKICAgfQogZ3J1Yl9lcnJfdDsKIAotLSAKMi4xMS4wCgoKX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QK
R3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2dydWItZGV2ZWwK
