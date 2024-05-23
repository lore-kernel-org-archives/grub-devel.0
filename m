Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id ECECBC25B75
	for <grub-devel@archiver.kernel.org>; Thu, 23 May 2024 15:22:45 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sAAGR-0000MS-3N; Thu, 23 May 2024 11:21:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1sAAGP-0000Lm-2N
 for grub-devel@gnu.org; Thu, 23 May 2024 11:21:53 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1sAAGJ-00008W-BG
 for grub-devel@gnu.org; Thu, 23 May 2024 11:21:52 -0400
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 44NEi87O005335; Thu, 23 May 2024 15:21:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2023-11-20;
 bh=yG903RsyjGoXKKpZFjotAZe6M+788Rqjc5Hmxyk5V5M=;
 b=E5Y8acaa7ZUAA84bDm6gIEdfs3aZF8ZAUlHPe+48B5Mq5JOQrvpcTycx9IcUpwMsjAEk
 b6kNDDF6eiqxWUva3bHTtMb6+v7HJjAmRIAL+4hq2e/s0egOJdDfHuNdzhFK119rLqqO
 s2dq6yQm89u6vEypv7Ub80IIw+8P8nwGsQOaP6lYgwVs48e4bcCDj8JQa7IpkSjGTXUA
 GaOqUSUehx/nQutGLxuOHbnFRv+MFZ/00Itr27li0/g72gTMPv9C2KoRMQzoFtoEdh9i
 wOaooYjLXSWfoOR/qcnRItAvGWqQJ5iYAMMC6dHVdzSUtRqirMIXCVsCLNTKBCjlO9NW QQ== 
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3y6k46afk2-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 23 May 2024 15:21:43 +0000
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 44NF6B1k038479; Thu, 23 May 2024 15:21:42 GMT
Received: from nam11-co1-obe.outbound.protection.outlook.com
 (mail-co1nam11lp2169.outbound.protection.outlook.com [104.47.56.169])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3y6jsgqtuv-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 23 May 2024 15:21:42 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=YB2jGAMTcFAI2Z1jfKxM5Cykbaqdw9UUBKYnV88VlcI6XyR3ls629Y12DRC2wiB8pom5s8hgtHiT6ikdILLevbA/ZC2E5ZdMJAQBYEURqcjrQDlT+quuVpWij+86NQyTlUZctWmw6OV32Oh96ADHAcE3tKCe273aJ0oQZEP2bwAqL8/bCrUafjFjDhdwsXFB38fOfkdsAl0cy8jqma6JlcMgssvm/gvrG1APdzKZI+lLDk5ZCTu2fgwCkCm0E3dxZrbTsoT7AaEv7oNOHAMpUvkRaRlXEHo0QaDjdsxxeWI2I1QPpbRwiYLWzeSzvpT2j3kG6obGxelITqjXkBbdNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yG903RsyjGoXKKpZFjotAZe6M+788Rqjc5Hmxyk5V5M=;
 b=Ep8o6VgpN+POOXBaVTCUvNImZzASH82X7mXaiRpwlwvjh/6wR16mygLPHTYyCa2dbHn1gu65YIqDg+IVz54YO0dUiufjV6GcSYIQ6vMe7QjcuQArzGtINDEQmySvVJ9CkqP6aHf4m02SjVhBfqkmhepvrPs08pePPjdUGzd5N/x4huNlr8V/UJGnUcx0raFYWIDPignn7zV28eC4s3vy6+JAJYdRWNnSQDiea26IFOXJzuDXS5naV1lCFJD3/av7W6wr3Hnrc2akHCbgbtmIz7wzX+A5tGegxoybZc9embGYXRYD1jJLdbT9OYywm0QdYWHJrpzo5jAAeaerg4wqjw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yG903RsyjGoXKKpZFjotAZe6M+788Rqjc5Hmxyk5V5M=;
 b=LqUwDciPxOMZPwAuzGE5Joivxal9jhJ7hStZWhSpXKfRuCCoLFmhcNT4FW2BfwHzTFwTsBeOiwQQbFj0ryqpFAsZYhhswD7FxnHuEfFENsvqGasEtRSC7sTR2CoRkjksIuK9vJU7OZiLcVhCLNVeKLSGm7gPPCHxjt/nIjCmwxM=
Received: from LV8PR10MB7920.namprd10.prod.outlook.com (2603:10b6:408:1fd::10)
 by MW5PR10MB5827.namprd10.prod.outlook.com (2603:10b6:303:19c::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.7587.36; Thu, 23 May
 2024 15:21:40 +0000
Received: from LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::c7d2:7ee3:c9c8:296e]) by LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::c7d2:7ee3:c9c8:296e%4]) with mapi id 15.20.7611.016; Thu, 23 May 2024
 15:21:40 +0000
Date: Thu, 23 May 2024 17:21:33 +0200
To: Avnish Chouhan <avnish@linux.ibm.com>
Subject: Re: [PATCH v2] ieee1275 radix support added for KVM on power
Message-ID: <Zk9e/eGqHdJ3cgpV@tomti.i.net-space.pl>
References: <20240523131314.44612-1-avnish@linux.ibm.com>
Content-Disposition: inline
In-Reply-To: <20240523131314.44612-1-avnish@linux.ibm.com>
X-ClientProxiedBy: WA0P291CA0004.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1::14) To LV8PR10MB7920.namprd10.prod.outlook.com
 (2603:10b6:408:1fd::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR10MB7920:EE_|MW5PR10MB5827:EE_
X-MS-Office365-Filtering-Correlation-Id: 51a4c3ac-737d-45e2-a2d7-08dc7b3c0b5d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230031|1800799015|366007|376005;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?FAY6VGv8Vi8XJnlYhRqIKMROOmdbRKjXx5Zl4k4SjlF+3CbGJVCogsj7QK+z?=
 =?us-ascii?Q?CMJmG3YfpU7KluiGTr1tdKICa4yDQhUJ6+qF3A7n/DednlpEtPwe0g6HGJso?=
 =?us-ascii?Q?v8M2wCXDZd0HQAbZVC1p1KFSl93tP+cQXXSQmSTbcGW9BRqJoX4yI2ll0a4O?=
 =?us-ascii?Q?2SWUa27osX559PrXQJE78fQvkFVc20VMgvo25giBBfbw5DhS/E7QQNQRlL5B?=
 =?us-ascii?Q?YCJLyj2Y2pIyiNd3vLE/QtT7Zjb3iXVrM0SxrbuNBqhjCtketdlO3rzmDLzN?=
 =?us-ascii?Q?edSBXWJ3RGqM9k/PCLjDDOV2+IibcxLf72ff+xFrsTfeoo4QYP/M41n07tF3?=
 =?us-ascii?Q?up9p20p0/N+F5ZXUVj45DOH6FUXVKfFXkHgrnUl/KDl24GysI1I4zONc4p3C?=
 =?us-ascii?Q?B70XwM/3Wg3vkTVRt6yp7HYK2bZ6stCL9XeSHTW8EaokIcifycTywTcxYAjx?=
 =?us-ascii?Q?m9K2SPCGl1zz2emtbVSfOEnxkngsNE73MdVOJUrbhCyyzZn61K14tXBvXipw?=
 =?us-ascii?Q?edqROQsJC6wyVIj9bV/h7rbYgrBl58qDllYNScn86twIeM7vIyD5oX1l8Ezb?=
 =?us-ascii?Q?teVFB3Q0zy0tvWUYzINLiG/6x/pvlzPSjsHfwNUUkso7xdAp64o3VNp9RbBd?=
 =?us-ascii?Q?/ny0X3zHeqKR0DmMR17TJj5fFrl9GIEOrP9FDgP11cOtffnOXxdiWqh2Yuji?=
 =?us-ascii?Q?Yl90YRu019dJi581wPTO9WNhKgKz3RwtDnzIGGGWXrc8AyMA4UhNk2BrqCTr?=
 =?us-ascii?Q?9tlyq2AvjbI10+kEr3aIaIfwwY+339c6Xc1QvIGCWa4DkXlLoYYclvMLPgrg?=
 =?us-ascii?Q?Bnn7vav743nB1qaT3F+o0m6E8N+mAamqd+/W/1jCJm4uFwaodPLIV9SvCDJz?=
 =?us-ascii?Q?o+Z0nJxNbI46rFczSMl2tYiPoUopkA1SRs7rF/cRhSQ/3mIkFombwToGHpD5?=
 =?us-ascii?Q?H2dxbiM5o+ezBSCAS5OV3yxCRR02h/NmVsUdK6EOduNMkfW3mqJmNgbp3uVa?=
 =?us-ascii?Q?Nc2BZbfiDUGQKS1OJFKU3DLzvPL5ABX7at+GDgwczooeiU9PLnc7+ExoNFAM?=
 =?us-ascii?Q?sgc3VpwwMcd6iCEMSWoB1DzOKWHutR3VAQSR60QzNaT2aFBh4HhgIsXW3rzl?=
 =?us-ascii?Q?sUlnhQtVU7CLoILHOkSoeAABVV18u3oRLJIm8jHwHtx2g8iY4wgxS8StNJiy?=
 =?us-ascii?Q?VlUi1m79xmI//qdvbkIzIEi31uGNHe9r3X1ohMGBLht1iHy/det7bKrt2Ly5?=
 =?us-ascii?Q?L2N2hI8+SVa2yVvNrCwY6BLsnSuVMxaXH4aPqPfbTg=3D=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8PR10MB7920.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230031)(1800799015)(366007)(376005); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?/ROFh1cqBBYyVLcuG1ZCmVJR4TcqjHLWL+y25pVraDUH6Fka2HYvJKIZt4BQ?=
 =?us-ascii?Q?oqgGGOZ47x4DRwT30UY63i7C1Ny222HlPB741EP1iU6B6qSExFgM2Vn88imu?=
 =?us-ascii?Q?0W8dxJv9b+xSMr695NNd1F4BbyOk4SjiW2VjR0X87Yf8DSO1trVy+LvxQ1Gn?=
 =?us-ascii?Q?9rk6QSLb7nMVpdLNNfcenfbLFJzHfXhvC+7KJtNX10KbsHSm2mNUafzQmf5X?=
 =?us-ascii?Q?3ixmIaSIsDXGFswc9u4c64VwXJczsfU/4bkINNxBhBsPKK6PUSdh5wgJ32UL?=
 =?us-ascii?Q?a/fiJH52stie5CzCD3qruMId05SqQSPoMu6UC0E32bpXIa08FvwHjfLOpB5W?=
 =?us-ascii?Q?0qkXr0oLwz6rQkdW2bsxxNbRn6KePhdMmqlLvLEucl1hcUlzt7x/VHV0xBES?=
 =?us-ascii?Q?n8DqKQBSrmglzfF8x0OzbcO4AQ+aw0SRITEjUatQZ8b/9Jm+LPkAmri3hgeq?=
 =?us-ascii?Q?dJ1lTO7kN/m7CtyqCKqKvGfA2FTH9+vGL/9aQsbMojgs+8dOAmctGmFE8zLk?=
 =?us-ascii?Q?X7ygc+q8rkrzJ54WmMDo85aT9VIO0tI0sSy4MBKYsPBGOfVU+WFxgCZSSQaN?=
 =?us-ascii?Q?IrjYYooN52Rl55ARdUu22uJ4JEqjfZGijQeavsksIgFc2wAOqYM8upKTS2i6?=
 =?us-ascii?Q?SuFr22WrPDGRdnrL8XqeNm1rUN+5y13h8JVLPmfK6SoM4golsGohKV8eUUf6?=
 =?us-ascii?Q?njMfmb9dskFL4YZYYakfbf5TEi3MGN22smrhRixH5kSE/H4QNfoQD3alGo+8?=
 =?us-ascii?Q?nvGpn2UeuUO2mmI0zs3R77owSbZ3N0joahf03lbzqlnDz5zY3Gvz31V6tTS+?=
 =?us-ascii?Q?ksTJCsh5UnUnkcTXjECn8WeC3QAko5mZmn7iqu9B39OPfX4yJ0d2zUslxZJL?=
 =?us-ascii?Q?CJ4Ztramm3mKp5u/k1XN3XRofpkBdy9o9Vi4Boe/MEmreH10RGQ2AZ8+z29N?=
 =?us-ascii?Q?CYoCQbyIzl/7dyMlVn1swH9dL3+VgHh/meyH+HUFSaeNziHrFgVU4cXQ8i4o?=
 =?us-ascii?Q?fI2BDESrH5WoI1URc8VVS+yYws0uJAzDSMCnLVvHSnReXq8FVsCu/7FLcbpZ?=
 =?us-ascii?Q?GkhgYdjIj/VJsZsByE4STgY1vzgRHskIEtQ+g9IfK6krYlt79ZXNoxKqRETo?=
 =?us-ascii?Q?o5zu28hRZYwPNley8C/wHmE8DX+3jT2wsyF+XfbYMj42mSmZ6hugY/9a3DHA?=
 =?us-ascii?Q?Iccmd6fH0nRtHFYgJbmpCA3ZlqGedni7flA3VGamuLEVo5Rj6bcZLT38pDvx?=
 =?us-ascii?Q?5OsgiSXHQ4Y7MeUGvRO1qV5c7QNOxF7k963R9UXjpsWXerc+djR1JXbSkcmg?=
 =?us-ascii?Q?DVL1ZAL+79SwUPHO+1ajkVwDx6Ph00ylgG0oj/1aiw1Z0/eg7MFNJ4VtB5a9?=
 =?us-ascii?Q?XfBSiG0Ji+U/MJgFoMBhF2HZbAKHFc186HPZO07LhLo1AWh5QNhFHthbhdSS?=
 =?us-ascii?Q?HivSLACcXSV2XkO3/HX8lNA2w4R227VwOUtdnXXgp7qkfqmi5tvs0Rk/Y2GS?=
 =?us-ascii?Q?NI+M/RzNyEXd+ol6zG9seEZl1FxrAz4uBSw39axqHidBrwH1FZPXqHunzt3X?=
 =?us-ascii?Q?j4/tYXhxcm9GEJvho7QS4w9UYBIbDZpl0u1ObA8T?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: dKuBykpV/pWX/XE5AiUQEEkcZ+TSMzT/wBmFySJf3rU1xyjHdQDKI5zrcB8T15KM/DZCSv0pled7NW0TrfbC3+2w2wW6KAqWffSsZI3K6tZuuuWvi21/7LAeudakpqm9qLwdMy1+OXt1FkqgqoAUf1w4woV3zhwZ9BZbL1282bUrjWTtaXOC8zTAJ3AUTMsRZZeS8UgS3Sp3kzE1tCOYZdb4tX4FcWKd9auMOlKnkfAlPTqB6X7CHheIqLpNugjTIwxqAboYpHkTanLHPDOwZY6r4UDq0cUhhAqTjw+7LobkTygrD+PcxoRRzVrDycvdBO60p7Jfn7muX5jJHZHgj7dUQTfsvAAC3sU/AvyMdjl4n+37f65LP0jPk/CNmNrJPw+Q93wNfTs36rxSKKSSmV5Xqxwy+cF/6SNS654nazfnnq+/RUiI2cWHrh+fiUXD+fyXQuq2LsInlARuqj7Au3YERk8zx4curYDpoq/+BLYbTIFaK9Hq3haqrkONelAbNHkSNrZPE96DGOgkJk3O5O+ILXA+a1Bcgy7/62pvSU52zskjdqUNNnD6n6y5rUPFOORBPpDUP2g6I1RseDzbYK6Zs/2EKMsyrK8GfxqrgnU=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 51a4c3ac-737d-45e2-a2d7-08dc7b3c0b5d
X-MS-Exchange-CrossTenant-AuthSource: LV8PR10MB7920.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 May 2024 15:21:39.9721 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ev4HrkLjzMTNqOL97do+gk5fzRXRSk4IsyD5j70BjkOBmXcXUYj2RFK7jUV4RDp7lBAZzQe+S14gdV5KdTKZSA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW5PR10MB5827
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1039,Hydra:6.0.650,FMLib:17.12.28.16
 definitions=2024-05-23_09,2024-05-23_01,2024-05-17_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 adultscore=0
 mlxlogscore=999 bulkscore=0 spamscore=0 malwarescore=0 phishscore=0
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2405010000 definitions=main-2405230105
X-Proofpoint-ORIG-GUID: oPiegedRW-6GsWuLlXlWGRGsSD2XrT0C
X-Proofpoint-GUID: oPiegedRW-6GsWuLlXlWGRGsSD2XrT0C
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
 brking@linux.ibm.com, meghanaprakash@in.ibm.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVGh1LCBNYXkgMjMsIDIwMjQgYXQgMDY6NDM6MTRQTSArMDUzMCwgQXZuaXNoIENob3VoYW4g
d3JvdGU6Cj4gVGhpcyBwYXRjaCBhZGRzIHN1cHBvcnQgZm9yIFJhZGl4LCBYaXZlIGFuZCBSYWRp
eF9ndHNlIGluIE9wdGlvbnMKPiB2ZWN0b3I1IHdoaWNoIGlzIHJlcXVpcmVkIGZvciBLVk0gTFBB
UnMuIEtWTSBMUEFScyBPTkxZIHN1cHBvcnQKPiBSYWRpeCBhbmQgbm90IHRoZSBIYXNoLiBOb3Qg
ZW5hYmxpbmcgUmFkaXggb24gYW55IFBvd2VyVk0gS1ZNIExQQVJzCj4gd2lsbCByZXN1bHQgaW4g
Ym9vdCBmYWlsdXJlLgo+Cj4gU2lnbmVkLW9mZi1ieTogQXZuaXNoIENob3VoYW4gPGF2bmlzaEBs
aW51eC5pYm0uY29tPgo+IFJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBv
cmFjbGUuY29tPgoKSSBhbSBPSyB3aXRoIHRoaXMgUkIgbm93LiBIb3dldmVyLCB5b3Ugc2hvdWxk
IG5vdCBhZGQgYW55IHRhZ3Mgb24KYmVoYWxmIG9mIGFueWJvZHkgd2l0aG91dCB0aGVpciBleHBs
aWNpdCBwZXJtaXNzaW9uLgoKRGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5v
cmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
