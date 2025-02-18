Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BB4FAC021AD
	for <grub-devel@archiver.kernel.org>; Tue, 18 Feb 2025 18:05:27 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tkRxY-0000R2-Tq; Tue, 18 Feb 2025 13:04:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRxN-0007zD-NS
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:04:30 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRxM-0005LX-17
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:04:29 -0500
Received: from pps.filterd (m0333521.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51IGMcgc014034
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:04:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=3eF/IaW6+T45QEuGtM
 zhRsX7ujN9TQC5DXaPs+gOUxs=; b=anqME9sJFoNNVdYObzbRNso/AHukLZpvRG
 ImQ9GZbCtpfpkI6cg0lTSL90ns/+cIm+PzhaOnyKJgqrMFFqPglUBBNNi/BfUjgs
 8hGtcpsXO6NSW0McLpks94F+RMU270Gb/FaWPtDx5FozvMGAOMDWYEUUdC2uDmxn
 +FY598gE5fruSvEFzsNT9+f1XXLH5zpPJD19chNX+qXNR16TAMOHbnmEZiwG3SB+
 os/qzLL1sRFYchf75YEm9Zifo9LM7ZyUzSNiHbuW8jMTax96suDHEUU6wTCdgltX
 nXX/oU5WX7ZtjRy32SUuzPTyTHMszICtSJ60LvXGxWXFE+o07aZw==
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 44thuaf5u0-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:04:16 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 51IHxGI8028125
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:04:15 GMT
Received: from nam12-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam12lp2172.outbound.protection.outlook.com [104.47.55.172])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 44thc95y4f-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:04:15 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IWWYaHnpRn+1aSEbO/WPeTLDkvjuigDeq0Vfbf8NajAWbWjxo+AoGkwH3Fvd2Xd3iDMV5g/nwsIFSf6UHSoHnZ9AQKC3WJH6RAzHGcJNrY1ft68TqIbDbV1+vyaHVzCwpsuALmDSRd4axqMgWcczOpaU1YBvaWSrFWKhfIwrW4VWa4eazqT/3N/pSzMrjYCJdBDEQSG2yfbyfUMCLigmx1f0VLbOKCgmRX9QK+frfCT8JO9nyqcYOWn78yiMJGrwEd3fveoAOzrC993SM1T0szYqwAXWmUv/rezm/lrhs+KsfN1wgjUeh6+e9mmyaLMNCPh/LKfrn6aPuFJo7m2PPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3eF/IaW6+T45QEuGtMzhRsX7ujN9TQC5DXaPs+gOUxs=;
 b=vbxDC99GkNwSgjIvS1zpQ1/zM7MRYpnjJxlFQjhQ04P1/TDVDd1nJRWETnRSAxK5weq5BbNDpK38RFsrR0huGY+8x2yN5GGzmS2rvPdiSFIPu/Q+G3Z19vqy9SdpzLzEscje9N+m4cYYbffXmql0u11SOm/AEDu5PH9KGPiDKbqgjW53YHeL7r/CSLH/4G+JGISs8QRCXUtwJjyzIOPnHgz2L9fIfmuPh0XK0vYQMpnFI84XtwOJBYS4ASmHsEzl1sZc4TXZw7Ufbgf70JEEWPMbkdq+c0yrT4C7QnvOZVkYdJeiAhBEU/7Z63apejDPo9qxEY+xhfWqYTgxFwuMgA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3eF/IaW6+T45QEuGtMzhRsX7ujN9TQC5DXaPs+gOUxs=;
 b=B7b5N6wko85NlTDSZKPNlt5lMOhqenDXclGOX1C5J0sgO9I4a7+Ha+shZyoMYXHK06xQo2zSJ5fNQNUSiy319M9SinXdhqFcFzLh1jzShch/dZU56ZL8C0F+w4P2JHMT2uBoP3UE7rNkBXw5wnxVES3XugPlvqZsQNngoLPqh5k=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by PH0PR10MB5845.namprd10.prod.outlook.com (2603:10b6:510:14b::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8445.16; Tue, 18 Feb
 2025 18:04:11 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8445.019; Tue, 18 Feb 2025
 18:04:11 +0000
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 51/73] disk: Prevent overflows when allocating memory
 for arrays
Date: Tue, 18 Feb 2025 19:00:57 +0100
Message-Id: <20250218180119.16617-51-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
X-ClientProxiedBy: WA0P291CA0024.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1::26) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|PH0PR10MB5845:EE_
X-MS-Office365-Filtering-Correlation-Id: 8d21bf8d-0f05-462a-b1ad-08dd5046a5dc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?fVYWZlWZVAjCW/i+PiVSF38uBF+R6pzZkpvHebqteLEQdyciTsyaxdOhc99Y?=
 =?us-ascii?Q?u7u8Ovfb1TjDay/umB61ANAk1HDPvoGXAI9fN7FN1KjH6YvxCiXEpy8n7ROt?=
 =?us-ascii?Q?wr2adV2vtu7EHKOMAUXOb+lufcXyEa4qdgDbQ60EvPrmm/aSOeBCnGTku7WO?=
 =?us-ascii?Q?veP//pBw2eo7uXdQNnIV5DV2KkIqo7HNc/b7B0UR1hJNKBtobJMRDwQo7t3o?=
 =?us-ascii?Q?f2ArQEf+9rUbvbKTdjdH9m6ARIbA9GrKLMxQO9HlBwTq4wFA1uu50t2ERuVS?=
 =?us-ascii?Q?y+j0Hy96XarjAGUeKU4Nex+ClBsfTiuMXr8mHhdvhAb68/fFeikxhkpatS0b?=
 =?us-ascii?Q?1kDdDK0HF+PQQNwyGvr/OkZ2DR4xw+WHMy6sl6LulGMpbhVEl2IhBNdnZBGa?=
 =?us-ascii?Q?wFTUzIVgnUCHqDMgZEGXPP+NjQwfPqDuQZNUrEaKw0ebasYaSD/VaGZbaeHm?=
 =?us-ascii?Q?IQLN9MjLIbGFmpMWl2J2W9vuaz0yv8c5WZgDn/4Fd8bZMfuItMRH3aWPk5PN?=
 =?us-ascii?Q?QjxcpiG30UF22z6Xd2kVnPaKFcnwNR6Od14zuruF3rR6nzJpG7XG06JLmKso?=
 =?us-ascii?Q?SqMPItJGc5qnOeXtIF5wNc1lZFrV2mx+9fP2odLcFLx/tDkTaE4cpO7WiHtE?=
 =?us-ascii?Q?qjLH+/wF8iqBnoVjejLCrujZX3d9w23Iar4CjEpUt2H0Ii4qXESvz1cMM2DZ?=
 =?us-ascii?Q?ZBHyvx5zy4QqLcI5IGZz6kAApl1I50ft841VxpJ05zqbRmkz14ggcr6Y21Sm?=
 =?us-ascii?Q?LWdkNvlViYzEuhyd2bt7qV0Zou20WEfBqrBZl2g2sZn+lEzkWoqQFOZRa1FK?=
 =?us-ascii?Q?FMm3Gb8wmvi3LOLSNFySlq/MQgTXkA0C2wdohvH/kNOShNsbo0yZLVDaA6kA?=
 =?us-ascii?Q?lkGURV0xHZjPRLYJxWg78DLBgR42BtXf3zNZKEGX/H5Nlg311qkewViTvacr?=
 =?us-ascii?Q?AhoeZaIShd1z4sVdN85MVyhQWqSQwsbyz7WQM+iMDvcqCmgPHN9YkwDsBRVU?=
 =?us-ascii?Q?5ekXkQRNDhfr5RT06H/hhcGnaeBIG5ZAxcfSR9lT23iNz1SXRare/CBX9uSN?=
 =?us-ascii?Q?O2modgQ8FYCM1wTzTTTXoG/rMM44jBfGAxZkNx18gPyF+fk4Jkxoh48owZn5?=
 =?us-ascii?Q?DEc20kfSyko2fXwvD9qnlyJH9o5Xf9XRuFlOpElDmiRllsqrvasJlUCQH6HR?=
 =?us-ascii?Q?9D55d+LSJr1RL6OoEsQuUPfraIcvijI9p8d02I3tfZPVcmnlwr4fV7txOK/Z?=
 =?us-ascii?Q?9vNl4xfeYvyfqRoUzg7fwsHNe+sm+Wx37KtbDtegcPMXkxNYtfd6B4Rx1Nt+?=
 =?us-ascii?Q?7sl9eJM51pumNJlHEn+S956X0duIfBOuobNPrKAxFdNfvnEvT+dSabpLLbUb?=
 =?us-ascii?Q?8a89rFh2FWQ4nJke/+Uv8mjpXxxa?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?yurWF1xXw9VvhGGmw1i3ogqcQLWc5RSKnRzytsNwhs/PcIGdD2ZG+VGHmQFP?=
 =?us-ascii?Q?WcLwVjyw+P6QviqjxBCV6vg2EHK1JauCYqf3vxF9tn9IhVZztppuD8oSgQ0W?=
 =?us-ascii?Q?cUTsZKeUJRw6zn+8NxbQeh3q7kCxZUD04Pu74rc4+P8kyod/clx12/Q5zC9l?=
 =?us-ascii?Q?ZwnaVx28zuxEC9CUVlJDCIYboQFReWQxM/zuNZUeyGt3dca47YfptoBcJtXe?=
 =?us-ascii?Q?B279vhJUfIUSfVgM+RAPZZVgHh7x27QMfe0MykPnIyrMagXZQm+BsXLA2+A2?=
 =?us-ascii?Q?HHZlmq1LCS+CY/dYDoB8YxofgSMGknW2s+mhIP+fQGx1P14fdORv4ePCDQZK?=
 =?us-ascii?Q?8Odxph0chXLhPbq1p9mHt7wYLvxocWy+g8bSexWElY89tquJrvqaEyv+IGVC?=
 =?us-ascii?Q?oRLHQhh7cSsdMuP2NCveJcttjNEuDWu0TXwcOEsImaCCm0PAYcgiwwLJDsRg?=
 =?us-ascii?Q?ljdxx2H+NUJl8BNMyxJbYUoOHsnH9ym8JbPGo+7ciGbx6vYy2TwWmlwLy09q?=
 =?us-ascii?Q?+AZhSi5DPUaLZneLbcJ/Svm5Rpue4nL50Xca/wc8mlBsYJx2VUFRX4DYqA44?=
 =?us-ascii?Q?kXGZZgKSgW3pqwsaHU+8ChN4WBLsULU6uMFq4gg31JskbplrSTdr2hre1tbO?=
 =?us-ascii?Q?m0scZYycU7lEwiY3FbmnDwjldD7YNwnMKJgV3BuAkqAmhGaaTvCwMVIS0rL5?=
 =?us-ascii?Q?jyp9xYvsSlRZ8J+loHcj5bf6PlOdLqR0cUhaDQQ6GBZVDbtxlA6eOubCiIgZ?=
 =?us-ascii?Q?4ldJXSyIepxFKyk5xuHxgUF8DoGE9RvV3gSwbwqDl27xuFXMsLr3EV+IHAvh?=
 =?us-ascii?Q?Gq/M1aFTECxzU8oVQX0o6N4k1PFEHlKblmrgj9DzbAhPz33X1QePgyMWn26k?=
 =?us-ascii?Q?pLF+luXM4bWyQ8ZhukrH8Or3u/sL/5i0AqC/qhXPzo0ydBhpa7mv2k6gkC0o?=
 =?us-ascii?Q?ODZ44Jvkff7wOL3hN4GofKbu8i/8SA8C/Q871y142c/yB0ifQRKJtCHJoWp2?=
 =?us-ascii?Q?gFYm3rv8nX2fL8ZHvMXKKA1VZCHPuKcSzE2x/zKe6/D3Lait6XGfpck322m7?=
 =?us-ascii?Q?fAdYWvthPsS/2g0QgLGle3mo+BiU7/KOeLGayR5BkMfiPbybxfu86kqLWbfN?=
 =?us-ascii?Q?NlcdHwT+Dk8ujll+5s0S2Y7XNuHx6CNpy+6lMU2HCdFee2Jre6TQGYGLjaCf?=
 =?us-ascii?Q?NRlVzaEEo77CwSnbV0bkvyZFkngmi2suXCc4aGFjmYQ/G9QHbr+fBecgI7kI?=
 =?us-ascii?Q?7/rR9Z3+KsG13eJQYZ03uoCyxvFFK2rZWs1quQ6yyJTJKxLHVDYHEsFdaSAG?=
 =?us-ascii?Q?wKnbH/yQvnnDwBhA5cB1NTlVlNpKRVr1+fPaRxEaUk4uO16b5Dux7rkylLh7?=
 =?us-ascii?Q?3jXtwF2LLdvzeWGpZPQLp/En6Re0bA2T3SNGQ2HD4LJNy68kd0ogWopymexR?=
 =?us-ascii?Q?g/QbfvL1FE8Ls2vomSaqfwHCYoO/vHv7hvw7lD1hWgH4sUqZinOOgB6g3idZ?=
 =?us-ascii?Q?aDRobs1TCWxu4sJjR7vnNpAfQ9oNhrY9Wu6HB6Iv6lPZvb/Q57HGQJ1joYS+?=
 =?us-ascii?Q?kVFxs2rmYuUwM5s7kD1+/TtYvZdZ1rMzQoGoNeY6bCKRGVH/9/px47d/4xhI?=
 =?us-ascii?Q?Gg=3D=3D?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: 3s95lgBDIR6uf85FU6b9EF2oxbOdUhy7JFNWRY4WPhegK1nzodlTsClglmaX7oMtR6iZvdUj/f0CgVOQ9YkTB0FSKvMI9uBBZGtWFaCQu46PQZ3hkn1falA8DA3ZrvmMOQEO+9HXHby/WZiuWGFkEWBfmJjN+mAuORMOHt5sRzVU4m0MVW73UyKa4dEhMqviYcfSXr1VV135QYROK4Wjq8gLH2k/aonLxhcZ/cXZ+TRsoMgeUB5G0JN4ERmXcDr2lBRlX3sr+h83FpwyEZT3uyB9fnbNzHGgyW7k0dp2Drq61OpqgY47TyZgIVsvAYINb8pCJXX+fkPiqKAE5fgnDBk99orWSpMFJrbrUx2AGkf1u4WmvhIo/Bu10HKQlX2SN1HZ09AhSvPoJ6Mqjex+Pgf1Sf2g+KYKNoSuneIPtfkgB9WZwEumYyOCTt6Ystzm0FuLU3dE/8eOyuQr80MqOFplFoqFz8oOuo6UOPQ7JMdJo1eLYILj8bCyhDGR6YSrjqfbRqqcrJRA3APim/h5PP66wANoa/OjQFHOW07ZfqHdDk0tTysZfuKZoMkiJ2JViBx06873As6fPY5Qn+GFtGUH39UwQIcYuvH7qsUrDyo=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8d21bf8d-0f05-462a-b1ad-08dd5046a5dc
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Feb 2025 18:04:11.7788 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +bdhrKpsuIRoO5ro6jn27xRYI6au98p8NvrU8dwQi7KKXa52AJtv41VesybG7XcXzgUNQjZGn2EB+HgV+GPccA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR10MB5845
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-18_08,2025-02-18_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 mlxlogscore=786
 suspectscore=0 phishscore=0 mlxscore=0 bulkscore=0 malwarescore=0
 adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2501170000 definitions=main-2502180127
X-Proofpoint-GUID: 5H315CEGBlK4tlr63ey2OToeEVuHY0C8
X-Proofpoint-ORIG-GUID: 5H315CEGBlK4tlr63ey2OToeEVuHY0C8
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

RnJvbTogQWxlYyBCcm93biA8YWxlYy5yLmJyb3duQG9yYWNsZS5jb20+CgpVc2UgZ3J1Yl9jYWxs
b2MoKSB3aGVuIGFsbG9jYXRpbmcgbWVtb3J5IGZvciBhcnJheXMgdG8gZW5zdXJlIHByb3Blcgpv
dmVyZmxvdyBjaGVja3MgYXJlIGluIHBsYWNlLgoKU2lnbmVkLW9mZi1ieTogQWxlYyBCcm93biA8
YWxlYy5yLmJyb3duQG9yYWNsZS5jb20+ClJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmll
bC5raXBlckBvcmFjbGUuY29tPgotLS0KIGdydWItY29yZS9kaXNrL2NyeXB0b2Rpc2suYyB8IDIg
Ky0KIGdydWItY29yZS9kaXNrL2x2bS5jICAgICAgICB8IDYgKystLS0tCiAyIGZpbGVzIGNoYW5n
ZWQsIDMgaW5zZXJ0aW9ucygrKSwgNSBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9ncnViLWNv
cmUvZGlzay9jcnlwdG9kaXNrLmMgYi9ncnViLWNvcmUvZGlzay9jcnlwdG9kaXNrLmMKaW5kZXgg
NDMxZGIyZmFlLi43YTc4NWE0OWMgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9kaXNrL2NyeXB0b2Rp
c2suYworKysgYi9ncnViLWNvcmUvZGlzay9jcnlwdG9kaXNrLmMKQEAgLTE1MzIsNyArMTUzMiw3
IEBAIGdydWJfY21kX2NyeXB0b21vdW50IChncnViX2V4dGNtZF9jb250ZXh0X3QgY3R4dCwgaW50
IGFyZ2MsIGNoYXIgKiphcmdzKQogCiAgIGlmIChzdGF0ZVtPUFRJT05fUFJPVEVDVE9SXS5zZXQp
IC8qIGtleSBwcm90ZWN0b3IocykgKi8KICAgICB7Ci0gICAgICBjYXJncy5rZXlfY2FjaGUgPSBn
cnViX3phbGxvYyAoc3RhdGVbT1BUSU9OX1BST1RFQ1RPUl0uc2V0ICogc2l6ZW9mICgqY2FyZ3Mu
a2V5X2NhY2hlKSk7CisgICAgICBjYXJncy5rZXlfY2FjaGUgPSBncnViX2NhbGxvYyAoc3RhdGVb
T1BUSU9OX1BST1RFQ1RPUl0uc2V0LCBzaXplb2YgKCpjYXJncy5rZXlfY2FjaGUpKTsKICAgICAg
IGlmIChjYXJncy5rZXlfY2FjaGUgPT0gTlVMTCkKIAlyZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9F
UlJfT1VUX09GX01FTU9SWSwKIAkJCSAgICJubyBtZW1vcnkgZm9yIGtleSBwcm90ZWN0b3Iga2V5
IGNhY2hlIik7CmRpZmYgLS1naXQgYS9ncnViLWNvcmUvZGlzay9sdm0uYyBiL2dydWItY29yZS9k
aXNrL2x2bS5jCmluZGV4IDBjMzJjOTVmOS4uYjUzYzNiNzVlIDEwMDY0NAotLS0gYS9ncnViLWNv
cmUvZGlzay9sdm0uYworKysgYi9ncnViLWNvcmUvZGlzay9sdm0uYwpAQCAtNjcxLDggKzY3MSw3
IEBAIGdydWJfbHZtX2RldGVjdCAoZ3J1Yl9kaXNrX3QgZGlzaywKIAkJCSAgZ290byBsdnNfc2Vn
bWVudF9mYWlsOwogCQkJfQogCi0JCSAgICAgIHNlZy0+bm9kZXMgPSBncnViX3phbGxvYyAoc2l6
ZW9mIChzZWctPm5vZGVzWzBdKQotCQkJCQkJKiBzZWctPm5vZGVfY291bnQpOworCQkgICAgICBz
ZWctPm5vZGVzID0gZ3J1Yl9jYWxsb2MgKHNlZy0+bm9kZV9jb3VudCwgc2l6ZW9mIChzZWctPm5v
ZGVzWzBdKSk7CiAKIAkJICAgICAgcCA9IGdydWJfc3Ryc3RyIChwLCAibWlycm9ycyA9IFsiKTsK
IAkJICAgICAgaWYgKHAgPT0gTlVMTCkKQEAgLTc2MCw4ICs3NTksNyBAQCBncnViX2x2bV9kZXRl
Y3QgKGdydWJfZGlza190IGRpc2ssCiAJCQkgICAgfQogCQkJfQogCi0JCSAgICAgIHNlZy0+bm9k
ZXMgPSBncnViX3phbGxvYyAoc2l6ZW9mIChzZWctPm5vZGVzWzBdKQotCQkJCQkJKiBzZWctPm5v
ZGVfY291bnQpOworCQkgICAgICBzZWctPm5vZGVzID0gZ3J1Yl9jYWxsb2MgKHNlZy0+bm9kZV9j
b3VudCwgc2l6ZW9mIChzZWctPm5vZGVzWzBdKSk7CiAKIAkJICAgICAgcCA9IGdydWJfc3Ryc3Ry
IChwLCAicmFpZHMgPSBbIik7CiAJCSAgICAgIGlmIChwID09IE5VTEwpCi0tIAoyLjExLjAKCgpf
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVs
IG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21h
aWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
