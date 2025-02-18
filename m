Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3C110C021AA
	for <grub-devel@archiver.kernel.org>; Tue, 18 Feb 2025 18:04:40 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tkRvO-0000rH-N8; Tue, 18 Feb 2025 13:02:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRvN-0000mA-5u
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:02:25 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRvL-0004xg-85
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:02:24 -0500
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51IGMXGA010309
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:02:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=Qqh0no/T0MUXt81HOU
 ikJ5PQine6XF9oYMM++oIQE3s=; b=cCbYgYJq1HQriBSENR4tM/3sw+W3Z1Iv6V
 /jnMSeZPvo07CZdXP986QkpUrPXtpsG7U1CO7pWOtY5Vho0mTFiqMk2MBiGoPtEp
 BGQzyCgoBgFrA6VHc1P2RiAR8lHCb+ZaNvEb27jHs/VlJzFA2+tKaiUZjhYEx64N
 8mqjIG6LwzicHJ2/RwvTx+sDa0mCiyQRHd4eAwTRTu4v2z+6mOqreCwSAJUlcsFE
 rG7F4oyqSCeLvQse2tV8vmfSWtDEcinOWnl2O4/zvVt7LIWycr8XG/ASsDUpGEpq
 Ne1/zDqPrRhuSEaCi7zkYpPqWrFTa8CdYSUcQluF711dz8IYGWzg==
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 44tjhsf7f9-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:02:22 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 51IHLLfj030638
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:02:21 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2044.outbound.protection.outlook.com [104.47.55.44])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 44thc95vbr-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:02:21 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OOCPabEKt05mPod1nqN7JMJ6xYYvHUxNoZOvrGpMB9r4lY9weiVPJgeDKN36iXfcTf1oZz2Y6lW33aCriXZKMSXM6R0uAhhNs7+2uJZPjTOwQhHRyy4qQ2w8xN1DR1aHaWbX77hb9UQeuF+K8zJK6vdup+VoZEJ39nk9bjgazo54K0+LOoGbcbPtDXnGc1kLLJhGagh2kAG6vnkNpiepyOSErHg1KR2nYEq0YCWjxAS35mT7YlFeiQoLBm7ic6zRtWGW5nHZsuDF5h267xa9TJYDYcg7wtbdNx+wlPS73j3HAPiO0mXOCUiiTeSDe2R5vDP9MunD2JUHYw6ikN4aFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Qqh0no/T0MUXt81HOUikJ5PQine6XF9oYMM++oIQE3s=;
 b=WcIZAQwEiiRyyNMm2WTD5OmfXTSgccDfmCSClOk6R8wysd2vnY7U77iudjCVVLkUu8Yms7pTf9WVeqgPtjwe5p+Gf4vNIjdX2qWLl6syfmPRJE3z3uh/X46Foi8GTrdUHwL4DS28qjpOyp9mOcxZ+JgkVF8bv0NRS8ywd29+OqUjRO0rt6WjzKza03SbfbjPC56WvdkvHpogrm3FYrXIdM/ZgQO6cU+uxofNljVH+I8BQhfqbU/8EkmjwP3sJ7V5LaACAea2EI9sEfnCgEq+xy3gz+OwZ2xefCZg75uvQN3dshapDRx7fDYcu/rTSN/H5w4L8xuHXUFsMoev454MTQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Qqh0no/T0MUXt81HOUikJ5PQine6XF9oYMM++oIQE3s=;
 b=mSvgBYkGrQOQeJSc0XK+8vUFTXrr4v1VGJFo67R8r03krhGq5nlpU6SyEfKXlfwZP4AbDLtgHd/IgBCacxkN1nxv3fPCXdbmib+QphFPRh/0JEkrieIGTK/Lc9SkoMi9o45MzRPFerg6ZNtPeG9Qldt0tXehiCRyENg5LOWUUN4=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by IA1PR10MB6267.namprd10.prod.outlook.com (2603:10b6:208:3a1::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8445.16; Tue, 18 Feb
 2025 18:02:17 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8445.019; Tue, 18 Feb 2025
 18:02:17 +0000
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 17/73] fs/ntfs: Use a helper function to access
 attributes
Date: Tue, 18 Feb 2025 19:00:23 +0100
Message-Id: <20250218180119.16617-17-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
X-ClientProxiedBy: WA2P291CA0027.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1f::18) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|IA1PR10MB6267:EE_
X-MS-Office365-Filtering-Correlation-Id: 92ac8d46-6b5b-461e-f4e8-08dd504661de
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?if1tB5WFGVNQkwr+tPCuSy05l4pb3YXRs4UIv4cHeuHMybkzxqHTSR6/idtD?=
 =?us-ascii?Q?gde7jBXn4A/IhittjVXUWE3/991S9kEDISRvjBPkkzfEdgeBoN6ujzBXdHup?=
 =?us-ascii?Q?t2qpyx3rqqIPYnhRoo+9LpwKlMfxV365kQIhcntKNrmJAyjQ/rSvhPCAKiyc?=
 =?us-ascii?Q?UCNUCcARXns/QFQH0zOqxP1yypnlw3t7S3VocSkxQMCTeMVMIF1O3uvGwBIB?=
 =?us-ascii?Q?XIg6ZUlJwcTrVbYCoJ9A77q9CUs5mT10qAzaosGEIFbJ7x/xgYYdad/IMCcF?=
 =?us-ascii?Q?IXMN9jcYDI7xvFqTVDC0uyfa39mh3pgi1Dg1ko+RPqql9t/JJB1jpsXv0jhq?=
 =?us-ascii?Q?i8/tsLDmbOEFYu2zidkiVw4hVkEsHPvQDyDffj3u2tv9KDfFhodQrDKpL4X6?=
 =?us-ascii?Q?Yluk18pIHczcZCR0kQ4qAEIXdAXTk0xjYNjbifx0QqOA2WPH7p+RGnM1M89i?=
 =?us-ascii?Q?lxZ4O/oqp7EdI8eCc1Caui3G309H53Luz82j6oKr1JsZELRcM0kXDT/ak+B1?=
 =?us-ascii?Q?CJTLEkExQvWUp0AX1CR9ecZe17Kjo9cg+hNZpBoLAmBjlLcD4XbOOGrVpddJ?=
 =?us-ascii?Q?UPrrrDuWlLq3oFt+ArLlrJZO5Ua0QEPD75YI64z1okPMlfvg2p1ETDbT82Zn?=
 =?us-ascii?Q?H5gGwPNrPHAN3q6TaTHjXhN6LWuJLAoPZx3Hht2MUDQ9JW2gJ9bmxZDrfDG9?=
 =?us-ascii?Q?tsI6pKJIylszRXSJodd8195BRMHrO7zmjQPQMxKiTfW/Y2FRajLsQh99yXuX?=
 =?us-ascii?Q?zw79puo/65ok0uR71Go2UgYpjNmlBcuUu46wWhvlmIF0DkhZPJEoHCX73ZyN?=
 =?us-ascii?Q?uABVeLMniagstQiykC7wC3mJTm4lWkkGg/vlo8cPaKKMD8iJx3njOaEA7ZRz?=
 =?us-ascii?Q?Y95EtywvJPKhtK33U+m7ip3PhK+toHQXTSaxUrU32lmq9L6rXFSKzCs+PbvD?=
 =?us-ascii?Q?twF1b+/L+ZluhapYipGabdx1Vbi4TwwkI6speEofWBAaX3cvARJS9rF80bZ8?=
 =?us-ascii?Q?Ef4laOVvuiF8GQN/cdmg1WcDzHsZjitQ1BezJDeGUfpOY9xImUXI3PcZBtcK?=
 =?us-ascii?Q?PEu43H8wDlUeCv5+vFIh4fppvAU9glwq1aEKZ4P+DAZGrVZ9zwMbM6AGzKd3?=
 =?us-ascii?Q?0k9nYK+xIwWav+66/8O2ssiZf1Z40x81pJEk/1qN7RfGmo2FDRjwfefczoYp?=
 =?us-ascii?Q?YCe3fZVMB6SczqJ3UDg7SdvgUZkvyYqnibpTwB2UjEAJljJC3Ty4KsR4Dp/6?=
 =?us-ascii?Q?lSazihlkZEwafwzv6STm5DfCfX3evpEj00QcgUEYVFNS4sE7+4TW3XM6V9bd?=
 =?us-ascii?Q?lvolCwf3atO0iLx/QjRmspXnfMy0sKBiNJzXoyCwdXWeC5E4lZm4Q62xX6Tb?=
 =?us-ascii?Q?uUzxCRZb1qgKBTWeA8AvhUlcX/t1?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?awkL38oc2MEcrpN0LBgARD6o8fWIP/LIchI4E3PS48raZhLI/fSrR4Z6gblp?=
 =?us-ascii?Q?GQE66c4e4zEgrkKS2mrthUnTkMVyT33olDKGP07AFCHA+XAOZdDPCSjIEGlT?=
 =?us-ascii?Q?dygr5SB0fF9PmcqoD4YaQLfhHm03P/JNPJtXnp9RXIUdHA9Jw+eXxS6SpxDO?=
 =?us-ascii?Q?DstNGpdIr9hnQBoWV5m0IsaoJeNAvXBTV+WPLWPVtjYkzv6zTre3oZVR7SaU?=
 =?us-ascii?Q?m3lSPJt58ND6alzTObi2X3neuxve1s4Vp0C57Baa8K/B4YhC5pVM+G+mcqkr?=
 =?us-ascii?Q?Pnvj6oqguh11nBqy6sd8qEfqa7A5gaebGxoMQawDhrw5C6tyo9UfUX1+1/fc?=
 =?us-ascii?Q?0QayOQ6JADT2u62hkkkWEJofDSvx3v6MZZ1hdF7T9RnGYPp1RtJK+2lqiSqp?=
 =?us-ascii?Q?YqYVDqRN2hIaILGGci0x4TsVQziIFEnLnjNZZGEmJSb5Ga4JTFKUL8H7cTbe?=
 =?us-ascii?Q?OC3BBaBouRDIJGUXSbw0D5fSAz20tjT4M54hd6iDTotYQ2mzpGQTL9iAG/SH?=
 =?us-ascii?Q?pZCXR+wwHQRbnCLyui6Q6JT2wgkyeCl7Vz6pCFFqTKz6bcDKA3qIEG/J85xz?=
 =?us-ascii?Q?vh+o6AcvBW5Jz4xBPoFZIuWO0s7OHm/yIqzezxulptu2Flwt1zPR9R/qoaF8?=
 =?us-ascii?Q?ZxEoAL1KVxUj69PF9AssEwl3C8xtgOnkdVDx3rRmYwtZc0FahE4UJZVwQ8Lo?=
 =?us-ascii?Q?bRKS8TZdLgIFURl7SXRqBiUvTZR59k6h0WJ9Le3sHOrykQKkz+UHgxqlsY5l?=
 =?us-ascii?Q?sCiws1GMnsnI6UDuNsRs1WCiE8tu8bzpLINuzvIbJhztYNA/LgngY1umMkjQ?=
 =?us-ascii?Q?p6K8YNefseO7/lI8qLYOfU0EJ8lIn++wHEQuZf7K3qmRWYE2PiliHufhosyh?=
 =?us-ascii?Q?PbFDJNYQad6OefsJZf+SmitqhhJZ2EQeAdEaSv/rfyLsHZSJRoKlWvB8i4+s?=
 =?us-ascii?Q?WePXyVEamJg9ZOwKjmG0iaxA11xBYl7+A/iw6dMkPBujTyji7+yzg2f6zxFd?=
 =?us-ascii?Q?D/W/jZAJSCHOQcoLHuzWSCqO3kHyt1Spc//XcxtUvPhfYiijXaiKiLRn+iZa?=
 =?us-ascii?Q?4FQQr3N8TdIIpqqmu/TCxFOWBa9oQMXLWnkZkF9wGpTvigj5vrawXz0OTfpl?=
 =?us-ascii?Q?UYuQlIMoekU7aKGuJzEe6WEjAaufbT6hab1Dw9g3LsiUveCYTbT1MLU/x4jw?=
 =?us-ascii?Q?NfBu6SgB2oLfp333usGX+mr6l2uJiywwwPgiDwb5SvWMw6jCILFs0OgS5Vu0?=
 =?us-ascii?Q?yF/4jO85/4ifur/DdWnZeiLNdd3Bt5TPuj5rF1tHQGO8hy85SKboTePtXYk1?=
 =?us-ascii?Q?4axDgImub48udaCw1s2HpNUWO1bTIcLTt2bystt7WqtWZvNN/I7WIGD/fWWX?=
 =?us-ascii?Q?ySi7x+bffpZ24fmdb5nyB5+Ee1303RubvS6KLhep3BW7YlcmUPtQWgYk/R7b?=
 =?us-ascii?Q?RYR3uPz8bQKOnB77LGC0F2PxmRKz4NCyTEguhn9WUqU2Iqck+hyCkKJz8R4K?=
 =?us-ascii?Q?1RvVsV2wYYOlunXhFIjv27/VxMGG1WBZgREAzabZ7nFxum+snYM++ADlkjPt?=
 =?us-ascii?Q?Ga97eUchi5TKBlgNnHcCI9ULc0lyk4rvDGZiZAN3pNBZeElojkNHZ3cnP60M?=
 =?us-ascii?Q?pQ=3D=3D?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: QQgDFBEMlmjZv64MLqV6QSwllHI0/2uS1xXqMiVyKE4Et4LXqjwvB/Aq1PT0El20ugMvdomQp/9qgFFEYh1gOVrEj6kHxmbVt7KdivvuFef4dghTrQZSXo2soddsl3yVztPr6/AmkW35RGreek/JRVeGVUiE5YUYuzVfQqgVXbhhTLRshaTn5SqtjSxQnTf49EhMLjbMff+PbG4tJ7pFUeh/mcQN4wFYK7YtTsuTMSMXDPqCnUykdZh6t5XYvZS8dDRg04IO/rIx0aT7PlXEu4USZ97Ey9mJl4Un9Wr7VXe02EKWA95wYfCyHwqmhs06pJhv4q8gzPTtcglOoao7Pp224Q29K4Wb9BgDupQKdgRlPZTo3O/pmUDhQD5fAgAcGKrrx0I0A/cplG5HV82wMRPJhPxm9QUew7GGqOCFmQA0/LjALqNyZH/kisreElaR3qFUYJPg4pwit7TmaJ50C2GP2L2XfHMcceBBII4q12rzaheozZPvhr5OttruUH7NL2CiDXXS+8ERKsTxuFR2rqfHS4bTjOQO0AnEN5hg9QvL9svivTnMjeVSxZdofePHVSquh4Ct7rHfee6+tvEjyQqbZT397byopx7Coj3rsCw=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 92ac8d46-6b5b-461e-f4e8-08dd504661de
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Feb 2025 18:02:17.7207 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XViRwKCngxatGTwtdidJwY0vNVsxZT2e/MqfVGxNU5+jC8Os4jk/nQMpuTLdyM3DnsQ2rmPJ1MV7AIlPMMM/pA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR10MB6267
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-18_08,2025-02-18_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 mlxlogscore=999
 suspectscore=0 phishscore=0 mlxscore=0 bulkscore=0 malwarescore=0
 adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2501170000 definitions=main-2502180127
X-Proofpoint-GUID: cyGYi0FnmFnLMlkM9W0KIfLqnf4QzemY
X-Proofpoint-ORIG-GUID: cyGYi0FnmFnLMlkM9W0KIfLqnf4QzemY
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

RnJvbTogQiBIb3JuIDxiQGhvcm4udWs+CgpSaWdodCBub3cgdG8gYWNjZXNzIHRoZSBuZXh0IGF0
dHJpYnV0ZSB0aGUgY29kZSByZWFkcyB0aGUgbGVuZ3RoIG9mIHRoZQpjdXJyZW50IGF0dHJpYnV0
ZSBhbmQgYWRkcyB0aGF0IHRvIHRoZSBjdXJyZW50IHBvaW50ZXIuIFRoaXMgaXMgZXJyb3IKcHJv
bmUgYXMgYm91bmRzIGNoZWNraW5nIG5lZWRzIHRvIGJlIHBlcmZvcm1lZCBhbGwgb3ZlciB0aGUg
cGxhY2UuIFNvLAppbXBsZW1lbnQgYSBoZWxwZXIgYW5kIGVuc3VyZSBpdHMgdXNlZCBhY3Jvc3Mg
ZmluZF9hdHRyKCkgYW5kIHJlYWRfYXR0cigpLgoKVGhpcyBjb21taXQgZG9lcyAqbm90KiBpbXBs
ZW1lbnQgZnVsbCBib3VuZHMgY2hlY2tpbmcuIEl0IGlzIGp1c3QgdGhlCnByZXBhcmF0aW9uIHdv
cmsgZm9yIHRoaXMgdG8gYmUgYWRkZWQgaW50byB0aGUgaGVscGVyLgoKU2lnbmVkLW9mZi1ieTog
QiBIb3JuIDxiQGhvcm4udWs+ClJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBl
ckBvcmFjbGUuY29tPgotLS0KIGdydWItY29yZS9mcy9udGZzLmMgfCA2OSArKysrKysrKysrKysr
KysrKysrKysrKysrKysrKysrKysrKysrKysrKysrLS0tLS0tLS0tLQogaW5jbHVkZS9ncnViL250
ZnMuaCB8ICAyICsrCiAyIGZpbGVzIGNoYW5nZWQsIDU4IGluc2VydGlvbnMoKyksIDEzIGRlbGV0
aW9ucygtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9mcy9udGZzLmMgYi9ncnViLWNvcmUvZnMv
bnRmcy5jCmluZGV4IGRiZGE3MjBlMS4uMWM2NzhmM2QwIDEwMDY0NAotLS0gYS9ncnViLWNvcmUv
ZnMvbnRmcy5jCisrKyBiL2dydWItY29yZS9mcy9udGZzLmMKQEAgLTcwLDYgKzcwLDI1IEBAIHJl
c19hdHRyX2RhdGFfbGVuICh2b2lkICpyZXNfYXR0cl9wdHIpCiAgIHJldHVybiB1MzJhdCAocmVz
X2F0dHJfcHRyLCAweDEwKTsKIH0KIAorLyogUmV0dXJuIHRoZSBuZXh0IGF0dHJpYnV0ZSBpZiBp
dCBleGlzdHMsIG90aGVyd2lzZSByZXR1cm4gTlVMTC4gKi8KK3N0YXRpYyBncnViX3VpbnQ4X3Qg
KgorbmV4dF9hdHRyaWJ1dGUgKGdydWJfdWludDhfdCAqY3Vycl9hdHRyaWJ1dGUsIHZvaWQgKmVu
ZCkKK3sKKyAgZ3J1Yl91aW50OF90ICpuZXh0ID0gY3Vycl9hdHRyaWJ1dGU7CisKKyAgLyoKKyAg
ICogTmVlZCB0byB2ZXJpZnkgd2UgYXJlbid0IGV4Y2VlZGluZyB0aGUgZW5kIG9mIHRoZSBidWZm
ZXIgYnkgcmVhZGluZyB0aGUKKyAgICogaGVhZGVyIGZvciB0aGUgY3VycmVudCBhdHRyaWJ1dGUK
KyAgICovCisgIGlmIChjdXJyX2F0dHJpYnV0ZSArIEdSVUJfTlRGU19BVFRSSUJVVEVfSEVBREVS
X1NJWkUgPj0gKGdydWJfdWludDhfdCAqKSBlbmQpCisgICAgcmV0dXJuIE5VTEw7CisKKyAgbmV4
dCArPSB1MTZhdCAoY3Vycl9hdHRyaWJ1dGUsIDQpOworCisgIHJldHVybiBuZXh0OworfQorCisK
IGdydWJfbnRmc2NvbXBfZnVuY190IGdydWJfbnRmc2NvbXBfZnVuYzsKIAogc3RhdGljIGdydWJf
ZXJyX3QKQEAgLTE1MSwxMyArMTcwLDEzIEBAIGZpbmRfYXR0ciAoc3RydWN0IGdydWJfbnRmc19h
dHRyICphdCwgZ3J1Yl91aW50OF90IGF0dHIpCiAgIGlmIChhdC0+ZmxhZ3MgJiBHUlVCX05URlNf
QUZfQUxTVCkKICAgICB7CiAgICAgcmV0cnk6Ci0gICAgICB3aGlsZSAoYXQtPmF0dHJfbnh0IDwg
YXQtPmF0dHJfZW5kKQorICAgICAgd2hpbGUgKGF0LT5hdHRyX254dCkKIAl7CiAJICBhdC0+YXR0
cl9jdXIgPSBhdC0+YXR0cl9ueHQ7Ci0JICBhdC0+YXR0cl9ueHQgKz0gdTE2YXQgKGF0LT5hdHRy
X2N1ciwgNCk7CisJICBhdC0+YXR0cl9ueHQgPSBuZXh0X2F0dHJpYnV0ZSAoYXQtPmF0dHJfY3Vy
LCBhdC0+YXR0cl9lbmQpOwogCSAgaWYgKCgqYXQtPmF0dHJfY3VyID09IGF0dHIpIHx8IChhdHRy
ID09IDApKQogCSAgICB7Ci0JICAgICAgZ3J1Yl91aW50OF90ICpuZXdfcG9zOworCSAgICAgIGdy
dWJfdWludDhfdCAqbmV3X3BvcywgKmVuZDsKIAogCSAgICAgIGlmIChhdC0+ZmxhZ3MgJiBHUlVC
X05URlNfQUZfTU1GVCkKIAkJewpAQCAtMTgxLDE1ICsyMDAsMzYgQEAgZmluZF9hdHRyIChzdHJ1
Y3QgZ3J1Yl9udGZzX2F0dHIgKmF0LCBncnViX3VpbnQ4X3QgYXR0cikKIAkJICAgIHJldHVybiBO
VUxMOwogCQl9CiAKKwkgICAgICAvKgorCSAgICAgICAqIE9ubHkgdGltZSBlbWZ0X2J1ZnMgaXMg
ZGVmaW5lZCBpcyBpbiB0aGlzIGZ1bmN0aW9uLCB3aXRoIHRoaXMKKwkgICAgICAgKiBzaXplLgor
CSAgICAgICAqLworCSAgICAgIGdydWJfc2l6ZV90IGVtZnRfYnVmX3NpemUgPQorCSAgICAgICAg
YXQtPm1mdC0+ZGF0YS0+bWZ0X3NpemUgPDwgR1JVQl9OVEZTX0JMS19TSFI7CisKKwkgICAgICAv
KgorCSAgICAgICAqIE5lZWRzIHRvIGJlIGVub3VnaCBzcGFjZSBmb3IgdGhlIHN1Y2Nlc3NmdWwg
Y2FzZSB0byBldmVuCisJICAgICAgICogYm90aGVyLgorCSAgICAgICAqLworCSAgICAgIGlmIChm
aXJzdF9hdHRyX29mZiAoYXQtPmVtZnRfYnVmKSA+PSAoZW1mdF9idWZfc2l6ZSAtIDB4MTggLSAy
KSkKKwkJeworCQkgIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9GUywKKwkJCSAgICAgICJjYW5c
J3QgZmluZCAweCVYIGluIGF0dHJpYnV0ZSBsaXN0IiwKKwkJCSAgICAgICh1bnNpZ25lZCBjaGFy
KSAqYXQtPmF0dHJfY3VyKTsKKwkJICByZXR1cm4gTlVMTDsKKwkJfQorCiAJICAgICAgbmV3X3Bv
cyA9ICZhdC0+ZW1mdF9idWZbZmlyc3RfYXR0cl9vZmYgKGF0LT5lbWZ0X2J1ZildOwotCSAgICAg
IHdoaWxlICgqbmV3X3BvcyAhPSAweEZGKQorCSAgICAgIGVuZCA9ICZhdC0+ZW1mdF9idWZbZW1m
dF9idWZfc2l6ZV07CisKKwkgICAgICB3aGlsZSAobmV3X3BvcyAmJiAqbmV3X3BvcyAhPSAweEZG
KQogCQl7CiAJCSAgaWYgKCgqbmV3X3BvcyA9PSAqYXQtPmF0dHJfY3VyKQogCQkgICAgICAmJiAo
dTE2YXQgKG5ld19wb3MsIDB4RSkgPT0gdTE2YXQgKGF0LT5hdHRyX2N1ciwgMHgxOCkpKQogCQkg
ICAgewogCQkgICAgICByZXR1cm4gbmV3X3BvczsKIAkJICAgIH0KLQkJICBuZXdfcG9zICs9IHUx
NmF0IChuZXdfcG9zLCA0KTsKKwkJICBuZXdfcG9zID0gbmV4dF9hdHRyaWJ1dGUgKG5ld19wb3Ms
IGVuZCk7CiAJCX0KIAkgICAgICBncnViX2Vycm9yIChHUlVCX0VSUl9CQURfRlMsCiAJCQkgICJj
YW5cJ3QgZmluZCAweCVYIGluIGF0dHJpYnV0ZSBsaXN0IiwKQEAgLTIwMyw3ICsyNDMsNyBAQCBm
aW5kX2F0dHIgKHN0cnVjdCBncnViX250ZnNfYXR0ciAqYXQsIGdydWJfdWludDhfdCBhdHRyKQog
ICBtZnRfZW5kID0gYXQtPm1mdC0+YnVmICsgKGF0LT5tZnQtPmRhdGEtPm1mdF9zaXplIDw8IEdS
VUJfTlRGU19CTEtfU0hSKTsKICAgd2hpbGUgKGF0LT5hdHRyX2N1ciA8IG1mdF9lbmQgJiYgKmF0
LT5hdHRyX2N1ciAhPSAweEZGKQogICAgIHsKLSAgICAgIGF0LT5hdHRyX254dCArPSB1MTZhdCAo
YXQtPmF0dHJfY3VyLCA0KTsKKyAgICAgIGF0LT5hdHRyX254dCA9IG5leHRfYXR0cmlidXRlIChh
dC0+YXR0cl9jdXIsIGF0LT5lbmQpOwogICAgICAgaWYgKCphdC0+YXR0cl9jdXIgPT0gR1JVQl9O
VEZTX0FUX0FUVFJJQlVURV9MSVNUKQogCWF0LT5hdHRyX2VuZCA9IGF0LT5hdHRyX2N1cjsKICAg
ICAgIGlmICgoKmF0LT5hdHRyX2N1ciA9PSBhdHRyKSB8fCAoYXR0ciA9PSAwKSkKQEAgLTI1MCwx
MyArMjkwLDE0IEBAIGZpbmRfYXR0ciAoc3RydWN0IGdydWJfbnRmc19hdHRyICphdCwgZ3J1Yl91
aW50OF90IGF0dHIpCiAgICAgICAvKiBGcm9tIHRoaXMgcG9pbnQgb24gcGFfZW5kIGlzIHRoZSBl
bmQgb2YgdGhlIGJ1ZmZlciAqLwogICAgICAgYXQtPmVuZCA9IHBhX2VuZDsKIAotICAgICAgd2hp
bGUgKGF0LT5hdHRyX254dCA8IGF0LT5hdHRyX2VuZCkKKyAgICAgIHdoaWxlIChhdC0+YXR0cl9u
eHQpCiAJewogCSAgaWYgKCgqYXQtPmF0dHJfbnh0ID09IGF0dHIpIHx8IChhdHRyID09IDApKQog
CSAgICBicmVhazsKLQkgIGF0LT5hdHRyX254dCArPSB1MTZhdCAoYXQtPmF0dHJfbnh0LCA0KTsK
KwkgIGF0LT5hdHRyX254dCA9IG5leHRfYXR0cmlidXRlIChhdC0+YXR0cl9ueHQsIHBhX2VuZCk7
CiAJfQotICAgICAgaWYgKGF0LT5hdHRyX254dCA+PSBhdC0+YXR0cl9lbmQpCisKKyAgICAgIGlm
IChhdC0+YXR0cl9ueHQgPj0gYXQtPmF0dHJfZW5kIHx8IGF0LT5hdHRyX254dCA9PSBOVUxMKQog
CXJldHVybiBOVUxMOwogCiAgICAgICBpZiAoKGF0LT5mbGFncyAmIEdSVUJfTlRGU19BRl9NTUZU
KSAmJiAoYXR0ciA9PSBHUlVCX05URlNfQVRfREFUQSkpCkBAIC0yNzcsNyArMzE4LDggQEAgZmlu
ZF9hdHRyIChzdHJ1Y3QgZ3J1Yl9udGZzX2F0dHIgKmF0LCBncnViX3VpbnQ4X3QgYXR0cikKIAkJ
CQlncnViX2NwdV90b19sZTMyIChhdC0+bWZ0LT5kYXRhLT5tZnRfc3RhcnQKIAkJCQkJCSAgKyAx
KSk7CiAJICBwYSA9IGF0LT5hdHRyX254dCArIHUxNmF0IChwYSwgNCk7Ci0JICB3aGlsZSAocGEg
PCBhdC0+YXR0cl9lbmQpCisKKwkgIHdoaWxlIChwYSkKIAkgICAgewogCSAgICAgIGlmICgqcGEg
IT0gYXR0cikKIAkJYnJlYWs7CkBAIC0yOTMsNyArMzM1LDcgQEAgZmluZF9hdHRyIChzdHJ1Y3Qg
Z3J1Yl9udGZzX2F0dHIgKmF0LCBncnViX3VpbnQ4X3QgYXR0cikKIAkJICAgdTMyYXQgKHBhLCAw
eDEwKSAqIChhdC0+bWZ0LT5kYXRhLT5tZnRfc2l6ZSA8PCBHUlVCX05URlNfQkxLX1NIUiksCiAJ
CSAgIGF0LT5tZnQtPmRhdGEtPm1mdF9zaXplIDw8IEdSVUJfTlRGU19CTEtfU0hSLCAwLCAwLCAw
KSkKIAkJcmV0dXJuIE5VTEw7Ci0JICAgICAgcGEgKz0gdTE2YXQgKHBhLCA0KTsKKwkgICAgICBw
YSA9IG5leHRfYXR0cmlidXRlIChwYSwgcGFfZW5kKTsKIAkgICAgfQogCSAgYXQtPmF0dHJfbnh0
ID0gYXQtPmF0dHJfY3VyOwogCSAgYXQtPmZsYWdzICY9IH5HUlVCX05URlNfQUZfR1BPUzsKQEAg
LTUzMCwxNCArNTcyLDE1IEBAIHJlYWRfYXR0ciAoc3RydWN0IGdydWJfbnRmc19hdHRyICphdCwg
Z3J1Yl91aW50OF90ICpkZXN0LCBncnViX2Rpc2tfYWRkcl90IG9mcywKICAgICAgIGVsc2UKIAl2
Y24gPSBvZnMgPj4gKGF0LT5tZnQtPmRhdGEtPmxvZ19zcGMgKyBHUlVCX05URlNfQkxLX1NIUik7
CiAgICAgICBwYSA9IGF0LT5hdHRyX254dCArIHUxNmF0IChhdC0+YXR0cl9ueHQsIDQpOwotICAg
ICAgd2hpbGUgKHBhIDwgYXQtPmF0dHJfZW5kKQorCisgICAgICB3aGlsZSAocGEpCiAJewogCSAg
aWYgKCpwYSAhPSBhdHRyKQogCSAgICBicmVhazsKIAkgIGlmICh1MzJhdCAocGEsIDgpID4gdmNu
KQogCSAgICBicmVhazsKIAkgIGF0LT5hdHRyX254dCA9IHBhOwotCSAgcGEgKz0gdTE2YXQgKHBh
LCA0KTsKKwkgIHBhID0gbmV4dF9hdHRyaWJ1dGUgKHBhLCBhdC0+YXR0cl9lbmQpOwogCX0KICAg
ICB9CiAgIHBwID0gZmluZF9hdHRyIChhdCwgYXR0cik7CmRpZmYgLS1naXQgYS9pbmNsdWRlL2dy
dWIvbnRmcy5oIGIvaW5jbHVkZS9ncnViL250ZnMuaAppbmRleCBlYzFjNGRiMzguLjJjODA3ODQw
MyAxMDA2NDQKLS0tIGEvaW5jbHVkZS9ncnViL250ZnMuaAorKysgYi9pbmNsdWRlL2dydWIvbnRm
cy5oCkBAIC04OSw2ICs4OSw4IEBAIGVudW0KICNkZWZpbmUgR1JVQl9OVEZTX0NPTV9TRUMJCShH
UlVCX05URlNfQ09NX0xFTiA+PiBHUlVCX05URlNfQkxLX1NIUikKICNkZWZpbmUgR1JVQl9OVEZT
X0xPR19DT01fU0VDCQkoR1JVQl9OVEZTX0NPTV9MT0dfTEVOIC0gR1JVQl9OVEZTX0JMS19TSFIp
CiAKKyNkZWZpbmUgR1JVQl9OVEZTX0FUVFJJQlVURV9IRUFERVJfU0laRSAxNgorCiBlbnVtCiAg
IHsKICAgICBHUlVCX05URlNfQUZfQUxTVAkJPSAxLAotLSAKMi4xMS4wCgoKX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxp
c3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2dydWItZGV2ZWwK
