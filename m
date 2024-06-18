Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D72DEC27C4F
	for <grub-devel@archiver.kernel.org>; Tue, 18 Jun 2024 15:41:56 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sJaxr-0000va-Qh; Tue, 18 Jun 2024 11:41:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1sJaxq-0000ut-59
 for grub-devel@gnu.org; Tue, 18 Jun 2024 11:41:42 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1sJaxn-0003cF-O1
 for grub-devel@gnu.org; Tue, 18 Jun 2024 11:41:41 -0400
Received: from pps.filterd (m0333521.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 45I7tUP3001177;
 Tue, 18 Jun 2024 15:41:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 date:from:to:cc:subject:message-id:references:content-type
 :in-reply-to:mime-version; s=corp-2023-11-20; bh=i5sSa6vMKZ4VnyZ
 3qRN8gXaY4Uf8Pnm3TkontU1qAmo=; b=SF/Hd09OgHZzL3cBDf61mPhOkxDuY1K
 /iH61K1kHP7ajY4EX+3jUKlbI4G2iPOoR17NvjtVejrbVFtq3dlTKgMDENHWh8Xv
 66EX4ahBKBPPZuipa5kAVC8N+62dVQ/DUWQMAgFpgtpLSQMYdUeiFg4Mq1X/xlOs
 a9CWq3ifMIxwtlhbwrb42zSGtw+2eZ8L3Hu3kZHdCozxDojrGNUCxrYrolt1Foxr
 OaWvsoN6G8e7uRhbAt/4J2ECj+KJal6XZY27123invhuEnujxKpwSZNsSFqndCeQ
 E6S6/vWsuiJIRIauJChxq8BJ82Zs1O3W/mAuIM4/uqDbf7uPF3B8+CA==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3ys1veda4c-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 18 Jun 2024 15:41:22 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 45IEvHfS033019; Tue, 18 Jun 2024 15:41:22 GMT
Received: from nam10-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam10lp2100.outbound.protection.outlook.com [104.47.58.100])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 3ys1d821ek-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 18 Jun 2024 15:41:22 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=Bod/UFw+iv9qjIe9XfIN3QUWGVrdR4UUPQSHkhHU2rZwcKfOOxVfZXdH6tkVrbHhODINcsezirHjuJ7wfzbONB6t95wElnzVdKOAAK3D16SU7viFa2AHORIJKzmIpNN6Qd7E9dbnkm72LHp891D9WG3JQrp0FwULVEectkUZ9Brl03Ew8332jOT584RMPlPsx65c3Trt3xMb1WxnALnrKHGp5Mp0BOMh7qNlV4tHp/lAnJCZawu07/bX+51Xb5zJZAUit43S/E1ZDmIfCeA6sP70Nm/cZnKiwcChhai+A+EEHq4KVEV6bS0Txz+Fsay1xryW4rzQ/XuyET7uyB0pxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=i5sSa6vMKZ4VnyZ3qRN8gXaY4Uf8Pnm3TkontU1qAmo=;
 b=oYJIWaXvqXQINXmzl0rf/7N8+vQ/Hl+IOGmvNfY8uu4eXKcUmzLr8Wv1g32GzJxle49+YWnMPKS4FsYv24hNow3S/6aOJQlXBDbHHT4su4bjBSbRCYl99RpOw4M0ZRPS334AAk6B2hI2lFg5AWMNyGg/nZ3nQaOZR/kXh3SJgNDAeGkWPsl1gSfpyNY2NfkY1hmQe8gNYxdnmfJFno4QqJe/4MtPr9IjowSwarKRoF4QZyJa3DP39ScXmWHy6jqFCyyn6DEnycb6mFLtXgYvdKr9fV0rupKg0O12YKG/ikbu5w5MklIB5wBQuqNLSFEYRY3UCUctZsuX4ckLsVpkkQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=i5sSa6vMKZ4VnyZ3qRN8gXaY4Uf8Pnm3TkontU1qAmo=;
 b=EuGGrOTmT3SqOjiUIFP/nLz/jacQfwUz26WBfyXXaCDg/a1cPImZ4iVjKhhwQ4gIyrIJ6hI1gKlsRwxisdi8H8l3ADib4N2tZ4G5RbjmFri3nykJTU+qxszFVDBh7v1pLUlM+eRTFK3q1Kzvfl5aiiVeg/jV347w38xc3IeunaQ=
Received: from LV8PR10MB7920.namprd10.prod.outlook.com (2603:10b6:408:1fd::10)
 by BY5PR10MB4340.namprd10.prod.outlook.com (2603:10b6:a03:210::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.7677.30; Tue, 18 Jun
 2024 15:41:19 +0000
Received: from LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::c7d2:7ee3:c9c8:296e]) by LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::c7d2:7ee3:c9c8:296e%4]) with mapi id 15.20.7677.030; Tue, 18 Jun 2024
 15:41:19 +0000
Date: Tue, 18 Jun 2024 17:41:13 +0200
To: Gary Lin <glin@suse.com>
Subject: Re: [PATCH v17 10/20] tpm2: Add TPM Software Stack (TSS)
Message-ID: <ZnGqmSIJaresl2Hg@tomti.i.net-space.pl>
References: <20240614064553.21614-1-glin@suse.com>
 <20240614064553.21614-11-glin@suse.com>
Content-Disposition: inline
In-Reply-To: <20240614064553.21614-11-glin@suse.com>
X-ClientProxiedBy: WA2P291CA0021.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1e::29) To LV8PR10MB7920.namprd10.prod.outlook.com
 (2603:10b6:408:1fd::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR10MB7920:EE_|BY5PR10MB4340:EE_
X-MS-Office365-Filtering-Correlation-Id: a3cca08b-771a-4ccb-ef9d-08dc8fad18fa
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230037|366013|7416011|376011|1800799021;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?CXWvNbofCdDxWOoJmzLLBjzKLs8gtGsESinlXCddKdvejtOpEoOJuCCwB2XQ?=
 =?us-ascii?Q?hl202T7h5blbUkXZdRNp2duckGtE2/PVCi+Y6czQmZSx/nAID+V+ll+TuPG0?=
 =?us-ascii?Q?5qYHaGThjLHqvOji0qtlPdBT43579FAIivJ0Ssn39lzB/KuaOb4YWPNL43no?=
 =?us-ascii?Q?G1I+YnGxHg0zJRUMzLJ2c/b7nntvIgL7kORlOCZCtUTf14XnV/6h/l03QhPD?=
 =?us-ascii?Q?nQ4CtOoB49GwAjG9rMnbcZBGzDoMAf4ywhfzECBGp8iJd7iqWShe/m87m0nJ?=
 =?us-ascii?Q?QsD8bSh2VLmmyea5trlvJX6qDFrwEMXFnrFfAgVEjdVlOtu7AUrsBnt/6lh6?=
 =?us-ascii?Q?Ed+8dzFRaEc0d7CUQnypDBszUwGBbWXDuBSeuXXoY2APefILDBHIgRAlzumq?=
 =?us-ascii?Q?5FB1uczBtSKJavMJjxjrM4jHwwP6CokH7qY8STJ60HnFIPUtGMvzxTb42nri?=
 =?us-ascii?Q?oA16iQYyGoHbx0kTNpv2a6wop6nwxoKnC1v5oQo9iYltPFSYICWF+yHw6NCS?=
 =?us-ascii?Q?WNRbc/yfbwN4MR/ebX3Q79KSd454nxofi7juF5gm2Qso1TuUDtoc7jPGscAN?=
 =?us-ascii?Q?BOP/CZ8+zboR5jx9pBd3yiebqQaVRneFcR/Kz3mpgAa8LrD2m/5F/WaBalQL?=
 =?us-ascii?Q?KfBzUOAHgyOgFg4uSCsqwgDdG2R73Hkby5LTwonq2eOWZ3RsUEVAituYHrEI?=
 =?us-ascii?Q?dLmiKkSsVu+/vQJdOQw8X7Laz3apfzX7Qa89FMVJvUx4oe+6OyVos80ZOVcM?=
 =?us-ascii?Q?EppMqeMv8ai8G4EaunEduOjW1w5D0c7zKBQxzCslEuef0ZkZQxla8YnIhr1R?=
 =?us-ascii?Q?UA0Pr/g2eCbPSKP5BiDzbb2ziE/RZ/4Wv0ZefTgL2tBCh+5DExa9n0L/od/2?=
 =?us-ascii?Q?Phv8BHKsMeKJO+rTuXaZNQSj9LeEVXl8K0B972+wHhwgpOK+eXuRKdzIkwpZ?=
 =?us-ascii?Q?XNPdcoh4Mr7l0kWe9/gj/9hkQoYyDAtLOwDDtoh+GoCGRicDL9SzKQJ6pFL+?=
 =?us-ascii?Q?CX0wiYMzD4Q79Py+27XqO6SaldXlehJgJ0FdXriKtwO5ww8UWUW31HtgwYAD?=
 =?us-ascii?Q?4YQPWS6xrza6uA25+r7eqDO295GjBXCaLzJNE/65CTtpqH98c8thd/OEetoo?=
 =?us-ascii?Q?UaLUwq+iZY4gwZnbd9RCGleag86TgVXuj5CipOjAvfAAuo/JHJc02gYi2U/D?=
 =?us-ascii?Q?f6l7I3r0W01h/LgQzW8yt6MaPaeqEmNhxsv6KA22+rbruCNc332kVccp3oON?=
 =?us-ascii?Q?mF8JeOnsv5TDoU0ZfrDpIX9ffbnw2Cmo5KrFVtbkD2rrDIfw38mhJp1pfVO5?=
 =?us-ascii?Q?3+1YGgWuYgny3Q8t5zM0xwyg?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8PR10MB7920.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230037)(366013)(7416011)(376011)(1800799021); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?c19gV2KeC1ykuieDlNHTpAcw1kacZc7FY0671x7ZPwSbPZjMeluZ+xxcn/9M?=
 =?us-ascii?Q?2cOMdEkyZnG8sqcI75g8CSaPjhdJEqXS0QmWpyRo5CDeYxR7MgYV5a/v0y0q?=
 =?us-ascii?Q?y8cCifT6MMMvcpXGhFDFBLKPk/0MAhSNEjWTejSAfl0mZcBF0/Ans76srLwG?=
 =?us-ascii?Q?HgHb2eOzL8RX3+F8TNf50WT42VE0d/OJT2vo/eLB8j4KtpmydOUfnOlNEOcY?=
 =?us-ascii?Q?91k3YYJBVbY2YPupHa6ke0lnjmVkBI9BHnIRKCOCt/XlysT9gqbLGsg523wJ?=
 =?us-ascii?Q?7Pa4cehLfoc07MHe5NM9CsR5P2bjekOFA5eR4IImjH14JmNY/5LFqetv3wb7?=
 =?us-ascii?Q?soDvBifRW5yEmC13ZflqHAT4VIquglqLUE6m0wSpf8QN4QwNXjuUZKinIYLQ?=
 =?us-ascii?Q?+B5KNyHwBNWuaCQkJPl37Gk66fSA3BdIfcYOI880xBd8EpTMcSLMbJhEegW3?=
 =?us-ascii?Q?3L76UPJLmgQpIq38Y/c5Rx1DS86OAyLzt2wqLgwzfDuLhsqvjkDgNHG8U3xK?=
 =?us-ascii?Q?B9OG7e46PBBTaUsw7w2No4aEjEyWuM5kWYMZrN7VvDOtTJ40Ggllj0jcjLss?=
 =?us-ascii?Q?UK62qvCv9gVT3Nl2PlY0tHA62YflpCJ4u8IGTwcGDlsOb6Qd8nG9hbdYrw5p?=
 =?us-ascii?Q?SCJTj5kxfJrolYU2wLRXJQQQB56dVTg5qOjmeNdPxUE+SVjUjg+iGWSmMTk/?=
 =?us-ascii?Q?xpDBa/kxeZuEjL0bKCkJhg8KXA6PiCamS2r8qZ1+e6PbeoYXPWA6QIKc5of8?=
 =?us-ascii?Q?POcJ/Fd7mW6LKl0vbTfGd4glaDnGxQX8vwLIKTwvYZqKtTcifGjGr2speIaG?=
 =?us-ascii?Q?LSLuPJzhf69rygZhYKHousMqAoLHZbEd+oDyd743ntXRcPa+04Z6HWrsauq/?=
 =?us-ascii?Q?9e+ZV0M+T3IqZU+CubtJc7ZxcNHJ/yfiSIskAcglq/Po/7nD34gd+7X00Pfr?=
 =?us-ascii?Q?F8NBi7LJFHNUk81cFyDcvP8lQUdEQ0l9rsdGMaysYS3c433Uc3feLijmuOLJ?=
 =?us-ascii?Q?dEAPDxF6jnNv4P5t/URKT+kxaKvTmdyQRzJbGib/e4wLaNknq21cxYWwb9gh?=
 =?us-ascii?Q?Uc5DqDuFl+EkMixadW15SDrM4gFSruh6GQS0RRNWFe0IspgcS9Dxt6iEdQ5Y?=
 =?us-ascii?Q?TSOQe6J9pXVTcsruR6G8EXgAIaTh/rBb+SuX78NjhVFTLq1QtizaXRKpg7CM?=
 =?us-ascii?Q?FKeyIrqUNKHN09Q2ZfmB4t0u2VNOlKTgcBn7lIfYZV9JnXEXtjSRw7kKdDrL?=
 =?us-ascii?Q?MTYEdvF/AqGM0fxd3HkebaXi0UR43EhAYUAD4pUEDb5IMAYYQ0hYrwpu9z7i?=
 =?us-ascii?Q?LKoYo19uKuBfM0qE5PErWcLpbOBO8yNL4svwTJC2rYH9CfKEdDpVv08i0Nww?=
 =?us-ascii?Q?tDRoktBFihm2MaTgl8/qUCwm8pjWU5GshwPY00+Tq2//XIxg/iM4agamcuo5?=
 =?us-ascii?Q?npYcsBPP7AfZOdiBtH3ZM9xtbXsgXkrbiuckRmLsXt/xfeIlkdmWTwYvydW2?=
 =?us-ascii?Q?Yq7SavjS1fTdH+wGtvPVDAxD1TKrvhSNDEooH+mo2tGJ5WJevazjTMZGlmnL?=
 =?us-ascii?Q?kZqN0W6yYcfAsOLvmFbr+Qx3Kt9tYg1JvQTpTf8b?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: KG/td8WHgESQBgEOTHuFS6Hg6LHY1PxXtJjQK2V/V84ttod5q+44YdIMdSwEp7vwqGQ/QAmRg/84oPn0DDlvGl7ZJQPliqCUAtFekvY5sPFpl9+sl7o20UGVbEhTd9rVMwLgtqD8igSEk6E3Dghz7z9JykJxaI4IhIJeqagoOYBzSrY6pQEtfWZ9y/9LPSRXBuuEoBw/NwcNlGJH8427iMS+R9CZFex1Wq4cE2A16C8i1wRuKWCBoBAQiVBlPDBZbeQdw18i2Rh9qEA12Mifx3G6kBJnd08A8lkDY5sttS8eKUb3FLUR5fpoci4+Fp85CA35UIBGNZDMfe5TuU5xMFkXTFh+D0QZmP6hQctcAc3vvRUwkT585StkFem6j24Qm1d7znTS0zTpxfOv+iiTXmKmsH4MZxTCLPTX5Rh4hsVUMt0Zv3ty1UQReWcao6iISa0xJBCGrDx+NRiQnXBIOqdDZXtwjqMKAc7oLWx3O7BhvBfgefYbwqQgj9CXZAqArHqMN8d6mfKeue25MfPFj+9mCcp/eqTzWqkOX4n4yn0l+QLUiN5dFQaRNvYhCC2BgYu1z3UZOkJ55IO1Zx3QfgwPdtgq+h6uXRKv2USEMdg=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a3cca08b-771a-4ccb-ef9d-08dc8fad18fa
X-MS-Exchange-CrossTenant-AuthSource: LV8PR10MB7920.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Jun 2024 15:41:19.2635 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HKJ4perR/YRKIoUZ0C0boMojxkBkeLvhN95qYOpOthDDTQe1FHzWlUbofB6uh4j3UseUepn5FRHhG74qCfUasg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR10MB4340
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1039,Hydra:6.0.680,FMLib:17.12.28.16
 definitions=2024-06-18_02,2024-06-17_01,2024-05-17_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 malwarescore=0 spamscore=0
 mlxlogscore=999 mlxscore=0 phishscore=0 suspectscore=0 bulkscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2405010000
 definitions=main-2406180117
X-Proofpoint-ORIG-GUID: j56vFEZdtGR9dDtMZ9iG4Kg4WNJzy7NQ
X-Proofpoint-GUID: j56vFEZdtGR9dDtMZ9iG4Kg4WNJzy7NQ
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
 The development of GNU GRUB <grub-devel@gnu.org>,
 Hernan Gatta <hegatta@linux.microsoft.com>, Daniel Axtens <dja@axtens.net>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gRnJpLCBKdW4gMTQsIDIwMjQgYXQgMDI6NDU6NDNQTSArMDgwMCwgR2FyeSBMaW4gd3JvdGU6
Cj4gRnJvbTogSGVybmFuIEdhdHRhIDxoZWdhdHRhQGxpbnV4Lm1pY3Jvc29mdC5jb20+Cj4KPiBB
IFRydXN0ZWQgUGxhdGZvcm0gTW9kdWxlIChUUE0pIFNvZnR3YXJlIFN0YWNrIChUU1MpIHByb3Zp
ZGVzIGxvZ2ljIHRvCj4gY29tcG9zZSBhbmQgc3VibWl0IFRQTSBjb21tYW5kcyBhbmQgcGFyc2Ug
cmVwb25zZXMuCj4KPiBBIGxpbWl0ZWQgbnVtYmVyIG9mIFRQTSBjb21tYW5kcyBtYXkgYmUgYWNj
ZXNzZWQgdmlhIHRoZSBFRkkgVENHMgo+IHByb3RvY29sLiBUaGlzIHByb3RvY29sIGV4cG9zZXMg
ZnVuY3Rpb25hbGl0eSB0aGF0IGlzIHByaW1hcmlseSBnZWFyZWQKPiB0b3dhcmQgVFBNIHVzYWdl
IHdpdGhpbiB0aGUgY29udGV4dCBvZiBTZWN1cmUgQm9vdC4gRm9yIGFsbCBvdGhlciBUUE0KPiBj
b21tYW5kcywgaG93ZXZlciwgc3VjaCBhcyBzZWFsaW5nIGFuZCB1bnNlYWxpbmcsIHRoaXMgcHJv
dG9jb2wgZG9lcyBub3QKPiBwcm92aWRlIGFueSBoZWxwLCB3aXRoIHRoZSBleGNlcHRpb24gb2Yg
cGFzc3Rocm91Z2ggY29tbWFuZCBzdWJtaXNzaW9uLgo+Cj4gVGhlIFN1Ym1pdENvbW1hbmQgbWV0
aG9kIGFsbG93cyBhIGNhbGxlciB0byBzZW5kIHJhdyBjb21tYW5kcyB0byB0aGUKPiBzeXN0ZW0n
cyBUUE0gYW5kIHRvIHJlY2VpdmUgdGhlIGNvcnJlc3BvbmRpbmcgcmVzcG9uc2UuIFRoZXNlCj4g
Y29tbWFuZC9yZXNwb25zZSBwYWlycyBhcmUgZm9ybWF0dGVkIHVzaW5nIHRoZSBUUE0gd2lyZSBw
cm90b2NvbC4gVG8KPiBjb25zdHJ1Y3QgY29tbWFuZHMgaW4gdGhpcyB3YXksIGFuZCB0byBwYXJz
ZSB0aGUgVFBNJ3MgcmVzcG9uc2UsIGl0IGlzCj4gbmVjZXNzYXJ5IHRvLCBmaXJzdCwgcG9zc2Vz
cyBrbm93bGVkZ2Ugb2YgdGhlIHZhcmlvdXMgVFBNIHN0cnVjdHVyZXMsIGFuZCwKPiBzZWNvbmQs
IG9mIHRoZSBUUE0gd2lyZSBwcm90b2NvbCBpdHNlbGYuCj4KPiBBcyBzdWNoLCB0aGlzIHBhdGNo
IGluY2x1ZGVzIGEgc2V0IG9mIGhlYWRlciBmaWxlcyB0aGF0IGRlZmluZSB0aGUKPiBuZWNlc3Nh
cnkgVFBNIHN0cnVjdHVyZXMgYW5kIFRTUyBmdW5jdGlvbnMsIGltcGxlbWVudGF0aW9ucyBvZiB2
YXJpb3VzCj4gVFBNMl8qIGZ1bmN0aW9ucyAoaW52ZW50b3JpZWQgYmVsb3cpLCBhbmQgbG9naWMg
dG8gd3JpdGUgYW5kIHJlYWQgY29tbWFuZAo+IGFuZCByZXNwb25zZSBidWZmZXJzLCByZXNwZWN0
aXZlbHksIHVzaW5nIHRoZSBUUE0gd2lyZSBwcm90b2NvbC4KPgo+IEZ1bmN0aW9uczogVFBNMl9D
cmVhdGUsIFRQTTJfQ3JlYXRlUHJpbWFyeSwgVFBNMl9FdmljdENvbnRyb2wsCj4gVFBNMl9GbHVz
aENvbnRleHQsIFRQTTJfTG9hZCwgVFBNMl9QQ1JfUmVhZCwgVFBNMl9Qb2xpY3lHZXREaWdlc3Qs
Cj4gVFBNMl9Qb2xpY3lQQ1IsIFRQTTJfUmVhZFB1YmxpYywgVFBNMl9TdGFydEF1dGhTZXNzaW9u
LCBUUE0yX1Vuc2VhbCwKPiBUUE0yX0xvYWRFeHRlcm5hbCwgVFBNMl9IYXNoLCBUUE0yX1Zlcmlm
eVNpZ25hdHVyZSwKPiBUUE0yX1BvbGljeUF1dGhvcml6ZSwgVFBNMl9UZXN0UGFybXMKPgo+IFNp
Z25lZC1vZmYtYnk6IEhlcm5hbiBHYXR0YSA8aGVnYXR0YUBsaW51eC5taWNyb3NvZnQuY29tPgo+
IFNpZ25lZC1vZmYtYnk6IEdhcnkgTGluIDxnbGluQHN1c2UuY29tPgo+IFJldmlld2VkLWJ5OiBT
dGVmYW4gQmVyZ2VyIDxzdGVmYW5iQGxpbnV4LmlibS5jb20+Cj4gLS0tCj4gIGdydWItY29yZS90
cG0yL2J1ZmZlci5jICAgICAgICAgICAgICAgIHwgIDE0NSArKysKPiAgZ3J1Yi1jb3JlL3RwbTIv
bXUuYyAgICAgICAgICAgICAgICAgICAgfCAxMTY4ICsrKysrKysrKysrKysrKysrKysrKysrKwo+
ICBncnViLWNvcmUvdHBtMi90Y2cyLmMgICAgICAgICAgICAgICAgICB8ICAxNDMgKysrCj4gIGdy
dWItY29yZS90cG0yL3RwbTIuYyAgICAgICAgICAgICAgICAgIHwgMTA0OCArKysrKysrKysrKysr
KysrKysrKysKPiAgaW5jbHVkZS9ncnViL3RwbTIvYnVmZmVyLmggICAgICAgICAgICAgfCAgIDY1
ICsrCj4gIGluY2x1ZGUvZ3J1Yi90cG0yL2ludGVybmFsL2Z1bmN0aW9ucy5oIHwgIDE1NiArKysr
Cj4gIGluY2x1ZGUvZ3J1Yi90cG0yL2ludGVybmFsL3N0cnVjdHMuaCAgIHwgIDc2OCArKysrKysr
KysrKysrKysrCj4gIGluY2x1ZGUvZ3J1Yi90cG0yL2ludGVybmFsL3R5cGVzLmggICAgIHwgIDQw
MyArKysrKysrKwo+ICBpbmNsdWRlL2dydWIvdHBtMi9tdS5oICAgICAgICAgICAgICAgICB8ICAz
OTYgKysrKysrKysKPiAgaW5jbHVkZS9ncnViL3RwbTIvdGNnMi5oICAgICAgICAgICAgICAgfCAg
IDM0ICsKPiAgaW5jbHVkZS9ncnViL3RwbTIvdHBtMi5oICAgICAgICAgICAgICAgfCAgIDM0ICsK
PiAgMTEgZmlsZXMgY2hhbmdlZCwgNDM2MCBpbnNlcnRpb25zKCspCj4gIGNyZWF0ZSBtb2RlIDEw
MDY0NCBncnViLWNvcmUvdHBtMi9idWZmZXIuYwo+ICBjcmVhdGUgbW9kZSAxMDA2NDQgZ3J1Yi1j
b3JlL3RwbTIvbXUuYwo+ICBjcmVhdGUgbW9kZSAxMDA2NDQgZ3J1Yi1jb3JlL3RwbTIvdGNnMi5j
Cj4gIGNyZWF0ZSBtb2RlIDEwMDY0NCBncnViLWNvcmUvdHBtMi90cG0yLmMKPiAgY3JlYXRlIG1v
ZGUgMTAwNjQ0IGluY2x1ZGUvZ3J1Yi90cG0yL2J1ZmZlci5oCj4gIGNyZWF0ZSBtb2RlIDEwMDY0
NCBpbmNsdWRlL2dydWIvdHBtMi9pbnRlcm5hbC9mdW5jdGlvbnMuaAo+ICBjcmVhdGUgbW9kZSAx
MDA2NDQgaW5jbHVkZS9ncnViL3RwbTIvaW50ZXJuYWwvc3RydWN0cy5oCj4gIGNyZWF0ZSBtb2Rl
IDEwMDY0NCBpbmNsdWRlL2dydWIvdHBtMi9pbnRlcm5hbC90eXBlcy5oCj4gIGNyZWF0ZSBtb2Rl
IDEwMDY0NCBpbmNsdWRlL2dydWIvdHBtMi9tdS5oCj4gIGNyZWF0ZSBtb2RlIDEwMDY0NCBpbmNs
dWRlL2dydWIvdHBtMi90Y2cyLmgKPiAgY3JlYXRlIG1vZGUgMTAwNjQ0IGluY2x1ZGUvZ3J1Yi90
cG0yL3RwbTIuaAoKQW5kIEkgdGhpbmsgdGhpcyBwYXRjaCBjYW4gYmUgYnJva2VuIHVwIHRvIHNt
YWxsZXIgcGFydHMuLi4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3Jn
Cmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
