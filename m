Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5CABECCD199
	for <grub-devel@archiver.kernel.org>; Wed, 15 Oct 2025 16:50:37 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v94hE-0002WG-K5; Wed, 15 Oct 2025 12:49:52 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1v94hB-0002Tu-CT
 for grub-devel@gnu.org; Wed, 15 Oct 2025 12:49:49 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1v94gz-0001Ug-IU
 for grub-devel@gnu.org; Wed, 15 Oct 2025 12:49:48 -0400
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 59FGC5So002061;
 Wed, 15 Oct 2025 16:49:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2025-04-25; bh=O8ySPTPCyvme+Hms0+
 xRK7OVk/8HCDeKcl3YCUvMbEk=; b=VIOU4o4CjNZ6EijUWOBHsW1vVSzUDDV1zY
 7VB7knF0gJcCK0VW6RgkBDtzjR73D4MMXB6pkisEvD7G2BgdA00cNZFF0qCrLMk1
 4gqdo0JSwIXh+24Qed7j++bDTE1aE8i/Qgx+JOFv2en0UFIm9ISmG+82FPrkguKs
 LMzPLBEA1H1LidGcIbmHFrg925CUgjIv5qPXOTQ3DPW9tbjlbQ3+BZAMhsjxGHOa
 6YIma/aUDu5y7Kz4dWim7LBg4U4X8fm1iAa8zJC8QgUWhDIyFSd56PKxT1X6C2iq
 2r5SoS+QUZIliT+8anXlKxg5ZZsXa9+SOKs0NqphwnF2G3+HbrFw==
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 49qeusy2jm-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 15 Oct 2025 16:49:19 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 59FG8Iou037114; Wed, 15 Oct 2025 16:49:18 GMT
Received: from byapr05cu005.outbound.protection.outlook.com
 (mail-westusazon11010043.outbound.protection.outlook.com [52.101.85.43])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 49qdpakah1-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 15 Oct 2025 16:49:18 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=c7KpLFePIPC4/zEF8hCNUF9i8eCPcRaUxpaIdlhE++Mxko8V4s1xb6qbL75BKIQrde9dqyaQ7SH6jkM9AT4mwhxjaT4Qw/vEAj3nNkg64LhFvzXUgqWd3cOCqVmw7DOD13jINKnQaZODiiYmpw12yWIkjC1rHBCv8r9cyoK0LHf1oKwDA7qDI4RNq83CBmrwWtYo8lry36FJGaxIp1Pv3bcNClw8qrqQj/qo+bOfJCa5HAj01m/J2vNyjYPj1Xe8ms2dUutkTLJNiJWEV0dXfwvfh0BSH5TFMbSq0TNQ/1pt/uPwk8o6tGwYIh+W50S5oLEVAAdCfwdtyY7LxZKwDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=O8ySPTPCyvme+Hms0+xRK7OVk/8HCDeKcl3YCUvMbEk=;
 b=y0qfLPz5QXQD3vtdsVvWlDKQHPoW7fCakv6HZ3G5pyEjdkhxCetarYkdY3+lI2kExn5XEQYgcFsLkscGh1J3eByhzkKi6Oqkw6iyIP0z6RPK6iILh37lzR87HxvOr/1vGk8ofT+EcRh3bPrxYRRrc7ceMLQyju1ZfPceLKktuCiy9SLDm6i4YtvJ5FafuE9euAS5OHGmp80LCo38R6vQSa1gWemc2w0iZpiqkdZQPJjnkg95pmtABD6rB+NT0J+l4vm6jeqUQ+jrSoWop9xkSDqWxnKe1jOJJ6qJI4JWkFVE7ONPWlw8JwqwsARPF6Y3e1sZITtpqZV/K9na1EiV9A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=O8ySPTPCyvme+Hms0+xRK7OVk/8HCDeKcl3YCUvMbEk=;
 b=cUpDPniJFbM6m5hjvu1DyIMkGgyt3CIKDi+4xL3+WaZqC2VnVB/hq6N5cSHR0UiYrpoHWNEKmiEep8Mq0DIEle8F4E4X2/XgHyy0CYtascTa2DHhbAZzbJeb9z4ffyeuE7iQN3pbapL0S3hXpFfSqMRAClgT/z8abt5E6rW0AOo=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by SA1PR10MB6542.namprd10.prod.outlook.com (2603:10b6:806:2bf::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9203.12; Wed, 15 Oct
 2025 16:49:15 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b%5]) with mapi id 15.20.9228.012; Wed, 15 Oct 2025
 16:49:15 +0000
Date: Wed, 15 Oct 2025 18:49:10 +0200
To: Gerd Hoffmann <kraxel@redhat.com>
Subject: Re: [PATCH v2 0/1] Correct Video Corruption for EFI Plus Bochs/Cirrus
Message-ID: <aO/Qhqoa4lclO7F6@tomti.i.net-space.pl>
References: <20250930022340.146838-1-adhamilt@gmail.com>
 <20251014085926.27196-1-safinaskar@gmail.com>
 <CA+04=DaY8DRLGpDTTgQ3sihCC5YuCHbuoDCSGCeAHqP0ttXNPg@mail.gmail.com>
 <aO+iDXshBP5Mxnkm@tomti.i.net-space.pl>
 <3boqeafidphhrxmbzc7ojp6a4ezwdcoxphjcwpaa2jlhgdpwkz@he4xf627vqik>
Content-Disposition: inline
In-Reply-To: <3boqeafidphhrxmbzc7ojp6a4ezwdcoxphjcwpaa2jlhgdpwkz@he4xf627vqik>
X-ClientProxiedBy: BE1P281CA0115.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:7b::9) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|SA1PR10MB6542:EE_
X-MS-Office365-Filtering-Correlation-Id: b6d792c1-a932-4428-5213-08de0c0ac64c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?fFSKh2eaNiUkAy8o5t//4VBO3xT/8EgojI6XHKyfQTtsMR4KoC421LllNoJJ?=
 =?us-ascii?Q?jERsDIcKpPMUPcUfJbXVuFAVjatLjhnyr1MDBDUV1+wCRAASveTS1HEyDlZF?=
 =?us-ascii?Q?XbCritHSltbFgjDJlMZU4I5ihcptR4QpUrvJcMQCeG4zrHOLYADWq3RVrH5x?=
 =?us-ascii?Q?rKCUfFRDsmtJXUoOggFhL2pXUsPORxPhFMt//cUSGqmaKJD9b14Nnnx4A0DK?=
 =?us-ascii?Q?pctyqOgBdnpaAKBL8nHA4INPvbM9LB94e8GRAKiVp4PqW+ULy30rfYpaaY5p?=
 =?us-ascii?Q?60HHnoJZeV81AOCHVHEDwzKRGx1uvk0eUoP2HF8EtmMSTbNszVeCH/bNAt9v?=
 =?us-ascii?Q?PCcrygZePOwdqOTOca3yeqkIIDLsNKrg9gYVWTtvDo90LWrS3mRXkhmFAcWr?=
 =?us-ascii?Q?inBAAVWk6jG/fa3jX6BVofF0BKVARIXrWsePHrqimVLeJ8jdNF82zcZM1VYD?=
 =?us-ascii?Q?w76gJ/V0LVbIwZJ2wXaywYAveq7NpWqIqVMMs6tp8Ra1af4A7S9Yernz+RNq?=
 =?us-ascii?Q?Y0KbD+lpEix1PZXxX1LX77CkNPkDN1sz6jcAua8f/90bUHUMYKHLmLrc0JYG?=
 =?us-ascii?Q?AxLaUonc6F7NIXPHN6UWAIzZ2Z8RafTGb2mINr8gi2a7TwAXkOGwBbIv4xMs?=
 =?us-ascii?Q?UhOjKNbp0ZaQ/K8w+lelcwEovobwPq3veL2V6ZceWJyN6ny4XCXm28Yyy8xo?=
 =?us-ascii?Q?OaVgWNEgDnTYi1qv4TvV5mdQeiNtRUVk2DmZbduonnqzxscRpg9iWbQt2TbL?=
 =?us-ascii?Q?AiHpSxB6pxsftxdZnqH363QYBHoeK4cPcYZRwdgDWqwIBLyLyRUZTq7axzdT?=
 =?us-ascii?Q?wTbhL2uMbTv38mNxjnxjMZTPCS2gsxfgwaMewM1A0OELZ4sthq4Gjshq4zWq?=
 =?us-ascii?Q?9Jkv+0ZPIajNjfoAeAIvpiJyUxG9NpHLyd3VSWiSctkE2ZeZlDzl4M7wcs/4?=
 =?us-ascii?Q?tkVZyicE2N0ozzrbuKDXomXHo9DeEaU0AGu/7+kb5uJ56UjmzKd2WdYe8B55?=
 =?us-ascii?Q?vT18A6vMtOvaGFp/6I8rKJcc9iLkj+n866T1jwJKEAzVIA4gatCNKDwxCUah?=
 =?us-ascii?Q?x/ozXNZ5Ufkk2AoJpVXS6isvZUarjm9LZQGvXCZeSNfB57Ha8hQHl7bGVWMV?=
 =?us-ascii?Q?0ybSxDVEZoqpSkApW4P/sGSgDr//cuKKILWw+KbzKiJfvIC3LUZB9P41nFkc?=
 =?us-ascii?Q?+zNArAIOwuOFlKshr9QY3jMNUCnunUxBXTSMALb5QeFezVv+Arv41h7aZqOa?=
 =?us-ascii?Q?0f4xGl+IYnc2hDMwFjpQOIlgpeKMZdCLgNjphby9WjJLqB7wu57EA/S34df9?=
 =?us-ascii?Q?/TuP6abGtmGBcE9D4XF48rS9PqSEmvpoJLbULjCsJ8atrRRsvbIK0DjRofWG?=
 =?us-ascii?Q?wkqrdPUoEBJnKg2fcj549uqlIS6H/Nh65U8NFZ+NIdQJQikFmxekL1Ju7Htw?=
 =?us-ascii?Q?3HoG5BnEGOlOMXpQFpNXwl30t6FVZtq8?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?psoDat/Msk6U7ufn9dbBhqYko8vWzn3lDyrsoIK80Or4wY9Zxerr6sbJgRS/?=
 =?us-ascii?Q?Hh/0o+3pGGZh5gThOeLirEZ2iUxdn694oDUidFoY8Q+VgsFHdgTziStyNuSJ?=
 =?us-ascii?Q?SX6IB607OwPr5wVrc5jZa3vWi+Gy+m4ZOtfiA0SmTowjkDWNdj90uouRoRs0?=
 =?us-ascii?Q?Z6M/+zXeY0ly1GUY7MfPLT5F6WGU/ufQhV2vBtvHjqIUCg3FjaHeO/kSscb5?=
 =?us-ascii?Q?svGmg1zjvdeSeC4wc7/KvF42NbMIbGr6DNP1tGvAedJ/Wkxeh+eXD9ClAyG1?=
 =?us-ascii?Q?FbufjgWQojU4x7I/gKuJ+AegQc6n1ApdBERd4m/biajVyVM4HvjUQvS/x/s5?=
 =?us-ascii?Q?zZj5gBdriH8wjX3WmYK3h2MsyRAgqO4OlPVr9h5sfUUxVh7bP8bF2p/MVfPx?=
 =?us-ascii?Q?gg+iFdBXvkjHsqcOiycrmxDiK0XmVJp4f99PgRqdpxysPmChjcgiZEeJluhq?=
 =?us-ascii?Q?OhoPnuccP7KDCrHvlasG5bEx/PfzaJlfJdqhWJMMx745Ie27Yymt8mUMXaFP?=
 =?us-ascii?Q?JpsaqBzyAGdIOSe9drUFzRwWRUHbqOS1Lt2hzVSGgTUsp0eUItRQepPVbeJ7?=
 =?us-ascii?Q?FN9jOgIMcGDyUj6Dqd6YpWAmmPeEOi3nKQziwHW1+ad78iKu58tasl2lnTKr?=
 =?us-ascii?Q?r2nIw4RiwkmkgMx4/PBEyES5NbiGBbwk0JznITaar5T5go9TjExOfSu/dwIa?=
 =?us-ascii?Q?CCQpvnyN0UCCpYdyzFZiRGnU8IzsdCV5q/ZzViAsm4LSNCZ5k7J5B8kqZTYk?=
 =?us-ascii?Q?m0nwpYxteoHCrbYQjPKV1UMoMt9nydK8+DB/Gy1OwcJN1YF1clQDCt/4vafT?=
 =?us-ascii?Q?MvwduFFdHHB/EBh/XFqyuTnU2AXkuSnhyeCkMbi/ZUqIOFCEmqa5gahqey+p?=
 =?us-ascii?Q?IVTp3qDVFptv5ozS+NQG2ob8PllX0jZHFKrJIYciujXeGHBYnR1FRyrIoivP?=
 =?us-ascii?Q?onRh1qrVL+Q9Zbf7iPH/bsJdrPyeEG25IyOwt/y8W6TUylnnW4TrwqwU1626?=
 =?us-ascii?Q?nY/qTnXAK/Lj0MU9eW2DtDVylgbkHhHT/iNKyHhIIM42W3KMEHTXbQ92kntJ?=
 =?us-ascii?Q?IrGB4rsUhz3/rj5b8fXCUDM8p4EN22UZ/rDMP+Nt35m8ODSaAeEXoac/JW5S?=
 =?us-ascii?Q?jMgwNSFERkI88EkfVTexJqEIgKfzFsNQievwcDKKqLSqzp3KqkCagp6Za4YT?=
 =?us-ascii?Q?/ygw9UB83Si0g4X56f1ffr9jdMeiluPdaOLp279fUT+/8KoVv+5/W+VT70px?=
 =?us-ascii?Q?uXg+f0yjBQZUBwCd64F2Idn5VEC0kG7gyFwn8g/DNL2bCpuy00UDnYZk+Won?=
 =?us-ascii?Q?YLYa7yQpPwOBT3XCiZy7Byd3O2J0xNzs732aBaL7RmVawIFSl9EpKNqfbHzM?=
 =?us-ascii?Q?ywVvdHL8MfgNe4JBsWdUvA2M1bwTrborlojotk/OXcs0F6GVMJlvfNRg206O?=
 =?us-ascii?Q?zEvge63cGGjhHdHjntT64fIRlLsEORZYRekp/yVPF7AbyrqklSlxnSGNVBPd?=
 =?us-ascii?Q?1f+2iODgujUMtY9DCX33AwwQAJLd8sj9jRCIJwbcmvxrWWC0IeJl9n4AjyZk?=
 =?us-ascii?Q?k9TBaPSLJt+pIsRZJQxpAB1MjEeClN27fFfldaR7?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: rArly/wAEiTmJY89i7g8F1ohQL0oeJ3l5jUGzrAmWR8AfGRJ5wJOrMLdZWJeNfliZGebaDgimCix5O7OTbUHplRbW3zXhIiGydSqip2UKmONTd5qoXJ3zPjjxm14sHA6L3Ses9DX7qotGO+XbKr2ECNcnYxpGjR8/W0Nez8jBCNoe9FdK7mPwLxXpCgL7uBl1TDeXGg4ttBS+BdXPbpouaDKmJU6/Mx5l8CeivUrT7z8ANpzPtGqwVfXvZYgH1UeiKriVXKo2usubFssvQDaCsPHQcXSw0GELg2KMmxnQ/5xNne8fXUCjK5r2ZbGAPrpMbZF3hvkwTFRvQXOMWUrIUOvU6wTyogTIA+FDyUa2Ya+GAvq1MGU3RGZHsbllaOMP2IJCm9ZsRAgpUoOiCQd6neaTC6zN8jrsZwIFJ1xRyA6wAxrzY6nHu3+Dmxfe7xM82Ezdh9dWkDg0woupGayiVHgNdOV3MqrvmpZm6gOetg3xRoahJKhyrhM+v4w3K5Rsd4O0ee21PTVTRFT3mJ2dKLdgAqSp6CjYB6FMQOmiMFuGm/Y+W5bDRmeYiU7J3z1+dvHUFVmOV0gIJ4IIfdHYOrBkRWdxERwBGha3VGTWOo=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b6d792c1-a932-4428-5213-08de0c0ac64c
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Oct 2025 16:49:15.1988 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: IFb3bnzbP8TlzKc7bCMS7tXie0LoJmogpRXiCoKp6kkmI+uhAvA98U3r/45OAZcJl5EZ41ZuRIL/mJRhurEsjQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR10MB6542
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-10-15_06,2025-10-13_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 malwarescore=0 mlxscore=0
 adultscore=0 phishscore=0 bulkscore=0 mlxlogscore=999 suspectscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2510020000
 definitions=main-2510150121
X-Proofpoint-ORIG-GUID: -cESAwix3-TiXTBXajMinDrPqyxOeWjC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMDExMDAxNCBTYWx0ZWRfX/PwB7AYLNKa1
 lxDjivMCwL1QCF9GbG0nv115O8JAm/OcJvD4RFJ8oCVqaIAzdeQ5SsgslSliQNb8ijrLVuA+aza
 3pRjiCWaLsoh5LviYD7e3fyFw8oxjE6ID3MWkujROcwFnudtj7ABSMm1gbltTiOyHuhBoPljkFT
 hMH+nFlF2iy+ko8UcVvUMlbGdI4XN1MYsTmB3A7oLdAqmxXVUnRVZ12iHdek0tTRT2MXZkVZJH1
 S3xJeeJboNG1kxnlOZkN2ZLiWSUjvBVZXD/LMLdRLmr/pKraQXFNwvUDc5SfsfXdxRPkdyeCGsn
 A5j5Z/PktcAgTyFufjwN+rquWqJMzZ985Ui/tqjDUZcMKGj/SLRC47Wmd1v8zSd/4yy6448argO
 ln1lSWlqve+S427JBWzvah59TJHJSw==
X-Authority-Analysis: v=2.4 cv=E7TAZKdl c=1 sm=1 tr=0 ts=68efd08f cx=c_pps
 a=OOZaFjgC48PWsiFpTAqLcw==:117 a=OOZaFjgC48PWsiFpTAqLcw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=x6icFKpwvdMA:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=mE86MYWtQfkVuGPOk4YA:9 a=CjuIK1q_8ugA:10 a=cPQSjfK2_nFv0Q5t_7PE:22
X-Proofpoint-GUID: -cESAwix3-TiXTBXajMinDrPqyxOeWjC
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
 The development of GNU GRUB <grub-devel@gnu.org>,
 Andrew Hamilton <adhamilt@gmail.com>, Askar Safin <safinaskar@gmail.com>,
 benh@debian.org, bluca@debian.org, kibi@debian.org, safinaskar@zohomail.com,
 phcoder@gmail.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gV2VkLCBPY3QgMTUsIDIwMjUgYXQgMDU6MTY6MDVQTSArMDIwMCwgR2VyZCBIb2ZmbWFubiB3
cm90ZToKPiBPbiBXZWQsIE9jdCAxNSwgMjAyNSBhdCAwMzozMDo1M1BNICswMjAwLCBEYW5pZWwg
S2lwZXIgdmlhIEdydWItZGV2ZWwgd3JvdGU6Cj4gPiBPbiBUdWUsIE9jdCAxNCwgMjAyNSBhdCAx
MDoxNzo0NUFNIC0wNTAwLCBBbmRyZXcgSGFtaWx0b24gd3JvdGU6Cj4gPiA+IERhbmllbCAtIGNh
biB5b3UgdGFrZSBhIGxvb2sgYXQgdGhpcyBvbmUgdG8gc2VlIGlmIHdlIGNhbiBnZXQgaXQgcHVs
bGVkIGluIHRvCj4gPiA+IGhlbHAgdGhvc2UgYWZmZWN0ZWQgYnkgdGhpcyBpc3N1ZT8KPiA+Cj4g
PiBJIGFtIG5vdCBlbnRpcmVseSBzdXJlIGl0IFsxXSBpcyBjb3JyZWN0Lgo+Cj4gV2VsbC4gIFVu
ZGVybHlpbmcgcHJvYmxlbSBpcyB0aGF0IHRoZXJlIGFyZSB0d28gZHJpdmVycyBhY3RpdmUgZm9y
IG9uZQo+IHBpZWNlIG9mIGhhcmR3YXJlLiAgVGhlIGRyaXZlciB3aGljaCBjb21lcyB3aXRoIHRo
ZSBFRkkgZmlybXdhcmUsIGFuZAo+IHRoZSBncnViIGRyaXZlci4gIFdoaWNoIGlzIC9uZXZlci8g
YSBnb29kIGlkZWEuICBJbiB0aGlzIHNwZWNpZmljIGNhc2UKPiB0aGUgZWZmZWN0IGlzIHZlcnkg
dmlzaWJsZSwgd2l0aCBvdGhlciBoYXJkd2FyZSB0aGUgcHJvYmxlbXMgY2FuIGJlIG1vcmUKPiBv
YnNjdXJlIG9yIHdpdGggbHVjayBub3QgcHJlc2VudC4KPgo+IFRoZSBieSBmYXIgZWFzaWVzdCB3
YXkgdG8gaGFuZGxlIHRoaXMgcHJvcGVybHkgdG8gYWxsb3cgb25seSB0aGUgZWZpXyoKPiBkcml2
ZXJzIG9uIGFsbCBFRkkgcGxhdGZvcm1zLiAgVGhlIHBhdGNoIGRvZXMganVzdCB0aGF0IChsaW1p
dGVkIHRvCj4gdmlkZW8gZHJpdmVycykuCj4KPiBBbHRlcm5hdGl2ZWx5IHlvdSBjYW4gY2hlY2sg
Zm9yIGNvbmZsaWN0cy4gIENoZWNrIHdoaWNoIHBoeXNpY2FsIGRldmljZQo+IGJhY2tzIGVmaV9n
b3AsIGJsb2NrIHRoYXQgZnJvbSBiZWluZyB1c2VkIGJ5IGdydWIgZHJpdmVycy4gIFNhbWUgZm9y
Cj4gYWxsIG90aGVyIGRldmljZSB0eXBlcy4KPgo+IFRoZSBsYXR0ZXIgd291bGQgaGFuZGxlIHRo
ZSBjb3JuZXIgY2FzZSB0aGF0IHRoZXJlIGlzIGhhcmR3YXJlIHdoaWNoIGlzCj4gKGEpIHN1cHBv
cnRlZCBieSBncnViLCBhbmQgKGIpIG5vdCBzdXBwb3J0ZWQgYnkgdGhlIGZpcm13YXJlLCBhbmQg
KGMpCj4gZXNzZW50aWFsIHRvIGJvb3QgdGhlIHN5c3RlbS4gIE5vdCBzdXJlIGhvdyByZWxldmFu
dCB0aGF0IGlzIGluCj4gcHJhY3RpY2UsIG1vc3QgRUZJIGZpcm13YXJlIEkndmUgc2VlbiByZWNl
bnRseSBpcyBwcmV0dHkgY29tcGxldGUgd2hlbgo+IGl0IGNvbWVzIHRvIGhhcmR3YXJlIHN1cHBv
cnQuICBOSUMgZHJpdmVycyBhcmUgbWlzc2luZyBzb21ldGltZXMsIGlQWEUKPiB0byB0aGUgcmVz
Y3VlIDspCj4KPiBOb3RlIHRoYXQgdGhlIHNhbWUgY29uZmxpY3QgZXhpc3RzIGZvciBmaWxlc3lz
dGVtIGRyaXZlcnMgdG9vLCB1c3VhbGx5Cj4gYm90aCBFRkkgYW5kIGdydWIgRkFUIGRyaXZlcnMg
YXJlIGFjdGl2ZS4gIEx1Y2tpbHkgd3JpdGUgYWNjZXNzIHRvCj4gdGhlIEVTUCBpcyB2ZXJ5IHJh
cmUsIHNvIHRoaXMgaXNuJ3QgbXVjaCBvZiBhIHByb2JsZW0gaW4gcHJhY3RpY2UuCgpJIGFtIG5v
dCBzYXlpbmcgaXQgaXMgbm90IGEgcHJvYmxlbS4gSSByYXRoZXIgc2F5aW5nIHRoYXQgSSBkbyBu
b3QgbGlrZQp0aGUgc29sdXRpb24uIE9yIGV2ZW4gd2UuLi4gSSBkaXNjdXNzZWQgdGhlIGlzc3Vl
IHdpdGggVmxhZGltaXIgYW5kIGhlCmFncmVlcyB3aXRoIG1lLgoKQW55d2F5LCB3aHkgY2Fubm90
IHlvdSB1c2UgR1JVQl9WSURFT19CQUNLRU5EIGNvbmZpZyB2YXJpYWJsZT8KSWYgaXQgaXMgbm90
IGFjY2VwdGFibGUgcGxlYXNlIHByb3Bvc2UgYSBzb2x1dGlvbiB3aXRob3V0IGRpc2FibGluZwpk
cml2ZXJzIGN1cnJlbnRseSBidWlsZCBhbmQgcHJvdmlkZWQgYnkgdGhlIEdSVUIuIFdlIGFyZSBP
SyB3aXRoIG5vdApsb2FkaW5nIHNvbWUgZHJpdmVycyBidXQgd2UgYXJlIGFnYWluc3QgZGlzYWJs
aW5nIHRoZW0gYXQgYnVpbGQuCgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251
Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
