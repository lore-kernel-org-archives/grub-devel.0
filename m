Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9D357C369AB
	for <grub-devel@archiver.kernel.org>; Fri, 18 Apr 2025 20:40:11 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u5sUo-0000xg-Km; Fri, 18 Apr 2025 16:39:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1u5sUn-0000xM-0y
 for grub-devel@gnu.org; Fri, 18 Apr 2025 16:39:33 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1u5sUj-0007BJ-A0
 for grub-devel@gnu.org; Fri, 18 Apr 2025 16:39:31 -0400
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 53IJfnKQ015706;
 Fri, 18 Apr 2025 20:39:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=E/Ah7BNkEmagsnm4qh
 5xd6OE7PCyojEjOGRFg0K1uf0=; b=KNm9h63N2iXYw+bEZP0tn0aUoMCZc+jzOI
 YrYiaR6h0iB3r4bIWQy0TZkXvVdHAdOML1fxIhwcrMJImDQ1BRO5oCh6qjFix/T3
 CUo/xhDDjvTDvPhDsG/Mq8kScOzme4sgPY4MKETuYqkzLPvDkuuQWjzUOXk2Njmp
 bNvaNNUljvwzI+QNa6oSYFwp6nSN6xIpzhSdtVF4OfOcbtCys0D9hd/a0tsxCKlL
 r/LH9gErkozG73w7K5JrvmdO12ixhK4XbrvJ1bWS3RtGdC8Lm2YbVjXSf3tlBscW
 kt/Zx49jvHIsBrRpSIV+nES2Xdc7MusYLdWB4aWnXDmfmKH2v2rg==
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4617jugwxa-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 18 Apr 2025 20:39:10 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 53IJR8m0038792; Fri, 18 Apr 2025 20:39:10 GMT
Received: from cy7pr03cu001.outbound.protection.outlook.com
 (mail-westcentralusazlp17012039.outbound.protection.outlook.com [40.93.6.39])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 460d4wan8g-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 18 Apr 2025 20:39:09 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cEap4u8SzuiMQkcn13VhawjeduJV2KNTzdWpJ91eQzwthK+OtG2BXpw+myt1bJoL1UgA3io3rJK07o65oBwGQjr09wjpyUjwbRv6s4+VXB7oo45tGFQBn6G6A3t27FZR+T8efig+prVRrufsRdB2C6ozDYJQ8W9E9tXerpMGdrXgLzCardovrhWX8csVv5xhdvegimUnl4wxc6PpTaHLXPfmk94hF/h8a9ij4119PT5JkmxL4rKsc/ECCBZQfrNRlzYf27uRfxkOHNjxaWhMPi7dE9uAQtK7J3U7+y9zyLedMerUmZ4z60JEB0JAYdCg9/o0Abv9btaYLa7KnGG02w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=E/Ah7BNkEmagsnm4qh5xd6OE7PCyojEjOGRFg0K1uf0=;
 b=GmS045uqOt2brxC8Qy4aKaSCL3WEO8W8u/Qx9gfNszDs7btbmxdkks4sHLVZshRLZcgFaL75Pq/287zPlaNw96Vjge2FuT0c5B4G6vdDN1GX/UQKlZVb2m82UAo1QyKRpYcqPyValCUahItCRwYnVLHtRsh5REyCeog80LldOVputmf17pua4sFFiA8yMk/kvCwQDfVHbFGbkiT30BVq4aFmzSbc0+FhoiKGhw3rHxBph+JeQYX10BEOzBed0S04bZA7+yIjRzivX8AhRUI48aEGD/PwUesESsWQz075buL5PRBGsTqWYmw3+hucxz6tR2hQDmovrBrBb+ZXjbKIsg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=E/Ah7BNkEmagsnm4qh5xd6OE7PCyojEjOGRFg0K1uf0=;
 b=MoFukR2vDP4OUhSXrrcT0iszf+6PBOBpkauBt6rY56PitFWAbbwhClSi6DjjrfdpsFo3eRTIgU418yckolaFdRCYkQhaRyUvtMkOjXFNSGrECgbnv7fHuu0fmtOWZ7h3+kKWwKFKyilvP6sZU+61VhFFHeh7DDSWhbkMNhnK/z8=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by BY5PR10MB4148.namprd10.prod.outlook.com (2603:10b6:a03:211::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8655.22; Fri, 18 Apr
 2025 20:39:06 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8655.022; Fri, 18 Apr 2025
 20:39:06 +0000
Date: Fri, 18 Apr 2025 22:38:59 +0200
To: Alec Brown <alec.r.brown@oracle.com>
Subject: Re: [PATCH v3 2/3] blsuki: Check for mounted /boot in emu
Message-ID: <aAK4Y6TEXd5LT2lW@tomti.i.net-space.pl>
References: <20250412035311.3067657-1-alec.r.brown@oracle.com>
 <20250412035311.3067657-3-alec.r.brown@oracle.com>
Content-Disposition: inline
In-Reply-To: <20250412035311.3067657-3-alec.r.brown@oracle.com>
X-ClientProxiedBy: WA0P291CA0022.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1::22) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|BY5PR10MB4148:EE_
X-MS-Office365-Filtering-Correlation-Id: 51137cba-2242-47c5-ca15-08dd7eb91058
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|376014|1800799024;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?NysbZ8GUhU9rl6DZKi7/vanLz51pK7D+LvbSPN7lLFhkb0kH15tHgUYuo8TP?=
 =?us-ascii?Q?FvbewH+POSOa+hc2Ow9TJfU1xG2J1sc8dDygOhDKYwyBrwOYPPu8dhx1KixQ?=
 =?us-ascii?Q?2f3G+v5o9hOfAaazETL2ta45ZjQEzFTNH0rUJ7+6dbz8DPmkaVFGxzhmmkIF?=
 =?us-ascii?Q?KKgHnVaUlkXVaphlXEWeTw0sJ3/T/9oAlOKSWty6tlKAmx/Bq5HIyg1Q8xlA?=
 =?us-ascii?Q?A9TLqM+U4x0r9Jr7TbzkOdPj8OcKqAJf/aJIkJIWXjFSAm1nxjs8azzPqA7I?=
 =?us-ascii?Q?QsGrFfQOyhflDEiYkLomwWR+90buFjdbMb/RP1WNZtj3rN+skY8QKGVhik0v?=
 =?us-ascii?Q?iEd77aN5PyUjb66H7zJKC21VoySPCP6L0tYuRiPHwaMocSvxsHeOXvZW9Zx3?=
 =?us-ascii?Q?XkuxjlfxrsSsJQ/F8A4IBNpkOwcVLRGOTvIgcT7UeRiNcDa0Qtmnpx9R4zGp?=
 =?us-ascii?Q?9uF0YBJYMkcGAQJIsVTD1PolibwCiTbwg9qyvPBx4H2BXxCkt/CZXUixMNST?=
 =?us-ascii?Q?JPjl0deZC6PrpPiS85JRM//AYhK3LO+vhnp53ITcRLFyvBdVV4VafTab530r?=
 =?us-ascii?Q?QWojklIql2oqOI8FQi4iDaPYfMZrowKZfocWyw3jFbOaIq3Rm3Lt38FpdB2N?=
 =?us-ascii?Q?Li8jVCmOFc4cQ4BiDlv+C3BhOUS/E1ZXlW+1FnXLTwMsIzo68ZXJ/0GTR6Uh?=
 =?us-ascii?Q?/ucryrImWHdkX075Eak5l+i162cXObbk1wHBTjvxPwvOMsGx9YiIItUpO0BY?=
 =?us-ascii?Q?ElEJtQdyH9LbfpoJqF9JFtvseHTmKUUwiyUjLcCmmfo3gICI6sHL64OjgKgl?=
 =?us-ascii?Q?ShpE2FKsUPNr8zq6cSGjCSaiYK9JpnI82oyiQY8L6ZCv2l35J3qaL6hbIV/A?=
 =?us-ascii?Q?/yRuazsD7/v2isvVFCMQq1PCQcHkAPsgzMYhsE3AAGQZn7dJdt19zwJgHRTi?=
 =?us-ascii?Q?0hJG2h6VyqI0jjYis9FhxFN4tSbVShdUU5OS6vNGJ02W3WBgwQgt7dkyPxzv?=
 =?us-ascii?Q?PO/HWiqS1afZs+j41dkKOY23ZuHGBtuS+4rQ434L55/QjI8U3p1khmAJKr8k?=
 =?us-ascii?Q?NESWzclwFdT1nO1gJNtyZGBcB+WS5LeJYKWFDh9p6eBbUOXRcDvI4igKRRpn?=
 =?us-ascii?Q?n1LgEOVUgLC2uL5Jbl8i4OwHxHcRpCk7M+RQzs0sMPsLMzsHzl7dbX4eUZeC?=
 =?us-ascii?Q?fRODtih0BeHx7H61ve/AdNmF58/6N8JOwZCXgG3APkYb6LiSjoG5L3Vgs7EB?=
 =?us-ascii?Q?TOCdW3wFzDzxlYXwa+LTHpXw8HFYrpQmjxmyLw06e9AeVVryiN5137dLda9P?=
 =?us-ascii?Q?WbOau1hWPx3VDenrBgK5iYT63FDCxXj0hbIAj9BuuWhzmXHz3qhF69L7/RSL?=
 =?us-ascii?Q?rhRMWmNgi22g8ypk9o33caqk4FPPLslbuGLAPgkbq1v9wLaBCG1Ls8CT6CoN?=
 =?us-ascii?Q?AmJjI0iLUG8=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?zKvHYLJl0bE/P3V1ARvjx/HYK/Xfm8X5B20cfmGpAmhUeh/yW3rM4aeK9tnr?=
 =?us-ascii?Q?TNTT9FRkGLlS0/3mN4RajCQ8rLzHy0HHjjyoDRb+g279eaVZhPnYrc+8MUxX?=
 =?us-ascii?Q?mnfNFF38TuU9wt4oId8H0qLVTUemeoRauAeYYDtG8/Wr4ITQBHgPP9wM0nAI?=
 =?us-ascii?Q?x+ow3OjD1JA22AGFGMgj/GxQB0cW1csUiB5e6jhkuZpVE8IH0OSVomTECD5k?=
 =?us-ascii?Q?cscuvj6EJM/+ODlDwULJqnsK94JAqp8mjf2s0fzItP03JiWVundYVGjo52oV?=
 =?us-ascii?Q?v7NrkSl0xsWZ6J6ql9bWB/iOy1yFDaUKRiHmaGOYeNlbhFHNtUsjSMgacNAN?=
 =?us-ascii?Q?yFLqxtaXFTxIhNDI7H2zXIjGuJBLnWKzEDlLYle/G5pntfnd4uFy/V2ct4m3?=
 =?us-ascii?Q?izc5gIqTxC/sgTO3FevnClqJhwpPEdcxfUWenLPTRNDpmcsDsZgnqrg2avJ0?=
 =?us-ascii?Q?IZdYL7Lc0qSkw2YnV1IBotTxsfk/nxEAnCn+Ho/vfeRs1hmuF6a+gdXGbDNL?=
 =?us-ascii?Q?qOcejzXNc+6/djJll/isXA7NH+RQJjjsXqRrIGHtrrki+cSgOp7Kh/xNUkC3?=
 =?us-ascii?Q?7HxmN9sNH3GJ9IjMpiNE1yvUG6D/iiaGioLnSbOkYZXw2Af0CwGCUcTELXq7?=
 =?us-ascii?Q?m3AIPB1U6M/Vs/K5LuDvKCl6BDcNpNHQjiQJFLdQiZNNmn/azD9jLX7vp+wt?=
 =?us-ascii?Q?opHrZx8XUiFDsZEIPmUBQ806pNsByQtk6rGImCKniUKhHycdlIcgF842UQkx?=
 =?us-ascii?Q?gW00nGRL/PKvJVrMxaz6FpKuSIofhKv8mO9JFvNprKNEGbD9r7JlJYrYOi4O?=
 =?us-ascii?Q?O0MtzjRQaUWSiXfq+IM0VKVySArR03jpgoeqkeeOiW+ASmQSwiQQTGmAAt01?=
 =?us-ascii?Q?MgenrBt6hhXq3bvXJksY/IDnR/3DsiTyL8gX5dIszfMJzdKQRz3jFvTNRkW+?=
 =?us-ascii?Q?hORWdyWNTiHOpAhUVP7RGZRgkYeA6Z/RBdfjYwTk7q08vivwtpi3Svvbdww3?=
 =?us-ascii?Q?gcRiSQ7z7Fp8ic4x1U+tz/JbO5sNJaAGce8uXGMwVTKJijsoyvP1FGK2tjih?=
 =?us-ascii?Q?ollQlBmu6Sr1lDR3obsSU6jziACpyAFw2v72o4C6NkjDK+o69zpfGJHQ9Rx1?=
 =?us-ascii?Q?mJH2AVNu+YYPfrm3WM9fnpn/gu10i2JWQ5KQc3F1d1f+Wdcmk2q2O3XS00ly?=
 =?us-ascii?Q?kCwNDU6RdZ+iZs09IFyV+HidvZKjm5bpkZrgBExQB+oVD4gHn3WvZbC6Hr7I?=
 =?us-ascii?Q?7NEVMpx/HnYSdz5/Yn4/+WdVJXBnTnqNmhT5IXvWA4McEUnJQTWSdxqdS78k?=
 =?us-ascii?Q?8qyhtU6RNlltvqCDkmQqM8D+xvjb+Bg5skvuOJzl+EvtzCqFaW3C/ZylJFwn?=
 =?us-ascii?Q?7AhhG58lL5avllRnO0d2+kpClBC9/MJkZ6LUGVPziLx4RCJoqWkLnSLCRPsi?=
 =?us-ascii?Q?k2riVTdW/IEZj3VL8lSBmxCx7AM1h6Apbs26ROADtujKSjH/uyi/QI/dht2J?=
 =?us-ascii?Q?2oEnfqgJ3nNCeglpli2ErgE7CcyM1dq37qkc7cuLB5ZVMRxCCkjKGGfzZMk9?=
 =?us-ascii?Q?I/8fro93XVpZxUU+8tHEZc1tlrMvhsf91WLFOqc3?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: gVFoMZUgrn2DnOwfwbsILeL7gy/97F1mbzNg77n78ZKIa4JhXlyjZO7YkPASXdKm7Tq/LhwxykUB9oXISj2TBcA4QpNOZDiPiikN7w8aYnT5ZO9hL3BefFao7sF2MIJLKQ5UkmZHQZAL0/HmqC0w3jGw7JPcDwAX8NVfmXwrRGzYXEwf9M5TbMGy2haht8x5DUEYGK8Tz3S02K+Clo8NdTZPj8NzvPwCk0lcJBeBWSVgDGEoY59pAv3U+eFBigbJsCBCJdmJpHGGzDVijNwv7IasuXV/fLz+Wc3RA4XP8jNOpRWRB2Mr9DuYZeoo2s5F6pc287OkOKeZ+uDp0PJlpqScRzmD+pL1RmqyNlMak8lQYkl1LBCJZl/Rv9k+cKirCnlbUPKOsv3CoWuwi/jraVJaRZWnhoJhZisod2jr3uL9x2ov++7djAQs2CnjapQOAZKh+kSPTAeAo0vKVVkK4z5+TnsxrjluutXVfPB19wApHMunvvotc4cT74XDJj92oYBn+rjsIZHajgbJUhEZAwOwvYbHTHc03rpQSaxX29/19Y2Dj+lCa94RAPRqBWtAwQFspe8Lk7oAYwrlp7TyLv7kZnR/sBo8WCDG4/Bw/9w=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 51137cba-2242-47c5-ca15-08dd7eb91058
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Apr 2025 20:39:06.7972 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ac9K+OcTEmmODUxbDrOOWHY2srnhmGYl9U9z7mgb4L+Z71nXLw0j5bi/YUt3ZAbEoJp8VpizD8oqFr/1pEa0hw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR10MB4148
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1095,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-04-18_08,2025-04-17_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 suspectscore=0 spamscore=0
 bulkscore=0 mlxscore=0 phishscore=0 malwarescore=0 mlxlogscore=999
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2502280000
 definitions=main-2504180157
X-Proofpoint-GUID: 0sJlfBiVhr-XeFTMw6sxfspRGqXzAM1t
X-Proofpoint-ORIG-GUID: 0sJlfBiVhr-XeFTMw6sxfspRGqXzAM1t
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org,
 christopher.obbard@linaro.org, jan.setjeeilers@oracle.com,
 mate.kukri@canonical.com, pjones@redhat.com, ross.philipson@oracle.com,
 93sam@debian.org, phcoder@gmail.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gU2F0LCBBcHIgMTIsIDIwMjUgYXQgMDM6NTM6MTBBTSArMDAwMCwgQWxlYyBCcm93biB3cm90
ZToKPiBJcnJpdGF0aW5nbHksIEJMUyBkZWZpbmVzIHBhdGhzIHJlbGF0aXZlcyB0byB0aGUgbW91
bnRwb2ludCBvZiB0aGUKPiBmaWxlc3lzdGVtIHdoaWNoIGNvbnRhaW5zIGl0cyBzbmlwcGV0cywg
bm90IC8gb3IgYW55IG90aGVyIGZpeGVkCj4gbG9jYXRpb24uIFNvIGdydWIyLWVtdSBuZWVkcyB0
byBrbm93IHdoZXRoZXIgL2Jvb3QgaXMgYSBzZXBhcmF0ZQo+IGZpbGVzeXN0ZW0gZnJvbSAvIGFu
ZCBjb25kaXRpb25hbGx5IHByZXBlbmQgYSBwYXRoLgo+Cj4gU2lnbmVkLW9mZi1ieTogUm9iYmll
IEhhcndvb2QgPHJoYXJ3b29kQHJlZGhhdC5jb20+Cj4gU2lnbmVkLW9mZi1ieTogQWxlYyBCcm93
biA8YWxlYy5yLmJyb3duQG9yYWNsZS5jb20+Cj4gLS0tCj4gIGdydWItY29yZS9NYWtlZmlsZS5j
b3JlLmRlZiAgICAgfCAgNCArKwo+ICBncnViLWNvcmUvY29tbWFuZHMvYmxzdWtpLmMgICAgIHwg
OTIgKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrLS0tCj4gIGdydWItY29yZS9vc2RlcC9s
aW51eC9nZXRyb290LmMgfCAgOCArKysKPiAgZ3J1Yi1jb3JlL29zZGVwL3VuaXgvZ2V0cm9vdC5j
ICB8IDEwICsrKysKPiAgaW5jbHVkZS9ncnViL2VtdS9taXNjLmggICAgICAgICB8ICAyICstCj4g
IDUgZmlsZXMgY2hhbmdlZCwgMTA3IGluc2VydGlvbnMoKyksIDkgZGVsZXRpb25zKC0pCj4KPiBk
aWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmIGIvZ3J1Yi1jb3JlL01ha2Vm
aWxlLmNvcmUuZGVmCj4gaW5kZXggZjNiNzc2YzBhLi45YTBlN2JjNTUgMTAwNjQ0Cj4gLS0tIGEv
Z3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmCj4gKysrIGIvZ3J1Yi1jb3JlL01ha2VmaWxlLmNv
cmUuZGVmCj4gQEAgLTM2Nyw2ICszNjcsMTAgQEAga2VybmVsID0gewo+ICAgIGVtdSA9IGtlcm4v
ZW11L2NhY2hlX3MuUzsKPiAgICBlbXUgPSBrZXJuL2VtdS9ob3N0ZGlzay5jOwo+ICAgIGVtdSA9
IG9zZGVwL3VuaXgvaG9zdGRpc2suYzsKPiArICBlbXUgPSBvc2RlcC9yZWxwYXRoLmM7Cj4gKyAg
ZW11ID0gb3NkZXAvZ2V0cm9vdC5jOwo+ICsgIGVtdSA9IG9zZGVwL3VuaXgvZ2V0cm9vdC5jOwo+
ICsgIGVtdSA9IG9zZGVwL2Rldm1hcHBlci9nZXRyb290LmM7Cj4gICAgZW11ID0gb3NkZXAvZXhl
Yy5jOwo+ICAgIGV4dHJhX2Rpc3QgPSBvc2RlcC91bml4L2V4ZWMuYzsKPiAgICBlbXUgPSBvc2Rl
cC9kZXZtYXBwZXIvaG9zdGRpc2suYzsKPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2NvbW1hbmRz
L2Jsc3VraS5jIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2Jsc3VraS5jCj4gaW5kZXggMGZiNGY4NzBh
Li43YjdiM2UwZTQgMTAwNjQ0Cj4gLS0tIGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2Jsc3VraS5jCj4g
KysrIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2Jsc3VraS5jCj4gQEAgLTMyLDYgKzMyLDEzIEBACj4g
ICNpbmNsdWRlIDxncnViL2xpYi9lbnZibGsuaD4KPiAgI2luY2x1ZGUgPGdydWIvbGliL3ZlcmNt
cC5oPgo+Cj4gKyNpZmRlZiBHUlVCX01BQ0hJTkVfRU1VCj4gKyNpbmNsdWRlIDxncnViL2VtdS9t
aXNjLmg+Cj4gKyNkZWZpbmUgR1JVQl9CT09UX0RFVklDRSAiL2Jvb3QiCj4gKyNlbHNlCj4gKyNk
ZWZpbmUgR1JVQl9CT09UX0RFVklDRSAiIgo+ICsjZW5kaWYKPiArCj4gIEdSVUJfTU9EX0xJQ0VO
U0UgKCJHUEx2MysiKTsKPgo+ICAjZGVmaW5lIEdSVUJfQkxTX0NPTkZJR19QQVRIICIvbG9hZGVy
L2VudHJpZXMvIgo+IEBAIC01Niw2ICs2Myw0MCBAQCBzdGF0aWMgZ3J1Yl9ibHN1a2lfZW50cnlf
dCAqZW50cmllcyA9IE5VTEw7Cj4KPiAgI2RlZmluZSBGT1JfQkxTVUtJX0VOVFJJRVModmFyKSBG
T1JfTElTVF9FTEVNRU5UUyAodmFyLCBlbnRyaWVzKQo+Cj4gKyNpZmRlZiBHUlVCX01BQ0hJTkVf
RU1VCj4gKy8qCj4gKyAqIENhY2hlIHByb2JpbmcgaW4gYmxzdWtpX3VwZGF0ZV9ib290X2Rldmlj
ZSgpLgo+ICsgKi8KPiArc3RhdGljIGludCBzZXBhcmF0ZV9ib290ID0gLTE7Cj4gKyNlbmRpZgo+
ICsKPiArLyoKPiArICogQkxTIGFwcGVhcnMgdG8gbWFrZSBwYXRocyByZWxhdGl2ZSB0byB0aGUg
ZmlsZXN5c3RlbSB0aGF0IHNuaXBwZXRzIGFyZQo+ICsgKiBvbiwgbm90IC8uIEF0dGVtcHQgdG8g
Y29wZS4KPiArICovCj4gK3N0YXRpYyBjaGFyICpibHN1a2lfdXBkYXRlX2Jvb3RfZGV2aWNlIChj
aGFyICp0bXApCj4gK3sKPiArI2lmZGVmIEdSVUJfTUFDSElORV9FTVUKPiArICBjaGFyICpyZXQg
PSBOVUxMOwoKWW91IGRvIG5vdCBuZWVkIHRoaXMgaW5pdGlhbGl6YXRpb24uLi4KCj4gKyAgaWYg
KHNlcGFyYXRlX2Jvb3QgIT0gLTEpCj4gKyAgICBnb3RvIHByb2JlZDsKPiArCj4gKyAgc2VwYXJh
dGVfYm9vdCA9IDA7Cj4gKwo+ICsgIHJldCA9IGdydWJfbWFrZV9zeXN0ZW1fcGF0aF9yZWxhdGl2
ZV90b19pdHNfcm9vdCAoR1JVQl9CT09UX0RFVklDRSk7Cj4gKwo+ICsgIGlmIChyZXQgIT0gTlVM
TCAmJiByZXRbMF0gPT0gJ1wwJykKPiArICAgIHNlcGFyYXRlX2Jvb3QgPSAxOwo+ICsKPiArIHBy
b2JlZDoKPiArICBpZiAoIXNlcGFyYXRlX2Jvb3QpCj4gKyAgICByZXR1cm4gdG1wOwo+ICsjZW5k
aWYKPiArCj4gKyAgcmV0dXJuIGdydWJfc3RwY3B5ICh0bXAsIEdSVUJfQk9PVF9ERVZJQ0UpOwo+
ICt9Cj4gKwo+ICBzdGF0aWMgZ3J1Yl9lcnJfdAo+ICBibHN1a2lfYWRkX2tleXZhbCAoZ3J1Yl9i
bHN1a2lfZW50cnlfdCAqZW50cnksIGNoYXIgKmtleSwgY2hhciAqdmFsKQo+ICB7Cj4gQEAgLTU2
MSw3ICs2MDIsNyBAQCBibHNfY3JlYXRlX2VudHJ5IChncnViX2Jsc3VraV9lbnRyeV90ICplbnRy
eSkKPiAgICAgICAgZ290byBmaW5pc2g7Cj4gICAgICB9Cj4KPiAtICBpZiAoZ3J1Yl9hZGQgKHNp
emVvZiAoImxpbnV4ICIpLCBncnViX3N0cmxlbiAobGludXhfcGF0aCksICZsaW51eF9zaXplKSkK
PiArICBpZiAoZ3J1Yl9hZGQgKHNpemVvZiAoImxpbnV4ICIgR1JVQl9CT09UX0RFVklDRSksIGdy
dWJfc3RybGVuIChsaW51eF9wYXRoKSwgJmxpbnV4X3NpemUpKQo+ICAgICAgewo+ICAgICAgICBn
cnViX2Vycm9yIChHUlVCX0VSUl9PVVRfT0ZfUkFOR0UsICJvdmVyZmxvdyBkZXRlY3RlZCBjYWxj
dWxhdGluZyBsaW51eCBidWZmZXIgc2l6ZSIpOwo+ICAgICAgICBnb3RvIGZpbmlzaDsKPiBAQCAt
NTcyLDYgKzYxMyw3IEBAIGJsc19jcmVhdGVfZW50cnkgKGdydWJfYmxzdWtpX2VudHJ5X3QgKmVu
dHJ5KQo+ICAgIHRtcCA9IGNsaW51eDsKPiAgICB0bXAgPSBncnViX3N0cGNweSAodG1wLCAibGlu
dXgiKTsKPiAgICB0bXAgPSBncnViX3N0cGNweSAodG1wLCAiICIpOwo+ICsgIHRtcCA9IGJsc3Vr
aV91cGRhdGVfYm9vdF9kZXZpY2UgKHRtcCk7Cj4gICAgdG1wID0gZ3J1Yl9zdHBjcHkgKHRtcCwg
bGludXhfcGF0aCk7Cj4KPiAgICAvKiBTdHJpcCB0aGUgIi5jb25mIiBvZmYgdGhlIGVuZCBiZWZv
cmUgd2UgbWFrZSBpdCBvdXIgImlkIiBmaWVsZC4gKi8KPiBAQCAtNjU1LDcgKzY5Nyw3IEBAIGJs
c19jcmVhdGVfZW50cnkgKGdydWJfYmxzdWtpX2VudHJ5X3QgKmVudHJ5KQo+Cj4gICAgICAgIGZv
ciAoaSA9IDA7IGVhcmx5X2luaXRyZHMgIT0gTlVMTCAmJiBlYXJseV9pbml0cmRzW2ldICE9IE5V
TEw7IGkrKykKPiAgCXsKPiAtCSAgaWYgKGdydWJfYWRkIChpbml0cmRfc2l6ZSwgc2l6ZW9mICgi
ICIpLCAmaW5pdHJkX3NpemUpIHx8Cj4gKwkgIGlmIChncnViX2FkZCAoaW5pdHJkX3NpemUsIHNp
emVvZiAoIiAiIEdSVUJfQk9PVF9ERVZJQ0UpLCAmaW5pdHJkX3NpemUpIHx8Cj4gIAkgICAgICBn
cnViX2FkZCAoaW5pdHJkX3NpemUsIGdydWJfc3RybGVuIChpbml0cmRfcHJlZml4KSwgJmluaXRy
ZF9zaXplKSB8fAo+ICAJICAgICAgZ3J1Yl9hZGQgKGluaXRyZF9zaXplLCBncnViX3N0cmxlbiAo
ZWFybHlfaW5pdHJkc1tpXSksICZpbml0cmRfc2l6ZSkgfHwKPiAgCSAgICAgIGdydWJfYWRkIChp
bml0cmRfc2l6ZSwgMSwgJmluaXRyZF9zaXplKSkKPiBAQCAtNjY3LDcgKzcwOSw3IEBAIGJsc19j
cmVhdGVfZW50cnkgKGdydWJfYmxzdWtpX2VudHJ5X3QgKmVudHJ5KQo+Cj4gICAgICAgIGZvciAo
aSA9IDA7IGluaXRyZHMgIT0gTlVMTCAmJiBpbml0cmRzW2ldICE9IE5VTEw7IGkrKykKPiAgCXsK
PiAtCSAgaWYgKGdydWJfYWRkIChpbml0cmRfc2l6ZSwgc2l6ZW9mICgiICIpLCAmaW5pdHJkX3Np
emUpIHx8Cj4gKwkgIGlmIChncnViX2FkZCAoaW5pdHJkX3NpemUsIHNpemVvZiAoIiAiIEdSVUJf
Qk9PVF9ERVZJQ0UpLCAmaW5pdHJkX3NpemUpIHx8Cj4gIAkgICAgICBncnViX2FkZCAoaW5pdHJk
X3NpemUsIGdydWJfc3RybGVuIChpbml0cmRzW2ldKSwgJmluaXRyZF9zaXplKSB8fAo+ICAJICAg
ICAgZ3J1Yl9hZGQgKGluaXRyZF9zaXplLCAxLCAmaW5pdHJkX3NpemUpKQo+ICAJICAgIHsKPiBA
QCAtNjkxLDYgKzczMyw3IEBAIGJsc19jcmVhdGVfZW50cnkgKGdydWJfYmxzdWtpX2VudHJ5X3Qg
KmVudHJ5KQo+ICAJewo+ICAJICBncnViX2RwcmludGYgKCJibHN1a2kiLCAiYWRkaW5nIGVhcmx5
IGluaXRyZCAlc1xuIiwgZWFybHlfaW5pdHJkc1tpXSk7Cj4gIAkgIHRtcCA9IGdydWJfc3RwY3B5
ICh0bXAsICIgIik7Cj4gKwkgIHRtcCA9IGJsc3VraV91cGRhdGVfYm9vdF9kZXZpY2UgKHRtcCk7
Cj4gIAkgIHRtcCA9IGdydWJfc3RwY3B5ICh0bXAsIGluaXRyZF9wcmVmaXgpOwo+ICAJICB0bXAg
PSBncnViX3N0cGNweSAodG1wLCBlYXJseV9pbml0cmRzW2ldKTsKPiAgCSAgZ3J1Yl9mcmVlIChl
YXJseV9pbml0cmRzW2ldKTsKPiBAQCAtNzAwLDYgKzc0Myw3IEBAIGJsc19jcmVhdGVfZW50cnkg
KGdydWJfYmxzdWtpX2VudHJ5X3QgKmVudHJ5KQo+ICAJewo+ICAJICBncnViX2RwcmludGYgKCJi
bHN1a2kiLCAiYWRkaW5nIGluaXRyZCAlc1xuIiwgaW5pdHJkc1tpXSk7Cj4gIAkgIHRtcCA9IGdy
dWJfc3RwY3B5ICh0bXAsICIgIik7Cj4gKwkgIHRtcCA9IGJsc3VraV91cGRhdGVfYm9vdF9kZXZp
Y2UgKHRtcCk7Cj4gIAkgIHRtcCA9IGdydWJfc3RwY3B5ICh0bXAsIGluaXRyZHNbaV0pOwo+ICAJ
fQo+ICAgICAgICB0bXAgPSBncnViX3N0cGNweSAodG1wLCAiXG4iKTsKPiBAQCAtNzE4LDcgKzc2
Miw3IEBAIGJsc19jcmVhdGVfZW50cnkgKGdydWJfYmxzdWtpX2VudHJ5X3QgKmVudHJ5KQo+ICAJ
ICAgIH0KPiAgCX0KPgo+IC0gICAgICBpZiAoZ3J1Yl9hZGQgKHNpemVvZiAoImRldmljZXRyZWUg
IiksIGdydWJfc3RybGVuIChkZXZpY2V0cmVlKSwgJmR0X3NpemUpIHx8Cj4gKyAgICAgIGlmIChn
cnViX2FkZCAoc2l6ZW9mICgiZGV2aWNldHJlZSAiIEdSVUJfQk9PVF9ERVZJQ0UpLCBncnViX3N0
cmxlbiAoZGV2aWNldHJlZSksICZkdF9zaXplKSB8fAo+ICAJICBncnViX2FkZCAoZHRfc2l6ZSwg
MSwgJmR0X3NpemUpKQo+ICAJewo+ICAJICBncnViX2Vycm9yIChHUlVCX0VSUl9PVVRfT0ZfUkFO
R0UsICJvdmVyZmxvdyBkZXRlY3RlZCBjYWxjdWxhdGluZyBkZXZpY2UgdHJlZSBidWZmZXIgc2l6
ZSIpOwo+IEBAIC03NDAsNiArNzg0LDcgQEAgYmxzX2NyZWF0ZV9lbnRyeSAoZ3J1Yl9ibHN1a2lf
ZW50cnlfdCAqZW50cnkpCj4gICAgICAgIHRtcCA9IGR0Owo+ICAgICAgICB0bXAgPSBncnViX3N0
cGNweSAoZHQsICJkZXZpY2V0cmVlIik7Cj4gICAgICAgIHRtcCA9IGdydWJfc3RwY3B5ICh0bXAs
ICIgIik7Cj4gKyAgICAgIHRtcCA9IGJsc3VraV91cGRhdGVfYm9vdF9kZXZpY2UgKHRtcCk7Cj4g
ICAgICAgIGlmIChhZGRfZHRfcHJlZml4ID09IHRydWUpCj4gIAl0bXAgPSBncnViX3N0cGNweSAo
dG1wLCBwcmVmaXgpOwo+ICAgICAgICB0bXAgPSBncnViX3N0cGNweSAodG1wLCBkZXZpY2V0cmVl
KTsKPiBAQCAtODM2LDEwICs4ODEsMTMgQEAgYmxzdWtpX3NldF9maW5kX2VudHJ5X2luZm8gKHN0
cnVjdCBmaW5kX2VudHJ5X2luZm8gKmluZm8sIGNvbnN0IGNoYXIgKmRpcm5hbWUsIGMKPiAgfQo+
Cj4gIC8qIGluZm86IHRoZSBmaWxlc3lzdGVtIG9iamVjdCB0aGUgZmlsZSBpcyBvbi4gKi8KPiAt
c3RhdGljIHZvaWQKPiArc3RhdGljIGdydWJfZXJyX3QKPiAgYmxzdWtpX2ZpbmRfZW50cnkgKHN0
cnVjdCBmaW5kX2VudHJ5X2luZm8gKmluZm8sIGJvb2wgZW5hYmxlX2ZhbGxiYWNrKQo+ICB7Cj4g
ICAgc3RydWN0IHJlYWRfZW50cnlfaW5mbyByZWFkX2VudHJ5X2luZm87Cj4gKyAgY2hhciAqZGVm
YXVsdF9kaXIgPSBOVUxMOwo+ICsgIGNoYXIgKnRtcDsKPiArICBncnViX3NpemVfdCBkZWZhdWx0
X3NpemU7Cj4gICAgZ3J1Yl9mc190IGRpcl9mcyA9IE5VTEw7Cj4gICAgZ3J1Yl9kZXZpY2VfdCBk
aXJfZGV2ID0gTlVMTDsKPiAgICBpbnQgZmFsbGJhY2sgPSAwOwo+IEBAIC04NjksMTIgKzkxNywy
NSBAQCBibHN1a2lfZmluZF9lbnRyeSAoc3RydWN0IGZpbmRfZW50cnlfaW5mbyAqaW5mbywgYm9v
bCBlbmFibGVfZmFsbGJhY2spCj4gICAgICovCj4gICAgaWYgKGVudHJpZXMgPT0gTlVMTCAmJiBm
YWxsYmFjayA9PSAwICYmIGVuYWJsZV9mYWxsYmFjayA9PSB0cnVlKQo+ICAgICAgewo+IC0gICAg
ICBibHN1a2lfc2V0X2ZpbmRfZW50cnlfaW5mbyAoaW5mbywgR1JVQl9CTFNfQ09ORklHX1BBVEgs
IE5VTEwpOwo+ICsgICAgICBpZiAoZ3J1Yl9hZGQgKGdydWJfc3RybGVuIChHUlVCX0JPT1RfREVW
SUNFKSwgZ3J1Yl9zdHJsZW4gKEdSVUJfQkxTX0NPTkZJR19QQVRIKSwgJmRlZmF1bHRfc2l6ZSkp
CgpZb3UgZG8gbm90IG5lZWQgb3ZlcmZsb3cgY2hlY2tzIGhlcmUuLi4KCj4gKwlyZXR1cm4gZ3J1
Yl9lcnJvciAoR1JVQl9FUlJfT1VUX09GX1JBTkdFLCAib3ZlcmZsb3cgZGV0ZWN0ZWQgY2FsY3Vs
YXRpbmcgZGVmYXVsdCBkaXJlY3RvcnkgYnVmZmVyIHNpemUiKTsKPiArCj4gKyAgICAgIGRlZmF1
bHRfZGlyID0gZ3J1Yl9tYWxsb2MgKGRlZmF1bHRfc2l6ZSk7Cj4gKyAgICAgIGlmIChkZWZhdWx0
X2RpciA9PSBOVUxMKQo+ICsJcmV0dXJuIGdydWJfZXJybm87Cj4gKwo+ICsgICAgICB0bXAgPSBi
bHN1a2lfdXBkYXRlX2Jvb3RfZGV2aWNlIChkZWZhdWx0X2Rpcik7Cj4gKyAgICAgIHRtcCA9IGdy
dWJfc3RwY3B5ICh0bXAsIEdSVUJfQkxTX0NPTkZJR19QQVRIKTsKPiArCj4gKyAgICAgIGJsc3Vr
aV9zZXRfZmluZF9lbnRyeV9pbmZvIChpbmZvLCBkZWZhdWx0X2RpciwgTlVMTCk7Cj4gICAgICAg
IGdydWJfZHByaW50ZiAoImJsc3VraSIsICJFbnRyaWVzIHdlcmVuJ3QgZm91bmQgaW4gJXMsIGZh
bGxiYWNrIHRvICVzXG4iLAo+ICAJCSAgICByZWFkX2VudHJ5X2luZm8uZGlybmFtZSwgaW5mby0+
ZGlybmFtZSk7Cj4gICAgICAgIGZhbGxiYWNrID0gMTsKPiAgICAgICAgZ290byByZWFkX2ZhbGxi
YWNrOwo+ICAgICAgfQo+ICsKPiArICBncnViX2ZyZWUgKGRlZmF1bHRfZGlyKTsKPiArICByZXR1
cm4gR1JVQl9FUlJfTk9ORTsKPiAgfQo+Cj4gIHN0YXRpYyBncnViX2Vycl90Cj4gQEAgLTg4NCw2
ICs5NDUsOSBAQCBibHN1a2lfbG9hZF9lbnRyaWVzIChjaGFyICpwYXRoLCBib29sIGVuYWJsZV9m
YWxsYmFjaykKPiAgICBzdGF0aWMgZ3J1Yl9lcnJfdCByOwo+ICAgIGNvbnN0IGNoYXIgKmRldmlk
ID0gTlVMTDsKPiAgICBjaGFyICpkaXIgPSBOVUxMOwo+ICsgIGNoYXIgKmRlZmF1bHRfZGlyID0g
TlVMTDsKPiArICBjaGFyICp0bXA7Cj4gKyAgZ3J1Yl9zaXplX3QgZGlyX3NpemU7Cj4gICAgc3Ry
dWN0IGZpbmRfZW50cnlfaW5mbyBpbmZvID0gewo+ICAgICAgICAuZGV2ID0gTlVMTCwKPiAgICAg
ICAgLmZzID0gTlVMTCwKPiBAQCAtOTI1LDE1ICs5ODksMjcgQEAgYmxzdWtpX2xvYWRfZW50cmll
cyAoY2hhciAqcGF0aCwgYm9vbCBlbmFibGVfZmFsbGJhY2spCj4gICAgICB9Cj4KPiAgICBpZiAo
ZGlyID09IE5VTEwpCj4gLSAgICBkaXIgPSAoY2hhciAqKSBHUlVCX0JMU19DT05GSUdfUEFUSDsK
PiArICAgIHsKPiArICAgICAgaWYgKGdydWJfYWRkIChncnViX3N0cmxlbiAoR1JVQl9CT09UX0RF
VklDRSksIGdydWJfc3RybGVuIChHUlVCX0JMU19DT05GSUdfUEFUSCksICZkaXJfc2l6ZSkpCgpE
aXR0by4uLgoKRGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6
Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
