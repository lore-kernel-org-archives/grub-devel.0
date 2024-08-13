Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5EB64C52D7B
	for <grub-devel@archiver.kernel.org>; Tue, 13 Aug 2024 13:53:56 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sdrxj-0002e3-Ql; Tue, 13 Aug 2024 09:53:23 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1sdrxi-0002dg-Cy
 for grub-devel@gnu.org; Tue, 13 Aug 2024 09:53:22 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1sdrxg-0007lt-Lo
 for grub-devel@gnu.org; Tue, 13 Aug 2024 09:53:22 -0400
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 47D93HcZ005338;
 Tue, 13 Aug 2024 13:53:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 date:from:to:cc:subject:message-id:references:content-type
 :in-reply-to:mime-version; s=corp-2023-11-20; bh=43y3SHTCjwBFqgY
 HukNNCFWC/coByxHHQs/syI5QON8=; b=AlqWzRPdZdosZ04CIG8SqXO270NTVGf
 Fy8KtzS/yqvaM4KWsOO/XRltIeXiWuR2lnhdohc3ubXnQSmDKPOEO5PL7eQGnomQ
 Llv54fLBrTsUpbMsSpO/VKDvYEYHMfBkRwMbcFSAw81gIX7bLgy7G7dFmE5seguP
 Mo24vBqDQrdvHOgWP5N2VfZQiNamTxtltY1I68780UUoz++mshf4wICNZZfOSiWO
 Qk+z9CKNHvqH8vTigbRRO7b0+4IEqQWUU3apUTMtK6gxkEubcPymvKS5i5c1tG15
 1dl9SB+Zpc8cZdvpm1/hm5TpUPx6eFcWLKGn3xumC+6iSQpQT5Hdhyw==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4104gagh17-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 13 Aug 2024 13:53:16 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 47DCR1Pc000621; Tue, 13 Aug 2024 13:53:15 GMT
Received: from nam12-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam12lp2168.outbound.protection.outlook.com [104.47.59.168])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 40wxn8ghqm-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 13 Aug 2024 13:53:15 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=D+87lm+DNyNPyDjQTWSlQOEEKVxirMvu0Akx2BlYL2B3l3DPhxvlATfHXsQQ+2u8vFABYTzt+wXl98nZTszx0cWC2npSRhEafJlEZKwm5gzl45wv5iMEfUzfiJMm6dzOQMyQfH610YKVecTMbwUIl/7LxVKud/y70TIk814QdHVjJylvzR9RdKma42eh9aKDX6Dp+pUEIzdGnj4l4xCa60HwqKjn701dRe8TRTWPZrZjUDqvUlvagIWd+Jdbs8dtO1bclvhTs769c2iC4SN8+D/uoDKrsf1FUocd7kGeMFepfNkGtWHqs4V8kBlRePCwW06tBF8pi2yA5jwW2WZNTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=43y3SHTCjwBFqgYHukNNCFWC/coByxHHQs/syI5QON8=;
 b=LjNpTrRs/b1cbDSKpQKwMyXygV3S+YL4gNVF7/WfYDyYbhHTi9VhpsqhFc2/+m0beo4eNZkJbwnarKWjaJJ13NZuEKbwuO0gP4nyQ/h7JZ404Z6i1arVyqfIFtFf1Tuv7Z5TNHwZOTgEncjMIr1wx4sTIjBR2dTo7KScyVPXKxHefDA1BCMxasG3Zc/EURP3bD+CQxFoklT6nF+A8l4YUnAhT6SRTZBXe74qQSThYPmFigrLV+XdkvPPyNW+JMbzCoa2ILhca3GpYMTfzgpgXZccwNPX9v0AzDipSvOxtA+yFdkTCeOCF7BJoseWmTRJjAl5pQfnkZjn4ZLnbmvMeQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=43y3SHTCjwBFqgYHukNNCFWC/coByxHHQs/syI5QON8=;
 b=fV7dGKsLbz6Fo2is1T+ItFMVSAd1AxJcI/4sY6PXN7anBhfihWsCCwCwk/fFFSdMzy21o/+AS5gE0WPHp8P04ocWE5MZlGum3Q62MAXZWTzE2ILuo2fL1B9tis9bxncdfS/sCkAFXYThWAfpk6WlhRNaQuAx5f5IM3eHvCkzydA=
Received: from LV8PR10MB7920.namprd10.prod.outlook.com (2603:10b6:408:1fd::10)
 by LV3PR10MB7748.namprd10.prod.outlook.com (2603:10b6:408:1b4::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.7875.15; Tue, 13 Aug
 2024 13:53:00 +0000
Received: from LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::c7d2:7ee3:c9c8:296e]) by LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::c7d2:7ee3:c9c8:296e%5]) with mapi id 15.20.7875.015; Tue, 13 Aug 2024
 13:53:00 +0000
Date: Tue, 13 Aug 2024 15:52:56 +0200
To: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
Subject: Re: [PATCH 1/1] riscv: use time register in grub_efi_get_time_ms()
Message-ID: <ZrtlOAVwpTA1d0f5@tomti.i.net-space.pl>
References: <20240812141318.276757-1-heinrich.schuchardt@canonical.com>
Content-Disposition: inline
In-Reply-To: <20240812141318.276757-1-heinrich.schuchardt@canonical.com>
X-ClientProxiedBy: WA2P291CA0013.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1e::14) To LV8PR10MB7920.namprd10.prod.outlook.com
 (2603:10b6:408:1fd::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR10MB7920:EE_|LV3PR10MB7748:EE_
X-MS-Office365-Filtering-Correlation-Id: 5b53860c-feb4-4504-cefa-08dcbb9f3ed9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|376014;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?f7E7LujrkVK/h8O+fTZecmZXKfzLmIXhEykl7ErcUpT5i+HVw4UYcp4sQAPM?=
 =?us-ascii?Q?yot9xnwhwoV9+1xKkmlgz1g5i+j6dXNaL6f+S7jvOthSQtjN6akEWZTeLzq9?=
 =?us-ascii?Q?RJkK6ym7yjtB91x0fQSxw0V3ngx2vS+z/qPzoiAFoI0CmK5Ho2oG0TLRZ7pK?=
 =?us-ascii?Q?s0mEX4DAj/VDXW9DN7ANBDjvqUqkPTd1QiKHN53JRMd1kv9zHlXY23GFszRU?=
 =?us-ascii?Q?8mnXfMxGuGnVjQ9u+gEHz1rMqxh7kO2LUJetapogb9ACi6vmGss+ZYwx8OYg?=
 =?us-ascii?Q?7TGrTFbk7rXS+A54XhfWyL/UfM/2M8BQBM8XcCObWXMMDZuV9zrdy8u0LGMv?=
 =?us-ascii?Q?0kT75nYwM0a+cHtX9c2+2RD7Uk66wOpaxZaaYwGCcJHJOjMfswIMO9ZqF5G7?=
 =?us-ascii?Q?r/ZsOfDaZ63q14e8Ur9ZbsqhLOLfGWY8NTXPvia80Se551HspbI7EBhYkr6x?=
 =?us-ascii?Q?EjE1lzPK6Y3LywdYYqGkj2Eoa7Qv61OrtVPW6gTkffzhmvrz4GQ7MQ83jFjF?=
 =?us-ascii?Q?9LvIlcLp/PdrM5zlU6uO0NbjpsCkvkRMoQ+wvtF+E9A4wWEEjdjcmin6NbHf?=
 =?us-ascii?Q?fZMxRAwt0RvTa7TnD5Qg/eW6q6iaTIyHvPuJfEBgYPT5CpQvZXVXGigpqLgP?=
 =?us-ascii?Q?QKV/uv+UmP9MvFXtni4ZIJbOg7UXFx0UT+mIKTuURF10klPJvbAzaoQrYeU/?=
 =?us-ascii?Q?QNXqRmuNcTmwqH2i0eUjibt+GLnqd8v+edaoImiHOpdYExUXatX/Zav/WL7/?=
 =?us-ascii?Q?iu/n20gzl4nm7PEHI/F4YfNHbOWmyIi2Y29qkyI15AhTAeh0lX9TTY1RBucg?=
 =?us-ascii?Q?p0d+R7AFup92EPsylwYJhkVVRAWLFSwqnwloNGlgp2Khls36t1nF3zACrukg?=
 =?us-ascii?Q?Z1bWFpmSg0ebjBv7SzBTXK8VfowIsfycJmf3IiE1r48BmRu6t5bMwYmqc1eP?=
 =?us-ascii?Q?y44mEYgnNRL8NPr7wc/OB7oOIShZ+/8bbMfOF6A31l4H6AYkFK/5K/RMyIBG?=
 =?us-ascii?Q?gBx7WF/cn96mstYMW0TfydM+rEwbZygbZyrhbtuLK57e9f3gwrfK94L/ItdM?=
 =?us-ascii?Q?YMKdVS9ItildXdGnSzfA9Oj/Z0i4uxzUgvvgTvntvP+2zHaEo2b2BWqHcigc?=
 =?us-ascii?Q?Sne1w4Vw7w2FREPHjsWEh7/CdWf/mlLhq/Vo+XEYfsIT/yphv8CmbTdb5zXQ?=
 =?us-ascii?Q?O4yFruUCJYaG5IPk/FggxqSBJuAsNWYUezf/T4VVzvyumFxfQN7N7l3ctsOq?=
 =?us-ascii?Q?6TNhsYFu/4P9auwrWoeOV+i3R4UUY10AaXmXr2zKo6A27tnCiuQd0waCI24h?=
 =?us-ascii?Q?jmGzeR0Esho+uGpNax9mVeP1OGjdTQKeHyb+EUmM5X8tsA=3D=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8PR10MB7920.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?kkPXsWgR+53Ei5x1y0P04bTZN3plQe9Uz3wr+HH368drjHBqv+E4sgwv/xKu?=
 =?us-ascii?Q?yGfGXfBvFwvvYElNnvMOQXd+an0cELzGY4TjTHgMvXJnMw0+Hehu+PvnxIwk?=
 =?us-ascii?Q?6PS82aiJkn4dzmISEQKHJ+eUOGaF+OUrr/Zd3m6lhlT85SAzGAVdo103hYA8?=
 =?us-ascii?Q?Nf9ckCc23RpLsYCOyXtjoJrkiOGaJeBWuD501uMVAQtS26nqm0heth7XONEK?=
 =?us-ascii?Q?cKbkshTc1FSF8al+Y+MqPCwMlW+gaN3YiqeR0JbhthE01WIikYEZlIOHbf9b?=
 =?us-ascii?Q?6J/JxSXW3zA7nNSKSn19WQUVco1PHV3P9PHIngA5A37Egf1Qrn5La5Skrnnt?=
 =?us-ascii?Q?DylOckkJNqwkTP5WQAo+eQAFf0nzRZHcatTVzBkR49XCCM0idzln9Fu70AS9?=
 =?us-ascii?Q?jn2YuArCnU7zAUoickDKZ0NRx4EcbBC+5fTPy5gpNEAPEsRtGCboTsYF6MD6?=
 =?us-ascii?Q?6SFr0qS8s4iYv5Q8T+925j8ZMaj0pSW/6V20R7dmJMHg47S2oll3W+fKJ6tZ?=
 =?us-ascii?Q?/7Wwa9QXenPAwJxBffUWphbn/rTDuqwghKQr/lkkBtRTWrIvJHwH96HQuthY?=
 =?us-ascii?Q?9DLJjuzjoyz0k4AR3vJ1kd0GecKa9Z1GqHAEglrl9vIAmfPdbmZ4qevIIULt?=
 =?us-ascii?Q?nWsLBOKq0ombKIOV/+XC9zs1j+Kv9nT88g29HWBrdCFUNx+VVcXF6NYldFDS?=
 =?us-ascii?Q?5XSGY7SSLGapoR6TvzcVIY2dHZ/IM91z4MLQPrPTE6twr3ek4+9DnsEm/pF4?=
 =?us-ascii?Q?MgVfBVNzd3uWWdFZT95iYWrZEd7Cp05zgNZBK2+jaOCAZRQ6oRLzCq1J/LXt?=
 =?us-ascii?Q?xHp3Yhoz2z3nBCoocOdPLwiUJJtzqM2PpZOCTfE7fFfFhy/L7YO/rA71mIF4?=
 =?us-ascii?Q?yucT2VvS/x7m0TKxUvmndtALgyNFVawvOY4W/WlVoO1kNCQErLLFdyR2GY5w?=
 =?us-ascii?Q?b+8tE5aA8qg+//Opf0Z4mx2Jmv599wjGJmy3V4Z/8HIDy6NshZ7uja4DzNN2?=
 =?us-ascii?Q?Jmsb8LS3W/LelrWCxZzbjOT45H8Ih4N2+3/FTrL8naLwUpoJbFwULTczbLey?=
 =?us-ascii?Q?YGiWhWaYmfdlnliqHOFuaUFuLmzgkteKFtPSDueGI3VHhaUclkTv3Tc9OGQB?=
 =?us-ascii?Q?qXKGhbY+/v9Jh2HwVxvm4neeOfVqXkU1irAs6kvCuoQumN3Dc+IcPSIfN8qx?=
 =?us-ascii?Q?Eh048Azcs2L65QD5TZpJ3EOMk7xh7Pyr97iB/V7Oi8Ynb3FpMZV4Bd8d2nEf?=
 =?us-ascii?Q?BBsqBX0FwsdlvgVf8+QWchc8l7gA80DAjxzZnltowek4hvnZkOZnmL9+N+OM?=
 =?us-ascii?Q?oDFfSSgh13Nk6YjdYwZcUiiMzha3rZjVxel4uHdWM0JHZeXDCes2DNLBmcU8?=
 =?us-ascii?Q?gs+wbaNLs8cQ1O88aLARQoMgaIWed+kNVfBHxFy3uV7nuHxrkfKJdGnNYPnZ?=
 =?us-ascii?Q?gADz0+90aI94G/K5mTj8EM2vUppapGTtG9k3DpEl5JqQR0BPHQoI07q1Khqe?=
 =?us-ascii?Q?MYZtgy87r40/omk3ENLGlei01ko28GktiO6d/9ti2gvzKPeXakvP5BjnzJKH?=
 =?us-ascii?Q?KxPRruSfu9Ups76PVW7PulmA93A9uR2IkO8OTKo4?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: d2awtvpbt8W4EvhNbyy6ckRFTd17PSzPyj7D5385aatNdWvznurySDc/q6wdJlYeyV6pPWkWnKwuPLPGM4Tr5GEaXc+68bD44Wj4K23eHclkgtA78FiCOwC+/cVE2hhppV1CoJll4DBQWOuIMD8x7b3XLPsYsDrn+9exVceC8rF8WodBeYmt+pHTFHRjB4rZU/0JA5++KEMv8qcv06nBBMmN8WZ1eh5yo0i/beTm/oEpkF3RaXRRkts8i4tUJ+k+3q6772WBqMEvZ2IkUcepNwqQJ3Gi2CJiAIYkYM6JQSs/CtscNC4i8i6tyLCGiUICvKT1oEG5x6JzCie4s+qKgHZKJkdLsWrvU9Jf9boJNn5DN5N2oisopwoZ3Mrz+3IphWsdkhjFgh4StOcO3fgeDVt09x20DcmcRhsmdlI48Mv74550jUF4yPFtVu5nc7xSi4mQp0UaN/36e7bPVm+e4NEfSvHkgqgOaDuvKi0rX/K//mJI9SjjlaC2Lo+k0iGd3nLs5ZWepAXq8SKwTVz510Y4tkmRPD8TGSV9O+bPrFxIp69T9bzG41gbnBrgtJ93NixoWV6frwG1BvcIaAbBAAfagxR6Bk14KdxViOYvvQE=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5b53860c-feb4-4504-cefa-08dcbb9f3ed9
X-MS-Exchange-CrossTenant-AuthSource: LV8PR10MB7920.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Aug 2024 13:53:00.9397 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Txt2nDfffQTqQNnVbj3KKgjhMi90YSeflH+/Uk6RTFRnJUmmhDGyCxhmXvKaws5s3irsUWrkQ2H8nYeDkvn2Uw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR10MB7748
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1039,Hydra:6.0.680,FMLib:17.12.28.16
 definitions=2024-08-13_05,2024-08-13_01,2024-05-17_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 malwarescore=0
 mlxlogscore=999 bulkscore=0 phishscore=0 mlxscore=0 spamscore=0
 suspectscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2407110000 definitions=main-2408130100
X-Proofpoint-GUID: I4j39fjTQJ7FxQplXU5Ltxd6uqBEx1xb
X-Proofpoint-ORIG-GUID: I4j39fjTQJ7FxQplXU5Ltxd6uqBEx1xb
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
 GRUB development <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gTW9uLCBBdWcgMTIsIDIwMjQgYXQgMDQ6MTM6MThQTSArMDIwMCwgSGVpbnJpY2ggU2NodWNo
YXJkdCB3cm90ZToKPiBUaGUgY3ljbGUgcmVnaXN0ZXIgaXMgbm90IGd1YXJhbnRlZWQgdG8gY291
bnQgYXQgY29uc3RhbnQgZnJlcXVlbmN5Lgo+IElmIGl0IGlzIGNvdW50aW5nIGF0IGFsbCBkZXBl
bmRzIG9uIHRoZSBzdGF0ZSB0aGUgcGVyZm9ybWFuY2UgbW9uaXRvcmluZwo+IHVuaXQuCj4KPiBV
c2UgdGhlIHRpbWUgcmVnaXN0ZXIgdG8gbWVhc3VyZSB0aW1lLgo+Cj4gU2lnbmVkLW9mZi1ieTog
SGVpbnJpY2ggU2NodWNoYXJkdCA8aGVpbnJpY2guc2NodWNoYXJkdEBjYW5vbmljYWwuY29tPgoK
UmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+CgpEYW5p
ZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWIt
ZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5v
cmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
