Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5792CCF9C5F
	for <grub-devel@archiver.kernel.org>; Fri, 20 Sep 2024 20:16:34 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1srk3F-0006sH-1v; Fri, 20 Sep 2024 16:16:25 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.philipson@oracle.com>)
 id 1srk3D-0006rd-2v
 for grub-devel@gnu.org; Fri, 20 Sep 2024 16:16:23 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.philipson@oracle.com>)
 id 1srk3A-0002kQ-So
 for grub-devel@gnu.org; Fri, 20 Sep 2024 16:16:22 -0400
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 48KItWWq021522;
 Fri, 20 Sep 2024 20:16:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 message-id:date:subject:to:cc:references:from:in-reply-to
 :content-type:content-transfer-encoding:mime-version; s=
 corp-2023-11-20; bh=TgPSTGaIe72uLUduKFWOyOwzSE8+m3cBSm56uVmproA=; b=
 OAyhxxwf9wcvtQgsE9J8hkVDBxWRddHfKQ9dr5zI5hR6YzQB2sjDCYFQXcOexu+R
 M8+NgIYTCjiG09/Hidbj+zUMO2lELtHdjW2wWT1QTs1PXh3aanoM2aWOwnaySVlz
 Qp0PLB/iOYEqSJP340Bgya8wcxNGbidGMjSWs3bL1D+yBigGAhbz5mIWTexNQ3XY
 4xQQfQyENLW/3qxlzkgYLPbEtS7z2aZWo/mTQZImiG53LfATWDWnrbgoBTKjVOmv
 o9zZqI3SWaE3s+SbaVDcz1rWTFjkoiX/ti9zOIN5kGrNoP5f5mM7S/8+KpyBY0Xp
 i2UwUMo3O/WZv62njdo0ZQ==
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 41n3rx7m4b-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 20 Sep 2024 20:16:17 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 48KIdhhk000397; Fri, 20 Sep 2024 20:16:17 GMT
Received: from nam11-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam11lp2177.outbound.protection.outlook.com [104.47.57.177])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 41nye0vf20-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 20 Sep 2024 20:16:17 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Km5k6RjzdPTyvuf7t/dtUojJzky4Ct8T1BIJECB4/537eB1IcmVPw0zrZEE3+POqz4iMY9sZsWlD11toLfM+bZHghAkLv8lwmBFqTrSQootKEIDwDKROKHG/agkXEI9b6OxIqXAK+pFLumUK88lytf0qqu0631xWPm36XONmoFbYpKknTsIDRDvRrrhaTUZZyG69uW61ji01XZ/fmiDrEqx74XGVNyThBaaJPq2nZstVxiuAC4MgsFsSdz3dcebA5qDX3wwcWzhPlOvN11wnxOq0ueLUuvb3w48pvdXCUMA95+9KVq3gpqE4onkX0MqGslPK+d7yt1KmOj/m3wQvYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TgPSTGaIe72uLUduKFWOyOwzSE8+m3cBSm56uVmproA=;
 b=PtCPDXqNiUnmdTGIqh4a4scSPgV1Gpns9YtzDQWjLe0NhGJE0vuGkEZj1RBGQabSB0wfIc6Oqp0C3RcZuV6ORDlv9s7AbuBV8p78jsrw1hN1c9cuKXVG9rUSXqq87JvaHerZzjHbkfkKyx/4A+P6u86ntdmMjAovPsblsC2UdvPlkoBve0dqa6pmT5xTucPQbwjrJlltQeESH71dlX/7J65zESWNscQ4J9JQPhLa7dV+ppeizMsh4LBd/XU2o9sIYkuwSL8mvT12a6B+QcOun7P8/NuQeHr81zfyEWy/fekGJRbQzrv5M9TBRhDSt93a8BoKk5/hx39tj+cwv7MQVA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TgPSTGaIe72uLUduKFWOyOwzSE8+m3cBSm56uVmproA=;
 b=LBB9b0pCTN50aGKBqf7Ty723c4C1faFnwfNyjVOx6+m8IYUv36s/m1Ev6mXS6rrPPWva781zdlV67O3x+/QYvpUmhsj3/w7FBq8+rBf4U2B5Gag1DEooh6dcL3wSVyDLORlyXljHNoH7rC45zOXgebA+lqczV2OnxNZ1ZCBwiKc=
Received: from DS0PR10MB7224.namprd10.prod.outlook.com (2603:10b6:8:f5::14) by
 MN2PR10MB4255.namprd10.prod.outlook.com (2603:10b6:208:1d2::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8005.10; Fri, 20 Sep
 2024 20:16:14 +0000
Received: from DS0PR10MB7224.namprd10.prod.outlook.com
 ([fe80::c57:383f:cfb2:47f8]) by DS0PR10MB7224.namprd10.prod.outlook.com
 ([fe80::c57:383f:cfb2:47f8%7]) with mapi id 15.20.7982.012; Fri, 20 Sep 2024
 20:16:14 +0000
Message-ID: <c207ff0f-84ac-437e-8ef5-ddb2ce6d5dbf@oracle.com>
Date: Fri, 20 Sep 2024 13:16:09 -0700
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/8] i386/msr: Extract and improve MSR support
 detection code
To: Sergii Dmytruk <sergii.dmytruk@3mdeb.com>, grub-devel@gnu.org
References: <cover.1726782837.git.sergii.dmytruk@3mdeb.com>
 <5792ea8131bc9e0842ff3fe6018b7801e19cd94e.1726782837.git.sergii.dmytruk@3mdeb.com>
Content-Language: en-US
In-Reply-To: <5792ea8131bc9e0842ff3fe6018b7801e19cd94e.1726782837.git.sergii.dmytruk@3mdeb.com>
X-ClientProxiedBy: BL1PR13CA0006.namprd13.prod.outlook.com
 (2603:10b6:208:256::11) To DS0PR10MB7224.namprd10.prod.outlook.com
 (2603:10b6:8:f5::14)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR10MB7224:EE_|MN2PR10MB4255:EE_
X-MS-Office365-Filtering-Correlation-Id: dbf0b19d-c627-4710-ea87-08dcd9b113ec
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?YWh6dmZtN0RpWndGeXRRZCs0SzJDM0EwNkVVWTZvMTNCMXUzeGE1YXZGWE11?=
 =?utf-8?B?TUZWelltbm9hNW9jMXFmZnArVDFTTzh6OUszODJ0VmYrclZXSU5FZkZQZUJV?=
 =?utf-8?B?aDNIcEphNm5hVXltcDh2Y3NuMFMyUmFGbEV1c0U0TGFGSUhadE12NGFJcHkz?=
 =?utf-8?B?LzJVaWFXd1prSkJaeTBsUS9hL3VSL2ovTG51RUtMZ1RwQ3lEWSs1NS9jd2NE?=
 =?utf-8?B?SjFoYmdWcm9rTFNsQTNYVGszZ2lLNGUwVXluRFNJMkpHbmJha0MvcDNuRGpv?=
 =?utf-8?B?ZnZPV1hSYjAycTVJYXFWWU5BMytvSlVHaTVXcW5QQXpKRTRGTzMrUDB2YWl2?=
 =?utf-8?B?emhYR2VGRnlSUkUxTU1JOFF6NTEyNUIrdk56a0s4OUN1MXVyOUlaQUZrNzBQ?=
 =?utf-8?B?ZEtnTFUvREFobkloc1Rzb3ZHU1VnMXBrU0gyQ0l3MGpRVGpidlFNeFBVMmEw?=
 =?utf-8?B?Ym4zMFFEZTJsQTRGVzdXZUlEYUJCaWcrTGZMVDRuKzBrS2NtU3c5UFYwMUYy?=
 =?utf-8?B?dndEWVdTM3N2aHRQMU54VlRzMmRKNnl1SDU5aXk4VFFlMlZQMmVqUW9uUHJW?=
 =?utf-8?B?bWhEdmRyeVFIMEV2b0VyT1U0R1IzT2tSSi9YMUxtMEZkT1NMQmVDb01jN09C?=
 =?utf-8?B?Z3Nkc092cDFvYjltcHlyZFE2WGVoYkEzRzJDYWtwd0NrRWtmeXlIR1BWb1c5?=
 =?utf-8?B?RXZpZFoxYmlIbXd2L2tNVjZHYWlMN1g4bjhsNW1Sd2hyN0VvK1REYUl0YWxj?=
 =?utf-8?B?MER2Y3Bqdlc1V0hPVzQ1NjREWWh6V0hqTWVPeG8yVnlQRXl3ODgzYUZPRVBP?=
 =?utf-8?B?L21QeTBZemhxY3lmdVN2Zm5jSy94cHo5QlJ0NzNYQTRJTm53RnNXUkdMOStn?=
 =?utf-8?B?NGhSSSs1bU1sUk82bTdhOFR4eHhGUlpRK1Q1QndzTGpDeEt0ZUtnMWYvZVU3?=
 =?utf-8?B?a0tKd3BhN1VrTTFSa2lHS0NIV0QyOXNoaysycTNaNGdtN2diSEZKSm9mUk03?=
 =?utf-8?B?YlpRR3VadDV6SzJncHdjTDlLc0N0MzVTK2M2eW11TEZsNHMzUjlidE9ocitI?=
 =?utf-8?B?TVltZ3pZemRmVkZnckRGQnR3cElnMEp4M2I3M0liY1VRbEpOMlVuTU9IeFZ4?=
 =?utf-8?B?VGFYWkZUajFPaGZDZEM0ejJnNTIvV3VqTlBMVkhCYURTRFhzWHBadGNGbHNl?=
 =?utf-8?B?KzYvaVNvYXAzdjNpT2hpM1RXR0ZmK0NMVlZYOFNvODVScjFVOTJDSlpqMzdk?=
 =?utf-8?B?cWpvNDdKbDB6YzBOSDIrYWVqWWNqb0dyZDhBdDUvZ0dMNUNFdzNNOE93UXNr?=
 =?utf-8?B?b0dhN0lTWDFXN0VPV29uNHNjZlRMNlMwYm9sdDJMS1RvSHJTL3FpMlExYjVU?=
 =?utf-8?B?WGtmcmFBRVRVbmkyUTZZWVVPTnFVTFRKSU5ac0hhd0QrcDlEczlMRFFZc3Q1?=
 =?utf-8?B?NG4wLzl2b1lyMWQrWmpRSndhSVpXMjRwUkpBbndkakFQVWxmNnNjNmk3d3FD?=
 =?utf-8?B?K3JRUnJ6TWFDUXNTbFg1QTVibHBncmZtaEcxaFFWVzE4V1NRREdoY0o3NDhz?=
 =?utf-8?B?b2RubXB4R3F1RW42Y2ZqQlZTemNjemdjMzZVaVZYVXNtd2VDK08vYkMyUGY4?=
 =?utf-8?B?YXZVb01wd21rWnpXVmZwc3NGYS9iZytOV2Uxc2RkNzZ4RGdmSEZIN1RxVnJH?=
 =?utf-8?B?d3NVUW5RZnBackJiSGlTdzVDeG1GcTRFM0FGY2JOMUpIVDdnUXhBdEtLandI?=
 =?utf-8?B?WmpQRWVVelJDeG05TFhsOXpnTmhxR2RuOEg0dXVSa3YrdnFHTFc0ejVia3dU?=
 =?utf-8?B?ZlhJSzdmdTZ5WjJPQk1CUT09?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR10MB7224.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cDE3MGJ5VDdsYjVaMG9xZXUxQ3RhNzlaY2dqZjQxOHQ1NnA4QUEyd0ZNUFZL?=
 =?utf-8?B?TUMxQmN0RVVQRGJMZmljY1llS0RuYUNSU1pocmZDem5GSzJnZVVuS0wwOS9h?=
 =?utf-8?B?OGk5UHZMc2JVRVhqdzFUS1VoRWEva292YUdHOCs4UGJYSVBRbUROci9GVzRT?=
 =?utf-8?B?MDZ2NWp6OE5NQlJ6a1BobFBoOG91WDNJL2luQ2EzWnh5SkR1c1QxVWpyZzQv?=
 =?utf-8?B?UUhndUxyVTdGb1hWZWFkcklZZGJ0bDBNbDVLdFAwRi92aDlrVEVhQnd4UE5N?=
 =?utf-8?B?RDBqbHh0ZkJwdG1lWGlFcVNhbmxyUWxtSnRFUHFHclV6UDhJbzg5Y3g3NWY4?=
 =?utf-8?B?S3J2WEEwMmkreGRYVFU1djJFR3NxY05obzBURDd5TGMzdm9DZDRoTGZrWStZ?=
 =?utf-8?B?OHFyS0YvSkFCMUdpQXRxNlc1STBuQnNZTlUvQUpxaDYyV2Mxei9ldHdaR1Jv?=
 =?utf-8?B?cUZSdW5NSi9hSlFwTVZocENiVVZBNVExZkduZWFIRUtRU1VlNmhNbks3cW9S?=
 =?utf-8?B?NUpveEtjTGZiV1lqTEZwMGQvb1dnV0NiWk5udloydjJUNmsyaGJhajZjQzdU?=
 =?utf-8?B?RStmQkpUNDBQNWg0L08zMEZGSlJLOFlxbG9hMTNDMlNQaG84VHo3TzBuL2NW?=
 =?utf-8?B?SkRGeGc5YndHYzBzenJ5Q1AzZk5TZVNkYmJXRXEyL1lQeVJGeUJUL0pqR0lh?=
 =?utf-8?B?U0FBaDFNbDJ1ZXNxTWRBem1NQkpWbVFHdXduekdESU9IS3ZadTVKMUxHK3Ji?=
 =?utf-8?B?RmlBWnY3MVd5WHJHdVBWTytnaW1GQjN3cDNBTnp2bzJsalpnYW9tT1d6QWZx?=
 =?utf-8?B?MWU1V0cybitLS0VVRVBsZkY2elBCa0hsa0JXaHZ3dWtIYy9CSERqUjBMNXZi?=
 =?utf-8?B?MGJEbWxERE04V3pOVzQ3dUI3dWNXMEgwVnM3NC9lWk9JUUNuMEJWdVJDMFNo?=
 =?utf-8?B?OExKTTRiNnJQNTVEaC9FVmNwY3NKMVh1RzZaNEg1bFUyOWRBNXZUblpub2gr?=
 =?utf-8?B?NXZFNVg3SEpuamRyV2FTMktnK0dRc2lpNFFiTWJpdHptdWpuR3Q3VGtpK1VW?=
 =?utf-8?B?c3g0b29VRUVxYVJPTmN2NGhmWFpZRG55aElEUk1GU09heU8rWVpiUjRleDht?=
 =?utf-8?B?aVh0ejkvVTVHZUQzN2lJOWM5TGJYU3dsbkVIeGV6ckd5dUpXSk5VU3RJV3Zu?=
 =?utf-8?B?V0hZcENaTWxlSkY3aGRLc2VnZTdZR2VDb0tTTFNQNkowbmhLMk1tQ1VVYmtk?=
 =?utf-8?B?OWpuTlBrSlVRcVpFNkVMbmlzSUtOczVTUEE1TDhtdW5LU0hxbzRMbWpUd2NG?=
 =?utf-8?B?cUNPemdOZ3p5Q1VJMUhOWEpodHJBbkw4OHFXRUpwQldHUnlXNzRjTEZGc2t0?=
 =?utf-8?B?UzlhVFdiSDJsMVc2MW1lcjJkNkdyY0lhRnFMUExxQm1qcXdrb0hXSmNhZ08z?=
 =?utf-8?B?cDhEMVIwbktQdEhpRTQzQUVTdGt6b2lzRGxESnh1VTRNMmxsZitHQkczakxM?=
 =?utf-8?B?cWszTFJVVnhxQStTRTdBQmN5Ly9nelk1aUlBa0NUSENrUGJxeXNveEo4Q2la?=
 =?utf-8?B?dWszRTN6U3Fxems1MWIxTlgyUERvMkQ3U0ZsSUc5OGVtT1FJTUE1YXRwT0Vv?=
 =?utf-8?B?YzF1M29CbENpekFZZ0xKNGxmR2hPUm4yTlE0SHMydlAweFd1WnAzQldNRTFH?=
 =?utf-8?B?S2d6aS96YXBack1YaFNvb0RLY3NoNG9YRUlZcXFLR1VrOWxjN1RSU3BoUkNF?=
 =?utf-8?B?eURKSGd1QWk0L1psUWFEUENZK0ZTMVVBSTFvVWJCa2U2Zk54MXU4Y0UzS0dU?=
 =?utf-8?B?WFhuN2pPWEtyRjBlbndTZkhtaVo3VWJHRlNPSUcyQVNHMHNlcUlkNHVlR1J0?=
 =?utf-8?B?SUhZT2VKTlJVQnVQT0ZiR0srZ2tKampub2o0QWRUMXBFWU43L0ZqaWJqbU1S?=
 =?utf-8?B?YmZFcjRIeHZiR2tFaytITEkrT3lkZHFqOGk3V1FBNUFFNFY5SzNndVRCNy9o?=
 =?utf-8?B?TlArSUxhRWRoMWFLK3BqZzJDNXh1RVJEOGdUWTlISFhnSy9TZ2c5N1p1OEY3?=
 =?utf-8?B?eUtTM2VUbGQ3S2J3dEt3alNvTy9OU3BKS0ZuRzR4VkkwSi80eDkvcGoxY1JZ?=
 =?utf-8?B?UXhXZWliMzJOdnZLNHFjYndDS2RIL0NxL1lQcVY3OEhoTEZJYVl5NXhpVzkv?=
 =?utf-8?B?VWc9PQ==?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: 6v8vLbylCCL3f5DOj+mUrVZtPVkQH0GTEiFTxNj96nkEx7p/EHsPO82xRZ2CgplaB5kDpy/QSCAsC8qDCTK39zKRgK8wL2wmodoWO+FNokqHc2fOrTAHtBusR+GT6BchMrOrY9ERE7kKc19C4eQ+dYt/0Mhymv/cO14SjHiQUtQtYbtPm/M7S9HIyuIHd6HKIgLBVgVkUYuvW5j/c/EwUqkhGZZ+T+rpzqNHHE71blEELfIFOuhm+q5exr6rsD2QuIY6Cah6oLvI5xvudNda087qv9tq99EWwPaPjxn8qpcEdFWCQipDPTJgXx2cPn6+gRCqseKxFRteDVq3VlSxOXWRk30EgP88Ejf8CgLeOqIgpg+y313BAewv9QJuTG5nw9pBl22p6I8qKIngUeIyyZmFy8CkaJiFuewk8iE+VG4mIZga8NYiSfOxA3pl5rSz1KF98kRqxEm4KYWtHJ51TahCMUeEzhCd+H8X1ZbaXavof8PjigQt3o8YOUnadC6KyIplpK6n8Cyijn3JwLi3Mw6tQccHdZ0OlxL0xdtRdLdOHImzpfw6UMQ5Tnd8VHaqI9rsKuKu2Y/R4v22biMLD8jNvUU4AemlHDFwHraxYq0=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dbf0b19d-c627-4710-ea87-08dcd9b113ec
X-MS-Exchange-CrossTenant-AuthSource: DS0PR10MB7224.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 20 Sep 2024 20:16:14.7863 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: DvRCJPKR117awO2smga0o36wqbdHCTFXWXl0EUL48i6emYnEFjeP/wGkrzIVvxkAg1uOgaKbZgWbyLVHre1EBbrA5svCqiOE2UqZBEpkN6w=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR10MB4255
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.60.29
 definitions=2024-09-20_09,2024-09-19_01,2024-09-02_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 bulkscore=0 adultscore=0
 mlxlogscore=999 suspectscore=0 malwarescore=0 spamscore=0 mlxscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2408220000
 definitions=main-2409200146
X-Proofpoint-GUID: VQ1yVrVsPmzRA1m35v3eNujGf8VCMSkp
X-Proofpoint-ORIG-GUID: VQ1yVrVsPmzRA1m35v3eNujGf8VCMSkp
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

T24gOS8xOS8yNCAzOjAyIFBNLCBTZXJnaWkgRG15dHJ1ayB3cm90ZToKPiBGcm9tOiBEYW5pZWwg
S2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgo+IAo+IEN1cnJlbnRseSByZG1zciBhbmQg
d3Jtc3IgY29tbWFuZHMgaGF2ZSBvd24gTVNSIHN1cHBvcnQgZGV0ZWN0aW9uIGNvZGUuCj4gVGhp
cyBjb2RlIGlzIHRoZSBzYW1lLiBTbywgaXQgaXMgZHVwbGljYXRlZC4gQWRkaXRpb25hbGx5LCB0
aGlzIGNvZGUKPiBjYW5ub3QgYmUgcmV1c2VkIGJ5IG90aGVycy4gSGVuY2UsIGV4dHJhY3QgdGhp
cyBjb2RlIHRvIGEgZnVuY3Rpb24gYW5kCj4gbWFrZSBpdCBwdWJsaWMuIEJ5IHRoZSB3YXksIGlt
cHJvdmUgYSBjb2RlIGEgYml0Lgo+IAo+IEFkZGl0aW9uYWxseSwgdXNlIEdSVUJfRVJSX0JBRF9E
RVZJQ0UgaW5zdGVhZCBvZiBHUlVCX0VSUl9CVUcgdG8gc2lnbmFsCj4gYW4gZXJyb3IgYmVjYXVz
ZSBlcnJvcnMgZW5jb3VudGVyZWQgYnkgdGhpcyBuZXcgcm91dGluZSBhcmUgbm90IGJ1Z3MuCj4g
Cj4gU2lnbmVkLW9mZi1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4K
PiBTaWduZWQtb2ZmLWJ5OiBTZXJnaWkgRG15dHJ1ayA8c2VyZ2lpLmRteXRydWtAM21kZWIuY29t
PgoKUmV2aWV3ZWQtYnk6IFJvc3MgUGhpbGlwc29uIDxyb3NzLnBoaWxpcHNvbkBvcmFjbGUuY29t
PgoKPiAtLS0KPiAgIGdydWItY29yZS9jb21tYW5kcy9pMzg2L3JkbXNyLmMgfCAyMSArKysrKy0t
LS0tLS0tLS0tLS0tLS0KPiAgIGdydWItY29yZS9jb21tYW5kcy9pMzg2L3dybXNyLmMgfCAyMSAr
KysrKy0tLS0tLS0tLS0tLS0tLS0KPiAgIGluY2x1ZGUvZ3J1Yi9pMzg2L21zci5oICAgICAgICAg
fCAyOSArKysrKysrKysrKysrKysrKysrKysrKysrKysrKwo+ICAgMyBmaWxlcyBjaGFuZ2VkLCAz
OSBpbnNlcnRpb25zKCspLCAzMiBkZWxldGlvbnMoLSkKPiAKPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1j
b3JlL2NvbW1hbmRzL2kzODYvcmRtc3IuYyBiL2dydWItY29yZS9jb21tYW5kcy9pMzg2L3JkbXNy
LmMKPiBpbmRleCA4OWVjZTc2NTcuLjJlNDJmNjE5NyAxMDA2NDQKPiAtLS0gYS9ncnViLWNvcmUv
Y29tbWFuZHMvaTM4Ni9yZG1zci5jCj4gKysrIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2kzODYvcmRt
c3IuYwo+IEBAIC00MiwyNyArNDIsMTYgQEAgc3RhdGljIGNvbnN0IHN0cnVjdCBncnViX2FyZ19v
cHRpb24gb3B0aW9uc1tdID0KPiAgIHN0YXRpYyBncnViX2Vycl90Cj4gICBncnViX2NtZF9tc3Jf
cmVhZCAoZ3J1Yl9leHRjbWRfY29udGV4dF90IGN0eHQsIGludCBhcmdjLCBjaGFyICoqYXJndikK
PiAgIHsKPiAtICBncnViX3VpbnQzMl90IG1hbnVmYWN0dXJlclszXSwgbWF4X2NwdWlkLCBhLCBi
LCBjLCBmZWF0dXJlcywgYWRkcjsKPiArICBncnViX2Vycl90IGVycjsKPiArICBncnViX3VpbnQz
Ml90IGFkZHI7Cj4gICAgIGdydWJfdWludDY0X3QgdmFsdWU7Cj4gICAgIGNvbnN0IGNoYXIgKnB0
cjsKPiAgICAgY2hhciBidWZbc2l6ZW9mKCIxMTIyMzM0NDU1NjY3Nzg4IildOwo+ICAgCj4gLSAg
LyoKPiAtICAgKiBUaGUgQ1BVSUQgaW5zdHJ1Y3Rpb24gc2hvdWxkIGJlIHVzZWQgdG8gZGV0ZXJt
aW5lIHdoZXRoZXIgTVNScwo+IC0gICAqIGFyZSBzdXBwb3J0ZWQuIChDUFVJRC4wMUg6RURYWzVd
ID0gMSkKPiAtICAgKi8KPiAtICBpZiAoISBncnViX2NwdV9pc19jcHVpZF9zdXBwb3J0ZWQgKCkp
Cj4gLSAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQlVHLCBOXygidW5zdXBwb3J0ZWQg
aW5zdHJ1Y3Rpb24iKSk7Cj4gKyAgZXJyID0gZ3J1Yl9jcHVfaXNfbXNyX3N1cHBvcnRlZCAoKTsK
PiAgIAo+IC0gIGdydWJfY3B1aWQgKDAsIG1heF9jcHVpZCwgbWFudWZhY3R1cmVyWzBdLCBtYW51
ZmFjdHVyZXJbMl0sIG1hbnVmYWN0dXJlclsxXSk7Cj4gLQo+IC0gIGlmIChtYXhfY3B1aWQgPCAx
KQo+IC0gICAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JVRywgTl8oInVuc3VwcG9ydGVk
IGluc3RydWN0aW9uIikpOwo+IC0KPiAtICBncnViX2NwdWlkICgxLCBhLCBiLCBjLCBmZWF0dXJl
cyk7Cj4gLQo+IC0gIGlmICghKGZlYXR1cmVzICYgKDEgPDwgNSkpKQo+IC0gICAgcmV0dXJuIGdy
dWJfZXJyb3IgKEdSVUJfRVJSX0JVRywgTl8oInVuc3VwcG9ydGVkIGluc3RydWN0aW9uIikpOwo+
ICsgIGlmIChlcnIgIT0gR1JVQl9FUlJfTk9ORSkKPiArICAgIHJldHVybiBncnViX2Vycm9yIChl
cnIsIE5fKCJSRE1TUiBpcyB1bnN1cHBvcnRlZCIpKTsKPiAgIAo+ICAgICBpZiAoYXJnYyAhPSAx
KQo+ICAgICAgIHJldHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9CQURfQVJHVU1FTlQsIE5fKCJv
bmUgYXJndW1lbnQgZXhwZWN0ZWQiKSk7Cj4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9jb21tYW5k
cy9pMzg2L3dybXNyLmMgYi9ncnViLWNvcmUvY29tbWFuZHMvaTM4Ni93cm1zci5jCj4gaW5kZXgg
Y2Y2YmY2YzhmLi43ZmJlZGFlZDkgMTAwNjQ0Cj4gLS0tIGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2kz
ODYvd3Jtc3IuYwo+ICsrKyBiL2dydWItY29yZS9jb21tYW5kcy9pMzg2L3dybXNyLmMKPiBAQCAt
MzYsMjYgKzM2LDE1IEBAIHN0YXRpYyBncnViX2NvbW1hbmRfdCBjbWRfd3JpdGU7Cj4gICBzdGF0
aWMgZ3J1Yl9lcnJfdAo+ICAgZ3J1Yl9jbWRfbXNyX3dyaXRlIChncnViX2NvbW1hbmRfdCBjbWQg
X19hdHRyaWJ1dGVfXyAoKHVudXNlZCkpLCBpbnQgYXJnYywgY2hhciAqKmFyZ3YpCj4gICB7Cj4g
LSAgZ3J1Yl91aW50MzJfdCBtYW51ZmFjdHVyZXJbM10sIG1heF9jcHVpZCwgYSwgYiwgYywgZmVh
dHVyZXMsIGFkZHI7Cj4gKyAgZ3J1Yl9lcnJfdCBlcnI7Cj4gKyAgZ3J1Yl91aW50MzJfdCBhZGRy
Owo+ICAgICBncnViX3VpbnQ2NF90IHZhbHVlOwo+ICAgICBjb25zdCBjaGFyICpwdHI7Cj4gICAK
PiAtICAvKgo+IC0gICAqIFRoZSBDUFVJRCBpbnN0cnVjdGlvbiBzaG91bGQgYmUgdXNlZCB0byBk
ZXRlcm1pbmUgd2hldGhlciBNU1JzCj4gLSAgICogYXJlIHN1cHBvcnRlZC4gKENQVUlELjAxSDpF
RFhbNV0gPSAxKQo+IC0gICAqLwo+IC0gIGlmICghZ3J1Yl9jcHVfaXNfY3B1aWRfc3VwcG9ydGVk
ICgpKQo+IC0gICAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JVRywgTl8oInVuc3VwcG9y
dGVkIGluc3RydWN0aW9uIikpOwo+ICsgIGVyciA9IGdydWJfY3B1X2lzX21zcl9zdXBwb3J0ZWQg
KCk7Cj4gICAKPiAtICBncnViX2NwdWlkICgwLCBtYXhfY3B1aWQsIG1hbnVmYWN0dXJlclswXSwg
bWFudWZhY3R1cmVyWzJdLCBtYW51ZmFjdHVyZXJbMV0pOwo+IC0KPiAtICBpZiAobWF4X2NwdWlk
IDwgMSkKPiAtICAgIHJldHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9CVUcsIE5fKCJ1bnN1cHBv
cnRlZCBpbnN0cnVjdGlvbiIpKTsKPiAtCj4gLSAgZ3J1Yl9jcHVpZCAoMSwgYSwgYiwgYywgZmVh
dHVyZXMpOwo+IC0KPiAtICBpZiAoIShmZWF0dXJlcyAmICgxIDw8IDUpKSkKPiAtICAgIHJldHVy
biBncnViX2Vycm9yIChHUlVCX0VSUl9CVUcsIE5fKCJ1bnN1cHBvcnRlZCBpbnN0cnVjdGlvbiIp
KTsKPiArICBpZiAoZXJyICE9IEdSVUJfRVJSX05PTkUpCj4gKyAgICByZXR1cm4gZ3J1Yl9lcnJv
ciAoZXJyLCBOXygiV1JNU1IgaXMgdW5zdXBwb3J0ZWQiKSk7Cj4gICAKPiAgICAgaWYgKGFyZ2Mg
IT0gMikKPiAgICAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFEX0FSR1VNRU5ULCBO
XygidHdvIGFyZ3VtZW50cyBleHBlY3RlZCIpKTsKPiBkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnVi
L2kzODYvbXNyLmggYi9pbmNsdWRlL2dydWIvaTM4Ni9tc3IuaAo+IGluZGV4IDRmYmExYjhlMC4u
MWU4MzhjMDIyIDEwMDY0NAo+IC0tLSBhL2luY2x1ZGUvZ3J1Yi9pMzg2L21zci5oCj4gKysrIGIv
aW5jbHVkZS9ncnViL2kzODYvbXNyLmgKPiBAQCAtMTksNiArMTksMzUgQEAKPiAgICNpZm5kZWYg
R1JVQl9JMzg2X01TUl9ICj4gICAjZGVmaW5lIEdSVUJfSTM4Nl9NU1JfSCAxCj4gICAKPiArI2lu
Y2x1ZGUgPGdydWIvZXJyLmg+Cj4gKyNpbmNsdWRlIDxncnViL2kzODYvY3B1aWQuaD4KPiArI2lu
Y2x1ZGUgPGdydWIvdHlwZXMuaD4KPiArCj4gK3N0YXRpYyBpbmxpbmUgZ3J1Yl9lcnJfdAo+ICtn
cnViX2NwdV9pc19tc3Jfc3VwcG9ydGVkICh2b2lkKQo+ICt7Cj4gKyAgZ3J1Yl91aW50MzJfdCBl
YXgsIGVieCwgZWN4LCBlZHg7Cj4gKwo+ICsgIC8qCj4gKyAgICogVGhlIENQVUlEIGluc3RydWN0
aW9uIHNob3VsZCBiZSB1c2VkIHRvIGRldGVybWluZSB3aGV0aGVyIE1TUnMKPiArICAgKiBhcmUg
c3VwcG9ydGVkLCBDUFVJRC4wMUg6RURYWzVdID0gMS4KPiArICAgKi8KPiArICBpZiAoIWdydWJf
Y3B1X2lzX2NwdWlkX3N1cHBvcnRlZCAoKSkKPiArICAgIHJldHVybiBHUlVCX0VSUl9CQURfREVW
SUNFOwo+ICsKPiArICBncnViX2NwdWlkICgwLCBlYXgsIGVieCwgZWN4LCBlZHgpOwo+ICsKPiAr
ICBpZiAoZWF4IDwgMSkKPiArICAgIHJldHVybiBHUlVCX0VSUl9CQURfREVWSUNFOwo+ICsKPiAr
ICBncnViX2NwdWlkICgxLCBlYXgsIGVieCwgZWN4LCBlZHgpOwo+ICsKPiArICBpZiAoIShlZHgg
JiAoMSA8PCA1KSkpCj4gKyAgICByZXR1cm4gR1JVQl9FUlJfQkFEX0RFVklDRTsKPiArCj4gKyAg
cmV0dXJuIEdSVUJfRVJSX05PTkU7Cj4gK30KPiArCj4gICAvKgo+ICAgICogVE9ETzogQWRkIGEg
Z2VuZXJhbCBwcm90ZWN0aW9uIGV4Y2VwdGlvbiBoYW5kbGVyLgo+ICAgICogICAgICAgQWNjZXNz
aW5nIGEgcmVzZXJ2ZWQgb3IgdW5pbXBsZW1lbnRlZCBNU1IgYWRkcmVzcyByZXN1bHRzIGluIGEg
R1AjLgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdy
dWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdu
dS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
