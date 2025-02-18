Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 979CDC021AF
	for <grub-devel@archiver.kernel.org>; Tue, 18 Feb 2025 18:04:27 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tkRwo-0005Vi-GS; Tue, 18 Feb 2025 13:03:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRwV-0004j9-K8
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:03:35 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRwT-000595-UU
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:03:35 -0500
Received: from pps.filterd (m0333521.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51IGMasv014015
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:03:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=lUgiOAtKy48LonuveG
 IATxBqvBi7wtaa0NEGSfdY6W8=; b=h3OAGyqizn9Xe3oyPuP5MBphgONZdnBpna
 TnGdB78dr/k41cvfVWyWuqz0bblg6825htiqIcNn17c1OG0WNN6RLqI+EdcfHkcl
 rAxhkHdJKzR0yDLMXK0qxTMgjJ4g+e0FNaoFPPXMDCHxyP+kxUO0P7k97Y0X5lk9
 32lx/81aPpeCuPprth7KPv6yWi4LhgVnlGImH56M4GLhoESwDBXdNSt9hX9U5OwL
 YGOhOU/bmA4bBxywqVq7R2WcookPfnXJM2Q6k4j1DAV5jhjAbYlw3XiwUpzwir+7
 XBXeJcqXWK3ksDzf+49lOo1FR2SsFKJ6ZGjaWW8F8MN1Wj77ndDg==
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 44thuaf5s7-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:03:32 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 51IHUdkG002039
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:03:31 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2049.outbound.protection.outlook.com [104.47.55.49])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 44thcfntaq-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:03:30 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oxqI/2y99jgOz1RcHMZ4lsaAlx0u3yG+R0OLp882tVnxbgBF1dbE3fzKq9braj+IqqDpVWq2dvoZUfthLaEjJeEqzirqz2ZL2fsVY2MOjlBLpJuFeYFMt4THqOrbTI3xfwX8YtcDgwKi5c6OTmobhvnAkkbB/sLGyHdQ9Q/LBWeNp5eWl9kynRkE6Xrff+sxNV2pSxA6JG5Tx05kwF12pdUikS3TDrKN3Bt/LnL94yW/Zy13sNvRYg4Jj8z0BUjsV6Vt/ZQ7TIvMhnZULJMigKFrnmMI2p3oNweK96xtBMCp5C5KIWui1KuFwUuCN4aD3ep+RB3UpR6401VaktPJvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lUgiOAtKy48LonuveGIATxBqvBi7wtaa0NEGSfdY6W8=;
 b=PbzhQA5/xFgshLiXjikS9mLilplKQy7PD/n7IROwcbcm1C39pIJQ1fIdHcwJVPDJe9WZqZR5cXQN307phrDJL+/Z3j5ifmTuT4e5Q02WdUiY22WpPc263xQQeYfLX4dCAjpAG27+ToowcNV0834jvdAoTZueW8RS5kg2TaQ6BcSjJhXQ665vib7MvmB3X/dlEopqSeoMJmdZnzdT6pI9YjJ7zPtmhok5gLCgdhGitlqVgxHY/BYZHvh3hpK1KjWl2b6BmTHfafD2PlYWL7Vs3H6QIa4BX/zHTNwrnbJddH/dA4nWcE4G88pccuOjnwWmHjk8XI5TK+COsyqmi2A0MQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lUgiOAtKy48LonuveGIATxBqvBi7wtaa0NEGSfdY6W8=;
 b=BlFu2qkTd0SkCbPXFIiNJ/8aQbtlKSkfufdfNsaWgjTDTRqfdDNof/pK3HdBrBnz9McocT8LI3TvAjeEyG9OIDs40ns0HlTluky9h4UbvSYud+4bVMr++127n9efwMgjjWx5gZ1jm4iQsLbrS8mI41nGrL75xYmvoS4I7DXKu+0=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by SN7PR10MB6452.namprd10.prod.outlook.com (2603:10b6:806:2a3::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8445.16; Tue, 18 Feb
 2025 18:03:28 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8445.019; Tue, 18 Feb 2025
 18:03:28 +0000
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 38/73] commands/pgp: Unregister the
 "check_signatures" hooks on module unload
Date: Tue, 18 Feb 2025 19:00:44 +0100
Message-Id: <20250218180119.16617-38-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
X-ClientProxiedBy: WA0P291CA0012.POLP291.PROD.OUTLOOK.COM (2603:10a6:1d0:1::7)
 To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|SN7PR10MB6452:EE_
X-MS-Office365-Filtering-Correlation-Id: f0a36a23-fd4c-4df0-9d12-08dd50468c06
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|376014|1800799024;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?b2onyMu5Rh0FvryMlmAyex/GP4M80Tn/8eX8RTvLuqpck4/3/TJY9sGYsrZy?=
 =?us-ascii?Q?bxQW04mPZHyq65G2Shj9WkrJIIVHjGX+CalITGvYM9fWXjoz+LyJkCe0SfH4?=
 =?us-ascii?Q?jSg6JLvac88Kf9VWy691ZZQgIrHzBEjxaqDBemcHqXK3VnZ4Hv22Ufpn57i0?=
 =?us-ascii?Q?jtmPzi3QowBsFTYdWVtxZxnBnc4irr7vZQKCSBE0WBUDNJhD3Qw30GjHca7O?=
 =?us-ascii?Q?+xVIUoBFxtoDLRI41QMta4F2TOPsT8Ojov3oPCenNrLQJnIwzl7berQyTYq/?=
 =?us-ascii?Q?o6QkWB3iPdFwgdtAkp07lUFB9MO0gFGGVQx/US3LZi1ARfocmEapPfvVYAGN?=
 =?us-ascii?Q?726icbcMjcMLI71seK2fozogvPV7BGADR32lxGQkvNWv1PuAskKSWWZSAiY4?=
 =?us-ascii?Q?ITOiWEFVhP429wfmW/8nRetswGmw9Y6bcDfRm5A/hzoG2iqlOrEHj8Todpp5?=
 =?us-ascii?Q?CH2PwgPgkND9ZEKPUA1XFPbqjekjys5CHqkXU3O4WPTY/DWMDASK+KOq7m3t?=
 =?us-ascii?Q?Cx/JIQq8yIR7WZ0mERuSPZfntdpTNpDeb+SiO6E4RqekpeoUVtJuuhJVgV2M?=
 =?us-ascii?Q?mMp2ZBF0J3+aVftu1Ml5vLqvAGNbm2Qx1KJWflk0VTDMHEjt8vJaccKTVaTT?=
 =?us-ascii?Q?AAtGoJWBYVPZIcwrPUhWTUAxSfKqC7McaXr9eVuzP/f6kygEyrh5gNX35EUL?=
 =?us-ascii?Q?ebKH0y/Og+ZTjHI4ft1nzjzzMspp5Y+21BaYBauC2l3SHXAa6JvFUYArzyyJ?=
 =?us-ascii?Q?wbrUJR1xoK98vDPW22JAKpGxfWJUoX/XwMoYNTASTxbmXmfeYwYqibJNUAHG?=
 =?us-ascii?Q?MJ6TIL1pwwynQWZ/hexwJCdS4Va3uYfuIvmCll2avtj9l5wIQvEt2nPnWUOl?=
 =?us-ascii?Q?ZKpKYJzhtymuuAUO6yZ5nFWp5zthcYOFXQ6jA2jxomkgqTqxZLEPZxLYgVd1?=
 =?us-ascii?Q?FrSgmetXdqNzU46yaCozuycRTDfL6XJ/DqG7smy8PTFh0o3fSPvKLoE4J0AR?=
 =?us-ascii?Q?3UhywsFeD1o3XHEtnWEsiPe7gc06Ockf/T1REHSDKfwWXV34dbETGFWOoj74?=
 =?us-ascii?Q?+6ysE+jb0qM8JxneofPyWBEJRiBCnhVwjVwF6gU4APro+q0XOuyTQPnA1QP3?=
 =?us-ascii?Q?7PB347QPfQqMQ7VrZR19JDYDu/vtWnPtimb7c2e0HflAyUlksWDsTrHEZK+s?=
 =?us-ascii?Q?EnJ0hKhIBHCFaQ0GSaJbetZo+3dHBzldO7QED1J65HAx0CCsCzk/Cg9Cu24g?=
 =?us-ascii?Q?SBJvEUzLXx8EegKYIN+W9qm9TJWK7dHVkM8q5EkhBQCk0ANkEmBmuw/Czbq1?=
 =?us-ascii?Q?C0wGpCNNgQHbdhfP3hqseY1LYS6JF3YbmkC+qIHJOsdV6AqZuBIRDtD3EDiE?=
 =?us-ascii?Q?+j5wUg5o8f7SUc+KYzMyjsTz6EOR?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?OBz1soc39yV2ZsIAIME4AW6cZxpNTW0yWIUF/kZSBXtxYCM7c+SmqFq6nkV3?=
 =?us-ascii?Q?mFfUNd3t3QCwzc/4gOnD+THbwLa2mJzY/oMZBriYpMRlfXPlIsRHh4D0/QnV?=
 =?us-ascii?Q?0GVLBDd/fOOo/9mT5BweE+QF4ic9kMS9G5KxtZW+FcUXZi5skVqqyOQaYEDf?=
 =?us-ascii?Q?qxPcDuiMupae2iTIvMVefKgVp5JrWevFX7VECx03qkgWMS/d6iHTM7OQnrR3?=
 =?us-ascii?Q?FtVhHlhgP0Plb0wu06vN4YqpiDe0Dfwellyq+X9oEHjoUP3eefvp4OudqQrw?=
 =?us-ascii?Q?aSlNDQeu51H2Elar14zgDcstsK21icdzY7WCCnwn1xsWnEz2VI+5XLgNmBYB?=
 =?us-ascii?Q?IbUlZ6DwHb18c2fjKyrA0vhHRD4Mym53FFmjGhU2obneZ1o1NTZCgsEikbq0?=
 =?us-ascii?Q?zaRpyC9XPC5fxAKOH5H/QFpzf5fvtgARRWSp4CdXn+JUQ8MRufV88mCSfEbO?=
 =?us-ascii?Q?AO5baJyGdpBC1ogEkGYljmSmuLHCAtOoQntq0pxf04xELS/O1AK65kVVzVq0?=
 =?us-ascii?Q?VgEANdm/4FT7Vi7KLt+LjSNeIDoiIXTplb/P10N0KzLT86d583c07/OcI6EZ?=
 =?us-ascii?Q?PWqSmDkbXULU0XJjZvafpxc+zm+FXEJqZ/Zp1akJMd7gAFl1eEzVl2Hw1CIK?=
 =?us-ascii?Q?eo4Wo7pCrtM8QPqdrNEUKfuS4UGr7Ho9TUrEhsxhx0H7EqDc1ryssjrF2xzq?=
 =?us-ascii?Q?wy1nY+BasTEJ4rCuM0Wrzcid0q8DI3Aw4BQjiUdGRURdRUyvusrzp8hLEdml?=
 =?us-ascii?Q?Jmf8WQZlEODFd17Y7PAO5dPUH29TrdjiF7aGx49hUCwzERyms8x8My11F3D8?=
 =?us-ascii?Q?wx7f73IKgZ32wjlGy7C4Q+4dhcUFx2F9UHIoJNXeidBHQdlyxNqoKcMLOxi+?=
 =?us-ascii?Q?lLIa91c7vF9fAdelvOlaR1TATITqJuoP5RKP5LlEy71fBohVLpuOPG25Rct0?=
 =?us-ascii?Q?/kUhmf6O2R/2gBK4b+/uETAhj5TcDvtuV6fSNbLMBbmCjMF3WI4QTNmOk2Ml?=
 =?us-ascii?Q?T0eMv0ODz3uTSer4sWMDsBydMxwCMGbdUoDUEz2/mlRZ6NoWbIdnAnAeBNVi?=
 =?us-ascii?Q?29QUsQaTXDMeHOPW12ergxdiEw8//DPF096b6LmXcAX/3KNN2081V3R2DFrL?=
 =?us-ascii?Q?cUTvdC/ov9p55fFNC4OXvwbvIHcOjzBTOuCRwn3SdbthEZLuQLlLpRa1mb/o?=
 =?us-ascii?Q?ECuWy2bc+ONPiiXEXla7oKKnYK+HSy47bxFqVXVa4BDvaUWl7e1RhAi5HOzb?=
 =?us-ascii?Q?JNSTBkia1xAL5KkQyXL5te7b3PNi8iBB6tvRJRH+qW5oaYJPqQ3pX0CJwidz?=
 =?us-ascii?Q?xixK8NVL76a8MBbVAGVtqMyB45HPvvLVhc9W+fbIx2AyUOV9SSWffHNwHtZc?=
 =?us-ascii?Q?ja1w4BRkxFXckob5dIeN2G00s72+6LQX93d7kM+0MO01iYRGKHJCsoKoGKD3?=
 =?us-ascii?Q?5DP6vQGWP64Mcj+x8MI5mOX40019zDb9ocBQBqSNbImqa8TbVpg7mIgdD86f?=
 =?us-ascii?Q?VR1c5yCdFNEjbNCuZO+GAQ4J4kd1LoursUwnbWZX1HNPmxtn6FguiyUVEvW5?=
 =?us-ascii?Q?i+hTSWZV1BkR/02Rvs6JlcrQ+htJ5X6wpEu/nd5qQFb2bmO6BJPA3c14Luwg?=
 =?us-ascii?Q?Zw=3D=3D?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: tHqhayrzF/bVAHQV6TLcsiSXKvKe8VGf3F7FajYgWDoPyFIEaLSb8B8jyV1Ier/1MTQIix33jMxZ6D8n9mlrG/TGmb+93m24M9ibu2InBV7NvTTviWObEDIEjWIDNU6cLsa82jyUE974gV5/3i21Q9WLiXTK4PxtCc/l4rkaxgnqiqZOqC/+Zweks3fS6kEUhxTkoeubvMtisTtFFd54KsSAohQF2IIaABUFyjuXhJkLbnLQCBSohiUqcGTKp73MKgoKL6/229PQDhZSMocQY8Mz+lMLlOXnBIzICZ1aPZi5DgE7mHUeN7ROv6ajvwaBAgu9pkWK5ZKBTQmiVgJw2+qJNqvokkCgb9KBByGw/EC3InNXnPb0Jz1RkzLpTvxcUi1dG2JDGmM1yiam5odEA4+EezKAFcGiXoXRjfYEJG517OlN5nSmbwHBZAhIs4e7afHKplviQSoLfy3lNwrQmtTshQ+1CRzGlA4949i28gFN0QRZv3NeGT8t5UV/nmlf6v6ihFfaZdgQuNmTUQp0KN3psJc+EUJqXHL+OlLR1lwZLoSLOXABrlpxZnAA/+Z1QmAooZSSQWPi/8M6t/eaCMKq25EpfjDGvobiYYDmd/I=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f0a36a23-fd4c-4df0-9d12-08dd50468c06
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Feb 2025 18:03:28.4376 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: N5K7cWq/MByJ2LdainjNinu2eIPOJqrTkg59AmpHNVIcOIPK9V6P2b0kxBZ96wTKzvoTMWu5pQQHwc9GuP/V5w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR10MB6452
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-18_08,2025-02-18_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 adultscore=0
 phishscore=0 spamscore=0 suspectscore=0 mlxscore=0 bulkscore=0
 malwarescore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2501170000 definitions=main-2502180127
X-Proofpoint-GUID: sYfCSmRks7zpZV-N8725yLXD2S-J7tf8
X-Proofpoint-ORIG-GUID: sYfCSmRks7zpZV-N8725yLXD2S-J7tf8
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

RnJvbTogQiBIb3JuIDxiQGhvcm4udWs+CgpJZiB0aGUgaG9va3MgYXJlIG5vdCByZW1vdmVkIHRo
ZXkgY2FuIGJlIGNhbGxlZCBhZnRlciB0aGUgbW9kdWxlIGhhcwpiZWVuIHVubG9hZGVkIGxlYWRp
bmcgdG8gYW4gdXNlLWFmdGVyLWZyZWUuCgpGaXhlczogQ1ZFLTIwMjUtMDYyMgoKUmVwb3J0ZWQt
Ynk6IEIgSG9ybiA8YkBob3JuLnVrPgpTaWduZWQtb2ZmLWJ5OiBCIEhvcm4gPGJAaG9ybi51az4K
UmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+Ci0tLQog
Z3J1Yi1jb3JlL2NvbW1hbmRzL3BncC5jIHwgMiArKwogMSBmaWxlIGNoYW5nZWQsIDIgaW5zZXJ0
aW9ucygrKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9jb21tYW5kcy9wZ3AuYyBiL2dydWItY29y
ZS9jb21tYW5kcy9wZ3AuYwppbmRleCBjNjc2NmYwNDQuLjVmYWRjMzNjNCAxMDA2NDQKLS0tIGEv
Z3J1Yi1jb3JlL2NvbW1hbmRzL3BncC5jCisrKyBiL2dydWItY29yZS9jb21tYW5kcy9wZ3AuYwpA
QCAtMTAxMCw2ICsxMDEwLDggQEAgR1JVQl9NT0RfSU5JVChwZ3ApCiAKIEdSVUJfTU9EX0ZJTkko
cGdwKQogeworICBncnViX3JlZ2lzdGVyX3ZhcmlhYmxlX2hvb2sgKCJjaGVja19zaWduYXR1cmVz
IiwgTlVMTCwgTlVMTCk7CisgIGdydWJfZW52X3Vuc2V0ICgiY2hlY2tfc2lnbmF0dXJlcyIpOwog
ICBncnViX3ZlcmlmaWVyX3VucmVnaXN0ZXIgKCZncnViX3B1YmtleV92ZXJpZmllcik7CiAgIGdy
dWJfdW5yZWdpc3Rlcl9leHRjbWQgKGNtZCk7CiAgIGdydWJfdW5yZWdpc3Rlcl9leHRjbWQgKGNt
ZF90cnVzdCk7Ci0tIAoyLjExLjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcK
aHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
