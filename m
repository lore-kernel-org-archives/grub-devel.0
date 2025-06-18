Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 99B8CC7115A
	for <grub-devel@archiver.kernel.org>; Wed, 18 Jun 2025 14:20:39 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uRte4-0003aQ-3l; Wed, 18 Jun 2025 10:20:08 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uRte1-0003aD-1X
 for grub-devel@gnu.org; Wed, 18 Jun 2025 10:20:05 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uRtdw-0001Cy-FJ
 for grub-devel@gnu.org; Wed, 18 Jun 2025 10:20:03 -0400
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 55ICQ206029554;
 Wed, 18 Jun 2025 14:19:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2025-04-25; bh=kpLIecTo8tX2BYQxIc
 ToJrXVQwvBlFTSYsW4DzCVuoY=; b=FjslTE0+NeMQ3ztxug4YvVWqeU0lKSob1V
 A5OghxnNYicA52mL14O+9+MSB7MxjTpQcVcaL69elylZfHlKEVZwBewi3/f/Onh9
 nZI7G1bVLA6HTSE1M4FVQ0DJTuHnSNWJV8B5525vXem9dK0aZjOFV6/aniPZdkSz
 a7k567iF+TFviOzVzyHYeolBm96UUqOEmx8uGn1cb6j+54WLm7k9jYhD+zkL4ApH
 h9MnPYKfhr2uCUS68g6kwaGGQU8d/Gb3ylWJ1PGb6hucb/K+gkKOBxsDPij/9FqP
 JDaUWFdYHRr8qgAQEQAxHrBEfpf6IGSNvOnZxCHanPeNDTAFE3GA==
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 479q8r6xbs-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 18 Jun 2025 14:19:14 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 55IEC0ff034412; Wed, 18 Jun 2025 14:19:13 GMT
Received: from nam11-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam11on2041.outbound.protection.outlook.com [40.107.236.41])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 478yhafk9y-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 18 Jun 2025 14:19:13 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Grio/+yGZVxrvbDAPK8X6iWnFlUeMguJMJv1IPXPTW5Vk7zyFdcZafAWDV06n9NHsXIjoauGov4f4ZMfZq8EngXc6chraCcLjmQGx9AzkbJJGfcXPj2GHsHx2UEyTIw/5rk75IWo1Dl+U3PTV+bcu9oHWNRsyRw3uw37YPk49A2fX5oQY2wAnJ+TZb/wNiD/RlUV4aVPg++/rA3qkfZdELrNxXRIP1BMlSCPof2ftm5V1UHY8anPzez8ji92KSEjLt/gu+xckrhIbqe9lFsGmfoklPQ/POZnB72rPJOaPD212EEeoTtDpxNULm5PXd/J4u/x24XNyPROMB9Cd8ckuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kpLIecTo8tX2BYQxIcToJrXVQwvBlFTSYsW4DzCVuoY=;
 b=pmplvOEJvR2JtgIy4qxnoaA5mD9rrtz90FaKqCk/vp8DCdN2MG4paMtR39KinT9aDImcmG1aKP9O6onD1kzfFZgGNQhVVNz5hrFsXYE2nPTaakJKfhGhq2fpvuFIuoIIIlB1awHSd+JkaDe+9RMnFzgi1W4xlfMTm7G2e5rM3NjkFAwXABuEq0InK7yNijEBoD4XivaSLfES8H19Jx7ykSjZFQSj8SA7Jeg4sS8e8v6/aLnKHXJGzJttReQsLwCVSyhRmd7TnuHij05k10nWEJauDkRBXQDNCqxGAG4RN/FAdimhDiXY5uhYw4yLFFMLk7bAtPMgph5m9MWGxrPnkg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kpLIecTo8tX2BYQxIcToJrXVQwvBlFTSYsW4DzCVuoY=;
 b=V/GKRGqJmoI6Hb6WoUGC7S8XgY/i7Sn4A9WhA31TXaL6p7TELe5VU1jWuE8GjpI3RCFyF8oBE3kZLz/QAO9WhMoFhFS0VntPA5HdSF8U6GmxCiSy6Ymxs7dECW1X1Ezd8r/sz+kATLQyMpbT7SdBNcsVgFSTFUavLbcHWGq4PXg=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by PH7PR10MB6601.namprd10.prod.outlook.com (2603:10b6:510:205::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8835.19; Wed, 18 Jun
 2025 14:19:10 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b%5]) with mapi id 15.20.8857.016; Wed, 18 Jun 2025
 14:19:10 +0000
Date: Wed, 18 Jun 2025 16:19:05 +0200
To: Andrew Hamilton <adhamilt@gmail.com>
Subject: Re: [PATCH v2 0/2] Correct Build Failures with GCC-15 and CLANG
Message-ID: <aFLK2XBwZl780Guw@tomti.i.net-space.pl>
References: <20250618015826.270234-1-adhamilt@gmail.com>
Content-Disposition: inline
In-Reply-To: <20250618015826.270234-1-adhamilt@gmail.com>
X-ClientProxiedBy: WA2P291CA0020.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1e::9) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|PH7PR10MB6601:EE_
X-MS-Office365-Filtering-Correlation-Id: 360b0470-c70c-4bfc-d126-08ddae731813
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|376014;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?IxW9ZyAeie15ufSvRC13tERqy40jq17q2mBtPrWZ2iFKIk4f/v0BxYf8E5uX?=
 =?us-ascii?Q?G9REUHxZEbtmGcO31twBB4m4n6SuriydL9hvKJT05UF4bikkJXcpY4Ry0VsL?=
 =?us-ascii?Q?BpCPwRA39hNG9Im21pgbpqxn+QqTsABK2jZ8DNioRL1Y6rkWidlfnEPJ/NL0?=
 =?us-ascii?Q?HBH6pkFq6/9o1gbZbP8WJtB4ta0GDLKiM/UPjs3IDbeNkdXORltv6ljBezxH?=
 =?us-ascii?Q?5YTaMyK3wc9tn7jAQpr5qeXNvc1YPZy72BTxiEHa3mz2b7YuLEsx1Urg3I4U?=
 =?us-ascii?Q?RxN8D0mc6LIU37nwFnckNUAhfUoGEab02KkGaIJ2fdY3jT/gVWVNYrhv3jDX?=
 =?us-ascii?Q?uf0tFFkVgbP+GZF/JXGacygyAo+MC/R9VuQoKucxqFw6cglMFCQj1D0VHe92?=
 =?us-ascii?Q?MI27lxt8iPRZH9PlKc6Ve0+2RxH4UqNCOKFI35XsBOJnnYeDLfdmbRiwTRgW?=
 =?us-ascii?Q?dDecw8Cujw1XBIvNsEbihPv2w4tnuqJQ0D3sAkXlgwJdCLjmHgUxhIo3fsdq?=
 =?us-ascii?Q?QyPJq5YjniM+8VfNmRWc6n7HrZr3cMCozMKeUa7Jt+aa+Q3tV7pEXOGRCxAg?=
 =?us-ascii?Q?ayRST+LhoUSvcBDPuRMJ+jTV01znR2Y1Rrtv2sN2oUtWIbg4anKPvOxs4lL9?=
 =?us-ascii?Q?ep4VtH8x+QyGri4gObeSE0C4iCNccA+pr6QQ2RIssl6ROr7VEIrF6fn+K+qV?=
 =?us-ascii?Q?MaP/gvPWiIk+8AWLdqjhSd/6HfbvUR8q4VuS21CnlqLSs2822oZkkfWC/xHo?=
 =?us-ascii?Q?Wtj3ZqtkSy8MV5KeBT33Zr0Wrx2aQOLOvHsmGU35aGICEaYqyZpfzPwq0iaY?=
 =?us-ascii?Q?d6IMArxMr5SPq/neCw/vnvYaaIeRIohLXlXwd4drfUZ9c0dcs7GrNiqrHRBC?=
 =?us-ascii?Q?mIrvxUc9xgKtChWkP47J9itHFJfUZVwqXf4G/w9RJ6sb0eK62U+Jng1zFVhC?=
 =?us-ascii?Q?N3JkK0Y43148ywZ3g8JpOn9CTSgHeANEfIujO0TKDHEC2tqXR5uMINwQmNm9?=
 =?us-ascii?Q?D9iIn/Oebnfps92IYDNyl4i214UkRxPNjTjC8voiLdbLjuxbXiseLA8ee+/7?=
 =?us-ascii?Q?e3GyE29UTXKfxOsgVNimVVMVfDogmk9ilhp3gftDsLjlH4JlhN/4Qnnbj7Qe?=
 =?us-ascii?Q?rmGKQmtIP11Zvbp+n84/15W6EhrHezxufjZURA3e+bgSOdujOnTnVe05y3fm?=
 =?us-ascii?Q?pefnIPnRlWyozjb5viIvThUhV2OArsumWPOzJwyIHaCYqoF+7rwEEJmc1ieC?=
 =?us-ascii?Q?HnLXA5EZaYDSO20dpkhLVXvqn/i4f01GdGuQFkTbVSU2PXsXdH7CXpdV+qJ9?=
 =?us-ascii?Q?MqII7LQBBY/JKK9nFgeGEZ5gw1wsEFrOFLfMPfKbGRMTiHmI1PkVlOC9dHgk?=
 =?us-ascii?Q?Z92nivQ=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?vwDf9Y12rcolIiJ6+SvFzRVLUFEaIzWjBhZ/sdfT0ZviKI3TBPnfiQS2wdmQ?=
 =?us-ascii?Q?6zle5I3aGR+8P3xj5vAE68A/2IiSUh5zzPO8aY279Caa7vTSoB6KnyUcXhWI?=
 =?us-ascii?Q?R/8JZhH/PCH8ZRnEQkGELHfmgewAGPc98grHnx7fh26YsrsKkpPWP/dhRCXb?=
 =?us-ascii?Q?YUl0vUOhJnRaeg7oj7fa/NTesgY1613xSTrK//e3suhkhW0uSVRJaKQ6tIZY?=
 =?us-ascii?Q?9TgYckKhBNRij0dEGKkUve6hxLAaHgjnfwbmauW67BCm4MYyMVkUbO3H3jCZ?=
 =?us-ascii?Q?cZwbJbbjw+Mdf4camE4ipeJ53eH7tmBKe+ttAwSbh6kpcO6QKI4BxU+t+Fes?=
 =?us-ascii?Q?UgKx+I2GrOzW+S7R5krRSPGBNJ685AUDBFVU+ZJuF7VfFCGmMCMkz/s/5j4a?=
 =?us-ascii?Q?O2Hqz6zD2Z6rlULsOMW9cHncNJwzX1KsvjVW+fvquCGEFOP1J6wfbWNR0oJ6?=
 =?us-ascii?Q?m/d6w+VBnR8fKLU9szwT/9J+Z1tdUerGRA5GrqqN+MNShPtCw4rd9r3wbMDu?=
 =?us-ascii?Q?JhTrNWaTR4yz+JIiXNc02Xa3LmtFOyjMJP/KbViz8xKY9ebS8WKs0T0LXTL5?=
 =?us-ascii?Q?XIBfTArvcqS8xdAXc8ELCLJs6VCnahxxU5urOkQSan0t/9tZoDsIexeLwJ0z?=
 =?us-ascii?Q?IhVtNffR0qSM5duxEYIhLnvBmLA2HPNIpdARBvhYKf4naUvpWtob0FN2HsB5?=
 =?us-ascii?Q?Jh/sNToXApTheYUjyDBmfTr/QDqWCRPsolSAGo4YLGhWte3BqUgAxWKT1jEl?=
 =?us-ascii?Q?mfCNh36NfoSxeQBNUeMS0o2B+nfmLBy0gbED7oxuH6J1joUVQBXhglhFFLTY?=
 =?us-ascii?Q?cheM7Aw7D6I5TUeyROZ76DxWrXmYVCiADcWNkIvGBkU9YFPaB4W0l5Wk86RS?=
 =?us-ascii?Q?9xfTXZWxGQoBiesusPmz+CQOMP/U4r2hcODGmD3qAjTQvVJsEfuglvKeQroG?=
 =?us-ascii?Q?nhjFkoHRmKU+Tfw+fN2iTFINzjao0NpeYnKIbLnwB9NceKd+XtRgBTIDc324?=
 =?us-ascii?Q?LPbMiOopsyaYBat+N1Yms7yZEF/BUqElHNjSD4UseJf7yena1x0eTZomvO4K?=
 =?us-ascii?Q?4WZeZhxVGmCDUkaoY1SZuj7iYCA4irkpxEdfZMWOOmOgWw7bOxXF4Xpkf1gI?=
 =?us-ascii?Q?5AIDiZ8Sl/K3/Qgb/6/XrV6wJ9O+mE25c1j+cumRE4RdsYcfSy/7lSg2HpWq?=
 =?us-ascii?Q?t38Bbh6Y+foOpUMWRfxxzLAcTMiH5P350InxzWQbFgZvptNXGYE3sbkJdvJK?=
 =?us-ascii?Q?fk6m4p44TcrLbJeWUrSAVo1KTG7PEcNG8S7x6xmD8MUnWQ2mfOt8zITmX935?=
 =?us-ascii?Q?sRdm7au//DtgYeDFSbnkJOyw2vrxqf41eHzVUwbVTEvHv39iQJNtVUHRz/Lo?=
 =?us-ascii?Q?5eSeTg+TAnL9H9t1JKJuFc+rHKS6SiGKRBnQ8beCzBetKCv8aNfC1PCErY3d?=
 =?us-ascii?Q?6iS9Z0N61NoK5SyD1NDcLWRagfPqtlz8Vbmrt0Xg5eKsdV4PvJ9CLb1aa/jV?=
 =?us-ascii?Q?JXLd6OL3hiuS5pZbb9cTHglWSAgaHEWD+RXE8eZUBOEEAdV83JSmsu99L0Kh?=
 =?us-ascii?Q?PMcBT4VOI4f4WD4fD+v6CdYRlzbpBzTlL4T+NN2D?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: ScAwxZZJ10VHtWtMKuritEphavnwd6CZXMFDmPQ1ndGUA97gvauGVCl/Ux0v+fAcJzt2UgoDgdpCJchDwtSL729DBHmo9PwyMJsIJSHCWcSRvHtU8ArAwmOtnA3uaS7h3D9AUExafpuqFoqOLbPT7LUgtIJzcXT9urOtWgB1yhVxHrDyxI/APbo8CKkxYwefZV2JsdhxTn6HMgvrk3c3FAROH8y16gl+aRSNwejSQ1VwkBW03UaN8zDcUqy26ymuMtew6qnSfg3epgt/C7VMvjYnFdihholmRSbVr5nWlnjR3upSzcBdR7u3SECH7EBIrNLlASs7shkwNzD0Yyx0SOSRpy8+aohP9l+Hm8RVWq2RTrF//B+/ndbgn5vQu4YwSogZIrjKjsdg78UHPE/Km4jdJrJ5IpRfzdKdN/72T3MyeMKFatS8bGN8G9SxPyaao5FzlDKsbrR3TBKZhPPjlYBLJdc5shq/zbDCf3xNTmUp3Xo5fyzCGwmCdU/oEMJOV0ovXMaMn+6pNRmOh2iS8ukWzYMjsuNNhkXdmJo4kwZhXHoCqBiMvRGwOI3rz4LcpOuKBkVeALBnpyv8eOZdq45d8eyzdyWkSN3isTWGUM4=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 360b0470-c70c-4bfc-d126-08ddae731813
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Jun 2025 14:19:10.6117 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qQspjEkFFUjICNiHM5uPYYyxGrlgIq1gCXRa4RrYpAeHXsyaCpRcLbai50mYqu2nxG7OFWqn9Bg80JVZNSJn6Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR10MB6601
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.0.736,FMLib:17.12.80.40
 definitions=2025-06-18_05,2025-06-18_03,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 spamscore=0
 malwarescore=0 adultscore=0 phishscore=0 suspectscore=0 mlxscore=0
 bulkscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2505160000 definitions=main-2506180120
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNjE4MDEyMCBTYWx0ZWRfXxXTCYLGHs4fo
 dbuZKACJAxrxzdRb+rW7iVYXVDcBsBthsJcbqYk73uslFGaJY/qz254VmoYoLOs6OuxsaYP7mUk
 mZji+r7MclU4EuJdlCd8cwzHT0EAR7KmL9umDLtJG1ahDnYFFMJInWlV7vznUQIpH12AZh0ZSvU
 o5DyqsNU+wyRrvKHwexDONh/lfruTh+ETiYRB219oaZR+D8lpONdJ0JmtoWamijyU3JW358QxZT
 FCyob9fRq78cm42n/5Nv4AeHz0Yc95oHVCPppTJn7zZf/z1PJNwEAsomY/dhWPC/K5ar3NpNZtx
 zPRAD5dKte8uMJL5GkWaQ8aGvyHrmqycJtfFK6+DkqJctOME9JI9zrAs771mZrefEGeICFyVfGH
 2A1BmWjdZCRuhEjOdXB3h+BAEcFWfyLqBPO09aPxtxXv9MVhANVWO8PGJNNM/zSl+k97veB0
X-Proofpoint-GUID: h0KBlFgDn8AoviYDlpwywjboRlxzen0P
X-Proofpoint-ORIG-GUID: h0KBlFgDn8AoviYDlpwywjboRlxzen0P
X-Authority-Analysis: v=2.4 cv=dvLbC0g4 c=1 sm=1 tr=0 ts=6852cae2 cx=c_pps
 a=OOZaFjgC48PWsiFpTAqLcw==:117 a=OOZaFjgC48PWsiFpTAqLcw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=wKuvFiaSGQ0qltdbU6+NXLB8nM8=:19
 a=Ol13hO9ccFRV9qXi2t6ftBPywas=:19 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=6IFa9wvqVegA:10 a=GoEa3M9JfhUA:10 a=mDV3o1hIAAAA:8 a=yPCof4ZbAAAA:8
 a=EqeMRJJ4XJqoNLrjMt0A:9 a=CjuIK1q_8ugA:10
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org,
 rudi@heitbaum.com, phcoder@gmail.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVHVlLCBKdW4gMTcsIDIwMjUgYXQgMDg6NTg6MjRQTSAtMDUwMCwgQW5kcmV3IEhhbWlsdG9u
IHdyb3RlOgo+IDEuIENvcnJlY3QgR1JVQiBidWlsZCB3aXRoIEdDQyA+PSAxNSBkdWUgdG8gbmV3
IEdOVUxJQiBjb21waWxlCj4gd2FybmluZyBkZXRlY3RlZCBieSBHQ0MuCj4KPiBQdWxsIGluIGdu
dWxpYiBmaXggdG8gYWxsb3cgYmFzZTY0LmMgdG8gY29tcGlsZSB1c2luZyBHQ0MgMTUgb3IgbmV3
ZXIuCj4KPiBQdWxsZWQgZnJvbTogR05VTElCIGNvbW1pdCAyNWRmNmRjNDI1MzQ4MGEzNDNkZGUz
Mzc2Y2U2ZmQ5OWMzMTZhNTMyCj4KPiBHQ0MgMTUgYWRkcyBhIG5ldyBjb21waWxlciB3YXJuaW5n
ICItV3VudGVybWluYXRlZC1zdHJpbmctaW5pdGlhbGl6YXRpb24iCj4gdGhhdCB3aWxsIHRyaWdn
ZXIgd2hhdCBpcyBjb25zaWRlcmVkIGEgZmFsc2UtcG9zaXRpdmUgaW4gYmFzZTY0LmMgYXMgdGhp
cwo+IGFycmF5IGlzIG5vdCB0cmVhdGVkIGFzIGEgc3RyaW5nIGJ1dCBhbiBhcnJheSBvZiBjaGFy
YWN0ZXJzIHNvIHRoZSBsYWNrCj4gb2YgTlVMTCBzdHJpbmcgdGVybWluYXRvciBpcyBleHBlY3Rl
ZC4KPgo+IEdDQyB0ZWFtIGhhcyBhZGRlZCBhYmlsaXR5IHRvIGZsYWcgc3VjaCBpbnN0YW5jZXMg
b2YgYXJyYXlzIHRoYXQgdGhlCj4gY29tcGlsZXIgbWF5IHRoaW5rIGFyZSBzdHJpbmdzIGFzICJu
b25zdHJpbmciIGFycmF5cyB0byBhdm9pZCB0aGlzCj4gd2FybmluZzogX2F0dHJpYnV0ZV8oKG5v
bnN0cmluZykpLiBSZWZlcmVuY2UgdGhpcyBHQ0MgZGlzY3Vzc2lvbgo+IGZvciBtb3JlIGRldGFp
bHM6Cj4gaHR0cHM6Ly9nY2MuZ251Lm9yZy9idWd6aWxsYS9zaG93X2J1Zy5jZ2k/aWQ9MTE3MTc4
Cj4KPiBUZXN0ZWQgdGhhdCB0aGUgY29tcGlsZSBub3cgc3VjY2VlZHMgdXNpbmcgY3VycmVudCBt
YWlubGluZSBkZXZlbG9wbWVudAo+IEdDQywgYnVpbGQgc3RpbGwgd29ya3Mgd2l0aCBHQ0MgMTIu
Mi4wLCBhbmQgYnVpbGQgc3RpbGwgd29ya3Mgd2l0aCBDTEFORwo+IDE0LjAuNi4KPgo+IEZpeGVz
OiBodHRwczovL3NhdmFubmFoLmdudS5vcmcvYnVncy8/NjY0NzAKPgo+IDIuIENvcnJlY3QgR1JV
QiBidWlsZCB3aXRoIENMQU5HIGR1ZSB0byBhIHJlZ3Jlc3Npb24gaW4gZ3J1Yi1wcm90ZWN0LmMK
Pgo+IHV0aWwvZ3J1Yi1wcm90ZWN0OiBDb3JyZWN0IHVuaW5pdCAnZXJyJyBWYXJpYWJsZQo+Cj4g
SW4gZnVuY3Rpb24gcHJvdGVjdF90cG0yX2V4cG9ydF90cG0ya2V5LCB0aGUgJ2VycicgdmFyaWFi
bGUKPiBpcyB1bmluaXRpYWxpemVkIGluIHRoZSBub3JtYWwgKGVycm9yIGZyZWUpIHBhdGgsIHNv
IGVuc3VyZSB0aGlzCj4gZGVmYXVsdHMgdG8gR1JVQl9FUlJfTk9ORS4KPgo+IFRoaXMgY2F1c2Vz
IHRoZSBHUlVCIGJ1aWxkIHRvIGZhaWwgd2l0aCBjbGFuZyAob2JzZXJ2ZWQgd2l0aAo+IGNsYW5n
LTE0KS4KPgo+IEZpeGVzOiAgNTkzNGJmNTFjICh1dGlsL2dydWItcHJvdGVjdDogU3VwcG9ydCBO
ViBpbmRleCBtb2RlKQo+Cj4gQ2hhbmdlcyBzaW5jZSB2MToKPiAgLSBSZWJhc2VkIHBhdGNoZXMg
YWdhaW5zdCBjdXJyZW50IG1hc3Rlcgo+Cj4gQW5kcmV3IEhhbWlsdG9uICgyKToKPiAgIGdudWxp
YjogQWRkIHBhdGNoIHRvIGFsbG93IEdSVUIgdy9HQ0MtMTUgY29tcGlsZQo+ICAgdXRpbC9ncnVi
LXByb3RlY3Q6IENvcnJlY3QgdW5pbml0ICdlcnInIFZhcmlhYmxlCgpGb3IgYm90aCBwYXRjaGVz
IFJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPi4uLgoK
RGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpH
cnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5n
bnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
