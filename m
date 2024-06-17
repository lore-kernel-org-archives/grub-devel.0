Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C2689C27C79
	for <grub-devel@archiver.kernel.org>; Mon, 17 Jun 2024 16:02:18 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sJEn3-0007Yd-8k; Mon, 17 Jun 2024 12:01:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1sJEn0-0007Xd-NR
 for grub-devel@gnu.org; Mon, 17 Jun 2024 12:01:02 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1sJEmx-0005Lk-R1
 for grub-devel@gnu.org; Mon, 17 Jun 2024 12:01:02 -0400
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 45HEBSr5005076;
 Mon, 17 Jun 2024 16:00:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 date:from:to:cc:subject:message-id:references:content-type
 :in-reply-to:mime-version; s=corp-2023-11-20; bh=30Xx0uTjXaLcGzA
 /OvQfGp8SJZzgzdnuSPmQJ4OuaQA=; b=KME+MtaL5g0zsRl2iFEgDry8CCYbqzk
 bM2MmfNZCrVpfkCNVTSV/YfJdwiiBQ+TcBphky7vGJbCaUj6sA2RDatf8s9jOSKE
 YETZkzSJJVOPsNuApoNUpPBhLyBdqGymlgoJYgJvomnxmU7ZKyag9eZfPwOkF8ZY
 ozyiW2UY/Wt8h772EIN6vRJWvt1+SdiaJ//n3pOks23PmXR0SMvN6mmDqusEDHik
 wP/J2lm9gvtzZTaW/MMc1w7kaXqcOJ7wnSjXxewhqGlxbxvB1DHtg16rj1v4xNAY
 GZv0f/55c5ViKpjuYCc4M+1XhsDimQkMDfMU/KuUf0en8QoB/jnDiOg==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3ys2u8jyfc-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 17 Jun 2024 16:00:53 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 45HFVKtX029254; Mon, 17 Jun 2024 16:00:53 GMT
Received: from nam12-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam12lp2177.outbound.protection.outlook.com [104.47.55.177])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 3ys1d6s1f7-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 17 Jun 2024 16:00:53 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=CO0unhJNNM45Hhl+L1bg0s/v98Qf5Of2x83604wexZdlB4gWBgzabpPzJZ0aZwYBMEcGZ51DkVoVk5ddwt959w0jeXHyo4yYisF/5TjRWvWzOZcM1yUq1FSEnwYK3/rN8lfmU/F9eYY7YyMWUPOwgmeG/gCLzQWB4NRxFXenBzIkTqn8sjc1Pw+CWmBnzyidas1nR6bL7VKiXOGAzNVoeXA52g00PQh7ygXv2kdGb+KjySpOUQsNfwK65EW1xKIq2PZzEfU5HIf3mD9k3p8DIaCmLREdSyxiqSxeoYJtFwptouyEdN7C932xDsTayLRsEVHK0VfXkX4bp24QM8TbEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=30Xx0uTjXaLcGzA/OvQfGp8SJZzgzdnuSPmQJ4OuaQA=;
 b=MYNluVGOrqwC398V7wN7Y6rTZIsAovFoDt9pvHF6rdeo6+Gh4mWv6PS4W//9W2ZnrtdQo5sF2lhXHB7GCguXSlbYZeXZqcQBPJIdqGV8kqrEWfVPw5njCN2s/Po0uG9LZmGUA9X++C8bCXrrVC4m4oC7hWlyrGzuJhYC+mQo1ZXCEDFi6XmKTWjhCVFey0QV9C+YyhRU4zN6NdxkavypgIjcybf4PIeETSLu68V6jJa9UzGxaDmVaPXLjlrHEtaSmkO5JggRPa5cRjnu7tuPELXXtxJwrZvkRguhk73WZb2RGUcPhtbmMQPsNbyY7fR7hQ3dmMrgcOoW1gLasZTV8g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=30Xx0uTjXaLcGzA/OvQfGp8SJZzgzdnuSPmQJ4OuaQA=;
 b=SjSlPF79N2Zup0ygbhcHmpffijYg2WlldzFjgCPdoZm9qtXEXv2VqSgNhQUVX/NSZNmwS8+LUPp6QI8ZdpEyEfXTyQjddHp+AulZl7vNadVpLiL9Ef7tjDh/JC1FdxMf+FwlOCr3EARSZiqX4aEMherFK12JrXYVi0HrX8nzddQ=
Received: from LV8PR10MB7920.namprd10.prod.outlook.com (2603:10b6:408:1fd::10)
 by DS0PR10MB8055.namprd10.prod.outlook.com (2603:10b6:8:1fc::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.7677.30; Mon, 17 Jun
 2024 16:00:50 +0000
Received: from LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::c7d2:7ee3:c9c8:296e]) by LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::c7d2:7ee3:c9c8:296e%4]) with mapi id 15.20.7677.030; Mon, 17 Jun 2024
 16:00:50 +0000
Date: Mon, 17 Jun 2024 18:00:44 +0200
To: Gary Lin <glin@suse.com>
Subject: Re: [PATCH v17 08/20] libtasn1: Add the documentation
Message-ID: <ZnBdrI4jZzSJXq8i@tomti.i.net-space.pl>
References: <20240614064553.21614-1-glin@suse.com>
 <20240614064553.21614-9-glin@suse.com>
Content-Disposition: inline
In-Reply-To: <20240614064553.21614-9-glin@suse.com>
X-ClientProxiedBy: WA2P291CA0030.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1f::26) To LV8PR10MB7920.namprd10.prod.outlook.com
 (2603:10b6:408:1fd::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR10MB7920:EE_|DS0PR10MB8055:EE_
X-MS-Office365-Filtering-Correlation-Id: 6e36573b-773d-4fae-8833-08dc8ee6a8cc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230037|366013|376011|7416011|1800799021;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?K6tnT4o3HZjTFezFvzA9syKzJJD7Ok0FD03g7QK1qjQkHduGI+kKFXywYTH7?=
 =?us-ascii?Q?MTgJ35GelTcmUz6gCr5HcsRRHfrxqRuAYg18hjBpAORWSEcxcKEvnBz70d3v?=
 =?us-ascii?Q?TwE3JViDWonRpR0AmXFjAl2k6pIxNwwxtWEHlZ3eGF0xmvHE4DEHB8yssM6K?=
 =?us-ascii?Q?GgJCwZ3fHnjTCw+bhXcqZ9KivIKTBOpH2vcU2+bf+khBgNEhwU+dvsFYGOUz?=
 =?us-ascii?Q?BSPvRLvr6U8K4+zO7hES3BhZBmdrxeqKzg+d4V5JOygimUppFDHMKVvKS2ez?=
 =?us-ascii?Q?cFE4auB9q2zwl8RjRdGtgC0Vk0dobuBTyg8DOIG86VZInHxtvVoqb++GnooE?=
 =?us-ascii?Q?WD2mvHv5KbBgfYaqBdrgo+jsC/uTIiM57PkgRIGFO43YrpsZ7OADyfK3kL4l?=
 =?us-ascii?Q?IbqnTa9SpPUinxnoyjXoee96sjWJwSQ4UKybk/wFjXHPkyct0AUH4hwqz6RY?=
 =?us-ascii?Q?+ufHaQw7yAqYsTbzqRMk07uDS89NwkLPfQg+Hq+GfwCQYOonEsZ4ZONm8d5E?=
 =?us-ascii?Q?yujmCW7JfaMY9eusXmPBDdQVq4WklzmbAz9p5omHQr/AVfXPxuAo4IUCSwFE?=
 =?us-ascii?Q?G/qCFyzQNU5r93uefs6x8sEqilSfXIgPHqLr1x0eih9fo8TJnqPe5ituixWN?=
 =?us-ascii?Q?xmJIq90OP6Lm05TR38DOefIWPeCD3thy+JqNChcclXmqDheuQD19AbTzcqmY?=
 =?us-ascii?Q?IKkWxJDQtJrNvRLz4KMOW1a5pC4Lj7ueUX0Th+1nI8oqg+WVF7EUI/J7D3vS?=
 =?us-ascii?Q?vZHXusp4xE8tzHyj9lkgCO+rOCI6nf4647laaycQfgjAe0FW9biokiTqNuO3?=
 =?us-ascii?Q?WSNbyxKzNGskcWCipToQy4wm4zO7R0W02FMfB5lvrZKPpywQsamlVjwW1Rm2?=
 =?us-ascii?Q?oVKyFOHmPjUdmicIm9zgsP7+NDLyNyJvZrIZDtuoldZmuCe2f1ZZlHcsyPFx?=
 =?us-ascii?Q?PT4M/Gk4px5wI6ZEPDIPP9ZY6X3jbvDAXotuEqbBBr+FGufJSEEt2t1pV2aQ?=
 =?us-ascii?Q?fmNJBzpBGlhHFUZiqJx//hfmi3NqG8VEXFPCVpUZHQKH67lXlE/27p29nZi+?=
 =?us-ascii?Q?DXjwuwW2tc+2oqE3py0JHMgaQ4RnV24DfM9aFBouX3eWnqViJfesdo0jTwnI?=
 =?us-ascii?Q?aq6F1FVS+OEhk1rwEuQDQyqBV/t6Ew+U6fWHjOjJz+u+rCpgvw8VCoT8vf0f?=
 =?us-ascii?Q?Z1Rjbw2IK2Tl94cZVvHaK8L0YGo+fyl9cckQM5aFIK0KqBgpFbwXnDxt6+Kf?=
 =?us-ascii?Q?WUOeWK1lszlHSwAGk6QS?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8PR10MB7920.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230037)(366013)(376011)(7416011)(1800799021); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?xQ1aLsa76ZJk4rCD0n2RgBHWCLz3cS1RlS/d63dMHobg3CyIyg3cv1Ip5Fo8?=
 =?us-ascii?Q?khsy2VqFZblg8J/reKvGXvIoWE6uvZ02uiPt9iW4rJux+/UWkIyveo6UzcT3?=
 =?us-ascii?Q?1pFU6VZnRZcMQUuv2l029QXVkMebczBHjB1qlfcug0iimSTJvOcnf4twbcVF?=
 =?us-ascii?Q?cJLM0pRnwB7IaPAVjTrWi07BRCJR31q4PvL46JCTZB/9Bc2vRdCiDIxW65dT?=
 =?us-ascii?Q?HG6HAc1K5SpfpPa8IW894Ms637jyHhsC5qCj6MtrLE4ohFLTddNqY8MEwAXN?=
 =?us-ascii?Q?VXCkwAOyH1vtwGHquGN2haOiGz/mIyqvDlENkdHerc+aZLKkK4vnw2ZlZXWn?=
 =?us-ascii?Q?wg2M6pwPIEDBUo+B5h2NsLDrz5YUT2K6RGL0JQIlr2UCpzIu4Wx1KivHbGAI?=
 =?us-ascii?Q?dB3mcCqlWmgVrjdu1NFq44HbaDct+IPXyyvif5bPcHMo6SzwW6/BrmNVMYaM?=
 =?us-ascii?Q?/S+9Y9rdMaTtSmxBxrNDWFTY5Q1qdbH2oNOVvFTme21UxZv8nmZPbDDs8/4c?=
 =?us-ascii?Q?7QH16JA3aw1MlytzOFUF6ABwa3JQMLEE4+9PMUeKZeJblTAa6q2BhTGsGh9R?=
 =?us-ascii?Q?B6k1O9WFDge4RdnVxZgm56geG+IPWvuA7jHusg4R0JJcIVk5Db3f2z0hW3+e?=
 =?us-ascii?Q?qiI7noU9cgC5yB8zsgze0kTfLN4C+SmtOQbOmRfRIc7ffqlurOTks7WWRZxQ?=
 =?us-ascii?Q?PfQc3WW+RqMTeKaYBpOhKoeZOr+2AS7BSR2ILfGlHjyGq2s/zOaoZf90Lznu?=
 =?us-ascii?Q?k6i9fHpEturgM2KvpFZLGYXL8Z6ZMWibBtz0OepKU+6ilX3SWcmYXg2KK3r3?=
 =?us-ascii?Q?QkQd6nrl19YdO9mDOKfoeLwFXWcg5IF2pPsVoFgGPxXOiXI/gBwzKCF9j36m?=
 =?us-ascii?Q?VeYBqqxsXXpw3khgUIOHbEJFoPrpeelOxhq+3a6o71LxfZbZppNVJ8vBFqP2?=
 =?us-ascii?Q?OSRgdNx4783SdMlhcLGdAFomlwuFGWhpLzH1/yGzOddDThOs0pJRxnwFtzpF?=
 =?us-ascii?Q?35SRKCvec2o1BGXAxb4jiB0LkEpgoyiT0TRyfjCxK5xejMHNZm+y7TJkI7vZ?=
 =?us-ascii?Q?BdGATb9KXd8ikvxZJ9pgF9sneKtPhLo5sMOM/TeTQbIr0CikURIXLxtBgZOx?=
 =?us-ascii?Q?GMrEX0uXHRpTsO3BOntzs45u5CXVcwKZtcQRaFVC1+YA53fCZrF1XCga07yk?=
 =?us-ascii?Q?4K3OjG/d7iPAvmCPRMGc7HVlJUF4sKpfcmByy1cNY2Zkl+SUVw0PmOs6/ZPr?=
 =?us-ascii?Q?3w8lHzd0TWjs5kwUJ6Wa193ozGUvkOMqH1xC433RaRj5VtbBDPYnGcOtUMfQ?=
 =?us-ascii?Q?SGGg87nndvqVdauphm9EO9GlJLkfeFL7MHDiuaeUHslS9Gkku13FrQ3lN+/K?=
 =?us-ascii?Q?1CEQrZrT3l0SxuhkbACZJ10fepe7/0HMSfxtDnFLqwY57e5buBgzSQeDExA8?=
 =?us-ascii?Q?xJCgDl1IEGVmuaWY5CCnp/Q6F9QYNntYVenzcdqsUqtc+gzPOrtcYT5MeBoo?=
 =?us-ascii?Q?FlAU8jkIXHkzQ633mmS9HxHViGK99zQrAd5UTIBH0qr/5p48bp0W8t8my7We?=
 =?us-ascii?Q?Oeck14fNqzTSrq8flMKHxR0tAX1pxZ+YuJS8B/k8?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: 749avXO/z/EZrVVTU4+wUChmxRfn0Wx4wnm0ADHtmx0pPlWhr/zWKyJMT/i5Jya+4S6DxulmU0kWPOvJ/I8mgXhUqc2WafdW4AMYxR1YUg34yoa+6+yLBcZkZrJp+ZWlpjoMQ4BV5gIxevY5D4Cp6idnozCPinOBa+2L+Q+hZ1cmzmH5BkAs7vV7I+sD6xVgFqHokUefMZUp1L9A4lHKYKydonNeEamcl++fMFxsU1WWrNjKpH3cAX4N9NjNKnD7HFea2FpuHV/RA1eBdpBgujCjmyLTc2t/yblOZ6MVy6hjtGEdlZ0mAMml/prNh2gBVylzTnxrVsED2UKLTkdPl8pUkzX4XmyFbZQi+vYN4CGwS7b7U+e9TUXOn6xBdC8KAe9+rVFCIr/2LKYS2hznDOI1LtUQsDVxwW9RH8QtSFyNizXiJfLbVcLtMyi/UdXZSKFCvo3FeFzbefCAlBHKBHYhTj/KjwnIFQdMUMg+nwOFLM8B6BghCR4XfCBCuASFWepMwyfZfs0fmcIBHF9UtFrrs/TI6lKQsBzXnJiEdRG6aAwG4KUDAW5BELi4+nh9lS4nEeke7/nACZv10NcNCul515m70dDcTCQm4ToP1Pc=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6e36573b-773d-4fae-8833-08dc8ee6a8cc
X-MS-Exchange-CrossTenant-AuthSource: LV8PR10MB7920.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Jun 2024 16:00:50.6543 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: oiUnCjESXLtENOWIVogkZ57r9o+/QXjvB8cgJf68vdJT0EV9vAts0yQSAtJc/teVlyNHTsT5HEVbOefrihDD6Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR10MB8055
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1039,Hydra:6.0.680,FMLib:17.12.28.16
 definitions=2024-06-17_14,2024-06-17_01,2024-05-17_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 mlxscore=0 malwarescore=0
 mlxlogscore=999 phishscore=0 spamscore=0 adultscore=0 suspectscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2405010000
 definitions=main-2406170124
X-Proofpoint-GUID: fANJ6vWDQ0tUTyTc0yx-jv8ymxk0TgTL
X-Proofpoint-ORIG-GUID: fANJ6vWDQ0tUTyTc0yx-jv8ymxk0TgTL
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

T24gRnJpLCBKdW4gMTQsIDIwMjQgYXQgMDI6NDU6NDFQTSArMDgwMCwgR2FyeSBMaW4gd3JvdGU6
Cj4gRG9jdW1lbnQgbGlidGFzbjEgaW4gZG9jcy9ncnViLWRldi50ZXhpIGFuZCBhZGQgdGhlIHVw
Z3JhZGUgc3RlcHMuCj4gQWxzbyBhZGQgdGhlIHBhdGNoZXMgdG8gbWFrZSBsaWJ0YXNuMSBjb21w
YXRpYmxlIHdpdGggZ3J1YiBjb2RlLgo+Cj4gU2lnbmVkLW9mZi1ieTogR2FyeSBMaW4gPGdsaW5A
c3VzZS5jb20+Cj4gUmV2aWV3ZWQtYnk6IFZsYWRpbWlyIFNlcmJpbmVua28gPHBoY29kZXJAZ21h
aWwuY29tPgo+IC0tLQo+ICBkb2NzL2dydWItZGV2LnRleGkgfCAzMyArKysrKysrKysrKysrKysr
KysrKysrKysrKysrKysrKysKPiAgMSBmaWxlIGNoYW5nZWQsIDMzIGluc2VydGlvbnMoKykKPgo+
IGRpZmYgLS1naXQgYS9kb2NzL2dydWItZGV2LnRleGkgYi9kb2NzL2dydWItZGV2LnRleGkKPiBp
bmRleCAxMjc2YzU5MzAuLjYyODU2ZjBmMSAxMDA2NDQKPiAtLS0gYS9kb2NzL2dydWItZGV2LnRl
eGkKPiArKysgYi9kb2NzL2dydWItZGV2LnRleGkKPiBAQCAtNTA2LDYgKzUwNiw3IEBAIHRvIHVw
ZGF0ZSBpdC4KPiAgKiBHbnVsaWI6Ogo+ICAqIGpzbW46Ogo+ICAqIG1pbmlsem86Ogo+ICsqIGxp
YnRhc24xOjoKPiAgQGVuZCBtZW51Cj4KPiAgQG5vZGUgR251bGliCj4gQEAgLTU5Niw2ICs1OTcs
MzggQEAgY3AgbWluaWx6by0yLjEwLyouW2hjXSBncnViLWNvcmUvbGliL21pbmlsem8KPiAgcm0g
LXIgbWluaWx6by0yLjEwKgo+ICBAZW5kIGV4YW1wbGUKPgo+ICtAbm9kZSBsaWJ0YXNuMQo+ICtA
c2VjdGlvbiBsaWJ0YXNuMQo+ICsKPiArbGlidGFzbjEgaXMgYSBsaWJyYXJ5IHByb3ZpZGluZyBB
YnN0cmFjdCBTeW50YXggTm90YXRpb24gT25lIChBU04uMSwgYXMKPiArc3BlY2lmaWVkIGJ5IHRo
ZSBYLjY4MCBJVFUtVCByZWNvbW1lbmRhdGlvbikgcGFyc2luZyBhbmQgc3RydWN0dXJlcyBtYW5h
Z2VtZW50LAo+ICthbmQgRGlzdGluZ3Vpc2hlZCBFbmNvZGluZyBSdWxlcyAoREVSLCBhcyBwZXIg
WC42OTApIGVuY29kaW5nIGFuZCBkZWNvZGluZwo+ICtmdW5jdGlvbnMuCj4gKwo+ICtUbyB1cGdy
YWRlIHRvIGEgbmV3IHZlcnNpb24gb2YgdGhlIGxpYnRhc24xIGxpYnJhcnksIGRvd25sb2FkIHRo
ZSByZWxlYXNlCj4gK3RhcmJhbGwgYW5kIGNvcHkgdGhlIGZpbGVzIGludG8gdGhlIHRhcmdldCBk
aXJlY3Rvcnk6Cj4gKwo+ICtAZXhhbXBsZQo+ICtjdXJsIC1MIC1PIGh0dHBzOi8vZnRwLmdudS5v
cmcvZ251L2xpYnRhc24xL2xpYnRhc24xLTQuMTkuMC50YXIuZ3oKPiArdGFyIHhmIGxpYnRhc24x
LTQuMTkuMC50YXIuZ3oKPiArcm0gLXJmIGdydWItY29yZS9saWIvbGlidGFzbjEvCj4gK21rZGly
IC1wIGdydWItY29yZS9saWIvbGlidGFzbjEvbGliLwo+ICtjcCBsaWJ0YXNuMS00LjE5LjAvQGxi
cmFjZWNoYXJ7fVJFQURNRS5tZCxDT1BZSU5HQHJicmFjZWNoYXJ7fSBncnViLWNvcmUvbGliL2xp
YnRhc24xLwo+ICtjcCBsaWJ0YXNuMS00LjE5LjAvbGliL0BsYnJhY2VjaGFye31jb2RpbmcuYyxk
ZWNvZGluZy5jLGVsZW1lbnQuYyxlbGVtZW50LmgsZXJyb3JzLmMsZ3N0ci5jLGdzdHIuaCxpbnQu
aCxwYXJzZXJfYXV4LmMscGFyc2VyX2F1eC5oLHN0cnVjdHVyZS5jLHN0cnVjdHVyZS5oQHJicmFj
ZWNoYXJ7fSBncnViLWNvcmUvbGliL2xpYnRhc24xL2xpYi8KPiArY3AgbGlidGFzbjEtNC4xOS4w
L2xpYi9pbmNsdWRlcy9saWJ0YXNuMS5oIGdydWItY29yZS9saWIvbGlidGFzbjEvCj4gK3JtIC1y
ZiBsaWJ0YXNuMS00LjE5LjAqCgpQbGVhc2UgYWRkIGNvbW1hbmRzIGZvciBjb3B5aW5nIGxpYnRh
c24xIHRlc3QgZmlsZXMgaGVyZSB0b28uCgo+ICtAZW5kIGV4YW1wbGUKPiArCj4gK0FmdGVyIHVw
Z3JhZGluZyB0aGUgbGlicmFyeSwgaXQgbWF5IGJlIG5lY2Vzc2FyeSB0byBhcHBseSB0aGUgcGF0
Y2hlcyBpbgo+ICtAZmlsZXtncnViLWNvcmUvbGliL2xpYnRhc24xLXBhdGNoZXMvfSB0byBhZGp1
c3QgdGhlIGNvZGUgdG8gYmUgY29tcGF0aWJsZSB3aXRoCj4gK2dydWIuIFRoZXNlIHBhdGNoZXMg
d2VyZSBuZWVkZWQgdG8gdXNlIHRoZSBjdXJyZW50IHZlcnNpb24gb2YgbGlidGFzbjEuIFRoZQoK
cy9ncnViL0dSVUIvCgo+ICtleGlzdGluZyBwYXRjaGVzIG1heSBub3QgYXBwbHkgY2xlYW5seSwg
YXBwbHkgYXQgYWxsLCBvciBldmVuIGJlIG5lZWRlZCBmb3IgYQo+ICtuZXdlciB2ZXJzaW9uIG9m
IHRoZSBsaWJyYXJ5LCBhbmQgb3RoZXIgcGF0Y2hlcyBtYXliZSBuZWVkZWQgZHVlIHRvIGNoYW5n
ZXMgaW4KCnMvbWF5YmUvbWF5IGJlLwoKPiArdGhlIG5ld2VyIHZlcnNpb24uIElmIGV4aXN0aW5n
IHBhdGNoZXMgbmVlZCB0byBiZSByZWZyZXNoZWQgdG8gYXBwbHkgY2xlYW5seSwKPiArcGxlYXNl
IGluY2x1ZGUgdXBkYXRlZCBwYXRjaGVzIGFzIHBhcnQgb2YgdGhlIGEgcGF0Y2ggc2V0IHNlbnQg
dG8gdGhlIGxpc3QuCj4gK0lmIG5ldyBwYXRjaGVzIGFyZSBuZWVkZWQgb3IgZXhpc3RpbmcgcGF0
Y2hlcyBhcmUgbm90IG5lZWRlZCwgYWxzbyBwbGVhc2Ugc2VuZAo+ICthZGRpdGlvbnMgb3IgcmVt
b3ZhbHMgYXMgcGFydCBvZiBhbnkgcGF0Y2ggc2V0IHVwZ3JhZGluZyBsaWJ0YXNuMS4KCkRhbmll
bAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1k
ZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
