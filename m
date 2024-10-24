Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id AC661CE8E74
	for <grub-devel@archiver.kernel.org>; Thu, 24 Oct 2024 13:27:37 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t3xrt-0001IH-C5; Thu, 24 Oct 2024 09:27:13 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1t3xrn-0001Hx-Ph
 for grub-devel@gnu.org; Thu, 24 Oct 2024 09:27:11 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1t3xrl-0007Gx-By
 for grub-devel@gnu.org; Thu, 24 Oct 2024 09:27:07 -0400
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 49OC1YAo007206;
 Thu, 24 Oct 2024 13:27:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=Kka188+vfZ1VEqga0g
 2ZOvxQ7S/B1VAB9grZAWm058w=; b=fp30iaxqI4+Oq+PHaNQNYGwfvN945KFF8h
 lXlR8vK7PEL1fQQ/6OVUYd8/FvmBVrmbfMFyk1cqeVUVMKnmmLcKIRtAWpZnxpru
 dJkILa/MRHnp8nXrHsoAeW9704FlHsiiMkpPP6wOxuZvGcBNDm6+NTPPPrhbaz3H
 w4+vRw3jWotTjKe6zUOV4r2q48gWcs/uHEUD0JZxSKVJWQIgAWBgTjeSj1GTti5a
 lm8P0dMpkDPSmExbd2QF1SVWS1mCf5NnZo+JZlmTMg0TXlObz0v7iFs7HwvjOUwL
 wrb2A9oQkAn6iTfMBVEaMP6x2luJnuoSn8dSfHgd5cyPKuknCBIg==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 42cqv3hqmb-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 24 Oct 2024 13:27:02 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 49OC4I9C018370; Thu, 24 Oct 2024 13:27:02 GMT
Received: from nam12-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam12lp2045.outbound.protection.outlook.com [104.47.66.45])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 42emhm0dtx-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 24 Oct 2024 13:27:02 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=H5VZP9IIUdSEXCxYBFRyEekafr91HVwFFtJU0F5imyqg5nL+fuj+tMjeQPpk0jaLvUjdMt6gxfy/GPG4n5l9wZMvFZFloe6jUCo0oLJ4NKwxrddZiMXFDghoxE+UPXV2PaL5lu/30eu3vFkTx3mUX/HO/uFz+TQmnlVrDwPLVgwZRooJi1O99KsNrh1WROYvTFWPL4Zqn5s0vmzqBYqDQoejvBHQoARE4sVEIJUk5NaqOJFGvht2M5I9Nfbup4Q/JlIa7//UETUsliaulxGKBrg1Ag2SHBXdPIkmlgTwn5IYTYIIcT/qksDVfom5LzlcIWqomNZ+hXPs4lRFfPuyXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Kka188+vfZ1VEqga0g2ZOvxQ7S/B1VAB9grZAWm058w=;
 b=CBm8H6m+23ssngidWA9nLluYPfDPeNKKK+GnyJgV+NVT7huys8bBVIiUqjZ4LnV/2wyPLR3PCKSAH9FWgNxGwOkvsEGpsBz19Dw8N2ReL2ocwpFW4EoL+ZvYgaOEy54/OcJGHO9zB9pe2x7e9/6gKA21zALZdIBhoG0YeJxNav1jp8u0wsPPr6C3JUXUiWHzg1Rzf28ZDqV9GRVB8wyX8eenMyhBXqrn/6lSxX1x6vqHVtf7bOO6jI0L8fJEVIbF0IJiKpTBWDTu+/kl1GkFUMeWnHK66C/LXDvQC6phA/cWjXRCE1g0Tm7tyEt7ihLNgHijmtFHbBdtUNZ36pq2bQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Kka188+vfZ1VEqga0g2ZOvxQ7S/B1VAB9grZAWm058w=;
 b=TxQsZFGuftTQnrZZUWbXOBaeU6Yh9bhSIqQ0LuA4iZXYf2reW+ycz5H6FtezZIUJa6xGepyqUrPTB8O9c0cjnLQEnk4lsl5vDvqGnzbWC4p8TFfVN0CqAkYoiehDZZFRJ7De9RgTpWnuH9+Jx6yTzAd3RmTMPXIklK1TY/Wdi7Q=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by SJ0PR10MB5599.namprd10.prod.outlook.com (2603:10b6:a03:3dd::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8069.21; Thu, 24 Oct
 2024 13:26:59 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%7]) with mapi id 15.20.8093.018; Thu, 24 Oct 2024
 13:26:59 +0000
Date: Thu, 24 Oct 2024 15:26:53 +0200
To: Qiumiao Zhang <zhangqiumiao1@huawei.com>
Subject: Re: [PATCH] efinet: Skip virtual VLAN devices during card enumeration
Message-ID: <ZxpLHf3J7uOskebA@tomti.i.net-space.pl>
References: <ZxewvKbn9uwLV/xG@tomti.i.net-space.pl>
 <20241024021810.2024-1-zhangqiumiao1@huawei.com>
Content-Disposition: inline
In-Reply-To: <20241024021810.2024-1-zhangqiumiao1@huawei.com>
X-ClientProxiedBy: WA1P291CA0004.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:19::15) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|SJ0PR10MB5599:EE_
X-MS-Office365-Filtering-Correlation-Id: c35377d8-230c-45cc-36cf-08dcf42f898c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|376014;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?KCc218EyrWjJD3sZ/VEbvWZc+j3VzMvzDBpAwGyXlCuFSQg7YBlsQvIKPGeL?=
 =?us-ascii?Q?XqnevumuL1Qs7tzjzmXA0W8KUSsl6OrDGGlvZUcOML5vobidOwysL5Njb9eb?=
 =?us-ascii?Q?9DbJEkNL6NjPZUKbNs1elNTUWbP+kW1KRDvNtbSkdQLtFDzhOwta0G1DiVGC?=
 =?us-ascii?Q?lgXFCGRiqiFaTf96CExceBZb37HtgOmN7dmvFz7RIJRaaLteaiOmpKLUkRxg?=
 =?us-ascii?Q?iM67H2KLDodGiHIVb3DCgJbnMKbpiskvmoozTSTeGdbyUSYItDzTy6Il/uyz?=
 =?us-ascii?Q?Xr8nWeWvlSAxkn9Wn/b86nhSoLRunxv+6h+duIMaSsdnRO2pGq54KCrzdavX?=
 =?us-ascii?Q?QYf15eWNN2+Akq7+4saGxPgKe59cficHbi7AlgG7tticlDmFk2DUa/6SstXI?=
 =?us-ascii?Q?PXGCw9xEUZfWEFqhK6igFJZHdaca2HYAjO/XaH4KlpVKizcZBxNPMTLGjNyO?=
 =?us-ascii?Q?4DU8/wpmLuH+hUXRfIhYHDzFz97+mx9HglEg8KL53Dher+/+tvwsPUuVUjnz?=
 =?us-ascii?Q?qxTDo/Bjz6FksbDgnvJUPUJXAfQGf4s4xQmyxlzPNCdFQeToftrKHwkGirQK?=
 =?us-ascii?Q?yeSAdLeU39BODur2slallE6FiPHYlyGmE5lGIJuhDUSx0a3XY/JjywYe9mEe?=
 =?us-ascii?Q?nRUqJ5ju9raBjtRjV54aThDiKH1UBL0AeFSAEJY6RgNViQb0No+YTNutxxm4?=
 =?us-ascii?Q?MWMX2c766NjvFrfpguODHdiBTkDaRxMo+iN+zmnaQ/MsS9P53145bHNLXTIc?=
 =?us-ascii?Q?HhsE2bqkmIaPohHw5L37JBjLyKha74FKr5N9+q3WYna4oQdIz3f2DzvkyvHO?=
 =?us-ascii?Q?1P556cnn5efDdvH8CHDNaks941XLk3HMOdSBTPN8sJU7/gQthQizrXeGLs/S?=
 =?us-ascii?Q?wh/M6f03LUh2PiwFCruQitEjQ2Eux2AWd+VJ480TaviHZ9CQZYmTpI7Z6Awu?=
 =?us-ascii?Q?gBtru/cWkMqgfZ/+t2lBo2OrTcg4rfs1d/P/F9YLyAIbmqUEn7aMmGINCvwF?=
 =?us-ascii?Q?fGagwWXtsl554BMg6mWOlZKs/+hTmeSYj/+43Sa4QsKCXeynHOphoOkLoNZ8?=
 =?us-ascii?Q?LQkppZP4W0XgKzwgn/CP6lf265lae+msK0rzoNb0Z+EmcFbIfqhC39N+ISzX?=
 =?us-ascii?Q?n2slBtjOoVgcEX4vbAisxmx5rYRkCpJPgWNUYgxFs3vh7vM4dbqSo2vSz+Nt?=
 =?us-ascii?Q?8afhqQySLufUpWPCjzLTqC0pXnT1sgxz8eCuMw39kaMp3ETnvX3r0kNBL2G8?=
 =?us-ascii?Q?B8EMfxj23lFiTAO/yXG4yeiEOap56QDmIHVtMVQcvf6VGowf2rhWiPEot8uW?=
 =?us-ascii?Q?VIRr85xlnw2DnX6QpqWvkuDY?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?YapIRG6O7S1SgQk7OC9aZw8HqRRqj/FobhuMGRDZKnvA/wt/9yfbyKjTKvdx?=
 =?us-ascii?Q?BEX6aQUBf79hmjf8Li9mQIKhgs5Kq75pxI90OT62Q5TT344PKaBH6lZ0AmyW?=
 =?us-ascii?Q?tSThIPt3JMFEzJenhSJ+6kcKowrp/YWYkx3qC4/qvsClszTIyezp9yIG0xhh?=
 =?us-ascii?Q?w21fvpk2HyRIyEWvesHA1AA+6Rc88A01u9sec+L7oRlHoX8GDlgfGrQ7UYUe?=
 =?us-ascii?Q?vqB3oPEZnFa0jsn1gdDUcevsIBJN6aq8x3WAZ4lSwS0iJTOy8AB9dMsJXOK7?=
 =?us-ascii?Q?TbIQc2c1DTVB9j/kNkd52RGg24MCy1AqTS7hB6iiD/lWYuY8ND8VhtzjXKw6?=
 =?us-ascii?Q?lYC0787fRbOTS7O8EKio7FenVkoc+Pz0c6GBhnZE4aLcl0UGKB3hKzlX9kDJ?=
 =?us-ascii?Q?jbPJVTceOliDbM7ZoAynxocANQAMSIxRnffZZarA1H+clPbg5JKrbeWzCdek?=
 =?us-ascii?Q?HX2xPbwTgOzHsziUlTAM7WStYm937kvfVF418NbHY+DBfcgBsQ69POErrpIH?=
 =?us-ascii?Q?/X0KXMlajsZie+tGKWsAFeFgXmDL5wZndpGBW6CZSdYN6NLSiTM/DmR0216G?=
 =?us-ascii?Q?xOeIWELEN9oPlCCagLFkcq7nXmWIX3P0KOrjNDjH1+ChfyeGI39lPdQTq9OU?=
 =?us-ascii?Q?gKXmFgXXFlCQHgkzmU9uplra9btPq9A9TkI76+eje7qm2xaJaCoVOW8dROVv?=
 =?us-ascii?Q?NhIwQ3KgK+S/KQkdXR9cz5rTyLvmXfsLjWpeILFXQLqWYmxh6sNv9axez+Dh?=
 =?us-ascii?Q?bhmGi6kmiHCM2yccUheEEKLi8d4MLgC6vMnNd/4GZjlQUojizDOArwdLqQZ4?=
 =?us-ascii?Q?/A7sBlVMVrWDSojtHnWc4faRXyeY/ck9iCsY95q+uv4W5CMd+cRSHVulhLx4?=
 =?us-ascii?Q?pszqFw4OKrH2Zksm/SiEM9V1GwjPdqgqCWw/pSahfLifyAadJlpSllwdLSv6?=
 =?us-ascii?Q?bERxL4DqVdkjox1c7dnvrVPEUDyejO7WXCjHOn/aCjG9abDd9qD/BaIz52G7?=
 =?us-ascii?Q?QLfeeE1HzqkHSk9EXS1tvE+QM2n6XJO2fNmjTC5zt+sEXFhqtj0oXNmCqqr8?=
 =?us-ascii?Q?w0qKzB9KLbNujT6Dg7iUgIlJfqt1pV9s2Q6hNkqZhg4/3QZxJ8fFZZSxN8Af?=
 =?us-ascii?Q?xsCl20HIJnomFFEh/+XVmsRw7YOoox7jo4hbDMVPh2btP+kw45w6SjZwuo0b?=
 =?us-ascii?Q?RH7fZgdMwSbFnYOsg+n/rbYnmsQkNjX3B638LkavYIvCSZQEJvb0XAOsuIXo?=
 =?us-ascii?Q?H3QlzRNQiAmIEVpXa0LGd7NA5GaIHu7a01IDHzzAjTfe6VPNQS8VFW0FutDb?=
 =?us-ascii?Q?CwzDeJ6mrdA7UT73Ko6jhjsgAgZqR94c/iJY97ZxEf87cwlhuV8euWbF/Ybn?=
 =?us-ascii?Q?VZbHFLuUX21s8igPQL6F6D/Sh+Dpy9xkLk2shNGYqKHrS/Gs4raFG9iJvA83?=
 =?us-ascii?Q?nSP9A6bXKIrY+ND1YjxDUyVv7AOFRSCK/8zEVUoYpc9TPzpYcywcZohE6fvC?=
 =?us-ascii?Q?zSUh0/tzkGfN/e6kG0hkS/6uAcvjWKoPVOQSa4NFCdnpdl2GxJNJzOzHbat9?=
 =?us-ascii?Q?8MWSjBokDXRIM3D18BuraMgJvfzvCtS8AWeB0VpV?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: r5JZxCfePbQ+5+tHDRld7y/P9Fzs+ui1uA/WkTCaD0oxMLF9Ii9FS1atoq7V4ewTTIJnW7yBbwpofaILfkbR5zNjCTHMl41Z+AE+wv042mRrk44q/k8XOu5FYQiR+DJ4DlGI3pCwIrRVUQh8eWdPL+WQTP3cZO5HTuc6Hs6FoAeL0oTf4h8wgrBJZJMlLlvDc0S6CtT9q2QBPhrN6PB02NBY5vku5/oSgUOrz6QR+LT4rIRE0O4GB2Pp+r9CcUxzYtIGoqqN7u4Ej9d5q6lf1cG+B8Wi5vxKEYJyZ1hnfWKqAEDwB77f3zs/An+HTXd0v1WwnEaLq22V08dxA6sd1Xlu6nubpSYTPf5zi7/xLSaDlkBhXN9ayJPXQHYOaaZ0bBojA+qlrjfFw9HH7ABZKOC0ktOBUwjkwvud0Tg8Cx4TNfB/bTFmpU7LHktP2tksEgK7PDcze0UE4/x2AmcObHCj7LtickjkfKru5/C+1U3B0eSYbcvABrLW3vNJebIMUW1lE43c4+N86cknnKkSi95qFE/Si8W5jeMLAEVq1oHqcNVXvFROn1BxWKr4VWNCKH6zxbFv3StnMEVbw0MDophQjqOEagtOtRZk4hB1Ljg=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c35377d8-230c-45cc-36cf-08dcf42f898c
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Oct 2024 13:26:58.9673 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QIxdhS9Nq35mdG4R1vfz+S3FHmT1E/RpNOHSQO2nIfyzLTGUOFCjpVI5gSyVlqpR0y7O1v4lLHf+M3CY5hBHXA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR10MB5599
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.62.30
 definitions=2024-10-24_14,2024-10-24_02,2024-09-30_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 malwarescore=0 bulkscore=0
 adultscore=0 mlxlogscore=999 mlxscore=0 phishscore=0 suspectscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2409260000
 definitions=main-2410240110
X-Proofpoint-ORIG-GUID: --lE5Ra4H9XVjxqTCjCROauKq0KdY9OD
X-Proofpoint-GUID: --lE5Ra4H9XVjxqTCjCROauKq0KdY9OD
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org, mchang@suse.com,
 fengtao40@huawei.com, yanan@huawei.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVGh1LCBPY3QgMjQsIDIwMjQgYXQgMTA6MTg6MTBBTSArMDgwMCwgUWl1bWlhbyBaaGFuZyB3
cm90ZToKPiBPbiBUdWUsIE9jdCAyMiwgMjAyNCBhdCAxMDowNDoyNVBNICswODAwLCBEYW5pZWwg
S2lwZXIgd3JvdGU6Cj4gPiBPbiBGcmksIE9jdCAxOCwgMjAyNCBhdCAwNzo0ODoyNFBNICswODAw
LCBNaWNoYWVsIENoYW5nIHdyb3RlOgo+ID4gPiBPbiBGcmksIE9jdCAxOCwgMjAyNCBhdCAwODow
ODoyOEFNIEdNVCwgemhhbmdxaXVtaWFvIHdyb3RlOgo+ID4gPiA+ID4gT24gVGh1LCBPY3QgMDMs
IDIwMjQgYXQgMDM6MjM6MTVQTSArMDgwMCwgTWljaGFlbCBDaGFuZyB2aWEgR3J1Yi1kZXZlbCB3
cm90ZToKPiA+ID4gPiA+PiBTaW1pbGFyIHRvIHRoZSBmaXggaW4gY29tbWl0ICJjNTJhZTQwNTcg
ZWZpbmV0OiBza2lwIHZpcnR1YWwgSVB2NAo+ID4gPiA+ID4+IGFuZAo+ID4gPiA+ID4+IElQdjYg
ZGV2aWNlcyBkdXJpbmcgY2FyZCBlbnVtZXJhdGlvbiIsIHRoZSBVRUZJIFBYRSBkcml2ZXIKPiA+
ID4gPiA+PiBjcmVhdGVzIGFkZGl0aW9uYWwgVkxBTiBjaGlsZCBkZXZpY2VzIHdoZW4gYSBWTEFO
IElEIGlzCj4gPiA+ID4gPj4gY29uZmlndXJlZCBvbiBhIG5ldHdvcmsgaW50ZXJmYWNlIGFzc29j
aWF0ZWQgd2l0aCBhIHBoeXNpY2FsIE5JQy4KPiA+ID4gPiA+PiBUaGVzZSB2aXJ0dWFsIFZMQU4g
ZGV2aWNlcyBtdXN0IGJlIHNraXBwZWQgZHVyaW5nIGNhcmQKPiA+ID4gPiA+PiBlbnVtZXJhdGlv
biB0byBlbnN1cmUgdGhhdCB0aGUgc3Vic2VxdWVudCBTTlAgZXhjbHVzaXZlIG9wZW4KPiA+ID4g
PiA+PiBvcGVyYXRpb24gdGFyZ2V0cyB0aGUgY29ycmVjdCBwaHlzaWNhbCBjYXJkIGluc3RhbmNl
cywgb3RoZXJ3aXNlIHBhY2tldCB0cmFuc2ZlciB3b3VsZCBmYWlsLgo+ID4gPiA+ID4+Cj4gPiA+
ID4gPj4gRXhhbXBsZSBkZXZpY2UgcGF0aCB3aXRoIFZMQU4gbm9kZXM6Cj4gPiA+ID4gPj4KPiA+
ID4gPiA+PiAvTUFDKDEyMzQ1Njc4OUFCQywweDEpL1ZsYW4oMjApL0lQdjQoMC4wLjAuMCwweDAs
REhDUCwwLjAuMC4wLDAuMAo+ID4gPiA+ID4+IC4wLjAsMC4wLjAuMCkKPiA+ID4gPiA+Pgo+ID4g
PiA+ID4+IFNpZ25lZC1PZmYtYnk6IE1pY2hhZWwgQ2hhbmcgPG1jaC4uLkBzdXNlLmNvbT4KPiA+
ID4gPiA+Cj4gPiA+ID4gPiBSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2kuLi5A
b3JhY2xlLmNvbT4KPiA+ID4gPiA+Cj4gPiA+ID4gPiBEYW5pZWwKPiA+ID4gPgo+ID4gPiA+IEkg
c3VibWl0dGVkIGFsbW9zdCB0aGUgc2FtZSBwYXRjaCBpbiBBdWd1c3QgdGhpcyB5ZWFyLCBtb3Jl
IHRoYW4gYQo+ID4gPiA+IG1vbnRoIGVhcmxpZXIgdGhhbiBNaWNoYWVsIENoYW5nJ3MgcGF0Y2gu
IFdoeSBkaWQgdGhlIGNvbW11bml0eQo+ID4gPiA+IGlnbm9yZSBteSBwYXRjaCBhbmQgYWNjZXB0
IGhpcyBwYXRjaCBpbnN0ZWFkPwo+ID4gPgo+ID4gPiBIaSB6aGFuZ3FpdW1pYW8sCj4gPiA+Cj4g
PiA+IEkgZG9uJ3QgdGhpbmsgaXQgd2FzIGludGVudGlvbmFsLiBUaGVyZSB3ZXJlIHRpbWVzIG15
IHBhdGNoIHdhcwo+ID4gPiBvdmVybG9va2VkIGFzIHdlbGwuIFdpdGggdGhlIG1haWxpbmcgbGlz
dCBjb25zdGFudGx5IGZsb29kZWQgd2l0aCBuZXcKPiA+ID4gcGF0Y2hlcyBldmVyeSBkYXksIGl0
J3MgcG9zc2libGUgdGhhdCBpdCBzaW1wbHkgZ290IGJ1cmllZCBhbmQgd2VudAo+ID4gPiB1bm5v
dGljZWQuIEluIHN1Y2ggY2FzZXMsIHJlc2VuZGluZyB0aGUgcGF0Y2ggbWlnaHQgaGVscCByZW1p
bmQgdGhlCj4gPiA+IG1haW50YWluZXIuCj4gPiA+Cj4gPiA+ID4gVGhlIHBhdGNoIEkgc3VibWl0
dGVkIGluIEF1Z3VzdDoKPiA+ID4gPiBodHRwczovL3d3dy5tYWlsLWFyY2hpdmUuY29tL2dydWIt
ZGV2ZWxAZ251Lm9yZy9tc2czODg2MC5odG1sCj4gPiA+Cj4gPiA+IFVuZm9ydHVuYXRlbHkgSSBv
dmVybG9va2VkIHlvdXJzIGZpeCBpbiB0aGUgbWFpbGluZyBsaXN0IGFzIHdlbGwgd2hlbgo+ID4g
PiB0cnlpbmcgdG8gc29sdmVkIHRoZSByZXBvcnRlZCBpc3N1ZSAoYW5kIGNvaW5jaWRlbnRseSB0
aGF0IHdhcwo+ID4gPiByZXBvcnRlZCBvbiBhIGh1YXdlaSBzeXN0ZW0gdG9vKS4KPiA+ID4KPiA+
ID4gQW55d2F5LCBMZXQncyBwaW5nIERhbmllbCBpZiBoZSBjYW4gaGVscCB0byBkcm9wIG1pbmUg
YW5kIGNvbW1pdCB5b3Vycy4KPiA+ID4KPiA+ID4gSGkgRGFuaWVsLAo+ID4gPgo+ID4gPiBDb3Vs
ZCB5b3UgcGxlYXNlIGhlbHAgb24gdGhhdCA/Cj4gPgo+ID4gQXMgTWljaGFlbCBzYWlkLCBpdCB3
YXMgbm90IGludGVudGlvbmFsLiBTaW1wbHkgSSBtaXNzZWQgeW91ciBwYXRjaAo+ID4gaW4gYW4g
aW5mbHV4IG9mIG90aGVyIHBhdGNoZXMuIFNvcnJ5IGFib3V0IHRoYXQuIElmIHlvdSB0aGluayB5
b3VyCj4gPiBwYXRjaCBpcyBiZXR0ZXIgaW4gb25lIHdheSBvciBhbm90aGVyIGRyb3AgdXMgYSBs
aW5lLgo+ID4KPiA+IERhbmllbAo+Cj4gSGkgRGFuaWVsLAo+Cj4gQ291bGQgeW91IHBsZWFzZSBh
ZGQgJ0NvLWF1dGhvcmVkLWJ5OiB6aGFuZ3FpdW1pYW8xQGh1YXdlaS5jb20nIGluIHRoZSBjb21t
aXQgbWVzc2FnZT8KClNvcnJ5LCBJIGNhbm5vdCBkbyB0aGF0LiBTYWRseSB5b3UgYXJlIG5vdCBj
by1hdXRob3Igb2YgdGhpcyBwYXRjaC4gQm90aApwYXRjaGVzIHdlcmUgd3JpdHRlbiBpbmRlcGVu
ZGVudGx5LiBBZGRpdGlvbmFsbHksIEkgY2Fubm90IHVwZGF0ZSB0aGUgY29tbWl0Cm1lc3NhZ2Ug
d2hlbiBpdCBoYXMgYmVlbiBwdXNoZWQgdG8gdGhlIGdpdCByZXBvc2l0b3J5LgoKRGFuaWVsCgpf
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVs
IG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21h
aWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
