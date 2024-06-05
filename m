Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A9C33C25B76
	for <grub-devel@archiver.kernel.org>; Wed,  5 Jun 2024 15:20:13 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sEsQV-0004mw-Kp; Wed, 05 Jun 2024 11:19:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1sEsQU-0004mZ-Cl
 for grub-devel@gnu.org; Wed, 05 Jun 2024 11:19:46 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1sEsQN-00055a-G9
 for grub-devel@gnu.org; Wed, 05 Jun 2024 11:19:46 -0400
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 455BdaQP025493; Wed, 5 Jun 2024 15:19:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=cc : content-type :
 date : from : in-reply-to : message-id : mime-version : references :
 subject : to; s=corp-2023-11-20;
 bh=K6bao5YVWELPcQLJsqdeshc2BBoeCaYsuM7zOiBgr94=;
 b=NZx8Pf/zLhxGf95LIXco37eCCBXmeDSnzLO7pOgONi8jxO/s+LnUEeACB8WSY9D2etQm
 fSrWR9Fn/qlcJsy+fShv8azpigDDQTjaytkQCRr2zNddOOVRS/nNcxGgHiKQo5LX9dH+
 2ALcJMkG66Qj5xnBKjCLmjxL7+upDKYrzP5ntziV1s4/vqteWoVmmB/4RGRqcJSE2WX3
 tO3N8zTkivpoXVQsclhX34/ee4e3kgXdPPkxCZYWa/rQ8mOv4l0uYYMQXevOqke3mFdA
 qTkc3CJ103pf9YaYif4sRhQAatkwfg7ClRkw1pDuYZL4gSMkkYgh2anHw4fwS8QMwW0M 5Q== 
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3yjbqa1kae-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 05 Jun 2024 15:19:33 +0000
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 455F6WYc025100; Wed, 5 Jun 2024 15:19:32 GMT
Received: from nam11-co1-obe.outbound.protection.outlook.com
 (mail-co1nam11lp2168.outbound.protection.outlook.com [104.47.56.168])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3ygrta6b3x-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 05 Jun 2024 15:19:32 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=PMTv2aDc2OEMqemOiXTDKetQvluvtKTQdpt6ovbnRwOH+FHcRkvNN8SI9pfXtP6XFOjPwpKExCUUEJ5Wmeu0nMEKUtBRNTLsYAuuCqGxLveTOQywjqEJGzNWcJ9Mdx77jCSNVweFFDIzWdj3l51W9WKMtNZvsrft12RCdlvGEhJo1rYzIvgmDsL7gKiKLHxRO0JuM7LnOilWMf8bCfM8K5HsWCO6JJwwiVphEY93mpcREkc/Y+2/DUn6sdQ3hQ+mFpaHQ+67pYVovSTvEZynIKukod+9Pt1OmjnKoOJsVxi6nWjjWS3ku2tPbWhE1J9ZUlM2sOnLBG8LEJdeEG7NmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=K6bao5YVWELPcQLJsqdeshc2BBoeCaYsuM7zOiBgr94=;
 b=XwU3V8f8iwcGFvZ6eTaDSHdLk3GvxKVRKiCWyJ+QmKOsihn2lFQ2tFPjqjnmUIQYEVIfLvX8/9egp7T2mfnAhvsjzSpPfN73qZRLzsUlRLmGOQ9i+4dIK+D9c29BhlHryVAhqPKRU7Qs5JSx5OKFsJ4rJWYwGpm1Nv2XE9FekpTvR9uabCr0kfraLitviR6qhxyAsOEf0qrDBR3atawPzEBsPMbg2Bp0jE76DnemSwckQdiUnlkuoKQ7fn4Gz+2Us4SPsxbv4DXqWailafIxRVSoXvndHek97Xaqd+6od14WmwlklyiJ5painCfgyv8XkiibhOF6vuT1G2J3ch/bXA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=K6bao5YVWELPcQLJsqdeshc2BBoeCaYsuM7zOiBgr94=;
 b=qkgnUWFzXgGN2FXgU4AhLy+kUEODmHvJlXJ3hLzpPC8u+4fBY7aN9qk+th/MdAsAHrvirXo4ldTJfOc5FYmlfOasb/PrhUcXVdTylM7hIIHyxsJFTbE0xyy4kf3wk+cClla7Rk1l9kTjg3Tuah4g89D4gT0Yyw7sQqqiPZ6Sd+g=
Received: from LV8PR10MB7920.namprd10.prod.outlook.com (2603:10b6:408:1fd::10)
 by LV3PR10MB7982.namprd10.prod.outlook.com (2603:10b6:408:21a::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.7633.27; Wed, 5 Jun
 2024 15:18:38 +0000
Received: from LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::c7d2:7ee3:c9c8:296e]) by LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::c7d2:7ee3:c9c8:296e%4]) with mapi id 15.20.7633.021; Wed, 5 Jun 2024
 15:18:38 +0000
Date: Wed, 5 Jun 2024 17:18:32 +0200
To: Gary Lin <glin@suse.com>
Subject: Re: [PATCH v16 03/20] libtasn1: disable code not needed in grub
Message-ID: <ZmCByGqqnTX5rocX@tomti.i.net-space.pl>
References: <20240515050712.21495-1-glin@suse.com>
 <20240515050712.21495-4-glin@suse.com>
Content-Disposition: inline
In-Reply-To: <20240515050712.21495-4-glin@suse.com>
X-ClientProxiedBy: WA0P291CA0023.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1::10) To LV8PR10MB7920.namprd10.prod.outlook.com
 (2603:10b6:408:1fd::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR10MB7920:EE_|LV3PR10MB7982:EE_
X-MS-Office365-Filtering-Correlation-Id: 66977c03-66a3-4cf6-bf43-08dc8572c670
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230031|376005|1800799015|366007|7416005;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?8OPObV0NayI207RKZ9EXIGtnCf0G7r4gPW57cJaNiGQ3cXCt8v5UFkZdPt4S?=
 =?us-ascii?Q?+HgpDGP8AoqEL+2kDUmZQKdAxt3oP5GcPTuh51CA8WAFdrBFqE8cndmaOkg3?=
 =?us-ascii?Q?7Gm3H2toeUg6zpBMOegraVI/4LWTwdFGv45Ey2Qtwg43rg+mDt6RK8xpbjBf?=
 =?us-ascii?Q?/w498dLKfYy/NFhEElcF/tEuXGvEIRWbFg+6nG01rM9JwJ/Qsia43elaaqLL?=
 =?us-ascii?Q?G6eijp9i6IkkWafqxOUMeIMziFKGdaUSrllslzCcZsIBwW/v9dmTodIDvhJW?=
 =?us-ascii?Q?MwrGK5mYaBL8G4zDqr+2WVgsujJOoVNI5afZ/XyDkKtZLhVICx5gz7btx119?=
 =?us-ascii?Q?yNwLH3ecnecXeATwcgoO6uQPFA8QF6zG3j7dLRgsG+KyLFaxcjJIll6KJi91?=
 =?us-ascii?Q?0h/9JCKcdLdlT0q5mfCWTUeEWxXbrEEKwiEH6s/XRhx0M7ifru6ZERdgxrcj?=
 =?us-ascii?Q?XED+aNkix696cj8sD8FfSjCfBYx4d2mtW4wD2H8a4w0Ju1pgHtJ0tMPx23EJ?=
 =?us-ascii?Q?/qRQEXSvVbdFzUw2krxATt/+5IQSWDHhhmRxYMQnTjFAdiy5FMnHI++7L4Yo?=
 =?us-ascii?Q?lN8uahOpR2fnKp5+OeHAPQ+zTLjuZAgNysEJ+4HoLUzknG2YEf7SJJhiMtl3?=
 =?us-ascii?Q?XLqWQhAyniqiIZil2rkmeub/GNaXGrwOHglQLPUlk9KuAVTv4I9JP8LiaQQB?=
 =?us-ascii?Q?U8SihMUkcXnjSwObsBZIU9//yZSph+UaPmaM5FTWOOoXq2a0BJjM/y5JAy8m?=
 =?us-ascii?Q?CY2hUAuzf7wTdwEu2Os8sTwJc5Z9JQAjZmQrbb6tesJvcS1j0U/Bo7ORHJ+S?=
 =?us-ascii?Q?DGSZkFLcG2nRfordiz0ktOuwogZHHznTZO0vinhF/vnjqb30haM3vVYos7ug?=
 =?us-ascii?Q?BfdljWqGwfclGeTULycdnbHfVOY5lNv29xfMYjBq3HyV3MtE1CYEGfx8VrVz?=
 =?us-ascii?Q?hmvq7s1vcAEblW9hiHxKTuX/qfnunuT7BbqM361mMjVEkf0SPg+JyQyG4LoU?=
 =?us-ascii?Q?448CROH7UM1BsM5Y7b8IqOQ8M0tKpQ9iQzNBD+QTwmXPhK2wuz+MvoFk4Njm?=
 =?us-ascii?Q?yifK3YVShhxPDQyVcVaLuUbVpFQkz3G+P6cONVGvQ/y8RGCrmfyiLQglLX+Y?=
 =?us-ascii?Q?ZZKT+LtApSRJDBopHZhjgkkVXbcT1b2C2zLUHLKPJX53OV4N+SjsMdEkU034?=
 =?us-ascii?Q?zvCQKhTsCUynnVfSmoCWTNB2waIbwtsrJTsy4F1ky97kh9Cy3fM3U/EyfhqP?=
 =?us-ascii?Q?0KEpwC4kqopkPlshncwvMpRscXg6sKWbwPhumwJe1Q=3D=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8PR10MB7920.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230031)(376005)(1800799015)(366007)(7416005); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?OR9/8L03p+VXURFgIcRJCTKOuiy1E/T7kGlyc+A/cXw2YG4W/+bAQCheWpZJ?=
 =?us-ascii?Q?3H7b5b5qMxLCTDQGQ2SipsvdjQLei2df/WqNpus1P3tC0qmV+1sRVxAOfD3N?=
 =?us-ascii?Q?1UYhcbj2YyRlPRAyOntA4msYrqiAnLjjTlwb23DMxb69faQ1Rs9Bc6Pjpcku?=
 =?us-ascii?Q?uluMqUNYAlqL4qbTrVgiBzvsGpuqsSUdQiIClPy1OZhBlm98/NSF02AZyKnS?=
 =?us-ascii?Q?UgLFxqjkvuoraXw0Qp0qhI5Ur9qbNKN6ie1adhT9BhocgyucoaDoF+qiVerW?=
 =?us-ascii?Q?89c8T8LHseQfp4Z0UsxUVQesPBmPnQYLmo0b4lZd8xnDmYCG+3cjORSx6/cA?=
 =?us-ascii?Q?4ifM+OZo7RhsBdRXa7nwh2d5/SwCywb8a5YghlO4O9d701NkiRwvvrAe9wu8?=
 =?us-ascii?Q?2iqy4mdyCGEzS55HDyVWvrrEB9InIpwIMGYMnPuus15QlOc79Jex23ceSM7f?=
 =?us-ascii?Q?DR4vRx6WQ+uc6RxSNVJypAwF3tzvXfIKy5DJI+k5Pw0Quv4xRE5xu0W1T1Qs?=
 =?us-ascii?Q?3PPlKAASROlg8uYX/SWrtTVwX8j6H/5D7AfnMFdMe3OPzTCCSkxySYT0DOQd?=
 =?us-ascii?Q?hQfudw52yaYISHj8YH0CVPFO8uevvahyZC35H8ZVSNY8ouxdyi3zug/4w6/T?=
 =?us-ascii?Q?/BbaJ3TRfEsjZ8YOtt229cPe6w5Nqq+AiwyHF3IJsaex+e4GywWC/AL/MsyS?=
 =?us-ascii?Q?PIDKEsKCMo3Y0tIPI2tvQXhogEcJ/blRZDDryxflAP4dW9PekhHab5rHK6Bb?=
 =?us-ascii?Q?OKqVtyLSuCZBhPrlYdmmdorX5LaZU+MechHx9odLG4iyYjMZUI/aNhuLgK1O?=
 =?us-ascii?Q?Ztr0Ab1hcabj2GGO+BcV4bjWW5ZKA0jtGeDlkIaMmVKggDL1fqZxh37KzADb?=
 =?us-ascii?Q?gAmm0IQWZTFK3iHhfB7mAeJvgcvi1w2QbS33x/J+aEaHLGC+RjJi6+EduRgT?=
 =?us-ascii?Q?CYtfvA/K3rl8/ieBAB+MrjMzS1KqT1Cywh8G7dp9Bk+Ay0J+TJ+9BcEOlE6F?=
 =?us-ascii?Q?SmDRcy4So9CZZgl1fth7Kcyylu3bmHT4Rbnej/wn+22XqmYU3HS6e7Zvv4AO?=
 =?us-ascii?Q?7vxfB2porLD4vDEO/TBhoiYY5eKNsGNTvIZ0/HD36CTeueL653aLw5Y7ysco?=
 =?us-ascii?Q?YDg0NccKP+/8kDWn8IpEb2uU1ZiI5ixte3rH3gvW5YmDLuHVkiFRd4a7frxQ?=
 =?us-ascii?Q?pLgvnSQGd6IPBEoutTTr81EG1QQy+owX1ZYTYHgnoLG7WP5Kg8/2cwu7McYq?=
 =?us-ascii?Q?tLzTtee1m92OJo8a1NOQlDSzAjpiHHsSDm+PKWgwDG5Ruc8xgICknEbdBRs5?=
 =?us-ascii?Q?3Lj0vIra6ee4GQRyQoGv97CTaeAd7a2Wt0jmMr21r765ql7/uS+2/VZmalE7?=
 =?us-ascii?Q?eo0TQgbdqx6ickdbRxvD5GfhHBd13+AF38vgt8wNld1c/DVud19NHj1bzEhA?=
 =?us-ascii?Q?PqQXaGz5ppKY5xlijNKpv0YuwNuVFXIcOt2sRL3ioEWntM3vv32qSzyCsRcN?=
 =?us-ascii?Q?qBxvdxVAM2RCx2IVNbPL7cugeYp36w3LdR8aS3p64k9UQPgEUlWQQkGIK3o7?=
 =?us-ascii?Q?BDLkUmeGWmDn0niL6D4WOYEwAQ7qaSc2/cXGpydx?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: m+SCFPLEn4hoSjxhl7keBusBi3klT3To9geJ4wRC0CE1LVVALEv3/cbNAaSRDMzwiJk5o2b/zdawXZqVHq6EnSVfm7lbaLnbjJI80xkyRquA7H0PXp8hfX6fykpxcd1RpZfUi11AyZsACqT0+WHFu8KqYgTYVzBiunG12E+UfmY9eCoHkwtX93DDkw+ebu9GuHZITt2TELCSyiC+7UhKrFXpilpg5NyTWTvcrOVTIbp2rWq87bfpkLp+EZdW5cMXWJmbA2l/GxvvLayyncaYtxTwBiz9XKmdKu4AhYON18yNcHvo7ZvS0coZ65zaqCDHoaqC9wKjc8mSqn64WqM4KOH3qlcy4Sx/56fH4XB+F9nm+zSA7wyo0zwZe8TDxSyEjRXNP4JrxCq7mT3aYVswr/2qIjl79GyJWj2j1Ex2tuKtdNpeMC8dCB4C3wsRFVLMRv4D6Lo3PeIYcgOVFUUbmwcVnkEOGv5myBRIZtJC0kf2nzNsQ++pbz1B8RbZLSO2bhLnG74JAlKYKGb6FSTDGN+TsPnf7akPidI80Rbq6UY7p8Q6c8eNv6zkBS4ds4I3NapGkk2H+iwalnK2ocyVQrxjBFcekuqaTMscAmejVGw=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 66977c03-66a3-4cf6-bf43-08dc8572c670
X-MS-Exchange-CrossTenant-AuthSource: LV8PR10MB7920.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Jun 2024 15:18:38.2780 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vOVbDQUeuGfiJfjo5alfWsxjksnH/+1fmE8BsuxD6oNtHIhquHJOXk4Own3QBClry1PkyWmAolOoMHxHGhTalg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR10MB7982
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1039,Hydra:6.0.680,FMLib:17.12.28.16
 definitions=2024-06-05_02,2024-06-05_02,2024-05-17_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=784
 bulkscore=0 spamscore=0
 adultscore=0 suspectscore=0 malwarescore=0 mlxscore=0 phishscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2405010000
 definitions=main-2406050116
X-Proofpoint-GUID: hveyXu6p4TpMlFxJM8lrz_KiEyxo1vSr
X-Proofpoint-ORIG-GUID: hveyXu6p4TpMlFxJM8lrz_KiEyxo1vSr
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

T24gV2VkLCBNYXkgMTUsIDIwMjQgYXQgMDE6MDY6NTVQTSArMDgwMCwgR2FyeSBMaW4gd3JvdGU6
Cj4gRnJvbTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+Cj4KPiBXZSBkb24ndCBleHBl
Y3QgdG8gYmUgYWJsZSB0byB3cml0ZSBBU04uMSwgb25seSByZWFkIGl0LAo+IHNvIHdlIGNhbiBk
aXNhYmxlIHNvbWUgY29kZS4KPgo+IERvIHRoYXQgd2l0aCAjaWYgMC8jZW5kaWYsIHJhdGhlciB0
aGFuIGRlbGV0aW9uLiBUaGlzIG1lYW5zCj4gdGhhdCB0aGUgZGlmZmVyZW5jZSBiZXR3ZWVuIHVw
c3RyZWFtIGFuZCBncnViIGlzIHNtYWxsZXIsCj4gd2hpY2ggc2hvdWxkIG1ha2UgdXBkYXRpbmcg
bGlidGFzbjEgZWFzaWVyIGluIHRoZSBmdXR1cmUuCj4KPiBXaXRoIHRoZXNlIGV4Y2x1c2lvbnMg
d2UgYWxzbyBhdm9pZCB0aGUgbmVlZCBmb3IgbWlubWF4LmgsCj4gd2hpY2ggaXMgY29udmVuaWVu
dCBiZWNhdXNlIGl0IG1lYW5zIHdlIGRvbid0IGhhdmUgdG8KPiBpbXBvcnQgaXQgZnJvbSBnbnVs
aWIuCgpUaGlzIGFuZCB0d28gZm9sbG93aW5nIHBhdGNoZXMgc2hvdWxkIGJlIHB1dCBpbiBzZXBh
cmF0ZSBmaWxlcyBpbiB0aGUKZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS1wYXRjaGVzIGRpcmVjdG9y
eS4gVGhlIGdudWxpYiBpcyBnb29kIGV4YW1wbGUKaG93IGl0IHNob3VsZCBiZSBkb25lLgoKRGFu
aWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnVi
LWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUu
b3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
