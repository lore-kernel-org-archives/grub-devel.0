Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 149FFCF34AD
	for <grub-devel@archiver.kernel.org>; Thu,  3 Oct 2024 13:58:57 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1swMLq-0003dB-N1; Thu, 03 Oct 2024 09:58:42 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1swMLp-0003c8-79
 for grub-devel@gnu.org; Thu, 03 Oct 2024 09:58:41 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1swMLn-0002Ys-G4
 for grub-devel@gnu.org; Thu, 03 Oct 2024 09:58:40 -0400
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 493DfbDE022497;
 Thu, 3 Oct 2024 13:58:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 date:from:to:cc:subject:message-id:references:content-type
 :in-reply-to:mime-version; s=corp-2023-11-20; bh=sG10tBS1dLUKmBC
 s71ob5qoJ9KA11Pr1HzoZuCHcb8M=; b=E78lVUidEdeYM/FyRlaHSJPGV6wifhQ
 I631RO/4yI89SlH2Ov01WD01fcRxZHyCD5JPaW2niwUFTwLD4XszdT0hZGR0EKV1
 dfKZylnVCg7XK3egcI5FGyCQ+0WhUxDhfgqiol4b433NO55ByX+u87wcugOqyrxP
 9IwNHH0N6ZC5CkK9cGxRTd4s09keQk/MVYaC2vKtFK/zYtdI+uHksQ2XCpr9ROFu
 ci4TeW4l5uM8Ad42x9JlSbQka+HFXFIQH2aAMPev9l/clDq5fO4qm8cyYUmmPu/q
 K6qj63mzOzrYBvWqx+VNC3Tc7SPMMLNNSWdAZTkQk87EyrHQNUt2vKw==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 41x9p9v1c4-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 03 Oct 2024 13:58:30 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 493DQImB040759; Thu, 3 Oct 2024 13:58:29 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2048.outbound.protection.outlook.com [104.47.55.48])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 41x88a7gnj-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 03 Oct 2024 13:58:29 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UD3exu8hfNl4sX9a/Ndoyc4XuLED2PFGen32WakVvU4zbJesvFcJJLQnUHMp9D+HHmmkgHS99d6Ld3DiDfhtA2SkLAaakS+159WSyBsmiIKk8XgiYNOgA3dhHy43NNRIgEnevLWKo+84c4F8dg2iGfEvzs/eKdLt61HwrU0MI9oEhMeMUVWK/rKPbvwsdTQ1pBHYPihkJAfGPBcwuH2w8TIuExMaDGE579RiFUN26jMDLk4bbbBG3CZ39FNmABs1rE3uQwrWN5+LYCr1R4Ua4NMb6ZxQZJDymKfI3vwVeTZ4VPiaajyzMwGMOAs6L/JD0QJ12uTzTAyHNxxfzY15dw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sG10tBS1dLUKmBCs71ob5qoJ9KA11Pr1HzoZuCHcb8M=;
 b=BiXX9TaSeXa4aJBN//loaQO+38GE3Ek4K6b7FVJljzuSSKiwcamIerg9TUUmHwHZhH/GuBFtbyhL3EDJLm9mUjFDNnYNP8LBKvnz1fbGm/EYDpPbUC0MzeJGv3kDQxncIo5/lTnpVW/k48XzcMrjBtcdoTU8U0Ymep36VNcfMx0+/96IObDBrZTc5LVr2yGJXwrHrJzaKttGuz0QAw9OQ9B1CFzQkU9L95bVdHDQofjPE6kMHCFSWItBr8qGs8/WK5M7cEXbuNqJm5Vy6xOTSj+aOBuNTP8zmlHBg3XkQME5nhDH+/homQ1Pfd2l7s48kIUK13ieXp4r6Ctpl7ubJQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sG10tBS1dLUKmBCs71ob5qoJ9KA11Pr1HzoZuCHcb8M=;
 b=cdXGX1nCJBfjIphuDPX5yiCtDpsX2RT7lH0hODObv6zVT5y6ULhBCzXK+krxzFIkoX+jB4dM82L4lYKLFw7GnJdpDCLarJ1a/5KauPl47Lx8voAJML/ZobtZ4GDGoOeC8Hc8WXJ0PUiAd+PHeULF7K5W91Aje7N2By/WIyuoNIs=
Received: from LV8PR10MB7920.namprd10.prod.outlook.com (2603:10b6:408:1fd::10)
 by DS0PR10MB7977.namprd10.prod.outlook.com (2603:10b6:8:1a8::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8026.18; Thu, 3 Oct
 2024 13:58:26 +0000
Received: from LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::c7d2:7ee3:c9c8:296e]) by LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::c7d2:7ee3:c9c8:296e%4]) with mapi id 15.20.8026.016; Thu, 3 Oct 2024
 13:58:26 +0000
Date: Thu, 3 Oct 2024 15:58:22 +0200
To: Sergii Dmytruk <sergii.dmytruk@3mdeb.com>
Subject: Re: [PATCH v3 2/8] i386/msr: Rename grub_msr_read() and
 grub_msr_write()
Message-ID: <Zv6i/iW3ro8SZJMU@tomti.i.net-space.pl>
References: <cover.1727025231.git.sergii.dmytruk@3mdeb.com>
 <6fea6d1858df60172ac8f14fe7a0423c4fc259fc.1727025231.git.sergii.dmytruk@3mdeb.com>
Content-Disposition: inline
In-Reply-To: <6fea6d1858df60172ac8f14fe7a0423c4fc259fc.1727025231.git.sergii.dmytruk@3mdeb.com>
X-ClientProxiedBy: WA1P291CA0007.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:19::11) To LV8PR10MB7920.namprd10.prod.outlook.com
 (2603:10b6:408:1fd::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR10MB7920:EE_|DS0PR10MB7977:EE_
X-MS-Office365-Filtering-Correlation-Id: 5aa12c2a-3305-431c-dc55-08dce3b37406
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|366016|1800799024;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?3ooMys6ZGeizBOhTC7IzbKrrBYmsI/8cfWYt1lToeCOseQvHRxRrcaM5z4+H?=
 =?us-ascii?Q?Qbw85Mst0sMqAzE727xElICfvGR4ESu4/Re8p90wHtC9uml0U1TayEs2+yhi?=
 =?us-ascii?Q?6zQ9LzPWJbCsMNMLggXwM2nTkHoAiIelgQWUm3aR1T3byXpdxRpwbA+wmIQD?=
 =?us-ascii?Q?fG6Ga3H5JlFc+gomuKawmFx30vO1H1b2lPJd2rlygLl8+YRY2m+xIGH2Nd1R?=
 =?us-ascii?Q?cmF/vyxTugRRwV+POVTP/toOFXtGiDxustn1q1DKBo6Dc0cbYdV+gQ3/Cr4F?=
 =?us-ascii?Q?4Ye+Jx/gt4b/7vfTjLPwLiirRNoUGUGY0GWIjm1nC26Olx/yVDqhzyQl6Wjt?=
 =?us-ascii?Q?GeB6uz5BkHiswl9g0zPVu310KhGoQl0gk+3eHjrweEWfZqqmFAjOd5QBq9zY?=
 =?us-ascii?Q?YMYuI9/lZDvMXCLEstwHbWj770qxuh2iQLELZVBYgwsNuy+lqGwM8azZKJF/?=
 =?us-ascii?Q?9LCUr1kBumBXvePVOJzcAle3W98zWKw/J2g6HsDgGS6+9RA/MLnpJTf1U1E4?=
 =?us-ascii?Q?HLJA4hr3aZTcwP5GymQlXGZRDvzpo4M7qL7Esdtc5ouiXB6iilfFbyg/aJTR?=
 =?us-ascii?Q?7hxedPT/haQwTfhnQIJrNLxys156YRa4tT/nMr00wqw0C+mWBnlRnRjGw7Zw?=
 =?us-ascii?Q?z2v/15hcX+nSXq5t7vRmCXrF61Qd+oYa7dUBDXFV2TMuwcLCZmwpydeKuSep?=
 =?us-ascii?Q?lzBk1Zv7cJjE8fymwJZZvyGqtYCQilVD9d1nyxImIovc7SLKBv9NsiVqZ3LB?=
 =?us-ascii?Q?qdpSd213n4ZiQh1IWDnopSN2gNIEr3OavjPazGLpl0i3lFjRGeIfdNyYkBVb?=
 =?us-ascii?Q?fQfK0sRfl+3jhz93J4ekp2rqhWs8SSN0ey5+Gknn2nU9hXnlxNUzLDWB/MJ6?=
 =?us-ascii?Q?keW0FtsRBZmw8lpvxuG1Mi46BdJ2Nbur9MvGuFEhcdnTdqQO9skk4uzM9B9a?=
 =?us-ascii?Q?yM8IgQjxY8wECCAIKEcR6AjxamAOckqHqDK0RquW8/49cgNohKcAS64hmBnk?=
 =?us-ascii?Q?4A4tEAGH4vrbpH6yomjs5VcnoamaaGzURcrG++fc92EyCtfN73zIC6kmf4Od?=
 =?us-ascii?Q?QMjIB81oNpTjFzu3M0NBQxCJuFtQO4TwU18EAYLjNImfuDQvdDuZc4ffzWes?=
 =?us-ascii?Q?dTgwXorrZD1fLNSXEnSocX0ocDofa6Gzc6OutVb7JSaP6ZficY0acQU8GVkJ?=
 =?us-ascii?Q?sKxRQZsq0EaqPzhePTNtiIi3ubxkbddFtky5RrRm3OjPTW9vZZWfWRxyBAoj?=
 =?us-ascii?Q?bmaiS0xM6NJKr8hhpNIgQr9VzP6RaUNR48f2AiYaZQ=3D=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8PR10MB7920.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(1800799024); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Kla7XsSs33Zzo/3ezrgVMAJb07DIl2K5bpVnMbIazYxiKmqbqYwdU0dAgTlO?=
 =?us-ascii?Q?V+fWNQuIMM9dh1Uh2hBb7O6KExyJHvtuhJokft5EnW28w6Mr+MKcNA0vVDDu?=
 =?us-ascii?Q?Fw+dpCz2v1GbeQtoO4q4+KgztWMXAHf1qzbo4D3ImXlApe4L/BillcZ0u++Y?=
 =?us-ascii?Q?Ct4SvsfWQu4BV13EcukPEsa3lwXCwk4MP8XklviIIlTWl8dsadyEVj0tin9g?=
 =?us-ascii?Q?nlbH48JeEOQQdJs1+5ZZiuEDVw+JfJZn7MCYbE4bR/lMVzb6oDCynRVdZBFo?=
 =?us-ascii?Q?F9nbEX7a0dfci/+U29GfiYtnbs5PFwXoD9cF4Xdhoyb4T0ZKeWAmhZ0yMvj9?=
 =?us-ascii?Q?+2gYbP51DGNHMoqkOsJ4By14I/BwN4ydD1f18/h6idkWc1yA/a/q9ohkSWmJ?=
 =?us-ascii?Q?OP8xNLL6UfyBeWLczq0qGupMoQ9msY26+rl5RpexTMU+hrgPRmzKXfvaC8lL?=
 =?us-ascii?Q?NF564kKL5KdomAnrD+Uu85XIvwX4jMiSjqGF5SwC9hhENsueebmmLKZl8J7J?=
 =?us-ascii?Q?YnJ6+pWCQNTR10oYdGE+DvOxAsuP10gXT7p3gU3S6nrRm9uep3fSV5K8kT0p?=
 =?us-ascii?Q?DMUU8ZWKB3pe0285K40dwiqhhdq/K/rVBXg5N2K31f4IfDtsRhrsSCp6xCsW?=
 =?us-ascii?Q?Jurq1p8z3TO9+xYEmVk1wAh6gySk3ITPnYrcLQ9Mp2aE9oDK9ArpD1w3MUPF?=
 =?us-ascii?Q?i/Ftk80nFsjPWIwXHYx+2qtUQTgpabpNDmo1dOwOA133dEW+o/k+zdPP7zdC?=
 =?us-ascii?Q?/w9MNnvFgKrHxL5O4k9RUzvMC8SmcnN9toKO/HsDM3XILSBi6CqA3piWQD7J?=
 =?us-ascii?Q?pgzaEwbmxcIwmjYHXeDGpY1+bFC30GhSqvMTFuVOGhPOT2TGjvi/jefNVXGc?=
 =?us-ascii?Q?mYjq2zavX2kap8yGdiuTwcamdC7XRpmuj2kwTMA1EsmKdjx9cJm5AKPXy54P?=
 =?us-ascii?Q?SiEeId++0ZiRQti+c5/JvDdFfJiW07o0scVkBmbS5d6xPcaE506m1im7+TUI?=
 =?us-ascii?Q?GpF+g6SJMRUi7FC3Ak8oek6OK46A+NcHmbY+iCnPAZZlUJT9ipBsxyPUg6qP?=
 =?us-ascii?Q?ayQo6Uy16fR0QUIpPfyCaQwRlIymbMFI8KJOFrYqhDfnOIaCHH7BlVN5j70c?=
 =?us-ascii?Q?UjutSPL5igetEu25p7mHTnpz3T4UVFHZ5fb9k/8dRgSz6guU3OfhB0IXrwVT?=
 =?us-ascii?Q?ZoFdF+axWiZFNnosTsIhbIChoQ0M/ZbAoTV6CBl7JWjcjl2km7OdQvGwDB36?=
 =?us-ascii?Q?0M8qX56KwB4DFDJA+wu/OIgltggvlwfuvUzIod1typgMxwp0Qtvb09JY1BtD?=
 =?us-ascii?Q?6erKoFgrNiTcd17dKEJFOtIeGcXW2fBjxS4vv6lr+1LqkOneW5HlzPYgDVuT?=
 =?us-ascii?Q?Yg/RI90/ZwPg8K/wz2/Jno4xaNP4zcKs+Ga1IZwL4J6v5vXFf2opg8UtQw5o?=
 =?us-ascii?Q?DNX/UYGEjjZQ2TkUsJqzEpbPk2SMMRgcTAmWxg+SlVqCbfMuEe6EYgzBqucE?=
 =?us-ascii?Q?tC4/o4FeRWlT6gg8oJZbcYIZVMQvXHa5xpa9Q4463e+xPk+6ywUCiTsTbWMS?=
 =?us-ascii?Q?X3zIhkVPbEK9iC9mmVPuneSXVjmwnytokri6VOdz?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: BIQ6FUpE+G4l73EvdCDXERTn5MNZ55CaC5e1wGU+6B/y4C+uzcbcC1bpv6crRWR373BBPWQslfsLI1Qpm3nKDju4m5Sac3LL/zRxhSXuqXcBw+YPHQfU6BBlaEtuUantSVgCFbk3PumAePseSvFT0Ojr1fzMB/y7feNqzNGmVQ0DOBPz82+SYN5JUERvylWCS2PYpFs4Mmd6ieY8MOaVTBY6GgLyyOLrm7A+hLZhAhOt5E0gkAb6ZQBox+r8kLOVfAna5DixkXLjlnsE+ocSaLYoRnnHjrpImrIqUa5A177eUKVOmCKT0JGLwZF57xQvMZz+k+jNbxFfzQAgQX6R9dzG+VkFM8HMgU9Mte0AXicrDu07DJcTD9hd1LAf5BB4H0oMVkgQheU2arc+K7T/PU3usDTJkVLeCeQOasNZkqUMEPW9VKG+BQJRHuXw/FB8gvXp6hs9N0sNIP/79TWgnvwrPlg2erZPVM51QvEsD6+2GJeMCfBFpESENcrerNNRlOpt5Z2A+c6D8oxMIvTfQxzNSdA3Txx7EGG9UZB3MKRrFmesYkdUBlnOdkPpRXPaPbajfEjuYTg2p8BLNbGaVVl5UGeRImeEuMYeVgKOKTg=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5aa12c2a-3305-431c-dc55-08dce3b37406
X-MS-Exchange-CrossTenant-AuthSource: LV8PR10MB7920.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Oct 2024 13:58:26.6644 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zZKZbr8dRhxsRNNys4q0WHmKrm6GA8PcNUCvhqawT8XBwRWVQAGA3d+YEiqf8JO/wc610ZYj9t5nf//wgmzIqQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR10MB7977
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.62.30
 definitions=2024-10-03_06,2024-10-03_01,2024-09-30_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 suspectscore=0
 malwarescore=0 adultscore=0 phishscore=0 bulkscore=0 mlxlogscore=999
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2408220000 definitions=main-2410030101
X-Proofpoint-ORIG-GUID: FMmccZxP9zk-TzxTT3Y1AQCco4yCWvk1
X-Proofpoint-GUID: FMmccZxP9zk-TzxTT3Y1AQCco4yCWvk1
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org,
 trenchboot-devel@googlegroups.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gU3VuLCBTZXAgMjIsIDIwMjQgYXQgMDg6MTc6NDhQTSArMDMwMCwgU2VyZ2lpIERteXRydWsg
d3JvdGU6Cj4gRnJvbTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KPgo+
IFVzZSBtb3JlIG9idmlvdXMgbmFtZXMgd2hpY2ggbWF0Y2ggY29ycmVzcG9uZGluZyBpbnN0cnVj
dGlvbnM6Cj4gICogZ3J1Yl9tc3JfcmVhZCgpICA9PiBncnViX3JkbXNyKCkKPiAgKiBncnViX21z
cl93cml0ZSgpID0+IGdydWJfd3Jtc3IoKQo+Cj4gU2lnbmVkLW9mZi1ieTogRGFuaWVsIEtpcGVy
IDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KPiBTaWduZWQtb2ZmLWJ5OiBTZXJnaWkgRG15dHJ1
ayA8c2VyZ2lpLmRteXRydWtAM21kZWIuY29tPgo+IFJldmlld2VkLWJ5OiBSb3NzIFBoaWxpcHNv
biA8cm9zcy5waGlsaXBzb25Ab3JhY2xlLmNvbT4KClJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIg
PGRhbmllbC5raXBlckBvcmFjbGUuY29tPgoKRGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRl
dmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1k
ZXZlbAo=
