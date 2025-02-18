Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 75E82C021AA
	for <grub-devel@archiver.kernel.org>; Tue, 18 Feb 2025 18:02:05 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tkRuf-0007Xq-7c; Tue, 18 Feb 2025 13:01:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRue-0007Ug-BN
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:01:40 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRuc-0004r1-4V
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:01:40 -0500
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51IGMZCY031372
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:01:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=MLBKxBfLyvlMSDeEbH
 fh+DQ02AbAIw3pFrvZ2LNWuPI=; b=Fjq7gsPaL/Is590x+qCSSzopnKAzyfj3mG
 kb97agn99wcAitm2QG1+b2BQR7/ZoUUu1d8xlgs6QgKbms0pFWfYlN7FFMm+5IWv
 cftuzwg2R75D2yES9rJsmjSMgGOVDUlQ2c93Nk2JEaHCwqeNDqVuKPuZYmAdl2kY
 fRORr3xhNQp41ngblHkGieGH2Uzp71Eda2+e7yEBlIBfLhp81yot8iXAgSl01t0f
 TbzdKz3hK+aZDetqyJRg0lwLfxgPqp7wUn4s8tJnrZBnY2gp54O29yEl5CY2G2k/
 Pyvrh5adjvZoeFz/8oOO8PCpYjKdMs1N7dGNCHvv8Yh3IPyT9dkg==
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 44tqxh6uhh-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:01:36 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 51IHAaDo028476
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:01:25 GMT
Received: from nam10-bn7-obe.outbound.protection.outlook.com
 (mail-bn7nam10lp2044.outbound.protection.outlook.com [104.47.70.44])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 44thc95tvq-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:01:25 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HIFM7Rk1WdjJ/7D4REJgmZAGT1dxgs8SYgv+WYKPNM+CQi1CDLUZxJzkTLF053qibPzfWuWPRbFFem7q2SDsuTQd/i/vyVtfxql3yELbJBHdGdFtchVVk06YPzSX42BU1BN8Q0N0mtJeXnljWIHHlh1oC2EQhrMSvribEsB2e+2oLmeBdOmZ+HM78CVrMzdijtgYw1nuCVzaQQE+Bm7RF8vHVa8MuGLUVt2TsMbo0iV3COmo4GW1X9WsJ/vX5wUCO27vp6TXPxJA9OvOq5Fxhe5YaSLkh/sXxFJS0oJD8/w6vHYiqPyZar6wlwG1kwQZflSOcT43bJ7kQluf13D+Vw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MLBKxBfLyvlMSDeEbHfh+DQ02AbAIw3pFrvZ2LNWuPI=;
 b=cjir9WlNN7FVcCLgNCjsfjYa3tptQr9XUg1Qfo89nAptkVtdvYsFhaEf2J5b0xfgO+zsATjgI3DGMeof4UK1QiPTIy7HRB2khyLHj4og3KB40eaHn8WWStwFYe+4FBoGSeJ6GiWworevn5juvw55NXlAJ7ij1/OhHCqjKGVdEqjUNsWKZcbMvYEzU2srCBD55R4w0Zf6eqkyR/r5ZpmE8FVWTkbY41LtrfX2V1cNIzkghO5liZvWLgQBaEkplcOQyLgxalqD/KLNQ6D+95F7+Udkk8C1wGf10PT0lChP/BBObS0f6rojzxwvo06rLNsvsvxJqviYZznqKwfxvQv2Wg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MLBKxBfLyvlMSDeEbHfh+DQ02AbAIw3pFrvZ2LNWuPI=;
 b=lA5Co+fUlMa6fBJvpr5NaEKtqDJ/xp6dkwztoqQPwf870PayemNfa4bBfW1qJjYMaoN1gQHroXl4UxKkVf7H+2RbOxs3LOakSq9ii/FowDGc9i3tJzUqgYSkV6Xw+QLt1REBRJ8iZ/by6Cz+32JTUwBxUu7V3o8kTYV0dYKo2Nk=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by IA1PR10MB6097.namprd10.prod.outlook.com (2603:10b6:208:3ae::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8445.20; Tue, 18 Feb
 2025 18:01:23 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8445.019; Tue, 18 Feb 2025
 18:01:23 +0000
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 01/73] misc: Implement grub_strlcpy()
Date: Tue, 18 Feb 2025 19:00:07 +0100
Message-Id: <20250218180119.16617-1-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
X-ClientProxiedBy: WA0P291CA0016.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1::28) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|IA1PR10MB6097:EE_
X-MS-Office365-Filtering-Correlation-Id: 6df241c5-3070-40fd-d45b-08dd50464155
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|366016|1800799024;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?thKJSf2ySd7eNXFZD8vxIhb+fT09Q5x3S0F72gmSwF4AJ/QfGfLlTnzybSyB?=
 =?us-ascii?Q?HDS4ELquhasa9ygsOsv2Xoz3Z1DbaPqlCqT6PZeiOn6x9sFlocLb+A3TWuef?=
 =?us-ascii?Q?EmY/ia3WQG0upcKcHhYXeWgLhRZcO/Hj6gcFYtpFsfT6OOZae+VojcGl8GNs?=
 =?us-ascii?Q?ObPV5yO0DIuqCNtW5p9D/Z+ccJj3OGbMZ13c+QyQZdUoRWed2b/h7dxIiUcr?=
 =?us-ascii?Q?UK/tA5KzhEb3MIacm+zCV2Jxe0bK+4xw5b1Cz1BzDCouitBGknpYsNwPTFQe?=
 =?us-ascii?Q?vgOkk6bidg1XFsZIkSbQXM2wxPSMeaE46Pyr/YetG25ABeClfTDc0hzIgOtb?=
 =?us-ascii?Q?k6zBS4qzZisjpnI3jG5ldXAoSi2NoY8mJpYG3UJi4BETwcqyUs/ufhu8Q2i/?=
 =?us-ascii?Q?CVvrLiEX6g7u3b3U5Wvq1y5kIsEIymq/oKzTOTlmt+KTG8PkmW+xIIIOIlxA?=
 =?us-ascii?Q?j7gacwFfgMIPqD7j0RMM0NrASMwcnPLVAl90IrUqmfRU1uO6tcc1jFwxwg4n?=
 =?us-ascii?Q?ZRqmvh439/8MUuFeoLoQs/0UzSpKV/H32DKSaG40Bis1K0x4qqGXTZv2e9AD?=
 =?us-ascii?Q?QZHwpl54iXpOttdMjvhUGWlMTb3Mp2jAqYVmMPEPZikXAzSIUXPWgHuXei1w?=
 =?us-ascii?Q?VihCHtvg2J+oPzt4c4JpjNuOWudI9in3qdePWdQR2HNGrv4d2S87PUAimgEC?=
 =?us-ascii?Q?4omZU3IMyyd8vd/iovuhYN3qky2pCmH1pDtFdm1I9Z7pmT7dCUB9a4POVCUY?=
 =?us-ascii?Q?t8esOtNHWECTLpudU2FXWtrnfWe6/DKsN9AmufrinLuroJdXXkl9A06LVw7P?=
 =?us-ascii?Q?Mw7qLqcbwwpsKobEAw42wc5DDqkSkZS8SHrBJq+c3g9bR0nlFO9QewWvFQrT?=
 =?us-ascii?Q?KWssXlayJTBB87+dAhEwjjqKaBGnvW5H1ILVf5LpFZ9q62cFXvOU+TuNohJV?=
 =?us-ascii?Q?E3eyPhiqlFMyYdX4xumGbuPsCrxiFu0CcdUSx9i1ZpuPSkl63EN+MW8rHcCS?=
 =?us-ascii?Q?UZZC4VpPh+AXVc8p8Me+aviTG2CNAjR6VlnKHXxnZg/o0JQISaWuMlSix5k+?=
 =?us-ascii?Q?oWSUC4UPSmQGrNQqYt3GmWmPzakLYrdATrDbk7A4L3XuZKSBnX6lV+a44Aq6?=
 =?us-ascii?Q?RwNazvrFvquPAp+kx62rcVFVfl/wuTkN2V2odCvukauqG9E/J86eh+XMTS6f?=
 =?us-ascii?Q?MqdMrEqE48V5uSkrZK5iR1sFCv8HxmUX7L6GdDsO8+cpj9clKFblz6F2e1cb?=
 =?us-ascii?Q?nNKkPjHyfdLER0jB6rBXdCXGtopSLM7aw0nEp+1qwq0Xjxy+mOCeRrgx6C92?=
 =?us-ascii?Q?qxtItaC/kwG3Hz2WOQfbEnKYya7axA+rTalKSctNvzC+KAc9Croc/XzMUG4x?=
 =?us-ascii?Q?gM8l5RmNZbC6jULFZ0vTOf+o9C2V?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(1800799024); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?idDKixq3I/XK0/H5prIz7l+NX4p2rWa2ZdMZURnN7hkds77PJb2ZdKX75wtX?=
 =?us-ascii?Q?5t95lCKxlM5Z4W88FUWN32l74/ZFlDia7ygrRpEPRLiErwwtpJx1QCJyukl2?=
 =?us-ascii?Q?GdFxE0lE/e5S1PWGnjVVjYP0sWP8C4h0tyMhCgWzyFuLt4LnNXmdnjmQm0KF?=
 =?us-ascii?Q?iFnLsmcsexaDKrBmjCOkpDs/kvcTdLmukkjtBsklNil61DKZ/Buh07JUdQVk?=
 =?us-ascii?Q?Nsm229CKOx0vt/P0yQdL7ZNoaFa0gHC+fYGKQUDWfDurP7tm2jOgTs58FAOC?=
 =?us-ascii?Q?eU0EHiSnbO5nnoZzLo37/2k8JkqVZzqZaWDHfFDJPfdGKOmXZV5W8/X4WdRp?=
 =?us-ascii?Q?3biPkLekdKNamfTFdvjhPq/PnIRSgHeYY27oscRhUyKfaRiazAP2U14XLTGm?=
 =?us-ascii?Q?pot0aVt1Hj+9Wg5AYw8/HYsAUV2thSTTUX3QVPvBRa0m7SuRD6DxUw2il/ER?=
 =?us-ascii?Q?PY+xNp97HT48LGUzGR3255wYal9wdbZ+YEdRqH9nzBvavF9dHgbz1oVWnrzG?=
 =?us-ascii?Q?M4jDxXJ0D/SfvPEYxSaDH/9e/Av/eqYtpt7G1Wg83F3GBEwq3adQ9jQrsuwW?=
 =?us-ascii?Q?i3Ie5SKjEz8knZiHDZHwQPd7oYxDDy6tn4DqFTg2XoT9u1E8meD9I+WKVpl5?=
 =?us-ascii?Q?S/1weTlV/2YW01L3llnq9NsAjshQWS1k7Um2fIdoXqTuIAQjqAbG8Ti1Vn6r?=
 =?us-ascii?Q?wLmNRPhYbEbZjGcel99n9u4NA3rJ2CeAvbFC5Wh/QkI/TJx4t89W7zOeNd40?=
 =?us-ascii?Q?td0cWVIU2mEu+FIEzcGnd0QWvtrkdQXbuBGSDBcaZeMQ6AOEt+shKDrEk7Xx?=
 =?us-ascii?Q?gtteFtOHKUc0ydwZxsbBtH5RvntAbXQgpvzcktVwJCib3sB6lpOgZZBLvQ8l?=
 =?us-ascii?Q?nQ/xUO3e9+/6E0KfvV1nOv/NkqDLC+CNZwwzmUig0AMfZ44a/iJvpsSqu7to?=
 =?us-ascii?Q?CkIsFv/LfYNXS97Mti8znCeeaFLJFDO2AhbUxCXaXvjRoIrGrOVC6upU5mFl?=
 =?us-ascii?Q?V61S2x3ivifz+NANJxUedIUhp1I/n+pIrESsTSpnLN/GeWGbOalO2U0y1PbX?=
 =?us-ascii?Q?T32Yx1fbImunQTi0k/NLYamrP2UpYiWDlCzgCZsPcMTH2y5iJ0QRSCkHH3MJ?=
 =?us-ascii?Q?7QW6s5pHcAg+cRnfjHSpzPBgYgsRvmfx5K+K/wQiKmF8FAcv2BDSu8TaaA6I?=
 =?us-ascii?Q?vor8MCsPyaYI0ugEp+S83nZuqxzKg9wM6cdytfvN9bid1fYsZp3OxzwaF1Z1?=
 =?us-ascii?Q?he5+YCI824t/Ill//0CAZ34JhsrcgGw9AyXAF9g/thpEJ5Hx3mlqhti1cGS2?=
 =?us-ascii?Q?f0OQPtdApxKUCZQ8awHsI70PlVgiQZCXO+5N0V+x6w4kvCN3iJmUvatBEzEY?=
 =?us-ascii?Q?qxhBiWskh0F1FGlQklKAEneAGwLESQsHuk0YZhGvCmVkxW0uJwyKVjVV+wG3?=
 =?us-ascii?Q?NuRIQ9O5cjklqPrQt7uIc0289gRyqrYDkl/NLgBzEYSHAhSCnIgg9MEFhURa?=
 =?us-ascii?Q?mHafx4cgftGoKlDbpC2hN2VJSAzBKaYI1prlP1eSfaTjI7nYKk59zPxzM6wD?=
 =?us-ascii?Q?FDwFhqgYOtQx1yhXEPxBNMV91c0qZHNulDdcy8JA?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: XwgpBfAvznj/o6Il6rmfQSqYRfb9kq01yxaNmUOoQ6JDvsYtPnzfDEdtJDRAANbMjYV3emOfagJozfdXtTr8JiL1w8QOvZA0bULKwQDBmdq09Yogulj7kt+Og/NGQdDTk9qq4KlDcQB7jxlnIzx6iI5JEVid1jeyoCOfZfxofWJcRZLSXgFRxORFYQ8v/JcA1dDWO8ezmtZTPbN+MpDEIDKfD7M027jjTnrRokAp2HSlSUjrjb8+qG7ysbHwTAY7qnzSN1DcchSlJgE+d06nD/8z58TccuBq/o7YhCec4/yWOMcBvBBDZaEkVDq5ydDuG4w6/qfxtQLhKV254li0K9EOglqgIIJz+ryXHlT2NoDZaQmNMm2VyFgw1vannFp+SdeEfJOCNm2fLUpeUMcp7+Lf3kD5BKgchB7cmTcZyTTdcVQjb1kkse4syn6+WKtJ8I8AMYb/amBCVi90B+bzQ15hOjc/jF1UeLjpQP6AgG9Bkl/+3OvqaYS9pGxqf++A9w8w0sEZPkXEHDZ7c85Ll+3fuJKQ6wx2NAz2EzI65+St5/233WPSca377UXhxxmava/1EDnO5XgmXC/JpXCudiBxyI87/2QSs1qeGihTtQI=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6df241c5-3070-40fd-d45b-08dd50464155
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Feb 2025 18:01:23.1605 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +zgZFTUJlF39BO4NqALPHGsV1zLyTwfj+OEbjEuQW2UYWWxtYhKZRMc5XvBBCQRst7ENtUtTUjq/tB31gXv/eA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR10MB6097
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-18_08,2025-02-18_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 mlxlogscore=999
 suspectscore=0 phishscore=0 mlxscore=0 bulkscore=0 malwarescore=0
 adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2501170000 definitions=main-2502180127
X-Proofpoint-ORIG-GUID: jBcVVlF4eDuyflqDJcAv8tLyvz96iuKb
X-Proofpoint-GUID: jBcVVlF4eDuyflqDJcAv8tLyvz96iuKb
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

RnJvbTogQiBIb3JuIDxiQGhvcm4udWs+CgpncnViX3N0cmxjcHkoKSBhY3RzIHRoZSBzYW1lIHdh
eSBhcyBzdHJsY3B5KCkgZG9lcyBvbiBtb3N0ICpOSVgsCnJldHVybmluZyB0aGUgbGVuZ3RoIG9m
IHNyYyBhbmQgZW5zdXJpbmcgZGVzdCBpcyBhbHdheXMgTlVMCnRlcm1pbmF0ZWQgZXhjZXB0IHdo
ZW4gc2l6ZSBpcyAwLgoKU2lnbmVkLW9mZi1ieTogQiBIb3JuIDxiQGhvcm4udWs+ClJldmlld2Vk
LWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgotLS0KIGluY2x1ZGUv
Z3J1Yi9taXNjLmggfCAzOSArKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysK
IDEgZmlsZSBjaGFuZ2VkLCAzOSBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0IGEvaW5jbHVkZS9n
cnViL21pc2MuaCBiL2luY2x1ZGUvZ3J1Yi9taXNjLmgKaW5kZXggMTU3OGYzNmMzLi4xNGQ4ZjM3
YWMgMTAwNjQ0Ci0tLSBhL2luY2x1ZGUvZ3J1Yi9taXNjLmgKKysrIGIvaW5jbHVkZS9ncnViL21p
c2MuaApAQCAtNjQsNiArNjQsNDUgQEAgZ3J1Yl9zdHBjcHkgKGNoYXIgKmRlc3QsIGNvbnN0IGNo
YXIgKnNyYykKICAgcmV0dXJuIGQgLSAxOwogfQogCitzdGF0aWMgaW5saW5lIGdydWJfc2l6ZV90
CitncnViX3N0cmxjcHkgKGNoYXIgKmRlc3QsIGNvbnN0IGNoYXIgKnNyYywgZ3J1Yl9zaXplX3Qg
c2l6ZSkKK3sKKyAgY2hhciAqZCA9IGRlc3Q7CisgIGdydWJfc2l6ZV90IHJlcyA9IDA7CisgIC8q
CisgICAqIFdlIGRvIG5vdCBzdWJ0cmFjdCBvbmUgZnJvbSBzaXplIGhlcmUgdG8gYXZvaWQgZGVh
bGluZyB3aXRoIHVuZGVyZmxvd2luZworICAgKiB0aGUgdmFsdWUsIHdoaWNoIGlzIHdoeSB0b19j
b3B5IGlzIGFsd2F5cyBjaGVja2VkIHRvIGJlIGdyZWF0ZXIgdGhhbiBvbmUKKyAgICogdGhyb3Vn
aG91dCB0aGlzIGZ1bmN0aW9uLgorICAgKi8KKyAgZ3J1Yl9zaXplX3QgdG9fY29weSA9IHNpemU7
CisKKyAgLyogQ29weSBzaXplIC0gMSBieXRlcyB0byBkZXN0LiAqLworICBpZiAodG9fY29weSA+
IDEpCisgICAgd2hpbGUgKCgqZCsrID0gKnNyYysrKSAhPSAnXDAnICYmICsrcmVzICYmIC0tdG9f
Y29weSA+IDEpCisgICAgICA7CisKKyAgLyoKKyAgICogTlVMIHRlcm1pbmF0ZSBpZiBzaXplICE9
IDAuIFRoZSBwcmV2aW91cyBzdGVwIG1heSBoYXZlIGNvcGllZCBhIE5VTCBieXRlCisgICAqIGlm
IGl0IHJlYWNoZWQgdGhlIGVuZCBvZiB0aGUgc3RyaW5nLCBidXQgd2Uga25vdyBkZXN0W3NpemUg
LSAxXSBtdXN0IGFsd2F5cworICAgKiBiZSBhIE5VTCBieXRlLgorICAgKi8KKyAgaWYgKHNpemUg
IT0gMCkKKyAgICBkZXN0W3NpemUgLSAxXSA9ICdcMCc7CisKKyAgLyogSWYgdGhlcmUgaXMgc3Rp
bGwgc3BhY2UgaW4gZGVzdCwgYnV0IGFyZSBoZXJlLCB3ZSByZWFjaGVkIHRoZSBlbmQgb2Ygc3Jj
LiAqLworICBpZiAodG9fY29weSA+IDEpCisgICAgcmV0dXJuIHJlczsKKworICAvKgorICAgKiBJ
ZiB3ZSBoYXZlbid0IHJlYWNoZWQgdGhlIGVuZCBvZiB0aGUgc3RyaW5nLCBpdGVyYXRlIHRocm91
Z2ggdG8gZGV0ZXJtaW5lCisgICAqIHRoZSBzdHJpbmdzIHRvdGFsIGxlbmd0aC4KKyAgICovCisg
IHdoaWxlICgqc3JjKysgIT0gJ1wwJyAmJiArK3JlcykKKyAgIDsKKworICByZXR1cm4gcmVzOwor
fQorCiAvKiBYWFg6IElmIGdydWJfbWVtbW92ZSBpcyB0b28gc2xvdywgd2UgbXVzdCBpbXBsZW1l
bnQgZ3J1Yl9tZW1jcHkuICAqLwogc3RhdGljIGlubGluZSB2b2lkICoKIGdydWJfbWVtY3B5ICh2
b2lkICpkZXN0LCBjb25zdCB2b2lkICpzcmMsIGdydWJfc2l6ZV90IG4pCi0tIAoyLjExLjAKCgpf
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVs
IG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21h
aWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
