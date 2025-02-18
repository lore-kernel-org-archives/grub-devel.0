Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9BC36C021AA
	for <grub-devel@archiver.kernel.org>; Tue, 18 Feb 2025 18:02:44 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tkRvL-0000Zm-8S; Tue, 18 Feb 2025 13:02:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRvF-0000Qy-FL
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:02:18 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRvD-0004vw-Jb
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:02:17 -0500
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51IGMVrn021179
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:02:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=jFepcHFlnDuuTN6Zs5
 c0En0Mko9GG8cvtumFI6G5fEM=; b=K2AV1Qc6Lbm7HTAKKWyQkxHyWJFJTPtgIv
 xWMthrFJ+pzHAE3EczY0iJzFyTrYCTwqktBZJ/bhTLNQyYvYIqpKSQ3InhPQJgvK
 04HAEggLqLsCas+0ngapdG644yDzep89ULj497NIJzQ+t6zP6mlIhOMKTRT6y10Z
 w9goLoHB2v4oCr94y8CVCkICK7HVu3kq0w50f4CuSmdbajmK7sNnrhzLPHBkHdC7
 74jexNyYOALhkmUZzb6kwqNLAZsaIvH+W5hVmzkLwgxup44QRwLLS0KYdnWOzp/K
 I9ob5QK5YlDB1ugrwKFadxBI6VBHrhWKhB5dvDoMVgZvLd80q9hA==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 44vw5agbrx-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:02:14 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 51IHqQgi034469
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:02:13 GMT
Received: from nam10-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam10lp2040.outbound.protection.outlook.com [104.47.58.40])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 44thc9c9hu-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:02:13 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ePJjc+YQCD3moeVAJDjs0XK1/JP+Mb/ztqd0ey3AZI/2A9FSBGCbxiycehrMPtkyo5/1fCVTC8LriXluMl5Fg0j6B7B4OOMMhl0n0lL4I4W3pmdUx59LIoN2RiTKYBQTd7c2I9PcUFTsDfbMDeWCP2kmYY4kWIWHZCuHH+obbdoeSveeiPwbBL+xae6hBim0yU2WB58XLeblg89XvpliWTQuXnU7IwwRfCoPZE1DKkBnCV64sWa1OxM6twrIYYylggPBF+jovDsqSFdXHuG7QWQ1aJOEIueiUqJlEAEOtXJRA8aoZlfApfTIT+Rz/++3zKT3CX0OIGrtnqFmp9Wuvg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jFepcHFlnDuuTN6Zs5c0En0Mko9GG8cvtumFI6G5fEM=;
 b=yS/DHULWVdkxmmoq22aja+WggiMBx309lThGxbGQdKz0/bVmurvPS2QHuWk4LY6s72H3ov6/uudBXLAXG0DPMg+OHc9A4i2pJ9ufp3PwuB3LtkV3lWpqcv6AzWemTpITNlFV8ozyR4T49Y+vM5MfZncCOfUGIKNmmVY4Oi0v0kvbyVyZtP+ujNqQNqBR+GVNdqXHs6cWyc9Q4QPSjstcPUC8wZ6JqSPeuXJh90JfgS2KzXGQJl+3/1yMrUDmxi4P2ws3foCAquZQS3wuvZ5zVk2aEVIEfhMFHqDYHUOQZo5+Onvhg/26qRxil0h4FLl2GKyvPhSaz1H0bTgpfLGXXQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jFepcHFlnDuuTN6Zs5c0En0Mko9GG8cvtumFI6G5fEM=;
 b=gz17CGMmml/U7PK0yu4cgoKABYyHrhb9wd5M0CjtUkuadp5/+8RdqWrQ9Z9n8hRmKCRwxFXydbgVrsW+J+VxlzXhcdmFtxW6MheK9LOxB0rqxGPvpzKq/FERgpmBo9HYXURK+ZbWm8+ubtDpq1UR5erH57fCtu/QtD+o4dMxZCY=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by IA1PR10MB6267.namprd10.prod.outlook.com (2603:10b6:208:3a1::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8445.16; Tue, 18 Feb
 2025 18:02:08 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8445.019; Tue, 18 Feb 2025
 18:02:08 +0000
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 14/73] fs/ext2: Fix out-of-bounds read for inline
 extents
Date: Tue, 18 Feb 2025 19:00:20 +0100
Message-Id: <20250218180119.16617-14-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
X-ClientProxiedBy: WA0P291CA0024.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1::26) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|IA1PR10MB6267:EE_
X-MS-Office365-Filtering-Correlation-Id: 81f36564-1948-47d3-c802-08dd50465c23
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?9JAsYHUXghd2q5dlpj66/RkaWJzlkLuHfwOwFR09Rtzz/e8zCuFBhn4/V7N1?=
 =?us-ascii?Q?sbxUPkP7vjWQ+QYpAcyi5GMh7opZ1+WZIDTb+x/rqqHHIyMfBdIGxXw/TJN4?=
 =?us-ascii?Q?ksvfafpYVdTI1ZrafHJ/mywfE24K8KvdfmgVS0CQgfHOpJZdAgS+VkJAuKB+?=
 =?us-ascii?Q?pqr5NRBFI/GyokSqQn4qRh7JMUk1KPaNJxS6gzWYLHeTHsXKoHDOESB8R6VF?=
 =?us-ascii?Q?CIEfrfMB0dDgxw6vP7lnOUT9IHjpk6I5INdtmzDtWd2wY2mjlrYi3I9Vf/oO?=
 =?us-ascii?Q?ClIl5voygjjovkmMvSS4cRkaKNsJ/kHR1srOS3Vffhw3v0NUQTWIhE47+aSz?=
 =?us-ascii?Q?qAGGeJLyIp/zXhkz5zFNE0nA9u3u4PxUL1I2RkQGWHeyp5nnkBjQHMcz7fZc?=
 =?us-ascii?Q?wtEH0BxO/9cNf6LAvWqDw4/gBLH3fumwa+pv+yz/ZKTHVlbpDfiX3DZgAif0?=
 =?us-ascii?Q?ymTtocTB2QNVo9uzA8L9fZTJFgrLthvmEEm6UglBkHyCVsHwnkziTbfj03aK?=
 =?us-ascii?Q?TIzuxQ1KFkKJDJQGrIStr07e32o4DEbm38ALZbWH6onKfgCt8TCdLlL80gP2?=
 =?us-ascii?Q?zmuVXvYj5iL69Sz1X3f9Fid6aeRj2ZFTVQKOBjqJvX+IEiTEvzHiK7vVAPgS?=
 =?us-ascii?Q?m47BlmzZ9s2LTFu85QZ1yQSZsKpY8x5+pckMzFGLoWEHK2cmngWEuFCwOAMh?=
 =?us-ascii?Q?CttOQc2xq51llAo5kCcd0YiYvC75CUe1IWtFbVNwo72oYwjDE7zxyzVTgWrQ?=
 =?us-ascii?Q?lhkQCK3h3Wi7FyLTxit8B3DiDAgBEef66iA/dX3H3gJ2HJpyHKSBIKZkeWbB?=
 =?us-ascii?Q?65DynRggE5Zn3KzIL959Me6F9pq0kCOJZpuhlrcFN/p5lKpwUvshOnyrBOTn?=
 =?us-ascii?Q?EhMGWunQmEfkzlTeHMQtlBgooA3a+CTM1+ep4lqp9iKMiRVsObONhoc7N4oC?=
 =?us-ascii?Q?4wuy7hehaOSQOO6QV62WRjpOWTSWY7j0vGNuAoTfXF20NnS21l9Smv0AgwtL?=
 =?us-ascii?Q?fS7P1Y8tKQn6PKaM/0f4W3Vaq1ixbcijf7zwrB0l9gApxiEdhVFU6LgkeGr9?=
 =?us-ascii?Q?J24Pv2gfTfSrSKHTcNIQHxklL9Cbd4Vya+NvlN/SeoZ1lRJJ8o/T3Ixj7agC?=
 =?us-ascii?Q?aI/p9FM7jy2HH39ZKri7ehVcYxvuW2vK3sy0imWzp1GQpdGODFr4FAJAjYTU?=
 =?us-ascii?Q?nDKGUNXt/GyAW5MiThEN7tkjEPXta8YkFbVcD6qnzGY+dntszt2hnhxLWCGx?=
 =?us-ascii?Q?fiI1Mtb4/FhePou0/E6/brkPFvu3J3owvHDSHjs98Wmpn2b0yWLUiPGpAHjn?=
 =?us-ascii?Q?O1nEzB9essk+q8C9C5ITEu97l/jGbxxn0JMovuER+eHskLVHHfma/16+Q+Ge?=
 =?us-ascii?Q?oMKEGWZYzaXAd0XWL43M+A+Mu7yH?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?JJk7soSS6PKb0B7R/9A8ClK4kS8rNgsqw6n1v2sP7LnpzzzL9GyfBg+q4GgR?=
 =?us-ascii?Q?eGZNVdCK0I8BJ+nazynGYP5IJgijsBeu2pVtJLIsmIDTP2rKuZiGWhFg3knn?=
 =?us-ascii?Q?uV/HIcaRC3xcbJoIAFmxB50g7RZLNuuLGMmivJ/PmXcHz+3SfO7gDHXocmzt?=
 =?us-ascii?Q?CN3aA6mZ1iAjW7WUWezIOYuuysECVkv4S92JWHgEVLgk+qpu/kC3t8xjdw3Z?=
 =?us-ascii?Q?2FdnWuNxUvEYRV0r5R4h+UELEvncccDNdQKqwEdb0uOEhcCbxj2UQvrcJahV?=
 =?us-ascii?Q?4yrQT6BfvdsTFaKz5tSXO6+ktq4AEzVFKe9WRa4ArQeB4AXbbB/HEpGr2sq/?=
 =?us-ascii?Q?1hijmcjiVMoF5rZHlyOYyk+6SCCmZfZGSIMZHKCFEBBvJS06P93I0qw1ohuN?=
 =?us-ascii?Q?XWayeQADufQda+3wYPQj3zGcILj2TlLEmBGMQ4TBzriykm/PFy5IpU1eOL6u?=
 =?us-ascii?Q?fPedfiAGjAS1ta4XdCx37xdUA8BlU/p+eEy0BZOrh3WmyPpD03kWGSwyvROE?=
 =?us-ascii?Q?RMLyK7gva4iL6TtKzBlGF+EK5yf9JcWIdfm7zsfQf54eUHNTW9Wd/tuNnENz?=
 =?us-ascii?Q?XsJoikxWG+m82wR2BqLJqrSck8Sb2ol57Zd1h7pMJyb3KQUFVVICn/nvj9mL?=
 =?us-ascii?Q?L1K+3UozsM86k12Z2nZ07NAQhXUb26F2Be5VlgwaMsraCvzPd76/YPx1voyf?=
 =?us-ascii?Q?S3c9XrWwy5mn4fh4eL/G64EqpifjF8l8gkCgm2FAl/W1OPmoxJJEZzzckc/w?=
 =?us-ascii?Q?enpGA2bl6lS14XH8JNCVd0ysPE3inSHpOGMghWt9RLZFmExXkNihUEoSa3fZ?=
 =?us-ascii?Q?CifefsFJxbxMoaDtlIJIyb5oOiJUQPAEnnXari7DkV3ve0h3muwM3daC4LqC?=
 =?us-ascii?Q?vMrTP0vx5iuF7sBj647OGM/EmXrpDOzeEiPv+RlR9KRp9429xWVK4oxtfxrQ?=
 =?us-ascii?Q?DciXvVPTLubBPDUhdPvX2DjTpW2ZAP1XEDmLWIB47DEiqhY3WaOj3jBZplGD?=
 =?us-ascii?Q?0rmAAfa1d0CD7n2KhRBrE9HvDPGTl5L894HgdrB7zp8ArocQmNmzCu+4PXgY?=
 =?us-ascii?Q?vce7Q26J55k09aTq8YhhDCRtA1KY5pF6OL9wjRcQRbzCx7DW+tBtH+dAn4Fg?=
 =?us-ascii?Q?uSqxh16bZwYIVnrYgJfL9cziW0a4hhIJknTmnMnklhqVoXS5qiYpQpvqAD2N?=
 =?us-ascii?Q?t3PNPrF4Wi5AIFqcZD5Bv4+i1bmjf4zPFphWPGO+unLVkK1m71XsiqBW20WS?=
 =?us-ascii?Q?swRQecyKSZ6zpwMvpro7V0+6j61M4LAb6WLv7G9ASgmZPweS5v0YC8cPEcLc?=
 =?us-ascii?Q?Dg/uZG+za6o4PFZKJVQbRP8iYdRe53h5MQcdwuloV4Nt25d90cYcfPnGr9Dj?=
 =?us-ascii?Q?z809aJ1gqXYhgFyziGtC2b3CxihRIT04Lmrn3+RvtZTVB5W5kRgzxYOBw7Lm?=
 =?us-ascii?Q?qyeOjkdcyhA37reEy4sAEV23DafV1pWsV5SO15aUYKqEoFPlqvUirA11x241?=
 =?us-ascii?Q?pn2F7HE/lgw/e3qQ769CzzRsmzwz4XtsuW0aiYmgpdt9RJ10LAQeQj+3643l?=
 =?us-ascii?Q?mA+fH7w/aPVvwELlkYuX3KllQR7beiqC/uueeCTiz+MRu8nXzEYqeq4a5zeh?=
 =?us-ascii?Q?cA=3D=3D?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: 313h7XF7zTmx1w8MaInadfsgyJRZu1ANJHy9QcrXMheA28KXmwGlmmH3citbSgL3rPGPRAOng+Hv09dkZB/drttNLWtO2CtexRuDUhmF9Uypi08x7Rc5r1M8saemdqdCl22Y6n4gajkfgbJaseL3WnJ0/ucP71+n/C+maS5PJVlcHgcMq0O25ycR6lztAeMJL8xHwXR45HRD3C1fzehyP3CaQsUDo4ES0QUWoTv7oncD1/u0xcR+2XQ5cO+U/jTM+zO4tLT+Fd2du5SR9+ap31g4PI/Ea6S93ukbjS9yvift2QPAGRnAbyu6C28eJgSDAsOE7l0iuD2RqKlTpEsIwLVNQEdlLFFUTmBM9iwOCypIMWMsZWty/AjNy4FmjEDpUi3P0n0qyqrS/3k2+Yz8e9XJz8xEBWs4yfXlTbvgR6t230LFl3zfnVsvydVrZwjI3sI9mi/YOi7kLmRTp+k1qTjMfVaQMCzvGN3emZi3za/OVn08EuOuA107c58oJSVDIJj9z5S87hrWLD2SyCUMhRWPcSqLljl1bYrQpRskZ6X1HJ4jYkDlN4+bfwhSSabkFCfavGoN7PtAeFq5LmVqGEGSjz6ZUOuurOnVSGEfr0w=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 81f36564-1948-47d3-c802-08dd50465c23
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Feb 2025 18:02:08.1009 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jULypEn32zCsy6d+Zb4oyAKscNu3zL0anFRzwfqKPhmXpn8BORfk5/g0+M+WHvYIqQGeMGUZHj0wtB6TeCCqqA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR10MB6267
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-18_08,2025-02-18_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 mlxscore=0 adultscore=0
 spamscore=0 mlxlogscore=999 phishscore=0 suspectscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2501170000
 definitions=main-2502180127
X-Proofpoint-ORIG-GUID: ZApE5URSH1LqEeTedi3bjr7huYFnf6vy
X-Proofpoint-GUID: ZApE5URSH1LqEeTedi3bjr7huYFnf6vy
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

RnJvbTogTWljaGFlbCBDaGFuZyA8bWNoYW5nQHN1c2UuY29tPgoKV2hlbiBpbmxpbmUgZXh0ZW50
cyBhcmUgdXNlZCwgaS5lLiB0aGUgZXh0ZW50IHRyZWUgZGVwdGggZXF1YWxzIHplcm8sCmEgbWF4
aW11bSBvZiBmb3VyIGVudHJpZXMgY2FuIGZpdCBpbnRvIHRoZSBpbm9kZSdzIGRhdGEgYmxvY2su
IElmIHRoZQpleHRlbnQgaGVhZGVyIHN0YXRlcyBhIG51bWJlciBvZiBlbnRyaWVzIGdyZWF0ZXIg
dGhhbiBmb3VyIHRoZSBjdXJyZW50CmV4dDIgaW1wbGVtZW50YXRpb24gY2F1c2VzIGFuIG91dC1v
Zi1ib3VuZHMgcmVhZC4gRml4IHRoaXMgaXNzdWUgYnkKY2FwcGluZyB0aGUgbnVtYmVyIG9mIGV4
dGVudHMgdG8gZm91ciB3aGVuIHJlYWRpbmcgaW5saW5lIGV4dGVudHMuCgpSZXBvcnRlZC1ieTog
RGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+ClNpZ25lZC1vZmYtYnk6IE1pY2hhZWwgQ2hh
bmcgPG1jaGFuZ0BzdXNlLmNvbT4KUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtp
cGVyQG9yYWNsZS5jb20+Ci0tLQogZ3J1Yi1jb3JlL2ZzL2V4dDIuYyB8IDEwICsrKysrKysrKy0K
IDEgZmlsZSBjaGFuZ2VkLCA5IGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkKCmRpZmYgLS1n
aXQgYS9ncnViLWNvcmUvZnMvZXh0Mi5jIGIvZ3J1Yi1jb3JlL2ZzL2V4dDIuYwppbmRleCBlMWNj
NWU2MmEuLjNmOWY2YjIwOCAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2ZzL2V4dDIuYworKysgYi9n
cnViLWNvcmUvZnMvZXh0Mi5jCkBAIC00OTUsNiArNDk1LDggQEAgZ3J1Yl9leHQyX3JlYWRfYmxv
Y2sgKGdydWJfZnNoZWxwX25vZGVfdCBub2RlLCBncnViX2Rpc2tfYWRkcl90IGZpbGVibG9jaykK
ICAgICAgIHN0cnVjdCBncnViX2V4dDRfZXh0ZW50ICpleHQ7CiAgICAgICBpbnQgaTsKICAgICAg
IGdydWJfZGlza19hZGRyX3QgcmV0OworICAgICAgZ3J1Yl91aW50MTZfdCBuZW50OworICAgICAg
Y29uc3QgZ3J1Yl91aW50MTZfdCBtYXhfaW5saW5lX2V4dCA9IHNpemVvZiAoaW5vZGUtPmJsb2Nr
cykgLyBzaXplb2YgKCpleHQpIC0gMTsgLyogTWludXMgMSBleHRlbnQgaGVhZGVyLiAqLwogCiAg
ICAgICBpZiAoZ3J1Yl9leHQ0X2ZpbmRfbGVhZiAoZGF0YSwgKHN0cnVjdCBncnViX2V4dDRfZXh0
ZW50X2hlYWRlciAqKSBpbm9kZS0+YmxvY2tzLmRpcl9ibG9ja3MsCiAJCQkgICAgICAgZmlsZWJs
b2NrLCAmbGVhZikgIT0gR1JVQl9FUlJfTk9ORSkKQEAgLTUwOCw3ICs1MTAsMTMgQEAgZ3J1Yl9l
eHQyX3JlYWRfYmxvY2sgKGdydWJfZnNoZWxwX25vZGVfdCBub2RlLCBncnViX2Rpc2tfYWRkcl90
IGZpbGVibG9jaykKICAgICAgICAgcmV0dXJuIDA7CiAKICAgICAgIGV4dCA9IChzdHJ1Y3QgZ3J1
Yl9leHQ0X2V4dGVudCAqKSAobGVhZiArIDEpOwotICAgICAgZm9yIChpID0gMDsgaSA8IGdydWJf
bGVfdG9fY3B1MTYgKGxlYWYtPmVudHJpZXMpOyBpKyspCisKKyAgICAgIG5lbnQgPSBncnViX2xl
X3RvX2NwdTE2IChsZWFmLT5lbnRyaWVzKTsKKworICAgICAgaWYgKGxlYWYtPmRlcHRoID09IDAp
CisJbmVudCA9IGdydWJfbWluIChuZW50LCBtYXhfaW5saW5lX2V4dCk7CisKKyAgICAgIGZvciAo
aSA9IDA7IGkgPCBuZW50OyBpKyspCiAgICAgICAgIHsKICAgICAgICAgICBpZiAoZmlsZWJsb2Nr
IDwgZ3J1Yl9sZV90b19jcHUzMiAoZXh0W2ldLmJsb2NrKSkKICAgICAgICAgICAgIGJyZWFrOwot
LSAKMi4xMS4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlz
dHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
