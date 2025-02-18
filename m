Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BC78FC021AA
	for <grub-devel@archiver.kernel.org>; Tue, 18 Feb 2025 18:05:37 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tkRyG-0003Xp-NQ; Tue, 18 Feb 2025 13:05:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRy0-0002pM-2V
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:05:09 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRxy-0005Y3-5m
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:05:07 -0500
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51IGMXBU008497
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:04:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=0CJHFI20Inx2vIZ6dk
 +KBrUeGukLfGtpWiMbTkR26PA=; b=fRyu7Ou9enerugP0IKI2LfOHaF2LUbn8fa
 ZGPxdC18Z2OBEqpVAtwr9sp2TsIM9WP2pdt36gukvfQqREyvSNqolTsuwxBt/NCV
 WV1IdmfOAHNuPw40KMHc5DNspvcZD4UjsvF8EDYOaGmsSucLjDKHpPTHw6P8UyGi
 6BydtZ62TLAGW5VKGb4QnPNy8BlHFhsdSbjO54QjgO0oKp/GB8NYLD2bNd3UAtKa
 DukOIWHTaO4qtXMvILzy8UBl9nS1Tky+Q4asVy5p9xkzUjV7nWQha5bhsF9LW7IT
 kqijUWwwRMA3Fj0Gpq1pxLjk7dAgrHcWnItjq5RsROJXCqZakdaQ==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 44thh0782u-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:04:54 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 51IHpvXO038873
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:04:53 GMT
Received: from nam12-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam12lp2049.outbound.protection.outlook.com [104.47.66.49])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 44thcanmas-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:04:53 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=P6AQ3sGvFvZ/bq0XTYvoqN1+kz0Q18EeT7Ae4M1+cSlNF5gjcKT66kqim7BtbBcG+Q+Y/J2ALtaTX9VI0w3FOG84Cn/pq0SIsKlEBIDV/JkkrBtIMU+EPKWgSn46sZRc7GGPotdWQvP6IaJoLdXnnku/40nqYi5qxhTN9roQACFG8mGx6omnJhMFpkgXXkt6p/QpepsLIl5C2uqlt6+VscrFvpmQnvC5Y1OgfLAvAMijBKk1CwpjsFqQK8uBaET6Gf3Xcb6hI8l1JPOD9KHbks6NbWaLmeLmzsgOTOuredO+yvLJcpP5KtBcoNeV6yJCf6dlg+DeKAKge7EZ2Psj9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0CJHFI20Inx2vIZ6dk+KBrUeGukLfGtpWiMbTkR26PA=;
 b=tLRSDGjsRxeRDTGOUcTE874yI4sJsb8u97R2SCm/FeXW8mfFzedV+kbRCMKV2aOm7n6YGR1sSM0UXAumw/ioXwzOERR8n+GNR6FLNTNEYS36NIuntgmdlE5hHU2pr6Z6nP+jwRBKtkHZ2+In//jHiKt09u0tQ6D44MswEuE4YGZO2jgzBGPWyiJdKwgdEo9/Pa8Y3sirudMBGr78G7FNllzNyrJqie42sd2ZX9NHP2yiJi2mFYMjuE/yrHgtg//+7YC/padeDhP5QYkNgKHwedbBeVmppNa4EQW59H20c1opalUevZku9tn+xSd/kKB/aGJKdrreh0avVA4KHImKhA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0CJHFI20Inx2vIZ6dk+KBrUeGukLfGtpWiMbTkR26PA=;
 b=LmeckHehB2DE9JHbgh7Py3fuSxwgObyVZAI9Ot/SM0Um2XQbku5MEecooBjcrmMXP3LTrSuSntGOq/KDCGvtNG+keh8QPgjif31m5oj58tXOhmrJbb4MUxLiQfMsPckflzQmDSCsdK4n6qB7BmZmXFTz8VepPdevBwSWQ1pL7Oo=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by PH0PR10MB5845.namprd10.prod.outlook.com (2603:10b6:510:14b::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8445.16; Tue, 18 Feb
 2025 18:04:48 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8445.019; Tue, 18 Feb 2025
 18:04:47 +0000
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 62/73] net: Prevent overflows when allocating memory
 for arrays
Date: Tue, 18 Feb 2025 19:01:08 +0100
Message-Id: <20250218180119.16617-62-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
X-ClientProxiedBy: WA1P291CA0004.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:19::15) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|PH0PR10MB5845:EE_
X-MS-Office365-Filtering-Correlation-Id: 97e61c1e-d6e5-4d31-011a-08dd5046bb24
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?/Fh3Tv7Eul7MKs2OMP+gRKxyt+OB5di0iFF/02dn55+muGfRdbnX98wkdyds?=
 =?us-ascii?Q?2Za2LYcT8T8HcgIrgAY7Dc3JQG+QNFBdZ1Sp8xq26cvJezZoiAR9i6s2+qqE?=
 =?us-ascii?Q?XH9Fu8B/g0P8vZK9az9ZHobbgrnlznr2sUXO+dw7/AFOXXV6N5bH+mfTz8aK?=
 =?us-ascii?Q?LETkqWN5scchIBuh6hJOx2CDZyrSGcHRNxXnkOzZDDk6Ov8htidAj7ep6E07?=
 =?us-ascii?Q?JXN57hdlrbSQQlvFETMnrPYpGvmyPevlDAOuX4qNUL4F/1YWUMc6FYdqE6se?=
 =?us-ascii?Q?p0GKs2aL8FdU81o/FREOUHJQsC4rNkIXBUNRjsFivgLGucHdFnG8Fer7f0Kf?=
 =?us-ascii?Q?FGb+4mRG5ewl66IF8EmPAen7Rf1Duo7tPuTZjDzfRXh+Ep9PJTjzWhVyeKWD?=
 =?us-ascii?Q?DcUaA9Y4hCBTHoMQgm7Gu33U6dVZHB1RiT+qUhSsNG3AMM3zfMWuEXh3Hjbh?=
 =?us-ascii?Q?vAGDZgb8ZgJoMQ1iSfQbsTiz1nF2DNsi3IV/9BVhVn2JRc88JaRjo9niOF6+?=
 =?us-ascii?Q?0xYB0JRk1Wf3EY1Yp2gJUAMMSmRHoFXFq/8aPhxmfJiT0RwpdTCr1DDjWpGl?=
 =?us-ascii?Q?9XOH4VaS4H6KeoiZog8oBs7HdPKRoUdLa4w6wY5jTBAyMcTrlK4Zrzb9V42Q?=
 =?us-ascii?Q?b6FBLr9670SeGlKijgbdcHylsWfZJlotW7DqPXihLtMhh+/9QoJogFCHpaXE?=
 =?us-ascii?Q?cBrxj8w/AI9PH9YRgjVlEUcjZvzEKdYpi7LDen2bq1HzL48vxMbIAvsG1j3u?=
 =?us-ascii?Q?mZgp2CsYkL1eTQt0nKCGcnFt5LzSLJ5d21oYG8JjVkltR3f7YZ8pAmy/XOUr?=
 =?us-ascii?Q?oryDmvrp9B2QLK1dtGTafQhX+rCDwHAZrgKtftgwP2hZSdFinhGEaAnvJARM?=
 =?us-ascii?Q?H52XHut/kDKk3FUJcUH9bKAFOY7tx0W4QKrQLuQIzY3NBDeoH4Zrot2724ne?=
 =?us-ascii?Q?4Auaa2Ue4znpIWXMQoPGE1Rv/C8Fq8cXRq/tc5GQPIew3lGFbVTx5RcGl3Ws?=
 =?us-ascii?Q?BhvAXeP8Bm+sXmAOe48yiUzeN+8/HWgYrNoueUdDvM/Pxny+IfSnDQerIjow?=
 =?us-ascii?Q?+N67LkO7SENFd8jr24xuUtmWSf2vSdgUwD+f0v25aUK2DACppPS5jFyeC1Nu?=
 =?us-ascii?Q?5SnI3IZOzZj3GxnRBh0B3xfIHGtxKGFAsCg/wLJvC918R4GJO2JONT8BksvR?=
 =?us-ascii?Q?Ojmg2VbIDTlCWR4+a5WBLTd9M3SZ8oLYUBjDbApDOTDy2BJxRduopF24Gncd?=
 =?us-ascii?Q?xmqa+3jo5Rx1GEjGkK0qOtdCaIIg9zkkyZIeLZ5XOrQvIOGfTdd95zM/Bo18?=
 =?us-ascii?Q?X+EoBRxV6vqdHZx6wXjm5MoOsPub+4hRtTHRbDKwA8tQ9vJpPL8DNHPpKlWS?=
 =?us-ascii?Q?pSVavRtVYiIsaJcvumTB06RzT59g?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?0AJqvbtZ9nM9bUw0uSFYMF/Ry3wyBB+fxJPJ80y6o19q9myuGn3hyyAUtO7y?=
 =?us-ascii?Q?YSpP0ItN4HsX6vz8HXCovpXTl5q5shW/AW/BRE8BD4IPXbz0MLOdPC3wk+nC?=
 =?us-ascii?Q?pc3I9dSp6rsmrEag2GsdfdRQMJ1+ORhhDVns/HRQ1p5PBtur1+YT9lKkWt8V?=
 =?us-ascii?Q?ldUeuB5nSpBnocTIsXBL050r4DTUXh0WU3WTrqfPGaMAPFlV0oh8E1KqN3ll?=
 =?us-ascii?Q?5JgmPE9SgwtbShnfY58cuw5qdyudRXcnnmVL7kbz6ePr7TzV3C/Isf+MxblD?=
 =?us-ascii?Q?Bjv09yQQMw8BuZfIWobOSjmmsyswu+3IhLzosgVNqaW7Qqirv4gH+lwIlAYj?=
 =?us-ascii?Q?fv0h1vBQVpsPCe/tgGIoRKMn1m0tpJoz5nBQAZwGsuu3Ts/bR3yLMm3ZPW6t?=
 =?us-ascii?Q?czOeBWVkHeZgC7amibP/F90EPQvh8/z99Ispxx+4FTWWFpuMN4VHcu+tse2M?=
 =?us-ascii?Q?vw3y8pDiHOqz3EM2vLCzi690bTK7xAMJ/E/3IsW4munw7K9aXd39NvSd+nOw?=
 =?us-ascii?Q?BTJQFlCj7wF8TcRuTEKijckNqMbls8iupEGmXvVtJj/d/rKh0nRwhKQV5e65?=
 =?us-ascii?Q?m06ksqxx1/RYPeiHHd+/heWEGbX34abzz9pgWCSwO48LZGTW+RJMzBPxUrMk?=
 =?us-ascii?Q?ZTE90g5EZL+pQOdmcF/rNwUsoMstAKBa+Ovqu2wBXHKb0uJ/yuip9LPuZE4E?=
 =?us-ascii?Q?wp2kImVRHseagxDSjyT+wv3Xz6prSgIjcPhenvuYmMsu7x71pLHxtlT7A5qs?=
 =?us-ascii?Q?15j38NjU3f6b3Z0ZyPX9GcrKccAP3j/h2sj+SEBq/Xtvwv4yDZc7Y2LDktCs?=
 =?us-ascii?Q?bbrra0CrVsfkv7bzn50bXZqs1/H47r1o5vbOwc0PSzDI51l+pOorbQaWVmqX?=
 =?us-ascii?Q?K2wO6IwCKTMS6SLCd/3kkmTIApf7vsNqYTSTrTin1bXfmP1gg7Z4H6ZvhFcy?=
 =?us-ascii?Q?S0L9Isg2yPAze+B9p/bRCChhs4/Zq+3jAZs1DrpsKa60BECfwdDhAP99wrXF?=
 =?us-ascii?Q?3bYVuD8/ecGSvMVdPwTnpijggrEZersJsygKyFlAtn1icXX19vSE1HxC3Gtr?=
 =?us-ascii?Q?RDIiYLXS1S2drjBQsh5t7BYA1GiS83iMGbrpF6zJY4mHQNcuUDxYZxl92KRo?=
 =?us-ascii?Q?cowzaIb5vqFKYZTqGRN6AraAXSjk7NvhLSm5BbQd3SfyGuizgLKw1GwsVaBH?=
 =?us-ascii?Q?29Pa2XXDP43UNaOZBlkl1698NYJbfLu6CqtBQpHOvvQMHt27FaGZKWYTScMe?=
 =?us-ascii?Q?RFNXH2c8vo+jAoW9m1EpwEDYtc4Anea6Ow/dBCwITXri2LLpfA6V+t8KPmp+?=
 =?us-ascii?Q?4yREvukN4rOhZH1FMKI3Kvg7MLSgKxW/Kbx2hedHx4uLmcDZrOUfqEWsIdOQ?=
 =?us-ascii?Q?tUpDoXKhyL1mFDYt0E7dRQOKV+UPoKufbO/E49mzYBM4Rn6rxhdLIWrCWiFV?=
 =?us-ascii?Q?cBzE4OX035JzRvaw2D9q/x439/9dVLCNuRvFvrTpm38xd36WqgQ6B0+u44J2?=
 =?us-ascii?Q?S5ccccpKTwDTf/6o9nu44Rgx0tbT86BMDC017v3omzW22nm4Z8OKpXgGAtaP?=
 =?us-ascii?Q?2PctnGRWbAZ1IQL2EQi/E5/W8lESeg7qqBpxQSWY5HxejQ+MDqulXTDbPlDR?=
 =?us-ascii?Q?tA=3D=3D?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: g6x1IPLhjO4mPNcS2+aAf9EhYPqQZ6mZa3bLdH1ww5xMX1pD7ODi1cvfxVFDOcLxlaf2U6JVA4B8agkU0fw5L/7f+uwtKPlr6e7NWfLSLmjbRjEZBWNyY8zM3Ls/v8QpVmxqDS0LWgc3oVuGSqePHnkjqrl0hAkgDUZ2ZhgCUHHkFxVZljehF9YRZV0KNHvDjSygOXs67aJ4MGkZBjsyX0FSQjvawangwZuMssqzbuFkLEfaLk9znTIKICNKcioUyqNyn1znoB0hlBCX2S8EJrIeMqRar2CzmRJKN4N2/z2dTr+0czHYHrwmiumMuvP++Vj2OkeeS/z+Ycfwi2TlSf5vjvON6I3ysmhylYpLYXYB5qTHSJPGuThBg3lh1xuqmacNNvraqM24QZjuUe6jf1ewpI78o888KeEZAWqauudWbNFJTttqJuyoBly6JS3QX+mDkEbtiQXexw1N6OsdKY52S6q7rvGyaBDH8FA6YG8xQW+tdFcL+EXfgXUh3f5c4d04e+qM+6gGeeeVF0Rt9H195v/Oxam5J6PVFEJZNV7yoK1RarBrKUqbbGTRpclgpbHuKKlSfP/oNOPk1GF8laX12buWPeFeMuPpWEru/Yg=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 97e61c1e-d6e5-4d31-011a-08dd5046bb24
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Feb 2025 18:04:47.4824 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: usMnGi1tKr46b6lELjrIunw6DGsMFVILSjK9EYijeCAQittmNpYX/hjgWdSgNkaBL0hecAgpjbgEW6gAu1GHFg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR10MB5845
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-18_08,2025-02-18_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 mlxlogscore=855
 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0 spamscore=0
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2501170000 definitions=main-2502180127
X-Proofpoint-ORIG-GUID: xC4XpRUvftfi_wf999Y-PS8S5enFtTOG
X-Proofpoint-GUID: xC4XpRUvftfi_wf999Y-PS8S5enFtTOG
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

RnJvbTogTGlkb25nIENoZW4gPGxpZG9uZy5jaGVuQG9yYWNsZS5jb20+CgpVc2UgZ3J1Yl9jYWxs
b2MoKSB3aGVuIGFsbG9jYXRpbmcgbWVtb3J5IGZvciBhcnJheXMgdG8gZW5zdXJlIHByb3Blcgpv
dmVyZmxvdyBjaGVja3MgYXJlIGluIHBsYWNlLgoKU2lnbmVkLW9mZi1ieTogTGlkb25nIENoZW4g
PGxpZG9uZy5jaGVuQG9yYWNsZS5jb20+ClJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmll
bC5raXBlckBvcmFjbGUuY29tPgotLS0KIGdydWItY29yZS9uZXQvZG5zLmMgfCA0ICsrLS0KIGdy
dWItY29yZS9uZXQvbmV0LmMgfCA0ICsrLS0KIDIgZmlsZXMgY2hhbmdlZCwgNCBpbnNlcnRpb25z
KCspLCA0IGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9uZXQvZG5zLmMgYi9n
cnViLWNvcmUvbmV0L2Rucy5jCmluZGV4IDM5YjBjNDZjZi4uZjIwY2Q2ZjgzIDEwMDY0NAotLS0g
YS9ncnViLWNvcmUvbmV0L2Rucy5jCisrKyBiL2dydWItY29yZS9uZXQvZG5zLmMKQEAgLTQ3MCw4
ICs0NzAsOCBAQCBncnViX25ldF9kbnNfbG9va3VwIChjb25zdCBjaGFyICpuYW1lLAogCSAgJiYg
Z3J1Yl9nZXRfdGltZV9tcyAoKSA8IGRuc19jYWNoZVtoXS5saW1pdF90aW1lKQogCXsKIAkgIGdy
dWJfZHByaW50ZiAoImRucyIsICJyZXRyaWV2ZWQgZnJvbSBjYWNoZVxuIik7Ci0JICAqYWRkcmVz
c2VzID0gZ3J1Yl9tYWxsb2MgKGRuc19jYWNoZVtoXS5uYWRkcmVzc2VzCi0JCQkJICAgICogc2l6
ZW9mICgoKmFkZHJlc3NlcylbMF0pKTsKKwkgICphZGRyZXNzZXMgPSBncnViX2NhbGxvYyAoZG5z
X2NhY2hlW2hdLm5hZGRyZXNzZXMsCisJCQkJICAgIHNpemVvZiAoKCphZGRyZXNzZXMpWzBdKSk7
CiAJICBpZiAoISphZGRyZXNzZXMpCiAJICAgIHJldHVybiBncnViX2Vycm5vOwogCSAgKm5hZGRy
ZXNzZXMgPSBkbnNfY2FjaGVbaF0ubmFkZHJlc3NlczsKZGlmZiAtLWdpdCBhL2dydWItY29yZS9u
ZXQvbmV0LmMgYi9ncnViLWNvcmUvbmV0L25ldC5jCmluZGV4IDNjYTdlMDc5Ni4uMWFiZGMwOTdm
IDEwMDY0NAotLS0gYS9ncnViLWNvcmUvbmV0L25ldC5jCisrKyBiL2dydWItY29yZS9uZXQvbmV0
LmMKQEAgLTg4LDggKzg4LDggQEAgZ3J1Yl9uZXRfbGlua19sYXllcl9hZGRfYWRkcmVzcyAoc3Ry
dWN0IGdydWJfbmV0X2NhcmQgKmNhcmQsCiAgIC8qIEFkZCBzZW5kZXIgdG8gY2FjaGUgdGFibGUu
ICAqLwogICBpZiAoY2FyZC0+bGlua19sYXllcl90YWJsZSA9PSBOVUxMKQogICAgIHsKLSAgICAg
IGNhcmQtPmxpbmtfbGF5ZXJfdGFibGUgPSBncnViX3phbGxvYyAoTElOS19MQVlFUl9DQUNIRV9T
SVpFCi0JCQkJCSAgICAqIHNpemVvZiAoY2FyZC0+bGlua19sYXllcl90YWJsZVswXSkpOworICAg
ICAgY2FyZC0+bGlua19sYXllcl90YWJsZSA9IGdydWJfY2FsbG9jIChMSU5LX0xBWUVSX0NBQ0hF
X1NJWkUsCisJCQkJCSAgICBzaXplb2YgKGNhcmQtPmxpbmtfbGF5ZXJfdGFibGVbMF0pKTsKICAg
ICAgIGlmIChjYXJkLT5saW5rX2xheWVyX3RhYmxlID09IE5VTEwpCiAJcmV0dXJuOwogICAgIH0K
LS0gCjIuMTEuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xp
c3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
