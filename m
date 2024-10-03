Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 540F6CF34B0
	for <grub-devel@archiver.kernel.org>; Thu,  3 Oct 2024 14:47:12 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1swN6M-0004Zm-9L; Thu, 03 Oct 2024 10:46:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1swN6C-0004Yu-Lc
 for grub-devel@gnu.org; Thu, 03 Oct 2024 10:46:37 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1swN68-0002vs-AV
 for grub-devel@gnu.org; Thu, 03 Oct 2024 10:46:35 -0400
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 493EfYEd002291;
 Thu, 3 Oct 2024 14:46:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 date:from:to:cc:subject:message-id:references:content-type
 :in-reply-to:mime-version; s=corp-2023-11-20; bh=nV2+6sPVhP66UEJ
 mXb4+RotehEAf0uh2tzMsGh71Eb0=; b=JjIjS/1WX/S8HIHrvHMzMqmzk1SVv7z
 q8uFI5EtNqjE5BrzZvygb0xAabI0KeEbz5tmqljmX7wyR5oZkRLnJUnSZjWzr98M
 BCRDo8f9/evLo/Z7g5JdOg6FTqqYZOY2RWDdCmWnxuGFEzRw9g/GgqjFf9mO/OWN
 1OtosPhuhxRf9cz51C6PaHVy2g7AWwFBUQfAT6DB/biBWVvsiybdQ+sloE6hlTBM
 n2zkHIIfkLGE25t+zI0oqm1B6tr78a5a63UQ9aW34/i2uRoHE3WRqitZ0QHycSHu
 SxYDRKl9uLTDHPxW+UFqD5hrdayZ5Ft24/CZHehJV0hTRoyFlrU1Spw==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 41x9dt4def-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 03 Oct 2024 14:46:23 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 493Ds49v040619; Thu, 3 Oct 2024 14:46:22 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2048.outbound.protection.outlook.com [104.47.55.48])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 41x88a9mht-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 03 Oct 2024 14:46:22 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yKti4AOhNH6j+8jDBYlEgRioZUyHWDc5ttLvN//L+Zd6izNoWxPMqW3wS/idrTlJu9jC8j6NFDcx131hab2AFl8wwFtpmTe0dqyuO4htamgT95WXVeUahCRrWPs6DsdDtuRrMNQvwGPq0uYjJ3K9huGc6SZ2oHcchhCTiprka8lhUPh6pLSNMIU+DJwHSpN348LwkERYbMlgHgk2GkLsiAIgeDe626UQ0tCiK+q6UeT8/zVk4JKBVuz7piksV9SsddK5/V5qmjeRpfrWSB2xig703HZGc2MAcTibCj4+qGIsi+WqGe2LbOoqkTM80l5Mb1+z5D3d8a6Ev2B6EFUOXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nV2+6sPVhP66UEJmXb4+RotehEAf0uh2tzMsGh71Eb0=;
 b=pAxm8b6s3dBvOfrgWbWKwRclgtvMfFa1yjMEXXUMVsjOJVq9uZVGUYbfUENFJTIq+gdBCZhVcCyRpI7KurtCF9NthnO8OEiJnMaMd1qDtszaFg482R1eAleCTjt1C0E4mn/RJp+GtGtEpazBHjjx+RrvVwfG+msvSGeIV+cYvEL7cmURUftagdIIjamhGmdFADoDWisn3xGxrc8bag/A8Ovm6Ace0BXVDKUptMfXY99mCjXV9tFGlhzSEu+7SW739o/CKdM1E52WGrtS9Bu9oFwPMdg0yAfcLDUjcVAS60WEB/7lwIJlR0keqXIWhtH6yVc3/f4puGZUEAS8b1DXmQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nV2+6sPVhP66UEJmXb4+RotehEAf0uh2tzMsGh71Eb0=;
 b=ZHnw4uyxUukAb4gP2uHGYWfprcXm7ATf23xdjzcOMtdIP8CoMzIOEVCc11j6vOrlAvPn+/0LzGYLMXxV12+0UXOG0UvnUgKQKmxdEFdvm+43Ct43qlFso9PM/Fe8ygabkY8k811G/lvcMIarvVX8gmkaeWnqCElOLMxiWjqq9nE=
Received: from LV8PR10MB7920.namprd10.prod.outlook.com (2603:10b6:408:1fd::10)
 by PH7PR10MB6203.namprd10.prod.outlook.com (2603:10b6:510:1f1::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8026.16; Thu, 3 Oct
 2024 14:46:19 +0000
Received: from LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::c7d2:7ee3:c9c8:296e]) by LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::c7d2:7ee3:c9c8:296e%4]) with mapi id 15.20.8026.016; Thu, 3 Oct 2024
 14:46:19 +0000
Date: Thu, 3 Oct 2024 16:46:14 +0200
To: ross.philipson@oracle.com
Subject: Re: [PATCH v3 5/8] i386/memory: Rename PAGE_SIZE to GRUB_PAGE_SIZE
 and make it global
Message-ID: <Zv6uNjzvI1131Rw3@tomti.i.net-space.pl>
References: <cover.1727025231.git.sergii.dmytruk@3mdeb.com>
 <ad9539ac6eb2ddf1f0a2255f6cc7581d6f999914.1727025231.git.sergii.dmytruk@3mdeb.com>
 <ee12cfd5-6e89-42c7-abee-fb216d211451@oracle.com>
Content-Disposition: inline
In-Reply-To: <ee12cfd5-6e89-42c7-abee-fb216d211451@oracle.com>
X-ClientProxiedBy: WA1P291CA0008.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:19::19) To LV8PR10MB7920.namprd10.prod.outlook.com
 (2603:10b6:408:1fd::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR10MB7920:EE_|PH7PR10MB6203:EE_
X-MS-Office365-Filtering-Correlation-Id: 4cd081a6-9467-4443-dca8-08dce3ba2474
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?9D+WtdZb/ioSZ+uVtvATzzfZVvDm6jxQSf3mxyloP/CBh09TyPhbdUBwaLKF?=
 =?us-ascii?Q?PAnoEm2HxUiW44vxRBXqeBaqvIpsuOUa+tvtpjs1SCRrN0+s2+GO1ChXBU2e?=
 =?us-ascii?Q?VF8sq8eTM01N3PDLsap+Le/lGQI99Zq3TnK5w8hNa2vBgjJMlbc6r7E9SkYE?=
 =?us-ascii?Q?+w9OtsHHTWPp0OH3mHNgY+vn53w8Q60sh9fEgFLYYx7IRCUNxV63lsblIGCK?=
 =?us-ascii?Q?d2qIhcZNg2p9lMr1LSMw1Wua2oD4TMr0NNJK4Fgj40YWPMUwH2dt9dsUhbHU?=
 =?us-ascii?Q?BKMDKLgBwzbJG1F2CtPtHGBA7/10AP9SoNK4312Iy0/q+VKxfivGJ9E2w743?=
 =?us-ascii?Q?6sIHnZnp7bxxdqeLIyfr6sgpGCHlq8LTdwyrc8bC/Ld41/1vhGNwS+YZ2EGq?=
 =?us-ascii?Q?4XG3pjy/S7z2InRcxUnIyvgXGpR15gy878i32PX9PAiyeG2FqbxmfOiX7bLA?=
 =?us-ascii?Q?EvoWDd2ke3HdjlKegCpU/znGviYPgSn+Yk5ycgxMRB9lm+/V6mVn/WkM0SeO?=
 =?us-ascii?Q?XW8Q3BGnocYxD7XUZJ1KN8/xXfJRRjUvl7qmmxHRSMMX3pkCoc42Q2Tcofmj?=
 =?us-ascii?Q?TMQ+Y84LGCgKdn87IPvjLEidHvBJ2CRMSSf5XdKMFpICvY4XWsVpBDgzMQla?=
 =?us-ascii?Q?8E0Lta2VBDYdBOtCqlauXypMa0LXVG8t2qVDj7upwpe/xhOkmcYTm97tp/zd?=
 =?us-ascii?Q?YXZfkHnmhek2Tcv8IOW7VBDdRzZoxsSswGq8q+pxV/GPqsQr4ANzYE0Bys4/?=
 =?us-ascii?Q?jAmY8U0scBSoogpWdbc+hFvbh7AX+bA+27LU7nO0ec3a4mL1YDM9vGcanY0Q?=
 =?us-ascii?Q?EUIWvCM2Lb//FXjm+L9XoyM9WH19KU/0WgS+DsJ+IzBm3zPO4OtliwI3Ws0c?=
 =?us-ascii?Q?lgym3Y4x5aCkGoc5sNmZKnGB4mRX/PUNDfsIakLHvTOD/Zt3CDqMXhV5nIjF?=
 =?us-ascii?Q?zgpUY7X7gQQCAwbUyMnXVvbyjcFxpD15DBeQjARlNbyRJIaJo5wZzMQ8gKW2?=
 =?us-ascii?Q?wpyP0NbnT3wfr0jS8PJLhZrddzrbbIGJ3mxNTwt4RO98pmttOXUFS6KPV/UW?=
 =?us-ascii?Q?37gYaKO/C/ndxHysDbK/u+fRWlmjp6pQ+4IghPRHcuwg3fHLO650scLYdtg/?=
 =?us-ascii?Q?wjUZs5pQHG9d6ewDOwbu1Uq54luX6weZxd1gOmkxkVRfC/5bl2M95EetaA9y?=
 =?us-ascii?Q?E1RcS9lyV5ZTa8cqYL1kGJhVhNVF1p7G6mhUWv4r+0W/WjS3VgR9OC0QLkvV?=
 =?us-ascii?Q?UNgdb4WlfWR/Mi3yOFIC8TTvQLNsl+SyBN13kU3ZbA=3D=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8PR10MB7920.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?1YgCSu8qGB8BLL8YBlPf9A6C1oprDB+uoh38ESvQ03fvjqT2G0ya4zMAUbxS?=
 =?us-ascii?Q?MML0+Q7mRsxgmTrF6Dvb2wI6rFo44ks9YcLxQThTBMbF1IjhawR06mOXQBvP?=
 =?us-ascii?Q?jGcAjSd4FBwDYYPy7sj+Cg/xX6OoU5XCp7mRUGf7PiimMD2jo7ZgLJLh4Y6b?=
 =?us-ascii?Q?SNUOf1Jy2ZKN4muOOpvgdFsjDGtRbmLruIdp0fzXiKOuuRvTB4rfYWXWgrHZ?=
 =?us-ascii?Q?fA4xkg0/n/p/wdBba1JfUzEtW0EvnX47gjloDt3alVgmYut5vNVuhqNGQjQK?=
 =?us-ascii?Q?582oEYsVB13UuWA5WtxvCiKkOZdpwPtnP3kpz98RfQvVwvr/fouqYYgnNlXV?=
 =?us-ascii?Q?4CvgY1OwVrWrD+Bj6kN+LZhbLdkCuQWYWl973iXL3Ybpu+TPKRKE505/n2Ro?=
 =?us-ascii?Q?2WujHF6HU4+fxGomb8yXvivXEjWA335G/LJ9kFNo6enY609Qodmava3Kb3yL?=
 =?us-ascii?Q?CGm+mY8lRRoNNXFZ97EL5ny2uKEkbCUWwmSac2L/Bebwu3QkAehTNngPLv5T?=
 =?us-ascii?Q?TmjNbTSASeI3IINarX55JGsXQ7wbhnMMycTyvJPBFatnR6mGQlbD5a/cq1Oz?=
 =?us-ascii?Q?xeDQr9tVwuwJjtu7xN6VksWFbKDIUbO2woOeNA824odG8G4MXLCGtfx2iJhV?=
 =?us-ascii?Q?750kODsAZoVaef0rlqUIbCJn7xC21iu+GPNWjR9S7r7pyWi786jJrdtQqG4k?=
 =?us-ascii?Q?Lg0btsY8e04oDGeG0NO1PU+A3MwWeL+xlpMmZ/JfJyrXGRwL4kraaXM7CnzQ?=
 =?us-ascii?Q?n6kKU97hLLOMwLVfWMDKln5H/61qsY6PrVEOhWI69bCv/XjuxtTchvSjgLE+?=
 =?us-ascii?Q?VLormKqVzJtqcJdkwKT9tngFV6ox+8rBRdfuGzbCq0v0Z1p9+2EdKsQ9pGxq?=
 =?us-ascii?Q?gIR94qQTJ/Cz3OaHPkzDWkrcYZ7Z+uPnRkzKHmebjjGC1mu2PVkVB/1OBsxa?=
 =?us-ascii?Q?7hGfc0Rl67w0NTJfnS+wbukbp4GD/tsF25rUKB3TMOiKdCHhOYdgetrkMrqN?=
 =?us-ascii?Q?KwCCZYr25NGLXn3SoCv1c2chnNpCZaBQPXctz/n00aZGPOS9Ipdm5D1eVGWj?=
 =?us-ascii?Q?4Rde2XVteCa4RvV+s8StE7yl1rfNlkoojQlaAsYOQZPdf6rR8nRgUp46usts?=
 =?us-ascii?Q?TsHsxRJD24iIthyAZtYqDfBRNad2UxyyJsKG0BIfvtpur0ZdxVu5ycAuvfPw?=
 =?us-ascii?Q?DxNm3xYKEp5vw/xhHLkF10E+eCKM6LhwM0qj5BHaBQXApHVQCm6nLw5BpAO1?=
 =?us-ascii?Q?6tMYhIg0/9QP4/0fSR4VCxiSN9G3ADtrITU1tAV7UAfNXQT87qI42FD9iCVZ?=
 =?us-ascii?Q?1ftqIFx1P5r2mo2FiH8saiaUUrnAdU5IGttG3XEDU8zM1bHmPbWczyatrKzb?=
 =?us-ascii?Q?ln5b9ChHVY/m/fyW/Byy5ymvGFLfexgk0tF9exyAJtVKsGL42Gwk6+Mngl6W?=
 =?us-ascii?Q?Skze6bpJh74L8kirSd1mO3XX+lSKZ+xCoqx7nUgmnf5Do5DQsjUwc5Rq7XPQ?=
 =?us-ascii?Q?++bLC6Q2ny/oYzgcxkU4jlBUsfgOw0MZZiY1E2x4RhZG+6DMFmAR2iBsMyJJ?=
 =?us-ascii?Q?xQKCQ5jusr15JXeoSiijGRQ3mU3YFxiI/hAXezXj?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: kiTXyfKlkAb7fCP9vDYrxKcyupAO4asxEkw0VTQVpJOdur54yZw1INLDA1TqYaI4frD1Ne0DYrxsTf4LzV26G2Aq1zF4lF1jAklOtId7Qpr4UXo3bhNUbVeYYif7hlLcgcyY46KiasoEWAVl/cFYTuKwUVXPWtAe/Er9hkc4s+50ZA5jU1TX4JXuC+/6X0BWZ3r9/KyZbGSP3zdaAxAhz7fvhzNThGRXGJTHVNj4fwBNQrgBlpX7OVqxv6JF0PkBBidzTt/rX6PsCjjJmJxv7syB8jhgZ7yCJGUKDm73T/SQOCgSNLd/epesFVXLFVtoKHMbmNo7cSxhN0S37NI/+oN0fhkU7EBlPG4w37LhfcoYy//tNbOoZ0EyWr1rEG8aQwbMol+dlRKPLFrsJZIAHg0SphsxTycJzZVcFr9jlkdEnKyNyZjh1X+mtblRIF4XxZQg+tcJHpYe2VClJSCkVSrO7pVWJEM45UqrvoePdlJWZ4GNfte7EwEwDG7mwEFexPuiPlUKFXgDBhiJ97qKEOFZXZ36Jtx8/RoORl0Jv7bdjdzuzkiX7bYglG4qG1Ck0qXGZFAt9ZblT9NTvhckGpX6F3vxMrNSjRyQcansmKo=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4cd081a6-9467-4443-dca8-08dce3ba2474
X-MS-Exchange-CrossTenant-AuthSource: LV8PR10MB7920.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Oct 2024 14:46:19.5957 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8swcM31GkeI1wrQuAJkZTX1em/PqSm29xPZyd0Yze5RfS+idymQpOgGbeOS++oS8KUZe0kgVr4dNGkhe/d2v2g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR10MB6203
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.62.30
 definitions=2024-10-03_06,2024-10-03_01,2024-09-30_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 suspectscore=0
 malwarescore=0 adultscore=0 phishscore=0 bulkscore=0 mlxlogscore=999
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2408220000 definitions=main-2410030107
X-Proofpoint-GUID: JG8u4qqegCj5Ducb_X9PQxOFcWntOdxF
X-Proofpoint-ORIG-GUID: JG8u4qqegCj5Ducb_X9PQxOFcWntOdxF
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 Sergii Dmytruk <sergii.dmytruk@3mdeb.com>, grub-devel@gnu.org,
 trenchboot-devel@googlegroups.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gTW9uLCBTZXAgMjMsIDIwMjQgYXQgMTA6MDQ6MDRBTSAtMDcwMCwgcm9zcy5waGlsaXBzb24g
dmlhIHRyZW5jaGJvb3QtZGV2ZWwgd3JvdGU6Cj4gT24gOS8yMi8yNCAxMDoxNyBBTSwgU2VyZ2lp
IERteXRydWsgd3JvdGU6Cj4gPiBGcm9tOiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFj
bGUuY29tPgo+ID4KPiA+IFN1YnNlcXVlbnQgcGF0Y2hlcyB3aWxsIHVzZSB0aGF0IGNvbnN0YW50
LgoKVGhpcyBzZW50ZW5jZSBpcyBub3QgdHJ1ZSBkdWUgdG8gbGFjayBvZiBEUlRNIHBhdGNoZXMu
IEkgdGhpbmsgd2Ugc2hvdWxkCnJlcGxhY2UgaXQgd2l0aCBzb21ldGhpbmcgbGlrZSB0aGF0OgoK
ICBJbiBnZW5lcmFsIHRoaXMgaXMgeDg2IHNwZWNpZmljIHRoaW5nIGFuZCBzaG91bGQgYmUgYXZh
aWxhYmxlIGdsb2JhbGx5LgoKU2FtZSBjb21tZW50IGFwcGxpZXMgdG8gcHJldmlvdXMgcGF0Y2gu
Cgo+ID4gU2lnbmVkLW9mZi1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNv
bT4KPiA+IFNpZ25lZC1vZmYtYnk6IFNlcmdpaSBEbXl0cnVrIDxzZXJnaWkuZG15dHJ1a0AzbWRl
Yi5jb20+Cj4KPiBSZXZpZXdlZC1ieTogUm9zcyBQaGlsaXBzb24gPHJvc3MucGhpbGlwc29uQG9y
YWNsZS5jb20+CgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xl
LmNvbT4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8v
bGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
