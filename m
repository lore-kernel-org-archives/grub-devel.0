Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 46C9DC3ABC3
	for <grub-devel@archiver.kernel.org>; Fri,  9 May 2025 11:12:40 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uDLeN-0005fy-8H; Fri, 09 May 2025 07:12:21 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uDLeH-0005Ug-Df
 for grub-devel@gnu.org; Fri, 09 May 2025 07:12:14 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uDLeD-0001SC-Px
 for grub-devel@gnu.org; Fri, 09 May 2025 07:12:13 -0400
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 549AcDRS025751;
 Fri, 9 May 2025 11:12:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2025-04-25; bh=g96wKieA9Djl0Hgt8Z
 P529jPb2a+Adc8FX0PtMflq2M=; b=YFxPkJ6ZpkieosgBx4Kw8tDJDvW/Tx8Nv+
 EGhSzjq/rRyPNvpwA/kMNLKT19Dq8LIivDIhGvp60d+jJ8FOHiWaZNTmpx+ZNrJ1
 CO42UD2lcysbvYgrLnDdDF+EffHz88BgGxnqsXevMS1f663Sp5w5MINjYK08pdOw
 470EV6w6aFyT1zlGajix3Vtiff/JmrU/6zRKpJz7MJapz8tItkI39W4G34WUTduH
 KzgkQBlCUavrjLogxVesUKeXeAx7ja5c5zBHtkwnociBr4f5cInzOJwVAXO8EgBJ
 CLKaEGE9uNTAH8FBLXzvvjfKgH5l7i+1ElaPinwDXVe+JKfYSIcg==
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 46hg3xg1sa-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 09 May 2025 11:12:03 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 549ACMjK001976; Fri, 9 May 2025 11:07:02 GMT
Received: from cy4pr02cu008.outbound.protection.outlook.com
 (mail-westcentralusazlp17011029.outbound.protection.outlook.com [40.93.6.29])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 46gmccwgj4-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 09 May 2025 11:07:02 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FeVzMW+gsf9390O9ofPeHWWcdKKs8dGghUoVj76+lQPrQKoXJBKE7V8rtLjWqcrOWHQdsrYaKJuf74PEeDLYZhfsamTx3yesyS6ybMz6Sgf8Ie+gPx3DbdpldobyxonqGny4+8xts5C8gqZTUKG84KYIlNAqkMcaRWEBKvntr9Ox/wY6XWhs4Z9jOOxYouaMJ8Y8cC/Y1LCZQPN9Fi2Yl55NGQbGZxE5Mp1O6PR7Vt1CmExhERpwhnNpG3YO+eJNCdA3GAxqf3Qs5ncnSwGK7IXnk6CjBTS5inz2PCwQk4QarIJGwFJvyIIhDyrCI+mAQhl/BG3toR3QgNG55K/rVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=g96wKieA9Djl0Hgt8ZP529jPb2a+Adc8FX0PtMflq2M=;
 b=iDQMBcYmU+fwQ2tLP+eJt7YF5o4rBIlYAVczSNTh4+16X8AuM5S68GoKnrCA/ViYxdAdLL+V8e/zDWvg1fP0K1lNVMVxVxGC6lnzIjA+Bp8nPhVer9bODVilTAxOw/ab/Z/Eh8swlDMg642XKQ5sXsUKfchPEu+Wf9sGmlh3t7xNj6Re03ogu5AP6WRHERTwSGF467uo5c+iXlp/b5Nb+wvnRblqvEJlN2GMq57n4QHFjxo0ijjNyaka/UiEWHRjLHnd8frRLLZt3irnSnrlO0g+jsS9tcCq57Bw7fn3hOvwM9/GLwBfEhSks3MxHvXDJ7zmjPNrwXj33o7VIiXhcA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=g96wKieA9Djl0Hgt8ZP529jPb2a+Adc8FX0PtMflq2M=;
 b=TOueokODZMyG4HIpNWuZE5Zcmg2T8RODnP5MNuxCWKVFKJQy7fMQfHgJSN4o/SDZp6Qar6uCbj9Msj0LShVwiMgFNzZys41aMmC6TQMUkCHj4RpeizgczAqc03K/nWlubWtBfF8WpalO3iG3rDTqzdtBbEaif61KAjrBZzU+Bjc=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by BLAPR10MB4980.namprd10.prod.outlook.com (2603:10b6:208:334::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8722.21; Fri, 9 May
 2025 11:06:59 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b%5]) with mapi id 15.20.8722.024; Fri, 9 May 2025
 11:06:59 +0000
Date: Fri, 9 May 2025 13:06:53 +0200
To: Christian Hesse <eworm@archlinux.org>
Subject: Re: [SECURITY PATCH 00/08] GRUB2 vulnerabilities - 2025/05/08
Message-ID: <aB3hzSE3xVRAFrNZ@tomti.i.net-space.pl>
References: <20250508170214.26577-1-daniel.kiper@oracle.com>
 <20250509094705.22a08d2d@leda.eworm.net>
Content-Disposition: inline
In-Reply-To: <20250509094705.22a08d2d@leda.eworm.net>
X-ClientProxiedBy: FR0P281CA0217.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:ac::9) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|BLAPR10MB4980:EE_
X-MS-Office365-Filtering-Correlation-Id: 21c8c286-1f82-48f7-d4de-08dd8ee99e78
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?JTw0s0vp0iFwYURp7UVkUqECzT44NKr50PIpSuppidOr6KeDeBgCxKPnGIit?=
 =?us-ascii?Q?jIF6WwP/O5eRA47bDJNqt3qt+4WJZwUBuxQO7SWMD451gL7klazCkbXWove+?=
 =?us-ascii?Q?limcL7Cu/f0FLXca7bxV2cgkWfDXHOPS+NW4FnmVtFVzxglTwHUq/mcIJ9dg?=
 =?us-ascii?Q?CZ3H9I5RkzlVDttlcvDesbeMc+fqC+TxtE/iV/Ub8VvhCXCzJffatdJoZMxf?=
 =?us-ascii?Q?/rUpVM2RNr09o2Gs2zE+gPTQSQyqodydKQvfcJGxwKe8Pw1gWgMIl+noi6DG?=
 =?us-ascii?Q?xwikj5Jq8ojOfMKGOZdLJ5cxKPgwARHHHvv/2zGMEtiD8Wb6RgruXY3AM0aN?=
 =?us-ascii?Q?M7h216Y0rO/nxWHANSlNpnSL9+8XTohUsL3XiXI+VVNGuxErPSrnXwg+PzHN?=
 =?us-ascii?Q?Jrs8K6HpOB+aEFOT9OsidDChrPCrKRgpHHmk2cWOBptsCjqZOvr2IZCOuM2K?=
 =?us-ascii?Q?FBZLBf89wZQQGeal76ozV7ejGO9vSAfYL8UI4f8RMPY/Tc8i3yG6f2/H36Fm?=
 =?us-ascii?Q?WBoVIT2TDaW2tjOXHT+YhLEPmmuJcdlCeMgeuqNucn4P/NNjzRCP+0KHdW4J?=
 =?us-ascii?Q?IFPAT2CYmv9/K387NKDWougmfZVFab9BcKdVT5O7S3n66husHl+JCqcfNo6C?=
 =?us-ascii?Q?uWtbhbj3nCiRAsw47DaF6AXDyqpyxzHE7DklnKM9Y+bjvvPJj1FCEx7JOBEk?=
 =?us-ascii?Q?ezqk2+5FyASQczHZjiCqWoQBJTiTgfUNRIdwHrFGtpDHGPmDNo5rfqHe/kM5?=
 =?us-ascii?Q?vLsjhS603fT3ktAe2UJ5Nv3U9w5c8q89+AKKmDLTYQ/2KzqKGLFeRI21+9JI?=
 =?us-ascii?Q?PhuUNaJgPvqtklIcRHbWv63+LkwB2+FpIencRqLZv4UUc68DsGuAHZ8f/ej4?=
 =?us-ascii?Q?jPQy7BfitoYEkOvajy/dfGq32DhQxvIPCPEdcmsFcq4aWo+6mPX7vDUQ47Y+?=
 =?us-ascii?Q?jQGZdevJLlsX5vThlRf0hkbgE/FmycnNUfjuNEcJKmGQUJUNy/PIkeUsCdzk?=
 =?us-ascii?Q?xP5HjUDRMCcmWbt3qSlC6H0jDdFqCGFQemEZeNtcMaYdct5PY/RY/7vRD985?=
 =?us-ascii?Q?Lpji7QGa8hecfENWogBtovRvlRnI2DBig/pfBU/SPJ5QbNTFJ8l2KBOVQYHe?=
 =?us-ascii?Q?D903Si/2YsCvu2YBPnWDURC0G1/22LHvWxd2eqDjr6VOTnyocpNOy3Zls/zT?=
 =?us-ascii?Q?UVCtGoS1N9Zzd1XLap7rr2NwqWXJ4UVg5ESEzlAgoReoxmxU9DkRKcqx0Ept?=
 =?us-ascii?Q?QGwLPvU400Cy1f/lRX90UBxWAc6LY5m9GE16CvbwOk8ShTaol6QuriAdgdaP?=
 =?us-ascii?Q?KqCNDAdkfrR9+dxp342bmD46Vlt7VeinTza2DVQatKbadK2ZGzb7168T4TF+?=
 =?us-ascii?Q?shJSCXI+J1EACffvn5HO5q3QTd+yZkJfTydzYU97UNn/NDWbZ/N9XF+eSwcs?=
 =?us-ascii?Q?eBa+5+rJbTY=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?JLDnUfXgLoNN5PJMtIN1tImgI6WeUiMeQfo7iRG6WZaZrkaZnkD4KWnUshQp?=
 =?us-ascii?Q?nkwmY124R6zqY/CefiauPG0vuldgTj+sUX4HCKwQ49Biq5cLilHXUzVpGhdv?=
 =?us-ascii?Q?jakKGJfJlulfozjWxGomMcmhEHd0D0T42hmzT+UxeEsYjgPZMb2RmRnjmwo2?=
 =?us-ascii?Q?x2Tyaopr7/z/YJ9QH5yrI5SpKWFz+/oLoiGGXz+SP7UB5AkVCuwfFX3BmIaa?=
 =?us-ascii?Q?uBB/7JXA/Yhx/rv8GMg1htF9Sp+rjUwGqfJDxqcPH0vAy9bf4nwQIgs/QUGS?=
 =?us-ascii?Q?kG6B37tEjvwzr61UapQjRgdC75k43oWeq8fTG3qYE1DnXbVY53h0ZHs/6XAq?=
 =?us-ascii?Q?hIU7eHaoyxf1B07j7VAOqOyhCilDv7ZR7DlAy4FiI9UHFurQaQWPjXCoiWQg?=
 =?us-ascii?Q?kra0BenMFAr9KWRIEBH74wyFW0MdXJ31MIIuJG4sWf0dl6o6oqs6lUoMRbCW?=
 =?us-ascii?Q?SBwBNHH8tSWyvyWibdXnCkafNb3+g4ubZxtv0Cz8BpHtdlI/z11bnYo1cjJO?=
 =?us-ascii?Q?G5Brc3KjkgVW/yHB0HPp1wFw+2aUgXtezCZ2j30Rlh58vZ89hANJdsOugjTi?=
 =?us-ascii?Q?H28xIwjP0yWJZpBja9dyWW0c5BdmUiv6owYep872zaRXmRNb1wrwcvSWVcOJ?=
 =?us-ascii?Q?grWqqr1+cnAkTCJYuhLWM/FDjcZpyT/ZU559Z0oYD2kg2SEBJP+RYZ5/0U9k?=
 =?us-ascii?Q?cnw0jnPkTBqiTf0fQlV8ZEQvUdQwPAl5HkIzhAo2TJKZAc+uP39Lc2PM01nD?=
 =?us-ascii?Q?wK+anijD96Bt51FZ5mNzOmXCKCUSiG2iglULbKTufJF6D+YOGpD+oTn8PqS1?=
 =?us-ascii?Q?M/Os8TPti6s4Cls01PBaY7p/hzbgE2SZJbd4jod5v+ZnXyHmZHOmkfPj6UIS?=
 =?us-ascii?Q?GDQSHITuEH4D8zBbO/qgLH3loQj6Q6R8CGqVvbzmLUwpVtqn8lzFwsmGHQXi?=
 =?us-ascii?Q?407W5yYV722H6uMMQC1h71M0/trCjyMTqg2ymW85MAAkXLrom+6QLm8epw8u?=
 =?us-ascii?Q?AT2qSTZHAvCjyaUsp+VlLTgNGl+0FKm4zcUhbsZDK0dJDUKcAwD2HeA4TmyL?=
 =?us-ascii?Q?WtLRAXIQnv2LXhMw0xqrSpzo1iXuClr4ml1jCgtrJINCiu5E2RulrJ6EYRyK?=
 =?us-ascii?Q?BP3SXfCSxkDdX9NNu7GQj8LQcYO49Qu43Sqt77gZcVcJ8Ie6USqp1SO2etrV?=
 =?us-ascii?Q?lW7GQZVFjwnQJZ8LTsQT8eJoAOBmwHf+xEaZIGu/WowINxnuLk3Iaj7jscjT?=
 =?us-ascii?Q?s2spkX4oDzHt5ZXDTgRxlAcORAvyCxHxkzw6k/DkEvOtwMBGWOTPPuuY3aP1?=
 =?us-ascii?Q?ja8ZkLYeltnVQmGXEquId0J6lEmDEM06KKrF8kNnLFFX7lFNoedIEcn/5aWj?=
 =?us-ascii?Q?3mwQZgFpJo0i6w9RLrx9tdNkKKTlc6sCOQsSTflybr/foo/U7WdKLew4MpA3?=
 =?us-ascii?Q?ien7q+5Z9kct8D4Ylt55EDasM1kRLSzf5chMbevteSouaSwlgEPahIZDNvU1?=
 =?us-ascii?Q?PN+xVXrhkoMZCfCT416fJ+4wkpg1w8/FBLuVvgXIcmaVGBijXooWxVtNDUWR?=
 =?us-ascii?Q?tBsfxvDeN0a48335m4EvCrLor6SYdlAf6/jnPfp4?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: j0Am48MKjjveayHWxBVRGhdDVRkgSL1f1V7f9bKO8No8/z1vjPNOIhc04BzMccHAKV3cFO/KWMH1A8SB9QFKXS9/Q+54ne13qSaD7VFtAkLGFMkKNxB/ZutInn4skGmnVSlpWVoCUd5LfO0McVAe+Ogzyf+W06qSSi92ikoCqE5yDMPa75RCtxLncdLZVXtyQxSg16qSw09Qj/m5Y4SwkzOnvgn2DUUIym3tQjdXRWwE8mUWFRCcXMHW0HnD2R7C1SsEsliwzVsnpzTl0eqJawCJVi2aSRmWAy7i1k1l7LozMQirTn97ptqjCKVzT4CUiMIdM/PbGyRoT5dMTYTByMIIMKJu9A40yfZKf905sxLkjFmUVoN2/bwgKQappa1YeHNlaWqZS0qAYHrkNZjRz3tA9EWAIDM7JfifcZQxTAuA4wuuyJLCmmU4gpbfhhL6M5UUMHaoVDzTB2+s7VG0ke52YLbJbdfKLmB0wJsmZJkSQwFis8Y15W/pdZS0yV54VoTS2c2lrjNRKLlUbdWGg0HzQu0kFd6whzH5nNPMu1S3M+/riHqLB6kQQkAPg0yfTHQDoHbAyjliPFzjm/wqzLeOJ+CSkIGXPDDjNNUE9+c=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 21c8c286-1f82-48f7-d4de-08dd8ee99e78
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 May 2025 11:06:59.5746 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yD1x1jpJsnuv4nAPhWs4hjtj2/GuxD0nkqyA1xunsbqJRW4chFEXKd2YuPKMTHMYCR0V/DcpXTZy8Y6sV5K0aQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BLAPR10MB4980
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.0.736,FMLib:17.12.80.40
 definitions=2025-05-09_04,2025-05-08_04,2025-02-21_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 mlxlogscore=999
 malwarescore=0 bulkscore=0 suspectscore=0 adultscore=0 mlxscore=0
 phishscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2504070000 definitions=main-2505090107
X-Proofpoint-GUID: _skIIq646Pzvl12_eSOjAL_MXA-HPmiy
X-Authority-Analysis: v=2.4 cv=aelhnQot c=1 sm=1 tr=0 ts=681de303 b=1 cx=c_pps
 a=qoll8+KPOyaMroiJ2sR5sw==:117 a=qoll8+KPOyaMroiJ2sR5sw==:17
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=wKuvFiaSGQ0qltdbU6+NXLB8nM8=:19
 a=Ol13hO9ccFRV9qXi2t6ftBPywas=:19
 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10 a=dt9VzEwgFbYA:10 a=GoEa3M9JfhUA:10
 a=mDV3o1hIAAAA:8 a=yPCof4ZbAAAA:8 a=krJORNY4TUQM9nuYzx8A:9 a=CjuIK1q_8ugA:10
 cc=ntf awl=host:13186
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNTA5MDEwOCBTYWx0ZWRfX0cj/UEfQNXuQ
 H2mG3XzCqSQsgdPKz7OTRk8D6tcc56eliypwkbNmyr7ScVzCR4TNbkXNFnhlMpy6OTceoEvMwom
 bATEqXw/H8gmaJmXIGm0rD3+V1qgF2dvoGYD4qxLn4bUqXpYhNu/HmHwp9JmBSBT2c9iEu1Hl5p
 TflzfT5NV5zGi0SFUMp3b3yRDQwZuDjwC1geENpZrlHX0dWFWPItOXPH0pIqif94XYmcRAVM6se
 Faq0rR5GDq38t8JZdtYUvz6hnTw0eeK6sAvWmdQRMHV6v1SVMVnxhWhqlfEKdSWLkEsL52YHZ8B
 6z7WrrCg91xVFcHQ2NK67+JTtputpK/4phNhyuPO0vN1aY5TLqWfTyHeExNp/pyjIklwbhaVxP0
 0tpEhro1B0f9FAsuTqhOhd9nup044RrgaxQZJ9XG+4LqPnb9xdqVfGALMkw5x2ODXQJaD97p
X-Proofpoint-ORIG-GUID: _skIIq646Pzvl12_eSOjAL_MXA-HPmiy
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
 dfirblog@gmail.com, glin@suse.com, mbenatto@redhat.com, mchang@suse.com,
 meissner@suse.com, tpowa@archlinux.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gRnJpLCBNYXkgMDksIDIwMjUgYXQgMDk6NDc6MDVBTSArMDIwMCwgQ2hyaXN0aWFuIEhlc3Nl
IHdyb3RlOgo+IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+IG9uIFRodSwg
MjAyNS8wNS8wOCAxOTowMjoKPiA+IFsuLi5dIE5vdyBhbGwgdGhlIEdSVUIyIHVwc3RyZWFtIHBh
dGNoZXMgYXJlIGluCj4gPiB0aGUgR1JVQjIgZ2l0IHJlcG9zaXRvcnkgWzJdIHRvby4KPiA+Cj4g
PiBbLi4uXQo+ID4KPiA+IFsyXSBodHRwczovL2dpdC5zYXZhbm5haC5nbnUub3JnL2dpdHdlYi8/
cD1ncnViLmdpdAo+ID4gICAgIGh0dHBzOi8vZ2l0LnNhdmFubmFoLmdudS5vcmcvZ2l0L2dydWIu
Z2l0Cj4KPiBEb2VzIG5vdCBsb29rIGxpa2UuLi4gVGhlIGxhc3QgY29tbWl0IGlzIHN0aWxsCj4g
NGFiYWMwYWQ1YTc5MTRkZDNjZGZmZjA4YWFhYzA2NTg4YmY5OGQ4MCBmcm9tIEFwcmlsLgoKTm93
IHRoZXkgYXJlIGluLi4uIFNhdmFubmFoIGhhcyBzb21lIGhpY2N1cHMgcmVjZW50bHkuLi4KCkRh
bmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1
Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
