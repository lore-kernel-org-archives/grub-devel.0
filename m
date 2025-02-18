Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0D012C021AA
	for <grub-devel@archiver.kernel.org>; Tue, 18 Feb 2025 18:05:02 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tkRxk-0001X4-8L; Tue, 18 Feb 2025 13:04:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRxg-00018H-Ao
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:04:48 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRxe-0005UT-D8
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:04:48 -0500
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51IGMZqW031380
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:04:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=1LvOu43dNnlZfIDV29
 6axdZpPuFqWyce1zUZLkZGB/U=; b=eXGy0SjLFgvvdvYUQ8GknhQsrgQEJb1HG1
 HZg9aWDJ7BtdOcGXJw4j6H3LZs26V4lwrzK5AjLQw04+TacpZ9hqCJJBTLw6AfE9
 AewsL8+XqoOaxRvD1ePtdOIj8FMYv6FDcxIlGJqdNUf/5Fh9NgcRBN+bLQpuAlzu
 A5z6gAC4p8UEJ3knYxs2fx+diZ264O94GLDo14WuHIkGy97OH9xwRq4HVHmk4AL0
 ZtczdgPjZFgaGfZcX0xc2lojUebHkaHGYV8/VDE/LaWbECe2Jz9ZU4D5T9DjRi3U
 h9IlcaOx74XPUrWyzwuQmyAY17WQpZe7YKuJdlXLleJgsPNQ8hOw==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 44tqxh6usm-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:04:34 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 51IGcr1K038867
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:04:33 GMT
Received: from nam12-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam12lp2174.outbound.protection.outlook.com [104.47.55.174])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 44thcankw9-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:04:33 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LrU+EborZi8g/wYi/QOREK2fokDTUwQTwPe4uSovAvJLbYllBYsrKP8XYaePpsIxU4FrU5aor4VApTwJso0bVgMcCGH4lOxWBNiqOCkqiyszWZtBbnn0P3G24uBLIGiby/MpjIrKqpxw3H1IcSSRcbSarpzIU68LlduvIIHUNCHfxdsiSCa5Efajye4XvER6aLeQyGh1WU91Fc7dgbGw2gkBvV7kiMxC/6A6NNO0q1zM5xAslzDajjRRRMoQ3RZ+nIuOg7VeWxdAtBOAXJQcE+xQCetLFnTf22DRb0hwqJfu/VD1Mfs1Bdl0zKatA1/zgxD9OVJCdFrKotp3x+7VUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1LvOu43dNnlZfIDV296axdZpPuFqWyce1zUZLkZGB/U=;
 b=KovWEywSIyaHTeTZhsCBQtysobk2npOfikhleRT2CUEV36N4eNjBkqXVklnwK5lG+FJXJm9Zkeeygf2mYquisVXNEzIY9YtRSYYdAepxpRSkoWM+jVosMlb361RBYZpybFV6edOO3ao4BcyUCQRM/WNIjqmqzuRalmkqoCPlp+JvklnQwpffyPtFEPX2tzdJ+NXscX9Aa7Ab252IBCKOBYzsgl/9KJf20sMqC8aR1l3IDwCECNznPScCQ4u3jGcol+EFDfGuoEIf+kWFxtiej1HpGOK9eChFPSZ5xqQDuyOXw5S/7MmxjskRX/ijdnFaBsOaz3m9AQat0vbJczQj1Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1LvOu43dNnlZfIDV296axdZpPuFqWyce1zUZLkZGB/U=;
 b=bpWwd8Xb7JUTASHGRRYccJ2WtPvWK+cJpnlk9lOEytJjm+E6hAqr2/BtGQg83ujVx6GQaxpS5BJEajz9dgoDC0Gw5O+DNs+rYC91YXm7+Y4WZkrhel+DNxvb/xqYnVHrM1exEnS7tKqZK8Pa8mon55qtfwDK6znE8/Mkj+rl7eQ=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by PH0PR10MB5845.namprd10.prod.outlook.com (2603:10b6:510:14b::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8445.16; Tue, 18 Feb
 2025 18:04:31 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8445.019; Tue, 18 Feb 2025
 18:04:31 +0000
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 57/73] fs/zfs: Use safe math macros to prevent
 overflows
Date: Tue, 18 Feb 2025 19:01:03 +0100
Message-Id: <20250218180119.16617-57-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
X-ClientProxiedBy: WA1P291CA0016.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:19::27) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|PH0PR10MB5845:EE_
X-MS-Office365-Filtering-Correlation-Id: 97e53f80-c4f9-4604-24e4-08dd5046b195
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?IIreYGXUbF3BzSApALJdIZQjhtiU7x5ZnNFx4Act3S/QXlC0sVm3H7lI5Mb9?=
 =?us-ascii?Q?n2i1pPo3M0l7uNQXmwupmIpPgNrvL9aeWPxkacOC7bDB/wLrwEK1aFn1kpJc?=
 =?us-ascii?Q?pcza8NsOvWkT3AHK0o9dly074j9AgqgNFEz4CH2ndfMRCKNhezTKQGBUZchV?=
 =?us-ascii?Q?wMpDUZTRt9VnHwXioGd2Akp8zESt16vqmmu/aiNvSveug8ALTWc81TdTRfeW?=
 =?us-ascii?Q?jM17ZmYucDx5oSNhQQwqpccUGSDJNU2dz5ezax3cqg5sSw/MwuopkG/Mg9WG?=
 =?us-ascii?Q?f9XynO1ZDgcPVbYgtvEtHf8HmmQQ0XgFBHK7BG9KBrGI0cfO8WQoJ6ZIycUr?=
 =?us-ascii?Q?sSvGDGDT0pyKCWctbinJgMXyAG+/TL8ubEvurD18gHNPrpAVx9tJYvcxPGbj?=
 =?us-ascii?Q?jm7JSjjtWCMGaiMg3RaMkhS0vcFAFOoOoZhX7eMGC7+idTnWqwUqSNSZSjqF?=
 =?us-ascii?Q?oOS/f/szVSk8tpTnzeEGn5fk6l1dhm9bK+JImynvvmXYDVamXDhQcSCWOmXg?=
 =?us-ascii?Q?Ej9YGss5QoI51WxcoLdNLzNVJAI/R6/E6TByznXTELoadAd5sb/agsr+KyeO?=
 =?us-ascii?Q?04ix89lE6PQJpKMFk7MuojFSwvsti3/HLXKittuTRoxaZQyOeKdPhI6eUYCz?=
 =?us-ascii?Q?V2dODlm6aIxWRCbAkwn/QDlCvCg+ZjoA7HqTxsdYbTH+UKhRJw6Xkzz5UCUK?=
 =?us-ascii?Q?sS5dePll3XoNC49KBOOOgI+PA4+Iil0KExAXZgxeby4lz10xHSGpfwMTxCUU?=
 =?us-ascii?Q?OP0Ih9UoHG+phwk4Ulhbq4sGD9eKYD0VbmYMxDVthU8unHx6a9pkIilVgVsH?=
 =?us-ascii?Q?UG/DPdJtR22A7RS5s4FZlNPARZXsIzgJcPhh2D1bv2lSzlIO3HSXSQ9/pP/+?=
 =?us-ascii?Q?2QALl+ckKKsjEL5NC162oUCV3McWQfhQqTxpWCY3xRsx0e8ejKLWzkrkOwd6?=
 =?us-ascii?Q?MCeDh1a4CcrEU1ydide0qyxsORzGtUb8BGYORk52ab4sFJApZl0fyjeyn2SV?=
 =?us-ascii?Q?7kpVWwEAS5Gmf+qfZAPZOJn6hWwMdIloC3rViUQlO3o2YVRrBB8wGYh1dPUn?=
 =?us-ascii?Q?FxPj9RIKxM9FRhVNmQLSLpXQ5gG3Bm87C7n16FPkjLxponZxMUanO/9I+J9D?=
 =?us-ascii?Q?O3CRV2d2A5aVbtcmWRO6AL/rgKzKCEm6WzT5KyLmVfpMxfv1z1BBctqgyc4n?=
 =?us-ascii?Q?wddGxdoAM/9u182BJXwYWAzKjBYpTmirIxeonCgMa3lGR3FdpPnRP8+k1K4C?=
 =?us-ascii?Q?a/i3/RcJXX2HctWp1F+oUw8xo2ykrPP25a7XaI0QzWKPOSRZKfZy7NXmD/RV?=
 =?us-ascii?Q?Bmhn0WplINpNN2tHK4dx+GMonALkDeFz6DiL+kXT+OXI2Azna7aQ3xNi1w8+?=
 =?us-ascii?Q?wSYYvL8Wtp4p9S+gFifV7eL0WHFb?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?sbVN0Tb/C+fAyEV8YNLg5ZrMri9NdGRnyrxosgcsPivQDj/WKjn3I04uKhU+?=
 =?us-ascii?Q?fphhdIgGouiWcGUKjh5BpKzTT9K+PI+myUT1Gp/7ZhznVlBUEz34XbZIuEke?=
 =?us-ascii?Q?s6VV190K7P3va0jDff2mqEvVsYn49Z8VG1XH1pTODwDthDH3apjrgsUqE6AU?=
 =?us-ascii?Q?NDjvAx83tngSudMN+Awu4cFjzAH6LU2NwaWbKPSZ7aEZRfdtlGr/vKgHFDji?=
 =?us-ascii?Q?TVCq81pV7vgwm6ZZVxzSnP+QZ2nwxit7DS0CFGuW5VQ4MY5892Lm8ki4Svzv?=
 =?us-ascii?Q?kIQD/Q+lSW2DTV7NWx4MvktdY+Yn8Qo9E+1QGAvwjfbSlsJp160PB8x4FpUB?=
 =?us-ascii?Q?wAO91BZusk38o5HDflM+Mop7Te5hiZtA/Kwugy0meMNcBfI5lBjvZs4sPhNM?=
 =?us-ascii?Q?sCLA904psEbfmULoN7NRHk+wyXkcdOYyIU1Ru/vUT1sKeEo/17qEITl2LdE8?=
 =?us-ascii?Q?EBRLkjlloI2GF1qNy6AqZhb9ZW/IAZs46DIQfoRE2qRPQqSuKvmmChsx5aAA?=
 =?us-ascii?Q?krHt0zqFIhDU3OdAMTIBJN+uM+pJOeJnQ8tMcZ/yn+TDPHPdiVPniDOU8B7h?=
 =?us-ascii?Q?U8Q8Hfq86kbb18fgwaR073ZP3Bik1CAHSyvNCBu7MNl1cQ6VsYUuS70yknMZ?=
 =?us-ascii?Q?CW9mZ2gViQoLCBhIZHHY8iHLqkUz5JP/FrP0fcUbQ7rOV1ACp+7FPMeKns3k?=
 =?us-ascii?Q?4WutzVeKAhZrh89EzRxrBetTHXQWcXHCGzZBzX3SLQ+X0kAsZme1rDGsV2FY?=
 =?us-ascii?Q?MT/51eB+dNucJZNgvOUe1FEPPMFRWkQYHZCM0PFi0ZMj3w6n2PjNJaUxe7Wy?=
 =?us-ascii?Q?wrvhBmNRKXECXVOU8Y5wd4lmFX7vUWZ2iojTg+ahgVfxfjxyPQOV4S6uGdvo?=
 =?us-ascii?Q?H+ME+5WYJoLiIssePgnL5uRqon6hBKs+PPdMH94mCsILo9jOcLADkFw62e/h?=
 =?us-ascii?Q?tHG/+PtbYm1jG8ieODILTSkxhRi581hennESXYvRAcmuZ3o33nTI4do3otn/?=
 =?us-ascii?Q?fZl7DHVLBJgLNv2rh/Fg5ENfuSDsuOKJYcg094uihee0mtDV5TYSQcKa+ZcZ?=
 =?us-ascii?Q?Qu8qJMPFFX69r6r0ofHIGr624Pgc+3/4/3MdiLjr2u9gbwA3Kbvns67uVud4?=
 =?us-ascii?Q?+/tjS5Vriyyt1xS7H/Bzn2cc19iU7gJmmgMM8jeWf1FYPc+FHLN7M4d7kWhY?=
 =?us-ascii?Q?z6/tTwl76n0319el0VZ5HOuBajbQGyL0vyUoafCEDzryqarOwGDOoU9NUk9q?=
 =?us-ascii?Q?3kMaYDeRQO7EkGNlu/aHLbw77/Q3UWdWknMFlc7qNhCyKL6E+KgKGqloy50k?=
 =?us-ascii?Q?MuQlwZHHTp0cVxLFTFvjVHSme+ruFKDofoG6gcoeJsPxZEnm+77xSSYh+M1g?=
 =?us-ascii?Q?Q/huvd76yuea94EGoSWjqWbvV4j/Zr/sjZ2n267Y3Do88pEADpAdABMdnjhz?=
 =?us-ascii?Q?gsYZg7c4OIg/Q3B8zluxsK+LyIPpgs6shfPTWKhkfle/jzskFHGVBhuIkWXn?=
 =?us-ascii?Q?zLOGgrMAesynVTG4hZzooWSWPbEgsp48JqWro5HarwTLg8/fqeHtkXsEFRvp?=
 =?us-ascii?Q?XOx7dHdW2nDpycF/wlAtUJTKJZbpWvwdHQRUfkpi5xsI6YQGWzCA+gVKIZLb?=
 =?us-ascii?Q?uw=3D=3D?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: +1kbRA93YxKk5HmMKuzwtmrVuGtGYCJQtYtTMIgUy6zR3d0YsxcNYPSNyybojN8Ojkp7K8eS1Roh/kMPTK9j4yLRvZUWGNP2DPf+8QaWfwkVb/OF+ZaVr9xzt3ysebYlIn9I2MeExelBbZStta8ES7PQkQF13fQc43ki9tSjc5lj2aiYFIkmiGpHTHIOueT4qzsaEL9449+lDbjoXFsQzhoZGCBAr99c8HJJ6izrHZ76UMX7Vm/0eQjNcQjG9I8EZBlDI5Q+y4kaREJr7xoR3FsGRsJCjOvu+MlDUOnq7jj76Ph5/xBhrig0lVdFyANAMDpso6XCjtcmTKCCB+h7Ja0A9CHrtR5DXGSotk25IlB3UPknUvEZGWsL1gS3hCcQ1n1r6mpldC2izGOPWEG6VnXJRuMZYyASTFmuXCx1B+QtMSywdpVzkOuxyce2DreLrnrq/DuVZnVBpKl0W4l3KWrmXplFmvQCRbYfzyK6t2okXneyWxMeYcZYANaT6NzN38PYmAHhfEIkmC22+/4AyUD57shNvH3iCfi7fsM8T4elK2VGzAuEe5r0hriVCn8cM9Ptz++6p6Jkccf1qaVOwX/lPtNcEed7Jtej3Q4xlo0=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 97e53f80-c4f9-4604-24e4-08dd5046b195
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Feb 2025 18:04:31.4417 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mnp180vK1fK6LLX91cdvqAtjS0TSCUjJkgByUrqnJDUagPcFTo7i7PrgYofuIVZqvs0a+DDssJ5BqjubTC2GfA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR10MB5845
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-18_08,2025-02-18_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 mlxlogscore=999
 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0 spamscore=0
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2501170000 definitions=main-2502180127
X-Proofpoint-ORIG-GUID: wvhnCS1E4wuQF6r6mE8aFgIdyCs4GRG4
X-Proofpoint-GUID: wvhnCS1E4wuQF6r6mE8aFgIdyCs4GRG4
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=0.001,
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RnJvbTogTGlkb25nIENoZW4gPGxpZG9uZy5jaGVuQG9yYWNsZS5jb20+CgpSZXBsYWNlIGRpcmVj
dCBhcml0aG1ldGljIG9wZXJhdGlvbnMgd2l0aCBtYWNyb3MgZnJvbSBpbmNsdWRlL2dydWIvc2Fm
ZW1hdGguaAp0byBwcmV2ZW50IHBvdGVudGlhbCBvdmVyZmxvdyBpc3N1ZXMgd2hlbiBjYWxjdWxh
dGluZyB0aGUgbWVtb3J5IHNpemVzLgoKU2lnbmVkLW9mZi1ieTogTGlkb25nIENoZW4gPGxpZG9u
Zy5jaGVuQG9yYWNsZS5jb20+ClJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBl
ckBvcmFjbGUuY29tPgotLS0KIGdydWItY29yZS9mcy96ZnMvemZzLmMgfCA1MCArKysrKysrKysr
KysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKy0tLS0tLQogMSBmaWxlIGNoYW5nZWQs
IDQ0IGluc2VydGlvbnMoKyksIDYgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3Jl
L2ZzL3pmcy96ZnMuYyBiL2dydWItY29yZS9mcy96ZnMvemZzLmMKaW5kZXggMjJjZWQ0MDE0Li5j
NzdhYjdhZDMgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9mcy96ZnMvemZzLmMKKysrIGIvZ3J1Yi1j
b3JlL2ZzL3pmcy96ZnMuYwpAQCAtMjQyNyw2ICsyNDI3LDcgQEAgZnphcF9pdGVyYXRlIChkbm9k
ZV9lbmRfdCAqIHphcF9kbm9kZSwgemFwX3BoeXNfdCAqIHphcCwKIAkJCQkJICAgIHphcF9kbm9k
ZS0+ZW5kaWFuKSA8PCBETk9ERV9TSElGVCk7CiAgIGdydWJfZXJyX3QgZXJyOwogICBncnViX3pm
c19lbmRpYW5fdCBlbmRpYW47CisgIGdydWJfc2l6ZV90IHN6OwogCiAgIGlmICh6YXBfdmVyaWZ5
ICh6YXAsIHphcF9kbm9kZS0+ZW5kaWFuKSkKICAgICByZXR1cm4gMDsKQEAgLTI0ODgsOCArMjQ4
OSwxNCBAQCBmemFwX2l0ZXJhdGUgKGRub2RlX2VuZF90ICogemFwX2Rub2RlLCB6YXBfcGh5c190
ICogemFwLAogCSAgaWYgKGxlLT5sZV90eXBlICE9IFpBUF9DSFVOS19FTlRSWSkKIAkgICAgY29u
dGludWU7CiAKLQkgIGJ1ZiA9IGdydWJfbWFsbG9jIChncnViX3pmc190b19jcHUxNiAobGUtPmxl
X25hbWVfbGVuZ3RoLCBlbmRpYW4pCi0JCQkgICAgICogbmFtZV9lbGVtX2xlbmd0aCArIDEpOwor
CSAgaWYgKGdydWJfbXVsIChncnViX3pmc190b19jcHUxNiAobGUtPmxlX25hbWVfbGVuZ3RoLCBl
bmRpYW4pLCBuYW1lX2VsZW1fbGVuZ3RoLCAmc3opIHx8CisJICAgICAgZ3J1Yl9hZGQgKHN6LCAx
LCAmc3opKQorCSAgICB7CisJICAgICAgZ3J1Yl9lcnJvciAoR1JVQl9FUlJfT1VUX09GX1JBTkdF
LCBOXygiYnVmZmVyIHNpemUgb3ZlcmZsb3ciKSk7CisJICAgICAgZ3J1Yl9mcmVlIChsKTsKKwkg
ICAgICByZXR1cm4gZ3J1Yl9lcnJubzsKKwkgICAgfQorCSAgYnVmID0gZ3J1Yl9tYWxsb2MgKHN6
KTsKIAkgIGlmICh6YXBfbGVhZl9hcnJheV9nZXQgKGwsIGVuZGlhbiwgYmxrc2Z0LAogCQkJCSAg
Z3J1Yl96ZnNfdG9fY3B1MTYgKGxlLT5sZV9uYW1lX2NodW5rLAogCQkJCQkJICAgICBlbmRpYW4p
LApAQCAtMjkxMiw2ICsyOTE5LDcgQEAgZG5vZGVfZ2V0X3BhdGggKHN0cnVjdCBzdWJ2b2x1bWUg
KnN1YnZvbCwgY29uc3QgY2hhciAqcGF0aF9pbiwgZG5vZGVfZW5kX3QgKmRuLAogCSAgJiYgKChn
cnViX3pmc190b19jcHU2NCgoKHpub2RlX3BoeXNfdCAqKSBETl9CT05VUyAoJmRub2RlX3BhdGgt
PmRuLmRuKSktPnpwX21vZGUsIGRub2RlX3BhdGgtPmRuLmVuZGlhbikgPj4gMTIpICYgMHhmKSA9
PSAweGEpCiAJewogCSAgY2hhciAqc3ltX3ZhbHVlOworCSAgZ3J1Yl9zaXplX3Qgc3o7CiAJICBn
cnViX3NpemVfdCBzeW1fc3o7CiAJICBpbnQgZnJlZV9zeW12YWwgPSAwOwogCSAgY2hhciAqb2xk
cGF0aCA9IHBhdGgsICpvbGRwYXRoYnVmID0gcGF0aF9idWY7CkBAIC0yOTYzLDcgKzI5NzEsMTgg
QEAgZG5vZGVfZ2V0X3BhdGggKHN0cnVjdCBzdWJ2b2x1bWUgKnN1YnZvbCwgY29uc3QgY2hhciAq
cGF0aF9pbiwgZG5vZGVfZW5kX3QgKmRuLAogCQkgIGJyZWFrOwogCSAgICAgIGZyZWVfc3ltdmFs
ID0gMTsKIAkgICAgfQotCSAgcGF0aCA9IHBhdGhfYnVmID0gZ3J1Yl9tYWxsb2MgKHN5bV9zeiAr
IGdydWJfc3RybGVuIChvbGRwYXRoKSArIDEpOworCisJICBpZiAoZ3J1Yl9hZGQgKHN5bV9zeiwg
Z3J1Yl9zdHJsZW4gKG9sZHBhdGgpLCAmc3opIHx8CisJICAgICAgZ3J1Yl9hZGQgKHN6LCAxLCAm
c3opKQorCSAgICB7CisJICAgICAgZ3J1Yl9lcnJvciAoR1JVQl9FUlJfT1VUX09GX1JBTkdFLCBO
XygicGF0aCBidWZmZXIgc2l6ZSBvdmVyZmxvdyIpKTsKKwkgICAgICBncnViX2ZyZWUgKG9sZHBh
dGhidWYpOworCSAgICAgIGlmIChmcmVlX3N5bXZhbCkKKwkJZ3J1Yl9mcmVlIChzeW1fdmFsdWUp
OworCSAgICAgIGVyciA9IGdydWJfZXJybm87CisJICAgICAgYnJlYWs7CisJICAgIH0KKwkgIHBh
dGggPSBwYXRoX2J1ZiA9IGdydWJfbWFsbG9jIChzeik7CiAJICBpZiAoIXBhdGhfYnVmKQogCSAg
ICB7CiAJICAgICAgZ3J1Yl9mcmVlIChvbGRwYXRoYnVmKTsKQEAgLTMwMDAsNiArMzAxOSw3IEBA
IGRub2RlX2dldF9wYXRoIChzdHJ1Y3Qgc3Vidm9sdW1lICpzdWJ2b2wsIGNvbnN0IGNoYXIgKnBh
dGhfaW4sIGRub2RlX2VuZF90ICpkbiwKIAl7CiAJICB2b2lkICpzYWhkcnA7CiAJICBpbnQgaGRy
c2l6ZTsKKwkgIGdydWJfc2l6ZV90IHN6OwogCiAJICBpZiAoZG5vZGVfcGF0aC0+ZG4uZG4uZG5f
Ym9udXNsZW4gIT0gMCkKIAkgICAgewpAQCAtMzAzMyw3ICszMDUzLDE1IEBAIGRub2RlX2dldF9w
YXRoIChzdHJ1Y3Qgc3Vidm9sdW1lICpzdWJ2b2wsIGNvbnN0IGNoYXIgKnBhdGhfaW4sIGRub2Rl
X2VuZF90ICpkbiwKIAkJCQkJCQkgKyBTQV9TSVpFX09GRlNFVCksCiAJCQkJICAgZG5vZGVfcGF0
aC0+ZG4uZW5kaWFuKTsKIAkgICAgICBjaGFyICpvbGRwYXRoID0gcGF0aCwgKm9sZHBhdGhidWYg
PSBwYXRoX2J1ZjsKLQkgICAgICBwYXRoID0gcGF0aF9idWYgPSBncnViX21hbGxvYyAoc3ltX3N6
ICsgZ3J1Yl9zdHJsZW4gKG9sZHBhdGgpICsgMSk7CisJICAgICAgaWYgKGdydWJfYWRkIChzeW1f
c3osIGdydWJfc3RybGVuIChvbGRwYXRoKSwgJnN6KSB8fAorCQkgIGdydWJfYWRkIChzeiwgMSwg
JnN6KSkKKwkJeworCQkgIGdydWJfZXJyb3IgKEdSVUJfRVJSX09VVF9PRl9SQU5HRSwgTl8oInBh
dGggYnVmZmVyIHNpemUgb3ZlcmZsb3ciKSk7CisJCSAgZ3J1Yl9mcmVlIChvbGRwYXRoYnVmKTsK
KwkJICBlcnIgPSBncnViX2Vycm5vOworCQkgIGJyZWFrOworCQl9CisJICAgICAgcGF0aCA9IHBh
dGhfYnVmID0gZ3J1Yl9tYWxsb2MgKHN6KTsKIAkgICAgICBpZiAoIXBhdGhfYnVmKQogCQl7CiAJ
CSAgZ3J1Yl9mcmVlIChvbGRwYXRoYnVmKTsKQEAgLTM2MDgsNiArMzYzNiw3IEBAIGdydWJfemZz
X252bGlzdF9sb29rdXBfbnZsaXN0X2FycmF5IChjb25zdCBjaGFyICpudmxpc3QsIGNvbnN0IGNo
YXIgKm5hbWUsCiAgIHVuc2lnbmVkIGk7CiAgIGdydWJfc2l6ZV90IG5lbG07CiAgIGludCBlbGVt
c2l6ZSA9IDA7CisgIGludCBzejsKIAogICBmb3VuZCA9IG52bGlzdF9maW5kX3ZhbHVlIChudmxp
c3QsIG5hbWUsIERBVEFfVFlQRV9OVkxJU1RfQVJSQVksICZudnBhaXIsCiAJCQkgICAgICZzaXpl
LCAmbmVsbSk7CkBAIC0zNjQyLDcgKzM2NzEsMTIgQEAgZ3J1Yl96ZnNfbnZsaXN0X2xvb2t1cF9u
dmxpc3RfYXJyYXkgKGNvbnN0IGNoYXIgKm52bGlzdCwgY29uc3QgY2hhciAqbmFtZSwKICAgICAg
IHJldHVybiAwOwogICAgIH0KIAotICByZXQgPSBncnViX3phbGxvYyAoZWxlbXNpemUgKyBzaXpl
b2YgKGdydWJfdWludDMyX3QpKTsKKyAgaWYgKGdydWJfYWRkIChlbGVtc2l6ZSwgc2l6ZW9mIChn
cnViX3VpbnQzMl90KSwgJnN6KSkKKyAgICB7CisgICAgICBncnViX2Vycm9yIChHUlVCX0VSUl9P
VVRfT0ZfUkFOR0UsIE5fKCJlbGVtc2l6ZSBvdmVyZmxvdyIpKTsKKyAgICAgIHJldHVybiAwOwor
ICAgIH0KKyAgcmV0ID0gZ3J1Yl96YWxsb2MgKHN6KTsKICAgaWYgKCFyZXQpCiAgICAgcmV0dXJu
IDA7CiAgIGdydWJfbWVtY3B5IChyZXQsIG52bGlzdCwgc2l6ZW9mIChncnViX3VpbnQzMl90KSk7
CkBAIC00MjMzLDYgKzQyNjcsNyBAQCBpdGVyYXRlX3phcF9zbmFwIChjb25zdCBjaGFyICpuYW1l
LCBncnViX3VpbnQ2NF90IHZhbCwKICAgc3RydWN0IGdydWJfZGlyaG9va19pbmZvIGluZm87CiAg
IGNoYXIgKm5hbWUyOwogICBpbnQgcmV0OworICBncnViX3NpemVfdCBzejsKIAogICBkbm9kZV9l
bmRfdCBtZG47CiAKQEAgLTQyNTMsNyArNDI4OCwxMCBAQCBpdGVyYXRlX3phcF9zbmFwIChjb25z
dCBjaGFyICpuYW1lLCBncnViX3VpbnQ2NF90IHZhbCwKICAgICAgIHJldHVybiAwOwogICAgIH0K
IAotICBuYW1lMiA9IGdydWJfbWFsbG9jIChncnViX3N0cmxlbiAobmFtZSkgKyAyKTsKKyAgaWYg
KGdydWJfYWRkIChncnViX3N0cmxlbiAobmFtZSksIDIsICZzeikpCisgICAgcmV0dXJuIGdydWJf
ZXJyb3IgKEdSVUJfRVJSX09VVF9PRl9SQU5HRSwgTl8oIm5hbWUgbGVuZ3RoIG92ZXJmbG93Iikp
OworCisgIG5hbWUyID0gZ3J1Yl9tYWxsb2MgKHN6KTsKICAgbmFtZTJbMF0gPSAnQCc7CiAgIGdy
dWJfbWVtY3B5IChuYW1lMiArIDEsIG5hbWUsIGdydWJfc3RybGVuIChuYW1lKSArIDEpOwogICBy
ZXQgPSBjdHgtPmhvb2sgKG5hbWUyLCAmaW5mbywgY3R4LT5ob29rX2RhdGEpOwotLSAKMi4xMS4w
CgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1k
ZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
