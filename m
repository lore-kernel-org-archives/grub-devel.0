Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DF2AAC021AF
	for <grub-devel@archiver.kernel.org>; Tue, 18 Feb 2025 18:06:22 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tkRyD-0003Og-Re; Tue, 18 Feb 2025 13:05:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRy4-00031O-U2
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:05:14 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRy3-0005m0-2V
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:05:12 -0500
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51IGMXKb010308
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:05:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=PMSMwJKuUkAOl8Of2r
 iXmvvuWWOR7JW30XYuMmM2IyU=; b=g2v0VFOh0lWmZoQGjVsmNB+UTbLT08JoKn
 G7JtsltpbNA/0GhyEUVZrJUEx5XeES1/Dj2Wu2jubvscAg0id25gs26PBXe32u8Z
 l+7RfJTnBxv1FZjKDg7b5Jh295H/f2G3O95nhzoWRm9lh4xan5acXR9z6IV2yrKH
 K95kkQzzWvc6ndD51lRQMQhj4ZdzS5tWfbjhs0iNkuh5jT29c7PuK2ZVKAregGs9
 0HsDMQrOunfTc8nJER82jN0YLtkaEwarNnja1Ew9Pn6JPehQO4TOQI3fyidoD8At
 q0+t3Q18jTZRGlvh6MxUpodoWnLSbCy2Q2Yerwvlh/D7UgPhYOMQ==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 44tjhsf7me-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:05:10 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 51IHBYhW037825
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:05:09 GMT
Received: from nam10-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam10lp2041.outbound.protection.outlook.com [104.47.58.41])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 44thc9cdwj-2
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:05:09 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aPyL1kZDkOhCqfQKZT0roESawqHpawLfdeiy/BeRsZpSBnS/vLyT7+rOIKvPgfCArAW/nALIvQZYZ48P4NCEbFkPczgbpUBjxzpJl2rPuVkMuVpS9bTXkmGJXT1KxduqaJkQPB0c6+jnqg5oFlawVSz05+198vR4ltCYHlhEanXOjPzHNy4U4UGeCv3PaYJ3ZGEDZXEb/f8++hMj16bMwLHCz5btI2pEgD34zTDzb6Eai4wZ4z3ZBR5auqyA57FsaUL9yn1Y7mP3eM9D1Z/7Zl4K8M1br8WnZnv09g64ifodBv7+VD2LseRolCPRWrsG00px3N6buAk/7ATctDnowA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PMSMwJKuUkAOl8Of2riXmvvuWWOR7JW30XYuMmM2IyU=;
 b=oxIfcW4g3emFZY0xpIP0GXhvV7BDTozjTXsIOBuyr7cmg/qWM5ttzpwRma1GNKRI27VEnwhxFwpq6omvwHx7/+JVD8R487b46W1m9o7xH5C8XPKxnlJJ0YywlPEiysoCVODWVGy0NjE/QfYnN9v2cjjbziw83jBrU3wVj5Z7XtQEdtyjSsEszkBCkICExbrCGUsnNBcxyi4oP9WYteuxeh03wJE2usyTWHkH/sm3evgEhfBsmuk9pLPNuMNQ9p3+S+x3wHqyjsu1pKSdB2/09ianrl/Bnp+PGEjdUJ3JVCwm81HEInOXyinhc7of+rmrrkKGd0KVlb5ifflQFQ1rcw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PMSMwJKuUkAOl8Of2riXmvvuWWOR7JW30XYuMmM2IyU=;
 b=L+nmPJbkIUipHu7jXY6sdQBFN7WU5gazHMRm7HrrgTo+pNkIv4AV2lSKXxNBE2R3v8VCJXui5kfK9IZ60tHHfxAROTh9Zc3cZXf/he7FQQZnDzDuB21uSTck+xi9AUEwxTPj948NmQzvI/lOh86XW52/1PUDwb2dlyjUc4yOT6c=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by CY5PR10MB6094.namprd10.prod.outlook.com (2603:10b6:930:39::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8445.18; Tue, 18 Feb
 2025 18:05:07 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8445.019; Tue, 18 Feb 2025
 18:05:06 +0000
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 68/73] bus/usb/ehci: Define GRUB_EHCI_TOGGLE as
 grub_uint32_t
Date: Tue, 18 Feb 2025 19:01:14 +0100
Message-Id: <20250218180119.16617-68-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
X-ClientProxiedBy: WA1P291CA0016.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:19::27) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|CY5PR10MB6094:EE_
X-MS-Office365-Filtering-Correlation-Id: 8a1849cd-dfbd-4063-7815-08dd5046c68d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|376014|1800799024;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?D+Dhan8WPViRPzZI9CTVoVsHFt4uyNUa1cmVWE40IqWVrX8C0zo5r4zbCzyp?=
 =?us-ascii?Q?I+/Zv6TSiCfdJXpGIPE8fxQhvIPdOWUd088Sd4cahFs67Ku8sbEJnMsI90Ls?=
 =?us-ascii?Q?p+GvUmx/g4qdtXfPYvhGIWLuAgdWeuR7jQ6iMNkVnAjKINBY9OcdBCFMsADU?=
 =?us-ascii?Q?oK4SOK1lfUKN9272LJaidUZ7MnagAxlsAT5IqkoSOgtdqDb2K22fQl0L2XSp?=
 =?us-ascii?Q?N9Rbe5Rj0bc6Ul1+kbRx17hRHDs++jc5KeSn/MnXb59y9s1nPcPkg+7oRCxy?=
 =?us-ascii?Q?f5cx3HgCRUei55MUQ4DAL5FWPcR3w9FXqwUauo53lpbBk+nSTSeE/IN0vg6w?=
 =?us-ascii?Q?V70dZFDz2ayT3Ciq0RLviCy2oU2I10xa9cwOubJDSV93Flpm5TbS2U9Zfc1B?=
 =?us-ascii?Q?rFSCc0ixv+KatpY9VkxYgR5g8ysmyTIFZtbcfCzP2n8WOkcQrJkOBtUWFSlT?=
 =?us-ascii?Q?OYMbrm3frOzEEKuGoedCcNbmv9W+7n4BLp949nIVu2oo9tHv5mnOjfaI/UNh?=
 =?us-ascii?Q?Be+lQHyl5JF7OE3Sfd3p+NQQPpTrofFWUIM0HcQLJwAROTxbXjS4FOyzgPqM?=
 =?us-ascii?Q?eRQITXw76v3X2K4tYFs3auyo2bHukiin7ie1ERS23iDeFkVCtKTI7LBisdvR?=
 =?us-ascii?Q?a/AOm48vK/gCicJlLyFm+udatisGJ9nDVomLxEWVaxZe4Ru/T47CUbwihtsS?=
 =?us-ascii?Q?6f71nNpDmNf6G+ZySESKe2yY/WW/L8INskEPOSCQY/WY+V+3X3WlJD/dRJBJ?=
 =?us-ascii?Q?aG6XHHWG4vTnHuK9KhvhpgqZZU+3K1o15Xb33p0HHPK3jChx7T4hFTdHFdIy?=
 =?us-ascii?Q?HTRTadHRQqrMINdb0LxyOH50OeYClskgxmi9WHpsr8ztTjycv52ln7ruAxsk?=
 =?us-ascii?Q?uZyk0XcgAN93A6URY8HuV8aP3PkUlzs0KZsHIIvPMNAU7X34nBtw3eqj/rzV?=
 =?us-ascii?Q?E6Z3Oz1UpXfT2w/DH+ehp4oovgGhHcPXkiqoxe4ohdkRPrzpd/BeulFrrIym?=
 =?us-ascii?Q?ceCg/AcmczMgWUru8jGG9uNuZvQTT6vggX4qiOP+kcmGjZZz+HWu0kF711Rr?=
 =?us-ascii?Q?Q0Mc0ooQCvudCyOmpfM7WmkDbhwhAZJ+Y8rBN8u0704buGq9hKDXQVpHIJRa?=
 =?us-ascii?Q?2zvji0+o0orqB99T/s5Gra227jkcjn6Fdk8Cwaw/4gpFSVrRWNBPuavVsuxi?=
 =?us-ascii?Q?wxUQeox7tgA4OYMygGEAIIz4pWzS2d1IoPFUDbpwKxYcrjhfKGQBnIz8/3yW?=
 =?us-ascii?Q?8XCUL9WMtkVbYhwGo6+JwU0CjB/gBs5MMrhz0Gz+nYM1jssYx1GwVi8lKnWO?=
 =?us-ascii?Q?sbA6uCjb2rmutqQ0TixjJ0Gb+q4NUMjamsDs+1Qq189JeXG3zvYKLWdFLaAu?=
 =?us-ascii?Q?Sz4RGohTeLW3z9wQVZ0wox2E+Uia?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ZguDKJM9hQygy3ufG9jw1jLEcA4/wzVqRS1tv3smBpYzganRzV4u1ZYJe4Ju?=
 =?us-ascii?Q?A6/shWmzRCPHj0IS0yeqIxhrua7MO9v6nG417kuiLc1l48GTJ91GdtaqEifm?=
 =?us-ascii?Q?xElqUW2uBaX5oMyIlTzL2FNaviq+g9QGJpdzd7mNJFnkrl4krI/mhK8CxF77?=
 =?us-ascii?Q?Azj36qtxdUOVzQybXW63WlOYsapqGapSJjADk5jAhZNuvQnckVLck8Zt7BYB?=
 =?us-ascii?Q?lyo11f4YIbNXP6ZhDZ5lXooNNKYgyALGcTUqePExI7NrezY6HYAn/AOF0hxI?=
 =?us-ascii?Q?XlUNvbiEftNpPrykdGAB4AIe1mARfy21LVwcFjx8bNCLB7gcBl6Sea1yUPiy?=
 =?us-ascii?Q?C863fG0LqkZvWOFsc8/XjP0AB2nlMALOeSnoAePzAb0l+OidcW1crCr7Q6N/?=
 =?us-ascii?Q?cGYLPKoLmlHrSn+rQGKVG0aMEsmukTonS/646RuNFC1+qLGO3NUvQLzVXWMb?=
 =?us-ascii?Q?R/heBLhxj3PhCyIySHS1B9pfxb1GCTFG6o/G+0wCcgUl3tTHjX3FPQcpqBZz?=
 =?us-ascii?Q?oq7Cyxv+vxPWUxd8ELn3PTLUSqc49iEySjOwdZvxzm2hRhMVUPDWW/FoKCgq?=
 =?us-ascii?Q?zmFPXMhZOHcQPUFXd8KZfTKONxo4PM+KmFZ0GhHGpyhVWp+a3yaS7j0oKbV/?=
 =?us-ascii?Q?2MfxrCO2TxmfTnrPo7XPVIvsUDZdaYkbszSD8yprQffkP9xbvCKbkYLjvtdC?=
 =?us-ascii?Q?TSnutawpIT5yuTB/OjmEi3Ko/woyJzOy56Kn9x8E3s5gwzZgwWgHaMGked5Y?=
 =?us-ascii?Q?kghsU9Vt77Nw5EJV8tALNWbXUkhOuRuKsKzcKpnJ7WSO2Y9HNK5Ee1VpszfR?=
 =?us-ascii?Q?smOgiz4BZRN5pvQvlC8wIKRYliHsVaoQKr87ibeyE1InmAwDCP0627OMQJFR?=
 =?us-ascii?Q?hF0ULq2qBkYc/tmQl7u+brlSu8ETR7liZ93LpppaJS41VRSvR4b2RN9/HWhj?=
 =?us-ascii?Q?KzuSRySDe6v33SdnQxapjGy9s6sThE7zzhSdTi1MFTORS5v7Nga5XxZrspnn?=
 =?us-ascii?Q?k+Bl9x6GwaAW9OaEBxKLLEtcc3ed0NiTGus1pNVrlB6ebSmzB2vgI9to04Zo?=
 =?us-ascii?Q?ox4OgwztsnIhZtLNnHYsw8TbTb28EVXB3LPUfZ7dh8yUAsswztbF84eKbOfD?=
 =?us-ascii?Q?Z16gExGwaciJ0belApHZndgNMqW03izU28NHk4Tta1jrFwnKI/u0W/PA+S7v?=
 =?us-ascii?Q?qOeWMFEGV+hiqmqq52Pd0Dp/VX+cfoI7ATG8AbPt4kTctnf17PIB67aDBZ1J?=
 =?us-ascii?Q?ZoVk/GpaV3J5IYq5hgl4PXr7f+Kn3xvAhIlOBhXA1Q+RPCEnfinVgGujS8I6?=
 =?us-ascii?Q?5GVdUSjQtEihkg5PdFL0nGE41a/Igu6WYq0b1x4nsYkKkXjc0burLVwiDSfO?=
 =?us-ascii?Q?K9awxunI050lFDk5/n7kzL1fz5WZiKjeGgEJskNlmWzsgEyDTcLMAUVnSyye?=
 =?us-ascii?Q?FPn6/A3VIb31Fi6YMYITxZUHRLNMpcp2MIZD1G5RBxDMlsxY8Ud4Ljlm2VR3?=
 =?us-ascii?Q?FCdPFytdJez2jx0kOAVehWLR2e7WMhK+TjDbRGssuXNtTRxBw4V9DQNcRpoT?=
 =?us-ascii?Q?dx+r+CR7v98SYyI7OwX8WzVEmxEkUmd6e1aqt6P++WUj8YrzqB2+z3RU2rmG?=
 =?us-ascii?Q?Xg=3D=3D?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: 696SBophN4CvC2j9jU/mkdYWKCuYHR/j8r0BS7LK0DHAqOGi+T0C2WXGaISc7KScq2FHK45OlJoSOJ0WANNf2t+szOqn45IjKl2cykss1AzxPelqrbPQhjqsbyZtV+6neM9BoAyZy3knxEjKt60OWTdlwYRaM02Isj2VE5DLOQB/g02gHOlmJOuter3SdxzR3+fFvgm3k7aLgGv6YwnaOQ/tV+h3T5jxXFRTKUGCcoytvo3EbATrSRUiI8XGZHMfNrbbFuAB5P41KqnGgrQKKRPcyf8jQLZVv8t+KdbIOR2AL7oJO7jRKd0HkpLXirOaTdQYluPB+LykJU3Jvp/EJxB8RLRa5/Iyn5Wox+M24eovO442d8z5DgDtiN6SazTLzY2ot/tR0KfanCTT+FXhdjTyMwcJ8OlKyvt2Al6xqRm039Pq2to60ua4iE3DhVJxdFvUbUchIKRnKvB27XlbtcRcUNLPTB2e1v+X9d07jhXYe7iursjAiiw6FQZxwoHh03sO0qU2y6ymPo1acJDHohVDiY7azpq93QavLSUKdnWF4RmJTDJ3cUhhtQI1aCI47Jk3wh2sCkRU8Xkoazzpe37N+TC4QdwPlkCUiPnPbP8=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8a1849cd-dfbd-4063-7815-08dd5046c68d
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Feb 2025 18:05:06.6316 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: UEZ4fpHx/ddWY+s4ijz/2XMQhKbo7WXZszAZ1oC/m7+FUIpviyyuuvr4BRpA6K873nJEZU+boJ+Uyxgyha/ArQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR10MB6094
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-18_08,2025-02-18_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 mlxscore=0 adultscore=0
 spamscore=0 mlxlogscore=999 phishscore=0 suspectscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2501170000
 definitions=main-2502180127
X-Proofpoint-GUID: KAkz9zh4ik6h6Z-m4M5X-U_ChCRnVJmQ
X-Proofpoint-ORIG-GUID: KAkz9zh4ik6h6Z-m4M5X-U_ChCRnVJmQ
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

RnJvbTogQWxlYyBCcm93biA8YWxlYy5yLmJyb3duQG9yYWNsZS5jb20+CgpUaGUgQ292ZXJpdHkg
aW5kaWNhdGVzIHRoYXQgR1JVQl9FSENJX1RPR0dMRSBpcyBhbiBpbnQgdGhhdCBjb250YWlucwph
IG5lZ2F0aXZlIHZhbHVlIGFuZCB3ZSBhcmUgdXNpbmcgaXQgZm9yIHRoZSB2YXJpYWJsZSB0b2tl
biB3aGljaCBpcwpncnViX3VpbnQzMl90LiBUbyByZW1lZHkgdGhpcyB3ZSBjYW4gY2FzdCB0aGUg
ZGVmaW5pdGlvbiB0byBncnViX3VpbnQzMl90LgoKRml4ZXM6IENJRCA0NzM4NTEKClNpZ25lZC1v
ZmYtYnk6IEFsZWMgQnJvd24gPGFsZWMuci5icm93bkBvcmFjbGUuY29tPgpSZXZpZXdlZC1ieTog
RGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KLS0tCiBncnViLWNvcmUvYnVz
L3VzYi9laGNpLmMgfCAyICstCiAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEgZGVs
ZXRpb24oLSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvYnVzL3VzYi9laGNpLmMgYi9ncnViLWNv
cmUvYnVzL3VzYi9laGNpLmMKaW5kZXggOWFiZWJjNmJkLi4yZGIwN2M3YzAgMTAwNjQ0Ci0tLSBh
L2dydWItY29yZS9idXMvdXNiL2VoY2kuYworKysgYi9ncnViLWNvcmUvYnVzL3VzYi9laGNpLmMK
QEAgLTIxOCw3ICsyMTgsNyBAQCBlbnVtCiAKICNkZWZpbmUgR1JVQl9FSENJX1RFUk1JTkFURSAg
ICAgICgxPDwwKQogCi0jZGVmaW5lIEdSVUJfRUhDSV9UT0dHTEUgICAgICAgICAoMTw8MzEpCisj
ZGVmaW5lIEdSVUJfRUhDSV9UT0dHTEUgICAgICAgICAoKGdydWJfdWludDMyX3QpIDE8PDMxKQog
CiBlbnVtCiB7Ci0tIAoyLjExLjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcK
aHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
