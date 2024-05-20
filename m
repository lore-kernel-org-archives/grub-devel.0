Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id F172EC04FFE
	for <grub-devel@archiver.kernel.org>; Mon, 20 May 2024 16:06:31 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s95WV-0001JW-Bx; Mon, 20 May 2024 12:06:03 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1s95WR-0001H2-V0
 for grub-devel@gnu.org; Mon, 20 May 2024 12:06:00 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1s95WP-0000ov-7n
 for grub-devel@gnu.org; Mon, 20 May 2024 12:05:59 -0400
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 44KFYpCH000532; Mon, 20 May 2024 16:05:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2023-11-20;
 bh=3Mvc2PQSei1yrbtClgOoAFAPbmwhFWfOMp3jJic72Rc=;
 b=NTpMl+2Lml8wCWCOhMeE45w7py7ZwsbO2XGSTq0sOxXUW6rGRdE8vnfIaLxJtt+jIVws
 gNe90Y1l7+GwaX+D5weZ6N3JZocBUpqD6j3a54+y/TriJOy8W3LfZ+7UOVeWv2vOy6XM
 FxQCvTUgb7Jn4ATzj8+m3YmJELjND44GS4aRxDIJUnrARIHkqt89wAfZggM7XMRFlxg8
 8SI0qRx43Ym/cms810ni4tEMB71mp1a4FBGVX9RrN6J4gTlpAaGFkjqsbNWQkrAWKQtI
 Pg5bnn7wv+tuMj1SBUAo9A6WmzKK4iKUEubikwAs7WMCB8/jNsRElvDOIgF+wEaW5XZA 6Q== 
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3y6mvv30uk-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 20 May 2024 16:05:53 +0000
Received: from pps.filterd
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 44KFPqQg002559; Mon, 20 May 2024 16:05:51 GMT
Received: from nam04-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam04lp2168.outbound.protection.outlook.com [104.47.73.168])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3y6js6esw0-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 20 May 2024 16:05:51 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=gVp+9cUU0/gO0OuvvHaqsnWHyFJuClr2kJuGX/JmYnh/hlLySopJRe1adTmf2AB92B0XNQAkYKH5VndomE1w1lYVBgXl7QgAKfbBf8GAop4nT3BAWQVru6IUsyALaefINc5Jg+MqOatlcRSadwLpj0MtPfra5p1RLeZauiEPrGyts0GBzPyZi3l8xPSGsAaN2RM4+yaVP9bTd2ox+awXb0rluKgwjzE1SIuT5zFJgWGzWYXL4X/wLeqQj64J/tcdbdYC1PgJfVUIadNwszXoGh9W+5qgsxa/MmJ0/S1iTLXJZpAatL6HKs1FMo7c3T4HgxxMGmWsayjv2weTfIWigQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3Mvc2PQSei1yrbtClgOoAFAPbmwhFWfOMp3jJic72Rc=;
 b=KX69pA3Izwn/syPWzaJy79HdUwu13jYlN4OfBe3fihTkks9aVr7M/jyKQ6qOC7sgeqIvavqGwCi0pGw147NqQmxn//V42MG7/cP75H3RdCga9LxBYtJZArbYnlP2Rj1mZzZGOnE3p+8xZA4OTgsN+WGwvjbM3pk5Jnx419n169Y3/tb4BkJdbYdBfsXb6k9k4HM9y9hpQpiq5+YVTzpQU7iYSRq9jOxRoSkM6tgXRDuIEmyTFC9CzXc9xjk+qYSPpLGKz4klzNtUQcwJxx3xKzKJ0YHrtJEPDb8QUpjkGAD6XoWkrZWae1XDvLcG9Umwb5A16VwtNq+q3fGeSzxw/Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3Mvc2PQSei1yrbtClgOoAFAPbmwhFWfOMp3jJic72Rc=;
 b=UxNuDRRuW1beYQqXcxn10CV52DzWGezeXfhNeh+ullXSqaiwnjPEFZJnkrclkVWpzAb0r3Yj5E68IikVveB4gYT9tvxlVFVDmNNPgCVbxAA12/PMk/QgXzH5iEYHQoIKfiKM6mQr+IYJmAtiQUJ5uWYcsBVUs2dikDsLuUIl5Qw=
Received: from LV8PR10MB7920.namprd10.prod.outlook.com (2603:10b6:408:1fd::10)
 by DM4PR10MB6016.namprd10.prod.outlook.com (2603:10b6:8:ab::7) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.7587.36; Mon, 20 May 2024 16:05:47 +0000
Received: from LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::46e1:5367:3b8f:f3f1]) by LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::46e1:5367:3b8f:f3f1%6]) with mapi id 15.20.7587.035; Mon, 20 May 2024
 16:05:47 +0000
Date: Mon, 20 May 2024 18:05:43 +0200
To: Jonathan Davies <jonathan.davies@nutanix.com>
Subject: Re: [PATCH] docs/grub.texi: fix spelling mistakes
Message-ID: <Zkt018O7FR2E24c0@tomti.i.net-space.pl>
References: <20240520075824.2849176-1-jonathan.davies@nutanix.com>
Content-Disposition: inline
In-Reply-To: <20240520075824.2849176-1-jonathan.davies@nutanix.com>
X-ClientProxiedBy: WA1P291CA0018.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:19::25) To LV8PR10MB7920.namprd10.prod.outlook.com
 (2603:10b6:408:1fd::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR10MB7920:EE_|DM4PR10MB6016:EE_
X-MS-Office365-Filtering-Correlation-Id: 6bcc30b6-fa22-4af6-dcd3-08dc78e6b62e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230031|366007|376005|1800799015;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?LfWwuTqUuyRHiX5+PDdf/4uWAEKzgM0Wb8nBfcR1XcIlD+4gMxis75IU2z69?=
 =?us-ascii?Q?o/MVEP/gglBU91dYF8qzqEVLjAJm/XHrpQO2VQwihvsaqP5lRccqp8WKQIPB?=
 =?us-ascii?Q?ZOlg2GE9+l9PIB007pSvV/Qg5pMNuMgrxbvT6EqRSFl3yeo6evld7vhPw7NR?=
 =?us-ascii?Q?oZ2+UePbM1I66Eizg0qUAACNb4CYinuz3CbM6kkWgXe6cYNYqfnSvwtJrv1h?=
 =?us-ascii?Q?oSpEe3OLL09KamqnCaRYV848hkYJgXAHecjqMa1lT7mfbLAkzZLnhcGTp24r?=
 =?us-ascii?Q?wEI8/1syA2TsBSkMTbBGdgThF7SI1El1dEKKzOSrs+ZycThlSyP/qntTK6Qo?=
 =?us-ascii?Q?JptPKTHL+6ByfX1lFY/+BG83omQ8UqnTQ4QSIJp5CKFYpgTJ2IvQ+WOVgaDu?=
 =?us-ascii?Q?DNM9Plp7QOS0QSDhc1GFIJVd68ll3QPHPdHQCS5HB5BInY76uelXnawrIZIR?=
 =?us-ascii?Q?Mp7HoXg/fjqXffy0ZqkX1WXcyMs1aoC43xbZM6YW9w6gOzD713qS8KnEr014?=
 =?us-ascii?Q?F9UWsHPKVcUyyJToXYd/197Zb3MBdl0nZqPWoqBR6ZkSiHvHQi0V5u7Y0ne0?=
 =?us-ascii?Q?d1CO5joOhoVFtePOhxQqe7auLmzaH2f7hS9H1heNvL3f+vBGwp79IiUZOi5V?=
 =?us-ascii?Q?H8402frOq3lLE0V/ABz4S3yMsvwU0N/fJ9SzLLD725Ci4MUgAyBjyYLa7eHh?=
 =?us-ascii?Q?wRha1OAU0T+C3zELh3PdoCAl9hKMjfFVgdSyyOlFr0vXOni6T4waz5R6mq0J?=
 =?us-ascii?Q?DOhjh5p06/SqJkch9NpMBCHLFLfdPbcQHgRV1lUZCm9sG+Rnu+epu0z16Ifk?=
 =?us-ascii?Q?Z3wQwQ6NMVsxPLAHBUb0Qb1x3PFA67B8iJwjucLO07aOcf+8di3a6aj/cZil?=
 =?us-ascii?Q?FRX0OkPQrnfqqn1hiu8yqIi/NpGR6ilsUjlKAkJE5JsrbcNzXvxJyR6MyVxe?=
 =?us-ascii?Q?8b4X00sCbHPoKmYpLn47JWEqb+8qhceZsYOYxzzYYiVnOcT/XZam0OrihCa+?=
 =?us-ascii?Q?9BKyvG1YJi/Cz196gCGvgxhtZjV4YG8svdx/l6j7GSvneK7996m0g0n/t5/c?=
 =?us-ascii?Q?QeKHzAVQFxW1DDnOhlw3j5so3XPugT4NnZJ2Ks50Z62c52C/cCNMI/YObd/D?=
 =?us-ascii?Q?9shVN0WqRX8lKV4Jr+Cpy07OTbasFBIETWYZmygEffTGZtsBIBk2jJvI9Ljt?=
 =?us-ascii?Q?aeIL2HQ5qCPtLZP21YP7cwKaw9ucHYAh1aUlwjeUt6pTJ0cKcnxGl3h9wRbR?=
 =?us-ascii?Q?4HeTqI6JldrT+BIepQEfndYe28J2aRNy41DSwDyBcQ=3D=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8PR10MB7920.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230031)(366007)(376005)(1800799015); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?cNdQiskslD3FhhEUamMme5Ps/a1hLEj4qgsuIJsRU/n9/kCoLwK0rWRd51m6?=
 =?us-ascii?Q?+Hj67nQjUMHmeoPRgV1UwlDkOJNVG0UoPHNae0ssfp9kExBrWRcgx+Qb1Gvt?=
 =?us-ascii?Q?Y270zFRR0G6EEXk1riVkJFkxnoJgeF7EKsoeolqSadgVkURKG7+hNUjZ5BZ1?=
 =?us-ascii?Q?SQRstXwpdf5ztBu2UxWwUSys3r9rQIeEuDefUjDsh+rMOPg5t2iXPHcNPvY4?=
 =?us-ascii?Q?CVA0abkWCpKhe0KBzRNPCfWfkT2tKOrRPYFeYDUPrla1l/PcbSpuKlGmPf/c?=
 =?us-ascii?Q?azlgu2LU/opeWOOCbIQj38TQIBDzIcxBMtcm1A6YIP3ic+Vt/Q9f4ZkEnLw3?=
 =?us-ascii?Q?rvnFrzsfHzQA0zTorGPvnT8d5DVCucGhBTqRz4SSJR7rIQPDNC6CidpSmQLj?=
 =?us-ascii?Q?xJEpBXYA9CbcW0JTfnw3d4qjOp4dya6Kkm1Fd9mMIweXO6D6Zv6+4cz0ly3b?=
 =?us-ascii?Q?Ihjm5uTxsHsqYVtfOX/I1E0rwimVfYzn90qRWinFy1pEaMT8oRdkIpiLNu9Y?=
 =?us-ascii?Q?u8wXNbqyHxo9YX0muybU8PvrZV77IlvT2zK+u/2ynT7PvmN3C6GZ1EQBlrEy?=
 =?us-ascii?Q?2thUUmtcb8B9EDDT8obPd6WV8cpr6NZEyJ/35AzNi3PTEcbylhBouVR20LR7?=
 =?us-ascii?Q?suId6ITs1eyVNAW4qVqS4oS4Pq3w3YXei1h2ltNruMStrbiH0AqKgp3Ztr52?=
 =?us-ascii?Q?kR2iMUT1B9wOh3rlV2jibqVgSBocoaXVLCTt6eaQ7RnIp7mWsIEV+IR08i/m?=
 =?us-ascii?Q?o+3TYWV1tuXGUI5YSOc4NJft2PV1jK8SF/XCt7JvDrMa3DYvBw7Sys/iWu+q?=
 =?us-ascii?Q?TY8WlRgwQwgQRIyvsQAmIAPx6jjBD5adVa05QODfYu8j34viFhvkjmhxe9I2?=
 =?us-ascii?Q?reRNDeyw6uBKtCNd2X1lK9P9e6a+wsGQ6JneTeY+RcylNWL5QlCWZaUFIaNh?=
 =?us-ascii?Q?3bLYLKddab5B4oMfBwtLkMmLhGp1gZaHHozuOB7RL1HBz5uavOyaQfTAlDCD?=
 =?us-ascii?Q?VbriASCIHZaDO3WRYMo54z0ZFwEfMAItyv2hBlra6cuhuVrgNYymcuQI3Bof?=
 =?us-ascii?Q?efIS9Y+YQEN3KNRG8haNWqziHb+yZmUHfaBUIBdaW980nILm+rdG5O5yJmN4?=
 =?us-ascii?Q?MYFWytM2tyxE7PwJAKIf26PansCjfBXOmFyqLb8VKU5CbejSj447BvMEA+KE?=
 =?us-ascii?Q?5zHj0ax/ukXeSe+iqpbIk7p6RmUC9BEOgUP6PeA1x8P+mEkTAlKq6RkjV/07?=
 =?us-ascii?Q?HJwL1Wja2cJ7BOQ4efQVr9hbRTS17xapiFvUnezezlt9PzdSy6b3TgSm6iBK?=
 =?us-ascii?Q?nbYFMDcILGrtK3oAMuaNGfFuw1GcNuq3I4n9R5PLz2PE0uV17GjEiIiQSfkw?=
 =?us-ascii?Q?7IHmiXBHhbH8eHjYPvbgCd2JLta2QMKmOL3EmN3gVXzuu8zHXFJ+572pv8DT?=
 =?us-ascii?Q?mseNJaQvdlHLhXWyAqtyAa8m26xOf9jQBXKQz63625fONBbFZYgjSzWKLemH?=
 =?us-ascii?Q?HN738mV0H2jr62tz0yg8PPLLYLsgChsqVEvABeFL0qiuy1JlcscwXZ3kyX2i?=
 =?us-ascii?Q?AvZymDO8tBQ8EhAx4Cv3pO7h/47RHRoBktnMG8jC?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: q4QFBOP2UtLkEDIPEymOHzJZH4cz366c/uu3Rg6k8v0kMekh2pu6+Aw/tHjYS8vcRqvENa38CAkjmvKrgT/Bke61fn4VnQnSBWc6fgSHAh6k7O3ZOnGEAMswmHm0vhYKmy/aWFzLvEaBI4FfYoivulc2VJUapemthElpRmuzMKp8asROMzZiVjBNqdO9rRnrZ2ymuicEtccbb0dTPO4GDi1Aw1y1Zq8aGcSyR6tcfK8uetkyWkGkx1gxWoy3n21brwrSWwoaT7w0ml/xZkiRfT/YOWxVAvxMhAj/7K+gTCPlZIaKsCOrDRCRGjYQ1BWkHdvvpj1ETsdQ7luZh5llW2jiRhYOduBHJjnnR11tbhcRTYnkz6AtkKHflv+8MGydAu79LBWuOdqmRz8vK9EAxJtdi1QP7YTQmHHsbQQhTVpvXXE0wl4ASBkfL1aQP8ojiNMOZ/1PyxcYe69bsp6daKhejiOgX8UHvb8+3VH+KLCMv97mNRs/lFcajbUvR58TL8//k6+voPDvVoJ6eFrjvdghzk5dECmlfXCNZ4g+GC4lXZbTElsknVVyjXs4aHg1z5odpPeYzZKHjr6QMAm9U6vWJQZLiSykcL0VDL882zM=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6bcc30b6-fa22-4af6-dcd3-08dc78e6b62e
X-MS-Exchange-CrossTenant-AuthSource: LV8PR10MB7920.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 20 May 2024 16:05:47.4994 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: iRXZZHN/EtXdLySuTQ4YGW8hzNZ48PwaGO+n8Ql+mD8mX7Wvev++gThFOPDcqE4qUsw8YKoIQV7RP7YTiDBcDg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR10MB6016
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1039,Hydra:6.0.650,FMLib:17.12.28.16
 definitions=2024-05-20_09,2024-05-17_03,2024-05-17_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 bulkscore=0
 suspectscore=0 spamscore=0 mlxscore=0 adultscore=0 mlxlogscore=999
 phishscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2405010000 definitions=main-2405200128
X-Proofpoint-ORIG-GUID: BCicuv20YDqF93A0rVV2yySr0XHEGwFj
X-Proofpoint-GUID: BCicuv20YDqF93A0rVV2yySr0XHEGwFj
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gTW9uLCBNYXkgMjAsIDIwMjQgYXQgMDg6NTg6MjRBTSArMDEwMCwgSm9uYXRoYW4gRGF2aWVz
IHdyb3RlOgo+IFNpZ25lZC1vZmYtYnk6IEpvbmF0aGFuIERhdmllcyA8am9uYXRoYW4uZGF2aWVz
QG51dGFuaXguY29tPgoKUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9y
YWNsZS5jb20+CgpUaGFuayB5b3UgZm9yIGZpeGluZyB0aGVzZSBtaXN0YWtlcy4KCkRhbmllbAoK
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
