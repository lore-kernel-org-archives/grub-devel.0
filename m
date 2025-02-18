Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 20EE8C021AF
	for <grub-devel@archiver.kernel.org>; Tue, 18 Feb 2025 18:03:53 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tkRwH-0003c6-Gb; Tue, 18 Feb 2025 13:03:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRvy-0002kS-C9
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:03:02 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRvw-00053U-TK
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:03:02 -0500
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51IGMZPK023834
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:03:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=3kAKfYJWxiWft1LZyC
 vimbzyicKeXyF5PO16PL7k7AQ=; b=jvNyr197Dqv4TuPErOqmR3Ux2v5Lc5Atq2
 +4JpRBNtFAjr7pTUb4W03D2sIVt+9Y+3/MlPRWlLaXEBs3WhzhbR8FypALAhLd+V
 9nGd7uY9fD9UAk4zuJQ4yWcSEAp8YDI4e0pFeAXfrFEjlSAETqka7L2rI109HCYH
 wkjm1fwKodCIQP4KYTpUalSI4GgMQMMJKGAl9LyhAjeHXeK/upa4FbdGnM6uXDFD
 YWZ88PZBrzxsGdlO277OofOfalZYCqKj9kA9C2XQ34XckezyGOwM8u0hxzuune7V
 vAM4wrik4+hIA9KvKz8Uo3dhsNTtS/THS/eXzruG19uOgfSs2nYA==
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 44thbcf5k6-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:02:59 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 51IHxGHF028125
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:02:59 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2046.outbound.protection.outlook.com [104.47.55.46])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 44thc95w8y-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:02:59 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=na4uvoXx7Q+MvuAbGtJ2C+LG0KEwTU5GfnfcrJkhQ+aVKfAmBi9jzvKzWfCNGDFBzMcvuEGXfVEfW+54D2qChf4K8+LtsG6ixcnTYAlVNlAuZfWOUiZpBDxLqvC/AOkydjNEQ1COyCMHWsq6e4FYoMAqhQEXIPUlPpQq5LjFD0cw/cv0TEDVGxSBpXpSfIZLJbXGE7uKQMmOdpOnbJTx0XYAMNdg338pQj796xwLSQx0Soyp23doHjbViVHImUpYB8T7Tfv5QFWuQy9EN0kyALVgS+rmrZq0tfKFJOEgRsLkgwiep7Bz90NQYQV8nXqp/7dyH685AFgBqjWpp9U4ew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3kAKfYJWxiWft1LZyCvimbzyicKeXyF5PO16PL7k7AQ=;
 b=KFr+GmPT9rFEPhwQD26SK0L7Xj6Jwqielpyyb5v7GZWnwkZJdwv+ghZtBaK/jW8zgbLAUlmisVjqCrWgtV2g5PZprmzUV51pg7sOsvZuohzWkxP61d6XrNSOIBkzu4nIcqa5BFI7Zo37z9RrKBtGwY4nMz2VluyUrM2inqby/VDedPD446+mYBz4x5rcdtN2iIWYHCKc5czEqseYPIxtrBJkBwyZ6AtG+lvLAAInPD16Hx/Gr2j92zTRuKh5adWRFX2FWeNXua1ZQ29K2KSCZ/5+YxaHdfH0Hf9UfrqgUSGOOSEo7ZllFWWjaXR0s6eTUyFtnYFGx+qls+2JnMSCug==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3kAKfYJWxiWft1LZyCvimbzyicKeXyF5PO16PL7k7AQ=;
 b=0RosufKQ5TJSh2IegA/V/BSZSKMsizlb+qjjm13QJgkL3adQoo92TeuYZxTqKhWGWlC0RZU7E+l6OY48mgWCEQwyj2oZaAqiUWVoBs7ls+0FOA2C0y7Rj64TwXcI5VK09mrw0qGXwx4xcq8kphAzUYXGfsIgQDfNlvrWpErAkM8=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by IA1PR10MB6267.namprd10.prod.outlook.com (2603:10b6:208:3a1::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8445.16; Tue, 18 Feb
 2025 18:02:55 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8445.019; Tue, 18 Feb 2025
 18:02:55 +0000
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 28/73] net: Unregister net_default_ip and
 net_default_mac variables hooks on unload
Date: Tue, 18 Feb 2025 19:00:34 +0100
Message-Id: <20250218180119.16617-28-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
X-ClientProxiedBy: WA2P291CA0019.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1e::26) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|IA1PR10MB6267:EE_
X-MS-Office365-Filtering-Correlation-Id: a42cb90a-1010-48d1-aff6-08dd5046784c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?xdypP1k/WuLuRJHOe3cOH2nWgYy0IXQqIKDiK40fQqNGmQDOAH6yKHrwPusp?=
 =?us-ascii?Q?JcXQv1aYxMvCYoroBDwYWy2rEUwpyR6/zh8JSSHlYCrYLu5YyqHWBN3WFij+?=
 =?us-ascii?Q?CYdMEn5WArwUoWg3AtO1q0bhwqy8bTxdQ2RQGVznHkJduqmqd7ooeopA5BbW?=
 =?us-ascii?Q?if5H9sUn+kiXdXbWHYB8X1G8HRstpt1KjkjplF4HJ+T2iprrFl1ANWSF7HPx?=
 =?us-ascii?Q?obmHeDCIOszMR2LpJtH0m8gaVpwypoZv9nHBdhg3FE5RPSSvPpYXaBIz+i1G?=
 =?us-ascii?Q?cuVTET5J2T97nTNJ6Z96oDCLv2Gq5792JB10gzHBm5ePZATGoQhF74aqQWdD?=
 =?us-ascii?Q?zM0Vx20p3gc8UtUjSblZT/agFt65/Stt1cGcIfuHXqFvLWL6xnORDjJemqtt?=
 =?us-ascii?Q?RaAFSCnNX/+0SwoB2ehtr7MovXTFboJbxjkYXF753lhr3EcPrXjuBGxGTSJm?=
 =?us-ascii?Q?hJGag+jQcLDY1/0R6PRLTQCSbmbqpTuLy6XpRKZn+5TUlMImAqIuL188ot2k?=
 =?us-ascii?Q?XyLURSoCZLn76n5NZAMobt965JbHEii91FOO12Pj9dftq1QnW1KH8o3EKw7A?=
 =?us-ascii?Q?1dY9x2OqhTryIWPg5rbmXFNGLAkqp4KW9usWd4OPIi+c2EgZmc/wzlDLKMlK?=
 =?us-ascii?Q?pB/1fXDOK3DNnI3VQToRunf7VQ0mFCFkboDmC+ceyxHFq7zQbz9LcdAPL0eS?=
 =?us-ascii?Q?wTd6xZxLNwNV14kRYQPt+B/GKlC7k1n9nnV5UdmipFSMWYf8BpofsJktfdTk?=
 =?us-ascii?Q?cRIS0OmOsJjLGqnBKhpUtu2PZUHL5H1hRGWELGXhr68si3wjfUtXRK3pPk+R?=
 =?us-ascii?Q?t6vsfZYMepAvC14o2VBJSmeSkZlG0NGIfjc8tyD8mGX4A3mVjKJNQhqdJaPY?=
 =?us-ascii?Q?izsz9bnV1pMKX4e0gpL3fFFGhdSj5wopZP52zrarIE4V4P3pq9XB1OZyfLmu?=
 =?us-ascii?Q?W+9hiWWrv3NPHxZQCOUxL4qZCs8kSkr+0hSzrUrdT+RFOtfGOJA0I01Iaiu8?=
 =?us-ascii?Q?s4thMooIILXBwOBWuQw0+MfLpFvq/1uJDKqu2rTim3yFLMe6S3Pj2MJvAXG1?=
 =?us-ascii?Q?zh7+ZaByvF90HZ9RbDr8mHauPqgYVBg0I1tTiOtqTJNg7N38kNfuGDdGtfW0?=
 =?us-ascii?Q?lf0ehzuGV6hUFB9efMWKHSVDpgl9Sd/n5Rcj72BNYp2qekkUmUR+FUggyl4d?=
 =?us-ascii?Q?xW1Eb9u35yvk0uNdrhYudgs1M7BVJkwZIhlzMiK8QvSAY0lhDCfWI2BXeaJR?=
 =?us-ascii?Q?pPpRkFVsPAcFihzEytUsvUYaAw9IDsFMuLK1dU+bebsTg4EGv+dIia2fd2JS?=
 =?us-ascii?Q?RGAe0CmoSnJe85OtH3/pNFk+jKNcI1onlzFdOC8Wj4GwK3Y5ckp1duo1nxIX?=
 =?us-ascii?Q?UX3EV1wVmcFtehatsFYhPl5P9DRb?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?lIqes+hM4o4XqNuiPybY9Al7tp5EBO5RVc1jDR9sxFna70owPbr5i1rQZial?=
 =?us-ascii?Q?tRZvSMyNv7RD4GqHzvaTJLGZSa1cZlr9x4Qu0YPgFNy2V+B5jpCIuWY197rv?=
 =?us-ascii?Q?fPL9jaTl8mGiZ1sSSolnGmPEv+LiaVQOIf0Uc79R1zRPTNtprD+6GrFIuPBZ?=
 =?us-ascii?Q?lKK+MABx8KhVbXw7X8vMmZmBRYTqE3CmsXo2byjASIIz8ZxK2A4NTX4sG4Nk?=
 =?us-ascii?Q?/4s39J1GdivJH/Ev0nVWM9yYTX/nC0fi1g9cApi6x9kxm6yf9zqR3C1JF+dz?=
 =?us-ascii?Q?ely/ISsxPvVUMbcQHi57CDzuglx9/d/hPPTJtelu18aJpI3TTR1UPwVKzOoC?=
 =?us-ascii?Q?NvykppMiWMBd2pOaf9w+M8I4Qyw6m9MTp6mqbQCI8b6+xoEstjIu7mIoBqsB?=
 =?us-ascii?Q?0lT9AYSVnrxmugeLPxOAObgCO6xVWISBIKnFWHuvkwdTAepd4HpyjXcQFuUd?=
 =?us-ascii?Q?4VIcN9P5EctcWVbPUALfJxsukWs5BFkzzHrPG6avBrmfaho1T9VB5uv4E55t?=
 =?us-ascii?Q?Iy9tCSy6qIVsnAwAwkJgbm3mqg6h80VAxC0DbxvIzjzEjL7aWG2GrH0OhJrz?=
 =?us-ascii?Q?SCGneDYP6TwQAG9JlMy7GhCh6F+d3cweKMxIGa9/l97JBuv1KjDCLMSU5OlV?=
 =?us-ascii?Q?pAwTG8WIDbESKkA1T3D53K1Zvf7+rh4ZiNEoNtHRSkidZINXPGdz4LGtR41O?=
 =?us-ascii?Q?+ggElpv2VXvD7YIsNNHydlzC6jDuGJ8T8v+G7m503SwngxWHy8z6pnqCwnH3?=
 =?us-ascii?Q?SHK3aLAL/eMFI6zUNIjI1h5uEHf+U5eln0fNWqvUIMKD3HY4xBeb49VdVJ9s?=
 =?us-ascii?Q?RWRB9EOSNhvOHQjt+xAiIPtlDnBZlYUmuKaqDdFX7nfV4aH620dcQQ1TICVD?=
 =?us-ascii?Q?x4QozdhZVAFgyKDwy1eF4YbO8TfXBvrQbpd9YXKsti1BYHH3mg8O8c3V4vJY?=
 =?us-ascii?Q?/ywOv1+cLopPPEFlcUQGTUJX8UeB52UBpBMUWfTZPSgcbrTVpf0HZ6qrwuHV?=
 =?us-ascii?Q?CdGntwxL1re23K7Y8nARve6AX98YiWnAWubPSK9/wuaCsvLLGxgM2+kO+8ST?=
 =?us-ascii?Q?AygS0u6x0ksE8suGg4X9+WlPvJVWn+pppR1q+jlB0xi9hiJr0HvejVUAFj9e?=
 =?us-ascii?Q?ZJiv55eGLXa5yu+4QkEQWqUQt8qSFYEzB9RMfOx7tZ72qgPCrmtkdvpXq/kd?=
 =?us-ascii?Q?q1Vb4ngGW7YC0nhOA7coiEZPO1clAzO8AlOXyaYdHaqbFI255jYMtO/QOpMb?=
 =?us-ascii?Q?sIj8PkhAS9mumzA1XMa4ab+dyLXandK8hwevAvjJqXa5JIGT15jArr8AoiN4?=
 =?us-ascii?Q?owPmcTgzjknGeelhT7EAytTwb8e6mWPxyewaQZPyV6+qxGFULZuKsxDluEMn?=
 =?us-ascii?Q?C4XmlNcq47k4Pz1Vmazmp2YdAShkRS/OCKUyCzkLM3A0fWWPFQm2p826vOQz?=
 =?us-ascii?Q?tJojlrfAU+jrKHMnwpO22aJg2hUV+T8tYRPY41xyhLeknz6FUxUjDk/3pI0m?=
 =?us-ascii?Q?M2cNYAMMvqJRVHKZPoBSqNfSEJcu1cvYm5HLj46Vvf6L5DsKwQ2L/0klUkEs?=
 =?us-ascii?Q?JB3YwEuD8vBXI8IQmJ7wEua+RaTb6UNHDtbMhQo2eavkvCEssD7Jw3fc9AcO?=
 =?us-ascii?Q?aA=3D=3D?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: DNUbq7Kk4EnZkfPoM6+7rtowSnIn3SZOvvF0ivQgU83tEFD9F+iywecFWnVFIZrroWRgkVV8/oMweqaOIld6U1bkP1jimsw94owJzaQZHUqVwjtBp1O4q7WEX2KheNue0r3GOiiUkXQKXMo9M8xauUvPJhjPfHXSIN8e1hJfSQUNFTa+x76+C2zzNauXcwVFI7YDLoZ36U76EMvScnOaKFTkD5C94dUt7p/g5Abx7VF0k2eTnu8i0aDdV4A1R3MePi2PvcZkPVxHJIsKrRnuncImdoUetsj5FkLtifPs+HDNEsmLJ9w12XWZv6Bn1GpEIFmfNKbmvVZcpYHdicpWTAwJH+Q+PeWaSQFWXcMVQaRhlFvOYG/ik9mQedamh55FBgnTthbGwx8a1T0xkhCWbbI8FVIW6c/ZAMgfJj2sMcicR7XwxB6/iIjoE5JrdxrUu2glAOM5XyydgHj5Pcq0OstsX5d+VsSvPbLH4ckIULxnjEPBtSZgYHPIe2kOOusU1RAIADoj4bDJjPUuF39ll72ISjXxiLZ0FuWltPodDa/B0cxETM5PspTBJx+x31+CxnlqgIz5lDdbujdbT20xajMPl1bzw0MHQcFiE4fblDs=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a42cb90a-1010-48d1-aff6-08dd5046784c
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Feb 2025 18:02:55.3371 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4hXDWVIR0U/S62bKWptarQ9XJUmamMiGKgZ1wzX/il3inZoa5XUdxHow+xdOjUZ5/D9E4LrB/DTWIKDCmXaIfg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR10MB6267
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-18_08,2025-02-18_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 mlxlogscore=999
 suspectscore=0 phishscore=0 mlxscore=0 bulkscore=0 malwarescore=0
 adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2501170000 definitions=main-2502180127
X-Proofpoint-GUID: 7q2r7wSiDdfcpsAC8RCoU_nxWzWOq1xn
X-Proofpoint-ORIG-GUID: 7q2r7wSiDdfcpsAC8RCoU_nxWzWOq1xn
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

RnJvbTogQiBIb3JuIDxiQGhvcm4udWs+CgpUaGUgbmV0IG1vZHVsZSBpcyBhIGRlcGVuZGVuY3kg
b2Ygbm9ybWFsLiBTbywgaXQgc2hvdWxkbid0IGJlIHBvc3NpYmxlCnRvIHVubG9hZCB0aGUgbmV0
LiBUaG91Z2ggdW5yZWdpc3RlciB2YXJpYWJsZXMgaG9va3MgYXMgYSBwcmVjYXV0aW9uLgpJdCBh
bHNvIGdldHMgaW4gbGluZSB3aXRoIHVucmVnaXN0ZXJpbmcgdGhlIG90aGVyIG5ldCBtb2R1bGUg
aG9va3MuCgpTaWduZWQtb2ZmLWJ5OiBCIEhvcm4gPGJAaG9ybi51az4KUmV2aWV3ZWQtYnk6IERh
bmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+Ci0tLQogZ3J1Yi1jb3JlL25ldC9u
ZXQuYyB8IDIgKysKIDEgZmlsZSBjaGFuZ2VkLCAyIGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQg
YS9ncnViLWNvcmUvbmV0L25ldC5jIGIvZ3J1Yi1jb3JlL25ldC9uZXQuYwppbmRleCA4Y2FkNGZi
NmQuLmY2OWM2N2I2NCAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL25ldC9uZXQuYworKysgYi9ncnVi
LWNvcmUvbmV0L25ldC5jCkBAIC0yMDcyLDYgKzIwNzIsOCBAQCBHUlVCX01PRF9GSU5JKG5ldCkK
IHsKICAgZ3J1Yl9yZWdpc3Rlcl92YXJpYWJsZV9ob29rICgibmV0X2RlZmF1bHRfc2VydmVyIiwg
MCwgMCk7CiAgIGdydWJfcmVnaXN0ZXJfdmFyaWFibGVfaG9vayAoInB4ZV9kZWZhdWx0X3NlcnZl
ciIsIDAsIDApOworICBncnViX3JlZ2lzdGVyX3ZhcmlhYmxlX2hvb2sgKCJuZXRfZGVmYXVsdF9p
cCIsIDAsIDApOworICBncnViX3JlZ2lzdGVyX3ZhcmlhYmxlX2hvb2sgKCJuZXRfZGVmYXVsdF9t
YWMiLCAwLCAwKTsKIAogICBncnViX2Jvb3RwX2ZpbmkgKCk7CiAgIGdydWJfZG5zX2ZpbmkgKCk7
Ci0tIAoyLjExLjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9s
aXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
