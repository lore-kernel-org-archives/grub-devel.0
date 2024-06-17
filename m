Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id ACFC3C27C79
	for <grub-devel@archiver.kernel.org>; Mon, 17 Jun 2024 15:01:01 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sJDqW-0005NJ-E7; Mon, 17 Jun 2024 11:00:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1sJDqS-0005Ms-Sl
 for grub-devel@gnu.org; Mon, 17 Jun 2024 11:00:34 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1sJDqM-0002Bv-Ge
 for grub-devel@gnu.org; Mon, 17 Jun 2024 11:00:30 -0400
Received: from pps.filterd (m0333521.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 45HEBUBj018097;
 Mon, 17 Jun 2024 15:00:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 date:from:to:cc:subject:message-id:references:content-type
 :in-reply-to:mime-version; s=corp-2023-11-20; bh=qcNQSgoYE2AKY8o
 Zwz9qA+Uav0Pua/bteWc8pdaYPtY=; b=LkQ96pQ5qMIEp4oihB5khOGBi0U2Kzi
 kqRCCNmWv0qL9F4yQKhyVc9aQ3AT4KlSUjwaNZojzbWg7iXGu8EimDeBi0FGBNxd
 NrCA06JlJ17Lbk/iPuKiB5007bK0P0tJVdHqVNwyFsDmcabZC2cChkba56A66QWy
 35RFxVTehPx7sdr5iV5WubxSUPOi1tgMTsdhEjViDBQfpn+J3+170UY7Em9m/G1j
 mWLvxnHB2Rbnbicn13LUIsUxLpbNU9HytuRc4NuIuO2SNC4YXEO3ccVXObJLNT/D
 EndZYpiQ4cG9Qyaf5mHNDCvduphnhvCtatpt8eS2rr6EkLBcd686PPg==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3ys1veavwt-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 17 Jun 2024 15:00:17 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 45HERqbA032890; Mon, 17 Jun 2024 15:00:17 GMT
Received: from nam04-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam04lp2174.outbound.protection.outlook.com [104.47.73.174])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 3ys1d6jtpc-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 17 Jun 2024 15:00:17 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=CUxOsKXJJRbJ8tS+BKz8AplA042SJ6GftQ6qtVTNTcKkGaLwGnYhDltLM6SVyPLane7Vf3itGyETQZjxsvZc8DjiiSZPLTJmAklWnUhvg7OgB0/hMYLtrI7bAbesOfiW33AMBVIW+5x7AibQ6hCruzJqp1Mu8P39YTcBMHiDlSGUZvUhwwjUuLfvENZV/dYol1JuIgg0H0U6x1q/X3cwiHQixE3ClbdPLQ8kG77EOVDav1qTEKJ6qiZYMgRIq2hdhE8RNTMPPWmbDymhlMaIQzTk41EzcDMjzlJMRnHfv5qwr2UqEykFOjEnJH/WfN/5+M6qy3G2rYxr2DEcgJgrHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qcNQSgoYE2AKY8oZwz9qA+Uav0Pua/bteWc8pdaYPtY=;
 b=Q2VmvYOdKVz44PzfyxBVfSMRAr3P6ymodj0dxzH2PIyGcOXm8jhecXkV+F4lloNnEUe0RDA0GUzvHpq9nUK+Sk+6GFVmi1GnFaiHO9p93HbPjwFH6oVtP84CY/PVZpt2qRueluEMVWoqBA11zoq7keVU83Wj4LOGfzLU1ZlV3aYDdwuRc6eOoRHGmjf2saNJH4KzzynYXhfev1AHqsE2a8e18pcKpK7MOdfq2kM2PrOIKTNcNILrvkgnnbesMfZdLqts7FJpKX7o5q8MkwMdHyQdhSGvmGcnLR8QuB04IVo45ZERQpz4yhJ78jQ1Ff/vRMg7OMhIUi9Q3fQCKLfALw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qcNQSgoYE2AKY8oZwz9qA+Uav0Pua/bteWc8pdaYPtY=;
 b=EbN51om9la1Uq4spHgg7AdaXNYpfIVWWFdqs1ruvogmr02lH2WK51Yh9oe3Qh53xHGwC0+6h9jBYpfWGpPF6l1LAnboBpnBErq9k1x8TsxkuGjr4jQQfVrP/n/BKzRjZVibIw5vy7okgPRGq4XdTXaqS4VwbMlK7wMFRQihA37c=
Received: from LV8PR10MB7920.namprd10.prod.outlook.com (2603:10b6:408:1fd::10)
 by SA2PR10MB4713.namprd10.prod.outlook.com (2603:10b6:806:11d::24)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.7677.30; Mon, 17 Jun
 2024 15:00:14 +0000
Received: from LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::c7d2:7ee3:c9c8:296e]) by LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::c7d2:7ee3:c9c8:296e%4]) with mapi id 15.20.7677.030; Mon, 17 Jun 2024
 15:00:14 +0000
Date: Mon, 17 Jun 2024 17:00:06 +0200
To: Gary Lin <glin@suse.com>
Subject: Re: [PATCH v17 02/20] libtasn1: import libtasn1-4.19.0
Message-ID: <ZnBPdkEuiKHQqIgY@tomti.i.net-space.pl>
References: <20240614064553.21614-1-glin@suse.com>
 <20240614064553.21614-3-glin@suse.com>
Content-Disposition: inline
In-Reply-To: <20240614064553.21614-3-glin@suse.com>
X-ClientProxiedBy: WA0P291CA0007.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1::11) To LV8PR10MB7920.namprd10.prod.outlook.com
 (2603:10b6:408:1fd::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR10MB7920:EE_|SA2PR10MB4713:EE_
X-MS-Office365-Filtering-Correlation-Id: e4970b2d-8347-415e-0c09-08dc8ede3154
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230037|376011|7416011|1800799021|366013;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?B4meED77jEhLauDtHpswBrdkg3enRusnrj5U51Ukqd9ENa6C2J4mwANgGcKj?=
 =?us-ascii?Q?lfDfrA7y6tkIhCUvhlo+46lb8f7BdY1ozCuGdaOwvMPjN3qwPEl8Z0OojEYl?=
 =?us-ascii?Q?gg1eRxToOAk9qAZ+qUdRXgsO/qQGcjJEEstJxazQwNcOfk1dykWb7Hfk1jO+?=
 =?us-ascii?Q?0L3rvCz53PrT7vapGI17XSfqDApEdFnGchM0QMmNKNHZauwuxlf3Kj1fvk7d?=
 =?us-ascii?Q?3zc71ihqCruownlnWZXkeFjLlm1gYXvpoO0kTI0TIXUBw5spNeJe6pht9dmU?=
 =?us-ascii?Q?cHs5WNFl6iqGE5vW4hY7ADAY933lidMaBdToBSyMPsIl48QZf8JT8rkZ8rrm?=
 =?us-ascii?Q?kqZZoZOKbpUb8pursjQY4UFsL4Z32ZNjrTeDI2RbhfdNcPS01/QU4AfTFxgT?=
 =?us-ascii?Q?V5hE0YG/5pW+Q66fdpHc7yJBmR3sTj/hG10HSndFuQiYKfORJ/Rxtox/yMh1?=
 =?us-ascii?Q?junwRs0xxylAKUVdQK4tbkF9nAd+CcttF7x352hZCjdGVubSd4n7EH3+5Hf7?=
 =?us-ascii?Q?bow7upDZk7ipvFggjhw7j5BAanPSO92CYlomSsVWINh6xJGYdvez4pMPVHXN?=
 =?us-ascii?Q?oj3IukEIKB/lHMorwqb49oSQ+eCxUAclbgIjZQs/nfBf+gxd+O+hKF2InoV6?=
 =?us-ascii?Q?EA6bLPP/aSkkLCVGI4VuZ5IyLjMevcp9DMGnjdyaHUIFQBIEM2TwaiZIWnPL?=
 =?us-ascii?Q?+uddZKORqLmxNcNq60dDdN6hV2wZoBQJUuCGGuo9lJmcErAxaRX2Yw23eqRq?=
 =?us-ascii?Q?jKML42vzJvmE0LLWgGZDaerLCcu4HW0qM4Um065N9adZnQn7o5MURpMKa8eh?=
 =?us-ascii?Q?4Zlr1xOScI2E8u9fq9QxUAl2OhdNPtIi0ETsmabINkJV5RPdqADcC74n42UD?=
 =?us-ascii?Q?leUVY4L2J/2DgsBrDJqNYcSpXfgHh+b/lKoUTpzwy051qX3SIEGXFUsHpqTQ?=
 =?us-ascii?Q?ZksdHxCk1xT9lI5XoydnDPmI2s/m2zX9IGfONPVx8ml23ctR/cBbqKm5PoIN?=
 =?us-ascii?Q?tuHuc/0rOJyUoG+X8nzW6Rq209TnIT64l3xIQzmGkhuGj2ihNDle+wzNwkOi?=
 =?us-ascii?Q?3sMGpFnJbL4yXHthZyV4Y4NsLFQAMVi8KGMn6tII7F2vXA2kgPCjlHJoZRNs?=
 =?us-ascii?Q?0AGvCHhkgVmXZ/yJMM4wZWOc3Mm804DbPeoYmDP/0ETjSZbDqLmJv0gmRCbF?=
 =?us-ascii?Q?TaRB5dfpLOiOZBRFiBoVVDZXj6sQxZFKcN6s3Ut6fgAaJa/xnUVcYfEDEPDB?=
 =?us-ascii?Q?Eg7K2d94Z0D6iaNNATrC?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8PR10MB7920.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230037)(376011)(7416011)(1800799021)(366013); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?FClhY9FYrmyuA1VWmiPTXt4c61uVhBm3/Rlkz7WCZycU6e6BEE9+q6E6LkBm?=
 =?us-ascii?Q?Ow9rlsTDsEpp062FqD2hHqceWz2ReurmymiaOKI8R4iaZUy7VV5BDSl5tAJH?=
 =?us-ascii?Q?kDPqaP5XAGYAcbXBvtVSiS0xmrQbFZsQ+j396hT2klQAR4hfpnBqxDBeFPuz?=
 =?us-ascii?Q?ShOmPfMqmtXxX28lxlVYoZsXcaZr6x4qQs5XA5Im6zgr3grjXJlpPxthAN5/?=
 =?us-ascii?Q?kbtYPJgsavSmnDm9572Kmt7Cq50rFo6ewHrNFqwm712KQOTloF8ESLsutaZU?=
 =?us-ascii?Q?15rgzQJMGSi4VqMmw4iGq2IZIbSysgOx5Xzn1ikot+NXkQqcLs5D0Eu/Z0qd?=
 =?us-ascii?Q?krKhnt9HEHrB9JvjFYPCGpq8tgDSWZ5aOrZOm2u2jsgAmrrQY3r+L4lZ0fjC?=
 =?us-ascii?Q?7+vgs7WmlBnffONRF2SIo2mMG2fcFIKwCX9cer7UdSYO+EYfML0C8nvQffYd?=
 =?us-ascii?Q?8ewFyzC71GrQZJHNEV2T4IKF5OF9KvXqSgFTv8FYcc1iaNhYgEB8/ABo3mj+?=
 =?us-ascii?Q?67YXAQybgPJRuwn8k96qS1jS26hcU/HFHBaW6jEWyP59P2xvJYHA9PN4+zGE?=
 =?us-ascii?Q?Qc2ZLC1prDQd6nFvIcyIHtIwx5azyab8sIYKn1fTe8Q0fGd/T/D7Pvqhdx5o?=
 =?us-ascii?Q?hioASueVlHQSU+07PlTv4Dbm5B7uqzX8MgANeTU2Dq/EYFWkVeVBr/3wnwj0?=
 =?us-ascii?Q?VSthZppIHGRFC09FYnBrGN5OKG2jX0DrN5AM+++7nuWI9/B/qcN4soTEBzFE?=
 =?us-ascii?Q?4+oVg2fN6Bc3VFq1X+meh4iZH/rthKRc5FxQ64GFxbHkmQc2HtyhSAE1A9xt?=
 =?us-ascii?Q?3sNTOv8r/+rUk5m8d3rYv1h7Ft/Uv2tBKhr+2q4BZBq79azoEnG5KX7TPAkD?=
 =?us-ascii?Q?npI1xn9MWOfFv8aWEnSk0e23mTiDb+NED87xycTH94170KuG5aODt3IM0Nvb?=
 =?us-ascii?Q?Galmf69kXkEOA86/jPBslgr9ZFMcK/L6F+JVNs3O417vOT/iZa4Sh3rGSNlH?=
 =?us-ascii?Q?/+RHCMUw/5IP1NvefMknSgYrUaC8qarT4e82cFeQG+SDcyMc9uxie1sZhmN3?=
 =?us-ascii?Q?5P1QekmPdrN23b1XrVGdACRx8X3MlUOwz4rF4UClt7HQmo+b8RP9ykhyc6Xh?=
 =?us-ascii?Q?yYM3EaS/W2uBcHDNtCdxgI/VEZ7YmmbEG1AFVUhb0Hg4kXREQhm6KTG6ONH4?=
 =?us-ascii?Q?L5UY4j/B+26kqp/rgfbb2OW+m6F5Td2WPRNdJVRmgxossymCcTtNV14iDVnP?=
 =?us-ascii?Q?grnEi9nr4Iy3g7fBBHw6gBG3pFgzfPQgHAPv/Zld6Fzwo1SHj3JVWGbV4tAn?=
 =?us-ascii?Q?jQK4R/eORyfzpIyOISeVYe69NG09I32ahCcPGSUZjw5sbNOa6Trs8pG052tZ?=
 =?us-ascii?Q?QF2LXyNsNhnK7/hfRYiULm21DbCiCmLIw4nmuEI6iJhyx0oYOAfq6uEMht5m?=
 =?us-ascii?Q?NYwUzW8H3fheqEaloYulH2HzeLnZE2ypIM3rTyPzml1gAiBaelhudlb2f3RY?=
 =?us-ascii?Q?3EvK5krS+nKotN6qcubJLuGxN7ARNzOZjTvPvBkbfBZPYFzjzTbkBJbss9Jb?=
 =?us-ascii?Q?3/uzvQSWLX0KmzecuKO2i1VfNKzrQSkn+3OgBNJx?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: J20HZq5iW1e1+lKzX07K5HLkcb3Wo+v7vmu77ANQt1o3X+b/hLCu9zkOTKU5eULnTS/SRJFSDHYbecZtLsB8PR2uDWTqX4oYuoRlJgHftLNC+/IEJuXnr3BQPMifScXvEQyVXCXgdIy3jiZueXfIE1qpy9LATt37o11inngcS5pE4YQHbz26SRVVU5nFpcCXcjGiWV/5qd1uEE/HjXncQuNtlNP8IyP26vefqvwhVv1UVswnvLxpWm+auDyqXhMhH7IuHvdxHP4gpcdgOQxHr+2rGWsOvQ5ARUxHCiqfs5A4YFjFGnpULYZWS/VZwHvu5WsQblz2DcMk0qwvFukdjBP6dAAY2+Z4UtVqN603UCMOvmCaW45F5VtyaBkJxgEuF6mhfXyGVF/Tguy86ejzwu7IGL7/VVxrRwKr6wbXYHXr8yWywn+3g7DucHnMDp/YL4/a9USi0Avpw4hd5XmScevGvVZeOm2R7fmbdJOQ0XF7eUJatUWhq6SdDCooYEmS5RWb3f/YHAGcychWO+R4AydDhpiXlWp706uBKa2PKUV6+3JbNyqgol3qUUkVKHhriWlaj32au+rqNZo85ZRlNlvNSpyhPyS5pBgwsFrMQqk=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e4970b2d-8347-415e-0c09-08dc8ede3154
X-MS-Exchange-CrossTenant-AuthSource: LV8PR10MB7920.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Jun 2024 15:00:14.2245 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dMCDFty1iq2/jT6BwH8ZUDcx8fsdTtv0nhsrJNSz3vzgBui2P+++q8TsdU1xNsmhIi2OHi0Ia9XL/MGt5LWghA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR10MB4713
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1039,Hydra:6.0.680,FMLib:17.12.28.16
 definitions=2024-06-17_13,2024-06-17_01,2024-05-17_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 malwarescore=0 spamscore=0
 mlxlogscore=999 mlxscore=0 phishscore=0 suspectscore=0 bulkscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2405010000
 definitions=main-2406170116
X-Proofpoint-ORIG-GUID: BtyvgjGTnxN5caBFJdIQJo5LQ_HaM6jy
X-Proofpoint-GUID: BtyvgjGTnxN5caBFJdIQJo5LQ_HaM6jy
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

T24gRnJpLCBKdW4gMTQsIDIwMjQgYXQgMDI6NDU6MzVQTSArMDgwMCwgR2FyeSBMaW4gd3JvdGU6
Cj4gRnJvbTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+Cj4KPiBJbXBvcnQgYSB2ZXJ5
IHRyaW1tZWQtZG93biBzZXQgb2YgbGlidGFzbjEgZmlsZXM6Cj4KPiBjdXJsIC1MIC1PIGh0dHBz
Oi8vZnRwLmdudS5vcmcvZ251L2xpYnRhc24xL2xpYnRhc24xLTQuMTkuMC50YXIuZ3oKPiB0YXIg
eGYgbGlidGFzbjEtNC4xOS4wLnRhci5nego+IHJtIC1yZiBncnViLWNvcmUvbGliL2xpYnRhc24x
Lwo+IG1rZGlyIC1wIGdydWItY29yZS9saWIvbGlidGFzbjEvbGliLwo+IGNwIGxpYnRhc24xLTQu
MTkuMC97UkVBRE1FLm1kLENPUFlJTkd9IGdydWItY29yZS9saWIvbGlidGFzbjEvCj4gY3AgbGli
dGFzbjEtNC4xOS4wL2xpYi97Y29kaW5nLmMsZGVjb2RpbmcuYyxlbGVtZW50LmMsZWxlbWVudC5o
LGVycm9ycy5jLGdzdHIuYyxnc3RyLmgsaW50LmgscGFyc2VyX2F1eC5jLHBhcnNlcl9hdXguaCxz
dHJ1Y3R1cmUuYyxzdHJ1Y3R1cmUuaH0gZ3J1Yi1jb3JlL2xpYnRhc24xL2xpYi8KPiBjcCBsaWJ0
YXNuMS00LjE5LjAvbGliL2luY2x1ZGVzL2xpYnRhc24xLmggZ3J1Yi1jb3JlL2xpYi9saWJ0YXNu
MS8KPiBybSAtcmYgbGlidGFzbjEtNC4xOS4wKgo+Cj4gU2lnbmVkLW9mZi1ieTogRGFuaWVsIEF4
dGVucyA8ZGphQGF4dGVucy5uZXQ+Cj4gU2lnbmVkLW9mZi1ieTogR2FyeSBMaW4gPGdsaW5Ac3Vz
ZS5jb20+Cj4gUmV2aWV3ZWQtYnk6IFZsYWRpbWlyIFNlcmJpbmVua28gPHBoY29kZXJAZ21haWwu
Y29tPgoKUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+
CgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3Rz
LmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
