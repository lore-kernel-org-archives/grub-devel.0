Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6E3FDC021AF
	for <grub-devel@archiver.kernel.org>; Tue, 18 Feb 2025 18:05:53 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tkRyg-0005DI-AC; Tue, 18 Feb 2025 13:05:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRyE-0003Tt-2I
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:05:22 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRyB-0005oK-9u
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:05:21 -0500
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51IGMXRN010327
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:05:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=gO/26wjxa3Sg6DQc6g
 e8sZ8gOHETYvc776HT+2Lx6K4=; b=mV6XeIgH5DEw+dqzmKaJijPLLK1csFKOwU
 6Z5VHXQtLzKLIPw0/BSguy3sdr1d81NA+tQVK+lbi6Ti3qHqzCK6BgRHYqkxzZtT
 yOXcJjrwrkNKMJhOYv9vRYr9SNqGE+gYiOdaLLcPF9ZmkACzkFzpH4ePkilJKF5n
 /4cHBZcMEcGVYnrWPLFTK69ma6Vchytu/hBm7/GqC3Qr8CHDSE2kkQ0WJRnF/0YN
 CFPRQ9t19PNK0kNtGoajdsD8gm/mcy1nYQI/8uNSWeeuY+YfWm8iRERzJV7GU4XZ
 Bg1pOfpT9JvLFyTlkyVDN3N5EOmdIXT4pJfWONLTpx384YEuxRNg==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 44tjhsf7mv-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:05:18 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 51IHn9sk038715
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:05:17 GMT
Received: from nam10-bn7-obe.outbound.protection.outlook.com
 (mail-bn7nam10lp2047.outbound.protection.outlook.com [104.47.70.47])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 44thcann5w-2
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:05:17 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ldkT66HNHZAPZ5bEFTqhUFyD1S8Rv+W20VIGODs8ZrPSBiB3tJwhQrx5XTtM+3x5xUehkMET2kI2tqDs/mjCKpjZcbd8cuCPp2ltETVvLsJAOBZuG93phGPQpuiIUk07Xpr1LV5Zx4X5nJRFBKsZRNEfyBA5KOlJZIQ5z1NHcuIhHpS6pxVlMPc2EeyOhc4hy0wOSeoAXOXiyYuv/VnqheA8bAUIXn74w+sq58ah8Xz7vTqh/mcfpBWtQztDB5vvK4Ng5MZbAfdTGvsB8qNzSjQ5z8UuWwGpZ89J83dP9w9mbBL07buLvsr32oz+pe9feQYQ5jaLNWsXgYAzcVj/tA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gO/26wjxa3Sg6DQc6ge8sZ8gOHETYvc776HT+2Lx6K4=;
 b=kFnpv5dLDO8WMM77+h/3mn4roCPYK7trak0j64Omd5ifXJ1p8fyiXdRSzdixNrIe/OSDe+kN62QR0CdZFmI0i0X16TzGKEICoKXa/ih16qB9DXYjcjpbwRBTiOevRiZIoViorwBexdLR7liNwBpgTGcBnwGRx8Ny26fh/IwRFT1tvV21DVoijpM3gQPWoVLv0alncgNDQjDaMD/e8N6Mt7oKqWhMI//yL3YU+J6ciBvHrD903BRB15UynreZefpPZwm3z/fZzE14iRwdX9xNAaRTpxCxpJmCuw4jKfWGR3vpO2WnbNfOHJddWaBsh7q8iYn4eDI/wxjjsZfYoIgFlQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gO/26wjxa3Sg6DQc6ge8sZ8gOHETYvc776HT+2Lx6K4=;
 b=KVmucHGe3OpMPKhQHUWO8MZhHqMvnhDL5MZjVC4KwmH4vdOeNSV+T+A1ISBDEB7IF9ysSbI5QfCPdWyVzb8i1/3mpxvDBtQDFc5mQR6VSAd+/DVThuugC1+NbR672tqlWFVD+3kHxzCSbb22v2b8jbquzEnbTlOAAES+qO5NjUI=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by CY5PR10MB6094.namprd10.prod.outlook.com (2603:10b6:930:39::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8445.18; Tue, 18 Feb
 2025 18:05:15 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8445.019; Tue, 18 Feb 2025
 18:05:15 +0000
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 71/73] kern/misc: Add sanity check after
 grub_strtoul() call
Date: Tue, 18 Feb 2025 19:01:17 +0100
Message-Id: <20250218180119.16617-71-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
X-ClientProxiedBy: WA2P291CA0045.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1f::19) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|CY5PR10MB6094:EE_
X-MS-Office365-Filtering-Correlation-Id: 78489dd7-42c6-47a0-dd46-08dd5046cbf5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|376014|1800799024;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?56V0PScn1E2wEpvd1zXCkmh8eoUn2YOf8EfwXH0yMf7pEzTlwyyNlTfoxbc7?=
 =?us-ascii?Q?tzoczYzG/KoKVxwxsOoHzaUvIZsd+0ridUKcOmktEKawzLJzs79wnDvhig4U?=
 =?us-ascii?Q?aNyhENvPJze6jLCSuY+zWGwCo+CrtAldGHshKo+B0S+YJBnQolLiB3N++aRt?=
 =?us-ascii?Q?tfKIq745Gzskz8XIw9jk+8H0+fe5o0GF7bH9kqjp93GLbWZXC6iBGn3PX/UC?=
 =?us-ascii?Q?GimWhhKJelctupwS9P6/VUxe440J+zB6jP3UMDx441U7GMAW6GK7pl21Ilh6?=
 =?us-ascii?Q?R+CHAOfyin3TRiN4IvnfLd5BtnMpI/Z8wOIhXxK3dHtxdoDo/h5BnPUp97xs?=
 =?us-ascii?Q?b/jjvghEynGm/Mccwrk9p3WEJz5OQhLt6kQVCt5G8cuSuBuAx5oj7I2WwxPs?=
 =?us-ascii?Q?6j352x6gfHrXTR4N4aiN7pG4tgK1ko3pZ7x1i+xiCJ8VTEp6obmuPhxH9AVl?=
 =?us-ascii?Q?qaZkH4LYLKaMCb4CUxxpAGS2Y6yuCuOeQ0rpgpHZ7ZtdHqO6L7VbdDvNIQBk?=
 =?us-ascii?Q?WJtFdJOE08bp6o3jT/iNIRtgc1Cj6/jEVeeXM4fHW/A3SMil0BLt7dcL4n02?=
 =?us-ascii?Q?MgOXzcGOif56qhk5j6llVQ3uVaUGaE9ZvuomwbwIW4qWamBcHIvck2GdNX5T?=
 =?us-ascii?Q?48tutpUDGs8eqr5WTfdgxc9cFJDAYBoztI4xnNLsk/cOe5/8Hw4yBW6IKW/F?=
 =?us-ascii?Q?VF74k5qlW2/FX0t4XnIboLp/Hx3O4nEJMhcyHiqVVS8pCsxAYleuVxNPbzkf?=
 =?us-ascii?Q?xEomg6AS7mVuHG1mgbrhtcIL5wq7bvHCtxnGw+ACkLiU4Kj3yr2k1xenNPaX?=
 =?us-ascii?Q?BrgxkX7N3tyB7DXAF2GciO2VQjm93xMk5SRoTUhaizNN4mhxChdSLHtkv+Lh?=
 =?us-ascii?Q?Lr9rEKgbWDTrNp7qvwO/+xXhz6/5QFi9zApFgvrX/eGl43/mnD4Q7Y+pY92I?=
 =?us-ascii?Q?GaOotwrQ9o//kx6k1C9UJ33/kdxkhKG+v18oxKky2Uok4AM0dW7kofUDt7Vn?=
 =?us-ascii?Q?GCDDhi4P1yDtlj38xqYOTWk3dBJo+BWnXv78pPTCVVf98o6ImMe41l+xogC7?=
 =?us-ascii?Q?gDhXeGC+HLC+kkQrIprRiq8C6mhWzCPjvFGMGk83Vywh5V9E6hXpXrtUUWZy?=
 =?us-ascii?Q?s/cWXV0APHTJ2FM/+lGSI12EDuGd7m50pD1rHA5cCxfOLG5K1jdVXpu/jMRL?=
 =?us-ascii?Q?vuIiYoEpEQq/dsBUJ/Ud/GnYuYokJ0HMhS4fWlP0XgttnDqIBYpFYlQNcb+U?=
 =?us-ascii?Q?g0yRGZDG2b6BVgLm0CggI5yu+DuPWSx6cjGOwI1a7ViDK64Pl578ufaMNdmq?=
 =?us-ascii?Q?k915GiAytCzLbC8VY0PTs7TzdcvhAYlfiZUTZ8oQegOFmqgVWKMKIuBk/bUA?=
 =?us-ascii?Q?/dYJpageyQ3Ix0LX287BEQKVmYpg?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?HPtXV5HS9korkVEj2QfVNi61OzcGf80Lg3Fn5SIjHwwuFDIYOeShdPMQqf6K?=
 =?us-ascii?Q?OndYPapwWlktRSsXcufONX0Ce8NrOU9E/pkoR0jpQoTbKdZq5lZ6UHWtrBHX?=
 =?us-ascii?Q?0M3T+CX8jx8Yp1/3+td/pIZiN25Xcx+MsJt3D6TSSAF9PF5NM7+WT8r7XP+i?=
 =?us-ascii?Q?3KIYnj/hjpR3R9Q9rIol+k5LQ+vz/6+OeVkSQjSp2T3YaM//H2BgAPzAD1u7?=
 =?us-ascii?Q?eWYCZBM+oYVivfMpEfSfkThUYwd52YVBagAF2EDiWMnlbz1tLvlLnRq5EftE?=
 =?us-ascii?Q?Lyu1yYboU1kiC/ZxOy54fLe03GAFRa3w+Uc9xvmsC2n7QFJV8Bg2R3pTkvNY?=
 =?us-ascii?Q?mg/iG6mdPF6aTpcu2LCoh1qDKd5fM2ozhGvG3cuTkvtqbwh4qOsgCNpQG4sl?=
 =?us-ascii?Q?00jwhBo2DOabuAKWv+3ehtnFofB8RiYnrtMaw3VIjArUequczsg8giR0IQ8s?=
 =?us-ascii?Q?HKz9scftoEDbw+yjkHZcmWKvgiL76v+RmWpVBwqeP1m91pegTr/EI+SKZwsE?=
 =?us-ascii?Q?pLf8l4ZYju1cTwuVrw30YsFMkHwsCsNvT9My3I+DVQ4UzZ/OR/K0LhTf+CmH?=
 =?us-ascii?Q?D2TslXDXwH85hzMaS8spm1X89AB4y7Yl4eCro674yjwIixyiqX3MNZTIekJH?=
 =?us-ascii?Q?Svt/16C/7YVc8ZXrGNBzpwjnV39nOBf2AwLNChf8/VV2kK7IFA+Ljc6KyADR?=
 =?us-ascii?Q?wXrYlZKcyRz/uLx0yI8cbs0B136iK8LjuPOfJAGrrKy8btVQJLwiSFUUt3Mz?=
 =?us-ascii?Q?elyW7L8tKM6x3NHZqptGt59Stz7Jc2vFz5Xun9uirIAc/vtKnSeNi6rBAoq5?=
 =?us-ascii?Q?wMJjaUJCvbQrCTLcR3Ro+2Zo+MAcubQu4Ey7cpk93w/ExS0fMA7SRyxuZ/Wv?=
 =?us-ascii?Q?DbcR+atCG4NKSr89+inl9473zK1Yxd0wCiG+Fv7ag6XeD6mz80wwZ4wiccgb?=
 =?us-ascii?Q?ba2HrcuQwKIB26tsdlBvyhSQo0oaOIEZS5hOGJNM2kSD4OfkUTX/HMIRGM6r?=
 =?us-ascii?Q?FSg55liSssEHRzkrRBqEQSfOP9VKKDgrAt7ndCtHeFR/CwMR0jux82O8Lj/Z?=
 =?us-ascii?Q?3zBytZsMhWQFq5bUcnx2DEood1ea8YzooWduqmRzWlChUFxHJtA11hSrmZ1z?=
 =?us-ascii?Q?Ov+R4JoklguxARPsDQQYoM2W/2r4OZTxGmcU/r6jCq7eGcDKNi/Eh9L5ELnq?=
 =?us-ascii?Q?sdKKznvT7a8geGxX7Bi2wwV5XFnLTCcCzdYWIDsY6ijcwjbIK1WLy3X7Q/nE?=
 =?us-ascii?Q?MHdB3dtjkQcmaXS2YYtpb7uHqymLAgMSd3UVbfoJr+whjm7XHQzmgVKjd4FF?=
 =?us-ascii?Q?sPqPKRYtwIqAWBizaEijgxY6A6xA6SB+RgdI3Ur7vOQCglNDLMbbX3Fw8xym?=
 =?us-ascii?Q?Z3jtS01S4SQ4lwKt9Aw7MeuxSAGsGF7mbunOjEuvuPg1USic23FjHUXhd2de?=
 =?us-ascii?Q?aMDmjdFyU1xKRqIQsBisKHOdbtR9WBzfJ6L2DAgLriCLT8XUcNxQ1YZnPIez?=
 =?us-ascii?Q?Q766kDWPJi/gYIXvQS0IFGD5rlqkM1CXwN9fvWx1lOFvPcFRElcM6yajgsHT?=
 =?us-ascii?Q?bqwgC7FdzQaz8JlFJVmEq/K7I79IvdYNU0ShYeKgUBldEeneCb5feuMXu/e6?=
 =?us-ascii?Q?EA=3D=3D?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: bn0pGM6j5UNmTpQ/klcFqpFcQIlOHUfSyxomPOoeQ2tkkBy4v/NcTaSY1z0UcwCmw71neYrHHqyIelCNTam5lj9trM7OAl7Hi9XcgspD5a1kt+hv/VppnFAQ+XjHHuPYNQXemt48y7VuycCf3SF1FCY0EPzQFJxhROBbpQ7l0cZ/g1S6tWp+33TCmrOFVPzQyN2dFmlIuH61GcouHZvR1XjfTVv7QIoBWE3s69vmecycD+kf0VWd5cb2zsH9LtUdltjieBQYA2Zu0o44bep4cyXz2vnBkhLqCCJlXtPIBMXXlUgZSbP+crs+MlzR6HZGBs4q6ZcNA67X1FS2IPDxN/3TjrGaYAeRUxGmVR111kgZz771zqF51m3niGSMZ1Do5XTSZO95EZNdRD7a0DDnrhM0V6f3NUgO2RYteNcD7zopboBSnumD6J7XhMiL3kd5wIJaWr4tFK3FkZe+H/io+O6KkLBqJkELpAt9TCddDxo12HLMWiQLpzfbwQysWeHiCg57PNu4BbMTWhg6KLG0qVApdUTS8b1+rpN0NpUz2g/QufF+5Qbfbq3NWEQBfpSzhVbGzvZBpkzg5mjInC9L9DaYUP81EwPYElWtkfbq0jc=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 78489dd7-42c6-47a0-dd46-08dd5046cbf5
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Feb 2025 18:05:15.7021 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SQYI7EorikdL4ZoeILGwIWvEn1HE4DSubs2FSRR+4nmAmo7LQjYZDb1+Wdxy88UoCmCdoxiJRZFBeTnHXaToxA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR10MB6094
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-18_08,2025-02-18_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 mlxlogscore=999
 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0 spamscore=0
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2501170000 definitions=main-2502180127
X-Proofpoint-GUID: F_B4EdIn6G1VbQ5Z63QPPMaBUfKvsOM3
X-Proofpoint-ORIG-GUID: F_B4EdIn6G1VbQ5Z63QPPMaBUfKvsOM3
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

RnJvbTogTGlkb25nIENoZW4gPGxpZG9uZy5jaGVuQG9yYWNsZS5jb20+CgpXaGVuIHRoZSBmb3Jt
YXQgc3RyaW5nLCBmbXQwLCBpbmNsdWRlcyBhIHBvc2l0aW9uYWwgYXJndW1lbnQKZ3J1Yl9zdHJ0
b3VsKCkgb3IgZ3J1Yl9zdHJ0b3VsbCgpIGlzIGNhbGxlZCB0byBleHRyYWN0IHRoZSBhcmd1bWVu
dApwb3NpdGlvbi4gSG93ZXZlciwgdGhlIHJldHVybmVkIGFyZ3VtZW50IHBvc2l0aW9uIGlzbid0
IGZ1bGx5IHZhbGlkYXRlZC4KSWYgdGhlIGZvcm1hdCBpcyBzb21ldGhpbmcgbGlrZSAiJTAkeCIg
dGhlbiB0aGVzZSBmdW5jdGlvbnMgcmV0dXJuCjAgd2hpY2ggbGVhZHMgdG8gYW4gdW5kZXJmbG93
IGluIHRoZSBjYWxjdWxhdGlvbiBvZiB0aGUgYXJncyBpbmRleCwgY3Vybi4KVGhlIGZpeCBpcyB0
byBhZGQgYSBjaGVjayB0byBlbnN1cmUgdGhlIGV4dHJhY3RlZCBhcmd1bWVudCBwb3NpdGlvbiBp
cwpncmVhdGVyIHRoYW4gMCBiZWZvcmUgY29tcHV0aW5nIGN1cm4uIEFkZGl0aW9uYWxseSwgcmVw
bGFjZSBvbmUKZ3J1Yl9zdHJ0b3VsbCgpIHdpdGggZ3J1Yl9zdHJ0b3VsKCkgYW5kIGNoYW5nZSBj
dXJuIHR5cGUgdG8gbWFrZSBjb2RlCm1vcmUgY29ycmVjdC4KCkZpeGVzOiBDSUQgNDczODQxCgpT
aWduZWQtb2ZmLWJ5OiBMaWRvbmcgQ2hlbiA8bGlkb25nLmNoZW5Ab3JhY2xlLmNvbT4KUmV2aWV3
ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+Ci0tLQogZ3J1Yi1j
b3JlL2tlcm4vbWlzYy5jIHwgOSArKysrKysrLS0KIDEgZmlsZSBjaGFuZ2VkLCA3IGluc2VydGlv
bnMoKyksIDIgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2tlcm4vbWlzYy5j
IGIvZ3J1Yi1jb3JlL2tlcm4vbWlzYy5jCmluZGV4IDdjZWU1ZDc1Yy4uMmI3OTIyMzkzIDEwMDY0
NAotLS0gYS9ncnViLWNvcmUva2Vybi9taXNjLmMKKysrIGIvZ3J1Yi1jb3JlL2tlcm4vbWlzYy5j
CkBAIC04MzAsNyArODMwLDcgQEAgcGFyc2VfcHJpbnRmX2FyZ19mbXQgKGNvbnN0IGNoYXIgKmZt
dDAsIHN0cnVjdCBwcmludGZfYXJncyAqYXJncywKICAgd2hpbGUgKChjID0gKmZtdCsrKSAhPSAw
KQogICAgIHsKICAgICAgIGludCBsb25nZm10ID0gMDsKLSAgICAgIGdydWJfc2l6ZV90IGN1cm47
CisgICAgICB1bnNpZ25lZCBsb25nIGN1cm47CiAgICAgICBjb25zdCBjaGFyICpwOwogCiAgICAg
ICBpZiAoYyAhPSAnJScpCkBAIC04NDgsNyArODQ4LDEwIEBAIHBhcnNlX3ByaW50Zl9hcmdfZm10
IChjb25zdCBjaGFyICpmbXQwLCBzdHJ1Y3QgcHJpbnRmX2FyZ3MgKmFyZ3MsCiAKICAgICAgIGlm
ICgqZm10ID09ICckJykKIAl7Ci0JICBjdXJuID0gZ3J1Yl9zdHJ0b3VsbCAocCwgMCwgMTApIC0g
MTsKKwkgIGN1cm4gPSBncnViX3N0cnRvdWwgKHAsIDAsIDEwKTsKKwkgIGlmIChjdXJuID09IDAp
CisJICAgIGNvbnRpbnVlOworCSAgY3Vybi0tOwogCSAgZm10Kys7CiAJfQogCkBAIC0xMDM0LDYg
KzEwMzcsOCBAQCBncnViX3ZzbnByaW50Zl9yZWFsIChjaGFyICpzdHIsIGdydWJfc2l6ZV90IG1h
eF9sZW4sIGNvbnN0IGNoYXIgKmZtdDAsCiAKICAgICAgIGlmICgqZm10ID09ICckJykKIAl7CisJ
ICBpZiAoZm9ybWF0MSA9PSAwKQorCSAgICBjb250aW51ZTsKIAkgIGN1cm4gPSBmb3JtYXQxIC0g
MTsKIAkgIGZtdCsrOwogCSAgZm9ybWF0MSA9IDA7Ci0tIAoyLjExLjAKCgpfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlz
dApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGlu
Zm8vZ3J1Yi1kZXZlbAo=
