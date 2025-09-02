Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E7476CA1009
	for <grub-devel@archiver.kernel.org>; Tue,  2 Sep 2025 13:25:58 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1utR0W-0001Vs-Vo; Tue, 02 Sep 2025 09:25:11 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1utR0N-0001Rl-3m
 for grub-devel@gnu.org; Tue, 02 Sep 2025 09:24:59 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1utR0E-0006Zc-Oc
 for grub-devel@gnu.org; Tue, 02 Sep 2025 09:24:57 -0400
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 582Ctw5Q015238;
 Tue, 2 Sep 2025 13:24:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2025-04-25; bh=EAOiIxhtBPH3/rkLqP
 FgOaoubF4IbEfaI7dKyPiPjHE=; b=AdnmXaMdHlLHOpPV78Lehx2wRTNgHGSvKv
 NP38p4yODwLf44hi8ilkSmkWmd0IaRyvPqFHQ2mN6mfP7dqvEgs1vA5ii8OzWhz+
 etceJ0l0vv3jRkeJqhjUhHb1NnbX9EfEPN5+5sAF/x0Sv3CWOIzAoRCUAPquAd2Q
 njNLs3eu7ayqVG42WA1aBIQj5KmeF9/LAeeZq7XnpYKUPaS+xbK3Vt6+rNkT43kL
 NQEBse3ArJvqm6CO3vf6W8sq2AdSjaOjFYEO2Y7zrjF1VsVpE30O/FzbVsLIFcKD
 Y4+9cobPM8JA3XcE4XST1eqraDh2Wk/ZWd3bCHOiuZvQIqIL1eoA==
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 48usmbc0n5-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 02 Sep 2025 13:24:41 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 582DMRM8040062; Tue, 2 Sep 2025 13:24:40 GMT
Received: from nam02-dm3-obe.outbound.protection.outlook.com
 (mail-dm3nam02on2046.outbound.protection.outlook.com [40.107.95.46])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 48uqrf5nr7-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 02 Sep 2025 13:24:40 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lhYchdPUyVE/TFf3JAN0Wu7WLNDA8ZBch1RdPItCxtzX02dGEy7nLrPoYcaTqtEkVvfhxFSApMADyPpc9qr4w5Uf9XHv9YAWV73RIdpJgpniM2EZyU7Zp/wtgnl6iYeC/PNaSPK0029NycOJ1kvjCONgZ1NYuJouwZxQVW3xLJ1Lfw+07/5NpaxEuN9vX8Qlb9yVO84Ssn2DNbHbtR3lSdIIY5NMp1hNohMRX8OjmMzTIateD7BK8rHRwfLuUUtqoubw0o9cz/POFDsrhdH4PLY+Xqe/XPV9uhCS6RYwzyo0SuSJBwkpMR9Oo3V2So2n0CHDitp2u2a/4nWkfV0i0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EAOiIxhtBPH3/rkLqPFgOaoubF4IbEfaI7dKyPiPjHE=;
 b=I3PFipCXI8GOhC7JcPW09tEBRieXKwIpLJEGrzxQAO3dQ+64zwDhDIoINt3UGT+DnyraBvG5sXdzMHI4sFaIxzIalcoaNoVpaaPHM+waIh8oaHHdUjBXNCSVYNvVv2GPzm1Pm/+r8imlSD3ihaNlne8VTNjj5OiOKXza6X4sf9akmvsROLVD5hIh04g2F6Nx4zPCA9cGB0WfBuOVBPgroSpj9Drdp/MkOxGxk0wmUOg8okWVZmva+OSXpqaDeFQR54nIOd+mkqh+FYO9pnv87K4+AM6MPStVgDMmKh1gAma4CXGz58oPr6CvYU/OjoxqyeAXBiTlMpFPIAMe/uVubg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EAOiIxhtBPH3/rkLqPFgOaoubF4IbEfaI7dKyPiPjHE=;
 b=eg847ROnL+N6vO0dji2sJ5EmtR7ISy16qnK5JUTQrIit/9fbLIqnLnzMwJUhJ99InWFbvZ1+UctEXFyD2W4gMMeo8S6u1Cren0nQQ+NJ+vHbSEss7XDXIcgQsBFy84CYwCyaHrBoNfoceEZNJZlWLbn1Yphq5B71Q5COj9CG+ao=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by MW5PR10MB5764.namprd10.prod.outlook.com (2603:10b6:303:190::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9073.27; Tue, 2 Sep
 2025 13:24:37 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b%4]) with mapi id 15.20.9094.015; Tue, 2 Sep 2025
 13:24:33 +0000
Date: Tue, 2 Sep 2025 15:24:29 +0200
To: Andrew Hamilton <adhamilt@gmail.com>
Subject: Re: [PATCH] libgcrypt: Allow GRUB to Build With Clang
Message-ID: <aLbwDVodV3yZbVlU@tomti.i.net-space.pl>
References: <20250831033239.340703-1-adhamilt@gmail.com>
Content-Disposition: inline
In-Reply-To: <20250831033239.340703-1-adhamilt@gmail.com>
X-ClientProxiedBy: WA2P291CA0040.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1f::24) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|MW5PR10MB5764:EE_
X-MS-Office365-Filtering-Correlation-Id: 15c45afd-ef8f-45c5-1d9f-08ddea240de7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|376014|1800799024|7053199007;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?toW1ZazUmyuCReG66IQmGx+B3pSmA+3kdSTTU23jsikl3yHoV9fF7R7tYSL/?=
 =?us-ascii?Q?Clog8c4HvuRT/IedRw4FWFrmEJjBQpu5pxi/PPpIkdJ0gqVyfedUIynplFBV?=
 =?us-ascii?Q?PVup8S78OGMCQTIgDjPW6ocaZ9d0wwnbokgGdHkg2FvLoHhN5WmM3x99+eGO?=
 =?us-ascii?Q?YpXg7cwWjXf052GVgd8StDXz/pba5/s/5nCurL8WDmYThBjEVLrDCaqOUWkS?=
 =?us-ascii?Q?zQFbN+G46+yd/6ETr8T0TuoNQHDYz7tqUI0Q8SgYQNlrT3pymJuMuvSPfD28?=
 =?us-ascii?Q?ghtP/pRkArZTFJZjhcbObzzv9liz+4x1V0WhTIsO8b704WqywmMZi04BGT1n?=
 =?us-ascii?Q?czpKIfo0dL+Sg3CTZHefF0wk4GA9Vi0mnvEBN4Nq01iJ0o8+GyJsPs4TM6Ts?=
 =?us-ascii?Q?IAgyhzl04XZaQcwu05BtJQVA3xlq6WRuYurQxxb/tDs9u9PjPSbTkualokDN?=
 =?us-ascii?Q?43/Xa+KDK1tsjng3MkUSiGoyE4G1sisvD5Uw9W4eY/swdo6T/dQX/FzojmY/?=
 =?us-ascii?Q?aLsFcgU9ozT/Ym8X1D7spmKEvruU6Ck5XjlB0sVzeLRkyQIHpGNu6UNCIVUT?=
 =?us-ascii?Q?ZuACTeS15xq4kRnHMklL6okrtHlUGTy/RK7WdmdXmlCkAsa22MCX9TmO9htp?=
 =?us-ascii?Q?af1Y3iUhiAen+cEiUs/FJ9xMUPns7LGwvaVFWRACC/aytPVB/5u6Ua+8T1s7?=
 =?us-ascii?Q?4fliWY0FPAKRMx8uwfQFaXgsjb4B6TpsOh6I+qPiXeb30UAK6qzghR2t9s7c?=
 =?us-ascii?Q?O4oAC2r65mJyEDPK2CYiUxCr3JPuffzdhTDiPzM1MRjJEfqEKrbinp3M+zlR?=
 =?us-ascii?Q?8kFppbdmIpImiFNfhUrTavIPD3aOR5KEcRarKsE0MS+BvmbG+zBchzJIRY9T?=
 =?us-ascii?Q?bQ9bIFDwzN/d1UawaGfbBaZux1JJlojyW8DFHVmHPu7B4/LOXGhgEKPhEsqo?=
 =?us-ascii?Q?7VkKM+JVNcTz0folk7Mbw4zZWG3UAtLTUQmrakAmus5C/laAUFNuCn+r6yKR?=
 =?us-ascii?Q?Q8cjSgzk/DIi2EzVJhdkjbmR8vlOBgN3Mkqo35+1es4TYmJP1pzL6cZ4SgoV?=
 =?us-ascii?Q?ppEwlIsp9tkv5AbMKVV3v0EiyrshCKU+P1msxeXluMcMwFOEQ/LcatYkmMn6?=
 =?us-ascii?Q?6Ds+iYZOK7nRL9fARK8SLf5wc84uITjqa7ywoLNHgHICHxljKnL7542nC1cZ?=
 =?us-ascii?Q?6XfgcXIz2SiSxS8wqhFKtfCSBV3FPp/ZfATUw5w0ZcKJvRFTLPqHRUy06BDO?=
 =?us-ascii?Q?iEfD/GAVEGn2S7TKy3SEkiE9vklalt/TfCMpb2xZTxCMG/nBMhYh3IB0HIKk?=
 =?us-ascii?Q?3Ysb+1T0PNFcs/8hKWHVScr0JwubMelpcipy+Trj6S1uivFp63ILJxzIJ9L+?=
 =?us-ascii?Q?dJipKWXrSd3N6LVxvbqG7OQn1pfq6gvc+w+725xh6k7y80KZQFNr7DYecu7d?=
 =?us-ascii?Q?NFSa85B91Tg=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024)(7053199007); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?yKWBJHmmfz/gsNA5BFCCjjC5CM/wXb9CsyskwDbepxYhPII+9alzrSbnaMQW?=
 =?us-ascii?Q?uUXNJK0WG5F1gvB9VsiJ6Orh/4v0yawzH6HaAjhqOCpFDJkQICT/MLO1AwzL?=
 =?us-ascii?Q?59S+hm5B4WWEtOMf/DXIcVNnRKBbSPb4Pd7iQDNKFb9G9Kkyi8uLNHdGfbk6?=
 =?us-ascii?Q?wg6GQZVlYYYOG30OCpS79qrBD3EcETcy7upnP16moVH/cFR5xYGRkslWUF6Z?=
 =?us-ascii?Q?o4srzEfCNrCrfN9cA/CRZzRE/bMkqoJ3kSsIzA8ROmzARe/CSnIc1aIgMHlI?=
 =?us-ascii?Q?l6gIchlBD3xxqbOhAN8uyMPOP7Y79KvMebOm81dl9d6p98RiVeErbnXaSqJc?=
 =?us-ascii?Q?McnWTnuVZLpzE4FelQQXla2CpSTRlZ3s/UVxhnJzRIdMlMqZ70UV61K/QiBX?=
 =?us-ascii?Q?k14hknpb5x/TUygAomocENlyfsqtLlmUO3V7SN7j3KHfZsHfzjFkLl//xUBf?=
 =?us-ascii?Q?92LDgMK0PwHL8n3GY7U9IAHupCoZEW3kXed4xjIoFQ/OlCpeKWFIJY5S4iOQ?=
 =?us-ascii?Q?j1cX5Twu7lYiJzaz7DjIG7fqL/+Zg+lHmSQJs2u7mTlWk1B6JvFpiSMxbU1m?=
 =?us-ascii?Q?eFoRQB4iPcLbW9zPN3VspGu2SBNHKvfTLMEdk8lUXDkUYh/YE60VjKBF/V7m?=
 =?us-ascii?Q?ivQTVAA6jctFHRrk3qqSWmonee4jFwjYG0mB/muq0UJJRBaTnni5rS2SzQCx?=
 =?us-ascii?Q?DLrvZa4ACQ+ZLsF1Bdlpw0Tr71uOFlJYxc61hqhMRfZ+4yWqIprdu0dDL1ow?=
 =?us-ascii?Q?es8/izVgs8tTP1xmo8TqlnfFdWzr6n+q0NQYd4xVi8lSPRyWhxrKtqZepxwh?=
 =?us-ascii?Q?T4u+Dw0HRWtsVATkXqa8k6KNaeGIQx4m34NGVAg11+qsxf7RNl5Y7WWsTBq/?=
 =?us-ascii?Q?j6RIlYOPy+rraCC7dPztbLlymOUgiOs0L4H7U9SitU4juvV0hOh2fAspVWrf?=
 =?us-ascii?Q?5KXednxdZ+noLc8Kqr6OaNq5fU8doukvstM546rVOv/VccW80J4d6oiGW4y8?=
 =?us-ascii?Q?3d9aKzx0CJQD189kXi9U4SK9cnaHhvZKsvzBVxwxkV4tPKSdzLwR3G+3/wSA?=
 =?us-ascii?Q?/AgOmk8JEglwQjXuI29dcawhUR0qycRd75gl/7pAvUUqF/CyWkLtaXsyTloK?=
 =?us-ascii?Q?5oqBvHoGeSAwnneCl64rHZLL9sTGTx1GhUbxuQkG/SNXnqt4zPAIKz6PmoSc?=
 =?us-ascii?Q?clxMl9W0oZCfE2311bGKgzxHbCCAyQMuiXNuMU+wtAR8yw3DX83u8oPlxK3n?=
 =?us-ascii?Q?UgpMKzkGstKYNiqn7CFJth72+rXqLZYEgN7qmI6BUBhcVGnt/bbieYhX41gG?=
 =?us-ascii?Q?uaGUqXBoodKkZuGYL/32/1yrfSP46JT+5EUIBQ+keEA/Gy6a26NSFB7rK+ze?=
 =?us-ascii?Q?0wxGQtFJR3uz2Kg98iO0OkWCmTvLQ+kIX100s3mspTDYwI5ixi/5guGLP55Y?=
 =?us-ascii?Q?JsgHBkSRlg8ya32QmiOZb50zve5a3ZnFN5hpnZOgUdJf93oyef7s833abziy?=
 =?us-ascii?Q?YiLQXHIItYaxZA9Ii39HQ43lCtGian95wfIRWTQrsUu+ZobaTAPA8B/ier5n?=
 =?us-ascii?Q?D27nNA+SG5KK03+r4r0TLkggI+gh4opxRHRSmRTs?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: mEsGIzthrV1Y520OA/Vo2cmnc6eKbjdBI8juez47wnGmfOe66QKJVeozC9lqUnKJdGyv8vgVTwKTNaY90jrCaKJBStD549/8S515Ln1Gih1Z8nwginqGp6SZK1kNZwG+r96RViCZ4BnWVBcxG/iD1P/DaXJr9mFdrZRQ6/V/SRO7wC6S/jc677i9XLaCKs4FcPNBuZ1KGl6prkKgKZeejULIVZIERHuAnWeMlCM+KDjSKjkvFTvnhkXu94LkUm1HCcVLFd87Ts09gMATtxyGhU34lWBkEB7qeulbk+zNPvuLnt7f0I/JLd+DtUs0t2ctXOvf9BxFMlJcwQsiNi0wwqqgzCNDS9SHzgdiazBRgR4Benu6cg/7h/zHk5jo5H2x9wTChlGFchsxO6CSGa10wQu+rOzy0YyhBw4Tn1XYm6IalhdYpP/1jSoRowYj0+H8i0S+4NaM91UgTgid9mDlDT+LGa8+VWxPqjhSE6Wa+He4vs3Zi4aVmPK9EhGv8Pe9a62JEmRrMdIY8w5kibu+wh7EiAAU90ChTwaGNSZyXpdC+BbIl8CRWKYYH0rd06RA/oK/rlInLREVIIQB34cMCbHz3q1xEbT+nL03iXFOXhw=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 15c45afd-ef8f-45c5-1d9f-08ddea240de7
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Sep 2025 13:24:33.2781 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: iigIQKDobtQjkxoav9fIfhqgCb8mrWSbcQKjjd9YlBktvU0hZEhJfZa8OAkNUnFOqgvZWgDifL0JqUBuoghDQQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW5PR10MB5764
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-09-02_04,2025-08-28_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 phishscore=0 bulkscore=0
 adultscore=0 mlxlogscore=866 malwarescore=0 mlxscore=0 spamscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2508110000
 definitions=main-2509020132
X-Proofpoint-ORIG-GUID: ijjiYcBTK3NPbbQvPHnwHVF82-aBoQmC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwODMwMDAzMiBTYWx0ZWRfX259iX7Ki+7wi
 idECq1hEI7//LNkIxQ/lEg6sKUAEw31yCOPGFS4V6qjtsq8yuZeOxhaPsDwC6nkInkuL6gc2mue
 FtxAgP8oQFs/L7lq1a66GXvMKuNbPj8P1OCCW4/zJEC3Y2431/Egf976HV5Lckf4JrUWfEh6SsU
 Dkg13h4vxTZmm3cNN5tSnN0bOUMbET6mz5NTa3Bqj7nY67/VU52thmfeityvyvcJn11q7qwBDsO
 nMRvQ6tiwPdu+IrDjrlBNW62AtGOAKQcLw7NJAThh4rK3l6EkCYe6WMlw460GwZRCOponreDWKY
 ZsmowdAs0Dh4Ojox+MMCkPCazR0PSw5AhvdSY9CC5E4j469PXdljDrWyvjOPTr08B2bnJRd4R/4
 8xr/1CpO23DkOYPWVIaRzbn9zTOugQ==
X-Authority-Analysis: v=2.4 cv=KORaDEFo c=1 sm=1 tr=0 ts=68b6f019 b=1 cx=c_pps
 a=zPCbziy225d3KhSqZt3L1A==:117
 a=zPCbziy225d3KhSqZt3L1A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=wKuvFiaSGQ0qltdbU6+NXLB8nM8=:19
 a=Ol13hO9ccFRV9qXi2t6ftBPywas=:19 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=yJojWOMRYYMA:10 a=GoEa3M9JfhUA:10 a=pGLkceISAAAA:8 a=yPCof4ZbAAAA:8
 a=XurLDtM6ykYWv29SihUA:9 a=CjuIK1q_8ugA:10 cc=ntf awl=host:12068
X-Proofpoint-GUID: ijjiYcBTK3NPbbQvPHnwHVF82-aBoQmC
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gU2F0LCBBdWcgMzAsIDIwMjUgYXQgMTA6MzI6MzlQTSAtMDUwMCwgQW5kcmV3IEhhbWlsdG9u
IHdyb3RlOgo+IEF0dGVtcHRzIHRvIGJ1aWxkIEdSVUIgd2l0aCBDbGFuZyB3ZXJlIGZhaWxpbmcg
ZHVlIHRvIGVycm9ycwo+IHN1Y2ggYXM6Cj4gZXJyb3I6IHJlZGVmaW5pdGlvbiBvZiB0eXBlZGVm
ICdnY3J5X21kX2hkX3QnIGlzIGEgQzExIGZlYXR1cmUKPgo+IENvcnJlY3QgdGhpcyBieSBhZGRp
bmcgYSBjb21waWxlciBwcmFtZ2EgdG8gZGlzYWJsZSB0aGUKPiBDbGFuZyAidHlwZWRlZi1yZWRl
ZmluaXRpb24iIHdhcm5pbmdzLiBUaGlzIHJlcXVpcmVkIGFuIHVwZGF0ZQo+IHRvIGNyeXB0by5o
IGFuZCB0aGUgaW1wb3J0X2djcnkucHkgc2NyaXB0IHRvIGFkZCB0aGUgcHJhZ21hCj4gdG8gbGli
Z2NyeXB0LWdydWIncyB0eXBlcy5oIGR1ZSB0byAidTE2IiBhbmQgc2ltaWxhciB0eXBlcy4KPgo+
IFNpZ25lZC1vZmYtYnk6IEFuZHJldyBIYW1pbHRvbiA8YWRoYW1pbHRAZ21haWwuY29tPgoKUmV2
aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+CgpEYW5pZWwK
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2
ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcv
bWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
