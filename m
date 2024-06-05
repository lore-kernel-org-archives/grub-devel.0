Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5AF32C27C53
	for <grub-devel@archiver.kernel.org>; Wed,  5 Jun 2024 13:42:03 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sEqta-0005Zz-Pj; Wed, 05 Jun 2024 09:41:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1sEqtW-0005Wr-DX
 for grub-devel@gnu.org; Wed, 05 Jun 2024 09:41:38 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1sEqtU-0005Bk-Dq
 for grub-devel@gnu.org; Wed, 05 Jun 2024 09:41:38 -0400
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 455C3NtF006867 for <grub-devel@gnu.org>; Wed, 5 Jun 2024 13:41:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=cc : content-type :
 date : from : in-reply-to : message-id : mime-version : references :
 subject : to; s=corp-2023-11-20;
 bh=wKe4+eswVglH6aX6Pa8I1z23q0ikbNUwkRlKjzuq1oI=;
 b=BzZ6S/OabpQ+MMD6tHOb7r7oVdUq7G60m/4X0q/A3zN3Ad6Lmr4tsDf1abIEAl7Ys7Vw
 SW1akMTGIW3Gj99hmQY/JnXcALc67ojC0NxUQK1iqcSZZZhDoix0zMevcI74l30OdGow
 jIsVaCoxtyTiSf1H2qzVSQfFZEiv9kEw59Kd5UQvxX8FV8wg47Rf3W4mvOCqhDW0+GG/
 LUfc7nBd+RiT9htzJM2uvub9evXQ/qEaVFtDrvNqxjOJa6UPR8zu4am+eM+EI86F+F7F
 lUfNn9Ceb7KWasHOg+7DTUVIaGeZaix3vab3D0IdWqSd+bWJOt17MKy5oqeOjAks0YOa aA== 
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3yjbrs9adh-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Wed, 05 Jun 2024 13:41:32 +0000
Received: from pps.filterd
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 455CLl1g015604
 for <grub-devel@gnu.org>; Wed, 5 Jun 2024 13:41:31 GMT
Received: from nam02-sn1-obe.outbound.protection.outlook.com
 (mail-sn1nam02lp2040.outbound.protection.outlook.com [104.47.57.40])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 3ygrjdr9kt-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Wed, 05 Jun 2024 13:41:30 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=IWOsb669pcUAynvgEm2VWL9F36j8MIQ3vRxK3Rg9/jWzZJIJ9RrTspuDCT9au/5t0oUMTaFrfHLrXva9i/J1Hn+kBJrxPLivdc+xlkfEEDYN0HubbvAq3AtLsDLGHcH2QNXd9ORFrck3VsbPiKuXqB+uFbnObrEdrE7/HQo+z5Idv/il54T2erSqcMmmh7SWyJ4MiDk0uaAIiiem0asAE98rAhlogXm8HXYd3T09y4PwlSFJ0bIK2aFA/Qzunq+JGprd82j9rxE2nIG4MVfFJPHfyAdfEGGxZ3SiePOyc1zqQYCzqXIRcbebtwMTYCAfxXcYVoOQMReLa65ZLInQ3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wKe4+eswVglH6aX6Pa8I1z23q0ikbNUwkRlKjzuq1oI=;
 b=imIpeLYNl1cs7Q4sluPto6dgFHk6kCIrh9oyN/Q1EANkJFTfrxW8CfBilE9/XZZXfcYxPUzrfvEOzWYndN37agzvassGqhNcmT7LPmFCP3c9cLZgQBH9CY2x8VXFWIXnYnS9q7GWLLJx1G0khHcrCBDbZGmAdKgYKbrpta23ADQZ3Hbt7CkJUPvHXhl1CfexrDtMkskZk9+ec2mfTFgSeMwdxVHNkWqJExgdzKFAJy7UfWlyE2XDBQEDd7M0i3lmf8judCY6KPtfO+yBMbC/nM5rfHrBxNM6WFuIIgp4xAUn98ySFj8FG4VufPKJwzNKDu4pKc1wHJCjcVi29nFQpw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wKe4+eswVglH6aX6Pa8I1z23q0ikbNUwkRlKjzuq1oI=;
 b=rZNYwFJQ6b87+oTXiNw/4mFku8E1T8l6UsxfmjdbNGnlv8mDGbEjUMj7TIkriMAHaozT5y20N7j8By8HSgWhoXNBHrLggw+MY6L708djDX7qu4AfMnf4fiv+F3eAqUqEGcbwxWAQaK30H/7yT01JWkbHyQsj/d1g/+48ipchV2U=
Received: from LV8PR10MB7920.namprd10.prod.outlook.com (2603:10b6:408:1fd::10)
 by PH7PR10MB6652.namprd10.prod.outlook.com (2603:10b6:510:20b::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.7633.21; Wed, 5 Jun
 2024 13:41:11 +0000
Received: from LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::c7d2:7ee3:c9c8:296e]) by LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::c7d2:7ee3:c9c8:296e%4]) with mapi id 15.20.7633.021; Wed, 5 Jun 2024
 13:41:11 +0000
Date: Wed, 5 Jun 2024 15:41:05 +0200
To: Alec Brown <alec.r.brown@oracle.com>
Subject: Re: [PATCH] cli_lock: Added build option to block command line
 interface
Message-ID: <ZmBq8ScvlMY2X7oM@tomti.i.net-space.pl>
References: <20240124062637.2271127-1-alec.r.brown@oracle.com>
Content-Disposition: inline
In-Reply-To: <20240124062637.2271127-1-alec.r.brown@oracle.com>
X-ClientProxiedBy: WA1P291CA0001.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:19::12) To LV8PR10MB7920.namprd10.prod.outlook.com
 (2603:10b6:408:1fd::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR10MB7920:EE_|PH7PR10MB6652:EE_
X-MS-Office365-Filtering-Correlation-Id: 07d2217d-92b9-4ef9-d9da-08dc85652978
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230031|366007|376005|1800799015;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?0ucEXRXQJ1Dk/glWobvpnkgCFzgBCdHvf+vtJKSbjHaDzARgTgut1rkJhxD3?=
 =?us-ascii?Q?4sV08o+BjYyz4vd0bK43yYPnPslu1UmKxrwFhtwMfGiUiJyU1NdyZOpuc2eZ?=
 =?us-ascii?Q?8QnhqrA+nOwi2hEscQi5AfSa4TdZyyLdaJu/KX3QoSR8vNZVGzvIQplvfNDQ?=
 =?us-ascii?Q?xEG1WqJHA78mMHy76Ef/glUeOAW9XIWxd+psCdmE8u+nUf6GtRPrJnLaEzqB?=
 =?us-ascii?Q?gWKaA9Wlc6KuQgIJxVzOzUGhifqcNmASL4ynE4XWhgnWhIGkrAKVsBBqJ/d2?=
 =?us-ascii?Q?E31KLKxGL1W6ZTALc3AyYE8Kat4/mVS8TvkrQY7llYHQv6uUeg2ctMuAp9sx?=
 =?us-ascii?Q?GqGgoqsx+/yUKM9Au27F6P9XPj6b5OUKVlMarnp7d7XHoZAp6LI4mupmjpVS?=
 =?us-ascii?Q?QSe72QYsvOuBIwWxAbjSyTf0UfLYPjpprGYWABZwn6dFE7riv2ejVysRSNFe?=
 =?us-ascii?Q?BTvlwSfGqjr0N4UZgaEDIIxZrftQxmzgrX7x4Qsjy7awPT/aoXeOIp4Y3YXN?=
 =?us-ascii?Q?PQUwMT0JMrJtdJXIgzZ+JAPAD9q30zI0o5ZM3wWTfSa5GRrwP5cDWIxqf0Gh?=
 =?us-ascii?Q?1dFDy43d9WxeQWv8aA3n02TVQQETZPinbBYH1Jr5VkhuSzpr7DQoaqMNnb8g?=
 =?us-ascii?Q?HsfHJAxAWfD60aK43+WKO5rfv2Pho5ZiiGvCOF+v6IqA0J8kYWOhM68Juonj?=
 =?us-ascii?Q?92+0yLpyYR/G/XNCr70Mc0gW71U4QQ/3gAZdb3NsB3DUV6VRg5WGVU4x95qT?=
 =?us-ascii?Q?XP2508wSdq1LfC/ytyQuuh+T8GZigAnj4Wc23KPvjq8qHN57rgmIS3nov6W0?=
 =?us-ascii?Q?PyI2bq+0Nbtt8cWIQvBRWZZvSfot+e4fHOvts+4jPT5C0ah6fNGwu2DFmjf+?=
 =?us-ascii?Q?apUV2h3c7Rqs/zGspnWSgVTZWBzb4g4S28tICvCnbqfHNbkkoU6M9UNqFJ1X?=
 =?us-ascii?Q?mJlrKSQkxUIOeqGIwMKi384PAU5EbxNv+q7BveVMBNRbTtxsdgLbFJtyoMnK?=
 =?us-ascii?Q?9OF16J23Pa94vlWvX/ZJlqUMjZhCx/WeSpPL8bJDONYS94cr9DWPpTKiCp+7?=
 =?us-ascii?Q?E38GXVHiOoN4Ryzs6dMYkJS5q/m2rB54j+ALukjny4YbYYE7XQ9NCFpsYzYR?=
 =?us-ascii?Q?qNUHOlKY6XG3uB3iB9K0C8qmooEs3lH7ZLAqyT3YSWnyf5om+ACkLBf65WHG?=
 =?us-ascii?Q?/LhJAdod36fYzkPMbeBA7hq10qHWB1MT3eh782DGoBAcZKfnKjyKXTqvRUE1?=
 =?us-ascii?Q?lC8JiOpKDefExLOsmAaePx8ZxsK6h/XDp6cFl67xAw=3D=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8PR10MB7920.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230031)(366007)(376005)(1800799015); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?x2m3BzH9JCfCCHcggZ+i31ymRV9IlnRP8b6oidZyx27LT1gq5Ne66o+S7L50?=
 =?us-ascii?Q?wIRsmv1K3Zz8TKvEoBfu8jkOSYfL9MCNkPMbgxu8WlvlAQD4t8/XCa5qciKu?=
 =?us-ascii?Q?asROqloO/mRKGvb8+rd/kIX/1hjypQgvujYOC9N1boVZ5XotOLUUQwnhUjHW?=
 =?us-ascii?Q?ejxQVeKxaOxfbQFXys9C3ys4DQX51qMcSNCoMVTHKqaz36qUVLW29NM5Z3gi?=
 =?us-ascii?Q?DSrKR+R+NCr15QaREWpdZiBnH8oRRFh+NTkPRETOeuOwlAAsH9KWYYHIu/HC?=
 =?us-ascii?Q?2YgJ3Jk0V/sITk+l0FesVi4qixXcw1ihJUWrj3Q33s1mhJbw9im+gooJ/XpR?=
 =?us-ascii?Q?olohKaDPkrkrTTHQ+qLOpHCbkQa9m8Zrzyp36n19XMz5a7VXJPS8DE5M+JtQ?=
 =?us-ascii?Q?lBsSH4YWnhbE/42CWqEGjJTWIAh4tk7yxor2/He21O9MZY4MoyGR1qv2Ez4H?=
 =?us-ascii?Q?QTZfM661+fwMmqRuClmfHkLVdJyqF+/stQXwy4EUbnQI5MdX8eKHGwsrvdLh?=
 =?us-ascii?Q?2zkxSKL3Faysp+TnEdQRli663/+TfRDLUb/008/dVsrCWWjuiyHKfq5cFydn?=
 =?us-ascii?Q?cjaCzxIfM2sVaqOU/YO0V1t5W7M3VOsNBcpwRRj1YSMd/Q+Pe42vhZ68RIeW?=
 =?us-ascii?Q?VMZwMItSyYmMmik1bfsD9v4X8ny4VAgeYc7v6aMFqiSCINQd864l6WV4Mad0?=
 =?us-ascii?Q?1rwDq/Jt47zsPSl2lGwqT3bfAP+Ru762rKgkEDKaJquAe4qVGseKFxHWhLT3?=
 =?us-ascii?Q?PXm2q/+X4v16ywymfNNSIypKUCZHaZH8iYv2AS9hJ2gxCU3VRtew9+Bt6Qp8?=
 =?us-ascii?Q?h05nouqH4CtSpSHGv7yyn85oS5x5CNOTVay8amK//EiJBxHGh0+WM9sslLn0?=
 =?us-ascii?Q?kqFL25//TsQ7qga/K/qEoxDWeHCgqD7tSOYYvELcrzA52n6XYONGG94UgvFV?=
 =?us-ascii?Q?4vsmWGF9OBTAfEJbUFTXgbD+YAT8j8hupLCbA0iHz59QNigeoRPPWJLKwHfc?=
 =?us-ascii?Q?6Y4W8IDcvVvlKHpRW5qey5ZYES/mqz1/WRsZBueGt5rsvdspTh+wJxkVtDSA?=
 =?us-ascii?Q?e0LvJPSjTzUPS2GdlbGtLW9AmAqcxpVupciLdrZ9p+bmriewg8/Nk4dY7feh?=
 =?us-ascii?Q?L6mAaM9hGBy5iwGEC9N39/Yjq9eaG6fTlql4nOPgqBK8MfBYHafKPW5NTDTb?=
 =?us-ascii?Q?kHFzPbl3JEpPC1+erzw9yqQk5YKnKKvmMI6q5du7wF+ZT3tbqanDtKuX6RmQ?=
 =?us-ascii?Q?VyErA4JMc/EOVo7u/onPr2nMre+zoPlNYykXOnkKG1DDOnLauBqHgfhoB4OT?=
 =?us-ascii?Q?FbYS6ANFHuPl266dJo8iDGIQ5iaMd1K//qGAZ5XPYbSIUan7ahhdDs5u4gOt?=
 =?us-ascii?Q?mOT/RiG1yz2KjT7hUUd/T259lXSslAjk90ZpS2XWptKI4pnAoApe7vVsUEXX?=
 =?us-ascii?Q?vquEH8gjnNTfeURNfwF1YQLbv2K1oJSjKh/5BYtHMxf/nMK4GM981EIiwM24?=
 =?us-ascii?Q?txzmrb5AuUQD5B6uAcOZ0a3ALm16Iy1go9tVldYZIr3zcrea6OhVDqQzX1Xk?=
 =?us-ascii?Q?NSXY3c6DBRb3g06X/K1ElEEmA9Mij2hqX6UtOk/i?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: 9OayZVmsx4Zfcxkt/IGiAReSNd3fUlHfEKwBSvAgQrzMvSjduvWWvtvQX00isixPXKEmOTF5rnjODcuBLdiLFAiYV0Q+QcSmyoV5oYr6tR1zZVdd+zzQSSwXEIPCARNNb63UCVSjWRBg6x37lDoaiotKQebqJk7gD88RJs4ietPX94P4XpaIczrZS2FCPmjysWkpaNVzacE2UXB5ZCo49W6rI1fSDiDvRTYexjrSX82pLS2spJsUUnHkCZlrHJGL/RZrkyBmtVAz7VqF+4D7u/WeSPLYPZlvWlVeWVkd5ioQRXtg63X0eejdA3nJ1hJzH10cjMFWfEOkzWkZUyLFTnENVYusINLyWjoX20balLpFchT2YchLcxDRICfUMws/RHxa3jBkrQuqBAWqKhnX9HygVPJGHAjY9VScobBF+lp168y+TDncPrBp0B/f+3oS1nC0UkhBEEPEYzDVB0suXoxqmbzj/pBXvhDoRPMFPMCstaA6tZLEN38D5LowQ4+iNS/GjSZ1ldTJqgz6hai1wsbVi7RY51kevzr5u9+M6hX0sPGxd+DkENbsYOxrv7/0lwKEIJFu/X3PvAdg5MNC6tb5zlgOi0zh8iU8Kq14vE4=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 07d2217d-92b9-4ef9-d9da-08dc85652978
X-MS-Exchange-CrossTenant-AuthSource: LV8PR10MB7920.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Jun 2024 13:41:11.4824 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /jKY7MSCYg5jr4l9pjpaXjBLenmm3fut10GgmuegjXkvsZi14/1OH1ja5ntO8KvzAM7AEkLxJx2u+/mNpNHqvg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR10MB6652
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1039,Hydra:6.0.680,FMLib:17.12.28.16
 definitions=2024-06-05_02,2024-06-05_02,2024-05-17_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 phishscore=0
 adultscore=0 bulkscore=0 spamscore=0 malwarescore=0 mlxscore=0
 suspectscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2405010000 definitions=main-2406050104
X-Proofpoint-ORIG-GUID: FSNK-kc7CYVqmd3BDM-ho3ZjjZ61ASoW
X-Proofpoint-GUID: FSNK-kc7CYVqmd3BDM-ho3ZjjZ61ASoW
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gV2VkLCBKYW4gMjQsIDIwMjQgYXQgMDY6MjY6MzdBTSArMDAwMCwgQWxlYyBCcm93biB3cm90
ZToKPiBBZGRlZCBmdW5jdGlvbmFsaXR5IHRvIGRpc2FibGUgY29tbWFuZCBsaW5lIGludGVyZmFj
ZSBhY2Nlc3MgYW5kIGVkaXRpbmcgb2YgR1JVQgo+IG1lbnUgZW50cmllcyBpZiBHUlVCIGltYWdl
IGlzIGJ1aWx0IHdpdGggLS1kaXNhYmxlLWNsaS4KPgo+IFNpZ25lZC1vZmYtYnk6IEFsZWMgQnJv
d24gPGFsZWMuci5icm93bkBvcmFjbGUuY29tPgoKUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8
ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+CgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2
ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRl
dmVsCg==
