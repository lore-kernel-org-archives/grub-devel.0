Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DA7A8CF34A9
	for <grub-devel@archiver.kernel.org>; Thu,  3 Oct 2024 14:34:46 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1swMuZ-0001j8-TA; Thu, 03 Oct 2024 10:34:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1swMuU-0001eA-Cs
 for grub-devel@gnu.org; Thu, 03 Oct 2024 10:34:30 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1swMuR-0005Zb-K1
 for grub-devel@gnu.org; Thu, 03 Oct 2024 10:34:29 -0400
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 493EMbQp002960;
 Thu, 3 Oct 2024 14:34:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 date:from:to:cc:subject:message-id:references:content-type
 :in-reply-to:mime-version; s=corp-2023-11-20; bh=09dJqxL9SH2tda7
 nCEG3m/FYhR8DzrNXUWh60PSdiNs=; b=UIzy6/j0Eqz9HTFMkDOGZf9JMo/cmVi
 ADqGt6ElA3YpJ1HqUDrrm93kWan+we26bex0UBDT6x5PLnlahvbQ152JpDir8z2r
 yb4Wdl2NYAJGgGGpq+SQDu1NkJJJ5TUsEm8EepyL5OfKd3tTkVz8BNyUcVElbfDM
 sgLSs6byhDKCS+nQZmCog+wI5ZC0HEW9mQWO01CX20H6TDuBlget9fKHKuS0g9H3
 AAyvoLa/+xAAmIQqg1iQI7XZ7udlJiuE9Dm/Fo7Rhti44ODo7PLH3nUyCnVSMYPS
 o0Z9Inw+TshYFrl+dDCIphzP999ot2NMmSVsAZmyYBUhT1pbW4FUO8A==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 41x9dt4cgh-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 03 Oct 2024 14:34:21 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 493EXWUN017401; Thu, 3 Oct 2024 14:34:20 GMT
Received: from nam04-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam04lp2049.outbound.protection.outlook.com [104.47.73.49])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 41x88a8w5p-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 03 Oct 2024 14:34:20 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QumgUOtabTu/x85bytZ9YJJl2ewTvppj52OWNirFy8lDQ8cwdOkJFLNdK5SS1fhIjy99Md3FzeQ8TpUuIkWyOidm4mn22YeuGOSRwuZc+EgghTpMv/AAUN/tpCQwBiaMG/3ZIgX6H/GQ807YSWOpB339N2+i1v4C3wbkiLhgnuATNuEIj28sAp/4DlYmtvv/bbenEsSdAVj2hF4z0uzU/muoCUhyY+Hx7Tffg2+Lgb8nZ03PA+T8Yr3bcvvd8RTAItyqafnbGi9eflxji9l7pUyPM6R6KJSZGLXPLmLBmwltI/FmoLPI0NcDAo/okSvQN0oXKP3+jU2XcudbcKaLag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=09dJqxL9SH2tda7nCEG3m/FYhR8DzrNXUWh60PSdiNs=;
 b=x52NtWRRnfU7KD/u/J8SjL+x9E5ZEFH8nZqHk9K0YDFJTkp/gTNacxGyAlwlYkZQxIvQPDnPlMSkhtTTu7+YI+632Q4ywVErOtaRxP8wOxoASqAfZiNlKHkY9ZBY1tdVAb+j6OkGY+Mli2VyJK12bvNphZlzLhOEiq7oxGeB+4pDVkmJ6xGC3C8WR8VQh7gASWoWB9T/2xhcLU946wfI+YyVJYKfPAZHOLRz87jrUOR0MHOC/2CnaLUcC1E7pEKQALwdd2+rTyi1lja/PgNWlFlj5pY1sGwlDIL+Oe1TwQG5gOSBX1E6MYc0jkQwZOf16u4q+p251q1EQL/VA65DKw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=09dJqxL9SH2tda7nCEG3m/FYhR8DzrNXUWh60PSdiNs=;
 b=If/NdnzD8YYTOJLcijAXxumXxa8fkLu6jtK+es7NTntwRJx8qvaq6fDIKXhummmg9CQvYt8w/Uct3S6VuzefoHVtv8gvD3QUeu+KhMeYp6b8/dmC/jvaj3VKhL+FNScdAeDzrLDXLcrYWZ55mutlMGWTnmjkGBZZ+5m9Ue2G7q4=
Received: from LV8PR10MB7920.namprd10.prod.outlook.com (2603:10b6:408:1fd::10)
 by DM4PR10MB5920.namprd10.prod.outlook.com (2603:10b6:8:af::5) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.8026.18; Thu, 3 Oct 2024 14:34:15 +0000
Received: from LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::c7d2:7ee3:c9c8:296e]) by LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::c7d2:7ee3:c9c8:296e%4]) with mapi id 15.20.8026.016; Thu, 3 Oct 2024
 14:34:15 +0000
Date: Thu, 3 Oct 2024 16:34:11 +0200
To: Sergii Dmytruk <sergii.dmytruk@3mdeb.com>
Subject: Re: [PATCH v3 3/8] i386/msr: Extract and improve MSR support
 detection code
Message-ID: <Zv6rY/cDszezRqzU@tomti.i.net-space.pl>
References: <cover.1727025231.git.sergii.dmytruk@3mdeb.com>
 <95a3df1bf91a32c3852c7cd6aec5aeb14b1b321e.1727025231.git.sergii.dmytruk@3mdeb.com>
Content-Disposition: inline
In-Reply-To: <95a3df1bf91a32c3852c7cd6aec5aeb14b1b321e.1727025231.git.sergii.dmytruk@3mdeb.com>
X-ClientProxiedBy: WA0P291CA0012.POLP291.PROD.OUTLOOK.COM (2603:10a6:1d0:1::7)
 To LV8PR10MB7920.namprd10.prod.outlook.com
 (2603:10b6:408:1fd::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR10MB7920:EE_|DM4PR10MB5920:EE_
X-MS-Office365-Filtering-Correlation-Id: 2d98d7cd-cbd5-4895-c15c-08dce3b874f6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?xscM72OSot/sdK0rpkBJrqiK4yUfXcnNAqp4f/ZmR3xFAjDOVG/Obuc0MBTl?=
 =?us-ascii?Q?OGXjOjk7c1pskEVsFPRSgZ6lVN8RiMw/miWxhwlCDL0pqs8rwet+R2nSwcik?=
 =?us-ascii?Q?OPho9gynCn8ZT2WEoD9j2MJ227Xdd7B67R/7/6RVE6L54ilGTG5YOAcsVKzm?=
 =?us-ascii?Q?VYhi7veHwmZLGQIQBq7ruF/LWCQmdanoBvznseu6GjT2BZJidLFCY7kILTVN?=
 =?us-ascii?Q?l5vpnt7lYOYTcGh7XC+TTPWMvL3P3Fz5XVVXDFf0b2lOGmwVfMN+CL30bVWu?=
 =?us-ascii?Q?rPsteLQVDYqYL4e7E2o1rLYKWV5xTjDL5hn+unUkVsBWlQ+w8llNXDVRVev8?=
 =?us-ascii?Q?DPbtblnIy5G4bK6K7JtyWRMdDHwoR1pT138Syc/G2oNlo2+JiyHLiOuOAdHc?=
 =?us-ascii?Q?fqbYHRySNstd91ZPB1RMNw6HNZLj96ArhEUbPojcdJ1c+6YD0gmf8pnGQVW3?=
 =?us-ascii?Q?+bF3pE33bWvvDX3S3jPS+JL4pN/nD1TlA50svdkWXvVNzJYypi2Zo0GfIsuI?=
 =?us-ascii?Q?OccIfDfKD6+ePEIdMCfsvki1683za2vPpQm3ZU2QNK2dk83M7+25hocm61WH?=
 =?us-ascii?Q?sqa7ZDoytevbM6LcpMhnbXTQwNw0chhyy+1O/B1JAYsWeoLLSXPCGK4D6Dze?=
 =?us-ascii?Q?Wa7q8t3i6gNIWPMcohyEsdtPo/iuucVtZ9hiRLLjpRu0RyB12v6rwdFS3pyw?=
 =?us-ascii?Q?S/Zv4hZJaOr5atndwmacac9XCoKEEDFjvX5X38Ma2QeiUAVxI85Fje138s+S?=
 =?us-ascii?Q?zZjtDBvYqvQOjZZN1Herm8G3ZUuoVhQrZKd+PvT4dEfV/4SkURNCp9QiHb/T?=
 =?us-ascii?Q?z3m3dTCMaIRKjXtJOu1it+rzE3RI8fgmI/ABCKCZRuAJ7PSSZDWjfmnsBc3v?=
 =?us-ascii?Q?0Lle/5Ai5MYFGYpt/2VQ6S2gic5B+KSJtfUwmpRavIctde5Sc/NBmbdxU+ef?=
 =?us-ascii?Q?7mBU9r2A67Zl0PPuiWH6CyQag64NpBshCDsMKIn9QwHeiYOsGuIPrt2uKr2e?=
 =?us-ascii?Q?Z/ixdWO5CCB+PrcC1LgfwxYmt9YB6WDT0YTQzM2rjhWiBnnRtap3QVza4Ul4?=
 =?us-ascii?Q?aqOYesjd0T+25lB6/9yrIUs9yvGub//eE38mwJP6FVfQ0ktUaO3gYAy1Kx/m?=
 =?us-ascii?Q?isVre3IuicQXlDMxXQEfblpj5lLMn3ljLUkf4FeQozc2qLeykEkCc2gROSd0?=
 =?us-ascii?Q?gOP8Xgzy2XUuneh/KPUHP2Gbc6PrcNkS7p/7vFUDn2X1ZeaAOvU8si3re+/r?=
 =?us-ascii?Q?QDJOdQghfw6hputkzNLVVqmOHDyklhisFni+MlTqsQ=3D=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8PR10MB7920.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?uYb4JxdvR0vblcGIeYIWaAcLWBJApcQphRzK8ko5MWZei/M6oXIDuV9XrtxG?=
 =?us-ascii?Q?czJrJMjCKCO6ofHteXWlIf6UaJKYO9iBOuKcVibpEhMVnW7qPINv6InD7/8m?=
 =?us-ascii?Q?VQS24ksP72jbR1s3ctuvKieDD5dUjjQF49WwVH+gZkMv+M0MIhd90tOqllM5?=
 =?us-ascii?Q?B+B3rWST9IiS7E1QACOGk0g6Lt+m6RN+/tcgyAR98bPxXMXl52bh+4oQlETp?=
 =?us-ascii?Q?U3cWxawcU+LJYgCn4zAfrcSmdJCKkaQd6h++2lr9m+7Gi5uTyX5oSSVm+U1l?=
 =?us-ascii?Q?BR7FNc28aTIOcecqBjtTgtscIHlaX2EldESHVav8jzWg46WH9xj8PU96zLgz?=
 =?us-ascii?Q?qg7Wk85ZcmxsCdeUB7RbWh1ozfoNXMt2c8kKKoBuCy8mCaapZUWcixYAcUSG?=
 =?us-ascii?Q?aV0eRgXsf9rVTZ0hN4aJITaQBRYd1y4eIEu2EVgiuYI0xiASS2Ii9LPYb//9?=
 =?us-ascii?Q?gkjaKqlF1dgJ6rMhHcL1A3NV8jQpYZkgbsoywOjYawXDTzEOaLAc8YrYstXV?=
 =?us-ascii?Q?gAuseDaZ3lDebSNbtHSbP9XGp4RBTMYwuu5tbZhHheQqkfZPb1fvFvuPrgSJ?=
 =?us-ascii?Q?WSD8999KWh2jXO2ns+u5Nb9zLlSJF+RJkJhRxwqXclUZsqtYTMAEnvdLjnJp?=
 =?us-ascii?Q?8JFSA1TKEX/0aqz7rEeqKpZjqs+w48m5llaclYt+CDq23rrEel8iIdcSUoNA?=
 =?us-ascii?Q?JHzJHpdxDzlE8WHZbL1PHWceTuyEcO8EYh5PrUAsz6V7ueLFomjC+ZlmJwTM?=
 =?us-ascii?Q?IJT20c8MuEv/mtDRKJIkW2hJdS89mZ2KFqTu3hhP4Yme3kPVWiNrrZbfhpmb?=
 =?us-ascii?Q?F3n1RPm37LyxlOKHsgJDb8IHozF+1Cyx4gG8n/mRCwkhj+TStqrzhWrhYUvt?=
 =?us-ascii?Q?lOwKL2foYERX2Bf/Mm2UJ4/vSbqif087sCjdbUc1wS2XltcsVIk2udygqYKn?=
 =?us-ascii?Q?aOEwSfCVQ6+LOb4e7sMPuLeaELLzUxCN3IcnNS9hPLV7cNeWeSlp+ppekcXj?=
 =?us-ascii?Q?Y1JpYy89N+8IVggmwahl/wXV67dYH+0AwahUK2SVBW5nhaa3QJVK654VbYKI?=
 =?us-ascii?Q?IkmJwvUZP3ee0rnwaa2kw+1pAx1LdTAEiGduh4ePxzhlts20/HEtVa2ChaUE?=
 =?us-ascii?Q?ZYbKzSGbnxFVCf2RU5OKjvDQ3XOwxht14sCh8tFkhtR4oYC7b8xITTwQfUT0?=
 =?us-ascii?Q?IALixK+ehZWVOKiig4I+cpf2w11+/unv3I5Gvh7oVctrqluLu/GbtjV6HPVY?=
 =?us-ascii?Q?PVKGTisuU4vbD/YAvUJoe/Bfo8tFbOAAdgg/fA/gfHPp+ftsgNIStlxYpfnQ?=
 =?us-ascii?Q?LgeYS6nx6qZprnKUlqsrhUn/TWPxaASIocZsiOiwtMKIGnGT4MVS9iMtIo/I?=
 =?us-ascii?Q?2Ehm90wBWg73gLgc0Tg6dJzXTIaapNGKfktj3SPLNnff2V8KtRSqkn67Kise?=
 =?us-ascii?Q?M2RPe/ed3mcLAC5rT09Jkh46cNbNSOVnWxoXI4kOt0c4jHJ3u6WpLKOuFBnm?=
 =?us-ascii?Q?2/ux4ocAZI4WQYe/d5kvJUQIY6oLLzCfVsQ0v0KSwUwv51/ffT637GA4kVgd?=
 =?us-ascii?Q?3ri+pCLmZoEe/oGj+1FOz+U4U5XtvAb+nFE2SGTG?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: a81Aznzi1I+NF6vaXdlGNvQ3vqkNZRjdLc8VcvLxdqfG0MWUY5hAm6NMZqfTYVGnqweFiATaNkAsbLF6iOHtyjFeGs7K98vkaklJqVUvQ8zrADBmUxFFgaDAo3IoLDYUy8s49CrOwUpO5RctPSaUG8mfNVo9qexwOQ+D+7DEb8GDnPtrrDuBs/Bwy87PwbaLNRhSmMwBoj4IbdyDLS4ND4mh0qKW71iVQEBDOKE5swM9Pj+8d1uNfz9OYAzKwolk0h80sM2/Q4MowlZCn3PmgqjY4r/6sn7Ty99wffPPkFcxcmDwl7e+Jv6WlNexEdEVx3HU/KYEuwcRq6zo+tg7kHKRwMyRSu/fcp3va/fd1y/h7KU3wUR32HamjqcLg2wsZwFVqdpvdYSu3mwPIylkflpNlFY4r8u5HQMkReGNkPe+E6DgZXjCRr9SlJlw75ETswqDotRSVsViCSBqbJc59eV/VZuFe0goRj+lJTnGz7AX2ILe/nVcoidFNawkG/COcAEjsBOXIRc19t17FVbVbI8lcVA2ssx80ZSlEsnJyRUP/anTckcZvtWw5FhTedPPvIfLho2/HnbCMmsxHXDrQFrcT6YuMgdsM4cW5yjhDvY=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2d98d7cd-cbd5-4895-c15c-08dce3b874f6
X-MS-Exchange-CrossTenant-AuthSource: LV8PR10MB7920.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Oct 2024 14:34:15.6493 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: bztmzHjjVXHyDI8LYik/EUkdA2IdHb0XAdYItGF4PR59z9RFnOvDs6aTrG/LEXzI9SWyfNkf67XPKUtvx8eJgA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR10MB5920
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.62.30
 definitions=2024-10-03_06,2024-10-03_01,2024-09-30_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 spamscore=0 suspectscore=0
 bulkscore=0 malwarescore=0 mlxscore=0 mlxlogscore=999 adultscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2408220000
 definitions=main-2410030106
X-Proofpoint-GUID: ntIjv0WC40Go7fxLAAeW96f_JuZD1dVx
X-Proofpoint-ORIG-GUID: ntIjv0WC40Go7fxLAAeW96f_JuZD1dVx
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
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

T24gU3VuLCBTZXAgMjIsIDIwMjQgYXQgMDg6MTc6NDlQTSArMDMwMCwgU2VyZ2lpIERteXRydWsg
d3JvdGU6Cj4gRnJvbTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KPgo+
IEN1cnJlbnRseSByZG1zciBhbmQgd3Jtc3IgY29tbWFuZHMgaGF2ZSBvd24gTVNSIHN1cHBvcnQg
ZGV0ZWN0aW9uIGNvZGUuCj4gVGhpcyBjb2RlIGlzIHRoZSBzYW1lLiBTbywgaXQgaXMgZHVwbGlj
YXRlZC4gQWRkaXRpb25hbGx5LCB0aGlzIGNvZGUKPiBjYW5ub3QgYmUgcmV1c2VkIGJ5IG90aGVy
cy4gSGVuY2UsIGV4dHJhY3QgdGhpcyBjb2RlIHRvIGEgZnVuY3Rpb24gYW5kCj4gbWFrZSBpdCBw
dWJsaWMuIEJ5IHRoZSB3YXksIGltcHJvdmUgYSBjb2RlIGEgYml0Lgo+Cj4gQWRkaXRpb25hbGx5
LCB1c2UgR1JVQl9FUlJfQkFEX0RFVklDRSBpbnN0ZWFkIG9mIEdSVUJfRVJSX0JVRyB0byBzaWdu
YWwKPiBhbiBlcnJvciBiZWNhdXNlIGVycm9ycyBlbmNvdW50ZXJlZCBieSB0aGlzIG5ldyByb3V0
aW5lIGFyZSBub3QgYnVncy4KPgo+IFNpZ25lZC1vZmYtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVs
LmtpcGVyQG9yYWNsZS5jb20+Cj4gU2lnbmVkLW9mZi1ieTogU2VyZ2lpIERteXRydWsgPHNlcmdp
aS5kbXl0cnVrQDNtZGViLmNvbT4KPiBSZXZpZXdlZC1ieTogUm9zcyBQaGlsaXBzb24gPHJvc3Mu
cGhpbGlwc29uQG9yYWNsZS5jb20+CgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwu
a2lwZXJAb3JhY2xlLmNvbT4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUu
b3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
