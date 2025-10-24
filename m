Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A8E08CCD1BF
	for <grub-devel@archiver.kernel.org>; Fri, 24 Oct 2025 20:57:36 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vCOqf-0005lX-55; Fri, 24 Oct 2025 16:57:21 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1vCOqV-0005bO-RD
 for grub-devel@gnu.org; Fri, 24 Oct 2025 16:57:11 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1vCOqT-00056v-TK
 for grub-devel@gnu.org; Fri, 24 Oct 2025 16:57:11 -0400
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 59OINChu019973;
 Fri, 24 Oct 2025 20:57:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2025-04-25; bh=/2RCNzLvUUNHP4TOUS
 BqIkf4UQnDF+xqOBmbphSzxWI=; b=Q3lArDiwD/1mj+lrcPTpsi4o1Tny0TXJ4j
 mt18/YoRGl7MSQoB4Y4hxh+9pVm8SHIaNymiTOOlTnIsdwqojU4Ek1RTZ2J78DtE
 HiGgIXVS/ttYuEw0rbsTWG/5QsEYBAZsuRCGoq7tvXXrhpMIJaJhSw2ALqQNytin
 qfLtsfuTmM+2mAfFbhonOc+Sr5qi9I6riJBVQQrJTsoWLBk8Q1eFEzwn0da0yCmU
 Fre7mMBZPzxwXN/lSLgwQXe0ThePw6hjuwwjk6x9wwNi0JucEIhRw7g8j/Hlz4pz
 UwsuPJMVx9+mxUynRFL7kLWR4sxZGc9hqoGcx4n/KqbRiY+BZnmA==
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 49ykah3c6m-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 24 Oct 2025 20:57:07 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 59OJkC4X023296; Fri, 24 Oct 2025 20:57:06 GMT
Received: from byapr05cu005.outbound.protection.outlook.com
 (mail-westusazon11010039.outbound.protection.outlook.com [52.101.85.39])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 49v1bhep89-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 24 Oct 2025 20:57:06 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=igSbtiougaP4JScg/JZs02ThX8nbzAsxY9nwUwiXyC7LsODHl3LVHryO+8BVeZCvPtzxGFGscULX9vkIT8J6NKHKbrNsDzawMCuxO/MoIjklXngRJEBjHTTK8Jsivl5kGqQMjQ6aLz2E1E/BHHdDklV6cED0JVsW5iV3RT/pp5wB7YxpoWbBGpLjuX4BCzsadUdiCJunWb7nJzGE6BKZMFdND1t081hhSPbt2FTwRXszi1OfQZaO94KueRhlctc3HpSUwgym05daHXnlNWeZMAVC6UOrmpi5mWSEqa8grMe2uz7gcovLfJlRFROM0kCB+9FHXUDdtu/xIkCUZl/lzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/2RCNzLvUUNHP4TOUSBqIkf4UQnDF+xqOBmbphSzxWI=;
 b=tXwDz+e/YQ5YGlZV9PJtTeu+8/gxHpCpic6wyTDWchTqpWpMmURwmzY/7QocYjTeVvXnHv/2DbxJuHUNxoJ/wWRx4Di97XXkjBOAh1HJ/zRiLxr0pbWk4hrihZFVy3mBJtRZKgnUvRphIixGDlhz+XAySpzwITl50acmFGMN2Z6V6bCLi13JrNREc0qID6IuzGfdrtllI9coPZ5AVJgQcwWk62s2v70umgV2kcPSwovPgCFfkRa8C8RYlCejUyOaR7cpV7GjADgxERjozYMx823kcy1t6Z3jMUIml6Oo/XblOGDpJfPUm8dizScI6Gb80J1XXw0ETiisSONqknc1KA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/2RCNzLvUUNHP4TOUSBqIkf4UQnDF+xqOBmbphSzxWI=;
 b=X9Pb9kpPpBdpAMM4zzGV8TTWuavuAKbHBIdZwgpJnfR2lgS7jijMVZSvjEQz6tESUh57sFMR6+NCai/TNFHY41Z2KJ0Ml6v0ALDhXxKe1j5WZW0O0sS+NPu/jaCdFjpsxRcqAMx+ROM0im89Qt/B3DwoqPAgN9pqgI6H/kZunOI=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by CO6PR10MB5556.namprd10.prod.outlook.com (2603:10b6:303:143::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9253.13; Fri, 24 Oct
 2025 20:57:03 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b%5]) with mapi id 15.20.9253.011; Fri, 24 Oct 2025
 20:57:03 +0000
To: grub-devel@gnu.org
Subject: [PATCH 1/3] bootstrap: Fix patching warnings
Date: Fri, 24 Oct 2025 22:56:30 +0200
Message-Id: <20251024205632.15108-2-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20251024205632.15108-1-daniel.kiper@oracle.com>
References: <20251024205632.15108-1-daniel.kiper@oracle.com>
X-ClientProxiedBy: BE0P281CA0018.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:a::28) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|CO6PR10MB5556:EE_
X-MS-Office365-Filtering-Correlation-Id: c0517aa9-ebb5-4f8e-cea8-08de133fe22b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?obmQzy3astWvawcLvDCeq3unhUHhwipEV6mnOfcx4Obd8BQnu6+a0GtKjwOp?=
 =?us-ascii?Q?fMqwL9tpgDLVXhfsOHl0i8Q/LUpwqGIi7K0IbcxkDhLWkcQUHKXzDUklVvd+?=
 =?us-ascii?Q?KRZH6T02kuLbPV1ooLp04pf1Ti2Ig/Q6n6bB/XUCfIwAutZkE5WoRofzdfK/?=
 =?us-ascii?Q?GzwmsSmVWnD3cyXyJWvRYIKCShRlxHmn0hRkJX/6EasOf5iZx1NnHk+5YPEa?=
 =?us-ascii?Q?T0bb6j7fuzMXIVLWLzwO/vbtzn5wT+8DQE20CWHdohvyKigKV2kgKklAVWen?=
 =?us-ascii?Q?GAK/FAkRNxgFerSUNxGlBavuV9awVpYwMbiVwrvY2TW3qYJwbr5amGV6rz3J?=
 =?us-ascii?Q?LRI+nvoZu/doXnWbmSEn4L7pd4x7Dl3W/MOpHjK7XAaY+/ZfxfFYBuBd/AIy?=
 =?us-ascii?Q?Wf5NLJZZwZXr9N09Bt1CAJY5gnSHlWxlp5LnduaaXP9g6m6bg3lHi2stuur0?=
 =?us-ascii?Q?vH68gxJIe668FIbQpy1jxUVJhGPTU1vBA9tybt9K+ZxDZgTF4wUx5Y0XXU/q?=
 =?us-ascii?Q?gmXfhfLFE8OfoLv988dhOjZtvLO938qNxkbpl852eUtF8/P0UNHnNgOh5bTh?=
 =?us-ascii?Q?QAqq539vrHo7/8Pr4TWLoZZqYqOPcfVcGibFRc10M0Op1gjtm4kDXMPth5aR?=
 =?us-ascii?Q?eCLwBwCJHhxJxO9Y9zJJ1TXUhpNErbL93K08a1ueAMltxun0jNFz+H0NYRh/?=
 =?us-ascii?Q?W1ZP7t/1MwSTUYpeyLdvcC1aC4UIiqoHHZu/bp7wKuenr0bK+f08DGOZi72M?=
 =?us-ascii?Q?sCUXfi8tZ3rbNtGjA9i2iZ7ZtltjSvymct8IQG+vgEGW16DvzMK27szFvpZb?=
 =?us-ascii?Q?Lta23WNCy1uHLor7rBF5BjFkBcagCIU803QjnHxTg/Qu/xxBI0WFDyzN4lKF?=
 =?us-ascii?Q?MoJOUC8RpiDNP08zd8Z3TDuxvCEO5bgq8MQQrwpGvbUf2hDK30P1Shz1t8HJ?=
 =?us-ascii?Q?qoORw6yUE0sTlEsMQCd6/XD74ZQW/xCw2SQQBkV+deLiQAmhjqJDVjQDj+e0?=
 =?us-ascii?Q?MErxI3bLSUF0PqJS9Ag4nRYZcorqSnKgnSohNtYbjX2CHcN5EWYhv5g0Fcw7?=
 =?us-ascii?Q?QlhacOeB5dS/518MwS+ErQMJMACjcrhJXcv0+kzY32w1SdlDHFDOD+QqicHG?=
 =?us-ascii?Q?9y4+UNffM6HXuk1uexy9ALUgPHcPNI77oLg34Pj4Zz2tDrw0Vwr6jfbk73jZ?=
 =?us-ascii?Q?fiTm0j2tTp91wIFu8X89ZJ+1BqvnVlOW4/DAQmrVcR6ZGcbfppRuKR3qtVGo?=
 =?us-ascii?Q?ORA3U2FS7paDeJQPx0vNCKk+Tk2CASt546fxfxIuUYjswJgihrNUYCZpsrTc?=
 =?us-ascii?Q?A42VSzEyRzZ1YKBKuZPXNkb9sU/TxHVe+ehTjqHnb8G/Jo8m5TM4ID9xwMFR?=
 =?us-ascii?Q?RW38lrzoBEdY+JBNXYM0u3PM8iuH/Di7rlIqMqadOtSi2NS2t1SHh/suEpm2?=
 =?us-ascii?Q?rtcbxVVPtO2YC053D7bLyvH0+eHPsg82?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?JLZGn/yZYu80N6gkPewp+mgsgtSkISKIsxxrfjBhN0cxN/Cv0xuBV+KKKHzB?=
 =?us-ascii?Q?9TdFsTxi4QilRDiqtJKQeDmXUOcQDzJFfoIbSYoa1XzLthHtBzRoRmvdadEJ?=
 =?us-ascii?Q?te4rHIfC6lPhmjcP77CwaHTgcHfDSU4ACYW3zr8RbtqrgaIbOOVO2Rg+NQWW?=
 =?us-ascii?Q?uobNor/C9zqELzP/JbC2u7kNF7suE1kz/mfIrUbYGUnfl+Pd3KauzpMB6aQE?=
 =?us-ascii?Q?v0iZ9XUiVlY/ff6ab/jK5sGr967sH5PWMcDyEdsAZQgp2c3DzqUZfjj0oCg1?=
 =?us-ascii?Q?wVh7k/79gRchNKARFhY9++evZ3yogV5iKXmNZFab24JfRI//o8jaYwY8kSpn?=
 =?us-ascii?Q?j9eQwdHODUE28bKs+WdhJQK64w7RepoYUZ6c8bE9g/aYlw3LL3q+j3twZhRs?=
 =?us-ascii?Q?DD+BUrHlQtRmXvdAsFq0YQVF6RGwEBWHYf/QHAOI+S5HmngLoh6ap9+PAuHe?=
 =?us-ascii?Q?JM/sBNV9AjhXxB8zWMHfzvqy3sfc6Be+JoM/pkjglLWGvWU4CUaGnAu/scOt?=
 =?us-ascii?Q?zPpf5fWmVeWVPNM6HLDQSdmSBpNAeH6sRJ9faRm9m3ivADYbgwU70CZAiZDb?=
 =?us-ascii?Q?rIR46pYaL76V+GOXq5SVo9zM83cZT0rYCbTTEpULw7lBYlM4px8DSxFzL9lf?=
 =?us-ascii?Q?lfPZmpoMNKJDMYkgqZOn47O83VkhGo+GXF5hA1HSHRObiUVRmXbSfM68kl56?=
 =?us-ascii?Q?CLBeIvmTsnRduR6RxSwN5Yz5BfoCqF/w5MQCIztDJBttDSnY8NP5DriWLe3Q?=
 =?us-ascii?Q?ItqOo9bTAtqAJFJXFvy0rP+duwpe9NAllmNcNF89MdsQn134Xm+XK9EqX/MY?=
 =?us-ascii?Q?A0XCkHp8cbwN9Vyi1tBU8K5g/pMJAAHjvU4OIH7bEfh6tAh+8nmYjLQC7K63?=
 =?us-ascii?Q?eL8gRVaKW+tmnXtCTF03ZmER7mocnkwz1b0s6VlEZBaaQKrvRHZOrPjDmf5Z?=
 =?us-ascii?Q?FrUIxYJ4urZrwrXoWv/VwpyyzbqlQNUC6rBKYYNC7FlguyTt3QuDXT+rtuBR?=
 =?us-ascii?Q?XzlrKN/FIVyUGtw2eBL0+e7dP1US29+iD7quhhCZZ3swWTbq1bT983JwAtz4?=
 =?us-ascii?Q?gW07nNTLMOkJb/AuG+wHZJCn5NkwablBcfGIPaaxgtEIjb/LLCSzRP3bUuyD?=
 =?us-ascii?Q?nMnnP8UtSlHJpvLSERtSCmr2vaNcBrCm8C8bccyr/Y4kYyvI7Yw+cSAZXcrW?=
 =?us-ascii?Q?vkiGlaXH+ViiD1+se5eA6mWnu30TkAiDt2epmhifUq+HsLkKYXb4DwKQIBIr?=
 =?us-ascii?Q?O+jLGPVmRmbyD7spb/TDDoRltpukqdV4+7ZX3M03wMlHPoyT4hMXDg5dh5sB?=
 =?us-ascii?Q?uxREeCaQ9biAXsU5z7S4yxINuN8Elc1Kdp9VIFYh/gvKVbUD/IZx9hQ+JVbV?=
 =?us-ascii?Q?EuRKI57EdoWJJKZ5fIqL6Z/M3mG9N/sk4ClatCj5CI/wwx6R/b7hF246Lq9X?=
 =?us-ascii?Q?xwwuaCvW/aU72rty5hCPqOXJBpIUQfElAWO33hkfqMXPu5eyobse+pmQJOQu?=
 =?us-ascii?Q?pg+k/6cZZ2CxmJ0NtdFFgeeLeJA+kuxsesscKhzOsSdl0mgaKdKdjDKLVKtZ?=
 =?us-ascii?Q?4CpttIye+e33RJ+dGHropZnl3aOQbyeixF5HTGM1?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: EnaQp14PkciSSmw2FQ3zdGu/5qOcxV5chX1/Qt0QKyEo1iBLTzRP15vhA7lB3hBLyuG6QVxj4LjqSV9DlUO+2RpeESuj8TyjA1IFNwZA/znjHBESuYL65zdMiXKNS3q8RwVSah20pEJMtAIiMPPNAO3XgEC7LuchPmlYkPD7XEAuCFapSWFPYuL38yEVM+IL4tcr2cErtS/vB51JzHjrjaNfRoHat+5cJUfq3zIjtxZ7Z2OZr3kUGx5H7UKT5Pnd9elUGQtGHCJ8f8+vCsV0svoioh54YduNGceEcraa1FBx7l3dnLGTdma56FQp3uFDAxN+xRq+otPbsvAlXyDPmgmCMb9zRY84aQUVKiK6x0CQMS7WYCxurANZHxZQQ7aAKQv/VGcrAvtAXRbq1UKbifD0BGAYGuyyEDDZcUqoZcLgsUo5w6byosEbLXk4SL1TCo7GBoeEWbPO9LnD6GVlTQAQNnX4ViRd5p6aehoJdU0SLW1q8sFjHUVx0cMNphANtaMpbpCcUvFpfXpHTWIUxn/nWyWFPAP7e0gkCRyU7EfBmEnfNASZ2ng4gpStk3c053TjR29aHFalRoNjTyqyZJM00TjcRp2jH5lIs+ArLOQ=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c0517aa9-ebb5-4f8e-cea8-08de133fe22b
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Oct 2025 20:57:03.4221 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2JdjYrlzACIpi5TNrCozZ49gQHc4RkbHedveTnjB+F/xyY0KPzpcVaLcgs+pZI90bIU06yZ9Rg9GwbDYVarCiw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO6PR10MB5556
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-10-24_04,2025-10-22_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 malwarescore=0
 adultscore=0 bulkscore=0 spamscore=0 suspectscore=0 mlxscore=0
 mlxlogscore=999 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2510020000 definitions=main-2510240189
X-Proofpoint-ORIG-GUID: niWrXTr_wzld9HCa7tS6kvAkVVcJ8TOW
X-Authority-Analysis: v=2.4 cv=XJc9iAhE c=1 sm=1 tr=0 ts=68fbe823 b=1 cx=c_pps
 a=zPCbziy225d3KhSqZt3L1A==:117
 a=zPCbziy225d3KhSqZt3L1A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=x6icFKpwvdMA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=yPCof4ZbAAAA:8
 a=pUPoS2cdI0i6Y_lH2QcA:9 a=3ZKOabzyN94A:10 cc=ntf awl=host:12091
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMDIzMDEwMiBTYWx0ZWRfXynbbccSSloAa
 dQQjm6FL1wOMgy8VwQc8lVDUmfV981Uyn4dQ9HejMdrKLXHQkdfvAwaRPMBa9znz4miZZ3xzWqt
 /wMgklpvAgewrvZfoKAcGA4BPNXX1FKGXUF0TmNI0SMYehVfDo9vK/GO1ak1MNEIURjWae3uHtu
 sJbTAS+g8h8uXDXgJZykQFJEvUC5MvnMrS3r5HdrC/YDvqoo0w/QkqHe4ogccJVWbsbzZD+Su3w
 Fcn9sKDqHkqtu9fMj43sruy/aQGDJxL7J8anYYsv1O78M3zsQMB5M0ME76wziZbgLhg+6kNOQn1
 iLWJrAr3OYdw74HBDJsjqNxYQ9PJara8pbCzZf+3X7Q5Q2U7Hvqc8Jd9TvVane8n1j3GG7rWP6/
 9pquZiY9VnG9aXpNLyKP9TDS6a6Ja3QedMWjR7Utc23LZwBdNE8=
X-Proofpoint-GUID: niWrXTr_wzld9HCa7tS6kvAkVVcJ8TOW
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>, alec.r.brown@oracle.com,
 phcoder@gmail.com, ross.philipson@oracle.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

Q3VycmVudGx5IGJvb3RzdHJhcCBjb21wbGFpbnMgaW4gdGhlIGZvbGxvd2luZyB3YXkgd2hlbgpw
YXRjaGluZyBnbnVsaWIgZmlsZXM6CgogIHBhdGNoaW5nIGZpbGUgcmVnY29tcC5jCiAgSHVuayAj
MiBzdWNjZWVkZWQgYXQgMTAyOSB3aXRoIGZ1enogMi4KICBIdW5rICM1IHN1Y2NlZWRlZCBhdCAx
NzE2IHdpdGggZnV6eiAyLgogIHBhdGNoaW5nIGZpbGUgcmVnZXhlYy5jCiAgcGF0Y2hpbmcgZmls
ZSBiYXNlNjQuYwogIHBhdGNoaW5nIGZpbGUgcmVnZXhlYy5jCiAgSHVuayAjMSBzdWNjZWVkZWQg
YXQgODA3IChvZmZzZXQgLTIxIGxpbmVzKS4KCkxldCdzIGZpeCBpdCBieSBhZGRpbmcgbWlzc2lu
ZyAiXGYiIGFuZCBhbWVuZGluZyBsaW5lCm51bWJlcnMgaW4gdGhlIHBhdGNoZXMuCgpTaWduZWQt
b2ZmLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgotLS0KIGdydWIt
Y29yZS9saWIvZ251bGliLXBhdGNoZXMvZml4LXJlZ2NvbXAtcmVzb3VyY2UtbGVhay5wYXRjaCB8
IDQgKystLQogZ3J1Yi1jb3JlL2xpYi9nbnVsaWItcGF0Y2hlcy9maXgtdW51c2VkLXZhbHVlLnBh
dGNoICAgICAgICAgIHwgMiArLQogMiBmaWxlcyBjaGFuZ2VkLCAzIGluc2VydGlvbnMoKyksIDMg
ZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xpYi9nbnVsaWItcGF0Y2hlcy9m
aXgtcmVnY29tcC1yZXNvdXJjZS1sZWFrLnBhdGNoIGIvZ3J1Yi1jb3JlL2xpYi9nbnVsaWItcGF0
Y2hlcy9maXgtcmVnY29tcC1yZXNvdXJjZS1sZWFrLnBhdGNoCmluZGV4IGIyZTkwMDAyMy4uNjJl
NzYyM2E2IDEwMDY0NAotLS0gYS9ncnViLWNvcmUvbGliL2dudWxpYi1wYXRjaGVzL2ZpeC1yZWdj
b21wLXJlc291cmNlLWxlYWsucGF0Y2gKKysrIGIvZ3J1Yi1jb3JlL2xpYi9nbnVsaWItcGF0Y2hl
cy9maXgtcmVnY29tcC1yZXNvdXJjZS1sZWFrLnBhdGNoCkBAIC01MCw3ICs1MCw3IEBACiAtICBy
ZXR1cm4gUkVHX05PRVJST1I7CiArICByZXR1cm4gZXJyOwogIH0KLSAKKyAMCiAgLyogSWYgaXQg
aXMgcG9zc2libGUgdG8gZG8gc2VhcmNoaW5nIGluIHNpbmdsZSBieXRlIGVuY29kaW5nIGluc3Rl
YWQgb2YgVVRGLTgKIEBAIC0xNjc3LDEyICsxNjc3LDExIEBAIGNhbGNfZWNsb3N1cmVfaXRlciAo
cmVfbm9kZV9zZXQgKm5ld19zZXQsIHJlX2RmYV90ICpkZmEsIElkeCBub2RlLCBib29sIHJvb3Qp
CiAgICAgIHsKQEAgLTEwNiw1ICsxMDYsNSBAQAogKwogKyAgcmV0dXJuIGVycjsKICB9Ci0gCisg
DAogIC8qIEZ1bmN0aW9ucyBmb3IgdG9rZW4gd2hpY2ggYXJlIHVzZWQgaW4gdGhlIHBhcnNlci4g
ICovCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvbGliL2dudWxpYi1wYXRjaGVzL2ZpeC11bnVzZWQt
dmFsdWUucGF0Y2ggYi9ncnViLWNvcmUvbGliL2dudWxpYi1wYXRjaGVzL2ZpeC11bnVzZWQtdmFs
dWUucGF0Y2gKaW5kZXggYmE1MWYxYmYyLi5iNTZhYjRiYjQgMTAwNjQ0Ci0tLSBhL2dydWItY29y
ZS9saWIvZ251bGliLXBhdGNoZXMvZml4LXVudXNlZC12YWx1ZS5wYXRjaAorKysgYi9ncnViLWNv
cmUvbGliL2dudWxpYi1wYXRjaGVzL2ZpeC11bnVzZWQtdmFsdWUucGF0Y2gKQEAgLTEsNiArMSw2
IEBACiAtLS0gYS9saWIvcmVnZXhlYy5jCTIwMjAtMTAtMjEgMTQ6MjU6MzUuMzEwMTk1OTEyICsw
MDAwCiArKysgYi9saWIvcmVnZXhlYy5jCTIwMjAtMTAtMjEgMTQ6MzI6MDcuOTYxNzY1NjA0ICsw
MDAwCi1AQCAtODI4LDcgKzgyOCwxMSBAQAorQEAgLTgwNyw3ICs4MDcsMTEgQEAKICAJCSAgICBi
cmVhazsKICAJCSAgaWYgKF9fZ2xpYmNfdW5saWtlbHkgKGVyciAhPSBSRUdfTk9NQVRDSCkpCiAg
CQkgICAgZ290byBmcmVlX3JldHVybjsKLS0gCjIuMTEuMAoKCl9fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWIt
ZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnVi
LWRldmVsCg==
