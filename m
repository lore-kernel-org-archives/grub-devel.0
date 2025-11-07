Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6E65DCCF9F8
	for <grub-devel@archiver.kernel.org>; Fri,  7 Nov 2025 16:34:59 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vHPQ9-0005Cn-BX; Fri, 07 Nov 2025 11:34:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1vHPQ6-0005CU-5i
 for grub-devel@gnu.org; Fri, 07 Nov 2025 11:34:38 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1vHPQ2-0007hO-6a
 for grub-devel@gnu.org; Fri, 07 Nov 2025 11:34:37 -0500
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5A7GEYRU012197;
 Fri, 7 Nov 2025 16:34:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2025-04-25; bh=EmUSgNTxu5gMKYfsyL
 1d9pRmQ6xz9IRV9IM4lrM8wxU=; b=QoGhztfaot8876AyB05jHcJ8djioLBG3lo
 OckEdTk6jUzudiX60OuzTtl352l8g22KMyWlkeiXR7kg1pk1xPqtz5Kgd/48w3rb
 pQZsiCf7u8bMupQK3Jy56uwvxLyYrkWWHf3mdPSSwV6f66MdCWhs9O4Rq6wlSpO0
 Xgp7hhHDWJ3jj6de2OVEgeEpCvn6Qye4WpgGX05MYdwvuhUOfd5PZCPoorChtLR2
 AI8G93gipll/ju4XPtOUt3USdiqy4d6o7elYGn84214BxQ4WDi20SDJtv0AnHato
 2spscD9pFrbyZBNFhvRNwXSTevPfl0UydEl+oRWEzpZXOcHXTo7g==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4a9m44r1jt-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 07 Nov 2025 16:34:18 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 5A7GFOmK015035; Fri, 7 Nov 2025 16:34:17 GMT
Received: from mw6pr02cu001.outbound.protection.outlook.com
 (mail-westus2azon11012024.outbound.protection.outlook.com [52.101.48.24])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 4a58ndrd62-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 07 Nov 2025 16:34:17 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Cc8/EdfDlQHvs6fqfixndOefSsozIp7N/YnKe296xCtQaWqLY/Kb+g02YELG0Y0g6jYChsDENFuaJm/jiFIUIUp9iwoUoEXoKh5BUvEK3aVHscOl93/10CSU1NAdTqsUAGtnfAhTeUjTp0mM82YKxlWYCw6n8nnO771EXYzig/sMHsQ72aTx9bRLXnQExGQPPZa42kiAWaMd1u4PhkYEJzj/wIXApxKpjcaJhZbyATH44/wTAs5nWVTw664Wu8SZmvu3JEhXMyCNmjCWRNGhPw3Ogq27+8QVyxJlu076Si3BSthIYgGBGhpVOezWhygFlrd0p7XP9DW3NKM84B299Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EmUSgNTxu5gMKYfsyL1d9pRmQ6xz9IRV9IM4lrM8wxU=;
 b=qak6qyTZFW6skN0uJftuXP200CLMlaSjwlHmQzICFOU+J0vqkPyf7SBd4s1FVUPSwqwqGx96Cqb85O86x3JfaxntglAXL65VgMnL1sJmHitreGmzytPZ+weghGPcpMUBW0UjGHrmXEKRLx83bgDZM5oIxn33ZbzLtciJrN5p/S+hjoD7+JGreAFQw7jCIFjxUqRbvHVLU87G5GsssNe6ZF9h98YldtdZsHHz4drrKG0oLaSERoS6kGLKw7m1e9W7pCiP5+ABtKYSYg5+Do4peeswbFbgpfYvfGubmv671KYEHy35qmPi3NVnmQ9BMJkZJ//05Vu4K+vfbAxt3/LXaw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EmUSgNTxu5gMKYfsyL1d9pRmQ6xz9IRV9IM4lrM8wxU=;
 b=u+bFwi0FpV0c7ToSnxmGtjBQcDeFW3oBr8PB4ypN8ScxPWbBpkfKPd7qPcpP4i5xbFGwKhqw+f8X9xyV7dTlJE6sNJptozmmpbhG3nnlrNmi2jPT6otOM0CWFcIcIsfsSaZoteZukwU/P/Gh3ZdZ9OvZNzKd6dzDGIK3J5bzBhY=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by DM4PR10MB6814.namprd10.prod.outlook.com (2603:10b6:8:10a::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9298.12; Fri, 7 Nov
 2025 16:34:14 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b%5]) with mapi id 15.20.9298.012; Fri, 7 Nov 2025
 16:34:14 +0000
Date: Fri, 7 Nov 2025 17:34:10 +0100
To: Andrew Hamilton <adhamilt@gmail.com>
Subject: Re: [PATCH v2 1/1] util/grub.d/00_header.in: Disable loading
 all_video  for EFI
Message-ID: <aQ4fgqmOoJhu9YML@tomti.i.net-space.pl>
References: <20251107002433.42648-1-adhamilt@gmail.com>
 <20251107002433.42648-2-adhamilt@gmail.com>
Content-Disposition: inline
In-Reply-To: <20251107002433.42648-2-adhamilt@gmail.com>
X-ClientProxiedBy: BE1P281CA0300.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:8a::9) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|DM4PR10MB6814:EE_
X-MS-Office365-Filtering-Correlation-Id: aa3e966c-6363-4017-17ce-08de1e1b7d25
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|366016|1800799024|7053199007;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?dUDE8hktplsv0sCkrM0HMy+6cGXkSIL2DZO6XbNMaeORHTlRoSE7GDWpOED6?=
 =?us-ascii?Q?zermt413Ak9SkUlPjT5yikPKvieZi4l+zAQosN6AYWm7w2YtHW/cI+/L2rV1?=
 =?us-ascii?Q?RUCYtMnnCqPaCVyWeuxz4JBYhxGHaLYBRpw8XMejxPoRrO60gCrzIo62Y7Ii?=
 =?us-ascii?Q?XbjWFrrYrEyCY9PRYMlyXEhE1NkVKwqAmysr2KwKmDGJCIz68s9rgcNvDFMX?=
 =?us-ascii?Q?T76azfQVx3hgYVfiCNzke8CXUHEU7Ew/v6nDWGvIXq+UswSYz/8G+uy0pwcI?=
 =?us-ascii?Q?Q848oLOV3nVapBn7awCoI3AT9iTDlP9gtvExnWh/SAay0oA5t2ADK+85fmrl?=
 =?us-ascii?Q?s81IO9AnJMcVwRAToebRPxxslyk0x90zwLH8y/7qn3pWr1DvoTsNA6ocU6Rv?=
 =?us-ascii?Q?TyWUZbM6WmyA8lSn3a+KoimESbvV99arNOLM1edy45GOPJJ37jY6YtKUP5F6?=
 =?us-ascii?Q?ebdwibaJMwcDgAaybhNz7EGjV9odA9WGt6mvQiURiQ+aUkVIGUhbBVDU1sRs?=
 =?us-ascii?Q?9ubXkiNaYapZ/iIqIOX1N0keY2Sa8NCgeNCLYPg/BPY3Z6uQd8KBOKkhFrg7?=
 =?us-ascii?Q?+0NTP4UpGlYPbOzKDVXUVWRPkXfAOStSoMJtjpFtL16Ax1DCciOLOyQdvE8u?=
 =?us-ascii?Q?2RA3aPr/ONLjLy8HKWbiRBnH0qsCWQIlSvv2hLFj9tIxBQBWJYoUu4xXkq/+?=
 =?us-ascii?Q?l8dugBDVbZkbwdFh++42GiJ4lV6qVED1OWrOReeJ58r+M3S3gj836D2NgtV3?=
 =?us-ascii?Q?pozDYUxL6DnmWwGgkTZ8AcQ7SkC0mIBSbaz6ydCUucBOiy5f43usWnU/3LCX?=
 =?us-ascii?Q?BhovmIsaoRScBXh6Oxjh0VhklaIcR6Y7510dKrht891jK7+VAYOc5axTsH0A?=
 =?us-ascii?Q?MZKQIVgnBL7hF9ayYjePikRskuVMlp29sc5OMRoVgo8360UxiuEnQB4I9tgc?=
 =?us-ascii?Q?GOFW6jOGC4nVh69JKULoqVeWNbqfSphd29ThlpediyMT7vwTzHwrdH5Yi18o?=
 =?us-ascii?Q?wc+ZcdOxAphVLzuMKdmA1YPMmMgS+ubjBhym8tlIUMT6ev5sL/kK1MO36Y5B?=
 =?us-ascii?Q?47+iPyn6rNfVouxtmw8Gsnq8WmlXXSIlU9yv5GvooDKU1RjTs9g1kQ77D2wT?=
 =?us-ascii?Q?TkYhKIxjaI8pll49mXQhHE3cRQITB9HSimG/M854QYHn3UMrfbI00xTZ0lXA?=
 =?us-ascii?Q?rMcRTyZU/p8pl4vAa9UeljDRZg2XaPMHURXVklamxL4+d7cVQj59+BmyYQDS?=
 =?us-ascii?Q?aah6sApSiPkPpmYEcHTUTp0JiH6K/pB7ynp5+v9SLHFr3ekEe7RhR82sBLTo?=
 =?us-ascii?Q?ugVxZdN5JzMaQNmjE/abZkiAr8232RMPyPcZR3R6EC063Yqf+jNu6cv8AfZK?=
 =?us-ascii?Q?oXfOKC0kVQnwE4WqtPfP/TCfgjx9pLkNqMzDOvw6l/zQL9D1Jw=3D=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(1800799024)(7053199007); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?JZHX/stzGoQifei++o7hlspTOJ9wRkA04XVv15sFUD2Bu1HxVs8I5GnSlRw6?=
 =?us-ascii?Q?FIEkxJiDY5sGkG5roPLrAVAp6Vu8RlHJ1FvNHax5HTqCbVDn0i0Bcn+gY4+V?=
 =?us-ascii?Q?2mc2DZsCXVcMvA7jcGobcS3tFtUH8xOEo9Y/wZ2e0FZ9RJld408AWhapvdJl?=
 =?us-ascii?Q?eS74ob64rRyYGKKevT0ooQ3swnNXwI/4WAKqIyThBCHLPiUcwUZk680wkSqx?=
 =?us-ascii?Q?A/8YFwimhjILGPyxvYPh2SZ7rquRTTVMGwEFQxtKF1MxQvTZeZ4tAxyl6riC?=
 =?us-ascii?Q?c8rHI5fHR85qRdgG0frFXIAZLHyuC9/qyTtuaYx2+SyRjEBu+OTYgZ2UcGrn?=
 =?us-ascii?Q?PUJF9Px78DRIzNgawu+Az8dmrptgaqSup7TjYzmrZ9NtHpfcP/sIz3vt+DkR?=
 =?us-ascii?Q?M/6sTF+IzfsTIq5QomfviXjdJdve28NgI8ZCYncWclMKAzGNzVGZpckT2Mej?=
 =?us-ascii?Q?CAYujZ+i/koSlGt1ZlBa3pAE8DEF2whsUtlKpUJxbElPewIitgzws2kFASY9?=
 =?us-ascii?Q?MlVtWPwQcT8ThdZ4tQZ54PgN3MikAus4oS6ZDVABbM5fqAE7UkkbpZiMTBK9?=
 =?us-ascii?Q?rzU7L2cGaupZTrwQ7htbvKhBavDPS9NSdn2IvOLJN+FlIkQ36ZoTXlPVKoA4?=
 =?us-ascii?Q?XxMEl3L7E82qowCPGQ7GYCwvzNcrQLeTh0+ZaCgalwOnw92qYRy2UmtVJe2k?=
 =?us-ascii?Q?6Hlmitbp5/itn9I2diSA3fjbYBXrLqDcxTkxc4jLWvq1eriZh/CMKbAeH/uw?=
 =?us-ascii?Q?5o9Ncr1mDRlUknpFELXIVWsN7xmZz1F8uKo8fxBaltWu9ngZAR1m6lqfFWnv?=
 =?us-ascii?Q?PTE9iVhHa1ytk3nzXsjZrMZt3ktm0CbA0uLY4wELyVGaAw/PXG2Yhasoc1Qr?=
 =?us-ascii?Q?H/22hRwIxPzbiaQeki770BvUFPpwQuGgYOoDxW0bZKZoy7NUfmQU54RgBR9P?=
 =?us-ascii?Q?M8y/2e0o4mY5/1kC9Xj5fa3YRfIgsLaE6l+9Kh/Z3Sx3Vvh4oEzQ9xULSR1l?=
 =?us-ascii?Q?crvJO9MsfekN7KfcmiEhv6r+7lHHFbmBcY/AdCVhiFeuVcMJaaFm0kb3avlM?=
 =?us-ascii?Q?BozBarVgbpakbc7VXApmQWFYWuX6INNA0p2ltzdmSiKr7vUWk3qBfmDusHO9?=
 =?us-ascii?Q?zpONq7+/xYidaCP7b+YiIl3CUbyQKe/9cQHVPj3Hws6uVR56fn9SLUw8JA6w?=
 =?us-ascii?Q?H00J5vbNyT8XwFkiczq1GTuZrIb98vqSRP64uwEk/MfM6oSyYAIELp6Yv5kq?=
 =?us-ascii?Q?zjjMsYLx/jUicPKFA5VPdEeQRedyPkkoGxsm44Y9EIg7ZtVveN3Ehw+GfZZk?=
 =?us-ascii?Q?5kBnaX9P38qQZ+ztFj74TMfQAsrs69hPvGxl8L8hUmMuWbRSLa86iU/en5Pj?=
 =?us-ascii?Q?jCJ7sX8Uj52pM2q6ODsCJdtBWpTvUWmnnS19jgG83Rp9+oMjmn+0lTkI6kbV?=
 =?us-ascii?Q?9nIps9UJnYlJDEMhzAbZAfj8Vuvhs0cVjPYSd5720CpUUvYiJ21ZIwUXYyLb?=
 =?us-ascii?Q?ce9qZgYKuJ0mevOCjpIGuSkWNliF+K5w/YOKYByxLfGoqjUlW3aM107SOU5e?=
 =?us-ascii?Q?cA5+1kB3ULp1ifzFI4b5UFhuAi1mMcUMis8Uu7X9?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: UFKkt/488dIJw5sOi0TYVOBQQj0o5qD2wsv3Y+20AiE4VCP4BWD3vV5cp2QB/ViCDS7c25u+tQkqr81JM61+Emy2+qoS/lbbZu6bvvcAzjiBUFwLF/XPCMpFLLrp2WAOfdvnmghTj3twWjpLQDhSVSKjLA8dfX3LgPkpHTJn/YbtqZGSvZkQGfX93ZkYw+Je/9rfrj46IrL/MO3X7EuSaEWjJPeRNT/8tGt2I7TdDXvp8QknqUqsWslvYpXhIbRq/F+tioD38Rsl1R9MdMLc9AVEcHX1FSB5yex8Dbg1n5kp2XI+cKtSfyr7hzEXdUeEm/yDan1MpD5XiARjkKf7+pNYvOj4GOuzENUOpVrNXlrGgci21Wwhaafs0JdRPUsgQ4lNN6TSRqoR9INA3j7ktZlMoacsHPveACswKS2TX0pLCna02oQ3JLL8l6EGi7B5zY0+9dgfoMI2VSyqGr+Sxmr6kx49/ov42M8cPU2O7QerTP2yGlYeW5M1Fdq6ECv1nCxjO+9kTDt8naplamm6MRLaNFLfCDNBoHWxqMRfUmgFnhWJUwVVOKE/5Ocy9uqxbLoH1bvizbI7EkREkygAKpJ/4gj8yToYFMSAS+aBCfA=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: aa3e966c-6363-4017-17ce-08de1e1b7d25
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Nov 2025 16:34:14.7906 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: D6buQ8y61iuNMFNdyV+7+06WMT9b57SgoMsIWCIPdLSV3KbUV9i1vYmv16VzBVZA+0qINfeNvl0iEPWt7H4Kkw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR10MB6814
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-11-07_04,2025-11-06_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 mlxlogscore=840 spamscore=0
 adultscore=0 phishscore=0 malwarescore=0 bulkscore=0 suspectscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2510240000
 definitions=main-2511070136
X-Authority-Analysis: v=2.4 cv=A+5h/qWG c=1 sm=1 tr=0 ts=690e1f8a b=1 cx=c_pps
 a=WeWmnZmh0fydH62SvGsd2A==:117
 a=WeWmnZmh0fydH62SvGsd2A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=6UeiqGixMTsA:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=mDV3o1hIAAAA:8 a=pGLkceISAAAA:8 a=yPCof4ZbAAAA:8 a=xq28IWijkBcEPFY1jNIA:9
 a=CjuIK1q_8ugA:10
X-Proofpoint-GUID: HEhAi1l9mthc3bXIzUfW-M3B8dqWaVce
X-Proofpoint-ORIG-GUID: HEhAi1l9mthc3bXIzUfW-M3B8dqWaVce
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMTA3MDEzNCBTYWx0ZWRfX+5ZhtSjJ+tX8
 flfzLn3/yoVFnpba5MISIFJQO69dcwnuwom/+qyzEI91nb9F4eoFWDpeYqTu+m7epo4vA9j1l3n
 URtaZMhVH2hiafqm9kA75YZZDDQbD5RC+EEwDSuVGb7ItykjeaGJ6fSvWBEQE3QSv/K+DThDu+y
 dqjqyvkWzQsu9mpyLEFtnvok1ScqVUmcWUPy3gcvczQQ1FN5sJPNOgtZOa2vcrg2JyWSGWPPLrv
 asZlUFjGXFBNe+oawOJ05JmYM2DAWL5XRkYj0IFMCfBDvT+p5/0qYdfffkW83OvEk22H+U/tBND
 BYFD+TpVduZpSMObHeD7NqeYQ95if61P2Y74KF8POqQhh55T1fmBJUEY63kdIDg2FkcVtggxyKh
 qVCFjfOvWoOE5/VAOTvx1ERrMn5ulw==
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
 safinaskar@zohomail.com, benh@debian.org, bluca@debian.org, kibi@debian.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVGh1LCBOb3YgMDYsIDIwMjUgYXQgMDY6MjQ6MzNQTSAtMDYwMCwgQW5kcmV3IEhhbWlsdG9u
IHdyb3RlOgo+IExvYWRpbmcgYWxsX3ZpZGVvIGZvciBFRkkgY2FuIGNhdXNlIHZpZGVvIGlzc3Vl
cyBpbiBzb21lIGNhc2VzCj4gc2luY2UgR1JVQiBCb2Nocy9DaXJydXMgZHJpdmVycyBtYXkgY29u
ZmxpY3Qgd2l0aCBuYXRpdmUgRUZJIGRyaXZlcnMuCj4gQ2hhbmdlIGRlZmF1bHQgYmVoYXZpb3Ig
Zm9yIEVGSSB0byBvbmx5IGxvYWQgRUZJIHNwZWNpZmljIHZpZGVvCj4gbW9kdWxlcy4gQWxzbyBp
bmNsdWRlIGEgbmV3IGVudmlyb25tZW50IHZhcmlhYmxlIHRvIHJlc3RvcmUgdGhlIG9sZAo+IGJl
aGF2aW9yIGlmIG5lZWRlZC4KPgo+IEZpeGVzOiBodHRwczovL3NhdmFubmFoLmdudS5vcmcvYnVn
cy9pbmRleC5waHA/NjYyMDAKPgo+IFNpZ25lZC1vZmYtYnk6IEFuZHJldyBIYW1pbHRvbiA8YWRo
YW1pbHRAZ21haWwuY29tPgoKUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVy
QG9yYWNsZS5jb20+CgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpo
dHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
