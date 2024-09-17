Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0AAEFCAC593
	for <grub-devel@archiver.kernel.org>; Tue, 17 Sep 2024 18:07:44 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sqcbX-0003Ru-7E; Tue, 17 Sep 2024 14:07:11 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.philipson@oracle.com>)
 id 1sqcbV-0003Rd-0u
 for grub-devel@gnu.org; Tue, 17 Sep 2024 14:07:09 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.philipson@oracle.com>)
 id 1sqcbS-0002Ix-Rs
 for grub-devel@gnu.org; Tue, 17 Sep 2024 14:07:08 -0400
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 48HEMbis027041;
 Tue, 17 Sep 2024 18:06:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 message-id:date:subject:to:cc:references:from:in-reply-to
 :content-type:content-transfer-encoding:mime-version; s=
 corp-2023-11-20; bh=9F9vzJMjt9Zyu+yQjSXi2VXfbTPfqdItd9Q4WGB938k=; b=
 M4BkVcauTgjKwVx4Y+6+cBgh8NubUHF3//C8JfqXxxh8YaqcVrBxS81x5O0eADj4
 E3c79ovLLLIhdJi+VBh8nJM7GAWPJOVisBREsDFYkrdk7NcZaub1T1VYkRC9NbUx
 F+OiC2ID2qD3Q5uQIwzNm7qU0VFtVtY6CdgCdfp3/pfLrRZYphG//ce+G4LGTwIv
 ZEoBKNeyvkW5egbj6+I3XPhLKS45fQeZPwfU3/8/V/BkAfJk7qxl0GcrWcASrTH9
 8hQKfpB2PzQoggdTP1hmWFVkCqxnUB4RNA1uqYI4LApEJbUXDYn+VQXU69/qw0kV
 /XT7l2sRqJR3cAk5tgQkYQ==
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 41n3nfpx23-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 17 Sep 2024 18:06:56 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 48HH0C2Q015047; Tue, 17 Sep 2024 18:06:56 GMT
Received: from nam12-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam12lp2176.outbound.protection.outlook.com [104.47.59.176])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 41nyg3gepp-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 17 Sep 2024 18:06:56 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tLvyAJontuZTEAfT3ntYZeX033UdJcUHX6TkwJ6FW0N2n+4iCxWRaimJfc7ZI7G4Mi0uoYDlE9f5jEx8KxAmDHBKU/ZfspIhB5RVRQxHUvKiI2qTzXd5zBYVWiOz0d3evIg7I98aXpmU/IZz5sxfvWuiwyZxDfLc1zDX8hESh6jSdzqVHmxCt9sEzIflZXaaOuTzVenpGRD+K+BVobTMWoVFJOlDYituT+ZR9yjw347jDuDKSNnn04Zo1fTfPMPq2ijHYZk4ya7E5lhjRR9si0YcNFbUcjqNwxoiLxtBsG5gtDw0m5IxTB3rOVS921iPS+M/kwnmSIQdUpBjDmCLSg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9F9vzJMjt9Zyu+yQjSXi2VXfbTPfqdItd9Q4WGB938k=;
 b=eDvnrCS7YCmGhPNrZZ/Enjzj+GrWbCfNzQcGUg4mdmywTan7EfLYG/jrvj8nMPXFuHGawVMH9LnTj1Ncf/Iy9v6oMkh8t1zsPQU1LyzuAHwlILPEsnk7viIQ8WXy89WXcgJAq9EMp4nhRz5JBpdddgQ6vcDyaSwWXA2h1QhYTZLmtuTYJcwq1FUZBJt2cgWqC6DeEEJjnMfwRWxcMm5MOGY8fBCHGnWDq+OSxteoHfnhLxf0gQNoqZMdaXO2KNqN5UAB7KT7qnfr29up2OKazR1yGRxVE/061Jsi2fRBA1k9GMrwOGqzd4d7pqq3NVU2tepzZHSFkAUgbPnjOLHqwg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9F9vzJMjt9Zyu+yQjSXi2VXfbTPfqdItd9Q4WGB938k=;
 b=TFxM+1DLo8oJJHb5BvmpGt0TB3c+oEEd4w/CaFcwmjxG32FzBDTjCHO362YiEMDBdQPDbElOkteRopsIIBf0mjgwqQvPOTtCy0+/jox5/Pibwfdty8dTQ4ax2u2Ez6daYhGmCINRGsOoQkueEhhuj3I4kAwzKjev+hFJMwN9zgc=
Received: from DS0PR10MB7224.namprd10.prod.outlook.com (2603:10b6:8:f5::14) by
 CH0PR10MB5097.namprd10.prod.outlook.com (2603:10b6:610:c2::5) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.7982.16; Tue, 17 Sep 2024 18:06:54 +0000
Received: from DS0PR10MB7224.namprd10.prod.outlook.com
 ([fe80::c57:383f:cfb2:47f8]) by DS0PR10MB7224.namprd10.prod.outlook.com
 ([fe80::c57:383f:cfb2:47f8%7]) with mapi id 15.20.7982.012; Tue, 17 Sep 2024
 18:06:54 +0000
Message-ID: <ce831709-19c3-4b9d-a89a-0f6019559e41@oracle.com>
Date: Tue, 17 Sep 2024 11:06:51 -0700
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 07/24] mmap: Add grub_mmap_get_lowest() and
 grub_mmap_get_highest()
To: Sergii Dmytruk <sergii.dmytruk@3mdeb.com>, grub-devel@gnu.org
References: <cover.1724676214.git.sergii.dmytruk@3mdeb.com>
 <53b0bed98ecce34d8b5a4dadb6b4fbf769dd5d36.1724676214.git.sergii.dmytruk@3mdeb.com>
Content-Language: en-US
In-Reply-To: <53b0bed98ecce34d8b5a4dadb6b4fbf769dd5d36.1724676214.git.sergii.dmytruk@3mdeb.com>
X-ClientProxiedBy: PH1PEPF000132EF.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:518:1::37) To DS0PR10MB7224.namprd10.prod.outlook.com
 (2603:10b6:8:f5::14)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR10MB7224:EE_|CH0PR10MB5097:EE_
X-MS-Office365-Filtering-Correlation-Id: af0aecaa-7dac-4092-ca08-08dcd74382d6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?K1RLZ3lmQThmZFRMa2tiblNDelFVd2xwQXNaZFhFS1lkMDdsSnF4aUZRRUxU?=
 =?utf-8?B?RmZmbDJjWldSVXF6N01CZWVhSFJiWTZzZFlHZHFoMmdVRlVJckFkWmVtVkFx?=
 =?utf-8?B?b0tJNW43S2xmM2V2OTd4bnB0ZVIrTDdxaGcyKzVoWHNHOGFFS1l4cnh6b1Nr?=
 =?utf-8?B?SGM4NklwUkFsZitTaFNMTitIcSsxOXRmT3RzNFdXaVY0WlZxNGc4ZjZKUStL?=
 =?utf-8?B?Y05NOUFyNWRnLy9WWWhLUFF5OTlBaUxjTUU5OGZoWllsR3lEaHdlN2pFdXIw?=
 =?utf-8?B?bGp5YW5aTll1bmd2UnJMOGNZQmg5Y296cU9TUHdmanRHSlBYRnZLWHpKdnNl?=
 =?utf-8?B?bDNBWmM5QlQ4ZmhDOUE0bHdIby9EcFlRbGw2M2FLZzg1bVlLSm9oWXBlNXIw?=
 =?utf-8?B?bFZ5QUFiTnNHN1IwOGk0ODZzcUhmTmU0NWJzQ1ZGNGFMQnU0cVg0TEkvU3ZC?=
 =?utf-8?B?RUZIVGZOdUFGcUcvKzQvWUZ6TUQ0S3NUenQyaVVhalVFTmIyOUJQN1Nzb2g1?=
 =?utf-8?B?VzMrUTRmTHpkM1V2ZHQxaHNRcHhMdEo5QzUzT0JmK1oyZnB5OGNEdmNHT1dT?=
 =?utf-8?B?czhSWHMzRjJQMUZJZWo2SGpXNkVza21McjkxZi80ajRqV2FqSTRIK29qZU45?=
 =?utf-8?B?bGprZ0dVdTBvNml5a1JydnpYTE9ySHVNQUljWk5GL2t0aGlCNnZJZHRrUjF5?=
 =?utf-8?B?UTRMTkQ5Q08vYWI1b3JJNGxDdWtpZERRQ3pLckdydlN2UGtsSmpmRjREZk9I?=
 =?utf-8?B?T0dGNlV3bjZtZGRKU2UzdnA4VjJLMGNGazZtcXh2MUNaMVhxTEpBdW4rcDNu?=
 =?utf-8?B?cG0zTHAwekFNUnlsM24xYWs0eWFyd2ZXTFd1ZDlzQVlYVjAvYlBOWCtYNldR?=
 =?utf-8?B?bHRLNGZYd1BRb094TEIrUzRXdVVsRUhFam1uL2JQZm1udXZoUmR6a2RCTzNN?=
 =?utf-8?B?VGRwUTFDa0lYVTF4TDlrVlY0ZGpMVmxHOWRoWlB0ZG1BckFsTm5sbW9KdTFs?=
 =?utf-8?B?djRBQjVQTW5RWHN6aHFaaGRFaXM4cTRVanJtRkVJRHpHK0NtTkJkdy9VV0ph?=
 =?utf-8?B?Zm01cFZZMDgyMzM1TXBvTy90QXpxWXU4TC9hMkZtSnY0QjdEMzJRcFhZYm9U?=
 =?utf-8?B?L0tXM0JBenBlWk53TFoySFJveXVzemw0YWNTR0lUOGhUT3AveitGL1FjZTUz?=
 =?utf-8?B?aWRJdjhNcHdEaXhDRURPQ09sTXdKNkZTNFJxZlh4eFBUNzV4dGJIdWdFU3Z1?=
 =?utf-8?B?YUZHbEFVUk55NUFRaWJVT1NqcnRXR09vblhEanFaNGNUd2ZVQkNWaGZsODZY?=
 =?utf-8?B?eGIwc3lZVEt5VzVBcitpTW1CWDB1RXFZOHN3N3dJRktKSm1xb2lFd21ra3Vu?=
 =?utf-8?B?MEtZYWhpbDFzZjg5YVB0bm8wNHNYYyt2Q3N3K04zb1grSndLYjRyNm9TRUJj?=
 =?utf-8?B?cXkxMzVtWUs0VWxXRjAyZm1SdEM0YjhkOEthS2lndUZGeUI3NXpVSG8wT3p3?=
 =?utf-8?B?c29ydHE4azI0eFJwRXV6bHc0K3A1N3NKQTNpamRsdytXQ2RFdUFtYklqZ05N?=
 =?utf-8?B?ZlduVFh1Q01haTYrZ0ZlM0ZjWkV0MUNhejYwU2lMZzRUbW9mc2RLaURmVUtN?=
 =?utf-8?B?aDI5bEpURWJ4akRIcnJZQ0tybTRGRzd4ZEVFNEhnKzJ5b3c1cEZEcTQ5WS9F?=
 =?utf-8?B?N0dUYjA3U0tPbGVrNjdoeU5yK3VMNS9IaUJKMit4RkJ2ODR4UVF0Nm9XUW5u?=
 =?utf-8?B?dnZNQWMxUE9FNjRnaExDQ0x6dUhaeXJvUU9KL1JLWTlGdzJHb1dKZDJtVTZP?=
 =?utf-8?B?elhmc2ZFV0Nzb21MT3VVUT09?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR10MB7224.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Ni9zRU5OTkI5ejdXeml4L282QXhOQVk3SFV4NWVTZlJ6bHJaUWtkRFFaa2gx?=
 =?utf-8?B?T0FHOUNIc2M1TGg1a2NUOHM3ZWlwU2lLbUhZeEtVWms1dVFhVGI0NDVDQ3F5?=
 =?utf-8?B?dVVUK0dkMGZtMDZzN0dNTjRvQk9Tc1VSK2ZiejY1QzlrdWZFL0pMaHBCSVh6?=
 =?utf-8?B?L1l2Nm1VYUFLdzFiSGE0Y01SckhDekRQZnlIQXV6WXg0eXdTN3RPbUk1M1hU?=
 =?utf-8?B?ZXVURzJYYkZ3UVA1aDNvV2ZlOXNFSDFqY2w2VFhXNWpzcUQzTThFZ2ZnQisx?=
 =?utf-8?B?cHBTZVZrMVVIazVTb1R4dDk3Njc0UFdrRGFSWHRHS29WUXgxTEZRQXhkWVRK?=
 =?utf-8?B?NzhzdkQwWVhoOEttaHI4VFdTNmd0T2djMkxZNE5rSlVsRnlCNXZpMS9RZDM0?=
 =?utf-8?B?NnNPY1Y2RU5UMUY0MXJaSjVXdzN1c0YvMVF0MVlreHlTVVZpVGhTSThzempk?=
 =?utf-8?B?UG9mR0xSRFFReWtoMUhTWng2QjRFWWNRaXUycCt2MkJrQm1vOFRZQWR0clNO?=
 =?utf-8?B?ejZIRDlvNlVZeGRyWlIwMFdBek1sNWNMK1MwZmQrVnNRQ1d6SkRLaHNFNGQv?=
 =?utf-8?B?dkVOckwxWnJYNHJOb2N2WjNZRmRYTmI2RzYvb0hzWHFJNUlVbEhFRU5hMXFG?=
 =?utf-8?B?YzlIVVY3RVBhd2hhVHg4cVJyUVBHK0FFRkVaVHdkdDBISW5YSGZMVzM0c3Nm?=
 =?utf-8?B?TGhxZ1VoU3BSRTZzTnc2em1TK0RsTG8wNkR3ZGRHcldzQ05ZdlNGNlg4YkJT?=
 =?utf-8?B?dnI3T3ZWc09pVEdHUlVSOEdxZ0V0M01xQTJ4RDdaN1JCM2dCWmZUWUI0ck5n?=
 =?utf-8?B?Qi9sSGtlYVFOZVJtekxQMVlLcSsvTWpieVg3NTU2OTdsemVESUcvU0ordVMw?=
 =?utf-8?B?SXgxWGNHaVp5M3hXTEVIY2MwWE1MWlY4c0dVbjZGSzZaQU1DbVlmcFlYV0Qv?=
 =?utf-8?B?N3g3UHpDQm5nSUZNY3R4TVNqVDB5aFZNWWtxbTRVKzYzTVVPeEhDYU5Ec2F3?=
 =?utf-8?B?cHlPZ0ZnNnlEdkF6RjA3TkJkUTdoU0dyWGY3ZUNiYmgxMEhSTzJqZmJSc2dn?=
 =?utf-8?B?ZEVwc09jaDdZbDNEbUJURmw3TDJYQzgrNTJRSDlISUhxWkpWc1AzVVVMcS9E?=
 =?utf-8?B?VHFDWWRtQmNoUlErV3djcnM4L3gvK2VVR3pFTW05L0FNb0F3RWFFOEN0aVBq?=
 =?utf-8?B?ZmVTYkRHZ3hHMzlDSDdpT24vdG93Mm0wM2VpQzQyb1FtWm1VMVY4b05tMGxh?=
 =?utf-8?B?aGFqc2tZZ2w5N2pEMTVLS3AvNnd5OXBocDE1VUpITVBvMzA0QldjTVdnNGVG?=
 =?utf-8?B?UXNiUStZV1ZsNFdyMk1ZdlhxSWlobFM2STcyUEd1dnVMMmRHeHA2aVVWRWd6?=
 =?utf-8?B?ZFQvMitXUHFXcUV0TWN4UFFYbmpXT0thaWxiZm1XQ3hCeG4yaVAvRTNUaHFo?=
 =?utf-8?B?RXhRdHZaOTFka2JVQVBTM0lGOU9qOVlNRWVPTjcxSzYzNUdYcDUxQ0c5SzNW?=
 =?utf-8?B?V0doZUJlVktZWVdwbmdQVWNHRm14c3BmSGtRU09XUkZnTmRIeUwxbWtIbjNO?=
 =?utf-8?B?aC9reXNwSUNpR29ZMzJFaEtCTWsrMCszcXh6ZW1iWm5zaGZvakRDWGw5T1la?=
 =?utf-8?B?d3V4L0RBQzdWMExSZndSZmNHL0Q1WnBYa1dCRFk4REs5KzhLQ3o4VHFrbXp4?=
 =?utf-8?B?NmIrQmJWS0YvQ05obXRYaDJSYWdvNHUwT254WVNEL0gwbkxONWVGY3ZTKyts?=
 =?utf-8?B?aDFkaHhGMXF2T2d0RHo0Qi9QUTdYcEZ1aUlnekJuUGYwTTMwV2JSWGxmMEdw?=
 =?utf-8?B?dStrd28yVTJCeG54YXV1SXJ3aDNrT0tIZFl6Nm1kZjNZa0lZOFNVZzBxc1B5?=
 =?utf-8?B?STVPSy9KbTBxREtsWXNrd2ZSV1QzbzdDa2d3K25kVjFXKzJFSHI2eVFuNnFO?=
 =?utf-8?B?R21tZmJWa2twL1dSNEwyRVFFZnZuNG5aYVR6cnZpOWJ5NUszWDVWRDRTNURH?=
 =?utf-8?B?YXVaRHZzOElVM2RvUFVuUXIvekFLM0NzdFFOcUNmRnBDR1dKQUMvNGFqdzVN?=
 =?utf-8?B?aVNPUVZ0SnlXNC9xM0ZxSnAvRGltN2VQOVlpUmtpaVcxcnBydnpqa3pZRVUx?=
 =?utf-8?B?Z2ZOT1FCaUtZMXc4TUFJMHFxUWFLSmR3UlJ0NzREbkZsYnVPeU1UQS9CQ2xx?=
 =?utf-8?B?UlE9PQ==?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: eXiSM9X4If8hc3yvHzYJEANw43MqYDQjuYmzDz6zbgfzyW5sSq3EfTyxaiRIH4M9gDfwqgxoS8fWJHpB0+qJuKn3+0TkN9E2t+vLad83xW+JCP/HoPf17C21V8mpzAgtnLaIxmd0qDiMQMnrKjZKOU9/CPPY1D76Sc2myDsDczd5yZuSMOHnik+mB4roSDu2XnZ0hPiJONIA6B7Dn24EMoAXqbaFn+DM82YvI98tx9k357LKckqRVfHeG5iM1kCCaRW48eGgTpatt7UsjwohIaUSQMI6gNLlTRgNDwMcCbyR7P49jUJ4dGXtftI16tdnYrSYcMBzqqBQQqwRAnrpvKto6eem94Z0si9BF3qIVl3gTuq951mHFy3LzJf/tSkvWavd/XC+VIQXORwoLT0GPH1HG1pRlGPU7S/a8ktQJVkOU3dPXghDckAAFvIGzXEh4bIterINFm4GlZcLjMs+hMFfbZGvKKY8tXVpflAB9duVQiTEma05sxSo+xnnPXjME2RFCvciDgS9kF7mrpUdRSB1b1ToLPjE8wftUEjsalgpo2VD5BLh7MOvxSLpAHvzEn4hHqretlg/ax7qNVRD9HS/q7WmDBrNo5iBRttys2g=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: af0aecaa-7dac-4092-ca08-08dcd74382d6
X-MS-Exchange-CrossTenant-AuthSource: DS0PR10MB7224.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Sep 2024 18:06:54.1642 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /I9KCtWG7JKoELAVY8jBSvPUITwg7w/THpbtwtj321j0EaN13CJUV0FzX7l0gHlB2mRS+3faWZrGGosfLgDsB+HzdniM+OYbl5wbko1/iSM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR10MB5097
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.60.29
 definitions=2024-09-17_08,2024-09-16_01,2024-09-02_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 bulkscore=0 adultscore=0
 suspectscore=0 mlxlogscore=999 phishscore=0 malwarescore=0 mlxscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2408220000
 definitions=main-2409170128
X-Proofpoint-GUID: pOkw9OvUgUlcNmFQPdkufBvaPbU7p_Fp
X-Proofpoint-ORIG-GUID: pOkw9OvUgUlcNmFQPdkufBvaPbU7p_Fp
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=ross.philipson@oracle.com; helo=mx0b-00069f02.pphosted.com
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
From: Ross Philipson via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: ross.philipson@oracle.com, trenchboot-devel@googlegroups.com
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gOC8yNi8yNCA1OjQ0IEFNLCBTZXJnaWkgRG15dHJ1ayB3cm90ZToKPiBGcm9tOiBEYW5pZWwg
S2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgo+IAo+IFRoZSBmdW5jdGlvbnMgY2FsY3Vs
YXRlIGxvd2VzdCBhbmQgaGlnaGVzdCBhdmFpbGFibGUgUkFNCj4gYWRkcmVzc2VzIHJlc3BlY3Rp
dmVseS4KPiAKPiBCb3RoIGZ1bmN0aW9ucyBhcmUgbmVlZGVkIHRvIGNhbGN1bGF0ZSBQTVIgYm91
bmRhcmllcyBmb3IKPiBJbnRlbCBUWFQgc2VjdXJlIGxhdW5jaGVyIGludHJvZHVjZWQgYnkgc3Vi
c2VxdWVudCBwYXRjaGVzLgoKQWZ0ZXIgZGlzY3Vzc2luZyB0aGlzIHdlIHRoaW5rIHRoZSBiZXN0
IGNvdXJzZSBvZiBhY3Rpb24gaXMgdG8gc3VibWl0IAp0aGUgZmlyc3QgNyBwYXRjaGVzIHN0YW5k
YWxvbmUgKGFsc28gc2VlIG15IHJlc3BvbnNlIHRvIHBhdGNoIDExIHRoYXQgaXMgCmNvbWluZyku
IEZvciB0aGlzIHBhdGNoIEkgd291bGQganVzdCByZW1vdmUgdGhlIGxhc3Qgc2VudGVuY2UgYWJv
dXQgVFhUIApzbyBpdCBpcyBub3QgdGllZCB0byB0aGUgRFJUTSB3b3JrLgoKVGhlbiB5b3UgY2Fu
IHN1Ym1pdCB0aGlzIHNldCAod2l0aCB0aGUgY291cGxlIG9mIHRoZSBjaGFuZ2VzIEkgc3VnZ2Vz
dGVkIAplYXJsaWVyKSBhbmQgd2UgY2FuIG1vcmUgZWFzaWx5IGdldCB0aGlzIHBhcnQgaW4uCgpU
aGFua3MKUm9zcwoKPiAKPiBTaWduZWQtb2ZmLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBl
ckBvcmFjbGUuY29tPgo+IC0tLQo+ICAgZ3J1Yi1jb3JlL21tYXAvbW1hcC5jIHwgODMgKysrKysr
KysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKwo+ICAgaW5jbHVkZS9ncnViL21l
bW9yeS5oIHwgIDMgKysKPiAgIDIgZmlsZXMgY2hhbmdlZCwgODYgaW5zZXJ0aW9ucygrKQo+IAo+
IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvbW1hcC9tbWFwLmMgYi9ncnViLWNvcmUvbW1hcC9tbWFw
LmMKPiBpbmRleCBjOGM4MzEyYzUuLjgwZDZjNjBiOCAxMDA2NDQKPiAtLS0gYS9ncnViLWNvcmUv
bW1hcC9tbWFwLmMKPiArKysgYi9ncnViLWNvcmUvbW1hcC9tbWFwLmMKPiBAQCAtMjYsNiArMjYs
NyBAQAo+ICAgI2luY2x1ZGUgPGdydWIvY29tbWFuZC5oPgo+ICAgI2luY2x1ZGUgPGdydWIvZGwu
aD4KPiAgICNpbmNsdWRlIDxncnViL2kxOG4uaD4KPiArI2luY2x1ZGUgPGdydWIvc2FmZW1hdGgu
aD4KPiAgIAo+ICAgR1JVQl9NT0RfTElDRU5TRSAoIkdQTHYzKyIpOwo+ICAgCj4gQEAgLTM0Myw2
ICszNDQsODggQEAgZ3J1Yl9tbWFwX3VucmVnaXN0ZXIgKGludCBoYW5kbGUpCj4gICAKPiAgICNl
bmRpZiAvKiAhIEdSVUJfTU1BUF9SRUdJU1RFUl9CWV9GSVJNV0FSRSAqLwo+ICAgCj4gK3R5cGVk
ZWYgc3RydWN0Cj4gK3sKPiArICBncnViX3VpbnQ2NF90IGFkZHI7Cj4gKyAgZ3J1Yl91aW50NjRf
dCBsaW1pdDsKPiArfSBhZGRyX2xpbWl0X3Q7Cj4gKwo+ICsvKiBIZWxwZXIgZm9yIGdydWJfbW1h
cF9nZXRfbG93ZXN0KCkuICovCj4gK3N0YXRpYyBpbnQKPiArbG93ZXN0X2hvb2sgKGdydWJfdWlu
dDY0X3QgYWRkciwgZ3J1Yl91aW50NjRfdCBzaXplLCBncnViX21lbW9yeV90eXBlX3QgdHlwZSwK
PiArICAgICAgICAgICAgIHZvaWQgKmRhdGEpCj4gK3sKPiArICBhZGRyX2xpbWl0X3QgKmFsID0g
ZGF0YTsKPiArICBncnViX3VpbnQ2NF90IGVuZDsKPiArCj4gKyAgaWYgKHR5cGUgIT0gR1JVQl9N
RU1PUllfQVZBSUxBQkxFKQo+ICsgICAgcmV0dXJuIDA7Cj4gKwo+ICsgIGlmIChncnViX2FkZCAo
YWRkciwgc2l6ZSwgJmVuZCkpCj4gKyAgICByZXR1cm4gMDsKPiArCj4gKyAgaWYgKGFkZHIgPj0g
YWwtPmxpbWl0KQo+ICsgICAgYWwtPmFkZHIgPSBncnViX21pbiAoYWwtPmFkZHIsIGFkZHIpOwo+
ICsKPiArICBpZiAoKGFkZHIgPCBhbC0+bGltaXQpICYmIChlbmQgPiBhbC0+bGltaXQpKQo+ICsg
ICAgYWwtPmFkZHIgPSBhbC0+bGltaXQ7Cj4gKwo+ICsgIHJldHVybiAwOwo+ICt9Cj4gKwo+ICsv
Kgo+ICsgKiBUaGlzIGZ1bmN0aW9uIGNhbGN1bGF0ZXMgbG93ZXN0IGF2YWlsYWJsZSBSQU0gYWRk
cmVzcyB0aGF0IGlzIGF0IG9yIGFib3ZlCj4gKyAqIHRoZSBwYXNzZWQgbGltaXQuICBJZiBubyBS
QU0gZXhpc3RzIGFib3ZlIHRoZSBsaW1pdCwgfjAgaXMgcmV0dXJuZWQuCj4gKyAqLwo+ICtncnVi
X3VpbnQ2NF90Cj4gK2dydWJfbW1hcF9nZXRfbG93ZXN0IChncnViX3VpbnQ2NF90IGxpbWl0KQo+
ICt7Cj4gKyAgYWRkcl9saW1pdF90IGFsID0ge34wLCBsaW1pdH07Cj4gKwo+ICsgIGdydWJfbW1h
cF9pdGVyYXRlIChsb3dlc3RfaG9vaywgJmFsKTsKPiArCj4gKyAgcmV0dXJuIGFsLmFkZHI7Cj4g
K30KPiArCj4gKy8qIEhlbHBlciBmb3IgZ3J1Yl9tbWFwX2dldF9oaWdoZXN0KCkuICovCj4gK3N0
YXRpYyBpbnQKPiAraGlnaGVzdF9ob29rIChncnViX3VpbnQ2NF90IGFkZHIsIGdydWJfdWludDY0
X3Qgc2l6ZSwgZ3J1Yl9tZW1vcnlfdHlwZV90IHR5cGUsCj4gKyAgICAgICAgICAgICAgdm9pZCAq
ZGF0YSkKPiArewo+ICsgIGFkZHJfbGltaXRfdCAqYWwgPSBkYXRhOwo+ICsgIGdydWJfdWludDY0
X3QgZW5kOwo+ICsKPiArICBpZiAodHlwZSAhPSBHUlVCX01FTU9SWV9BVkFJTEFCTEUpCj4gKyAg
ICByZXR1cm4gMDsKPiArCj4gKyAgaWYgKGdydWJfYWRkIChhZGRyLCBzaXplLCAmZW5kKSkKPiAr
ICAgIHJldHVybiAwOwo+ICsKPiArICBpZiAoZW5kIDwgYWwtPmxpbWl0KQo+ICsgICAgYWwtPmFk
ZHIgPSBncnViX21heCAoYWwtPmFkZHIsIGVuZCk7Cj4gKwo+ICsgIGlmICgoYWRkciA8IGFsLT5s
aW1pdCkgJiYgKGVuZCA+PSBhbC0+bGltaXQpKQo+ICsgICAgYWwtPmFkZHIgPSBhbC0+bGltaXQ7
Cj4gKwo+ICsgIHJldHVybiAwOwo+ICt9Cj4gKwo+ICsvKgo+ICsgKiBUaGlzIGZ1bmN0aW9uIGNh
bGN1bGF0ZXMgaGlnaGVzdCBhdmFpbGFibGUgUkFNIGFkZHJlc3MgdGhhdCBpcyBiZWxvdyB0aGUK
PiArICogcGFzc2VkIGxpbWl0LiAgUmV0dXJuZWQgYWRkcmVzcyBpcyBlaXRoZXIgb25lIGJ5dGUg
YWZ0ZXIgbGFzdCBieXRlIG9mIFJBTSBvcgo+ICsgKiBlcXVhbCB0byBsaW1pdCwgd2hpY2hldmVy
IGlzIGxvd2VyLiAgSWYgbm8gUkFNIGV4aXN0cyBiZWxvdyBsaW1pdCwgMCBpcwo+ICsgKiByZXR1
cm5lZC4KPiArICovCj4gK2dydWJfdWludDY0X3QKPiArZ3J1Yl9tbWFwX2dldF9oaWdoZXN0IChn
cnViX3VpbnQ2NF90IGxpbWl0KQo+ICt7Cj4gKyAgYWRkcl9saW1pdF90IGFsID0gezAsIGxpbWl0
fTsKPiArCj4gKyAgZ3J1Yl9tbWFwX2l0ZXJhdGUgKGhpZ2hlc3RfaG9vaywgJmFsKTsKPiArCj4g
KyAgcmV0dXJuIGFsLmFkZHI7Cj4gK30KPiArCj4gICAjZGVmaW5lIENIVU5LX1NJWkUJMHg0MDAK
PiAgIAo+ICAgc3RydWN0IGJhZHJhbV9lbnRyeSB7Cj4gZGlmZiAtLWdpdCBhL2luY2x1ZGUvZ3J1
Yi9tZW1vcnkuaCBiL2luY2x1ZGUvZ3J1Yi9tZW1vcnkuaAo+IGluZGV4IDZkYTExNGExYi4uOGYy
MmY3NTI1IDEwMDY0NAo+IC0tLSBhL2luY2x1ZGUvZ3J1Yi9tZW1vcnkuaAo+ICsrKyBiL2luY2x1
ZGUvZ3J1Yi9tZW1vcnkuaAo+IEBAIC02OSw2ICs2OSw5IEBAIHZvaWQgKmdydWJfbW1hcF9tYWxp
Z25fYW5kX3JlZ2lzdGVyIChncnViX3VpbnQ2NF90IGFsaWduLCBncnViX3VpbnQ2NF90IHNpemUs
Cj4gICAKPiAgIHZvaWQgZ3J1Yl9tbWFwX2ZyZWVfYW5kX3VucmVnaXN0ZXIgKGludCBoYW5kbGUp
Owo+ICAgCj4gK2V4dGVybiBncnViX3VpbnQ2NF90IGdydWJfbW1hcF9nZXRfbG93ZXN0IChncnVi
X3VpbnQ2NF90IGxpbWl0KTsKPiArZXh0ZXJuIGdydWJfdWludDY0X3QgZ3J1Yl9tbWFwX2dldF9o
aWdoZXN0IChncnViX3VpbnQ2NF90IGxpbWl0KTsKPiArCj4gICAjaWZuZGVmIEdSVUJfTU1BUF9S
RUdJU1RFUl9CWV9GSVJNV0FSRQo+ICAgCj4gICBzdHJ1Y3QgZ3J1Yl9tbWFwX3JlZ2lvbgoKCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwg
bWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFp
bG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
