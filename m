Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 86B2CC7EE31
	for <grub-devel@archiver.kernel.org>; Thu, 26 Jun 2025 18:01:27 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uUquI-00009N-NH; Thu, 26 Jun 2025 14:01:06 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uUqu6-00008L-DN
 for grub-devel@gnu.org; Thu, 26 Jun 2025 14:00:55 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uUqu4-0005AD-2s
 for grub-devel@gnu.org; Thu, 26 Jun 2025 14:00:54 -0400
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 55QFtj2Q000960;
 Thu, 26 Jun 2025 18:00:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2025-04-25; bh=d/V0sQjhIENuaP1vLn
 bKhtqkluMobQ+b9srSdmy2h0I=; b=qywr5sD3KBkUR799QCkW8cT273BZ2TbdGc
 j2O+F//j3R6jQMqzHFrqq95noJF0mFEMRkYpez86/PCjy4DIHlNA3ZhrBQNBTEI5
 iP40veG8ldEM/ON34G91IepU5dZ7PT7tY4n4RdZg73QThGbAN7wO6lpmv/HfM/VC
 S0QEi4ZXnUZBGVnhOrv/XwEvCRKEeSo4/f2e9xHbp2+X18aHS2WLmvLYpDPCDen5
 SsDzkLoepgolZ1a+Ehhzx8DTV2jJOyebM7eYSyK6XzUES+Siphhu1GjdW5vTbUoB
 9vI5lz9GxbN4XQKdJh+wlHfaWOtTydBJQpwQWYVpdeA9hU2d6Ucg==
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 47ds7v2hy4-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 26 Jun 2025 18:00:42 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 55QHKTVM019363; Thu, 26 Jun 2025 18:00:41 GMT
Received: from nam12-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam12on2058.outbound.protection.outlook.com [40.107.237.58])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 47ehktupd7-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 26 Jun 2025 18:00:41 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YW4MhyqM16FToAgG3LRC297WBm2dKEL4cxlsijGlldSqgEFMp4gCC0mPnAAhe6NZetN4WyTG8ofUqfnue8cMwNzWprKPQ2SMXujIdfMMb0NYmX9gEYmjQBTdvJqS3EFD0+sugB1iASEvmdYPasK6SUlufPAbitMT4I9ZJ77U2/8F13Abe1zbC00sSAOzl6fLPQRjhwPBouloRl99taMmpthdmDk3qqOe9cb2sn0fN1gm769jT8SO2FpAKJ7aY1qP2LsGeVc3Wp5h/nRTcf3Lek91LEDJ5EZfAGkC7rdxpOtgF9bx0n9ovqbDZLrfr97X7lXH8rugEjugExxqkCW3sg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=d/V0sQjhIENuaP1vLnbKhtqkluMobQ+b9srSdmy2h0I=;
 b=H+y4lsrDrLzwIfL/6oW/688FWxbFP5Iz5kXW9lBSDhnSPqW9V2JPQLSkxksH+y+HQwNPy4NzjcjRzoWibVqHYT+lGf+3uJ5HqypZmlcNOBRMGdCJt4Gqtj2bspufd9QzM+zVsAHQt1R+F/ri4v1CzBt+2hmLkoV0s9MUbda1246f32bTenfG6L48IKTnBR5i1g/O0VNYboUbKD4rlk2wgk0Vt8I5YKQJkaUYOBv8kKwzgX7V5YswrWI99dT1g7jcjjwIkuVNg5MncMKHEliCFzlIclkUaWxkKeQkRwpv8rZrR82aAvrfrN2DBdCEKc8GU0NF3RCLLiyO8vEYkANv3A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=d/V0sQjhIENuaP1vLnbKhtqkluMobQ+b9srSdmy2h0I=;
 b=LA6Vrz7HNHO8BCuZOEVw1QAfXkaL51FWaexmbd0HFmS67B1+AOpeG1ZbALt9LQBmCIIPi/uH7Qc9xUyF7PscEpsa4+ZaILOeGXUNAZlzhFWUratdtGwnkTBV7sOc5aWnZHnRVAL+7MvBCNINpT+b3BeCrR3iq71G/nV6OoXwbLQ=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by DM4PR10MB6015.namprd10.prod.outlook.com (2603:10b6:8:ac::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8857.30; Thu, 26 Jun
 2025 18:00:39 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b%5]) with mapi id 15.20.8857.026; Thu, 26 Jun 2025
 18:00:39 +0000
Date: Thu, 26 Jun 2025 20:00:34 +0200
To: sudhakar <sudhakar@linux.ibm.com>
Subject: Re: [PATCH] loader/i386/pc/linux: Fix resource leak
Message-ID: <aF2KwgruudPSaGQt@tomti.i.net-space.pl>
References: <20250623174601.1082626-1-lidong.chen@oracle.com>
 <05fe6a2060f841fdc1ace2ca6f58ff1d@linux.ibm.com>
Content-Disposition: inline
In-Reply-To: <05fe6a2060f841fdc1ace2ca6f58ff1d@linux.ibm.com>
X-ClientProxiedBy: WA0P291CA0002.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1::29) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|DM4PR10MB6015:EE_
X-MS-Office365-Filtering-Correlation-Id: cf8d0e21-5684-41d6-6240-08ddb4db5ba5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|376014|7053199007;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?TFtgfPz1mUGayf7antMII0BJaJBOHhbF2ZNneWY765GGz7tw3cFZiQSTU3xX?=
 =?us-ascii?Q?fe08gOB9wAGBLkBmhbwqBCPObc8YpVUq72znB9UEzn1agqmIafw62Doin4nu?=
 =?us-ascii?Q?H64UdBpHCHiLruFJDK/O/yna0JLBq8e11dTW6vNU6r6BHsJh/AZ8kIVPoguT?=
 =?us-ascii?Q?XmDTcY6daLRheZhSZXtRzxf8ddFla3E5FEDhnZf1qMDF3Q1U23O6FPx5QHfB?=
 =?us-ascii?Q?jkPJgXxCKC9t5N5XkhawX8rSQ3wovcrrPDdLfb7wONzR9NEyMlfA640QFwHg?=
 =?us-ascii?Q?JnkmBAkZbKGHYLMcT3hKpGyqtc16WHkUQpBXa2jyI2ICxvVTsQBgGAZVoNDP?=
 =?us-ascii?Q?Nc0kFo+7rn7v/0cTKIuzRbB/Mli1za6tJCd682Jp7XoSNWaiMm3hnmiD6H8I?=
 =?us-ascii?Q?J4YLuR6VOTbmuOapeGJXJRQweknz2Q46IHnNplsqUDnnBxJjQdrZmV1BPKg7?=
 =?us-ascii?Q?m0ZAE+YROwN8zxuVUbgbhKyt87O50fsRHerzcD5QkUbFowoHhvJV+ysnBWi/?=
 =?us-ascii?Q?MbVH4qvxjGd+m0VWf6kh72vPWhPn5Nvj/1eiCNhS2B5K2qKRc1rhEYo5vA18?=
 =?us-ascii?Q?978x1fGT6WmgjdZXU4X1FxYZqpUYuBMf7gEAPAO5Q9elc1ym+BrAXMKDfVOE?=
 =?us-ascii?Q?Wl2Bdf7x5rkwq6RgezFrkMOaH5sW5rBudS91pqf/Ikx1x1ej3qMy+bzmknsl?=
 =?us-ascii?Q?+p/FgWpWllAYvSJbxn42PtM3QohU8jX6VfXUqOGkd/eh629h1b70ur6sqe7+?=
 =?us-ascii?Q?4U2AbPqY/XjO4CF4vRWY3kcCSJyRhoaV5YZCIcqJmMftPR+LX8XwtvxToG1B?=
 =?us-ascii?Q?JE2ep6sTJCivAAi+in294U3Bduslb99GHhJitJcQnffjB8BbPueK7EZs9ZzE?=
 =?us-ascii?Q?k8mReBqQXjlxs6S8btt1ihR1w4apIDers0BDB0yuX9LYKO6+is2WkgVj6haI?=
 =?us-ascii?Q?6mqnrPQFcGrCr/VSN4GdMAz8pOBrSlU3w09iv1qVNWBLkiifUdHFlyAH6CJq?=
 =?us-ascii?Q?vkOZdX7mBy6nHr6m7qPQnbW3TGNYzJTdY2bxvabn/bDZtJaLr+5uVT1+I/kV?=
 =?us-ascii?Q?rkh2OehJCtJj1Xpp0r3g3LpvB/ngqmKQOF4cwB2qQc0X/zoScoXLJ3XVopZZ?=
 =?us-ascii?Q?JbbdRmlaabNGJX5YQ7hUdcNatslYBWHUZdOK+K5CpIAjx2p00XqZwvZ4Muyp?=
 =?us-ascii?Q?K0ViuXvcdX5hs7yh/6jJyfuU9YNmY179XPHp7MUWaLGDWqXYOHO7mUq9urf4?=
 =?us-ascii?Q?TIi6OO+f9lKJeVgrwbRJzajeW9XqPlCuTf8d+VF8IGkFEsgcawONbV7WiL9C?=
 =?us-ascii?Q?4ivJSLqpnAsBFUdF4CnxCl5BhxvnsufFTf57nmzUQ6xcVundHgifwVMMsviX?=
 =?us-ascii?Q?qVKfD6X4TmEzIq2K+SnUmxIoWPLHl9B9MWRUdTYgdwwDWRKAcw=3D=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(7053199007); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Cciw5h/0cKXuNEMhgtTasOnMptehkfX1iGIf/xFTOhGOTTALL4GDxUeiRRvp?=
 =?us-ascii?Q?CciH0eZ6vJRiISBsF04KpeSEkxEDb7ot8Ool/8AXxcT3Zs5hTgb4C8bUXtdQ?=
 =?us-ascii?Q?EovrHKvZ1LafSBpavFhw+HTenAGlPbdQGSMMy4/Mx6LuTlisRePteJzpQOau?=
 =?us-ascii?Q?Y9AV/4WofOpoU/73Zu6xLMpCzZuc8nwPyAMYi7s9H33XnyzFUHfaqCRjgrHQ?=
 =?us-ascii?Q?sYr1t3hd8uwYPEnkXuqt2kCLpDcQY204bUZA88n2nxAqQlGyHvkKAUZ7e6OI?=
 =?us-ascii?Q?MKYAVXziJVyebqaVi7xbvHQzcjphxFp98L0vWRpYUupeJNDTtovExIJur3YM?=
 =?us-ascii?Q?+FWQCYMiQ9KKwn+Umq5uJ3/iweFDVv4muEEV4mEQjiZuE9TZ9RaMQYv/h8wZ?=
 =?us-ascii?Q?uwaBBc+elurw8APmvQ+4pQFH0GcqvfxFG8KupzaxO179Hvj8Z4RU3+54j12d?=
 =?us-ascii?Q?+jGg8bVGvdqrFYeI6ZT7wj5c+a3nT7wl+kUj1in9EnfEENPwv1DaC5/ZSxVq?=
 =?us-ascii?Q?xGSei8qnmgEDcTVlb/zUPj8c9aHgzUhW2mIONtCdbKjkj5w9XFPrcrjmm1xU?=
 =?us-ascii?Q?+v3uSGasUo4XhhBMcZbK4/AK2L4dr72RyEbqUyNL8t0lQ2cxcFUHYxrWZZXA?=
 =?us-ascii?Q?9lZAysrqXd9JfRSJBdNnEGXQglRRHJ9Bf9kPscLwph7p5Uv2j7XzrLTKWngw?=
 =?us-ascii?Q?cZ4BG5Uaqzi1Pq0HFm2ReM08/bF3hKUv+ORTSr5GZYDHz6sDVcLc3xRyuq2K?=
 =?us-ascii?Q?uo6k2Ub08++vwsMPn5Pyq73haz7T2z3YkfnMDbAq4gSqxQxtvapI9s2+DTx7?=
 =?us-ascii?Q?P0+uYdv9IrK0hBsXc83YNm6p80ZHlfQvAy1v3YbBakk7HtYS69Jb+YRbwk0P?=
 =?us-ascii?Q?fbtel/gVPId0qqGVw2MFVmaz3hokLGrRXxxKZw0pQkOwmpS8eXnD/dHpFOwq?=
 =?us-ascii?Q?lmxoAhXyjyu0/gwyjM+03JQVtjBL9i2H0cljS1wFPy4lDR13mUdmA5wgQ2tV?=
 =?us-ascii?Q?1zKGh5dO5NPsjL9HJnqKmBQHyowjgqVWsIRmT3SIylP4eBt7a2uLPlhGWZ/x?=
 =?us-ascii?Q?YtHIOVUna4BvYep1SPWhCESmkt32yDpEUIUjWXS+8Dc6O+duK3BHHbIuDRzZ?=
 =?us-ascii?Q?PpmkhGEVbIjfMlL4LsddgT6A0EKFUPWox38zza8AG7wkevVMvZXQKE+kkqwZ?=
 =?us-ascii?Q?VjTRwahJ1J+nAQi7UcR7eNT7iJYPveoIYwvOeEKWx9wgnHkRsL64g4wLC/Zg?=
 =?us-ascii?Q?Tb2mA4u/tN03YcOTGYDVtWCnY9IPrvRkO/xW4cZj3Ea/gTOUPKfIFAIvP+pq?=
 =?us-ascii?Q?Ed9FsfFZ6A6Z/i4gNuHivsAJh6F4D578FQX/+fFkqVRuRKhXp0kPeNBHC7/8?=
 =?us-ascii?Q?mUIvIeJJhfFotmjGODJwOb4VcE9+mmKODwzaJ4xGZO6rCPqgr5Ab5SmgKCwf?=
 =?us-ascii?Q?xBpuZ0U4vKW43zI+sf5ov1gMNm0U5KWZWDBtJAqEgwl3+Z9+/ZEX7eALdA+x?=
 =?us-ascii?Q?ba0Ff5FrfjSdbLHeM9lGNtUM6yCeDdnN1O+RKGu37ZXHgX2TUh90uZH6tGDP?=
 =?us-ascii?Q?1ZqK7zKnjlL5SsCOBca3lH4DvVP1qLq/X/uht4OL?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: a6jbJTx0jpcaW45AUXQTP7cQD09lFY+AECV6mx20sr/+1mWmDp3eYEIL/KPxq4yo62qoyqYb7nC3N1mihUwTdOdG8qawqgu6cEkEj7HZ0/TYy/ZunyHKZExUuFdAgtho36GV8ubhPPIgeAQMpbz3wdIhAThi5Rivf7oK30Q7SoSJdFb2tOiW+os7SR0E/X2mo8pbYwGzCr1wyzrda13pTddSBMrMWGC3eEGWKEH3M7rGKM7+9bYoRv+S9KOaAQCm83NJcAl5r3CATceqSS7d1FsYOBpk2ERF9jA2A8fJntADmU+H7Qy7uJufWA/I+f7kKaXqycK9kFObmT4m7g5pseAkulPKGFCb5orszClGC0CXPXXjv7AHkpWcueBnji1aoi6DRFIURIv8d6BVIYC4DjXZd5Xqp0rDWXHspdU6ZMdA4zF/qdgMqqaaIT2XJpZzOg0OF0atcFZYKhssTHLtdWOpi18zc7k3v02gIsyC49L4nVmr/RGFwIfjQ3QZ+rIlX88GMShsIj4ivpsWx4UdWPpi6iF+46RQKkEKgWqjbju2Oz+V5CyOs765GDJ8aIoJ0hsZ0c1jj2tuTTFhG9CPY6GtOc9cfcVWDWgKVARiCuQ=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cf8d0e21-5684-41d6-6240-08ddb4db5ba5
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 26 Jun 2025 18:00:38.9203 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GkC/eX8FeMU7cttPs1NRIIQPR5uUL+cQsXKPsLTu4BLISIWAFTf0CxgHDcRlRABza64dXXQxlGe6L1JJJ2dj5g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR10MB6015
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.7,FMLib:17.12.80.40
 definitions=2025-06-26_06,2025-06-26_05,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 bulkscore=0
 suspectscore=0 adultscore=0 malwarescore=0 mlxscore=0 phishscore=0
 spamscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2505160000 definitions=main-2506260153
X-Proofpoint-GUID: H0ac9q8z5h6URxVSjv-jfI_EyV1Ug9hW
X-Authority-Analysis: v=2.4 cv=CeII5Krl c=1 sm=1 tr=0 ts=685d8aca b=1 cx=c_pps
 a=qoll8+KPOyaMroiJ2sR5sw==:117 a=qoll8+KPOyaMroiJ2sR5sw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=wKuvFiaSGQ0qltdbU6+NXLB8nM8=:19
 a=Ol13hO9ccFRV9qXi2t6ftBPywas=:19 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=6IFa9wvqVegA:10 a=GoEa3M9JfhUA:10 a=yPCof4ZbAAAA:8 a=VnNF1IyMAAAA:8
 a=0JqCz5PZUoZcM8LaQ4IA:9 a=CjuIK1q_8ugA:10 cc=ntf awl=host:13216
X-Proofpoint-ORIG-GUID: H0ac9q8z5h6URxVSjv-jfI_EyV1Ug9hW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNjI2MDE1MiBTYWx0ZWRfXyOwpjYKRVMOV
 lnNqN0/VtXoB1NPJKSUbA453amslCZItZOqBS6eXWh/WYpXzP65vnRFW7gW1lgq7MnA24b9hRxc
 Wbwkk58+AWpeXQbteke8ryxtT0KFtdgSCbTeY92D6oyb48Mg2HFxcEkzHSBgEM7ifO2yp/UufRu
 7ra0jHScbVHFTSEWzcMapph46AoT/zUfVOCyo/2hUS6vmwpfxA8rztjbf0Lt+fb9Sw8VLvRJ+LC
 7steNlCIcaY1xCoOkbBxKHLhfhaoE94sX+KiE5/M5lYpXQrGzD7QYKarivExfuOXbjB24arJhSS
 AHT4te07IPKc1VT+gOwKauP+WDiKd1V07gvnid/AE16btkC9ZB3Q+E9m/J04lIRmamYsiz5wZbB
 isQ1V35+aQyFUq4tGLOQp+fIWKr7nK2DU3a6sxrfciAI2gyvs50dmHs4kQyUMYvPsLwNClPt
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 The development of GNU GRUB <grub-devel@gnu.org>,
 Lidong Chen <lidong.chen@oracle.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVHVlLCBKdW4gMjQsIDIwMjUgYXQgMTI6Mjc6MTdBTSArMDUzMCwgc3VkaGFrYXIgd3JvdGU6
Cj4gT24gMjAyNS0wNi0yMyAyMzoxNiwgTGlkb25nIENoZW4gdmlhIEdydWItZGV2ZWwgd3JvdGU6
Cj4gPiBJbiBncnViX2NtZF9pbml0cmQoKSwgbWVtb3J5IGlzIGFsbG9jYXRlZCBmb3IgdmFyaWFi
bGUgaW5pdHJkX2N0eAo+ID4gYmVmb3JlIGNhbGxpbmcgZ3J1Yl9yZWxvY2F0b3JfYWxsb2NfY2h1
bmtfYWxpZ25fc2FmZSgpLiBXaGVuIHRoZQo+ID4gZnVuY3Rpb24gY2FsbCBmYWlscywgaW5pdHJk
X2N0eCBzaG91bGQgYmUgZnJlZWQgYmVmb3JlIGV4aXRpbmcKPiA+IGdydWJfY21kX2luaXRyZCgp
Lgo+ID4KPiA+IEZpeGVzOiBDSUQgNDczODUyCj4gPgo+ID4gU2lnbmVkLW9mZi1ieTogTGlkb25n
IENoZW4gPGxpZG9uZy5jaGVuQG9yYWNsZS5jb20+Cj4KPiBpdCBsb29rcyBnb29kLi4KPgo+IFJl
dmlld2VkLWJ5OiBTdWRoYWthciBLdXBwdXNhbXkgPHN1ZGhha2FyQGxpbnV4LmlibS5jb20+CgpS
ZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KCkRhbmll
bAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1k
ZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
