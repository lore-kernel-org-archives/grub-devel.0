Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 396F3C27C79
	for <grub-devel@archiver.kernel.org>; Mon, 17 Jun 2024 15:56:39 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sJEiP-0005wv-3g; Mon, 17 Jun 2024 11:56:17 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1sJEiN-0005vI-7I
 for grub-devel@gnu.org; Mon, 17 Jun 2024 11:56:15 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1sJEiK-0004Nv-8y
 for grub-devel@gnu.org; Mon, 17 Jun 2024 11:56:14 -0400
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 45HEBRsc009653;
 Mon, 17 Jun 2024 15:56:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 date:from:to:cc:subject:message-id:references:content-type
 :in-reply-to:mime-version; s=corp-2023-11-20; bh=bCK1uSDTagLFmhf
 osc5n4f4e+6TL56bcplEIs5IV4Aw=; b=ILQfuZu0KNP6hbMK94MIHfUidunXcet
 v2+fq59j0yG7hrNOKhrL/oIS7yXxO/5j6rBf5caMIlr1EyPqP3I9AcFcz7BS+V4N
 1onDip4aI72ose5qvhU3r/QmO1/E4feLD3smQHhCu4J/ha02G5H5YDQ7fPo4R0PI
 nSoUrJkJMjWEQuyLMHbXMPJgQ7KicNP2XwrUAilU0ZrkQPqRY7EZ03ns6tjRJiIY
 aPCK6b4MoleM6NpDIVMospKvGZXTKGMMSGlvkgiqTxajUKyaDIMO6PStHN/BSxJW
 PFNfZuM1dwnmQsAuCd6/B9k4y3WxBEB3ETs1T1UE5b5bX8B1DPNfVFg==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3ys1cc31vc-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 17 Jun 2024 15:56:08 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 45HFf2GA030647; Mon, 17 Jun 2024 15:56:07 GMT
Received: from nam02-dm3-obe.outbound.protection.outlook.com
 (mail-dm3nam02lp2040.outbound.protection.outlook.com [104.47.56.40])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 3ys1d6n6rj-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 17 Jun 2024 15:56:07 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=PtD8qbslfR5IHa5sLYkkqBb33Kp30AyZMXYwOcsxBVuW55hUjDm/YAnE0jHYPVkb6I5UEaGULUs8GmqSxA8cDnwJcvVtjqiVxfuyjJSRYM6gJx6s8S16MyxICZQr+vxgdaIKLwM3ZcwvxmLgjvEAS13kPxxCkaHKzlp+dSry+aXPpxjzgHK/ejtDh3c57TD93foAXWBzXTjuRdieGZsQU9TQIE4uNmF/uNL1rNdySRqKgPW4YVHwccHdJ2gfrp8znyVTMIm026YUqdW6N0VTxBmoAbYaNipEuDcpwM5Lnll5yF1O4Z0UHpgmLd0tNvzZkH1XIjoTfYxCJyxeTNJBig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bCK1uSDTagLFmhfosc5n4f4e+6TL56bcplEIs5IV4Aw=;
 b=B9GhXJ0FAKtTscpaIMTJrn/EdWKUbf9Q39MoXdkCv2ZpHy+N9du0R7rBWiSbW9keN9R/ah955axa8QX5G+cT6VAAuOPS16PpSb16M6fqYlROZIelsVbwS3/BhxhIBgXHfLV9R/1hqg1oJvexIIyrrHesUA1LYHCpI3qSF34COJRJulNu3QNFCoHad8M/d6TG6j4NLpo1RFXH5Cplyr5WPuJPzW0gWizi5u4U1HfCXTDEr0GAQrrArXc2p/w77wjM7/9IDqXT/AjPH57LbCcnjX3Aqt1qXU9EeoLRCf8HBKc3/UryFdkJAEYCi4imKGaC+5JLEVWvae5ShTaSNjBbYw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bCK1uSDTagLFmhfosc5n4f4e+6TL56bcplEIs5IV4Aw=;
 b=aXoaZpUfVOFEnNpJqhpppFPGiXeEYpLruAIcA9SLGVAVbZyCZBDygYw7I8BQDluwehhOQZxZ28kHwybY0lvAHJr30Vo8iTOPBHUi2ew5pt3hEAuIc++1dYEUp/jTihB370wpSCDmPH1oexKYUY6lF1XldnfEKyaWoq3GWw7vpso=
Received: from LV8PR10MB7920.namprd10.prod.outlook.com (2603:10b6:408:1fd::10)
 by SA2PR10MB4475.namprd10.prod.outlook.com (2603:10b6:806:118::24)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.7677.30; Mon, 17 Jun
 2024 15:56:04 +0000
Received: from LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::c7d2:7ee3:c9c8:296e]) by LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::c7d2:7ee3:c9c8:296e%4]) with mapi id 15.20.7677.030; Mon, 17 Jun 2024
 15:56:04 +0000
Date: Mon, 17 Jun 2024 17:55:57 +0200
To: Gary Lin <glin@suse.com>
Subject: Re: [PATCH v17 07/20] asn1_test: test module for libtasn1
Message-ID: <ZnBcjRADkMdAJJ10@tomti.i.net-space.pl>
References: <20240614064553.21614-1-glin@suse.com>
 <20240614064553.21614-8-glin@suse.com>
Content-Disposition: inline
In-Reply-To: <20240614064553.21614-8-glin@suse.com>
X-ClientProxiedBy: WA0P291CA0001.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1::27) To LV8PR10MB7920.namprd10.prod.outlook.com
 (2603:10b6:408:1fd::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR10MB7920:EE_|SA2PR10MB4475:EE_
X-MS-Office365-Filtering-Correlation-Id: 4d7ef1de-d186-4145-09ad-08dc8ee5fe6a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230037|366013|376011|7416011|1800799021;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?cg9mWzI+59Hk0L+eKYbJyA1ZPIp112OCGZ5iNp4Ul+XK55RPIs9RUbb7+xG0?=
 =?us-ascii?Q?PBHthdYEz1IOsP48HIPONYWXDyfQwiWnw8KlxFn6pM+F2Wk+Ps376wcwYXaC?=
 =?us-ascii?Q?4OFuqAdLUeGUktDTEM6smVUrkv0/kCnYa1zLI4mVwXQYDq6doXXwiqx9n15X?=
 =?us-ascii?Q?l/aInf4zP+5Zjw+Fpnch90SCRagERYTw4rORP0lZsefe2uiuuy35YRx/hRc8?=
 =?us-ascii?Q?oWAfnBttanvr4wTXeHOOwWWlfFUa5jEGbAhsszfIndyB+xHQ4OdPSzXsM6b2?=
 =?us-ascii?Q?19lUIPS6TceZ3Qc0zmn3Ppo08uzJjXS/A+sIvTIJSKgEXFmeEOED8nFsc/IU?=
 =?us-ascii?Q?ayR+9PACDrdWL69MfLainO4DHfdw+a/hbt8ei1j158yTanKyqV1W6LGP343X?=
 =?us-ascii?Q?qP/cyRI9QKpvrJsxHrkWrRrz6fG6rl6XWOq3HAbsgEUzIEMnDwPh2/EjkD2o?=
 =?us-ascii?Q?sHDCwLewWIHDY1r8XbBP+HKf0puJc77XF88gMsPDRytOCLXiIfr1fMem5GmH?=
 =?us-ascii?Q?Is78hEkYIpcjp0jjXNq8tpixCUlXjEzxpF7YWrHoEIm7nHmPNPEqfh63YGcn?=
 =?us-ascii?Q?cK5ynqsHsyfiy05FBItlSiwM7zuZ315xQc9S+GxHOx4oId7ip30caMOT2C3B?=
 =?us-ascii?Q?JFJARaZcmBBgO52NW1pfwgjSTcu0bvJHZzxhVZMws2JYB2X7+rGi/YCGIbIa?=
 =?us-ascii?Q?QW0FhHUQUb0/LfmseY94R3X04m8bRaxaLiVW6odNE5Dj7e0A36M9rS17UC6c?=
 =?us-ascii?Q?5EGeuayjvcJ4sArF2SUHDhJDJAmCUDxTidhnNEkqmCSiJjb6WYqugLjX/fNH?=
 =?us-ascii?Q?1jDwwMRSbuixSQiLFM3SDtxPfzjfBJALQLV6n2Sw5sm7iC1o7iU8lBAzuqcY?=
 =?us-ascii?Q?NTP9Vo9iA5Cp1HXmbhpJkNrQHkw6VQidcATw4PTNBEc2LJ1hko+EsoHDPUgp?=
 =?us-ascii?Q?OlmQ9Aqq/YVvI2zwPV/7XaHiLCJAJcSpXE56vB5swaP7IJ9ErAE34F/x1eoA?=
 =?us-ascii?Q?6wfwR12Mfmi5OFdsLLaBp8EpQU5giprJzk1ID4TKXTCwyv7nPH8jHNk0s2Rk?=
 =?us-ascii?Q?GWM73EpI/GnRvUkAYdlM7cpTZDVHQfvwbD4VgjLdHFovNcFCZmZ9usXw3fQx?=
 =?us-ascii?Q?0v7WYPOgMhoQWSLqpNPNAiYvNvEjhCV0b4Q4ZHvGrmI5FKuplZCgd7188If5?=
 =?us-ascii?Q?YbjFXAU6VhjiXVRB+ms5NSoExs8mgj/gTfshLhRxD/8sniXLKEqhtLvf78M9?=
 =?us-ascii?Q?3MIz1wIlKwkiVbyjJuTA?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8PR10MB7920.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230037)(366013)(376011)(7416011)(1800799021); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?cj3Qg0DoFlrgcCXRTf+99B/srO9U6ypla53xFdv3YHR7j2DlYt2DtOyBuXos?=
 =?us-ascii?Q?a6O5qr2iwMiROzuYsZ8nLlNL4UjEICiSZ2yGQ7OlluTq30JJrc0+7ySsFLFm?=
 =?us-ascii?Q?mpBM7Xe0OXnb3Z1twZgX+YpolBi6YgSfXfpx1ggQ6G4pLC85b45UsZDDdDs2?=
 =?us-ascii?Q?ncFQoPJmmdkZ4bC3n0vYb+UiZJ2TYcM3+n0u/1DjWjZitiQb8X+F2R1UziZE?=
 =?us-ascii?Q?XabYt7J1DrdIqT80g1Ake0cHYeRvac+WALNPfiVTZoX8QeNORNnwcAiJn27B?=
 =?us-ascii?Q?gPuRM7mmT/GZE9MqDhoURlSKWtcJsIou8FXnvyZG+vPtc6GI8cWPIa7S1rkR?=
 =?us-ascii?Q?+g/Kmy2myzxdw6W97l5DkDTARgZY5lFXYuUIGONZiJeyzc9Jl+QlNGahYs+K?=
 =?us-ascii?Q?94vm5uIZ3RMfQX4aFljkpcFH+M2rqmqM7SrTNbTR5+qpyVfdfxDHxIKHPYs0?=
 =?us-ascii?Q?6mWtRfptLlSx2co+WriyXx4PmVv+a5ivPOvNwk2GT+UVLDCNBef2UrKp5cJ4?=
 =?us-ascii?Q?P5b+Htn1DvuewtihrHivoK59MpGhXDq3mPkiAZGnccR+MiUvi8Ul8HJRH72c?=
 =?us-ascii?Q?V07ZSu55PrpcvAPpdLy9/tSLv/sdtRgYL06d92NFL3FxPajLbG9AqL26mUcz?=
 =?us-ascii?Q?dPSdbQ0Yc9c/4fsxLdlLyY8ZS3PbSWrTGiD+JwI5a0WdpWHZRvA7YPkySiEH?=
 =?us-ascii?Q?ELedHQws4dT+z0qG4N5Q0BNgVGZT7RnA/F66UMWCHS9orBjaU3JmKYHRtrum?=
 =?us-ascii?Q?QOBzCJCUWqyiyQA8WFU2dYALHBSIWUJ4k+i2XoOsmh8kVrcjnfsv94IKg/dC?=
 =?us-ascii?Q?19ZoW3K0PLi6FO6vaNrzMElpP8jx14EW3aYjghGcedRKqs9Lf/T3YLYxMzXa?=
 =?us-ascii?Q?ORAyKgQW5aW0I55zBpgNZAv1eN6MqfdMDuvqMP6MCqJB607DmAXJv1zI3w6o?=
 =?us-ascii?Q?rDm9o0sK0geqsbdX4aefkHnMhoGEmeAL1X32vSlr2GaFay7S5K22GzhppS4O?=
 =?us-ascii?Q?Emledlgei7Y4hfJ41WrhELTnVBVLkKJSZoq6zOS4TR2akj49RQswqUNXRsJG?=
 =?us-ascii?Q?vzHd34SWDywD1iTmYSqYkJ6ycwhDjQ8uAr8rr6bSV1F7j56sxfjbFVJldlU/?=
 =?us-ascii?Q?RnLLCtt6BkuSTlQeP5aRn0VVhKwRGcdTOBolmrJrViwhNjjRqq6EzPB4HjdQ?=
 =?us-ascii?Q?aBbXoTBMr8rZnSQpkGAv0sNHTWH66uXbxTOBaN+n2e9lMaBZ0jHsAC3UiKUE?=
 =?us-ascii?Q?8sk3GlDSIzrBAxBfh4hEp31ctzM2Boez4ncdIOIwQ3QHcNsHKzFri1C2jFOZ?=
 =?us-ascii?Q?X+tHEAALzOoSjT4gnHlYGv+PfkmzwdjYtOH2/Aa7GqYghoJOL/4c2EPM+t4L?=
 =?us-ascii?Q?L6UTooMZVTO9Hd/Lw1B/KiWR9yKAA0nfOPpo68ovFFNvjjF6QQgO5cXqzP8O?=
 =?us-ascii?Q?GLN1rGTSIXOEADE8AyrV4lj5Plc4KKABQFLqTyf/0ergSavjofW2C8qnWluf?=
 =?us-ascii?Q?1lex00U3NhuwINVoxB8ivOVorqC5SpDDwh4PAYdx+L95uGbdsnJhJRctBoou?=
 =?us-ascii?Q?z5Gw+SLIVva7LPjaasrnxMn26x3vDjTSVelVEM/q?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: tGdKurB5SkhyjexaJbwohz2Jt4Mbg2h3t928YCm4zEqTHwY0tlQVWvXj6foI++9qh8QMWp+CiByysP6ZW4ypxvu9U8QZRWyp9IJ/e7nQNHtm7WbH4VafzXtbz+pFa471knHRi0IO7u3qoaf2Hu4aXidyck/uTLwK2KxM5lq9PBsfFvhGkFqZ6ugbw8yIXwbaifO9h6QRjC9MCyn5w2XrbuvD1vyqjXcrxhyuulIrMDT4WHr9i2ITvwLvqLxdl7x6xPGlga9UgEdYHCkrSiBco0BPFEAFHPKRM9G0vLP8X/jsfCb4yECT74VntOqPqjlEfBb7MzMLfzZsn0370dlGCiGQYPo+XNGbP4udr1cqT8Dteg13S2+ju/zWxtNwbcCckWOFDa7oqD/RqwcMBEwt6DX0JXtJ40l6w8geipXq34CHN628wlMQjrUji7t/KGFOAGebgdy2x04Ly0VQUNtaCFqyvzKiUkyrARKoTOa1W0fKd72SSIz/9NQOddUXiD5wWqTNhxodE+Fj8r2PGmb35pjKRYUWWgcP0WHgXEkhK0ox0STDoRzx49g3ZgsXvohfHHn/rshIQOzqIZi44NOSTM+YjnzDpGxPa4oOTqlXks4=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4d7ef1de-d186-4145-09ad-08dc8ee5fe6a
X-MS-Exchange-CrossTenant-AuthSource: LV8PR10MB7920.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Jun 2024 15:56:04.8057 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: uiy+dmQNrgpMOx8TvS8Bm7204ai36LSxiOqlP6FTfQjKvKQtorfTweP3h+HY9piBPq9MzZIq9Xcs5n5znSFT4w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR10MB4475
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1039,Hydra:6.0.680,FMLib:17.12.28.16
 definitions=2024-06-17_13,2024-06-17_01,2024-05-17_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 malwarescore=0 spamscore=0
 mlxlogscore=999 mlxscore=0 phishscore=0 suspectscore=0 bulkscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2405010000
 definitions=main-2406170122
X-Proofpoint-ORIG-GUID: lD0sRPfo4fNgelU3FGAeG0j2lVNYZeWL
X-Proofpoint-GUID: lD0sRPfo4fNgelU3FGAeG0j2lVNYZeWL
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 Vladimir Serbinenko <phcoder@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gRnJpLCBKdW4gMTQsIDIwMjQgYXQgMDI6NDU6NDBQTSArMDgwMCwgR2FyeSBMaW4gd3JvdGU6
Cj4gRnJvbTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+Cj4KPiBJbXBvcnQgdGVzdHMg
ZnJvbSBsaWJ0YXNuMSB0aGF0IGRvbid0IHVzZSBmdW5jdGlvbmFsaXR5IHdlIGRvbid0Cj4gaW1w
b3J0LiBUaGlzIHRlc3QgbW9kdWxlIGlzIGludGVncmF0ZWQgaW50byBmdW5jdGlvbmFsX3Rlc3Qg
c28gdGhhdCB0aGUKPiB1c2VyIGNhbiBydW4gdGhlIHRlc3QgaW4gZ3J1YiBzaGVsbC4KPgo+IFRo
aXMgZG9lc24ndCB0ZXN0IHRoZSBmdWxsIGRlY29kZXIgYnV0IHRoYXQgd2lsbCBiZSBleGVyY2lz
ZWQgaW4KPiB0ZXN0IHN1aXRlcyBmb3IgY29taW5nIHBhdGNoIHNldHMuCj4KPiBBZGQgdGVzdGNh
c2UgdGFyZ2V0IGluIGFjY29yZGFuY2Ugd2l0aAo+IDVlMTBiZTQ4ZTUgdGVzdHM6IEFkZCBjaGVj
ay1uYXRpdmUgYW5kIGNoZWNrLW5vbm5hdGl2ZSBtYWtlIHRhcmdldHMKPgo+IENjOiBWbGFkaW1p
ciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNvbT4KPiBTaWduZWQtb2ZmLWJ5OiBEYW5pZWwg
QXh0ZW5zIDxkamFAYXh0ZW5zLm5ldD4KPiBTaWduZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xpbkBz
dXNlLmNvbT4KPiAtLS0KPiAgTWFrZWZpbGUudXRpbC5kZWYgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgIHwgICA2ICsKPiAgZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmICAgICAgICAgICAg
ICAgICAgIHwgIDE0ICsrCj4gIC4uLi90ZXN0cy9hc24xL0NWRS0yMDE4LTEwMDA2NTQtMV9hc24x
X3RhYi5oICB8ICAzMiArKysKPiAgLi4uL3Rlc3RzL2FzbjEvQ1ZFLTIwMTgtMTAwMDY1NC0yX2Fz
bjFfdGFiLmggIHwgIDM2ICsrKwo+ICBncnViLWNvcmUvdGVzdHMvYXNuMS9DVkUtMjAxOC0xMDAw
NjU0LmMgICAgICAgfCAgNTggKysrKysKPiAgZ3J1Yi1jb3JlL3Rlc3RzL2FzbjEvVGVzdF9vdmVy
Zmxvdy5jICAgICAgICAgIHwgMTM0ICsrKysrKysrKysrKwo+ICBncnViLWNvcmUvdGVzdHMvYXNu
MS9UZXN0X3NpbXBsZS5jICAgICAgICAgICAgfCAyMDUgKysrKysrKysrKysrKysrKysrCj4gIGdy
dWItY29yZS90ZXN0cy9hc24xL1Rlc3Rfc3RyaW5ncy5jICAgICAgICAgICB8IDE0MiArKysrKysr
KysrKysKPiAgZ3J1Yi1jb3JlL3Rlc3RzL2FzbjEvYXNuMV90ZXN0LmMgICAgICAgICAgICAgIHwg
IDQ5ICsrKysrCj4gIGdydWItY29yZS90ZXN0cy9hc24xL2FzbjFfdGVzdC5oICAgICAgICAgICAg
ICB8ICA0NCArKysrCj4gIGdydWItY29yZS90ZXN0cy9hc24xL29iamVjdC1pZC1kZWNvZGluZy5j
ICAgICB8IDEwOSArKysrKysrKysrCj4gIGdydWItY29yZS90ZXN0cy9hc24xL29iamVjdC1pZC1l
bmNvZGluZy5jICAgICB8IDExNCArKysrKysrKysrCj4gIGdydWItY29yZS90ZXN0cy9hc24xL29j
dGV0LXN0cmluZy5jICAgICAgICAgICB8IDE5OSArKysrKysrKysrKysrKysrKwo+ICBncnViLWNv
cmUvdGVzdHMvYXNuMS9yZXByb2R1Y2Vycy5jICAgICAgICAgICAgfCAgODAgKysrKysrKwo+ICBn
cnViLWNvcmUvdGVzdHMvbGliL2Z1bmN0aW9uYWxfdGVzdC5jICAgICAgICAgfCAgIDEgKwo+ICB0
ZXN0cy9hc24xX3Rlc3QuaW4gICAgICAgICAgICAgICAgICAgICAgICAgICAgfCAgMTEgKwoKSWYg
bW9zdCBvZiB0aGVzZSBmaWxlcyBjb21lIGZyb20gbGlidGFzbjEgdGhlbiB5b3Ugc2hvdWxkIGFk
ZCBhIGxpc3Qgb2YKY29tbWFuZHMgd2hpY2ggYWxsb3dzIHVzIHJlY3JlYXRlIHRoZW0gZnJvbSBs
aWJ0YXNuMSBzb3VyY2UuIEFuZCBwcm9iYWJseQppbnRyb2R1Y3Rpb24gb2Ygb3JpZ2luYWwgbGli
dGFzbjEgdGVzdCBmaWxlcyBzaG91bGQgaGFwcGVuIGluIHRoZSBwYXRjaCAjMi4KClsuLi5dCgo+
IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvdGVzdHMvYXNuMS9UZXN0X292ZXJmbG93LmMgYi9ncnVi
LWNvcmUvdGVzdHMvYXNuMS9UZXN0X292ZXJmbG93LmMKPiBuZXcgZmlsZSBtb2RlIDEwMDY0NAo+
IGluZGV4IDAwMDAwMDAwMC4uYWZmNmI0MTBhCj4gLS0tIC9kZXYvbnVsbAo+ICsrKyBiL2dydWIt
Y29yZS90ZXN0cy9hc24xL1Rlc3Rfb3ZlcmZsb3cuYwo+IEBAIC0wLDAgKzEsMTM0IEBACj4gKy8q
Cj4gKyAqIENvcHlyaWdodCAoQykgMjAxMi0yMDE0IEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwg
SW5jLgo+ICsgKgo+ICsgKiBUaGlzIGZpbGUgaXMgcGFydCBvZiBMSUJUQVNOMS4KPiArICoKPiAr
ICogVGhpcyBwcm9ncmFtIGlzIGZyZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0
IGFuZC9vciBtb2RpZnkKPiArICogaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJh
bCBQdWJsaWMgTGljZW5zZSBhcyBwdWJsaXNoZWQgYnkKPiArICogdGhlIEZyZWUgU29mdHdhcmUg
Rm91bmRhdGlvbiwgZWl0aGVyIHZlcnNpb24gMyBvZiB0aGUgTGljZW5zZSwgb3IKPiArICogKGF0
IHlvdXIgb3B0aW9uKSBhbnkgbGF0ZXIgdmVyc2lvbi4KPiArICoKPiArICogVGhpcyBwcm9ncmFt
IGlzIGRpc3RyaWJ1dGVkIGluIHRoZSBob3BlIHRoYXQgaXQgd2lsbCBiZSB1c2VmdWwsCj4gKyAq
IGJ1dCBXSVRIT1VUIEFOWSBXQVJSQU5UWTsgd2l0aG91dCBldmVuIHRoZSBpbXBsaWVkIHdhcnJh
bnR5IG9mCj4gKyAqIE1FUkNIQU5UQUJJTElUWSBvciBGSVRORVNTIEZPUiBBIFBBUlRJQ1VMQVIg
UFVSUE9TRS4gIFNlZSB0aGUKPiArICogR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgZm9yIG1v
cmUgZGV0YWlscy4KPiArICoKPiArICogWW91IHNob3VsZCBoYXZlIHJlY2VpdmVkIGEgY29weSBv
ZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UKPiArICogYWxvbmcgd2l0aCB0aGlzIHBy
b2dyYW0uICBJZiBub3QsIHNlZSA8aHR0cDovL3d3dy5nbnUub3JnL2xpY2Vuc2VzLz4uCj4gKyAq
Cj4gKyAqLwo+ICsKPiArLyogV3JpdHRlbiBieSBTaW1vbiBKb3NlZnNzb24gKi8KPiArCj4gKyNp
bmNsdWRlICJhc24xX3Rlc3QuaCIKPiArCj4gK2ludAo+ICt0ZXN0X292ZXJmbG93KHZvaWQpCj4g
K3sKPiArICAvKiBUZXN0IHRoYXQgdmFsdWVzIGxhcmdlciB0aGFuIGxvbmcgYXJlIHJlamVjdGVk
LiAgVGhpcyBoYXMgd29ya2VkCj4gKyAgICAgZmluZSB3aXRoIGFsbCB2ZXJzaW9ucyBvZiBsaWJ0
YXNuMS4gKi8KPiArCj4gKyAgewo+ICsgICAgdW5zaWduZWQgY2hhciBkZXJbXSA9ICJceEZGXHhG
Rlx4RkZceEZGXHhGRlx4RkZceEZGXHhGRlx4RkZceEZGIjsKPiArICAgIGxvbmcgbDsKPiArICAg
IGludCBsZW47Cj4gKwo+ICsgICAgbCA9IGFzbjFfZ2V0X2xlbmd0aF9kZXIgKGRlciwgc2l6ZW9m
IGRlciwgJmxlbik7Cj4gKwo+ICsgICAgaWYgKGwgIT0gLTJMKQo+ICsgICAgICB7Cj4gKwlncnVi
X3ByaW50ZiAoIkVSUk9SOiBhc24xX2dldF9sZW5ndGhfZGVyIGJpZ251bSAobCAlbGQgbGVuICVk
KVxuIiwgbCwgbGVuKTsKPiArCXJldHVybiAxOwo+ICsgICAgICB9Cj4gKyAgfQo+ICsKPiArICAv
KiBUZXN0IHRoYXQgdmFsdWVzIGxhcmdlciB0aGFuIGludCBidXQgc21hbGxlciB0aGFuIGxvbmcg
YXJlCj4gKyAgICAgcmVqZWN0ZWQuICBUaGlzIGxpbWl0YXRpb24gd2FzIGludHJvZHVjZWQgd2l0
aCBsaWJ0YXNuMSAyLjEyLiAqLwo+ICsjaWYgKEdSVUJfTE9OR19NQVggPiBHUlVCX0lOVF9NQVgp
CgpUaGlzIGNoYW5nZSBzdWdnZXN0cyBpdCBpcyBhIG1peHR1cmUgb2YgbGlidGFzbjEgc291cmNl
IGFuZCBHUlVCIHNwZWNpZmljCnBhdGNoZXMuIFBsZWFzZSBkaXNhZ2dyZWdhdGUgdGhlbS4KCkRh
bmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1
Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
