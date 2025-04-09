Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CC170C369A1
	for <grub-devel@archiver.kernel.org>; Wed,  9 Apr 2025 16:19:01 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u2Y8O-0001SD-Di; Wed, 09 Apr 2025 12:18:40 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1u2Y8M-0001S1-Lm
 for grub-devel@gnu.org; Wed, 09 Apr 2025 12:18:38 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1u2Y8K-00044E-QS
 for grub-devel@gnu.org; Wed, 09 Apr 2025 12:18:38 -0400
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 539GC4IY022984;
 Wed, 9 Apr 2025 16:18:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=TmDMA9N6if6+fSsuA8
 f4lq7FvF6gA1LEtx+9rDHh+mE=; b=VFYKL2f7AxCV7Iqjf4LAr5AggakUD7b8kC
 UxQHx59jFmUkpGRx2p5Hoen4lfchU5PUQkucsskATis4s4pS05YN2YDqAOv0mcK0
 nD5sjVf4FDXgPb0QngF17hyMyhkCB2wYjTpQ7vdz/sdV/GkGADXw+rbHVRbzzLoa
 rn7PXMv6jQ+I1k8LX3jkSuo1ZUw9Z3LGiHbfT2wGwfgyV/zmuDieYbofel3Qk3Vu
 a09UAEw2f1ne1FdQ2Gh0Rud25keQSdYC9IP6bfCOjM04axfrFanMkyboSms+SWef
 5YhvsiKju3dlfkUL1ryNedlvEn1NEaNuAUnQh7ZPblylwY3hrovw==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 45tvd9yg5c-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 09 Apr 2025 16:18:31 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 539FvGXU020920; Wed, 9 Apr 2025 16:18:30 GMT
Received: from dm1pr04cu001.outbound.protection.outlook.com
 (mail-centralusazlp17010000.outbound.protection.outlook.com [40.93.13.0])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 45ttyhbha2-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 09 Apr 2025 16:18:30 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ELc3eViG5ZVhgfLoa8Hy+ujCgXTj+xFso8TU4de5adIgM2fG7BohOzbtPqgmy5iK07aIPDGSmbQf7Xv4W4DK7ZeiN9MqDZZ4te670plPYfE0g8d0Nd/OOQ5CVHZVYogEOOCMG1USV2NckRm+UdkVwCmrF5Sz94q0IyRYsMcYQz488OvojYc/ZB59lt1oTMCFvU3X4FVoKKA4CaqXm38Vl7DYsGM74yxUSItjBosc8PHM+iy/0+SnPohBUF0kLekl4rPhdL0kVRPzskcPxNfkU6vleq1VgviV9lEV/wMtXXqAhr6xl62R0Py4nbicIdNVM0zYGmTcAOwODS8n0PbM2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TmDMA9N6if6+fSsuA8f4lq7FvF6gA1LEtx+9rDHh+mE=;
 b=aLVJRjhSfbXT32a6fd6IG9PSvMANLuITEIazGXEEi3QwmnQBXbEtuEGClqX3fBITh2vf9l2NMMt2eVvYAN3f/nyB2wluS+AdSeVEnWGX8hO0sz5NZ6Wi8NXxBq/9C+/e4+sX5bjd7loCr9OpZIETg7S4094F6hp1LI1Eatw/k47L5jUlhr0NJ4rwLTjaS1q592D1KoBrLYh6S++LiVBxVZvY2iKJund7fR1UP6PigweaD2xZmEwMzd11J3b+bISYtl5wiYIIJzcm8DWvuwHd6cx8EulEZcIe0bpT/bLPM37BYKOdEdL3Z6tzdJrtSK47iMjtTYATYd1JXlrFNer34w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TmDMA9N6if6+fSsuA8f4lq7FvF6gA1LEtx+9rDHh+mE=;
 b=ydNkIcSWo68A7JDE9CnKTNuuqEs3XbAJOVRzR81+6aZjaDsJ66JajNV9O+k/z8tXGX1Iffkax0ETTE59IasYl9OVWF2We3uPlJchRZM6Xr18SPNyIQuhCVw6J9Y7eyiBNTlZ4HCZYYYiL9zSw31wIrd5DsC0e+K2Hdi09ayOQag=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by CO1PR10MB4801.namprd10.prod.outlook.com (2603:10b6:303:96::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8583.49; Wed, 9 Apr
 2025 16:18:27 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%4]) with mapi id 15.20.8632.021; Wed, 9 Apr 2025
 16:18:27 +0000
Date: Wed, 9 Apr 2025 18:18:20 +0200
To: Gary Lin <glin@suse.com>
Subject: Re: [PATCH v5 11/13] docs: Update NV index mode of TPM2 key protector
Message-ID: <Z/adzDtv9oK+aoRk@tomti.i.net-space.pl>
References: <20250407082927.13697-1-glin@suse.com>
 <20250407082927.13697-12-glin@suse.com>
Content-Disposition: inline
In-Reply-To: <20250407082927.13697-12-glin@suse.com>
X-ClientProxiedBy: FR4P281CA0022.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:c9::17) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|CO1PR10MB4801:EE_
X-MS-Office365-Filtering-Correlation-Id: ad6403b3-20d8-43da-4a1b-08dd7782293b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|376014|1800799024|7053199007;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?uK/RbVC+TT04syiGjspW/VxhdLWyrbORkdM4exOiBOO5TmOTbk4G5nvhKdQv?=
 =?us-ascii?Q?do3v5H7lpc7o9hmHv3ntSsW+K/tOv3bt9sOO81uhc72JHrMTCV4WZpGvCzNO?=
 =?us-ascii?Q?WmTvYxajuc8dEU5/tZRDJTJbP3l9T1kP5xtcbQqZOKmbsfrPL5EittGZZbxH?=
 =?us-ascii?Q?QfLk1vMLPXfmiNgjUP+gWgSSKwEl3QK3S9Gw9rDcih5oKUwkbMzaf6Nj1nOM?=
 =?us-ascii?Q?8N7//FLhsVH21eFdNFGvfozxacHg/d8rya6Ssvhi+/ORAOZsjjLywp/aHrWv?=
 =?us-ascii?Q?ejyvkYc5RYIzSl3QNSw0CEvWavkDhmi1gSIV3qFmgr7vsVCDFJPUt2rtad0q?=
 =?us-ascii?Q?4kBfEiC7C+Cdgxr5ac9kXihCFqtxWOyAHLsOq0DfLeBlv4w2hHXhiviPiLx+?=
 =?us-ascii?Q?lWzUbpRK+Xcf5xI/oOJ0WRIJ3TaJwre0XDoz66MehOjfypAN3C0ImSTPRQqC?=
 =?us-ascii?Q?0dI/yqvVMkzkhQXjXwSI3NHpNgXiWqNSj3eMjxddAerwmIn5XtXofHuR60gV?=
 =?us-ascii?Q?Vqjss0IZzZ2EwoYuFKZBPxztum7kX9dDHWT6ni6PA4iyn/mcCiblWv132BDV?=
 =?us-ascii?Q?wTTrd1BbwqWe6XMD7Lu31DEs2yU3ISnHoGRApSaD7c9EgSH5gIeEACLU7ZB0?=
 =?us-ascii?Q?D6rSQgoY6Aycord41ughCx41U+Z5H+PIHjUT9+5NpHDyFxXZk4nsQcKLyn+v?=
 =?us-ascii?Q?HyOC2EZ5/MdobpeBT7EafnUX0ZpK/e8LkVm/ggqUSLK0MxV1G2cBlkKWNQhS?=
 =?us-ascii?Q?Mdcv76Hx7zos2d6X7hyU6LtDaYbSS4R4/+ZYfAj9ohdfiVlQSCdpju31OB6w?=
 =?us-ascii?Q?JpC6gaAa6yU3xnrYrsbLIYIMxvYKTlLVvTv7kVcUliEx4bJi4Di5hkwheY0j?=
 =?us-ascii?Q?zg8S9XUWSnMOKvwOV/EcYIZMjpbc4FlHXM9NIoadNLEDBGYmsxn54G+8gqzd?=
 =?us-ascii?Q?JaIxifhdH5oTbg9KDGh08+ajpOVffVYH3qfkSMr5LMnJOsz/FMS/qXi0wAKB?=
 =?us-ascii?Q?+U2eCsamZWeobLNKzrVR5+yE4SIxzjLTKJlvamW/dM5RBMiMXAjJo4ousvqV?=
 =?us-ascii?Q?Zh39Z7zaQ8GjuTvwYVx8rBa91cr98f2k42ZE/oCkym47Rw8HCCAHHrw/7rJz?=
 =?us-ascii?Q?W7wFb7+y0lH/wCV84Zdor78dF02tRFVgHqu2hZGLaMKD5mFlhPI4DgQy4Cw8?=
 =?us-ascii?Q?Qg2t2kwlTExz8qAePsVk2vho46RO84GMJhWI40hFzjH8X5n9HjqNrN4bcDBr?=
 =?us-ascii?Q?dhRdYuDisWHe5SQVKXiZNPUpiPBS5RCoY7tFtWBSp1Qr8Nc5pV3f2FhHGn4R?=
 =?us-ascii?Q?PsBwqpXjpILAJavTxmUzdM/TfYVdPyIqu6ld6B7CdS5WhwsRgb0T+Vau5cpj?=
 =?us-ascii?Q?Q4DyjJgNSUmTCi3sFcnNbbDnvFUx?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024)(7053199007); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?yqf9o3ZHsQY9AZ6qncwm2xuek/Nq32ax4nng/an9+EB3hOw3LR4ylwsZVep5?=
 =?us-ascii?Q?QUlBTl3ZYSbB2E3PQVNpGkAnoYU8TPAagoWtqOK1M05BRRY2qvxpr6bMbMjo?=
 =?us-ascii?Q?8YDoZOLoCRTjCVKz7YZ0SHeImQRw6PA/t+p7NeGIY1wAQUiSOmy7fLBjtq+T?=
 =?us-ascii?Q?AZZZgWPBuI5yfh3NgIYLfBhzB7lrLuQtzjT4HRhaaSCZSsB+hxDayeqSWKfR?=
 =?us-ascii?Q?uzPFjqNAorCUZRKOEf9VGJRSCIEINnjV7H1hxVU5k5384tb1LFi9ye0Ce0Dt?=
 =?us-ascii?Q?50xZ5v60wWoVgDvn28lg1+WgHM/cDGg4hc1sCooHKlv13G8/nbSccTeDn71A?=
 =?us-ascii?Q?D9Qy87II3I94egQKaJ13bK1IwCzFGocT/OKXmy8TZCA9NAGyOlZiDM8WJgp7?=
 =?us-ascii?Q?ka11B4H4yuhZwoqR1dLmfAHOR/d9nSND1ZtsZlunZdkbB+kwtLYOaD3tkQAz?=
 =?us-ascii?Q?a7kXX0otM91B66nI6C0+yPMeKq0tLqtADDRAcvtpCinyupI5isAUwi6bBich?=
 =?us-ascii?Q?yskGbkN9gDuUXeNfA9FI1O0Z0nHp1jrXnjXYkHgaLttZvsvBE4kNh9KQhJnh?=
 =?us-ascii?Q?pWsw067JPdo4glEeKKGlUORWIXcHLY8vCn0+dQNy6QW5HaWqfBQvyIhx8qeY?=
 =?us-ascii?Q?6LpXiGFZRarxULlmVTM9essI/uMpKtxTs0sYbSQ+GjO1aYkdfgJhi4iP6gQY?=
 =?us-ascii?Q?vC+G3QamfxNsSqGne5IszKVCjduIhleFYnS7LplgICgAG/V134GeR7sYHe7Z?=
 =?us-ascii?Q?RBfxM7UOoufTl575wXS7m35h92+j0vGFCw4dGNpS2wh16Tz9wxCklOoqoDgZ?=
 =?us-ascii?Q?tsQAeaKdCZj7xEuB3tM55/Z1grNfs3fcfh8rc8GlSOXzipIwAo38IQH43NlF?=
 =?us-ascii?Q?UJGclNGDI9JcSCKFC+s0TG7bigaEU+sCTH5gqGzbW/PSmRsYrcL7AeAXi/E/?=
 =?us-ascii?Q?HTX+3qNkfA6oAkQ0JjShTgWOIX8FrN090howKGo5MSno38Ql20zBORCrcV9D?=
 =?us-ascii?Q?EFVnKWHwDoJn//80yL7SYzsd2dh8OKWSkmf0Y4Ros3csNndcB9Pt4poqKivq?=
 =?us-ascii?Q?ONprhpYzlzv1pdY0rXHCJ+A3Ch8YvY2UPwayg+9MlERE3ZdKrRSeOd5+QiHB?=
 =?us-ascii?Q?Mu9VN98fK9xyF+oNpA4WucYnF7pLfCDSoDJRrzNjiNfWWIFNV1hIshHrpLuK?=
 =?us-ascii?Q?8TLIzKFFmMxHBYt6JeRtz73eoxJmxj6qaHk/ohZaNXQM71jnVzQmUl78gkAF?=
 =?us-ascii?Q?vQtXm3JyY0ucZmcLcqsO2t7lwFYCoV5C+cCNPMx3qo0oxFNt8qdcx3LpenDc?=
 =?us-ascii?Q?nB55/Lab0HRAv+c5af2rec9Z131qo9zuSKyVcJvpPCUKOhRA5ePNY4eC+HUa?=
 =?us-ascii?Q?Eo58Jb5N8WpvdkCtvs/1bfAQHu3S9Q/sT0vaoxTx6mmAmr7A0rhZNFsaVyDY?=
 =?us-ascii?Q?ZiQ+Hl3WzkdgPH59cN8vlEYvum09H8peeTA7OREmFiAZPVTMSoPPEbFUyKw6?=
 =?us-ascii?Q?COudWh6s4G5kEST9jJ0m0zMAReMyMe/HPe0CSGiicuNkc0APKgIDh4C31zme?=
 =?us-ascii?Q?FyFTK0qYW3MEnwlUVYu/+w+9+vU4CqMBrINKc9JQ?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: su59oAcX2W3/3e/uUS840ojRICtlwJXgmGb4maKBk/1vlZTbM0JlOds8gbIsgJsCvv9B8dlfBp55B4OuJgOcFUugh2Uvyu0m/nQ5yuTMr/NjHuUFY/bX1jLEGf5flabWqNASB6Egagy8ixcfHyZPN9KpcaxyFPdlEfebKFVgsWsUFBsWm/xj0wPd6PZy6XPXFC2TbtgxJaGPjfQKxqR704QCBt51WCH6JlU2F0OLSL4EOgm2zYbOUO/MZ18qzJL/ImkDvieGTeaK2JoAf38tcLjrjIi8gh3heTC8I3uF8jS0fMFKKxm+GW27v5rb+QtJxUzlZXeDwn0yyPfO5+AuipEBzkYQVYRVKZ1U1aVQBccbJprDAs0GUgugxq5FnGuK6aWgjLD58bJXs8EAoM1fCONcKapgQ2+qmILVl1mypKRkiC+K9/O/9saUsrsgH4hCGpoFc0EYxBPgYcVFpw9bGgfJGrUQEbbOdC9L46DrNXI3cTNx+8OY40ybg0OX0750ZrUItfRiyO6Px/z7puSAmaM7dKsmvmSSpVac1BYQ/S38hKbFGQl9MV+bYBD03ltCIul5a0OKCGqEi948FGCkYfa283vS7GOAuaRGMABilOc=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ad6403b3-20d8-43da-4a1b-08dd7782293b
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Apr 2025 16:18:27.8686 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: eoafBKKr8PMGBXO7dZsVVbdDQLCSyAP8y1Skxhu8MtOUgNbrvSvg6iBVyBTmG42zogeofq6e3U8U4CubgyKOCw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR10MB4801
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1095,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-04-09_05,2025-04-08_04,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 spamscore=0
 mlxlogscore=999 phishscore=0 bulkscore=0 adultscore=0 malwarescore=0
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2502280000 definitions=main-2504090104
X-Proofpoint-ORIG-GUID: hQnygBW0oeyvPx2VerENF8LOXtaNQIdI
X-Proofpoint-GUID: hQnygBW0oeyvPx2VerENF8LOXtaNQIdI
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
 The development of GNU GRUB <grub-devel@gnu.org>, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 jejb@linux.ibm.com, Glenn Washburn <development@efficientek.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gTW9uLCBBcHIgMDcsIDIwMjUgYXQgMDQ6Mjk6MjVQTSArMDgwMCwgR2FyeSBMaW4gd3JvdGU6
Cj4gVGhpcyBjb21taXQgdXBkYXRlcyB0aGUgTlYgaW5kZXggbW9kZSBzZWN0aW9uIGFuZCB0aGUg
Z3J1Yi1wcm90ZWN0Cj4gc2VjdGlvbiB0byByZWZsZWN0IHRoZSByZWNlbnQgY2hhbmdlcyBpbiBU
UE0yIGtleSBwcm90ZWN0b3IgYW5kCj4gZ3J1Yi1wcm90ZWN0Lgo+Cj4gU2lnbmVkLW9mZi1ieTog
R2FyeSBMaW4gPGdsaW5Ac3VzZS5jb20+CgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5p
ZWwua2lwZXJAb3JhY2xlLmNvbT4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBn
bnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
