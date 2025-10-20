Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 058CDCCD199
	for <grub-devel@archiver.kernel.org>; Mon, 20 Oct 2025 14:51:52 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vArEE-0000gM-Q5; Mon, 20 Oct 2025 10:51:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1vArEC-0000fj-K8
 for grub-devel@gnu.org; Mon, 20 Oct 2025 10:51:17 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1vArE9-0004SW-10
 for grub-devel@gnu.org; Mon, 20 Oct 2025 10:51:16 -0400
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 59K8SKCX001485
 for <grub-devel@gnu.org>; Mon, 20 Oct 2025 14:51:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2025-04-25; bh=i2L8UHzo9jIbIp7yo7
 8EG69E06vu7lUql8l5qjadTa4=; b=ndOGA+wmawApbjywET2KP3HlE5Eam5op66
 SJ64FvTGOYcsTdA4KaNEq09n2QDxzR2oGD5IPw0iVKvcIJFFsmytmcFc17si05ro
 LT8X3s4EMM8kcA/AKOKD7DwpjahWrvxbxyCicegfISFsDTv7r5453L9c1VufEN6+
 G8lHQlRTj8sS142ZvKjrhjlcFts6QdKxcbr2v2eyCVQ4yEt2rQd8V6GsKtV/04np
 tn8KLFyLn/V6dAIjMGGruWumKUL8x6izNZuHNplc9KulOj/DZ8XkLfCMCnakwI6Y
 Y4v1rA4ubuxEAyoUct2w0fAxWH5boCcqzKz1pRjj/kCcmclC6RIA==
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 49v3072dth-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Mon, 20 Oct 2025 14:51:05 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 59KD9gVT009525
 for <grub-devel@gnu.org>; Mon, 20 Oct 2025 14:51:04 GMT
Received: from ch5pr02cu005.outbound.protection.outlook.com
 (mail-northcentralusazon11012054.outbound.protection.outlook.com
 [40.107.200.54])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 49v1bc116j-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Mon, 20 Oct 2025 14:51:04 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yR+pmNEq3Rtasw5uIpGksV+k41CmbbzYT0+HNUKuyhBMtKA4kDSEpVmFQYXtA+xSlQ4p+HE9lxMVrROpP7vqyc+YydJTnfrjYQUvG/OqRd4mgM53MN4VZAJIQrKGRHbbiQoEubVxo3QPdOy4yLbay3thVZpl7Igu3oEcUar9BrQ/CstyDRpWMZpNqtNmxQ0Mg6JZU4o00SSd+2txAwV3mmio/e9cpb4vYKZaUyZWP/dscO/ttHOw4PzFEFJClDVo8HkRgHXhr7xCEpNvvXhe2PPxGBtWIUB5tMTyXvaiEcXK8LTgOgFHnsyTKj9cpVJidBj2VVRr2QnGX05zpFB0dg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=i2L8UHzo9jIbIp7yo78EG69E06vu7lUql8l5qjadTa4=;
 b=MNr/HGY+vhkIyOiwBiL5SJRNr+uln1EqfoA5FKpF00GETpeIqPySrkCZ1kGwnd5ShYcMtNay6Kj+KhKRnNbliOwOladEzCPnWd9U5nDH7OrSA5LXlT/lbs+a394TQpsLbVqGlhIX7ZeU3mU3HnNvMNyg0O+WGpjh7GqMOBo0SU9kHO7pKwmJqDgRG1uXbXv0Vv1NxLlC/ccSDcMo14cWFpzvVzrdszO50Fri9zcMwk1pJjmINwa164N87nqGxsFEuBjNRlnoU/nS0dCfvrctt7HA8yBr7IBNllYYn9ACG4aTIi8M8VyQQNbLtbSrlQyMW0+F8Sdm95JFfnUBn+MTZw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=i2L8UHzo9jIbIp7yo78EG69E06vu7lUql8l5qjadTa4=;
 b=pOm8BEsycH+6l+5/TkDxEZ63Q+zCAtzWVFxhSlQYY/NNCsP3GcSP0CdPQUUNu65K9xTuL867jdASwh77RvX6MnxOTAvQ/7599OG1KQZMIVys4iVhXORIs+TdTiNCDjoSSYgvOhcBE24XtQ2R+z1b4W13xR4F7gc0qobRn+aSdjY=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by SA1PR10MB6293.namprd10.prod.outlook.com (2603:10b6:806:250::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9228.16; Mon, 20 Oct
 2025 14:51:02 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b%5]) with mapi id 15.20.9228.016; Mon, 20 Oct 2025
 14:51:02 +0000
Date: Mon, 20 Oct 2025 16:50:58 +0200
To: Lidong Chen <lidong.chen@oracle.com>
Subject: Re: [PATCH] net/tftp: Fix NULL pointer dereference in
 grub_net_udp_close()
Message-ID: <aPZMUjULakrtMsWd@tomti.i.net-space.pl>
References: <20251017183559.3165194-1-lidong.chen@oracle.com>
Content-Disposition: inline
In-Reply-To: <20251017183559.3165194-1-lidong.chen@oracle.com>
X-ClientProxiedBy: WA2P291CA0026.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1f::22) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|SA1PR10MB6293:EE_
X-MS-Office365-Filtering-Correlation-Id: b7166e9d-4c55-457f-5eef-08de0fe816a6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|376014;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?9eVCUwykkuCeuZSGbHiKWQs8NNq+oP3U7ArZDf4oaiq8ODHIX04wOp9Aew+K?=
 =?us-ascii?Q?nC1w+Qn4Gz/2V9GNbZYHKJ6chRMgyGTCh85VK2cct12kz/HinTvw9nrtW0h8?=
 =?us-ascii?Q?cJikcmuDckbcQXsD6bmMvPqbh04M+lk7S3u0E9ZIluuc3txzp+K17aFFKlW2?=
 =?us-ascii?Q?dSsccxPwHvCbBhCuQKx+xyO35CVTCWGVgibwmtqN0e4XRn8JsXypWKgTuRMR?=
 =?us-ascii?Q?/MFkx79flXSdg5gdwyCkpss7XEFzKfalHaUdbweEl7U+XA6fjpkjiW8tdNfx?=
 =?us-ascii?Q?at7sNZ0cs+Wy3lCRq32WWy7wLMrWjI6gy0M5S0RDKzcxD9FYjO/e4VgNKEnV?=
 =?us-ascii?Q?TkcYyLu2psR23Cppw0rkVE+GM4BLqLFvjumD4uVfbBv++0FgZZrSBWOvFJiA?=
 =?us-ascii?Q?/q8Fd0+BXBpi1nv1DfDME126MyLoCcpTiOIJK2wz01Kblj/iOUi5T1on3H1j?=
 =?us-ascii?Q?YXTPEjDZcjge+GRgXvGxUArdoSNbDlE7kbF3Rc/Zn8JGJMb+IxOT19D4G9Jk?=
 =?us-ascii?Q?AWyd7RSLNpQD12ITKc5pz8YJfI9bRLK4cvK3nw5yHI9T71bnuJ9MbwBogoKO?=
 =?us-ascii?Q?jFX7QQVqT8bbsoAOrdCV18q/nNbvYMjrP1nGDe0BOxVkbZOt0bpy56gf30CV?=
 =?us-ascii?Q?fJ4CJtNnpbw9QMB8v292UHIAPYiZHEnCdmuJzX98iCG/GNB97iFVK5UgN+E7?=
 =?us-ascii?Q?a9AQ9XubpdcoQsfqUXHhZPK3KwFfloSr8O/equ8/E7CeSwT3cnrExASyJurq?=
 =?us-ascii?Q?AO478avnSC2tCmoJ0gwZCeDM2YXXWdo4odoTnFfjctdRsudjdHYDw3HEYAm+?=
 =?us-ascii?Q?u9rpHyD80cjfF8pmmJDNghOLpa8s45DBtMBjVY8PZ4AOPUakmki7PySaND+9?=
 =?us-ascii?Q?8MVZEaU0YwZMbnKxID8tnxTNNrtRl3oTPdeDPHnO6sN+PhNtcdTVSB48tuGC?=
 =?us-ascii?Q?vKULqTz0La718OJLzc3WesXNtJCcXrGzury8IwVKuvJfvCZs0Bl/aZoF3e6b?=
 =?us-ascii?Q?LndSMQm4DmyYVePUn4ODku4lkzenSqjmviGM1vDM69XvkgRGzzyFL8vDSZsJ?=
 =?us-ascii?Q?VlpsKVI/mlwqoep0JsLbObuB8cq0Aark30HIJlDYq6j+bGj8ZqfQ8qk8kiq9?=
 =?us-ascii?Q?bWP+gElUnleW8f+gKyhXIEhnaVXTgP8QOdpkTGdWiGDWfk6bjt3Va+o++D5u?=
 =?us-ascii?Q?95v876yzGNeKtwgweQc36OyMrgl2e1rQ/mB2/KgtVb1ufEhZITHzenEH2+MP?=
 =?us-ascii?Q?3HvAWeoA5c3JxE2PjZ1kv/PKTSuinmDFE1yp1khNSTojFOcqmryZRNrg/dQZ?=
 =?us-ascii?Q?yqHmzUdUog60hLtXToUWUNkYqqRA+IZgJ7dfTbz6lTdvDrUVR+pKgUr75Ei3?=
 =?us-ascii?Q?f7VenD+f0LF/i0Wf1ySnzzJBJqbT/ovqYTrgq6AZWjV1M/NfKhypa6xlT2As?=
 =?us-ascii?Q?BLMT8+h4tYSrUWfFnnD4cmWn0ldaeXd9?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?kgQPr6OUvrfRXXtfgD1vD/CG0EzeLu7hJ8zf3Ly8YBcyhjLN9DLF9wGAwKPJ?=
 =?us-ascii?Q?8QzmzHl/utS8DgMkDmJkI/ORmv64EuNVGeWioovNp8fYqWa+yU2Lp21dyhiM?=
 =?us-ascii?Q?4LBq6hxJsA77SsimnyiHyCCg0zCuVIHWCvUeOCMIJVLSfqRMUFqeSX9mwAEL?=
 =?us-ascii?Q?NTkps0w5IT0f0aMMNNrMqjl2CD+BxdpJ2p7aMVBw8fdUm+vbqCRbEqhMhOBa?=
 =?us-ascii?Q?R0ZyAgim7OJqaCTz2rJtv1kCG1Ln3vaogg7skAYLBRu1BbF/zWO2uF8YEKmi?=
 =?us-ascii?Q?RoaCQr0vycpCXqHC2On3mr0AR+mS4nc/Rwl2G7NSTqYVc3ewqAMQLcXw1c6C?=
 =?us-ascii?Q?xrSOUe+COhABJVEWE2S2BxBXyDNVFE0jty6Dri0x3q4guuWjs+DASqJ3x+3R?=
 =?us-ascii?Q?O7iFpOYm5lC5PXFJPqwXIe3y/7KYxh3PZlmOVQSootX3c5KweQsLYyidlwt6?=
 =?us-ascii?Q?KFhiUtqoAny8zMOesq9Lrh84WxO9NzMW/M70qqKywpEFK1sSDlwssFTPwhGK?=
 =?us-ascii?Q?LqyPqBIs1/gStfugzAimcqpymLM+bn8b0jSNRXcG6cyqq9yd2+AbFrgWlsZP?=
 =?us-ascii?Q?PA7YhsZh8ICi8nOtcJKrISr3oXi3crrnmwlyaSol3PKLClPid1IW9vDUXYwl?=
 =?us-ascii?Q?UH6XNxsXSXPezBgaTV3v5HFRLhrHobS/EovtcNwYAP1OptC3u0fP+znXm3yJ?=
 =?us-ascii?Q?HKvlvupCFUC/mpteuxCFPsXhv0xIANEsNVFVU80mOR0dWOQQePQejtPximDx?=
 =?us-ascii?Q?cqkcm4lyrgr/LFPFzclQ3fB6Y8EQXqRAaDosv2ZjuECoSXxCoxvNAZJQvaUm?=
 =?us-ascii?Q?Eit8DSicaaJKzEnXBcBZuZ+UkVAevWlkDFGzU9QuU9VS4pE68JmBC/jzYgrs?=
 =?us-ascii?Q?D7M1tFvfEByJU33QQjVlaVrUcfkk3JueRGVs1uisp75pWOOCO54s7CUuj9SH?=
 =?us-ascii?Q?xG9oHL8gf2RB1jP3/DTTjgjDt6tkci3G5ir+IhTkhIQrSxQz6i/+3HUMFvJD?=
 =?us-ascii?Q?wmxZLAKP13H7hi3QgRKGRV59BWz1vpKHIH7KaPNXmPa9vX6v1EEUfcNQL4VX?=
 =?us-ascii?Q?meVOYJto0We0rRCuhk9XDSIc55n6znUZVPB01yGbdPGgLZFe2WIq7KzV2+fv?=
 =?us-ascii?Q?7uP8heiBcgYKBTXKZfihvrt8ULKaNl2O0WeLZQn4dd8DDufi9B8Z30yWFLe6?=
 =?us-ascii?Q?RSOWYoXC9ikeMCiV655HbTuCk0bO7ZFyQedmG5ddXsm/25JCj8zxMoMdFH2B?=
 =?us-ascii?Q?74J1PHKnfvZmg2WPWahmHuSVcc5QRss9gtCRozUWqI3xyWuqjiIFlAo1ww2B?=
 =?us-ascii?Q?v21S2V2VegZY9e95TFN8RpXzLuJJA9vIlaEX/fV3SFcnSNCvhFYuKACkRlUl?=
 =?us-ascii?Q?ZvOMOXRrOoc36ifsBW79ZI2sNZyeVvPGGl45wI/CBSQO7hBYujROGAr1VuMN?=
 =?us-ascii?Q?IyCJDaZfi3OjD/Gm1NlJfdWCjIpDGdl6ZjAdUJwz9ISW4RfLX0MMDElZtGoJ?=
 =?us-ascii?Q?ASbC0Y1M6O+Fk5/pdAbgiHi65LVN7hEw4b5A+UJuvi3ehRUdVXlIai73g6cO?=
 =?us-ascii?Q?6UAV9UgS8Zi5z2n02WJiQFfCppYMR84IXLFyt/Kx?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: D/nwcXAFYNxogxaGWjv7YUgxe4odIrxBe1cbxAgWU3UBkRfA/1GdWlyyhiaanuc8Xx6w5L7WWVR4VhaHuflY3xAU4Spx2/1dCxblE8z5JuaYEaPn+iSnSxrojq68e8V7T2LbaRTIMP7v4nNl5vjdqi2DLj5GsQsEVK8oXYT0Ux5vdrSBMIsMUOd9/sMI4U21gWGiobgOCIuOHVHJTPbsY646jPaftjZcPwwkNFOPmRCTVFh/jWx1uI7gyHz0E1uQqxZTSSqUgXWxFkCrjpPoZnyol75LHHQUKlMmsYvupQT/7xDJMzz2i8RpfhJjz1wS8ONe93uOCHhKMytPzqND4bXdrxA1hbKwCAOlOzpwcslElgMEltNxbROSAo1Sj8Sa8EgZU8M4jteVUgxOY+GTZNeQsAOa53M1eXzOCxMKEdRnJmlGdXTcm2NnVsUoEEYIpxwjPeEATyu+Ifex1FPK9Lq3Iu/f87fibMby3nN9CgZr0+bEaINH4O82TTd6wN8S26AtYjikKO8Yp7UzR4T7SuarKsWrrZZv5qJbURdRNRIOj1yV5WwGIwABVFMbAuLLD2L3VC+k0zf8s/TUtIxKPVQO+LvQu3LwQBolRTg6aN0=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b7166e9d-4c55-457f-5eef-08de0fe816a6
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 20 Oct 2025 14:51:02.2467 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5tSC/UgI+gyDHVzWKgA8admeKHhgxy8gYDEX6h+TR7BwA2POnifyyBOXk1B6A1mzfNWenOH33hWe7VXHoY6bHQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR10MB6293
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-10-20_04,2025-10-13_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 suspectscore=0
 mlxlogscore=999 bulkscore=0 malwarescore=0 mlxscore=0 adultscore=0
 phishscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2510020000 definitions=main-2510200123
X-Proofpoint-ORIG-GUID: MV64VweVg9ZfBUUow7hLE0BRi9HFiIju
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMDE4MDAyMyBTYWx0ZWRfX8WoswLkrghHX
 n+CFSMdP2Hf0xZwQAHKgLHaIOsbjJ9+5oOe+68OaMlfgQaBxUSnPLCT9RY5/6mr5KflFensL8O3
 PoH7/nK1jsbagPPQIHIoXFdBstDCrVDK2ERU6xvWMXmf7rBfrbWcIWN9ncUZf5YZc+vwezB4okF
 p1cfg9vO2L/4EXSr7Y1cot4AEDDlNT4QLz7nLPvXKS5K7MkrptsbHztcbtQN2An7NwEr/K9/RCD
 c+wiO+bM2u8eQosJfHCbag06B6TTbDa8tQLztR2wyyHQoSYViC7pa48k2bcAgB09GYTgst9CfXI
 hNAEvhqpDeu9QX4hv9bzna4lUfgjlpWa8KRFUH6/TKEijhszAg7ZptKlZ72pljXPVWFTrteHvJ1
 NeZj5TRcm6EZdrrSel5cW1d3927d9TsMxYxbSeVxif9cEbJ4eiQ=
X-Proofpoint-GUID: MV64VweVg9ZfBUUow7hLE0BRi9HFiIju
X-Authority-Analysis: v=2.4 cv=csaWUl4i c=1 sm=1 tr=0 ts=68f64c59 b=1 cx=c_pps
 a=qoll8+KPOyaMroiJ2sR5sw==:117
 a=qoll8+KPOyaMroiJ2sR5sw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=x6icFKpwvdMA:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=yPCof4ZbAAAA:8 a=lXjSt341R3QGFIrSwz4A:9 a=CjuIK1q_8ugA:10 a=zgiPjhLxNE0A:10
 cc=ntf awl=host:12092
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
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

T24gRnJpLCBPY3QgMTcsIDIwMjUgYXQgMDY6MzU6NTlQTSArMDAwMCwgTGlkb25nIENoZW4gd3Jv
dGU6Cj4gQSBOVUxMIHBvaW50ZXIgZGVyZWZlcmVuY2UgY2FuIG9jY3VyIGluIGdydWJfbmV0X3Vk
cF9jbG9zZShkYXRhLT5zb2NrKQo+IHdoZW4gaGFuZGxpbmcgYSBtYWxmb3JtZWQgVEZUUCBPQUNL
IHBhY2tldC4KPgo+IFRoaXMgaXNzdWUgd2FzIGRpc2NvdmVyZWQgdmlhIGZ1enppbmcuIFdoZW4g
YSBtYWxmb3JtZWQgT0FDSyBwYWNrZXQKPiBjb250YWlucyBhbiBpbnZhbGlkIGZpbGUgc2l6ZSAo
InRzaXplIikgdmFsdWUsIHRmdHBfcmVjZWl2ZSgpIGRldGVjdHMKPiB0aGUgZXJyb3IgYW5kIHNh
dmVzIGl0IHZpYSBncnViX2Vycm9yX3NhdmUgKCZkYXRhLT5zYXZlX2VycikuIExhdGVyLAo+IHRm
dHBfb3BlbigpIHJlc3RvcmVzIHRoaXMgZXJyb3IgYW5kIGNhbGxzIGdydWJfbmV0X3VkcF9jbG9z
ZShkYXRhLT5zb2NrKSwKPiBhc3N1bWluZyB0aGUgc29ja2V0IGlzIHN0aWxsIHZhbGlkLgo+Cj4g
SG93ZXZlciwgdGhlIHNvY2tldCBtYXkgaGF2ZSBhbHJlYWR5IGJlZW4gY2xvc2VkIGFuZCBzZXQg
dG8gTlVMTCBhZnRlcgo+IHByb2Nlc3NpbmcgdGhlIGZpbmFsIGRhdGEgYmxvY2sgaW4gdGZ0cF9y
ZWNlaXZlKCksIGxlYWRpbmcgdG8gYSBOVUxMCj4gcG9pbnRlciBkZXJlZmVyZW5jaW5nIHdoZW4g
YXR0ZW1wdGluZyB0byBjbG9zZSBpdCBhZ2Fpbi4KPgo+IEZpeCBieSBjaGVja2luZyBpZiB0aGUg
c29ja2V0IGlzIG5vbi1OVUxMIGJlZm9yZSBjbG9zaW5nLgo+Cj4gU2lnbmVkLW9mZi1ieTogTGlk
b25nIENoZW4gPGxpZG9uZy5jaGVuQG9yYWNsZS5jb20+CgpSZXZpZXdlZC1ieTogRGFuaWVsIEtp
cGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1
Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dy
dWItZGV2ZWwK
