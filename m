Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A384FE7717F
	for <grub-devel@archiver.kernel.org>; Tue, 17 Dec 2024 14:30:40 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tNYZj-0001E0-Dr; Tue, 17 Dec 2024 09:29:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tNYZZ-00012C-S1
 for grub-devel@gnu.org; Tue, 17 Dec 2024 09:29:19 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tNYZW-0004xv-GJ
 for grub-devel@gnu.org; Tue, 17 Dec 2024 09:29:17 -0500
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 4BHCtl9Q004581;
 Tue, 17 Dec 2024 14:29:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=H7C/GyMAZ2/fhrk9qX
 J1s+rLZpszFtbw9HaolSQS5v4=; b=RJpOaya4pzFtjtf/c+8dFbwez0ms431Jcb
 892/6w74E2h0Bgel+QiG7GySi/TEvMQ8Oba/49AAMgQOgtkrIG6WZtvrP2Q4Vzc6
 S4Zq8c3Wm0D7o5/K/vTcY1nKTv/mV9OO04gp0xaTtYm48I6uTi6fuTCFk0D+1NIH
 QLruOS+f4BUgXM3dl8X6piq4W+jLle5UQ8LmUVB/bAtEH6FJ3TelLa58ixAMSOmA
 uTRFZA3ccv3IMV0O5L5bMWC1MagBbPUCQGEM8R+nGo+yUk2cyHWh1IqK9lRJ34PE
 lnuzo5wxAu6E/bN34TtUqApKoLHD4XqWWhcV2I7gwGxquxZ9Iolw==
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 43h2jt6996-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 17 Dec 2024 14:29:11 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 4BHDEXlQ006392; Tue, 17 Dec 2024 14:29:11 GMT
Received: from nam10-bn7-obe.outbound.protection.outlook.com
 (mail-bn7nam10lp2042.outbound.protection.outlook.com [104.47.70.42])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 43h0f9en4t-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 17 Dec 2024 14:29:10 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CIVW1msjNDJF1ShBQ7aFCoUw997tJX9Qf+hrQ0nq/+jVQdJVExelnMDB4nLfVT47nokIsYW+JqeaED++wuDZzYFyLsQAkjVbPIAS0flIiiQdvhdHpH5ExQR4Bn2tKaz+99DNi/thdcEO/Re70rp/SYKyIPwSxomZob3twzrbxaWxg/nv7rkqtRqlmo2mFuQPxLnaZVCcDs5diU4RIC3cHXO7mjqAe+ZZ6cEHAholBH71A/KGGj8WF8VBupeMzIdEd6hw3UTP9NwXJBtq0sLnmPl27c+mB6jaJrj1JBm4REf/TQi3ziTS7kZTQAc99G8EuHfCWGl8lZrEjtc82zjCQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=H7C/GyMAZ2/fhrk9qXJ1s+rLZpszFtbw9HaolSQS5v4=;
 b=AZotPHsyW2H6x1i52sdxgCxlQofjw+DzbFMSU+avZ8JJiAfp3s77bhdLFjkjkFaDDWTYTK+kSZ8W+DQqQyafR9IM79xDQ4KC34LUu/ds+rWkif17gMwvV8wYuOzBv1/ZelYIl0fDVwQd+H8DTcNHiBbFHj6jMoYF8wAz/ZNRXgwN+jSTOC1yJ7POErKkYlSOTVR2y4wR+oqX8fWAgNP11QBtJbGHytG1YsVx8/dyTZX/HKl+fZVnOzZSpd/5Wp7q1+8o3fOOtHHR6Fb3uWhEfya4d/Af6cufjFgeU+YckQJV1nWcg7mpD06rAUpqgFUuPE6vfMgUVdlMcGleUd7d5w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=H7C/GyMAZ2/fhrk9qXJ1s+rLZpszFtbw9HaolSQS5v4=;
 b=Yc54MwRoRTSogAuSw9oxP7cX7bvirowI5OHKF6TYHhRe1X8Q2EHu1a0NorxOYt3rju71QEMrFZKpO3bBV+dAJKIFlREi500+TbURCfukIUF0lwDzV6mFtpfjtUTIk/pvIhXFScKzv/ndt1TAJT7Qvl6gPIvy2zPMwBEG2efAvZI=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by SJ1PR10MB6003.namprd10.prod.outlook.com (2603:10b6:a03:45e::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8251.21; Tue, 17 Dec
 2024 14:29:08 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%6]) with mapi id 15.20.8251.015; Tue, 17 Dec 2024
 14:29:08 +0000
Date: Tue, 17 Dec 2024 15:29:02 +0100
To: Gary Lin <glin@suse.com>
Subject: Re: [PATCH v2] tpm2_key_protector: dump PCRs on policy fail
Message-ID: <Z2GKrgBa5C/uv40Z@tomti.i.net-space.pl>
References: <20241212061124.20052-1-glin@suse.com>
 <Z2BVMpBZdSs+AdFp@tomti.i.net-space.pl>
 <h5av6lshqxdejdjnzid6opjv62vykckobho53cpv4f4zelieu6@lbjzi7dgtjyg>
 <pvf6ggxv3pfe5joout2ljhwsmqxne63qahemwxjgigg2q6wede@wktw77ffx3ze>
Content-Disposition: inline
In-Reply-To: <pvf6ggxv3pfe5joout2ljhwsmqxne63qahemwxjgigg2q6wede@wktw77ffx3ze>
X-ClientProxiedBy: WA2P291CA0040.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1f::24) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|SJ1PR10MB6003:EE_
X-MS-Office365-Filtering-Correlation-Id: 8e0f435e-38c4-41c5-2cde-08dd1ea72ac9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|366016;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?C7Y99kseskt6uOwnsNdW6cOa2SyeR0yt6zLxd5e4spsg3RZqBwH5Prq75pMz?=
 =?us-ascii?Q?VEUA5HlzFIV+XPHydia9TNirdREmPkxnYNI4+ZH9FNi6iWQdz+buBDt4QsMn?=
 =?us-ascii?Q?OBb/M4rDT43EPLwqTy0bUJr9wzNLp3D7ZeA8YNLFc7mQb+z5QLaCtPa9VuXP?=
 =?us-ascii?Q?nYXl+1yRha8pT6YkIS2cvLB2A6bf+HILUcmUfFL7++LsE8pp74fSrlLTuU8h?=
 =?us-ascii?Q?hiTLUa/ijktABOHiN5xuWBNC/Pggirx2osjK8yT8wUr/bo/tMqNYNYFsuLcH?=
 =?us-ascii?Q?y+AfBJ7aAHbL2zOYlzL36k2A/iuw/a47jqjeqv/prK6KObdZ4HXnTYIlpcJd?=
 =?us-ascii?Q?reBkIEPsLFVKleqCtqZsqh79mxb3XHkK4eXa8bCT6+EwuPATBwT90zS0mxxX?=
 =?us-ascii?Q?/HM0SXWEtSAXPULOc8b0x+3cSCdt4SVMtKLVJUc6AfsUsx2nIaRtrFXsUbof?=
 =?us-ascii?Q?MiKXx5O3zd/at7xvgaUow9Jyj9agBAwh3YV7GYB2j3wxJsyFfzhJGZbKrZpz?=
 =?us-ascii?Q?jZFzdVFSCWmV8HgoHJ7KHyy139wG+zD8Tuyx5nvhxIAA51gzoc4crSGPea4p?=
 =?us-ascii?Q?FTv4iawfnOTBrHuXS/g8U9u7wDmCm1z3x+Z1UTpH5rbvHDybGFXKtJd5SuTv?=
 =?us-ascii?Q?3Qme+4/eND6wXMjjmk/IcXMyEMdn/x0paQN8Rm1VI/19o2wuDVFkXdlEFCPC?=
 =?us-ascii?Q?czpTkZzYyWRJaRe4UYQXMyIPsZYd58VrPY2I+Vka7GykeHpRpaBek7c1E8I3?=
 =?us-ascii?Q?gS5tj4Tyd20f9uoRZAaEP/0byrghhq9P6t/ut6ncwBw5yuCqglD4CjefK7ML?=
 =?us-ascii?Q?5i1iRUuDKTuv5IxfE8vKhLXmfRurh/wjD7WmrrYLKS1VaEScUP77SetPz5Ki?=
 =?us-ascii?Q?dn9iskxrISAcnJxFXGshA3qN7zHcWDZkM3RZVtoYTy39pxQxtxhsVqkPMIm/?=
 =?us-ascii?Q?pmyWJXPE0Awu0hca7alwmUQXdEo9Zf4cSr1p2XKMeSybwW5bf58lyKNxX68R?=
 =?us-ascii?Q?rJ7EwqzdrRiJkmatHtKxphtH6IVnuJ4kpvtUYyBKhq7Wg5Q9FeqmNy2GkKlO?=
 =?us-ascii?Q?FOaGOYPHHykpgD0BOoPc/BgaYs2cI24fmm2dmTsTtQHZiTn7d1PNjZ/5JL1k?=
 =?us-ascii?Q?DYZMifLJjUsgqR3rsbe6egl3MJdDx1E3BFfkwqis29fTj7zMotEDl+OMKHvi?=
 =?us-ascii?Q?8KRfIHpI99y0HNOE2FXN2kOtYPSZm/kTj0oFc6HPa0lTrDvH0V0b3Q72N8Jz?=
 =?us-ascii?Q?a8xP3vWet9aDU5mtmln2izLkBD+oH10TdWCGEmV16nX8i1lJJUx6sQFOkvh9?=
 =?us-ascii?Q?6O89GcG2fCqawyRVxasFGEGxIcjf1Z2u8U8pVbCHsRtxUZZ4MAlGfT/SiLpK?=
 =?us-ascii?Q?ImYSmBzeu3GDf61KfUVfe/GWhqPb?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?94Ia64MTWJuFHDXwf2hu3pMVeGtrHibMJWZd+wYicSctfvaxvAe4+gGhO2gS?=
 =?us-ascii?Q?VcUAfXZbbfEnK2ujCmVpPxmyDQcg3UFi1wbrf1CSDfq2obgVjojm4m7ySHJo?=
 =?us-ascii?Q?HyiTnzHV8xZEPjw75dzTZgTsXh7k08ht7rsjI/YuypGAWzn4CmU9Wu6bLiWf?=
 =?us-ascii?Q?7yMkQX9w3n5AMW3Ufhm6q0cJaAnYq5j1LBlVVWr4hmANl8lfq7zAeLGACRWY?=
 =?us-ascii?Q?n/IioUtbwtJv5qAb07StPu2expDWGiznmD8c4WeHz6o/ZacpLT2Xb7mwYkhb?=
 =?us-ascii?Q?E4/6HbhxAxEorVRbNsLtOi4Br5g4YdjxV9e7K9EplfBEOlBjMVYvLKvWT8fW?=
 =?us-ascii?Q?ivulKfbP7rQiONPydy2dDwkC6Yz8V+BxHKpm1GRHpkE8OB7eIN/k5dpqqGEN?=
 =?us-ascii?Q?CBA0FWVKiL/aGbLQao2vgs1I1MbMcJDAO6P0D97sFgFOp+oh1XJTM0ZDLbif?=
 =?us-ascii?Q?+EGTjYszIbALnWjVKNxRioho3YuVVxBYltVS7HKAJsfD4Y6Mqahxzy28UIZt?=
 =?us-ascii?Q?u7kZgF6HnJofy7s+lH5IXp91csUkII1MB9rCXAJi+Yk91MQSujYZJ2YRdFIs?=
 =?us-ascii?Q?/xaRtvIBRr0jN/y2dcHrppQVSuMAxheabki4kEYIeY754bfJLEuEch6/NX0V?=
 =?us-ascii?Q?gqmUo1d8J9dDierclu7H7Ja8b7GQziTuOGaPR1IyBT4lgA+Kocs2YO+KsEA2?=
 =?us-ascii?Q?c6PG+4uR7w5408xhW7fqNAnF3NzO7sd9ahryai3i/ytLcMCMxloSkaDpiPHP?=
 =?us-ascii?Q?4I8/p8mliXVA3/KHj+8W7ALbwlAm9gZhprjaDLZAqLG9OwPTHAz4vNd7/7yf?=
 =?us-ascii?Q?bje+26JidFqnO9dFjxS5SpBuBiCgZ9o416w6PsmN8YvINlEz5ystDKyEQMof?=
 =?us-ascii?Q?mcF3Pu4YI5pr+llhBLTEtcIMOTw/MZJbPht4o4tAnmibawDZ+vPv/DN4P79M?=
 =?us-ascii?Q?8kECqouL3VTzTMbsoY/Z50hwRUKUVrMJX3NifkownmWX9hjJAZyPU7HroazM?=
 =?us-ascii?Q?xfHWPbJ7/FtuISeEPM6fTp0UutySKwt116iy7aPLBwmoIO/TmVwc2SggI5A/?=
 =?us-ascii?Q?IhM/LZUHWLCbGKe25SHTw4I+B90yojjd3lwdy/88g6kaIoFkIsj/JXxSxVEI?=
 =?us-ascii?Q?1MSsXvpoIQqoTudCmOYeb333Gf3nIZrICbXUX6BMLJ7+kmq36ZfcVorN7TnY?=
 =?us-ascii?Q?pCaXlrR7SfvMeTSBAh7hbvZT4D6IylvVhIP8sKDolB6EBU+mZ6fJUYNf+Rjn?=
 =?us-ascii?Q?zDVJc02LiHVYVC+SBh6HEJEiBO7+l/drKVTy4OF0FKSU8VhQ8kv3Dusn/rMv?=
 =?us-ascii?Q?Wzz4ejlPQ5/2sLIUQ7/N3dGlCkr+kzKgobw5u9rRTKT6e6YQL+6Bf2Bejanf?=
 =?us-ascii?Q?/goER3WD5A0WP8fmyPSngHNj6gNUp2RBQdVHkkneh4jOXqEH2gAJTWs1uXMs?=
 =?us-ascii?Q?hW6lKZsF7N53VWZCc+Ol6A8PBNfwCbv+8FtI/YJhFxjkPSkLyUeYlhAKtdFx?=
 =?us-ascii?Q?eH902jXgRqIhTwtXHOy/f9TW1zP5PnkhBBmmb5ZGEoW/bfGSOUqcwL7hgLX1?=
 =?us-ascii?Q?/9PBnZLhX1Xnn1cF1Y5JgLcnAl9LrN9y1iaeGqiq?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: FqMztM0AsPtGfW+o6wevV8VhaipuYdbpwlMaPodSc2xo2+2W25vxOxh11YqHB7pURELJ1j8QfQwXXefBu6VwnL99mzvP8swM6mmtf4qMrK5xQiwBYtmekM1kj7Ec88kEIkVYkonFapjQqlsmWDgm5Vt7GaBRP5/s6QDanFJFUG464TWrGHMhGJ60cLif9ycvihpazLJaU7qyGOEtJoeftz7uty4NSEqfpxj+DjofXnATFuQfei2keA+oUJ5c+LX5NuI4hiwO1Q+RqSjqyDqnku4pB4bY+15DjDX5yoBFv+FITqVAu/r0MTOlwwaV0FLscxfyNLDzXFiZS0YkWb+8KCefUf/MjsX8CpuN9Tazai53VM81A2Gc0BT5LYl0YN/BsD5Av7CjbSTHFWEKlRQEGreAGboxSoh6Bm+oR6Ol8ppk+1OeOWt9WJOOUtQTvCzHRo19iexHWsDDhzselxezQ6uvbnmL/lVcT8NdA6wmOzcVDxnS4prrjHY5frGFjpVm9JkbuJIKHw0NdowC70MA1VY8uUbpFug0teizY1HGTd1JewGLwR2gaBJ1km4tdOQOVRKJcrgIW80dOQkN3O+AiXGMHVBsNAPbZJSd0Fgu3fo=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8e0f435e-38c4-41c5-2cde-08dd1ea72ac9
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2024 14:29:08.3958 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Y54BngsP+gWZIh9J7nVOsTai4y7uux1vRU7dBJHyQ6xN2PtsNmCYyawoAI3VwUArcZVq37GgWGxPyFabYwZOWw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ1PR10MB6003
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2024-12-17_08,2024-12-17_02,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 phishscore=0
 malwarescore=0 bulkscore=0 spamscore=0 mlxlogscore=898 suspectscore=0
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2411120000 definitions=main-2412170114
X-Proofpoint-GUID: uidsMoM1GfdsqZkYvB8YsDD5ENQXJZAl
X-Proofpoint-ORIG-GUID: uidsMoM1GfdsqZkYvB8YsDD5ENQXJZAl
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -38
X-Spam_score: -3.9
X-Spam_bar: ---
X-Spam_report: (-3.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-1.116,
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 The development of GNU GRUB <grub-devel@gnu.org>, patrick.colp@oracle.com,
 Stefan Berger <stefanb@linux.ibm.com>, mchang@suse.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVHVlLCBEZWMgMTcsIDIwMjQgYXQgMTE6NDU6MzJBTSArMDgwMCwgR2FyeSBMaW4gd3JvdGU6
Cj4gT24gVHVlLCBEZWMgMTcsIDIwMjQgYXQgMDk6MzU6MzRBTSArMDgwMCwgR2FyeSBMaW4gd3Jv
dGU6Cj4gPiBPbiBNb24sIERlYyAxNiwgMjAyNCBhdCAwNToyODozNFBNICswMTAwLCBEYW5pZWwg
S2lwZXIgd3JvdGU6Cj4gPiA+IE9uIFRodSwgRGVjIDEyLCAyMDI0IGF0IDAyOjExOjI0UE0gKzA4
MDAsIEdhcnkgTGluIHdyb3RlOgo+ID4gPiA+IFBDUiBtaXNtYXRjaGluZyBpcyBvbmUgY29tbW9u
IGNhdXNlIG9mIFRQTSBrZXkgdW5zZWFsaW5nIGZhaWwuIFNpbmNlIHRoZQo+ID4gPiA+IHN5c3Rl
bSBtYXkgYmUgY29tcHJvbWlzZWQsIGl0IGlzIG5vdCBzYWZlIHRvIGJvb3QgaW50byBPUyB0byBn
ZXQgdGhlIFBDUgo+ID4gPiA+IHZhbHVlcyBhbmQgVFBNIGV2ZW50bG9nIGZvciB0aGUgZnVydGhl
ciBpbnZlc3RpZ2F0aW9uLgo+ID4gPiA+Cj4gPiA+ID4gVG8gcHJvdmlkZSBzb21lIGhpbnRzLCBH
UlVCIG5vdyBkdW1wcyBQQ1JzIG9uIHBvbGljeSBmYWlsLCBzbyB0aGUgdXNlcgo+ID4gPiA+IGNh
biBjaGVjayB0aGUgY3VycmVudCBQQ1IgdmFsdWVzLiBQQ1IgMH4xNSBhcmUgY2hvc2VuIHRvIGNv
dmVyIHRoZQo+ID4gPiA+IGZpcm13YXJlLCBib290bG9hZGVyLCBhbmQgT1MuCj4gPiA+ID4KPiA+
ID4gPiBUaGUgc2FtcGxlIG91dHB1dDoKPiA+ID4gPgo+ID4gPiA+IFBDUiBNaXNtYXRjaGluZyEg
Q2hlY2sgZmlybXdhcmUgYW5kIGJvb3Rsb2FkZXIgYmVmb3JlIHR5cGluZyBwYXNzcGhyYXNlIQo+
ID4gPiA+IFRQTSBQQ1IgW3NoYTI1Nl06Cj4gPiA+ID4gICAwMDogMTE1Yzg5YmZhMGU1OWUwNTBj
ZGE1ZDI2NjQwMzFkMjI1MzA1ZjM1ODJjZjBjMmFmY2I3YzFmMWFjMmE3Y2Y4ZAo+ID4gPiA+ICAg
MDE6IDA3OWIzZWFkY2EyNWUxMDI0OGRhZWE0YjFkNTA4ZTVjZmI3MDNkYjI4Mzg2YmU4MDlhMGIz
NzVjMGEwYTgwYTUKPiA+ID4gPiAgIDAyOiAyY2Q4ZWMzZGU2YTA3ZTFmZDM5Njc2MTAwZGI1N2Jh
NjIzNzJlODIwYzE5ODEyZmVlNTU4OTlmNjU3NDZlMTkyCj4gPiA+ID4gICAwMzogOTQyM2I1ODVk
NGVhYzA1Yzk3YTBjMDZiY2E4ODk4YWQwY2E1MTlhNmI4MTBkY2I5MTEyOWJjZGMxMGY0YjExMgo+
ID4gPiA+ICAgMDQ6IGZhMzZiZjVjOTExMGQzODkxZjA0MGUyMTQ2ZDE1NzQ4NGNkNDExMjNmYThm
YWY0YmM2YjkxZGIzZDEyYjcwY2EKPiA+ID4gPiAgIDA1OiAxM2U5ZWE5ZTM4ZTUyNThlNmVlMmI2
YWU5NGEzY2VjZTAxMzc0OTBlZjk1YzY1Y2FhYWMxMGNkZjVlMWJjNDBkCj4gPiA+ID4gICAwNjog
M2FjMTBkNzQ5MDU0YTgxODgwNjc4OGY0ZTRlYWEyZmI0ZGQ3ZDEzY2UwZTk5ZGMxNzUxNDViNjNj
MzRiYjcxYwo+ID4gPiA+ICAgMDc6IGE2NjU3YTYwZjc3OTI4Y2FkNjE0YTdhZDE1M2FiOWFlMGJl
ZDQ4ZTMzYjcwMzQ4YWUxMWEyNjc2MjAwMmIzYmMKPiA+ID4gPiAgIDA4OiA0MmUwNGY1YmFjMTk2
NTUzNWNiNmJkYjMwYzYyYmIxOTliMWJhMjFkMWVjNmIyMmQwZGExNTlkZmM5MjViOGJiCj4gPiA+
ID4gICAwOTogNWM4M2U4YmU3OWQ0YTQzMmU2ZDQwOTYxMGRlMzg5ZWU2ZjFhYzBjMTkzZjM4ZDg0
YTlmZjk0ZjM2MGJkNDU4Ygo+ID4gPiA+ICAgMTA6IDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAw
MDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAKPiA+ID4gPiAgIDExOiAwMDAw
MDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAw
MDAwCj4gPiA+ID4gICAxMjogMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAw
MDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMAo+ID4gPiA+ICAgMTM6IDAwMDAwMDAwMDAwMDAwMDAw
MDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAKPiA+ID4gPiAg
IDE0OiA4OTRkZDhlNGNhMWJiNjJlMDU1ZjY3NGY5MzkwYTM5YzQ2NDNlYmRkMTAxNDcwMmZlZWYw
MDBjNDdlMzZhMDAzCj4gPiA+ID4gICAxNTogMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAw
MDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMAo+ID4gPiA+IGVycm9yOiBmYWlsZWQg
dG8gdW5zZWFsIHNlYWxlZCBrZXkgKFRQTTJfVW5zZWFsOiAweDk5ZCkuCj4gPiA+ID4gZXJyb3I6
IG5vIGtleSBwcm90ZWN0b3IgcHJvdmlkZWQgYSB1c2FibGUga2V5IGZvciBsdWtzIChhZjE2ZTQ4
Zi03NDZiLTRhMTItYWFlMS1jMTRkY2VlNDI5ZTApLgo+ID4gPgo+ID4gPiBJZiB5b3UgZG8gdGhp
cyB3aHkgZG8gbm90IGFkZCBhbHNvIGEgR1JVQiBjb21tYW5kIHRvIGR1bXAgYWxsIFBDUnMsCj4g
PiA+IGluY2x1ZGluZyBEUlRNIG9uZXMuCj4gPiA+Cj4gPiBTdXJlLCBhIG5ldyBjb21tYW5kIHdv
dWxkIGJlIGhlbHBmdWwgdG8gaW5zcGVjdCBQQ1JzIHdpdGggR1JVQiBzaGVsbC4KPiA+IEknbGwg
YWRkIHRoZSBjb21tYW5kIGluIHYzLgo+ID4KPiBUaGVyZSBpcyBvbmUgcHJvYmxlbSB3aXRoIHRo
ZSBjb21tYW5kLiBTaW5jZSBHUlVCIGFsd2F5cyBtZWFzdXJlcyB0aGUKPiBjb21tYW5kcyBpbnRv
IFBDUiA4LCBzbyB0aGUgUENSIGR1bXAgY29tbWFuZCBtYXkgYWxzbyBhZmZlY3QgUENSIDggYW5k
Cj4gdGhlIHVzZXIgbWF5IG5ldmVyIGdldCBhIHN0YWJsZSBQQ1IgOC4KCkl0IGlzIGEgcHJvYmxl
bSB3aXRoIGV2ZXJ5IEdSVUIgY29tbWFuZCwgZXZlbiBscy4gU28sIEkgd291bGQgbm90IGNhcmUK
bXVjaCBoZXJlLiBUaG91Z2ggSSB0aGluayB3ZSBzaG91bGQgYWRkIGEgYmx1cmIgdG8gdGhlIEdS
VUIgZG9jdW1lbnRhdGlvbgpzYXlpbmcgYWJvdXQgc2lkZSBlZmZlY3Qgb2YgcnVubmluZyBjb21t
YW5kcyBmcm9tIHRoZSBHUlVCIHNoZWxsLgoKQW5kIEkgd291bGQgYWRkIGEgR1JVQiBjb21tYW5k
LCBpbmNsdWRpbmcgaXRzIGRvY3VtZW50YXRpb24sIGluIHRoZQpzZXBhcmF0ZSBwYXRjaC4gU28s
IHdlIHdpbGwgaGF2ZSB0d28gcGF0Y2hlcyB0aGVuLi4uIE9yIHRocmVlIGlmIHdlCmNvdW50IGEg
Ymx1cmIgbWVudGlvbmVkIGFib3ZlIGFzIGEgc2VwYXJhdGUgcGF0Y2guCgpEYW5pZWwKCl9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFp
bGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1h
bi9saXN0aW5mby9ncnViLWRldmVsCg==
