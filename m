Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4D063C7115B
	for <grub-devel@archiver.kernel.org>; Mon, 23 Jun 2025 17:16:44 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uTkm5-0003Sq-RD; Mon, 23 Jun 2025 13:16:06 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uTkm2-0003Ri-DP
 for grub-devel@gnu.org; Mon, 23 Jun 2025 13:16:02 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uTklw-00052N-Rf
 for grub-devel@gnu.org; Mon, 23 Jun 2025 13:16:00 -0400
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 55NGXZL2013274
 for <grub-devel@gnu.org>; Mon, 23 Jun 2025 17:15:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2025-04-25; bh=WhFqVCxBqY5vUyVETc
 F3vbRDeCoXC465J/FKtJp3KiU=; b=R7LYZUjtSR4YJXxN7oWiyyjIO0HU8pz/c0
 TLyE2bDQkQ4il5HR2Su5r1YLmNex8EOyyadZg1hYGWII/GAQG9eh3lZx/72Bzmsi
 +45vOTfCVSdEvA2MgZymZSl8Nn8cKVwnWHxIFr+NPV6JlX49PcPPIaI9ODLQ1Mn0
 m7Oax34Cr6g2SGwFnTlNS/OMGlRVm+WaZuv9WRvMr60l34n50gxnq1n/5QOdJvki
 kfK3TZNCa/SJIQ0IzhY3X5iFrD+QcbSHNIDLmTDb1OI01QBr1hxIVFI7eYItqJjl
 7ia14hCkd44isRjA9OcTN9o4E3bhfJJU4IB7d8JXFfq1YZpKQpCg==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 47egt1a3ky-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Mon, 23 Jun 2025 17:15:50 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 55NGltm2025285
 for <grub-devel@gnu.org>; Mon, 23 Jun 2025 17:15:48 GMT
Received: from nam04-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam04on2056.outbound.protection.outlook.com [40.107.100.56])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 47ehvv44rr-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Mon, 23 Jun 2025 17:15:48 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=b3zpecoR4oTHittDOzNeqPWILmHSmAapwFem7f9tg0QCiWuXrtvM8UH6r795GsEi4Up+BeF8iz+6TrE5DgNqGTEaxVY1220UNmQanlIsub+sZlv7DX/b1jhM5DcTKZbz0BBPyjCpXdL50/kPiIiSzuX8TMpUzuzbwBIQwBbCSEtSqjfSTQxXGvh18tCz+dUQhugfJETcn3cJ6sIEPOxtzKi/tAlLI0PVBdG7irKZrtwT7OITesQJFfQ4UI4pV3C/B3fB+lex0+bSHz6WhGzpwLxJ8mdPFzXGHzlOv8Irn2IbVq9AJ8gIHotEt+3v+GofRnjYvpzGb8O9inbIiGqokQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WhFqVCxBqY5vUyVETcF3vbRDeCoXC465J/FKtJp3KiU=;
 b=ZGbvLWzgHLNewoJdmXuI5H22FRqi1zzlF1VKyswsX9CNmeSLnO2AAGz/mnePtLexjCTLQtZR2JveTVKP5U3u4PK11QxHJ/Kw/6gcE+lsMFH8Kma99cbal+r1od8tda++VvsLAhyf2BMNKp+i84ErxVSlGVYEMRU4oczJU3pK8eTO3K1UxAKl6RLlnIZWl8moCqA0VKb34Lt0iU0xWiK6NVL9AJX9kc7B0QQxgnDNVrG2c9zLLY9ydxesxiKYh0zDDPYg8ec3CHjlVr58cUvUo9yVbjI6vyz03GgYOIizfEa4agoAUuByZK9Wi9+SQsEDzMwaI4rCiHfOhURYBZC9fw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WhFqVCxBqY5vUyVETcF3vbRDeCoXC465J/FKtJp3KiU=;
 b=G4FLOJAtEbLFXFB6iNv9i6xKBZJyxp7HN7hTAdWPo3jfdPw8iYDtjmRwUMQLQ2YY3J8bL4zeF6w49LsNTU5ooxO0nWWBWQCZlZqYtp0ZMCWPNrTQUXj0PGbxFBF7qtpZd/NNlT6C+DgOaZbiafRehaoFYR1lYua+kvLZ0JBbGjs=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by DM4PR10MB6040.namprd10.prod.outlook.com (2603:10b6:8:b9::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8857.28; Mon, 23 Jun
 2025 17:15:45 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b%5]) with mapi id 15.20.8857.026; Mon, 23 Jun 2025
 17:15:45 +0000
Date: Mon, 23 Jun 2025 19:15:41 +0200
To: Lidong Chen <lidong.chen@oracle.com>
Subject: Re: [PATCH 1/2] gnulib: Bring back the fix for resolving unused
 variable
Message-ID: <aFmLvaIePhu4+sLo@tomti.i.net-space.pl>
References: <20250618191215.735283-1-lidong.chen@oracle.com>
Content-Disposition: inline
In-Reply-To: <20250618191215.735283-1-lidong.chen@oracle.com>
X-ClientProxiedBy: WA2P291CA0042.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1f::14) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|DM4PR10MB6040:EE_
X-MS-Office365-Filtering-Correlation-Id: e114eadb-8fd2-4158-ab00-08ddb2799753
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|366016;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?q6T4XZC0I7iLmtRBKztQrefourTnVvQhjJaO8t5AisruY1dmBm6K2AVfE2r1?=
 =?us-ascii?Q?ByiavM1Lq47HvZ2JkAVsZCD41iLuULii0t6o6lvCzQ7+HYrKGT7BiNVLTV0F?=
 =?us-ascii?Q?vwNmTiyJcjhchaB4hEO7f9vF9n9L5tNPmETyHImaUuHRSc6mLQXwOrl5Wj5I?=
 =?us-ascii?Q?aZaTqdGOkwh1VzjFUcRx6NqWXMONq+PDFnNANWEOQ87XzKbiTa2Ngv8i/RjR?=
 =?us-ascii?Q?6q6+Ryo+pASZ3vKGvOvq0lYzW9ILnKadTI+I9EUcQ9x5nBAh6/ZJM4GDhuz/?=
 =?us-ascii?Q?zZ2tBiULQmdRUSJyqApCzWZGNOxdzeUqpeG2xcqWkACOpZDPuuYkbcy7+8KY?=
 =?us-ascii?Q?Ke6tMFlBr38ni7a09cUK+s/lH60ODx7cr5QpeZWCOAnpZ2K7bQd5vV5OsRUB?=
 =?us-ascii?Q?gD2k3yescAZnHfEqrw0ob/ydtVjdkW2blgmv+XvC74+sheAxcIoJBT/2y8x+?=
 =?us-ascii?Q?CUsA1Udkv9iVQT0v4UIxjk2b2Su/x2o+mw2O+d6QperEsvii3VxNLqfyZtLc?=
 =?us-ascii?Q?s/WzUMt3kyO47UTopIF5u1zccCj3cNgbr9FY9jCNyoHj+68w4i/qjHfAjH6i?=
 =?us-ascii?Q?zkVQNR8NynH3dn60uqLZosUlaOsGNkuEgX25WAQHuyXMUrrAVo07lFF/UKCo?=
 =?us-ascii?Q?PPmluOc+KwENp04B/Y2sGqMivO+1OsU0+ooR6K2a+1MlVmip1Q+7xqh1hNaW?=
 =?us-ascii?Q?DJHB5A1n7UXnCWVl6x8OSmg/666FCJl+gnLNCxvFgrOljY+qRvPgwzvGJAFA?=
 =?us-ascii?Q?+kE2sfGpdUOZ7cjZyI2dIntDH/H1zgsfx/GHPGzDsAbMEFYv7ShAHvYorLZJ?=
 =?us-ascii?Q?tVF8cXCKX8zxXbVOpRYBOxDJcKbZlPLnnuYmfhTf+nkvAsE17c5x0k7azCCF?=
 =?us-ascii?Q?4hG4KKMkGYMhKUCsFi9AlQICCrEZlUw8eYRq3kTD3GMTzrmCsaq3FV8raBIj?=
 =?us-ascii?Q?jr5Gp13U4BLSws0YmCWx7YjR1Lk/7YEY0MfgWSznt7vY5mg+6czXdQoHfpfq?=
 =?us-ascii?Q?zbHxcnkBOeC9fJTmSeC3+aKraITOrasJIZe3XQQpsklX0T6apQBAUKHDGHBn?=
 =?us-ascii?Q?y+v1+LMqLze6V36/qQ/nAHR7V6SdmESOxOStkqHhufl++/nGmrL9kL5hHaoR?=
 =?us-ascii?Q?MZj6be12SGFwPvQs1BQnqRrEQRftf6ei2E5n9xQNlklvusjCrqtcPVzDhnQr?=
 =?us-ascii?Q?P8TwczRyMAY9skEdSAYlVWyQLS6BNQ/MuIuZ11aYxUI8O8LvMdgU11/MWgQW?=
 =?us-ascii?Q?MYQpcElrL+yf2f8XKir/r+EdYpQP/lIshNyPiGcQqg/KvORuNkgzlXOwIOMw?=
 =?us-ascii?Q?1OwBwlwg3F/qQUZS1kPNoLbJtW3/+wk5hseVFuMAuoY9WTtPxSePi4tgEmY7?=
 =?us-ascii?Q?h4qCnNgUQ/6akNcMT86EE1mQkK/ovygZ5xcIkDtdsxzOM61S2XvDjYT4TvCr?=
 =?us-ascii?Q?qFlZRQNwwXo=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?FY98pEbs782lIFLp9IW4VC97erL8m/sF4vmL0GJ85UYdwhAY3xrfNB8kIPYL?=
 =?us-ascii?Q?ExM6F4Ik4Qf6TzeksMoyaT0rzjuCtA1kNTPetKjDx5AxLP8PVeiLkMc1V86i?=
 =?us-ascii?Q?GRWWJHi7z64IK8V/W6aFs5LwTOTSS3JavFt2e3x0K6MwFkuWSmKFOeJFMhWd?=
 =?us-ascii?Q?R79I01ImnKlSYqUNKFLPvW4m12BBaGRsMnv+rPuFxezARC849e5dN6onlcP9?=
 =?us-ascii?Q?53rcqKly+aJC+1rogROYS0Jdz0gahFMJRMAz/drkAJMbsqpajZbGvrLUsVYR?=
 =?us-ascii?Q?tSdOZ2JxWe8lJI2/hxhUo6XFLU9cYCuLJMaCS++dpBx1SPuACkCVwFsmEi5L?=
 =?us-ascii?Q?PShB4CEIy00jB8n9DSJs5Wy/OAE022gAFuE/enMBJiL6lXSehootbJlc+elW?=
 =?us-ascii?Q?IUmvraD6QylBwQTbWp9v8EHnZAqw6lL3U+fsAwXVeV7NL9FkANuZx/JuDbv8?=
 =?us-ascii?Q?VI52L/tRRwvp9VbuPGfs9Ufr2oC32XNX0WeRh5EUr/dEOFpPYye96qkf2fYM?=
 =?us-ascii?Q?bSygQhwok5eC38YgAqdUTTSSFSsi/mQpI+kv3ZfY3sHV5hxgzIDd0Qr84wQD?=
 =?us-ascii?Q?1zeefvlfT6vfKI5ADVD59NasASqs6ZULJC6gzreYlw75xUm6PKb96vdYV+yu?=
 =?us-ascii?Q?86oLMxl53dYOV9P+IpyOeu0cFBAXFiiA22sEgexH4EIm+p54EPX8OTcWShMD?=
 =?us-ascii?Q?DgzjD7CPJZgz40Qsn6IyPnxFV1yyiYJo/rdtMJ0owOd7a3Np4LPaUBmiDa0j?=
 =?us-ascii?Q?9Wgu0reLKBxa9/1E6S+egSuAiJL6KY25qjN5q8p0vtqMDQ4AK7FYeRa/IQcj?=
 =?us-ascii?Q?/vXAK7jEg5rZ5x07Xol0JXU2wj5NLXHXeMDt4HyZ56WFv5LuWII7PkJPwgkQ?=
 =?us-ascii?Q?g5HWQmqY8hdERlzhL0Q19/oTfjA5WuO7Bo679flywSsxJOJ1gIM+jTYLZJME?=
 =?us-ascii?Q?gg1awCLZlTZd5Qs14A5pIjbSLWQVq0/4i1Zw65MAKdXvvM5i8icO2F8P6Cg7?=
 =?us-ascii?Q?jixV5NAjYHon741HVX+aqialGhRNxtWrayiTx2Qlr2Qq/kBtDX87O0pnIqof?=
 =?us-ascii?Q?kWUIN2O0p1kcHvB4wqxZXjI+Ma6v1Y3DoRG2AUEPj3FWu/SxqAaMzgjU59dr?=
 =?us-ascii?Q?j6fz2GH2q24eT91KAmJHxQ9JlHIcf89TQV7KAjrFgobb2876wquREoSm5qVl?=
 =?us-ascii?Q?wk9e4zbJSQgHzCV6OaRkKW/4FUx/enrGWQERrKTMlA0VMmP4L7BkkuWDzL4G?=
 =?us-ascii?Q?eZx3VlSFfcumUlOmIy1Tt5qfm9ICOSDDbI5Y8cZEMV2R2kpnzp0mdLmQtk7u?=
 =?us-ascii?Q?myZuCnTM2+0RlN9e6bf1Q/uByLAbbJ3jxAOGBcGpG8zlKdKBceZDe55ZSA1s?=
 =?us-ascii?Q?a5UcGDGpePbU0qRrQH8G9yEoriobezM82J5sfaHoVs5u1Hm6mHaFuFzCiZNR?=
 =?us-ascii?Q?WjNei99DQhB1L5RpHJ0tWbJkxyw9XPisXN9hJ/o4bkJC9qXW+FelMIpAI99P?=
 =?us-ascii?Q?hE6awCFcJWdhDk38pnqkNUDrXLLe6omT8KlFebGI+fM/XoKWChmTJ4osobcF?=
 =?us-ascii?Q?NGNBQ8at8101w1jowPnjFj0mjeLl0vrUHqHL1em3?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: 40E4Fynm2qYBTdzYwavha2YUIELmfojQmwNQ9ER8rxVadKIGU8G3M8PsMdEKP0eLv/xYM+bxRa70mOduzfqDM9yKet/RI2mf2Cb4JlBc1EH+I+X53rsQ2e37EALBr61VWX9GIvvA50eEyLGCs7bVO7rMriwLpVe/fP4oZae1sHz6eYfxWTExhd5/5Tc/xTLhDEvXrEkdH5GEHZd9VxPQwTuFCb6fXDtUEO50qumCHobvEDQH1R2VNil2nsDO64PtV20fKAVuEDnmgVwU7D1VJuhpyXt4iluMon7rhq/gEIieIcsOGIBqwGXLfxq34+GaGF0svuZ/g4j2IREBsdcqGAVftoiMkg6ueMNGMq+i2qTAhjty3CZ9WMLoFWOaWrTNRwfbOjALIl/ldvnG9lVyM/aiWRPO4DRoVRPAGZvTYNCb2TG6yCkBXnBCXwj1WAvKbwEy8dsQirXiL4lq4rCjTrMQoxsZeQ74eVNsZwUTWJjpz4lxxzIM1LvWzeEhnSSOTxgsnNYBZtReVSNWCcxgP+G6nIO6CfS1+HsIM10IC5csqnY2vM5r8vuusji5SAgBo11gBMs/xq0eGtH5jGiCYHg/sZHOuok3F/R/NEUf9tQ=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e114eadb-8fd2-4158-ab00-08ddb2799753
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Jun 2025 17:15:45.7943 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: g6wVC+7z0A8gj5SvD40yLy54vky+Jm+Vq5RqaUxfmrKyepzcvntXKDeR6JorTMvGdn9+8+ExuGV3dgURqlCdbQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR10MB6040
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.7,FMLib:17.12.80.40
 definitions=2025-06-23_04,2025-06-23_07,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 bulkscore=0 spamscore=0
 phishscore=0 adultscore=0 malwarescore=0 suspectscore=0 mlxlogscore=999
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2505160000
 definitions=main-2506230106
X-Proofpoint-GUID: ZB-A45oqyeby0AWMUFCfGlW-4INbR6Zx
X-Proofpoint-ORIG-GUID: ZB-A45oqyeby0AWMUFCfGlW-4INbR6Zx
X-Authority-Analysis: v=2.4 cv=cpebk04i c=1 sm=1 tr=0 ts=68598bc6 b=1 cx=c_pps
 a=e1sVV491RgrpLwSTMOnk8w==:117 a=e1sVV491RgrpLwSTMOnk8w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=wKuvFiaSGQ0qltdbU6+NXLB8nM8=:19
 a=Ol13hO9ccFRV9qXi2t6ftBPywas=:19 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=6IFa9wvqVegA:10 a=GoEa3M9JfhUA:10 a=yPCof4ZbAAAA:8 a=6f6Bn_L4-WqoH58u-VAA:9
 a=CjuIK1q_8ugA:10 cc=ntf awl=host:14714
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNjIzMDEwNSBTYWx0ZWRfXyq2P2Eb/4a4T
 vuUMxrmWkjUpPDNZUsxIZVJQYBzivC8D8FmWqamdz0ib8hdRXMDAQPeUZACYjvvo89jnaU/mr+p
 /jY0MB4aR+GYIbtsWR7GebCIXZZIG0WO4Czk05L9uFttRMI1TTMfLH9fehajv29mYmsQTiKqKKi
 mEWXNlold+lSzMWczvNZ/rCWhQN5RQ2Fql8SMax5bwDyjJZ9P7KGUB7v1WoV8G1Xus88KCe/epM
 k1JKFXuzBq5o7xOPrP4MjyD5FuehOQVb2lkWrXMOX6jEH66WSQDOpwcBJU50Ybv1X4FEU2zGcAi
 g/Kz5RIssgjYW92N0SQ93OVNC7s21ePE+f5c+UwPGICO5ZVePqqyrqA/Q+bgxsfjsJhejq7ynkl
 4hpskkDWiz690MPJdKrVANxdotRH6f/jEHWXxYiGHZXeRqWv0Rd9T7Q6ITNTsAerQNdCBuO5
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gV2VkLCBKdW4gMTgsIDIwMjUgYXQgMDc6MTI6MTVQTSArMDAwMCwgTGlkb25nIENoZW4gd3Jv
dGU6Cj4gVGhpcyBwYXRjaCByZXNvbHZlZCBhIG1pbm9yIGlzc3VlIHNwb3R0ZWQgYnkgQ292ZXJp
dHk6Cj4gICBhOTgzZDM2YmQ5MTcgZ251bGliL3JlZ2V4ZWM6IFJlc29sdmUgdW51c2VkIHZhcmlh
YmxlCj4KPiBCdXQsIGl0IHdhcyByZW1vdmVkIGJ5IHRoZSBnbnVsaWIgdXBkYXRlOgo+ICAgMmI3
OTAyNDU5ODAzIFVwZGF0ZSBnbnVsaWIgdmVyc2lvbiBhbmQgZHJvcCBtb3N0IGdudWxpYiBwYXRj
aGVzCj4KPiBJdCBjYXVzZWQgQ292ZXJpdHkgdG8gY29udGludWUgdG8gZmxhZyB0aGUgaXNzdWUu
IERhbmllbCBLaXBlcgo+IHN1Z2d1ZXN0ZWQgdG8gYnJpbmcgYmFjayB0aGUgcGF0Y2ggKHNoYS1h
OTgzZDM2YmQ5MTcpLgo+Cj4gU2lnbmVkLW9mZi1ieTogTGlkb25nIENoZW4gPGxpZG9uZy5jaGVu
QG9yYWNsZS5jb20+CgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3Jh
Y2xlLmNvbT4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBz
Oi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
