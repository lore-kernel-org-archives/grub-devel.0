Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 46F4FC25B79
	for <grub-devel@archiver.kernel.org>; Thu, 16 May 2024 21:37:40 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s7imx-0005g2-JT; Thu, 16 May 2024 17:37:23 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1s7imv-0005fg-7I
 for grub-devel@gnu.org; Thu, 16 May 2024 17:37:21 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1s7imt-00029i-Fm
 for grub-devel@gnu.org; Thu, 16 May 2024 17:37:20 -0400
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 44GIdTaP005107; Thu, 16 May 2024 21:37:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2023-11-20;
 bh=KffQQR5h/dwdRqhrdSPo2SFD2WvWv9KtGzkHbSyNqI8=;
 b=MZlQuiP91K3hM7It5cPd2kOoIK0g5Sz0vrJ/wk/ZtSFIXoTViY2bg610PM2HRMOlnEyH
 C+HDVb1gv2xhH3tzOm+67lVLB6Ljezl+e0eTxNFLs9u8RLu4QirntGCKrhbSdv3Qgc45
 3Pqn9ucl8rRrk4+J3RKnRi9mq2UaR6Jy7/YEqUH6T7calze4x3II32Ol9roMDDxZnxtJ
 jvFrjmkeDs9TM0D1F1zwXWtudr5wB9ulUel8tXaQec6sZzuM5Szz6cP1W3U9RoRGBCfd
 FFZARUmoN4M63lOj5GWKFeYv3NsH8PeqvrKxk8YqhYelVHHytfj/5FuNxMtr7Us53jRy xQ== 
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3y3t4fgh44-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 16 May 2024 21:37:14 +0000
Received: from pps.filterd
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 44GKmup2038324; Thu, 16 May 2024 21:37:13 GMT
Received: from nam02-dm3-obe.outbound.protection.outlook.com
 (mail-dm3nam02lp2041.outbound.protection.outlook.com [104.47.56.41])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 3y24q0jvd5-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 16 May 2024 21:37:13 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=h/KB3ufhIuv7EhmVKen9F0+e1cCEzBNDj0pPEM1xg9vNuLkYTL8iUo5IxSWQuJoW7f92TKFFMrBeVVA/vTdLGIRtaKrt+lxW4m6qM/niaSjmnL8e9PI+zTaC+by9kPUkY1YRSpiGUXfR1d83vbeS5p+zBlHLydEoilrNUP/K7JqMH3y+nY3eMpwyJKWNX/GzeQzXNAFlZlA8ohyHURvP+RuVxwboxvjw6XeDVPRF7QNDF7vqKtiPWnLI15CiNH7njrvAfUdWP1BdXniSyON9ztVDBR4mVbLqRJRw4IQGlefYWYede9UlrL4mpRhZ53CE9aFHHqwPi+5wupWF3x5wIA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KffQQR5h/dwdRqhrdSPo2SFD2WvWv9KtGzkHbSyNqI8=;
 b=P7kWHbyYrgN+yfXugA+HRPCl9MTFNQtJC1rWXworABNl1YDiAuppIYgxbG1lnQ5MxdhgPPCMrnj4L/x37MwbZE2kg3KmByWffqrdQru0hxtsRN1Ub2anrIqUTU3wACWEGVdTRRIcvQOuCQfxpvo0llk9bklRXX7T/GOmZA9WI5IvtBbYPQfxkWpl6lmvSjZJi0qjMNAC+39cYmV2Gk1GX6eHx5fjHSsjpBpkEP2sVeZUpmByBWKmJgj/xbTEs9hsi5TFg5hyA9R7Ax5t0IHpGnpp6BNisSRmYSyOhpnw1XcC5RnvB2NGo3uj7US37qpDpUOnPZ3W0jyoV4wMOzrIrw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KffQQR5h/dwdRqhrdSPo2SFD2WvWv9KtGzkHbSyNqI8=;
 b=TCd3wMpfbIzC7GnOVYyA1LlO5fM8ABp+lI7jIIpePMkkArxJ9TvpWCPjhlBxHVwz6lfPex6Fy4Yzssb47x9GYBdMZqSXFicH921+HpL2fpNpoSQlLra+aUCHjPPlkotWe4OUK+ExQ43Msc2VPzgfoimvhGLzaXaFWypjqaIHzWM=
Received: from LV8PR10MB7920.namprd10.prod.outlook.com (2603:10b6:408:1fd::10)
 by SA2PR10MB4553.namprd10.prod.outlook.com (2603:10b6:806:11a::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.7587.28; Thu, 16 May
 2024 21:37:11 +0000
Received: from LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::46e1:5367:3b8f:f3f1]) by LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::46e1:5367:3b8f:f3f1%6]) with mapi id 15.20.7587.026; Thu, 16 May 2024
 21:37:06 +0000
Date: Thu, 16 May 2024 23:37:01 +0200
To: Gao Xiang <hsiangkao@linux.alibaba.com>
Subject: Re: [PATCH v11 2/2] fs/erofs: Add tests for EROFS in grub-fs-tester
Message-ID: <ZkZ8fdd+ZCkT+t7n@tomti.i.net-space.pl>
References: <20240510005256.1192695-1-hsiangkao@linux.alibaba.com>
 <20240510005256.1192695-3-hsiangkao@linux.alibaba.com>
Content-Disposition: inline
In-Reply-To: <20240510005256.1192695-3-hsiangkao@linux.alibaba.com>
X-ClientProxiedBy: WA2P291CA0016.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1e::12) To LV8PR10MB7920.namprd10.prod.outlook.com
 (2603:10b6:408:1fd::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR10MB7920:EE_|SA2PR10MB4553:EE_
X-MS-Office365-Filtering-Correlation-Id: 97c1b055-9dca-435a-f88f-08dc75f05514
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230031|366007|376005|1800799015;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?8EGeeavu8zc469bFTqOiOJVe7kuUfTheHhD7wOsOU1WhZRaz6832O8m+AEP7?=
 =?us-ascii?Q?RvN5UjKKkkPR0Lr4lfna9iOLyvxH8aSzuPnqMKGHlIWDK+HjqaG2Qr7483SU?=
 =?us-ascii?Q?DQgqZn1BJiIpRxvdlL9Kwo9GS5U6s5pEnmmba8Tm1bPrDQI1m9YrjkLkdp10?=
 =?us-ascii?Q?X7rjvS0mH8oPhDVst3nBKXhL3y52kVGDXZowiHS+BKDaHQmIy8tFPEoBVZUC?=
 =?us-ascii?Q?Wl4bXc/snK08yd/V5BH5grTPJJ/srAgtsMy1NywP+sHF1Yekyz6fRRpEQJkT?=
 =?us-ascii?Q?tLX88vMY1uB9pUBY2xHMWK4OjCcU4MB65RkJ9g6iogf2bKytHcbXtX2wsW6x?=
 =?us-ascii?Q?AiuysFhxlrhULsWJkKZWmswMEi18+NHY5icT/C0bwnVBeAQ+F7uQJTYOcVT9?=
 =?us-ascii?Q?c6jZUE9fJx9pMnY8SkQJF7q6bNE/zAxwWUXd5b3Hdo1uOoFLhn1HAL82ppmX?=
 =?us-ascii?Q?Tu8f2i8UQ7qy2Iq6Jxe16z2t4V1GeflFpLc2bCB9uqupaZMheCHQTO8Hzjed?=
 =?us-ascii?Q?vYtTBdLCONEAnmAQpCtoomM26b6q8rJexr4n7r7nto5Lxp9bgpVR5HW+FKOa?=
 =?us-ascii?Q?JUAq0e72Jl2XNepmWHntH3As/iugIHJsohscK327UNF+WMTyrNzZhEAqRqTs?=
 =?us-ascii?Q?/+ay/LO3bDCKF5K5wILjfg9VupWaIqIhvlugTelfVWMGj4A6ov4ysRsXtcAV?=
 =?us-ascii?Q?RvTKHB9xuwU63jvVQHJKoAweWFtVHZx9bFJa0pDDJtzEmB98+1t9mg3sQP89?=
 =?us-ascii?Q?YQJOt05HgnzatrW75oPj0hP1kiDYJa8M6lIS4BaVl0/pkdzgTudY/G/rWMBB?=
 =?us-ascii?Q?rgZXyWWZk3ug238frWb3lkSMeNqAheXxw87vCojHrDvfDUeBQM1lKWsPQXBS?=
 =?us-ascii?Q?fRUTdGruqrU/5B1sUaDUghhZGfHZuOk6M+weZHki5gvdHiMp0r6I3PT3NIHB?=
 =?us-ascii?Q?WYr1I3gdmCIvDDDTU+wwDXXgjw4uRvNWgsv9ZgcB3leUxKNvqE3O77k5claN?=
 =?us-ascii?Q?CSblmkHNZZmOiES7qJhh2XS3dObsq2ygQNXrDbfab+gfJ7jduGTZSam5Ys1B?=
 =?us-ascii?Q?A3AQsqAicNDM1JUnbLcbssyFPdWwuchn57DZM/Jgo0rABx+hGOemOUXebRzZ?=
 =?us-ascii?Q?0MA1B8HboBj+B/dtphAuJoMT9lW+QEElicB7W7Q+cnJHUKMx3GpR6Mle8GfO?=
 =?us-ascii?Q?yRyL3TwuHp/64w+Uxtj8YMAETCJ6YS3xAA0gHmHPf14y7tdfi+59GzD/48I8?=
 =?us-ascii?Q?dSI2dQmW8ZxfJ4aKDyNV/QvV2C6oz/LNUl3esW/3qw=3D=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8PR10MB7920.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230031)(366007)(376005)(1800799015); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?7frr2NA6H0F0OH45G1PJW9gcbGKkvdlQ13gM73wfJafh46n7HPkVOA/FJVsL?=
 =?us-ascii?Q?XuCoDfRWFCWNgZVFkmRAjxxVtw+YbOR/kID4uQhvJHKTQgHQ11ToyOr8QfS7?=
 =?us-ascii?Q?BzwFyoocEtUIC37z09i1XwotO5KpqO0cMbYLqj/pjnh9LFDi8LoDprtIG1yS?=
 =?us-ascii?Q?FunSCSYQ2N1+U7yMPLKO6/1NumLCbsaYP1sY2RkMchXXPc0gzWbtTqc4zNg2?=
 =?us-ascii?Q?1OgebGsNPt/mFkRtzDyjLinWod+nUAsEvyLi47eRqr+VdqXQg2nxSZt3abUZ?=
 =?us-ascii?Q?Bgfpsc5xsVAllw/6Az7KTzcHqul15TVNNR+n9QgOnj5WnrAL0f8RSBKIZ3Ra?=
 =?us-ascii?Q?snd6+DLjEDAPuR1NMLMhh26s4JT3SGCYVh5ZLUujoklwPGAhh5xH9Uw0BinK?=
 =?us-ascii?Q?ZxecHDxLTDjhhfzoDSi1xq6ioBuX1gUlW8JMr9nLGee+zUGfhcHIFeKniR1f?=
 =?us-ascii?Q?WKg0WuLaV2wEQ07ZjkWcSZv6RKIVNfDX8EDRyk6JgDu1FqogI24CjZqkUvWe?=
 =?us-ascii?Q?77gPvrzI65ianw+o1g1MBmXz+qRtiVflEkIuNWzjlEWTPYErYXk0votlpIVa?=
 =?us-ascii?Q?a8E8f3rhx+w92JSnrqFB1HL5vGR8cFya0uf6mc69LW10hwPceFE9cf+0bV1F?=
 =?us-ascii?Q?D1ECD+/fHXG8uQKDsnSEXmPtV0zreMUyPhB6DUUEoHyIN89ShLNxYhDn4Oz4?=
 =?us-ascii?Q?iaxM605kn1rlSJ5VvbgdJ6FpaPAyjL7SFcnFyE+aPDy809w0e3YmG6oDEJwR?=
 =?us-ascii?Q?x1Rz2VKGshYHJrhrebnNaPkcFs6XNvZPaz3tLeY3+8K/HH80WzdTg8LFaCoY?=
 =?us-ascii?Q?RpmfXMhsnuddjA/09HjwjJvmRKPw/u8GNAbStoeuPyf3Itf12n1so828lexG?=
 =?us-ascii?Q?vphePryZV+ArB3v/TtPf7SsU5KimmzjokRVtciBUG9mqyhEUzijzhhNgMl9H?=
 =?us-ascii?Q?wCa1RDtXxTOOvg1SKiobllWsB0Yxfd6XI1fUZAqljsBgcvQxOKdqqWGPvkOz?=
 =?us-ascii?Q?Ks2mkRt5Q5x7VKTPdwZs+5VRv1XqRJzoSLWpXSWiKzh8NQuJeleI1I8INQhm?=
 =?us-ascii?Q?0Zy+z2T8YLDNNcvzmHcReVbbZjuOsesnk1B53TpZ9PNhfGghfASC/bLIkWnQ?=
 =?us-ascii?Q?zx/3bRredHAwAJNwIKnZnQGI8IEdAyPUdhngsiYxL6svJA1oB78+zOkuGo6J?=
 =?us-ascii?Q?4tEBb8LVr/ePt5AgyIFYtOGIZqyRJKijLoyAQ7KqU8CzsYYT+VzIc5on1z0J?=
 =?us-ascii?Q?84O5bs8jP5QhlCgOj81lm6QA0bHF4wHR2U1id3LFLmbfRTiftLydCb6rnVhG?=
 =?us-ascii?Q?6OIklIa0X8rHWlwhUyzFaZjsGXkPz7WCWg5CXZ6aCZn+uHEQxrtEdXUB5sh7?=
 =?us-ascii?Q?8Uiu2nx/fxC63FtSI9wLeCDzqyHf9c3SawvRJa5LB/aTikZtVTQw3LXIkNQL?=
 =?us-ascii?Q?qigXZf0lPlZK5Igh6RsdXMUod3F0iDE4MTQHXG57x9bup+yo80rE72swXeUO?=
 =?us-ascii?Q?l9yP9cz8GdFKt0Db4q1gzWr3gMel574NQ3wjdRjdtpadjYOXf7mauleaC1di?=
 =?us-ascii?Q?vMLSauRRCxhvBjlHsJuqvxp2vCVjLX30K2LvroQo?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: e6GZP0eRgvJWNPISAxCpnASoOqWsw9hrnRd8h0r+4hLRo2knls6NROhmvFNU0mhK4WiqDhhJoBmVDhS4Iz9WjNTWXc08qgljyYENarrTXSBxqQpPbqhYWV8KUOiXu9YNgFzw6UgmQQ0J0ivBY6UWfgD6bOz2WVWobqc+EXsAcZglZGZ3mGvyp5Wv+ypR9zf5LKlt+6OhHvEzRqmoLLDoZh+SN1pJnLATMx9r4ckltlcz6FSTPUQ+r1w5UvnGeR5mHTqfHTdprna4RtgFzr6QuB7MY7tTNfDyotQs3+dMyF0YuiAh9J9bfXSpEUSiku7kPwUgb8Czfvqc/Ok0N0dQxm8npw2RiEwHJfbV5+UrljP4Vzb+W4FH/tBAJYvIQ6r2UmpjRNhhZGeVE+Zhkh6t9CN+MrzpW4DIN0CITsPff6c02zKF7+l5kiOGv6l1g3E44671i8q7Z5jrbqyPBNmqmAdzE89GAJht2Y8phOMJ2D+s4OM39MqLtcPqWkWxbXCqHmgVMtrUqNcOYDZSdzXEkSCBQv4d5HqeC3pwKrD4Zj+KPy5TmtxTjk9euNLlxLFxXVTkeMgyFbWlSU0FRpi2Iswu7I7Bjnm0EknEZXxYXfU=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 97c1b055-9dca-435a-f88f-08dc75f05514
X-MS-Exchange-CrossTenant-AuthSource: LV8PR10MB7920.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 May 2024 21:37:06.0463 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dMW/6LIciC9eQ65w1AK3Yde3hp70HBSIjFJcdKibZDHcIAsydXYUMe6rnefKX36g/fU4wXzPDU1lwbcVgYjnGw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR10MB4553
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1039,Hydra:6.0.650,FMLib:17.11.176.26
 definitions=2024-05-16_07,2024-05-15_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 adultscore=0 mlxscore=0
 spamscore=0 phishscore=0 suspectscore=0 mlxlogscore=999 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2405010000
 definitions=main-2405160158
X-Proofpoint-ORIG-GUID: AeHm4eUxLX1JO7uQB3Sw877arnEBZIEh
X-Proofpoint-GUID: AeHm4eUxLX1JO7uQB3Sw877arnEBZIEh
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
 Glenn Washburn <development@efficientek.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 Daniel Axtens <dja@axtens.net>, grub-devel@gnu.org,
 Yifan Zhao <zhaoyifan@sjtu.edu.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gRnJpLCBNYXkgMTAsIDIwMjQgYXQgMDg6NTI6NTZBTSArMDgwMCwgR2FvIFhpYW5nIHdyb3Rl
Ogo+IEZyb206IFlpZmFuIFpoYW8gPHpoYW95aWZhbkBzanR1LmVkdS5jbj4KPgo+IEluIHRoaXMg
cGF0Y2gsIHRocmVlIHRlc3RzIG9mIEVST0ZTIGFyZSBpbnRyb2R1Y2VkIGFuZCB0aGV5IGNvdmVy
Cj4gY29tcGFjdCwgZXh0ZW5kZWQgYW5kIGNodW5rLWJhc2VkIGlub2RlcywgcmVzcGVjdGl2ZWx5
Lgo+Cj4gU2lnbmVkLW9mZi1ieTogWWlmYW4gWmhhbyA8emhhb3lpZmFuQHNqdHUuZWR1LmNuPgo+
IFJldmlld2VkLWJ5OiBHbGVubiBXYXNoYnVybiA8ZGV2ZWxvcG1lbnRAZWZmaWNpZW50ZWsuY29t
Pgo+IFNpZ25lZC1vZmYtYnk6IEdhbyBYaWFuZyA8aHNpYW5na2FvQGxpbnV4LmFsaWJhYmEuY29t
PgoKUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+CgpE
YW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdy
dWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdu
dS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
