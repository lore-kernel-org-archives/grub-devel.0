Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 87837C52D7D
	for <grub-devel@archiver.kernel.org>; Fri, 16 Aug 2024 03:15:06 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1senQF-00075y-Hj; Thu, 15 Aug 2024 23:14:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jan.setjeeilers@oracle.com>)
 id 1sejay-0007AI-AS
 for grub-devel@gnu.org; Thu, 15 Aug 2024 19:09:28 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jan.setjeeilers@oracle.com>)
 id 1sejaw-0002Rd-Jf
 for grub-devel@gnu.org; Thu, 15 Aug 2024 19:09:28 -0400
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 47FLvmDu029233;
 Thu, 15 Aug 2024 23:09:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 message-id:date:subject:to:cc:references:from:in-reply-to
 :content-type:content-transfer-encoding:mime-version; s=
 corp-2023-11-20; bh=BUteqkCMR2XqDgNv4jt8aaGNnAUMsbXJQu82e/3NnHE=; b=
 O0RHqDyeqCTTA0l31Pr3aGbqF5M9B41uz2fgfI4XoALjcRWFlmPQrlFMp2lGlUI6
 HrUB0kVyK70GbZQAJXVD2mtSTSJFh7dT+aeVteLxxr6vlHqFnL4tF6Pzz/DQ1o67
 9Vv/dnzIZwGhI9WkKHLmZYaKVpE/ZQABrXc+tTsvJW4IpSmyJGh6zMeO60PkK13K
 lCwNT2o7poHe8VPjAxMFazd8x172VipV0tpmaBkLWapL96IRf2YIQsosZewNMTzc
 pnzmFNihsmA+H7yjzee8jYbMoXdMozQOF1Kk0HbZQZJIZEKlBlw6eQbf4EDv3MBz
 xSlSV4WsS0lmspkTPEYGMQ==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4104gap9pt-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 15 Aug 2024 23:09:22 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 47FLj0WK021144; Thu, 15 Aug 2024 23:09:21 GMT
Received: from nam11-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam11lp2174.outbound.protection.outlook.com [104.47.58.174])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 40wxnj7wka-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 15 Aug 2024 23:09:21 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PhnATgl29DsNQwEhwY7zpiNuVyyh86fCiCl860b16UkhAuiqbzzXXg1Tkr659F4qKykkHG0fLvWSaniwP+5P4uRxnPXU/L7KvgGZ+hEFWqbz77u3LXAEZtXu6eV+vgoXwQa3r/IX7TzQBpQXraEI1SFFL0fImG/Z3WDOukv///utVa22BjXMTSimOdLbzq5mENBlci8D9TX+rANbHu+CoYjm9RZGJnSjaeMrGRzqD9HiRpmA/X/87v4/RsDcBXPSVs/k39QkzGfBCLtoNKv3zDtAWbt9I06UCps5hlbO+TgqNTF6WcR+8m0p/Ps1Bnzr9nz+BvqKKpSuOZnhkEOeww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BUteqkCMR2XqDgNv4jt8aaGNnAUMsbXJQu82e/3NnHE=;
 b=a5mycRVdyNzvn0z7tf7V+09eqZ86zHgClMsAvZXId8+a3BSk80Q4jlmzogh4056XQbEP/ZH7zD4Py2IV8U8RbrakLGp8ZiuFJRbThgHdFLgDu3HJh++U4k8uL6yqYuELsdovqgu3ya39eix7csy4UsvtJWdUkBYbPjNfwKLHAvkjk2prIqG05tK17VZXy9GM++ST/uV1ccdrDej8qsn/7QW1mqkfAu9rQcNkrg6o8Q6pcQwGVKyWoUtUH8xEEm2atuM9sjBDTn3F8HBFjUJbMDQKER9aWU1SEfvP9U+AUu4HiPr1iqvLv0mjIjiHIoiB6sgeR7C5UtmMeAb1iIORJQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BUteqkCMR2XqDgNv4jt8aaGNnAUMsbXJQu82e/3NnHE=;
 b=T1yjcAVUFc6UgVfG86GragPkzLm99JiXYiIl4mdoCcT65pqqK/OIKLw2iqljsS3nt4aRdTNDJrV/WAn4ieoBngWPYvocTAgKouyhWTfZznfThuUq38d50WT3NNrQ4e5Rboddi1j2g+PaeFaqCD2GyiSs+pSFdsmXOg4WFcY8ekQ=
Received: from SJ0PR10MB5834.namprd10.prod.outlook.com (2603:10b6:a03:3ee::16)
 by DS0PR10MB6726.namprd10.prod.outlook.com (2603:10b6:8:139::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.7875.18; Thu, 15 Aug
 2024 23:09:19 +0000
Received: from SJ0PR10MB5834.namprd10.prod.outlook.com
 ([fe80::836f:ab13:8b3e:83ff]) by SJ0PR10MB5834.namprd10.prod.outlook.com
 ([fe80::836f:ab13:8b3e:83ff%6]) with mapi id 15.20.7875.016; Thu, 15 Aug 2024
 23:09:19 +0000
Message-ID: <547f01ec-02b5-4bfb-9a20-1e1678a68c98@oracle.com>
Date: Thu, 15 Aug 2024 16:09:17 -0700
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 07/10] nx: set the nx compatible flag in EFI GRUB images
To: Mate Kukri <mate.kukri@canonical.com>, grub-devel@gnu.org
References: <20240815095135.185868-1-mate.kukri@canonical.com>
 <20240815095135.185868-8-mate.kukri@canonical.com>
Content-Language: en-US
In-Reply-To: <20240815095135.185868-8-mate.kukri@canonical.com>
X-ClientProxiedBy: SJ0PR03CA0206.namprd03.prod.outlook.com
 (2603:10b6:a03:2ef::31) To SJ0PR10MB5834.namprd10.prod.outlook.com
 (2603:10b6:a03:3ee::16)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ0PR10MB5834:EE_|DS0PR10MB6726:EE_
X-MS-Office365-Filtering-Correlation-Id: 225343c2-837e-4c85-012a-08dcbd7f4a97
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|376014;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?am9TNGtKdTcxdUxWcTZxMFUzTTNHeWtTVkNCeGRNYktOZDRaYXNGY1YwVGhE?=
 =?utf-8?B?TDZlWnlpSUVsUng2dWUvWU9hYU9yUW4rWXRzZVY5a0g4Wk9aTXhGUnlER0tC?=
 =?utf-8?B?MVRhWDJ4NkZTcjIwMDVremcvUjRUbXBGQjFtWU43R0ZYYU5iSU5aNkh2SzNJ?=
 =?utf-8?B?S3JYTEdpVTlEMHJWODQ2Ym9LVTI0Ny9IT2J3WDRKdWZ4dC9FWTNxZTJMTTNo?=
 =?utf-8?B?SnkzQWpZRkdkbU1uQmZNWVdsbDV0WW9GOVNIU29JMEE0eURsczBuQUF2Y0do?=
 =?utf-8?B?YU85Z0t0S1RQOUZyd1RZVk9LQjVDWTBYQk9vWjF6RGhud2ZGS1h4L0k3LzFV?=
 =?utf-8?B?MThsenVDMWpnMVNxZGZvNEpmVUlwT0s5K2pEM2xCeVpBRCs2UkJtTGM1WVVF?=
 =?utf-8?B?OFBMT0FBVDIyRURITVhtUHY4NVhNTFhhQ0VHTWdCREx3ZTgvamNxY0JBTVB2?=
 =?utf-8?B?LzlFcDNOMkI5cGxsbU5iVUpqazVody90eUZXeEtYWkhqcGtuWGJjaVkzcEE0?=
 =?utf-8?B?aEhCODhweGJvbUo5OXk1RG5Eb2RWRGhteWR4QzJFcEUxYnlqSXVSL3ZtV0Rk?=
 =?utf-8?B?Y1d2MnNidFc1cGVSRUZudUZZZnRpeCtTZXllRFhoM1pkdHFSODlNK0JjdnpX?=
 =?utf-8?B?Vm9oc3lFb01QWEZUS21aTWpkeWkzYXVjY01yQTVBN3FoMG9DUXZFVDhnT0dG?=
 =?utf-8?B?Yi9CY3ZZZ21UQmpxNVQ1M0JKM0sxdURMUFY5TFFSVzRTRzlNQzJTb1BHRWtC?=
 =?utf-8?B?UnNvd2d0RitnOCs0NXRDa2ZBV2JML055blhFS2U3aG8xNko5VXI4Z1lyT0dY?=
 =?utf-8?B?amxQSGFZaVRaSjBjM2JjV2cxRWYvdDNITmkzblhqdkJEY1hvZ0tSbzhaenY4?=
 =?utf-8?B?UzFjMnJtVkdINDU4NmJnNm9LY29ySGZBQisrc1N1RmtOWFhsYmtvWmNtSkph?=
 =?utf-8?B?TXA5V2t6c2RNK1NxNENMU0RWVkVtL0FqSmNjT2NsUzh3VWRVcm5GQ1J4clVG?=
 =?utf-8?B?T0k4UGQxUFhmTmJ6dUI3MzJhVkljSkd0cEQvVVcyWGdlOVN5alpFa1Q4TERs?=
 =?utf-8?B?blJpK3BoZXMwV0ZEMkFCR3NFNFVNQy8xbE1xNGVHWEFNdE1tNFNCUmhnTUM0?=
 =?utf-8?B?Z0E2UkFiQ0w0aDRWQjZjT3lWWE80SDFydWh4UlowUmtIQlFyU1pvV1NyZ1NW?=
 =?utf-8?B?UWgwcjF2SkhNNnFIcVFmT0hsNnB2VGlpWjlEQnRFTm9XZWt2RDFBdkxyWE9C?=
 =?utf-8?B?N0s5eFNYQlVwWG1UY3JXZUpMOCtNc2lHMFF1RGUwWnNXWVR6S2VsTVdoRG8x?=
 =?utf-8?B?dWxFbHR1ZmZ1YWdJTzZSOXZBOXkzMTI0TExnL1E2aHhUWWRITXNwakZ3SkdU?=
 =?utf-8?B?TzY3QUo2NXl1Ymx5Sk5PY1JIQnJvTXZDWGVPdm0yME9DS0xSSkxvTW5aYVl1?=
 =?utf-8?B?S21ZU21QVytEVURDYnJDS1NUL1AwRmUxU0wxVk11eWJJemFzTUFDdHdxZDJN?=
 =?utf-8?B?VW1XcDMyZDBxL2NsN200OE8zOE1VNDZkcGxObGNTTE12MUhtM3BLSXpXa09Z?=
 =?utf-8?B?TktERHljSkNIanFJcGY0Q1pmenBvKzMwNlgwaDR1eGl5MzN6K2lyWUFUNVdn?=
 =?utf-8?B?ejdzbWgxN3VuZktWZ2ErS01iN28wVy9najF0TS9OY2tmZW5MVklBSEpXME5z?=
 =?utf-8?B?OUx5c3hkeDR4cVAyMkY5d2I2bkNtNmdlb1VVWWl4MlNYdUkzVjdwQ1ZQVjdN?=
 =?utf-8?B?c3lSemRETTJBemtORmJjY3hOL1Q5MDFXY2VDZ2EwcXZDcGVDalorSVlwWTNP?=
 =?utf-8?B?L2hFdWkvVUdXSUNScnFFdz09?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ0PR10MB5834.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?b3ltUDNtUWlwWVo4YVd1L1Y2NEwxWXprK0ZlNTdPWEFZb21zQkVtVllSeVdo?=
 =?utf-8?B?WjFsVDV0bGM1b1BKKzRHU0hKVGtFY2tUTE5iT3VPalo1bmhsSTBia0JXMklz?=
 =?utf-8?B?NHJwQ2g3VUdnQklhcFFFbVBjTWlHT05ENEhLS0hOSk1jZHpUek92SnJZelZC?=
 =?utf-8?B?TTVqYm9NNjVHd0JlNnBXRi9BRWkxU1lxV2JMYUkwTDAvMDZyWVdpd1VmazVL?=
 =?utf-8?B?L1RuMENvZjRuL05xQ0dzSU96WHR5TnI2MlFVMFNsdWdQaW5MRm1EVlhLdWdw?=
 =?utf-8?B?YkhCanNyVHJhcSs4eWFoMThUYzFIbXd4VjVSNWNlczVockJGMlB5YktXT1Jx?=
 =?utf-8?B?MFJ3NWszK2xydm85WEE0cGwzbkhhaUJIb3ZGVUw4UktoN3p2b2duVDVBeC8v?=
 =?utf-8?B?a2NRdEZrSE5PU1VtTGR4T0tKOTVpVHdYVENuOHVQZFRTVGNRYjR6VHFvOXBy?=
 =?utf-8?B?dENkT1ZaZFQrZVRqNy9nMDhicnZHNlcxc3FXUmJGQU0zMVlvMjAzOUw3ME1k?=
 =?utf-8?B?V3lwdG5QMnBYQUNWTUlucERjZ2VQaERKWjNBU2NsdHg3UjNRUEoxWDh1UVlQ?=
 =?utf-8?B?Y0tVLzFGMUdsZTNuUFJqSElvZVh3SEEyRTZZRmc3clFRY3MwRWVBeXFTbjE4?=
 =?utf-8?B?VlI0ZTFSWGZyTXpkZFlQZlJFb0M5MUk0dGxEZFlSa0ZUY0szSitJblRkWnJr?=
 =?utf-8?B?WXNVUmhJTi90RW5ORXlqVStoMkwrN3hmRGRxa2N5dGtCTklLZDduc0ZHbExn?=
 =?utf-8?B?ZnFYMmJNZEhsNytOWDYwRU9ZYXY2bW9nL2hvTTdyVGpHQ2Nac0JYOHU1WXFQ?=
 =?utf-8?B?YUx0WDQ2ZHBnQ0xtcU0vem56MW9jcW5SK252RTkveTVzSkNCdlFBRVlBSUxR?=
 =?utf-8?B?WnBvaVJaRE9HRFBkTEJkNjNhUy9QWWxYckJMOUx6MFM0NllhVzg2Smo2dWx5?=
 =?utf-8?B?bXBIRzFDMWV4OWdWeURRdW4wemdJMXcvd1NKWWpIbGVIK09qMHEzdi9BUUdL?=
 =?utf-8?B?SnR5azkraTFXaW8yaXNnS0dITFdEdUxLWFpSdUNxQXdpcklUZU9OL1FqbFFV?=
 =?utf-8?B?UGZMOUxFam03OWFoMG1FREpNd0pkcDAwaUtOZGhGNmFha1k3V1ZDVGdlb2Rh?=
 =?utf-8?B?UlJERVprUERudS9FNDliTWxUajRUYk5DQXk3RFhYRHFGcGZ1UnluUEp4TlZE?=
 =?utf-8?B?Zld2eWgwelRtZGoxSmUzNlZTaHphNEtrN05jTFVVWFFhZ3lOeG9oSy9teXNT?=
 =?utf-8?B?UzFIT3ROaElZdWFHbEl6MjBkOCtTMUxJTlBacmVxeVg5ekZlV2U4OXV1dHJO?=
 =?utf-8?B?OUlZVHRUNkoyR0NKZHh1d2Q0Nk5HZC9rUnpIS1NXOEgvOGlGNzMyc2c3bXF0?=
 =?utf-8?B?Rmh3ZlNRUmVhTjZSRnQ0L0JSWDBVSlBPSSt1MG5aclFNK2tlZDU2VXZjSENU?=
 =?utf-8?B?UWFjTTFqRjgrZmZkVUUzbVdOcm95eXFuaWxzc0szODZLUndGUkpXZHdPZEM5?=
 =?utf-8?B?NWdwd1dockRITjlRcjluMmJpN1gwVFY1dTVDTHlJWUtBRnpWbElJdW9ma1Nt?=
 =?utf-8?B?SVFVRTlGMHV0L3JRQXR1VzNqRkdSSmpaVllEWlVtRlFUUVRIL2J6V3RTUk9j?=
 =?utf-8?B?aEp3VEhXeUZycTZidkFUZUFXeUlSYXVLd1gvYXp2R1A5Qm5SaHNoSWxwZE9K?=
 =?utf-8?B?VHBwMVNRdlNiaks5ZU91MDg1UEdoQ21yRDJWZW44Z1A0VW9ZSU9UQTdYbUdn?=
 =?utf-8?B?TzBlWndUV2FUVHVVZStzRDhSSkl6TkRvSXRWcUcxaTlnMVlYaENyMWtCVHc1?=
 =?utf-8?B?RUM0Sjh0M2FwalFMd1Vjb2pBWGxITHVCTlBkcWZOUUtxTFBaWmpoWGgwUklj?=
 =?utf-8?B?cjFDK1p4eG5FVExicXY4V2VyUEdMWjFwR0RuTmFoc290N2UwYlNPcEdQTm96?=
 =?utf-8?B?dkFVWWEvMnNoSTJvMllrc2EyeEJKSzdDS29URllDdWxXVEpxU3ZqUWN6MVEx?=
 =?utf-8?B?U2tMZEQ3djFWUTZlcmxINE9mWm53MVA2a0NKc2xyU3M4cXp0d0FHVW4yV0NB?=
 =?utf-8?B?SEdqWFlubkpmQm5NeVJQZzJvakhNT3VRT1Q0TkxPaHE4QVdPbzcxMnl6cVh3?=
 =?utf-8?B?WnVCdk9LQWd0OGJlSnZrQitSUmFBWUg1ejhhVE80c2tVNDBobk42ejFXU09V?=
 =?utf-8?B?b1E9PQ==?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: s4POsiE74GzLDm+QqL0RLBmjT/cPESX7B5OM+W2uOinaB7c9jnAuxQsmv5n0p7wlUm2z7jjJq9lcordIYacWF9Wehuo1KoWrHjBwi2WP0xKiWl2e8avpzTdwV0gAWiQDCKw0us4WfxB3Sox9y3jrmZBzO3gUNtnt6Ooxh3MVAfisK8C4acCHqjLlbEP890ApvJKQVFFbOGl/dvEtAOzv8laIlw5b/dADzo4YmbZ6ydhzj4l2PQeibcZmxhe8sw5o3BvUH9mBDnwaayH6OuJ8EGPA4fmdgU/oI1PQJboK7s2eK89iPERNS7brwMIORbJEvEbFiaCrmpt2PWqcEWcas+dXrCZkCOvu8h+H/q3UT/K+g/+jpwGz5GK5KhjEGsIYXoFVxz7U+9h7a9ILcTFmYyZpsKOuo053kyAJYZGyl31erX0DCDZeuSPe//maV/29fDZ7nTcB1VvNTQdcJilPP0EORh5tSSYf7ihorVodiCkT5Y12j4zig4hAaRv3FXaCGztYsHw2GFoe6XCuAu56gmF4qcIAU/bHNbJyB7fgWeGop6ClwAefLI/Hygo8MweYW0Pq4aac8KT7afiNPc2b+wOACy5+6bUT3nplrnlIgmw=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 225343c2-837e-4c85-012a-08dcbd7f4a97
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR10MB5834.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Aug 2024 23:09:19.1109 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZVj9o5Cxk/YjXk8xyuZ5f/WaANmQJNFbyjyZArKvvEgXCC5KbgqF8mNicIELaVj3u8Nv67D3JDL4YB6ze+BX5dUMYNyH0lP8yFcJc5wYo1U=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR10MB6726
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1039,Hydra:6.0.680,FMLib:17.12.28.16
 definitions=2024-08-15_15,2024-08-15_01,2024-05-17_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxscore=0 bulkscore=0
 phishscore=0 malwarescore=0 suspectscore=0 spamscore=0 mlxlogscore=999
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2407110000
 definitions=main-2408150168
X-Proofpoint-GUID: ky_FaukAI1BU_qkklEWNToiVRRDzrLtt
X-Proofpoint-ORIG-GUID: ky_FaukAI1BU_qkklEWNToiVRRDzrLtt
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=jan.setjeeilers@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 15 Aug 2024 23:14:32 -0400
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
From: Jan Setje-Eilers via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Jan Setje-Eilers <Jan.SetjeEilers@oracle.com>,
 Peter Jones <pjones@redhat.com>, Daniel Kiper <daniel.kiper@oracle.com>
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

CkkgZG9uJ3Qgc2VlIGFueSBzdXJwcmlzZXMgd2l0aCB0aGUgZmlyc3QgNywgaWYgeW91IHdhbnQs
IHlvdSdyZSB3ZWxjb21lIAp0byBjaGFuZ2UgbXkgU09CIHRvIFJCLiBJZiBzb21lb25lIGZvcndh
cmRzIG1lIHRoZSBsYXN0IHRocmVlLCBJJ20gaGFwcHkgCnRvIHRha2UgYSBsb29rIGF0IHRoZW0g
YXMgd2VsbC4KCi1qYW4KCk9uIDgvMTUvMjQgMDI6NTEsIE1hdGUgS3Vrcmkgd3JvdGU6Cj4gRm9y
IE5YLCB3ZSBuZWVkIHRoZSBHUlVCIGJpbmFyeSB0byBhbm5vdW5jZSB0aGF0IGl0IGlzIGNvbXBh
dGlibGUgd2l0aAo+IHRoZSBOWCBmZWF0dXJlLiAgVGhpcyBpbXBsaWVzIHRoYXQgd2hlbiBsb2Fk
aW5nIHRoZSBleGVjdXRhYmxlIEdSVUIKPiBpbWFnZSwgc2V2ZXJhbCBhdHRyaWJ1dGVzIGFyZSB0
cnVlOgo+IAo+IC0gdGhlIGJpbmFyeSBkb2Vzbid0IG5lZWQgYW4gZXhlY3V0YWJsZSBzdGFjawo+
IC0gdGhlIGJpbmFyeSBkb2Vzbid0IG5lZWQgc2VjdGlvbnMgdG8gYmUgYm90aCBleGVjdXRhYmxl
IGFuZCB3cml0YWJsZQo+IC0gdGhlIGJpbmFyeSBrbm93cyBob3cgdG8gdXNlIHRoZSBFRkkgTWVt
b3J5IEF0dHJpYnV0ZXMgcHJvdG9jb2wgb24gY29kZQo+ICAgIGl0IGlzIGxvYWRpbmcuCj4gCj4g
VGhpcyBwYXRjaAo+IC0gYWRkcyBhIGRlZmluaXRpb24gZm9yIHRoZSBQRSBETEwgQ2hhcmFjdGVy
aXN0aWNzIGZsYWcgR1JVQl9QRTMyX05YX0NPTVBBVAo+IC0gY2hhbmdlcyBncnViLW1raW1hZ2Ug
dG8gc2V0IHRoYXQgZmxhZy4KPiAKPiBTaWduZWQtb2ZmLWJ5OiBQZXRlciBKb25lcyA8cGpvbmVz
QHJlZGhhdC5jb20+Cj4gU2lnbmVkLW9mZi1ieTogSmFuIFNldGplLUVpbGVycyA8amFuLnNldGpl
ZWlsZXJzQG9yYWNsZS5jb20+Cj4gU2lnbmVkLW9mZi1ieTogTWF0ZSBLdWtyaSA8bWF0ZS5rdWty
aUBjYW5vbmljYWwuY29tPgo+IFJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBl
ckBvcmFjbGUuY29tPgo+IC0tLQo+ICAgaW5jbHVkZS9ncnViL2VmaS9wZTMyLmggfCAyICsrCj4g
ICB1dGlsL21raW1hZ2UuYyAgICAgICAgICB8IDEgKwo+ICAgMiBmaWxlcyBjaGFuZ2VkLCAzIGlu
c2VydGlvbnMoKykKPiAKPiBkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnViL2VmaS9wZTMyLmggYi9p
bmNsdWRlL2dydWIvZWZpL3BlMzIuaAo+IGluZGV4IDRlNmU5ZDI1NC4uOTg4N2UxNGIyIDEwMDY0
NAo+IC0tLSBhL2luY2x1ZGUvZ3J1Yi9lZmkvcGUzMi5oCj4gKysrIGIvaW5jbHVkZS9ncnViL2Vm
aS9wZTMyLmgKPiBAQCAtMjMxLDYgKzIzMSw4IEBAIHN0cnVjdCBncnViX3BlNjRfb3B0aW9uYWxf
aGVhZGVyCj4gICAKPiAgICNkZWZpbmUgR1JVQl9QRTMyX1NVQlNZU1RFTV9FRklfQVBQTElDQVRJ
T04JMTAKPiAgIAo+ICsjZGVmaW5lIEdSVUJfUEUzMl9OWF9DT01QQVQJMHgwMTAwCj4gKwo+ICAg
I2RlZmluZSBHUlVCX1BFMzJfTlVNX0RBVEFfRElSRUNUT1JJRVMJMTYKPiAgIAo+ICAgc3RydWN0
IGdydWJfcGUzMl9zZWN0aW9uX3RhYmxlCj4gZGlmZiAtLWdpdCBhL3V0aWwvbWtpbWFnZS5jIGIv
dXRpbC9ta2ltYWdlLmMKPiBpbmRleCA4YzU2NjA4MjUuLjg0NWUwODRlMCAxMDA2NDQKPiAtLS0g
YS91dGlsL21raW1hZ2UuYwo+ICsrKyBiL3V0aWwvbWtpbWFnZS5jCj4gQEAgLTE0MTcsNiArMTQx
Nyw3IEBAIGdydWJfaW5zdGFsbF9nZW5lcmF0ZV9pbWFnZSAoY29uc3QgY2hhciAqZGlyLCBjb25z
dCBjaGFyICpwcmVmaXgsCj4gICAjcHJhZ21hIEdDQyBkaWFnbm9zdGljIHB1c2gKPiAgICNwcmFn
bWEgR0NDIGRpYWdub3N0aWMgaWdub3JlZCAiLVdkYW5nbGluZy1wb2ludGVyIgo+ICAgI2VuZGlm
Cj4gKwlQRV9PSERSIChvMzIsIG82NCwgZGxsX2NoYXJhY3RlcmlzdGljcykgPSBncnViX2hvc3Rf
dG9fdGFyZ2V0MTYgKEdSVUJfUEUzMl9OWF9DT01QQVQpOwo+ICAgCVBFX09IRFIgKG8zMiwgbzY0
LCBoZWFkZXJfc2l6ZSkgPSBncnViX2hvc3RfdG9fdGFyZ2V0MzIgKGhlYWRlcl9zaXplKTsKPiAg
IAlQRV9PSERSIChvMzIsIG82NCwgZW50cnlfYWRkcikgPSBncnViX2hvc3RfdG9fdGFyZ2V0MzIg
KGxheW91dC5zdGFydF9hZGRyZXNzKTsKPiAgIAlQRV9PSERSIChvMzIsIG82NCwgaW1hZ2VfYmFz
ZSkgPSAwOwoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3Rz
LmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
