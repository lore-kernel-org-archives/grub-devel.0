Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id ECA04C71136
	for <grub-devel@archiver.kernel.org>; Fri, 13 Jun 2025 15:16:27 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uQ688-0003oM-B7; Fri, 13 Jun 2025 11:15:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uQ67z-0003m9-1F
 for grub-devel@gnu.org; Fri, 13 Jun 2025 11:15:42 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uQ67t-0002WJ-4p
 for grub-devel@gnu.org; Fri, 13 Jun 2025 11:15:33 -0400
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 55DCtc5x032667;
 Fri, 13 Jun 2025 15:15:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2025-04-25; bh=rD6Dva4h29pjAie4cO
 sHOE+TjgWTYzuMh2ebWI8hFl4=; b=pnvaE6uOlWQDhrvbBN+CVDaq5OOTtP6iUH
 Q6hbqsxuhXh7LHTXzubiLJokyfgvU92cBPXd0v9DN76MZHi23DLTK5qhPzL6sYcJ
 //P0tKojh/qMnueDtD293641GI4d1/O5QtldZvoafR4iRqMEIbPtv74R2q8h1Ai2
 J2417akf7XDv43Vyg6JHWtVNR/lVvmgvJ1lIWvJa/X5ta24c+CgTau3dGTrFLX6M
 vN/g1Xnvh1yEzowMeiwvLC/xxj38xm4/iMs/1wrejwvPwMDr+QSAPsner4ZoIzjA
 1efBTey8pr5GSwgQ1TApv1G1e5NxdvclGRWhabt8qNG6BqfuV1ww==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 474d1vbt59-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 13 Jun 2025 15:15:26 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 55DEJWWa013289; Fri, 13 Jun 2025 15:15:26 GMT
Received: from nam11-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam11on2046.outbound.protection.outlook.com [40.107.223.46])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 474bvcshde-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 13 Jun 2025 15:15:26 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TKcWgd1mzJzkB2y9R3vCeONHRR/M8Q8pku5kbPKvwbyetHCZPBEBktEl+t5r6wCSjEZ/cZyG1g1zYkThD3S9CxMfvCnLPQf93jDcO6AYs9gMBgJE2RIUYsNoF6HwaL01TiWmRWofjUhecj9C3R7KHGjP78IXReaWmuRTRsFk/e431ywy+EdbLZRCdA39kyqqD1o/v6S3aa0eyRmU7aO+KNkBvXO3NESohOsHynjYWk31prH9OJTt6tKLm5F41b3yTdgMP367M6tvKY6CvVValx+fUC8goO5YdBop8fe0NBOMme9mO+mpBM85nLvlyxw739YhrIAT+6aQHMGrxaynRw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rD6Dva4h29pjAie4cOsHOE+TjgWTYzuMh2ebWI8hFl4=;
 b=Q8arPjC0n3Gtm0xdsmCs0F6o0sMKBzDP9rKWCJ9LcVP+B8PgJvSz2iDQw8bvKM/IDgx/XbrEB/MNTUY8YYnJXt95r7f7QmWmrRW22Ug312H7SqA/aQ5Bq7hxa91nxcj1FXYXmnTT2HbRgYje0Wr6NzkT2bKYasQ5A545mtLIN/CcDKWXdLITjIrkwy/iTalPkOj7imNUbbx8Ed5EZlEssxvEKtezi/iWjFkO+tlSLxZsVLr2Rt5KecDvPBEKZuCCYsv2uXuA/Cz0ys4ONmOvuWovdmutq0kizv6Xx35HkXGzNO9Yg+/CzggnVX+pHuHoG0cnbrppBxdZfq/Aj1LjHw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rD6Dva4h29pjAie4cOsHOE+TjgWTYzuMh2ebWI8hFl4=;
 b=Sy3YwOa7kX22JmuhO2QfhBKO/VP+lDXcgdaDcQv9HXa+M0pxGTK98R/grTFTjmjt7TmMFlsvzyTugvhGIT1ntCiq0R66/2E44vqHwdRGuZ6UsLaOlzWss5yUiBbC76M5/ddf6cjWBpJzXAJrXxuPUI2q9MZ/jy7OYcdI38Scmcc=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by SJ5PPF7F7BBD994.namprd10.prod.outlook.com (2603:10b6:a0f:fc02::7ae) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8835.19; Fri, 13 Jun
 2025 15:15:22 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b%5]) with mapi id 15.20.8835.018; Fri, 13 Jun 2025
 15:15:22 +0000
Date: Fri, 13 Jun 2025 17:15:17 +0200
To: Gary Lin <glin@suse.com>
Subject: Re: [PATCH v2 0/3] Fixes for non-default TPM PCR banks
Message-ID: <aExAhUaNQDtZkKWx@tomti.i.net-space.pl>
References: <20250613070235.25749-1-glin@suse.com>
Content-Disposition: inline
In-Reply-To: <20250613070235.25749-1-glin@suse.com>
X-ClientProxiedBy: WA1P291CA0022.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:19::29) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|SJ5PPF7F7BBD994:EE_
X-MS-Office365-Filtering-Correlation-Id: 26021d06-639a-4bca-9342-08ddaa8d1dcf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?ywO6ZpckosT+T8dR/g1kENvdBSuomTg/kx+pV9oSd5U5OwTbVxkflhCrxMHQ?=
 =?us-ascii?Q?IgoOTTGygtA4vjuWnVZ9tITdRE2ulfvL55BedRfEGevy4vHEbpW59szZSjgF?=
 =?us-ascii?Q?BFJ5A3UOIrykwaM9/o0MsL46txcbdPhgwQ3WAMZ87OWKCqt5gRw5D2IGW6kX?=
 =?us-ascii?Q?tdsBUHnCHn4wrRqpQzAcwuK9VyjIWmk0YgDHqXM8Sr1gs2Lp5VgxOCRGnO6r?=
 =?us-ascii?Q?K+yaZ42W149AQ5Eikm7rJZyoXBWpELE74wcV8Uh4DdW6YAulm/0Ek7sXqKb5?=
 =?us-ascii?Q?w92kj7OfuzScaoqmuvdhul73FsFoQiOnuSUO9/4q3bHuH8Kf/woz+G12/8EG?=
 =?us-ascii?Q?JwHGYMMk+pPqA6owFB9N6apd3qJqquZuDrKSqea7f5hRK2LilTJGvfKC0NJj?=
 =?us-ascii?Q?Qj3Gc5QJ8roLuZhmBRNmbQcZEVqsSuh2sAIYhvKWWBHAGJJv/KyBqT/e3tMd?=
 =?us-ascii?Q?hKrCLqDnFkkEEmyM7rDEH7h21jpYCVFCvDTDyC7+2h56EWDY4bic2utp03eU?=
 =?us-ascii?Q?YtULzdUWmeGVRKjGM+N4tg4VPOHZYnak+R9diHc7yjlWkmxrESeeMDHp33mI?=
 =?us-ascii?Q?t+mdrWLI4xxg7ATBCk5i9OBtcit75UP51nZaAer9UR1KZqEhv75w9LAO28MQ?=
 =?us-ascii?Q?N1uuTJoAIuj6X+q+No4VGFMHIPc3HyjITnrHxweQIS5+moBhO89mQHMC3SPa?=
 =?us-ascii?Q?jKQ/ql6FgKPNkWa/Qn6X1edN8KubGyrVhBi7t7Dy9xecylI+Aev2RnVB9Rpx?=
 =?us-ascii?Q?THaP0rve9Y6jCAAhn23b4TpuVaPWbu8hiytZEVZXWDVF/fxb3q3kwXmBFe+6?=
 =?us-ascii?Q?GqUGQ73oa5G7rs7DCnPJJcrwOM8MHJQHfHwkHWbupwY8CDF3OZud36aGh9jB?=
 =?us-ascii?Q?nOLnlwyykHsXjvyk9j8e+juGB4H9knj9NDySirj4V4N6CgrZMyJy6rfr5aSL?=
 =?us-ascii?Q?d3NYMu82fxwIFG7mBCijI+eOq1uD4XgvYRjp8UCvrZpcJ4gbc/hRPxi4/DLa?=
 =?us-ascii?Q?ZiRWFexGMedw5MIedRmnSuE0s2c1OiBYrAmcnKVlF6mk1kFGYyRpXSvzuI3O?=
 =?us-ascii?Q?aNCCaZFKCGrcqvWhZBTVbRX0qj4yL17Jl65BRhfLhGXa/y2KGdzxk9AHdfha?=
 =?us-ascii?Q?svlWVTDfy323nWpZ3ZIMAJAvmnuQxPz2BXLzASzHOQ0UyUb8YLdCM0PemGYI?=
 =?us-ascii?Q?PGfaNUufhhnOHb76HBTRLgqkhhB8Z4oC7gkFrLXqdmHPcvBfR43zTJYxo8Tb?=
 =?us-ascii?Q?28en2Zovtglz5QfM3Au6qf1Wuux/NCa8FdnB1O/xvwtbPUEQ4BgU5YJfK2jy?=
 =?us-ascii?Q?9XLmtiaI5hsqyGfxaKLQ4r/zY3BiRbrlKc15uu+0xFAyi8PcFRa/Mv9JU0Na?=
 =?us-ascii?Q?XCPkC4n97QfjWji06GYg8dSmJ09v3atn5Mw9HqJpSG3ZPkbrqYbtwZYyn0Sk?=
 =?us-ascii?Q?KmQmAMtfQ78=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?+BlZ5j7aCjxHFfz3j2Cx5KkNJyq01hRP63hf8eDMzTs+nRrxbVADFOBYlfyp?=
 =?us-ascii?Q?EontF+0xKIe4pktzyhVWWsMCeKsFf9sTjsLzPnuH6EgsmBm34ZJwdhk78yhm?=
 =?us-ascii?Q?/lzoQmuYgxOhTX+UZDrY1NAbQgUyqnRINF5/7s5R5ZvyDsbGHe37IuO3/00n?=
 =?us-ascii?Q?t0+A9IyZjIKKime3akNYd02P1CXMsjDS6JELwq9aJ4lmOijaK0Ny+DpPiODH?=
 =?us-ascii?Q?fCKrj3AQZGp2bYbMyAyF9UDYYFQMzrAbCyWnzpUuEPj0hlH4tIff4zYvziVF?=
 =?us-ascii?Q?BHebUFQ/K2Al+9RXzINhH8YJUJjdwkUqE7RkqxamHGF2djf+NdtjwdLbEGxO?=
 =?us-ascii?Q?OxAG9zjIoThxU2fOHUvYUqlZAIOg2uMUk5iqGhnUrlR9OSrm+7y+tqH11yl3?=
 =?us-ascii?Q?Zy6oxcyuPNbns+l68NumDFQ/ezkipq6Kp/8usiWKG3+BGC1yle/TT2zCTs9h?=
 =?us-ascii?Q?mc2o69SGsc78HjgnrV4k8ywQz+R02D4+4rsWP5YYDWMJ9LnmizoXEioBSxEM?=
 =?us-ascii?Q?Xh+sBSsXmMuQ+YF/XOzCayOKkBDLuDRJ23gbzVQoqIm5dPijh2HQceB3umdl?=
 =?us-ascii?Q?9dPTcPzzB1UUH5Summ707ipcpgJjgpDFmB1i8lcEj8FQVk2+BJrkO5VWaAJf?=
 =?us-ascii?Q?mphycDDwXY7VWAOrmwxljDcBHJRbKnw9cBTbLsaQQXT2GrSzCGzg7Aud5c8S?=
 =?us-ascii?Q?67MLyvT3KCZwyV8tVyzOfxx+SRs+IHPAswQ1GcqENTdX9+g1LycgPDY0LdsG?=
 =?us-ascii?Q?wGDVDgB2oE8Qcy7FK0rX6LEVy7eKNwEKE7D/0fiqCyMJjsJxFnRVI0U7ENoG?=
 =?us-ascii?Q?qCS/P+JvU9SE0zGxCz4nIyBQpdP/W5ZgFliiCK7o5g+9nTZ4RXgVl+vgK1wA?=
 =?us-ascii?Q?rhl/ekhbrSsbC5Os4BUtHdXbEjx52LWqRKUJA3mumXvNY4cO3JAGet1LOkI6?=
 =?us-ascii?Q?iQjLmnjwa4JgjW7DDYZk9FbMEt3ac1c8ndg2j8eci+9pWoY/EO2HLaPaG8wV?=
 =?us-ascii?Q?4+H8Vsd4Hlbyh6drZz+QZs0iCBBbkk2uc5qneRsYwboOKMz3UA/EtSBX0Bv8?=
 =?us-ascii?Q?5O/9/dGdcAlQaoSQ9+6PnB+fn7CxjibyZtwVB9H8AQ7cjqS1BiysS3I2c1rt?=
 =?us-ascii?Q?y9mg0eNDQMnCDVhtlNPZyjpMA7Sf4eAPwTzjj2vrdG3M0ZaXgCAhyUN4+zSF?=
 =?us-ascii?Q?k5wNL6P8J7FLfwJjg7GRgr37rBXduc5oDEXLALZJox3sKjfznjQo3hdiDlhO?=
 =?us-ascii?Q?aU75geNHniDLIqkofK0fPe0J65AANLNeZVlUvOBJorYpqp4dBNvYP1wkdPHM?=
 =?us-ascii?Q?2AgGawWeLqC5+axEVC86O/h+tL3rgrfaoQT+i6iFtL8nKjlk0mJNaYUTr5T7?=
 =?us-ascii?Q?Wjm9xP1b4YW6CQDWjOiKQrYB+9eUI3JM1hhhhIC8trhTOHY38AcniiC6KS6b?=
 =?us-ascii?Q?ldey0bIX4vGZRF4cQ+Yhp2fJEhqMjlox7QDr5TRJnv3pi/bL1W616QyVtRAw?=
 =?us-ascii?Q?FE6i+ZDj+P4sBmsSe3FW/AYivxZz3e47O+QvO+aa1lddI0yuVaEaqFma8xZs?=
 =?us-ascii?Q?tSm6CZStqj6aFkV6NR1+dZTYfKkUg8Cw6OqblcZh?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: hbqzakKlB0B31tDAtAP2ivTFt5pYfQaEQqkGELodNqczmTog5tWKlS+INgHNYwQMzHBmgxle+1ZNJjwJ9C2UX7hAh+gEH5l+mabs3f3maY/irU2IG2mEXcNNGWY+0rQHMEnC7zDztlZjQni6YVlXZmeWVJdKbC+E+S5z0YAZJ+fRhHgLsgwVBOT2ocgt1hBk8tsRadEBSrmv+NU0JXVwWxwkmjyrxLY1Frb+ZcKfTB6g6/PE8tb40+hON3sTJqO7v2Bb7FQM3wUbhzCVxBSZvnpewT4DFvVPBeEsYuTHlbaIoGQksfA6AOkY8fOBqX8s/Yt6SEQwCVIGedx2hPhUjL7p5XmvFtAAlr9p7JDND5ZfjaQqQWtzIJOZG9b4EOx7CmuVI0bPVxEQEvlr8rZA73XSIpJPQ0HblcaTYzljJf1+50XygnkDfhV6jxAFUANj7JTleV+6noGkkm6X6XpOMkOgrIGWUAaOKx3cbSYVDXJs3vsKSDyg1ZRfyHnTWmYfUk+fObG8X022OomTJxQifhxbp9pqnScSqoj+UDXOpDW+bfOx6sLNXtp/Gxx+L8f6M98yxKqxwx0E5DLhGSyAdmITDTlAFQKph6uWb99rmxY=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 26021d06-639a-4bca-9342-08ddaa8d1dcf
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Jun 2025 15:15:22.5603 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BsVueZioV8VFOVjrz7XNV3QiJl4p4wnfcCCQ0iu1sl71Yehc5ret9YBvrRsj0TLB50BwM2SbHLUjjuc43/a/Og==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF7F7BBD994
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.0.736,FMLib:17.12.80.40
 definitions=2025-06-13_01,2025-06-13_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 phishscore=0
 malwarescore=0 suspectscore=0 spamscore=0 mlxscore=0 bulkscore=0
 adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2505160000 definitions=main-2506130110
X-Proofpoint-GUID: k2Pp2t5g4eafC0Fh_R_iOniXrjXGnD18
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNjEzMDExMCBTYWx0ZWRfXxqbjTkEwL7t8
 lUUJe23RuMJaaDlhpId3CHfjpjCRCi41PmvXgQYPBkug4WQ5TgsUxBgqGMSuZRyo/GodR5/0QtW
 HPqqpstNiyU7+x7Zr9zFj39wmqkGxRsp+ef5moU0Wqp72lUiSsxLcfTuFTISAEyZZH9D9x9je2C
 XAKpFAFwtxzpT2OZXuob8EvVe5kTw1aNbIEaXhIP4GjzdE2ETPcENFl5ahpD0pgAEa9/4hLwei9
 4YbcM5x6S18OWvC1Y3ktBes3xepc2/snx9eAsJZvpO9L/ByN/RdfR0/QKpJATtj7rS49Bi02Btj
 HrCpEaQ4v2DRLSd3s93VA/nhvsvyQjEI0QW7e28h3Ma3dNN+LcCCnmKVJUNFvo1cxQd1eYnv/Qv
 hUpMNypv2hN1ynYUj5V/zUIz0HfcvpEiiovQi82sS+39skysWRXgYKRxSVCd0nXDqjb21UQc
X-Proofpoint-ORIG-GUID: k2Pp2t5g4eafC0Fh_R_iOniXrjXGnD18
X-Authority-Analysis: v=2.4 cv=d731yQjE c=1 sm=1 tr=0 ts=684c408f cx=c_pps
 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:117 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=wKuvFiaSGQ0qltdbU6+NXLB8nM8=:19
 a=Ol13hO9ccFRV9qXi2t6ftBPywas=:19 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=6IFa9wvqVegA:10 a=GoEa3M9JfhUA:10 a=yPCof4ZbAAAA:8 a=JY5Mqv_c6hA1gsLbiA0A:9
 a=CjuIK1q_8ugA:10
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
 The development of GNU GRUB <grub-devel@gnu.org>, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gRnJpLCBKdW4gMTMsIDIwMjUgYXQgMDM6MDI6MzJQTSArMDgwMCwgR2FyeSBMaW4gd3JvdGU6
Cj4gVGhlcmUgYXJlIHR3byBidWdzIHdoZW4gdXNpbmcgdGhlIFRQTSBQQ1IgYmFua3Mgb3RoZXIg
dGhhbiB0aGUgZGVmYXVsdAo+IFNIQTI1NiBQQ1IgYmFuazoKPgo+IDEpIEtleSB1bnNlYWxpbmcg
ZmFpbHVyZQo+IDIpIER1bXBpbmcgdGhlIHdyb25nIFBDUiBiYW5rCj4KPiBUaGlzIHBhdGNoIHNl
dCBmaXhlcyB0aGUgYWJvdmUgdHdvIGJ1Z3MgYW5kIGFkZHMgdGhlIHRlc3RzIGZvciBTSEEzODQK
PiBQQ1IgYmFuay4KPgo+IHYyOgo+ICAgLSBTZXQgdGhlIFNIQTI1NiBQQ1IgYmFuayBleHBsaWNp
dGx5IGluIHRwbTJfa2V5X3Byb3RlY3Rvcl90ZXN0Cj4KPiBHYXJ5IExpbiAoMyk6Cj4gICBncnVi
LXByb3RlY3Q6IEZpeCB0aGUgaGFzaCBhbGdvcml0aG0gb2YgUENSIGRpZ2VzdAo+ICAgdHBtMl9r
ZXlfcHJvdGVjdG9yOiBEdW1wIHRoZSBQQ1IgYmFuayBmb3Iga2V5IHVuc2VhbGluZwo+ICAgdGVz
dHMvdHBtMl9rZXlfcHJvdGVjdG9yX3Rlc3Q6IEFkZCB0ZXN0cyBmb3IgU0hBMzg0IFBDUiBiYW5r
CgpGb3IgYWxsIHBhdGNoZXMgUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVy
QG9yYWNsZS5jb20+Li4uCgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9y
ZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
