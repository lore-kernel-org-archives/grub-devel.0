Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B1766C021BB
	for <grub-devel@archiver.kernel.org>; Mon, 24 Feb 2025 14:19:01 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tmZIJ-000145-Gw; Mon, 24 Feb 2025 09:18:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tmZIH-00013b-CQ
 for grub-devel@gnu.org; Mon, 24 Feb 2025 09:18:49 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tmZIF-0004Ao-4X
 for grub-devel@gnu.org; Mon, 24 Feb 2025 09:18:49 -0500
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51OBMbuR024841;
 Mon, 24 Feb 2025 14:18:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=ZlZ5TyANd19ONac64A
 +D0Cy9QteliXU2LyWV37h5KZE=; b=bJwHqiu8IdxbtNcjOUduTRVzwpaoIJH7Vt
 xeSQ6AmR/fIqMtAdlNgkrUdFyKXjGYcURZvc9wXYfL9QfR4YiNG5WuctIfuoN7h4
 GDm9xuD5U5w2kkwJWjoPpH+Tv4Pp/aKTboO4J01jdY2WzGwVxgXiwNjEJUiDs8EK
 UOs7w8WdW/tazUMhxTMu0e8iyUcH4hNSh4WrOv1psmK6ZEPUwGh6wMApAr+0tSFb
 VYuPP2fzDGJpV/3s+iRAMYLFuf8I32+eBPcWQjUHr5IQfNFFMOcYZka2J1XZhPn9
 RZ/qucW2jkDyh6VIBHhg2ZCOU8CA5dk+vasv0bqAaqEY7dZmuc8w==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 44y74t2kys-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 24 Feb 2025 14:18:41 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 51OCgFQG025294; Mon, 24 Feb 2025 14:18:40 GMT
Received: from nam11-co1-obe.outbound.protection.outlook.com
 (mail-co1nam11lp2176.outbound.protection.outlook.com [104.47.56.176])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 44y51e7evs-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 24 Feb 2025 14:18:40 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IdFHE/uHRP4d3B2VMdH2fiUdlzDSX+fsmC72oTuh55Ay3LTNR0jtEs8TbuD8ZZ4wQFQiJxQLRxYjS3Chl9mOb3w+yH+tnDlFmVYG+ZSm6ozan9R13c4fv0FNMsgmIw+pf42jTFjK15AHSz4eEgzX2urrKb+HR1SHW+gKnm/BFga9IUDchVrQN7FascrR0pgApTzjcn5QsCak7VVIUS1rU+LlPcimWlNvLb2ssOQmErqs4KKkJITWWS5Yk/zQb/uw0MsbVZvI0pdkF45iVWuwTe19e5KD9lV9ncWCRh4yosl491FG0ZpUIiQy+N9Ut89xtolde4+TDuZQSFtM6qFnpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZlZ5TyANd19ONac64A+D0Cy9QteliXU2LyWV37h5KZE=;
 b=ZQAX8Xbc9FCunjWGfjKINTJEcn+oy2/WTGHSJcqStcI67eeb+HWMT29Ps9DkNZoKZlTki0eOLt3B/hwrCMhVrh8PXDsHqXnZlpXSs1rEGlfYIC9MO0gm8F+5napC6MM9/vODNifBm3auSyifrukkIuTNaJDRoevBQyin30LwkfjZ/h/WY+MD8S3ADzhefduLZvKDEVkGfF7vlFiNCuQCl2VSdOCqbaeDBFVNfzJZL2roKEB5WyxJxIA8MxaOxw7TJYaITNV++2zW2gHRthlpilhZm7Uu1WxwaVkcjXRWzrAqOSbaf4WW6/0MemiabxFRD10jqfQUoT+dJ8v2BaGpPw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZlZ5TyANd19ONac64A+D0Cy9QteliXU2LyWV37h5KZE=;
 b=0BJEYDMCkybjIk4zIL5QODE37i1ynhsMjvgh4Q+WoNdyXlOs7ObXWrs2qpkL8uwvfEu9F9B7Pm0LVrhHOXn7ntneeEu/cdEQLOeQ1WI9qbxYvb4JRPAW9HM4mStj4+LXDCRzN73mvRzt/UjCB/HteNXUCH/UqB33b6VgL9VcUyo=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by BLAPR10MB5025.namprd10.prod.outlook.com (2603:10b6:208:30d::24)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8466.20; Mon, 24 Feb
 2025 14:18:35 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8466.020; Mon, 24 Feb 2025
 14:18:34 +0000
Date: Mon, 24 Feb 2025 15:18:30 +0100
To: Andrew Hamilton <adhamilt@gmail.com>
Subject: Re: [SECURITY PATCH 49/73] fs: Disable many filesystems under lockdown
Message-ID: <Z7x/tmd0cp9dl4zo@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
 <20250218180119.16617-49-daniel.kiper@oracle.com>
 <CA+04=DbijJDef=zo7eo+90b4T2dtQEP3-Hu233OXA-QHA1xiQA@mail.gmail.com>
Content-Disposition: inline
In-Reply-To: <CA+04=DbijJDef=zo7eo+90b4T2dtQEP3-Hu233OXA-QHA1xiQA@mail.gmail.com>
X-ClientProxiedBy: WA0P291CA0022.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1::22) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|BLAPR10MB5025:EE_
X-MS-Office365-Filtering-Correlation-Id: c61d228e-8de7-4e2c-7d84-08dd54de1fa7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?QOOGsEixsu5NNdle2logD5AVbUfGhrPT5jG8uRZhHBr/3tSSZ5GRTXoWvwEr?=
 =?us-ascii?Q?ByWi+Dfa0IPkAxBNkduQaesV/3VYiL3udHp3JSFTZoUOhQJLO0+/+Ccq26w3?=
 =?us-ascii?Q?l7XMrNSPDC3J5In4KVaxR9Q53FvoealRoYYLB1dvGhrx1sKE2LSvT4E91Phx?=
 =?us-ascii?Q?aDkrfB0/FMxywn1K9NaxVPVyuca72UAY4V0GBzWrDGuyOQHbGXWR8RlZxN9E?=
 =?us-ascii?Q?3g+MeuaI6y+YbvBFZmmFzZaiq7q7YYWlaHwszLmZnmpMMFu4bDQxeF8PhWEY?=
 =?us-ascii?Q?zJpI3zQTZzwQtIjwYlDF+pBSGNeg1XrOuWu/uJXl9QjYZZQlR3pB8ZEF+btB?=
 =?us-ascii?Q?c7Zb7kgqbzUBej8ZQwT6B9U47MGJ2ec2XIfxQrS0X38v3oqrImwtE+KaBJD4?=
 =?us-ascii?Q?BWUwYf8+17Hu0zkWJPzU9A8iCBtnOFT6EzTvP8H/XABnr0RWNmEFA0zpViRC?=
 =?us-ascii?Q?6ZQB5t7jJdq/nsogP3BWtKsevnrqYJzxl0IZzO0xjMWcfEwbNCtna7bk18R7?=
 =?us-ascii?Q?q5j31XQV22VlaCks9FfA5UWLAOHktObPsdsO+z1JnPRERi5MqfC+MvjtwGYW?=
 =?us-ascii?Q?hrtPMUC/bEQxcvZbshtOsilgaM5UnP+BE+0Aut36C7YxdDTLi7tVH9Qa+UbY?=
 =?us-ascii?Q?ufarcoxNgh/NCDoFlfGZ/1kwwP6s0V2lwYhN4snsuKQQI9k6LCysXSonxGtd?=
 =?us-ascii?Q?3a/cKW6tyHyZBJR4C135750hkSzlk/85ft5dxEDwj8F9EjGGzFKt/M8/yaeQ?=
 =?us-ascii?Q?oXceJG+i2t26Rfp+KwR4YauQCSctTRKddH5YMjtVA2MqIpdOsR73VHg8KdOY?=
 =?us-ascii?Q?+J1dEWq2/39+cvoiP1qORi6EuSO1AeHNqRx4T4Qrl2cKU5DaSk5q+WYsjHsR?=
 =?us-ascii?Q?hZtfi1J4X4DLitXqcG/5kXJIfKldSeTigJKC8O0/SuqtzDAk11ltoMPcy4Uy?=
 =?us-ascii?Q?Ak5CpuU23++CMpTRhRcLJmmX6U6wBEqdhQOXOw/bREnwc1REj/Ax1ao1DXLU?=
 =?us-ascii?Q?m5maUItMySuFxjWXSe7j9Jy4DZ5/IZwufa/wkw+FCnAgl/LOKg7pyqFtOnXN?=
 =?us-ascii?Q?XlujKRIuJ8N4tWGCBr5mQ0Lwrw4SnKC+Y5tC4qUJFr1Pi+5Fti0Kvtnt4ZZy?=
 =?us-ascii?Q?RifDv732A9PoUvc68IOpOzZjNiufS/K39bVHkiio5IvrRJ4FcDpnqVW9VFzL?=
 =?us-ascii?Q?B9+6bKKPxoiBnwFeeQMKkeavyL/+OBNVaXvqT/ZseoBnM37P9pfX4P6IrHTI?=
 =?us-ascii?Q?WQaLMBQnyxn3qVoVtKKHPGV5xDvcehzPGmtCPOkh59jbuhpPODnYGeVuXLFR?=
 =?us-ascii?Q?RtuA1c82eFNa2wNfFmkPrN9zzM668uiueExM+1beRdQfSWo78gwSL70lyfe4?=
 =?us-ascii?Q?gI5TB52Q2aZm6VL2SkslUr95r3Gh?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?hbNRvVmO7UjdF6NIfrM9B2oowZuFjMdig5KxTIX/ud/Qxdl4bKtB3NOQMLNh?=
 =?us-ascii?Q?5b3sSyscaC0/wrV0tBo8vXEC1KOfkDwKUfp6sFXzhuatrnYq16zhnez3qchR?=
 =?us-ascii?Q?N6ATQWlatd4yKqO/wLZ9m5kxMascCsaWjCwB9hYzoYVoyr5F+4/782GGoJjz?=
 =?us-ascii?Q?R3iYeMI4vSGgjpizWLpltYMgvPjc29p4UI09HEfGHR2gNBe9393GhCxO4JN9?=
 =?us-ascii?Q?grfvt01wJhhFTuJDpyK5lf4v0inLm/pD5Evh/p8GntRjR8MVuerWXL0LYyMg?=
 =?us-ascii?Q?4LkUlSXpTMzGS/GoLj0FhDdWQ+XaQCE7tqpanteByos0o1uygl+56aCSojHY?=
 =?us-ascii?Q?j3z2qONGShKYE2Z7CYeRyrazatHn+HAfpLNa8D4epNnijgmJvWJoiwJD3s8E?=
 =?us-ascii?Q?eCKlzKa3Espf/tpWJCIl9YbACHBKQZcqpU/aHhgr3BlS0sS7zULKmNvE7poE?=
 =?us-ascii?Q?NPw4IdYpMdFo4lBFXqqR3GtJjAbyZMfEUi3sBF4/B7RM0jIhkgh+jnepyoNK?=
 =?us-ascii?Q?3TXFaF+eqRIAKgNFmw8eG1clOXMbLqEGceTYQlq5leu98JHA7NasUKnGpaks?=
 =?us-ascii?Q?qA/vm+jEX1ergcTFSoNvGA7DpQLT6djhlNsTmJ4dkP/18j5tGl6CsE/COR3n?=
 =?us-ascii?Q?1nkkg+Ur524enuddDCUHOd7XYENORJJwPoKlfWoD45y95dPyJeOar1pEeebu?=
 =?us-ascii?Q?uhq0cqXP9XTFXhxBqZ7I/dWz8nhuVyqoW5ghQ1f2MULwRoK38HdmO28wdFfn?=
 =?us-ascii?Q?iZjFa6jozsTbfRoil60rS70CL1Nm9TZflt6jgWEMdNwWBwgmNbR4AHtRHVDY?=
 =?us-ascii?Q?HA3/JkA8u6/c0GfqejhyiooiGgnbJFmqKVYXyBnqG4iLuCQK/1AllpU7sAAQ?=
 =?us-ascii?Q?EVyd+HbxHMjdgBfyCqmjUT/ioRdHki6skYUuG6LRwV0isQs8LymUuN866FJT?=
 =?us-ascii?Q?TAv5LJ9Hhmxe6l7TZNfvO0DGwxjzlxGwub0YoOoiWfxfgiUZ22pIp02Zvzgp?=
 =?us-ascii?Q?H9klgz/xa9U72B/Ymq43oOEELEtSXMf9Q0Z3+yXkl6cgPmAmUMS1aIxNWEdo?=
 =?us-ascii?Q?+fntovWbudX875CQxKJyTySws35scLlzVLfebA7CEz0szoRWbvn1A6tNiy+X?=
 =?us-ascii?Q?C9DAeqIqStjbQeijm7NueW6CGeCFTVVuH6HK+UKKYF12BoFROVD3hDcse9zC?=
 =?us-ascii?Q?phAj5oy4jAvv9BquqzZOwNLL1nbz+ILg1ul5ok7bufXeUxFqAAmP+SQTeINY?=
 =?us-ascii?Q?VbnO4/q7HN1TagT+FWaujZOxiOsXuwEw/tfSOMdvuKZT2+lUgTcH9dZDEpD3?=
 =?us-ascii?Q?/4tNSgISsp/Bg1O77gYDe1aS/TQXJmzzQ0jyKoRTKZne4y6jHkNNy283+8na?=
 =?us-ascii?Q?bAojoki8uFKVIbfbTBCpscjoCIae+dlTeFL8/iZgRgkPVvWpUUwGUHAu1v5s?=
 =?us-ascii?Q?a9x2TzAvuR7r6oVKY5v76qmHjaYIKaDHVuJWItUzDHzKj8RF5BGJw6Q4/1O2?=
 =?us-ascii?Q?g2Ydqk77WipzK4cnChppDS3AMb1054a1o4ns/tK7fXetOGfrBCS4KkOAgsuT?=
 =?us-ascii?Q?HbR5hFmu6MIzHnXMywMn0REBg7SBvZBTk4RFxaPm?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: p0W2YXQ11w52IoYqaBuz34eYwbKx6PN9D905Rxx08560iRT1yWiV2Pmd/E8mXW89eKgQWEsCeSR1jW8TdzTS4culWA8hnJaCLpNnbA4oYJ7Nxr2kulc+EBHTosCfPiBZzCRPqlLplHBtUpuLXXBwHua4yit1EliW/DXJvcsY/asS5vU/cSQR+kzbC2HUkAyf3osWGDqFzjlBqNroqcxSl2CedYYbMMVSVZSMfFY1hThrYDW9OgxKRs0MypZieruKnp20q5qQAetj2EzQq7gTai521IcB0bm5mDOZbGu4/exfhOx88H136GUegNUAFRR/6A7vv+zuGDFBukSgk1cmHs6Q+Ub+RPKKksCltJKx0A7yBbhMoeJEeUIqoVAzH11w0pkasgQeOgNeAQCKZuHnpsT6BysgNr6BadpbZmrCAFcG/nSlU/O3/m/7Tnp3eth9xytthtLAsNhWrVyyJOjhjF3sF8NUCLx2ouq2Lu9cgNdc5I8ORsyvuENOnUvmakkfYGDXKBDt1sasj/rtPw740j8sGwQoye3WRZAnYn3bUMh+Dk0lER2y1k2anfZIY603+4dJ2hGNFgu32rGS09mGkaiIPeECvWjIUnIzd7C5Nd4=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c61d228e-8de7-4e2c-7d84-08dd54de1fa7
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Feb 2025 14:18:34.8714 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dB/eACFA1G79eh3UkUlliwdCEZgsbw07f8FS0OQ3iC824fyOREtBJk45cEnDcPrrqrbRslllqvqpBcSi1bo6WQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BLAPR10MB5025
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-24_06,2025-02-24_02,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 spamscore=0 mlxlogscore=999
 phishscore=0 mlxscore=0 suspectscore=0 adultscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2502100000
 definitions=main-2502240103
X-Proofpoint-GUID: tYk0FYDjadZEJXnldGT-xJIxBgDRVS8t
X-Proofpoint-ORIG-GUID: tYk0FYDjadZEJXnldGT-xJIxBgDRVS8t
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gV2VkLCBGZWIgMTksIDIwMjUgYXQgMDk6NDM6NTlBTSAtMDYwMCwgQW5kcmV3IEhhbWlsdG9u
IHdyb3RlOgo+IEl0IHNlZW1zIHRoaXMgbWF5IGltcGFjdCBzb21lIHVzZXJzIGF0dGVtcHRpbmcg
dG8gdXNlIHNlY3VyZSBib290LCBJIHRoaW5rIEkKPiB1bmRlcnN0YW5kIHRoZSByZWFzb25pbmcg
YmVoaW5kIHRoaXMgYnV0IG1heWJlIHdlIHNob3VsZCBoYXZlIHNvbWV0aGluZyBvbiB0aGUKPiBy
b2FkbWFwIG9yIGlzc3VlIHRyYWNrZXIgZm9yIHdoYXQgaXQgd291bGQgdGFrZSB0byBnZXQgdGhl
c2UgZmlsZSBzeXN0ZW1zIG1vcmUKPiByb2J1c3QgKGZ1enppbmcgYW5kL29yIHRlc3QgY292ZXJh
Z2UpPwoKWWVwLCBtYWtlcyBzZW5zZSBmb3IgbWUhCgo+IEFsc28gc2hvdWxkIHdlIHVwZGF0ZSBn
cnViLnRleGkgdG8gbm90ZSB3aGljaCBmaWxlIHN5c3RlbXMgYXJlIG5vdCBhbGxvd2VkIGluCj4g
bG9ja2Rvd24gYW5kIHdoaWNoIG5ldyBjb21tYW5kcyBhcmUgcmVzdHJpY3RlZCBpbiBsb2NrZG93
bj8KClllcyEgQ291bGQgeW91IGRvIHRoYXQ/Cgo+IE90aGVyd2lzZSBncmVhdCB3b3JrIG9uIGZp
bmRpbmcgYW5kIGZpeGluZyBhbGwgdGhlc2UgdGhpbmdzIQoKVGhhbmsgeW91IQoKRGFuaWVsCgpf
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVs
IG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21h
aWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
