Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A72F4C021AA
	for <grub-devel@archiver.kernel.org>; Tue, 18 Feb 2025 18:04:16 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tkRwo-0005VY-E7; Tue, 18 Feb 2025 13:03:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRwS-0004Hs-99
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:03:32 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRwP-00058l-Mo
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:03:31 -0500
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51IGMXBC008497
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:03:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=AcsL6+ohVnv1HBtfCO
 g9OO/ALX88Y+VOO4QFtW+jTsg=; b=SUSC0S5xUJhyhj0/wbVOPqa87DoJI2LuLB
 UeIApiLuFfZq9eCi/7uCQXyiPQDfBaKNAq5HiKTl/YV/Uqpx0py0AYyHhZZyPhUA
 ZNm9muHAE5D192sdw5u70nCq2qmcbZKNFUOkvCnP98Fm0ABoTde0470qhAFx6GnJ
 aqTuRh4ZPA3F0FHjRykfYxyZ2XjCHxia1WFL/WE14JPLwhR9DJsReu2FKlLGuxEN
 6eGVy2Gsmcal9QSM2pzC3XZqwiHHg6rlskJxkMo+P1ICt3csag8WMAikDxo/F+Ii
 wuZ43cVHNDtxLMipKuAOqauOVchQR6ZqcILUpxmlUJRRfvRiVlgQ==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 44thh077xy-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:03:28 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 51IHfbne025026
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:03:27 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2040.outbound.protection.outlook.com [104.47.55.40])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 44thc9cmcb-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:03:27 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xX/c7oCxfFPU38iK1UtYEAh4sHLOJxwUn05quYmCuVQzjLsiYmr92KGyhCkA7OnoRaG/cYTjLJ3R3L1PDPX/rhFx16EAghgti5MjaJq2CCI15GSHAHZ5+ez+uLyHtcD15Vh5YzlgDvCJ+252TTwtv8A0H5VGocLNTHAfunlh+uNqMEoAUqyAxa0tk+IHmi0oopZT8HcU/A9T10DSfBE4ErICHj0MoL0Y/tKR3SIUi6XTQwm1p+Ora3WMxDhfvKXuIfEUE9iw/ALlMQ2EdRXHzNpMTbHw5JffIm12Jfu/Ts8dT44vZ8q3vNtKREJ+h7YLlyIRdcoi1s4knE3jxfMneg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AcsL6+ohVnv1HBtfCOg9OO/ALX88Y+VOO4QFtW+jTsg=;
 b=eXiyJdSIIS1oHwB85ZYpNPVPaIMie1Yh/Kvm7CtvjQHZRc6YM0vcPrEIZCnC9c+R5+jK17KYB5NRAcr+BrfcD6rqpgyoH4p84zXB830tEJkKetZgyblOIbiSXt37uV6Mxuwl+k+6AnAzFwfE+fGKDjR5le7tBIoER441hyuNg0Gr+7F6LW8lDXMzQsH0/rjxOmCsjXrWkRxPWOE1pgbYPnNkpeGz4oYkbwzDLctr+XJi4zKgiHOyFJXe7SEkYiyP1fv1ywC3q27JIm14+vWP4Ih/NOmT6Mo897WViK+q7k2Obhf/MRfH5UGUc7Nfxvv2ZHpP2yTildf/XEdrQzeFVw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AcsL6+ohVnv1HBtfCOg9OO/ALX88Y+VOO4QFtW+jTsg=;
 b=YxqLvABghiNJZv2BzumKbokqeHwm6niKF4EgOff9E5toHW3c3ftTJNdikRWVahpUN3WXkb1lfZHqP6uvux7EC5LJCOxv9Fxh/UK4shAY46LwUpAYiyNuOhgLFUNDruOqAdsddoaNEeGpEMTkf7gI1AHkxI72YzcmgSFi/KdnzpQ=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by SN7PR10MB6452.namprd10.prod.outlook.com (2603:10b6:806:2a3::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8445.16; Tue, 18 Feb
 2025 18:03:25 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8445.019; Tue, 18 Feb 2025
 18:03:25 +0000
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 37/73] commands/ls: Fix NULL dereference
Date: Tue, 18 Feb 2025 19:00:43 +0100
Message-Id: <20250218180119.16617-37-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
X-ClientProxiedBy: WA0P291CA0007.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1::11) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|SN7PR10MB6452:EE_
X-MS-Office365-Filtering-Correlation-Id: 699d7a16-2e17-4535-0781-08dd50468a06
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|376014|1800799024;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?Nq/BhF5V6c/kRDR3M6TTUTOw4Q2PMn034TZSe+IJu1Ets05ZhWe9Pjfz2NfM?=
 =?us-ascii?Q?oOtcYH1g35W3+p4imjfcf7ETD214OB7B5aQDlsD3t9rG4pUzPjVoB6IeSxUd?=
 =?us-ascii?Q?JNL3vdoYQOFk1GzolzCoYX+DIpznDqfavjWNj9czrgGfMYNddTjQaTrxrd6O?=
 =?us-ascii?Q?DWIcx9qRYZVVrATBCCxVGkBgsu/u3TEc5lMVwiUlfoy7pnVpaONgXG4PN+Zb?=
 =?us-ascii?Q?UeyuFis+KJgx3VWjS/XMuqM73RuLkE/b2VV5M8MzBqcOF3LKKJ529GaoAcFs?=
 =?us-ascii?Q?9Uo0DdvFwZwb48Dqcn3ni33LHxRvAcEmJh20BgPt52anFmWMg9uEuA+JJMlk?=
 =?us-ascii?Q?qOjTtqhgrJbwCEsD7O7jf6QJraap23A8+WavDZ29kFY+DO9/0okMjZ0fKa2P?=
 =?us-ascii?Q?F19EJlAONJBmJGeRa2wRZL07h+FtGh4z3cZcYMSKfZT3XjTPPE4RqYRNdJQw?=
 =?us-ascii?Q?Mtal8dSFZ80n5v6xcLRSt1aVLBRa6yD9mVNMWWWgNUWPeaA0exaVhWAnjHGk?=
 =?us-ascii?Q?s6LJNQ2VD0gbnoyVB5SwahoBtdymtlNZZ5RLt0yd3YgWi+8ot8FnBOFmdt96?=
 =?us-ascii?Q?mt0EtuQgv7SA1hImbvaxFhw5B0fKh1mVflZrTQekGwEljFnF1g2b6qqsAj4M?=
 =?us-ascii?Q?XTI2K+hw0t+WHPdxNO357vYXeizgneDua/MPzcXgwvgM+nno0w2dKwSP0/De?=
 =?us-ascii?Q?d1AC9eK8t9P9GXIrNJwbkSS27BDLfao38MoeP/4sy1YYrZSMa5gEWsZF2Isu?=
 =?us-ascii?Q?r3AyQ6w8dWjIEcbGonhsiqn1qbOfdiEzo4X/br/90n8dLjqRQvo34tRjN5LI?=
 =?us-ascii?Q?tUbsPzYFeZynYN+R/7Yqe58HN2g8UcrjHN4CYAMIw2CJ6VpC55/l0pXTr2VS?=
 =?us-ascii?Q?ve4laPG0+9fsjkW8RI32W32vyL3l4g9EMgkm337547ixJKOUC5QP/anCt4Bw?=
 =?us-ascii?Q?RP5Ld2YyEPOVd04v1lxogMgsK1KiLxBTIBJ/OyTUYZ5/WLtZULbevwE3iU2S?=
 =?us-ascii?Q?jEOTc4D9c4bYIjiFkf5uOC78ZE02t+28zMBZr6yugymcbJ+TcTKKd7dRDJGs?=
 =?us-ascii?Q?vs9vnkuRWcPYIqzCt83GAbBTtMcojmvvY1S8i1FAr3ZOKAgXB+THAsj5jyQj?=
 =?us-ascii?Q?Z+nQa1q34+GlePm0Wp8fwGK/UynwwhRJ98JbkjwYZ5FXDAaI4Kl4irSQsxrM?=
 =?us-ascii?Q?ecGXG/+ebRBz/QYubI12EiwD9moAJ9N7plgaqONQuwlY4m+dijnTxeeF7HlZ?=
 =?us-ascii?Q?L97kPYwnnb49N0qBh2nstTux5DQnbAQ0qFaPyKyrDvBR+AKVMjI8FtL0yTuj?=
 =?us-ascii?Q?ayUtfOH1E0xsUuPfXzdfgEF3XXkCnYkfCwicuMAppNNiozsdVHelLmLJivMt?=
 =?us-ascii?Q?jRkfdDFZFheaEcljuOXf1hgcTFp7?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?zaU2MNcKn5UXkUFGVBoM1FzkRvGmAEwH2bUtTxcbZKtNVu3hXPHDUXpRdPAX?=
 =?us-ascii?Q?X5w6Pom5Rm/AbbBLxOCxMIAMgOItccccVcEBgMqZKV8dMIgkw3GzcAl+G0rF?=
 =?us-ascii?Q?3sfY5FfWv5KKVwx1jQrewVqPOVvalJeA54EyFe8UAV9I3JEQGQOpPt58ulzz?=
 =?us-ascii?Q?l/esI75hTksEYLtvm05qYHZFCS+1MhN1Ww3kPQy87eZcvGKxCzJ+tsAoZFmW?=
 =?us-ascii?Q?+QfWiYrDtxGXYZXp9Z9ylSsVgcBgU6k6fM9Yyj/RpsiRNEtmN6heqGOpIYCS?=
 =?us-ascii?Q?ENb1Qz0eB5HVJ3tGxoPsSUX2EDJ/mLcb5MkiDJevKz9lt1BaDMouAZcEC6E1?=
 =?us-ascii?Q?iBAqYmoHL3Tm6PbNhlWkG8YAqoSPRB4o9rjthuXEDxrO4C/5UvfAEMCJdoKs?=
 =?us-ascii?Q?0G+eyiPkMjXDHekxmq6DMrP3cw6d7T2/IdKHTQiL+kLgtkaA2rPS6GiocjjF?=
 =?us-ascii?Q?BBpQagPfMhWJoFTWqL1RtyNqkjqPKckExGy/22mJ3F3UaMRaDo96+YkTdSYe?=
 =?us-ascii?Q?fqGbSdm6IJ7BbwYF5ibJIo8rG1HhVTiv2g7X3Qp1MF6kG4QKfAneIitAbes1?=
 =?us-ascii?Q?zTptTOkk2WTspQzioWq+nipVhKLjnKk3QPdL8G0vQnSP0uqeozv5wRAhTixT?=
 =?us-ascii?Q?bYdZMAm7nftUmZV5O6jiur/EK04Onj8Wpk4pnOlIOsgw4yL7sbV32jU21/GG?=
 =?us-ascii?Q?KqHoyiJhVTlnH6GQDh8lyIdbuYr6+ATPqSq4Mzzp15C4Xl+IlpfFFOWzZtlK?=
 =?us-ascii?Q?lF/LVjQ7Ft3zoVnkXBFzAjcmF2EJviD5DD2VDISVYz1sJLjMLkUsDYTzf0VF?=
 =?us-ascii?Q?LtbtMwhzRGt3Lw3V/eeV+/vji6mg8u/l0GnEPD9TACBgy59woBEFgUKX5sL3?=
 =?us-ascii?Q?i41Mo/MmrXsMq3zT1MfsUCtSnqBgEsaQZtVVbAwccmM53S1NCdgJR0N+Lkxh?=
 =?us-ascii?Q?wmcW0JHWOp+l1lrbW9nWzzx/MXrWfzy6I+sQKtKlHE+MnLJZqqoUM2uHXVwa?=
 =?us-ascii?Q?pxZZI8xHC9V9Y4QOC/pOYTiF1hADgfsEHggmNCM+BBDe8ar3JFxPqT9a+OV2?=
 =?us-ascii?Q?5xgvLIWOVwjZbi0nbSiG6wlap6yxJ/+KnA0VFTGsCjmwXrgBA/yKOZzv7a5i?=
 =?us-ascii?Q?FpORhQ5ejsOBj6jrg0uqAWRQ7jJkRezbPW93yRJJUUdf4hPYubUq9Lj/wNqu?=
 =?us-ascii?Q?s5XrdOoGcveCN3Ypt5e6hK0ZbOSdz9XCTQvulU9meFC8SDvxDYn+eCHk91Ig?=
 =?us-ascii?Q?6ZhaO4N9nKcKAAxzyxDgCGl/vY/Ep0JlC4w2BpY7OhLJfeS0hA+XiPI8kCNH?=
 =?us-ascii?Q?M5QFW6vWYAXU3PWQsP/kTh6kMqcZBNrGbhW2Yin6c7Kbs/v67dmyuQzdOKUK?=
 =?us-ascii?Q?f2Bai0TFwaXTWEeFtLLA9L8lbaJqt0jSqKLfvCgdyb5TvRhPIDx+t9eE13dx?=
 =?us-ascii?Q?nLDNpekEn3LYsenzQ7WuisFh7W0F18zemfI/g2HDcJFAuADQFKoIVVg2z16Q?=
 =?us-ascii?Q?0HsyClIiLS+/epApfIR54zK6P0ewB0xDH9RZIum9L2MsBudcnbixpTOsKGCx?=
 =?us-ascii?Q?Pcq8JUI+L+kW6vWdvm0qHg2hKqevVW4Rz+IA98d5KPHn+OBbPVJUZvepaLmG?=
 =?us-ascii?Q?nA=3D=3D?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: hQ+cSezpE9SHGou/+Re9W6xpLuxA3B2dXj2wKWT0RaIifIyjz1cu3caVjySwVH1ubVRsnIG/QYjcb5lPxvDuwGIckmY6obrFPrEEzkzEOKB1ar+IDqvn4N1+pGMqYjrVfCPS+ACNnAGZ/UDyRWWdNVivZvjcpi/rPIAFRJOAdzPxIKc7hGulrWlIMXusEwE2x6uHZEF6sUd75A1PmwjPEVvM9tUGnwqIr1sV3RS6ne9i1y/Mnl3IXb/I51QmBfoLhaemAKKYMc2UdzM//Hod2U5UfvSw8tmy8HB5JIuwOlRWkGT9yuIPoM2akavQ/VL3LqPgNWkVAYhu8Xd1D37S1q2DZL9ZdTDaWHI28q9G0F61vlVi+ebRzR5/ibnvs/20nvnS7Ax/R1gWYaCP5fgpCqpM5qmCN803E0JXTI0WlO/WK74PXnxtyM5H+BXBoEEEzWiN9JfGaIO3Uv+dGkymj992BCiQqFkZHxDI4TANHKpor/JBf5KPchELJAK09B1hTcMmTqCIaExGcDILlzC1R/oInqLk418MJZZLiFUvub1vM9hFzDgZeJc1e6K0LMANgCKhbJcuay0Bo182roaA4Z62ZYxTn/7FywWc7vG60Mc=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 699d7a16-2e17-4535-0781-08dd50468a06
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Feb 2025 18:03:25.0814 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: k2KTVtmFH8NVplobj9nQgNIHoGFMae38Uc2XSVLGtYn5k3t9sQQisU7RcXSRRaxhBagRuqlPA5GgP1ea4WsSkA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR10MB6452
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-18_08,2025-02-18_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 adultscore=0 spamscore=0
 mlxlogscore=999 phishscore=0 bulkscore=0 suspectscore=0 mlxscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2501170000
 definitions=main-2502180127
X-Proofpoint-ORIG-GUID: Z-Rix6XbyZlMSuFxHUJfDQDWWCjGmR71
X-Proofpoint-GUID: Z-Rix6XbyZlMSuFxHUJfDQDWWCjGmR71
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

RnJvbTogQiBIb3JuIDxiQGhvcm4udWs+CgpUaGUgZ3J1Yl9zdHJyY2hyKCkgbWF5IHJldHVybiBO
VUxMIHdoZW4gdGhlIGRpcm5hbWUgZG8gbm90IGNvbnRhaW4gIi8iLgpUaGlzIGNhbiBoYXBwZW4g
b24gYnJva2VuIGZpbGVzeXN0ZW1zLgoKUmVwb3J0ZWQtYnk6IEIgSG9ybiA8YkBob3JuLnVrPgpT
aWduZWQtb2ZmLWJ5OiBCIEhvcm4gPGJAaG9ybi51az4KUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBl
ciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+Ci0tLQogZ3J1Yi1jb3JlL2NvbW1hbmRzL2xzLmMg
fCA2ICsrKysrLQogMSBmaWxlIGNoYW5nZWQsIDUgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigt
KQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9jb21tYW5kcy9scy5jIGIvZ3J1Yi1jb3JlL2NvbW1h
bmRzL2xzLmMKaW5kZXggNmExYzdmNWQzLi5mNjYwOTQ2YTIgMTAwNjQ0Ci0tLSBhL2dydWItY29y
ZS9jb21tYW5kcy9scy5jCisrKyBiL2dydWItY29yZS9jb21tYW5kcy9scy5jCkBAIC0yNDEsNyAr
MjQxLDExIEBAIGdydWJfbHNfbGlzdF9maWxlcyAoY2hhciAqZGlybmFtZSwgaW50IGxvbmdsaXN0
LCBpbnQgYWxsLCBpbnQgaHVtYW4pCiAKIAkgIGdydWJfZmlsZV9jbG9zZSAoZmlsZSk7CiAKLQkg
IHAgPSBncnViX3N0cnJjaHIgKGRpcm5hbWUsICcvJykgKyAxOworCSAgcCA9IGdydWJfc3RycmNo
ciAoZGlybmFtZSwgJy8nKTsKKwkgIGlmIChwID09IE5VTEwpCisJICAgIGdvdG8gZmFpbDsKKwkg
ICsrcDsKKwogCSAgY3R4LmRpcm5hbWUgPSBncnViX3N0cm5kdXAgKGRpcm5hbWUsIHAgLSBkaXJu
YW1lKTsKIAkgIGlmIChjdHguZGlybmFtZSA9PSBOVUxMKQogCSAgICBnb3RvIGZhaWw7Ci0tIAoy
LjExLjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpH
cnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5n
bnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
