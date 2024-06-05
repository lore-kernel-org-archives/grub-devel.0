Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B0C0FC25B76
	for <grub-devel@archiver.kernel.org>; Wed,  5 Jun 2024 15:05:43 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sEsCQ-00052A-0U; Wed, 05 Jun 2024 11:05:14 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1sEsCN-00051T-US
 for grub-devel@gnu.org; Wed, 05 Jun 2024 11:05:12 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1sEsCG-0001h5-Kc
 for grub-devel@gnu.org; Wed, 05 Jun 2024 11:05:11 -0400
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 455C9deE015509; Wed, 5 Jun 2024 15:04:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=cc : content-type :
 date : from : in-reply-to : message-id : mime-version : references :
 subject : to; s=corp-2023-11-20;
 bh=PNX9HJ1Lz34PP7f8ByAW/86+34HMielWDu6CMzOEK3o=;
 b=H2B5Rad3lXtjAQJ16q9cONTGSv67PorChBno4pYVH5fmmzBQ4wIaXXu3CXpsKeh1A771
 1jqx4MUZCYR2zOgoH/op51Y1Gm2erM5InDFIiWE04VUNQYt6myd2VDxIF6lRZsJsu6Ek
 /K/JjYnBI8WJfgxqk9QJ2eaWq1lg07/qM99TpQUaBu+ZJcOHjnsYiMDKJdPCMd/m/fVo
 dU7RTsC3E8sAwF3LC6CKPuxB55X5Hj/WMrSjSiCqTCz+ycLHX6rx5ISoY/CAt8n0MWvV
 hNiaiH6J27ug3WZNIPhg118LK9THwTwJqIv0kVRwCbr1E4Y/t9i98NSuMzZ3+yA0Jvcc MA== 
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3yjbtw9gqj-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 05 Jun 2024 15:04:56 +0000
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 455F3ebF025201; Wed, 5 Jun 2024 15:04:55 GMT
Received: from nam12-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam12lp2177.outbound.protection.outlook.com [104.47.55.177])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3ygrta5qsn-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 05 Jun 2024 15:04:55 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=iIl5HKF/MGulCAJknGyLkWh7fEXZN0l+JzQTNHN9j+/I7g2cHuXCppiCGLANweyDXa24O91wZ5CwDGKsjQ1HHhF4NnUVkGei9Dn3Fay1q5roD27MvFCPciexa0PEC5iCp9v1qL+r1L1KyHhA1P9Qdmf8BiRNpZWX/EN8mrvBsXAd8fpPREy6jVS2zkuSYv3o6giPFJfM9cuvtapYniVHYuD9MwaWL7Ug4gFDnpqvuVQ1T/iAUm681nhfd5xEtv2R0xP9UVwHHoMM2PX5067u28Hmp19EgC/gUVugljAhjMkQFKQcA5uALfj93mhPkynhZcbccKmn0zWvYqaxfGmZ5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PNX9HJ1Lz34PP7f8ByAW/86+34HMielWDu6CMzOEK3o=;
 b=Xfqa5b3qQGqSMCp2Lgvjc4b/vsgyVEEB1MVJYwq1k8h1/FlODhFuA3EGv5QOqBnCoPJudN8OAu42ZnH4wlCunpjUgWIP355kY2dX0hps1CenBd3brxXOT5GmdLpd1MEYVM9OPMHvyCDlYFbS6L77FkwdrKIhej9wdNNH4XEYLlKAdR/w2rOMsrJ8C/XzVk6BaJEuewkb63sNuIeLZHOtbpdQm6q6jNWcEHkXzipaodHm9g5ioIYQFP77GfeMO9isfxIWUeZJUdoqArAGyJRxVLnqGRh2KvBGpnHt7KQjT7ZSh2/QwzFMn6CgygoDLYIo2UB/JUFrvXZo4HHZU5O8JA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PNX9HJ1Lz34PP7f8ByAW/86+34HMielWDu6CMzOEK3o=;
 b=Sj9L6wQlHnIIgXInMXVT89AMlS9UtXp9QDHdzEUi7O4681uTPDteq+sxLv/E96e2GDMvazi3GqTIyvjehh7Lh7dPmW102TIPejGHvmI8BPRFCOl9/UDCqk8oWzxTsnpo6MjIHG5j6CNTqQC1bJ8ieQ1AUrk61IhH2IEjFmFTsTk=
Received: from LV8PR10MB7920.namprd10.prod.outlook.com (2603:10b6:408:1fd::10)
 by SJ0PR10MB4639.namprd10.prod.outlook.com (2603:10b6:a03:2db::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.7633.26; Wed, 5 Jun
 2024 15:04:53 +0000
Received: from LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::c7d2:7ee3:c9c8:296e]) by LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::c7d2:7ee3:c9c8:296e%4]) with mapi id 15.20.7633.021; Wed, 5 Jun 2024
 15:04:53 +0000
Date: Wed, 5 Jun 2024 17:04:46 +0200
To: Gary Lin <glin@suse.com>
Subject: Re: [PATCH v16 02/20] libtasn1: import libtasn1-4.19.0
Message-ID: <ZmB+jtl/VLGhDGlB@tomti.i.net-space.pl>
References: <20240515050712.21495-1-glin@suse.com>
 <20240515050712.21495-3-glin@suse.com>
Content-Disposition: inline
In-Reply-To: <20240515050712.21495-3-glin@suse.com>
X-ClientProxiedBy: WA2P291CA0007.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1e::10) To LV8PR10MB7920.namprd10.prod.outlook.com
 (2603:10b6:408:1fd::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR10MB7920:EE_|SJ0PR10MB4639:EE_
X-MS-Office365-Filtering-Correlation-Id: 830b2424-2422-463d-05a2-08dc8570da98
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230031|366007|1800799015|7416005|376005;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?CuVqhTLjajl2cddgqWzkw3BuSvQgps1SBkEA9GKCnnRelZm5xgmgUJLhTJNO?=
 =?us-ascii?Q?FP2wIGpmw8d+xcpS1z4sdpftK5St3O5dgIqyRb+gxaY8y6JegHjvNfpSGppy?=
 =?us-ascii?Q?4CB6MVZW6H9PPxw1552m7GusaWKWUdR+89nRtmE3j4LkLvnQFqqfmb2J61mp?=
 =?us-ascii?Q?6rS11Vax0fa5kcYRNWWlAY65H6XPcgIV71WODGiSp0PXL4YCWOzUGunP7JhS?=
 =?us-ascii?Q?aHKfGfTcWnORsJzETYv2QF6AsAG6MxYRGJkfPetmtBD8X6m8uGUgWuLWMrii?=
 =?us-ascii?Q?89M+AAm7HJ8Ph3YQKcG+8OSkhCQMY8rPXhcpSjOX9XWzaiIWv8wdPEZE+2X1?=
 =?us-ascii?Q?N3U6s09EEChWqeOnUZDb+YVJmr2+FXeR2hAwi6kaKbzSWfTzGHtyUyzxej+q?=
 =?us-ascii?Q?bfsllLuL5QpW2Gbaz9zN4vK6NNrLRt1McGxnAZkLRFpldTvsb3ZgiDfhYOMk?=
 =?us-ascii?Q?cp9LiTIFlj4K1Di/iyZCon0nCGu5xez1RQLFzpO32AUGvSg27xpbTLGmzuY8?=
 =?us-ascii?Q?X4QDDsnHindniERVaceDpTknfm7eG8n4cgpa9+yHgRzJct2hrhc+zrMDVBpC?=
 =?us-ascii?Q?L82Xge1YI+ETEI6rXnaan8Kte3bnvz8CB9enBXiTqMTTHk1kieXGLk9m4mQs?=
 =?us-ascii?Q?Car8/xRDGF8ideqtX35YbZrvRxEjFRiY3P5qdRmlesJW4P4+6o4ZRAH/VtMy?=
 =?us-ascii?Q?B83oujI76v9Vfkfe5mNaZHJ5pR6ikj2Ms0Wdjof6HqT40G5bKu8hRPZJS17K?=
 =?us-ascii?Q?bzu1NpsPuMrI7PxnQlEENhNNaToNtMeIp0n8bmmKdoQxh0unDQGGrYxLEkKq?=
 =?us-ascii?Q?33fcL76Z98JFYb7ysFVX1cFbB0h8Zo+wpd1k+M8fqY2UrYKkDYT4UtOeKMEx?=
 =?us-ascii?Q?azsFYJzGVDg0J4+TAmQNJI6ku25yata9xmW+zb47aVqCXtOJuptuy7FnEYIQ?=
 =?us-ascii?Q?411k11N2HZyajOa5tLDEungP/4X8XO6s49TLxQfascl54ME9EecTNpbrQsef?=
 =?us-ascii?Q?CFcHihNfVjN9zaE7JUYU8HKYFxeHiM28KJPvwkdLpX3LsHy6pRA8VnuQQ9oq?=
 =?us-ascii?Q?bsSvA2TuR6/T45ogkqp3o7HxoTSszd+ZBb+tcU+6XDhojvBw0LZpvHN/7jws?=
 =?us-ascii?Q?sb0Ec/UQs1ZHu0R66u4E7ukAGNRNsD4CD3tUHeoKUII35fmDXBJ1jhPBayYd?=
 =?us-ascii?Q?AML/dqJjMwW3bmCtLq3sL9K+/l63isftsZWo7GgMYC8PXu/Ri48E+SWSX+l3?=
 =?us-ascii?Q?OiqQTUCXyqDoTC1gJPEi6nrwID2szDQGKi8/0foiLw=3D=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8PR10MB7920.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230031)(366007)(1800799015)(7416005)(376005); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?S5Mo2R61G7kUJ3fjOoSwreuw6Sox6lv6kDandzvp24GuS2p6dhjb0rUCp2yF?=
 =?us-ascii?Q?zSe0nxN22fLjMYLhMMf+Wa4l5pBy7oWBk/jQQRt90RCsGkXsox4Vwy/9kNwE?=
 =?us-ascii?Q?xD9l9XF9QuHvOazo5zu+TJJWTT7wXs7tcvVw/AlocBSPGJyFmtnbPgScwcVP?=
 =?us-ascii?Q?7vVgBImgV1I+ePEg/9RvPrHLIpsUAvuJkYY4TXI2osE/ouWBfOQZcg5P8p2w?=
 =?us-ascii?Q?YBqxim6HcgjPiVskq/b/rfDINSJnGlYqaRi66jRNHQ/bKtzNbLWOJqLRlx8a?=
 =?us-ascii?Q?hNTepCcEiiZXVZF+wKheW+rLH+mKnrqdRLwZHkY1PdQ89fWqn+QzutKt7ukT?=
 =?us-ascii?Q?G88bJIfPf1z3PWKIW+WbDQHwjCwp8743WZV1Zse2ANn5sh0bo+iqxjwEEBqh?=
 =?us-ascii?Q?DwRnj9kmvrzCZ9GKJriGmQlRgXn9cHZQGfARdWSUEbn4MEb8cIOnHBm5dBp1?=
 =?us-ascii?Q?J3813ZHWKlanX6K8OROMeeENHUulRNGKSiorlUo2q6MvPnwZwQsC6/kHgDow?=
 =?us-ascii?Q?MweswLmm1EDE4mVmrWM490ExGYXhTbhMAFNXqgQyoX4AKiUuWGceTGzwxtwo?=
 =?us-ascii?Q?hj8RFz4OOMkeuA+d2ln8XFgFgyyUcstE+TpQLKdS97CQJmhGvXlWUv+AoCul?=
 =?us-ascii?Q?VVlbhvy0DrMTHkTG8SKTt1CGuKWIynfp6JPbwO/AYo/JUSc7rzR95VYml4ig?=
 =?us-ascii?Q?QIShfRR0Cwtg+SR0vJgQmgc67gigBig81ZsmHNMRVN3jYMoAB/goYf261BOZ?=
 =?us-ascii?Q?Sc3F5mcn8nInOWo7ftRFPHJbconEw/COs4slGNEJsKQ0h+TrcLrufVqPRxe4?=
 =?us-ascii?Q?0a6dg29c3nVPkEkbmjnMXg0CejC5xzfB2mGVTlXavZ3ZX828c/aUaG/opziY?=
 =?us-ascii?Q?Dl+jLETT8JbMFW2SxH1WsQkG2oF0GzvMvaboVADaPVn8BJVLDe65lb1n1ibm?=
 =?us-ascii?Q?0xTfqLyXckwlr2wQjFJCTSTVrOQ9pKRRCohhA4kOsiTpe9rOG0jy4aa3xllR?=
 =?us-ascii?Q?N4ZiI9WZ0reRAo/7vZ9opB+ffFcMMxz2TZ8uA1QwCt1xTzoKb8xHGcL1Y2vg?=
 =?us-ascii?Q?XAgHHG0uM6DV5PXO2noUPkezcdH4qCZsAjbCsO8La1KEbYcjbsTA2wHwch2n?=
 =?us-ascii?Q?3pgrpg/WPZVxVKxTw0SVCMKFXeFHTFOahz7ooT+tg6YcS0nxaTHI+ie8ku6v?=
 =?us-ascii?Q?k30qiaABMb032QOHx0EIqGBY5AXzs62A1pt47GBQbfeWX0ubEyRbmMDlKMKv?=
 =?us-ascii?Q?xeF8oY9299TDICdDhKZlGCo5eMYhasqUGgoSwF4h1RWk6VVlrD7CoV+/wcz0?=
 =?us-ascii?Q?3DfEDFSfGH9z+qvH0kjTP102GfyMaxmVqCcgHXF8r775TEyCd9JzevbyuR0w?=
 =?us-ascii?Q?t4Od6RrdAxYsvyVGgeckZYAqttHcnzgoU6Z/9mmbU+A+72ynJpnB7pq1E8zg?=
 =?us-ascii?Q?bDfolcj68EV3lMO6RE8h18xFcr/yJtG9PCVZzCPkba+igiIm8r+wv3wA/ns6?=
 =?us-ascii?Q?YaLtxcoNLx0K7H/4m9fOu/d9xOpahdLrWj0CBNSxY3LyrnOmng1LUJifD/N7?=
 =?us-ascii?Q?9rgHQ70kvAsQ0p5QnYaLbZGmoVwJwKz3lIegOxA5?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: my3xuojZlHin7aJRIN9aRSCJgsDjuxnG0CjwKgpI32ts3fORygu7Zw5qqYkq2RZjwhD4yyoA6S271BDqdr5Ce4i7jj4XltoJDo/7sK1plZQo5TiLXiluT5OiMJMhDPlGyvN4IEYjxZMdCH5fVpXhfuLtwwfNRCKx9sJGp2UQY9GCMYkPZ4YSyCetfMdSfNeYL/EegfgxVo7Y6PBvRJpSe/X0IbyohqlcoQatfABr18sESe8NHb81tiQ9KDEeUrEVoH8bYeAecwb5R2z8G3lq97wz9KnHq7u8faZXrZuSiwBPByZfSKcZh17bv+kT8gJV+EdlY/stuNUheFFhTIj8qqCb5Tv5NBQ9EJ5mDwykVbCvSC9zRl2kubcYUKFMvvw6JHasuyS0BPNHcLZ9sex+V2zu8XzDhgX3tK8vR+t/jlb/g1eRKommljBJn5Rbdxo4i3UvU4qvjMluxDnMfdDHVFpwvInjQgIQvZNdicP3goOIigMcBx9teFQdfqY0O6I2JUUeSogA6aSQMgRohRBF5op/dew9dtoI8XLeKTM08EaP0F/PSL4WUo2IbBvRiX3IkdpH/8LG43ewOYRenYC/ucdmgigdlrTWbldIkZ7Ibuc=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 830b2424-2422-463d-05a2-08dc8570da98
X-MS-Exchange-CrossTenant-AuthSource: LV8PR10MB7920.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Jun 2024 15:04:53.1148 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /WE5s/ysGgAdzV+s4QpmjDu5PjAq5M2eNvQkuIZOmWDcD4B00YdzlpglJSMlgc030ryILlOfgyV7Lk52UAyrvA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR10MB4639
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1039,Hydra:6.0.680,FMLib:17.12.28.16
 definitions=2024-06-05_02,2024-06-05_02,2024-05-17_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 bulkscore=0 spamscore=0
 adultscore=0 suspectscore=0 malwarescore=0 mlxscore=0 phishscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2405010000
 definitions=main-2406050114
X-Proofpoint-GUID: IYoUnSRPO_YqcoR6pYs27IGnJtRcj4mF
X-Proofpoint-ORIG-GUID: IYoUnSRPO_YqcoR6pYs27IGnJtRcj4mF
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 The development of GNU GRUB <grub-devel@gnu.org>,
 Hernan Gatta <hegatta@linux.microsoft.com>, Daniel Axtens <dja@axtens.net>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 Vladimir Serbinenko <phcoder@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gV2VkLCBNYXkgMTUsIDIwMjQgYXQgMDE6MDY6NTRQTSArMDgwMCwgR2FyeSBMaW4gd3JvdGU6
Cj4gRnJvbTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+Cj4KPiBJbXBvcnQgYSB2ZXJ5
IHRyaW1tZWQtZG93biBzZXQgb2YgbGlidGFzbjEgZmlsZXM6CgpJIGhvcGUgeW91IG1lcmdlIHRo
ZSBsYXRlc3Qgb25lLi4uCgo+IHB1c2hkIC90bXAKCkkgd291bGQgY3JlYXRlIHRtcCBkaXIgaW4g
dGhlIEdSVUIgc291cmNlIGNvZGUgYW5kIGV4dHJhY3QgbGlidGFzbjEKdGhlcmUuIFRoZW4gSSB3
b3VsZCByZW1vdmUgdGhlIHRtcCBkaXIuCgo+IHdnZXQgaHR0cHM6Ly9mdHAuZ251Lm9yZy9nbnUv
bGlidGFzbjEvbGlidGFzbjEtNC4xOS4wLnRhci5nego+IHRhciAteGYgbGlidGFzbjEtNC4xOS4w
LnRhci5negoKVGhlICItIiBpcyBub3QgbmVlZGVkLiBQbGVhc2UgZHJvcCBpdC4KCj4gcG9wZAo+
IHB1c2hkIGdydWItY29yZS9saWIKPiBybSAtcmYgbGlidGFzbjEKPiBta2RpciBsaWJ0YXNuMQo+
IGNwIC90bXAvbGlidGFzbjEtNC4xOS4wL3tSRUFETUUubWQsQ09QWUlOR30gbGlidGFzbjEvCj4g
bWtkaXIgbGlidGFzbjEvbGliCj4gY3AgL3RtcC9saWJ0YXNuMS00LjE5LjAvbGliL3tjb2Rpbmcu
YyxkZWNvZGluZy5jLGVsZW1lbnQuYyxlbGVtZW50LmgsZXJyb3JzLmMsZ3N0ci5jLGdzdHIuaCxp
bnQuaCxwYXJzZXJfYXV4LmMscGFyc2VyX2F1eC5oLHN0cnVjdHVyZS5jLHN0cnVjdHVyZS5ofSBs
aWJ0YXNuMS9saWIKPiBjcCAvdG1wL2xpYnRhc24xLTQuMTkuMC9saWIvaW5jbHVkZXMvbGlidGFz
bjEuaCAuLi8uLi9pbmNsdWRlL2dydWIvCj4gZ2l0IGFkZCBsaWJ0YXNuMS8gLi4vLi4vaW5jbHVk
ZS9ncnViL2xpYnRhc24xLmgKCkkgYW0gbm90IE9LIHdpdGggYWRkaW5nIGxpYnRhc24xLmggdG8g
dGhlIGluY2x1ZGUvZ3J1Yi4gUGxlYXNlIGRvIG5vdCBkbwp0aGF0LiBJIHRoaW5rIGdvb2QgZXhh
bXBsZSBob3cgaXQgc2hvdWxkIGJlIGRvbmUgaXMgaW4gbWluaUxaTyBsaWIuCgpEYW5pZWwKCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwg
bWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFp
bG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
