Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3AAA2C021AF
	for <grub-devel@archiver.kernel.org>; Tue, 18 Feb 2025 18:05:30 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tkRxq-0001yL-0w; Tue, 18 Feb 2025 13:04:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRxm-0001ew-ME
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:04:54 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRxk-0005Vj-TB
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:04:54 -0500
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51IGMasj008568
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:04:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=MZ/iixP7m16fsi/C/K
 GlBk8WNRGJg4HCQn8IXLbxq5Q=; b=JY0QUOMmx4Omnwkj8m2Nq1znze/5D6e6W4
 yoFLTbBruA64UNQRu/yrDH4qRySKuRTMj/WBRCGA859AWgGQpcRDBffwfWEozNzm
 oR8U54XmzQtDal5yjn+GlcSyKmroYEA3T55lbrO/U/MLmQfc0RaEL0qdDVu4qHds
 XZomRo5Gh4re8AWs6Q8F8WJOxIyu1+sYtoDwnOd1W76wL6MLmKZrwzMMbMaUGXjE
 +DA52CvXNVkbWPdm6dfvhkzOoKYT2ByyMvp6ICcyq3s7d9oZZiICkAj3mgV6Eqf8
 yiXxyCwp4LUDUV22ilyxwcsJ0apBfkPXIuK7c48Kf/CgyTN88Jkw==
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 44thh07829-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:04:41 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 51IHtkU3002040
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:04:39 GMT
Received: from nam12-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam12lp2177.outbound.protection.outlook.com [104.47.55.177])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 44thcfnv1n-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:04:39 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=K3PU2Mb+ddqmyKDm9MwLuCcfPy0bZNS1Zf4y7qaIVUhBQ0drQWy60VgLtNwgUWYlIcHOylEs/9XDzvSFhmKw2xnLOtgPjIB286saL/+YD9kTLG4TgiDgS3yKaGdDUuCHuZOycmirTZPWQun4L3ctYx3Lr8VaejaWaNVbqAJs0AwLpLjDchqD8+RmaJlNxGpew7aQJULD3O8sy7kiK2S2hCLItgfl8m0RNoO9RQtmkfvxT6W8rKh72fNNOrvMWPTiWq7FdiyfbH3acGXKErazQDn04ipyurd1PHbT+72J/OGifX4i2j1D+IC78kl7VoEmb53ffPlFWpaM8EIjn6pkNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MZ/iixP7m16fsi/C/KGlBk8WNRGJg4HCQn8IXLbxq5Q=;
 b=TCreBaG/NmVzi0LQ4VC1Ok5AqqX1nF/ttDt5YOjBbfE8FuksqK4yxcUkSKp/FG38N+bCdd0e3JGiB6iql9fVMPswHRLbbKwWK+VYIEX4AkB2W+hrBpwLeYuxaN09Ari70j2eLJQPQ3anmFWTa+rG2mGmBDzbucBQ7ySdMwYYQyZJtBhHenP6VyuCVKFd4bN9biUbImMQdNKLSpPb1iW+IpU9Kd8n3CJogwl+r7naTIgxfFtX7P25o8hC3T/M5y2FHW47Pe35FKpV1479gOz72TOVcH4V3jM3rfGkw4zJT0oTrmCMGC8rQrYmFCKUvRnjvJ2ciJN/ClUrb7KWrBd7Ig==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MZ/iixP7m16fsi/C/KGlBk8WNRGJg4HCQn8IXLbxq5Q=;
 b=gpZrFo+OeG6HbOpdN9Yz8v/f+eUWP+9oMPfD6Ut35rQhrdmot+zluqDpnySwTSyxqXo+ve7XyOds5tr42W4/+aW2TpNM3zISHBj+0eNkPF2kCoTlbRz3POzXfqzcRCz0wN8noY5xZMoAoSVMHayEHpr5YHLJE3xCLNiVUa2BBEE=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by PH0PR10MB5845.namprd10.prod.outlook.com (2603:10b6:510:14b::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8445.16; Tue, 18 Feb
 2025 18:04:38 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8445.019; Tue, 18 Feb 2025
 18:04:37 +0000
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 59/73] fs/zfs: Check if returned pointer for
 allocated memory is NULL
Date: Tue, 18 Feb 2025 19:01:05 +0100
Message-Id: <20250218180119.16617-59-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
X-ClientProxiedBy: WA1P291CA0012.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:19::9) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|PH0PR10MB5845:EE_
X-MS-Office365-Filtering-Correlation-Id: 90961ad8-099a-4b61-fb95-08dd5046b56f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?wDALDiIwYdWywQKwRgKGt+jXoXGIGK0xsPNzQkWzwK0LCuaf3cnxyjSZYbXj?=
 =?us-ascii?Q?FKZAUOkvkclNjuYKcU+3AKbB5JY5gCSHzmHcNOg5uu0D8nRbQJ+GVrOztpXm?=
 =?us-ascii?Q?2YKIT57t8UAWP1VGdzgqvX1GZMg/fp4LM+txMN1WVOv37CNDDcY/MPyJfNn0?=
 =?us-ascii?Q?GqQmMqDkYl/Z9vXK5IFWVW8aAes4vO2PPg+pOW87tw70//8MyA2BDvbggjdq?=
 =?us-ascii?Q?3Dzzdv7h2YH7KYX/k3rCM2+ENEATreh9cF+b7EGJZcHrKM1PvW8dL8l1jFV1?=
 =?us-ascii?Q?F706DJYXvvO5R8HUKWcj+n5b2DrphJvxmaT2gZ3AsZ5L3AsuCglnKq6VPO51?=
 =?us-ascii?Q?h+mDCwzsmU4yFlSeh9tNDXH4qzrhm3fzNxKEdDHijKXiAu27N7RnbO4RDfcF?=
 =?us-ascii?Q?Y31PG5NAYeAEKiA3BuWQRkL+udpgoUdavj3qMGp4ARMxQIP1PyLbLp/+5Fbo?=
 =?us-ascii?Q?cNT7rg8eVNw/rC7a6Jwc/nnurjbY27TWS6ubOcanG2q1DY9K1LqBTkM1Mb0a?=
 =?us-ascii?Q?Fi0zmYjNsVxWiSIXWt6ESq46RzVPWKlA0/i/TquEAQ74apvapft9STITvKMU?=
 =?us-ascii?Q?0VaL+mrzotjdQVw1RYRhOxAJ1M0ay16rMxQF2/+sdYfd2HB7aE1cbTkkMO9q?=
 =?us-ascii?Q?3TBR22faoVbm56kqQPAvfVOiTJxijQGiowQ/PSgXsBr+9UVGlZilPHrxmlx/?=
 =?us-ascii?Q?vEHbuJ6RdHbP6baLRsKsQ5lZvolWUq6SjBRIdxKUzMXo5OHJyZ66h55oSdyI?=
 =?us-ascii?Q?/ItywDiCrDJrskhYW19Bbiy6K9T9sPnvA38ubx2dlW2r3ACHvB4jM0ylfB4K?=
 =?us-ascii?Q?yagKaQGpy7rbjqaTGREnAcihvpOMIl9GF28uuuxI/yv9EWOshd0Ukp5kXMwn?=
 =?us-ascii?Q?n0+SpPPBeQ8pIyI4ikgnbw2YcFyevPlv1KSiTjVpbvR8/S8+irRvklcyHHau?=
 =?us-ascii?Q?23xvkYMgKHtf2Mr3HbcafxV0bppjlaqyuzVCZiTSfO8eP/qj05hE7TmptmMF?=
 =?us-ascii?Q?9dHKG6zU7IumDfPIYPP9MzxevGIyo7vuixJRHhlesEGVFukEg1p6R9Rkdnl7?=
 =?us-ascii?Q?OsCeE9DN2lq1E8L0rsWpLEb612EWgveR1mllZroNGS3EWYTU1o51OcDd0BVH?=
 =?us-ascii?Q?XEiMCxY3gr5Jbuxx2bNGLbR6fTKrDTgSuvJ6L9MYvtybAxhxAaWLQVkLDGzG?=
 =?us-ascii?Q?cON2kCzIbyLaKE9ENNgxCirorZs/e033/EDWhy0vWa7P/vhe30GBssVsYpP1?=
 =?us-ascii?Q?dYeaTpQw5XEPZKH7P69yf7rrkVo5EkAvqi6LYMK9WOu363bhEE/B2JwsoP/W?=
 =?us-ascii?Q?NxUZPAAvcK602K9TuMyXshSUhpUsLYEIDoqyQsPjCMh8ZW5E0tBPOKLe0TCf?=
 =?us-ascii?Q?Gi+mzOD3+s2JJU2JR3miARsLBrhA?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?QlSZjV8MrWUnNZ9MaHtiLv/3sFQ3ZnaiLhB7/L8p2O6HF6f9/qngKXe/88wM?=
 =?us-ascii?Q?ZhZ1cAs7FSAanvjQJHrAjuspQZUGLtQzyg1J/MKgBC50i2UnIlOMdi15rold?=
 =?us-ascii?Q?8HY7VRLjoFBR6kA/pnVx/bG+mvKr3cyREfWZ1/09HefRS+XPZmtsEk6+D72C?=
 =?us-ascii?Q?mLueKpVLijs7JPaLDlgsrUno3WKetEOHTqDbp9+YVYROlyzqzvLOugOrXIZL?=
 =?us-ascii?Q?J+4VgmwYbtgGejJm5QsK0XAfi/JQHSZ0N8Ct3/5L1ePH05L4B45Zm6/o+HS1?=
 =?us-ascii?Q?KFAx6HozARq6sPQsEhg0xkymE4r/4uwlQIooRjmLtzqCUIDiAN44aO35NRg+?=
 =?us-ascii?Q?QamVKgUvhGPotPlAE/yV/6IKa6LSKRZjRBkaFS9xMsTIhIRWFFsM0/eNlsLd?=
 =?us-ascii?Q?mSenv18a8LW3C7i/FJgC41j+mPh3Kcgrf1aK5DkYkz1effYlWm4i8qWNZxtI?=
 =?us-ascii?Q?Afc9iuCkMygC3bpKkPnr5/CYcBYofhtDQ3ZICgHjcaA9zBwfm98eJJPTx8zY?=
 =?us-ascii?Q?BEB/Eh8NiPQvSGI42pvKQTjjTXG2ZeQmFCtmUSuO5mO8mfb0QRBkPVXJ4gy3?=
 =?us-ascii?Q?5bKXWyQDNZ+xB8N/rshNI7teaDhY+7ome3MouynfFyKU6mj3YqTr7ElXpbeN?=
 =?us-ascii?Q?JdcImoCNEmjwyR61vw3REnI7A8/pkpGJDo5xQt2nsiQDUhGig7ZaC1qmnfeQ?=
 =?us-ascii?Q?RawRDY81P5VZVfszQDR1uPzHjqVEO3roDTyC+ZW7J+bf3wOL4+QguORxwwSf?=
 =?us-ascii?Q?PucRYiyAMd4ZN1jMAi5Ukb5QlvORH8pjqz8DkKTS0zDv4PDrfZc5R6BC+cBC?=
 =?us-ascii?Q?CD/uqrdLkNKe8wwIPtgkFaggV6wRPvDCU5LUY13ZQcvcYJWj2lfQ37rFCQ/x?=
 =?us-ascii?Q?bOwQDK+KCX0Jusort/BLfqovdIpK0YhkE/5yGWmtPbPZrrjO988EepqK+Awh?=
 =?us-ascii?Q?GPkqRybefx9DZsCV3WBqs62A/o+bWy5Pai1tEujFHiMmOLpuhsVNMei1vYKN?=
 =?us-ascii?Q?PLVLvPNITAwg5/zpiR+twBwZ/fd/Vi6QFAylJK9W57VDbgcQL78wLTV+1DKu?=
 =?us-ascii?Q?YJMsIUeB5W1+GreDwYFD6rIz5ozsFxr+n/eHsKQxvDlOOO2TfKEvzbEokDSs?=
 =?us-ascii?Q?JNjvtCMucVI9XxG/JOdsDNA4UuFAs/GIgdPCftsB1mkSc8+Iz7C5bQvk/WHO?=
 =?us-ascii?Q?teP1r5MAGzFSM6/VwLgXmLgZBV90SsXdZHfdYDfFzO1y+dx+PJhZiK1KeSI4?=
 =?us-ascii?Q?P6P2ZIBM7Ut/QYPg8VgNsZriki0zBTXAf0Ui+Uoevhab3tBXGOtAjeJ8nGEH?=
 =?us-ascii?Q?98DeFnYPh+1EQCK9oc+Wnr7my/v9gQFiouPvN6cmVI0U78yPYlOkG7r0+6mt?=
 =?us-ascii?Q?yYHlFz/5T1UsGXIyPVJqSuaM/uhGRO+1mRg5V1JsNj/A4HF7XRgCeDx0vDq5?=
 =?us-ascii?Q?ohxTu4oYFiF9stl8Dpaa1uVyhqpGbgI3Csi0OIGq+kKUDb1wXJoIDFOTbryp?=
 =?us-ascii?Q?6hqvjkhXC6ZY02s9KLcTVT7p2guHbjJs43t5ayl7+L0eJpTj+6dQSjDTZ4Sa?=
 =?us-ascii?Q?rXHqaJVwlrCl+sNl2PlL675c846bCNGpHoPcbNf2YBH7qGkKYP1ftgRZoxIP?=
 =?us-ascii?Q?Sw=3D=3D?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: U9mBLUupbzVo7PI6ZRq2tFuc//Z7/NCe/nNbFRJFo8GHnZe0maJ7BGeGY80CcRO6tE05BVjuwmqyJCl5CWJaveCSzPsqx0oyHjaSx4NaePJwXlKxMRH903+i64/OLr7G2tnXMb9BfmGR6AhBy0rm39ec9f3hgYT0u+HN/Nqe1ODyyT+LXRM+zcJhOdz1R6Ftumcg2qgKrNQHqXaTPgI4RFuUyInbtTVM/mWMif2EaWB7cuxZvg3oCgUVy12iQ4r/5jjB5at1DK93oiN5vEaAILboYVUPQYYKjYemGorCK0nFpl9TOqz31r+MR9EPEIBLD4KyKhU2A2WGQIqiwVCFkPROPIBzE99Mpy1AEGpiOPGhe3i0Z7Y4abbIYmxez3CCt6uhAaH/aEc18ZGWe6sE1J4aCb1PJC8j9dKkQQgtnS7Nkxj+tRrSPcCiyvPoe4IGa67ZTXwXVhkBOrw+GUgz9vt4bTjBrGUnEJapB82doVxyWEFsRiXvKgW1Sg8e6ndkRNVEOEPMOB9xsIDfly/yS9xA4frSTDOTyafmQFcRYoGEpMRhMc1aL6HNMJzgLy9wr2/eO3z7Ur8sHwVto61jHcnGb6gZA8E4IGC80dtq+H0=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 90961ad8-099a-4b61-fb95-08dd5046b56f
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Feb 2025 18:04:37.9172 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: B4BzxI/zVz0L/mZrcBui3regNusD332hFpC8IqUFZL0F6dveVJxE/CBgveeKAYMzZkUl0nsVSQbAiMyloUmx4Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR10MB5845
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-18_08,2025-02-18_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 adultscore=0
 phishscore=0 spamscore=0 suspectscore=0 mlxscore=0 bulkscore=0
 malwarescore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2501170000 definitions=main-2502180127
X-Proofpoint-ORIG-GUID: uLAr15TgfxVkhg_KjiX8zfbAoLBAqk2H
X-Proofpoint-GUID: uLAr15TgfxVkhg_KjiX8zfbAoLBAqk2H
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=0.001,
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

RnJvbTogTGlkb25nIENoZW4gPGxpZG9uZy5jaGVuQG9yYWNsZS5jb20+CgpXaGVuIHVzaW5nIGdy
dWJfbWFsbG9jKCkgb3IgZ3J1Yl96YWxsb2MoKSwgdGhlc2UgZnVuY3Rpb25zIGNhbiBmYWlsIGlm
CndlIGFyZSBvdXQgb2YgbWVtb3J5LiBBZnRlciBhbGxvY2F0aW5nIG1lbW9yeSB3ZSBzaG91bGQg
Y2hlY2sgaWYgdGhlc2UKZnVuY3Rpb25zIHJldHVybmVkIE5VTEwgYW5kIGhhbmRsZSB0aGlzIGVy
cm9yIGlmIHRoZXkgZGlkLgoKU2lnbmVkLW9mZi1ieTogTGlkb25nIENoZW4gPGxpZG9uZy5jaGVu
QG9yYWNsZS5jb20+ClJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFj
bGUuY29tPgotLS0KIGdydWItY29yZS9mcy96ZnMvemZzLmMgfCAyNiArKysrKysrKysrKysrKysr
KysrKysrKysrKwogMSBmaWxlIGNoYW5nZWQsIDI2IGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQg
YS9ncnViLWNvcmUvZnMvemZzL3pmcy5jIGIvZ3J1Yi1jb3JlL2ZzL3pmcy96ZnMuYwppbmRleCA0
NzQxMjJlZDIuLjZhOTY0OTc0ZiAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2ZzL3pmcy96ZnMuYwor
KysgYi9ncnViLWNvcmUvZnMvemZzL3pmcy5jCkBAIC02NTQsNiArNjU0LDggQEAgemZzX2ZldGNo
X252bGlzdCAoc3RydWN0IGdydWJfemZzX2RldmljZV9kZXNjICpkaXNrZGVzYywgY2hhciAqKm52
bGlzdCkKICAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQlVHLCAibWVtYmVyIGRyaXZl
IHVua25vd24iKTsKIAogICAqbnZsaXN0ID0gZ3J1Yl9tYWxsb2MgKFZERVZfUEhZU19TSVpFKTsK
KyAgaWYgKCEqbnZsaXN0KQorICAgIHJldHVybiBncnViX2Vycm5vOwogCiAgIC8qIFJlYWQgaW4g
dGhlIHZkZXYgbmFtZS12YWx1ZSBwYWlyIGxpc3QgKDExMkspLiAqLwogICBlcnIgPSBncnViX2Rp
c2tfcmVhZCAoZGlza2Rlc2MtPmRldi0+ZGlzaywgZGlza2Rlc2MtPnZkZXZfcGh5c19zZWN0b3Is
IDAsCkBAIC03NjUsNiArNzY3LDExIEBAIGZpbGxfdmRldl9pbmZvX3JlYWwgKHN0cnVjdCBncnVi
X3pmc19kYXRhICpkYXRhLAogCiAJICBmaWxsLT5jaGlsZHJlbiA9IGdydWJfY2FsbG9jIChmaWxs
LT5uX2NoaWxkcmVuLAogCQkJCQlzaXplb2YgKGZpbGwtPmNoaWxkcmVuWzBdKSk7CisJICBpZiAo
IWZpbGwtPmNoaWxkcmVuKQorCSAgICB7CisJICAgICAgZ3J1Yl9mcmVlICh0eXBlKTsKKwkgICAg
ICByZXR1cm4gZ3J1Yl9lcnJubzsKKwkgICAgfQogCX0KIAogICAgICAgZm9yIChpID0gMDsgaSA8
IG5lbG07IGkrKykKQEAgLTI0OTcsNiArMjUwNCwxMSBAQCBmemFwX2l0ZXJhdGUgKGRub2RlX2Vu
ZF90ICogemFwX2Rub2RlLCB6YXBfcGh5c190ICogemFwLAogCSAgICAgIHJldHVybiBncnViX2Vy
cm5vOwogCSAgICB9CiAJICBidWYgPSBncnViX21hbGxvYyAoc3opOworCSAgaWYgKCFidWYpCisJ
ICAgIHsKKwkgICAgICBncnViX2ZyZWUgKGwpOworCSAgICAgIHJldHVybiBncnViX2Vycm5vOwor
CSAgICB9CiAJICBpZiAoemFwX2xlYWZfYXJyYXlfZ2V0IChsLCBlbmRpYW4sIGJsa3NmdCwKIAkJ
CQkgIGdydWJfemZzX3RvX2NwdTE2IChsZS0+bGVfbmFtZV9jaHVuaywKIAkJCQkJCSAgICAgZW5k
aWFuKSwKQEAgLTI1MTIsNiArMjUyNCwxMiBAQCBmemFwX2l0ZXJhdGUgKGRub2RlX2VuZF90ICog
emFwX2Rub2RlLCB6YXBfcGh5c190ICogemFwLAogCSAgdmFsX2xlbmd0aCA9ICgoaW50KSBsZS0+
bGVfdmFsdWVfbGVuZ3RoCiAJCQkqIChpbnQpIGxlLT5sZV9pbnRfc2l6ZSk7CiAJICB2YWwgPSBn
cnViX21hbGxvYyAoZ3J1Yl96ZnNfdG9fY3B1MTYgKHZhbF9sZW5ndGgsIGVuZGlhbikpOworCSAg
aWYgKCF2YWwpCisJICAgIHsKKwkgICAgICBncnViX2ZyZWUgKGwpOworCSAgICAgIGdydWJfZnJl
ZSAoYnVmKTsKKwkgICAgICByZXR1cm4gZ3J1Yl9lcnJubzsKKwkgICAgfQogCSAgaWYgKHphcF9s
ZWFmX2FycmF5X2dldCAobCwgZW5kaWFuLCBibGtzZnQsCiAJCQkJICBncnViX3pmc190b19jcHUx
NiAobGUtPmxlX3ZhbHVlX2NodW5rLAogCQkJCQkJICAgICBlbmRpYW4pLApAQCAtMzc1NCw2ICsz
NzcyLDExIEBAIHpmc19tb3VudCAoZ3J1Yl9kZXZpY2VfdCBkZXYpCiAgIGRhdGEtPm5fZGV2aWNl
c19hbGxvY2F0ZWQgPSAxNjsKICAgZGF0YS0+ZGV2aWNlc19hdHRhY2hlZCA9IGdydWJfY2FsbG9j
IChkYXRhLT5uX2RldmljZXNfYWxsb2NhdGVkLAogCQkJCQlzaXplb2YgKGRhdGEtPmRldmljZXNf
YXR0YWNoZWRbMF0pKTsKKyAgaWYgKCFkYXRhLT5kZXZpY2VzX2F0dGFjaGVkKQorICAgIHsKKyAg
ICAgIGdydWJfZnJlZSAoZGF0YSk7CisgICAgICByZXR1cm4gTlVMTDsKKyAgICB9CiAgIGRhdGEt
Pm5fZGV2aWNlc19hdHRhY2hlZCA9IDA7CiAgIGVyciA9IHNjYW5fZGlzayAoZGV2LCBkYXRhLCAx
LCAmaW5zZXJ0ZWQpOwogICBpZiAoZXJyKQpAQCAtNDI5Miw2ICs0MzE1LDkgQEAgaXRlcmF0ZV96
YXBfc25hcCAoY29uc3QgY2hhciAqbmFtZSwgZ3J1Yl91aW50NjRfdCB2YWwsCiAgICAgcmV0dXJu
IGdydWJfZXJyb3IgKEdSVUJfRVJSX09VVF9PRl9SQU5HRSwgTl8oIm5hbWUgbGVuZ3RoIG92ZXJm
bG93IikpOwogCiAgIG5hbWUyID0gZ3J1Yl9tYWxsb2MgKHN6KTsKKyAgaWYgKCFuYW1lMikKKyAg
ICByZXR1cm4gZ3J1Yl9lcnJubzsKKwogICBuYW1lMlswXSA9ICdAJzsKICAgZ3J1Yl9tZW1jcHkg
KG5hbWUyICsgMSwgbmFtZSwgZ3J1Yl9zdHJsZW4gKG5hbWUpICsgMSk7CiAgIHJldCA9IGN0eC0+
aG9vayAobmFtZTIsICZpbmZvLCBjdHgtPmhvb2tfZGF0YSk7Ci0tIAoyLjExLjAKCgpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxp
bmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4v
bGlzdGluZm8vZ3J1Yi1kZXZlbAo=
