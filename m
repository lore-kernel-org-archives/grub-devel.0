Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C9F9ED2A533
	for <grub-devel@archiver.kernel.org>; Wed, 16 Oct 2024 16:41:18 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t174x-0007Gi-Pe; Wed, 16 Oct 2024 12:40:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.philipson@oracle.com>)
 id 1t174x-0007GZ-1F
 for grub-devel@gnu.org; Wed, 16 Oct 2024 12:40:55 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.philipson@oracle.com>)
 id 1t174v-0000b9-Ek
 for grub-devel@gnu.org; Wed, 16 Oct 2024 12:40:54 -0400
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 49GGBrI5010070;
 Wed, 16 Oct 2024 16:40:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 corp-2023-11-20; bh=2DWUYKkKpYS30nz8rML3zDtDl8kZVm9YG2OgbBYoR00=; b=
 Czn89ZVNWxUgU505t8rggaLVT934KCmwuZLHgw0uigJVwnxsgkwd1CHCAVlitUnl
 GKgb4Umynv/0atuaOnyNCSZrmB+BPTGE7AJjtCeDVqV4P9Dqn6bAXs0kAFbrI+ds
 2YvD+6agzoBkUNp+jNJL/KIyL8xnVFGmVU0tfcb6xhflHEzfUmrzgSK5OKjMepZH
 0fkobJu5Y+A996lx8mbTenRGkIeheoqvl6Edctu3gPxFz1q4rV53B41F+7dEKVKj
 gd31FsLWBDKG/easyI1gF/UyONcfeEBrYXyDps1q5Cgi7Z0Sa8+GxiIO/pA2DxQT
 Mf8kEC2eQ1adUpwj0YclUw==
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 427h09ksv8-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 16 Oct 2024 16:40:48 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 49GGMlfg019857; Wed, 16 Oct 2024 16:40:47 GMT
Received: from nam10-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam10lp2049.outbound.protection.outlook.com [104.47.58.49])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 427fj93kuy-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 16 Oct 2024 16:40:47 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aUJorOOf0dsXbl4/ZKb40TTyn0kYznwHZB2WTDZaQ+T67ZBSOXH3NGugTtteyFV3gOvShsCK106Yejyhs8wpSw0lFw2K57VdV2XenSz8iUE57z7TyV0MLoEm41tOQNvVZ0Mrxl5FOQ+++8eMTJ9erSXOv27CADMCaUmLbAP3zH/Pfe0+rpPOLUh5LYyB9jOmePCO2UU9oJIe8DCtikClMW8u/ajx0vlTkXhWRw7cfVsOtQiGn6zbYWGoedJylslOcO1obYRs9xt9xdONCpz3BVYPxqeAWC28reSBk4VKfZuIVN9yybQ1VS9dOj6RIVmhS4Zd2bmAlEFEtPfm1oWYUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2DWUYKkKpYS30nz8rML3zDtDl8kZVm9YG2OgbBYoR00=;
 b=acofgqtlIFtWsMHnVSKtZpqZDuGf6KQuKrkgX1xxshCcO3DMWuXI7RUvbJMOcEm3GRjmlqQAZJyO3irRP2DHnYmYHhBPuta2IjggesE3/sx0jNd/qpRQf9hkdxEbC3jpEl5FRGQjKfdIiAunPZUe1Jpa2bI8e0L6iLbPZ5HRdTK8bMaV2YbN43Ja1Jl9iBkE1Ir4EC1UkuPaKOyIJF4EjkFpBRWHiCEzk8KAgFgQr+vMX7ZrmP8+BIXkzSXxdVn7guATVnJ+3Z3qANpJ4RRjgWRG+wznVaSFNqSL3Mgr0c3+bXRVtW4gcV+TntMmS0P1Z4UzIX0YkqIoFtzP8/F0kw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2DWUYKkKpYS30nz8rML3zDtDl8kZVm9YG2OgbBYoR00=;
 b=DuKjLirozGkx9nYWLcxM62vJR9nyz9bORrGIX6EuiMnzxU1t86xtuFJNx6z/jfXIO9FE16z3eNnv40I6w8JvEDpJmrHAUawc1ZPErX8G9eliHLP1EuzriY6pwnFV1RM5xBvE4Y/UbGm69y2/RnrqgJ5iR/yf5F26+YIO3fe46EU=
Received: from DS0PR10MB7224.namprd10.prod.outlook.com (2603:10b6:8:f5::14) by
 SN7PR10MB6665.namprd10.prod.outlook.com (2603:10b6:806:2af::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8048.26; Wed, 16 Oct
 2024 16:40:42 +0000
Received: from DS0PR10MB7224.namprd10.prod.outlook.com
 ([fe80::c57:383f:cfb2:47f8]) by DS0PR10MB7224.namprd10.prod.outlook.com
 ([fe80::c57:383f:cfb2:47f8%7]) with mapi id 15.20.8069.016; Wed, 16 Oct 2024
 16:40:41 +0000
Message-ID: <5ac43866-dedf-41a6-b1d8-1a80a55ee8e9@oracle.com>
Date: Wed, 16 Oct 2024 09:40:38 -0700
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] nx: Rename GRUB_DL_ALIGN to DL_ALIGN
To: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org
References: <20241016130417.9780-1-daniel.kiper@oracle.com>
Content-Language: en-US
In-Reply-To: <20241016130417.9780-1-daniel.kiper@oracle.com>
X-ClientProxiedBy: SJ2PR07CA0024.namprd07.prod.outlook.com
 (2603:10b6:a03:505::14) To DS0PR10MB7224.namprd10.prod.outlook.com
 (2603:10b6:8:f5::14)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR10MB7224:EE_|SN7PR10MB6665:EE_
X-MS-Office365-Filtering-Correlation-Id: abad9082-f5fd-4c90-827c-08dcee014587
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?V0g4Ri9FMWw4clk4ajRHUi9NNWxkZzFTWGJhSnFZaHdEbGp0djBwMW81RVVK?=
 =?utf-8?B?dHkzZUoyZjdreUlHU0E3YW9DQWM3TFM1djFPY3VCcndPaTFyMGlOelhFZnN3?=
 =?utf-8?B?dkNYVVhpWXFOVnRkcXZ5RlZWbk9TNy9Iai9tbGZYWjIwdVpPa0hDNUlrdlha?=
 =?utf-8?B?L211SnJaNU95L0FsbnFwVVRsRjE4cVRLNDFkUXloNG9EbHg5dTVIV1V2QTNK?=
 =?utf-8?B?VmpUREpvMnZNdVNENFM5NW1laldEQktqZ1ZzUWVsR3Boa0ZkTHNBVEVQQWtp?=
 =?utf-8?B?Rjc2M2tZY1JYekY0c3Bsa3NXQnc3d041dTJqaGdIL2hrNHhXcGRZYi8wb2Iw?=
 =?utf-8?B?UnpxMUNZd1ZsaFVTaWQwbGR2SmplVkpSOXZORFVRWm1Xa1NDbUQxeGF2eFEx?=
 =?utf-8?B?UXJ4aTJzTURrZjdZTDBDc2JLWXM1MzRPSkFRRUY1ZXZPVFZLbytnWXdCQll0?=
 =?utf-8?B?ejFPMTQ1UHQzc1oyNjh3dTd1VmtPOWRVOWVwQ2l2V0FpRkdDZndZYU9WUHJF?=
 =?utf-8?B?cmlKVGZtL1pCSWlleVFSbWxLWHNMUkR4dFJYYmhzOFRSSUJQT2l0Z0IzY3VP?=
 =?utf-8?B?akdrbHdSNlpZNWR1L081NUZCK0U5c21QaURJMjQyTHp0bWJ5eXZMZU16bHpa?=
 =?utf-8?B?dEgwVnJQRWp4ZFlDZWZNRlFtOFRyclFhTEZVSkpsbDhMd1k2amw1OXNaenB6?=
 =?utf-8?B?S29wNi9PV0xHcVB5S3NNUlV0RkZOYlRTWDc0Q2JnZllyeFB5ai9GbDRkMWhU?=
 =?utf-8?B?OEFMdmZldjJNSFFrdzJyeWNxMlcwU2wxTEpMdDY5bWY5UlZJdVRMYXFtdy9V?=
 =?utf-8?B?Ym51a2VLdEVxWVRid1lseUZYczBHWVpGNklkbEJBT1Z3cUNFMk95Q3ZNR2NM?=
 =?utf-8?B?czNPQjBTNVV3emRTa3NmNzh4c3lOdWhPSHI0M0R5QVZ6eWQrSC9DTldYVzRP?=
 =?utf-8?B?QmU5cld2SlFpNFlRMHNLeVMxQ0wxQ2FCK251SUdZMitjTC9oOGptWVdNSmN5?=
 =?utf-8?B?MlUrZm1HbHorNi8vVHZZcGVpQmdnWWNwcTJZVUtjM2hmSFlaeTF4UHAyelIx?=
 =?utf-8?B?SWVYT2p6UWxzRDVOaHRjT1BLb0IrczNqN0pKRk9zZkpyTW9ONHE5alZJV3pw?=
 =?utf-8?B?VTA3NHhHbnJOZFVCL0N0K3AxTFpWVzdNT2x5M1VTdHFYTFNCTkQxNDRiRGdr?=
 =?utf-8?B?bjJmS1JFcFBrOERyZGJqbWRXd2JZbm01V0FTZDNMUmZnQm44b2VGYnI2OVRz?=
 =?utf-8?B?bkM2V2tEdm5OK1JrbW82WXVodU1peUxSSWYreTUwS28rS3dvTUVibTFkTng5?=
 =?utf-8?B?UWxqYjlvSkE2a3ZvZUFnQVlGNXNKalptV2ZTMVp6Wi9XWGhlYUxIay9PRXF1?=
 =?utf-8?B?U3FkejdhM05xWWpHRkdpVFFJdEtTc2h4MC9wQVQ3bUE4eHdmdllrcnJySHR4?=
 =?utf-8?B?UHQzdmhONmtzLzYvVnJXQnM2UGpEV21jY0RXdjUwS0NnZGkxTlYrajVHWFBP?=
 =?utf-8?B?ZlhOYUU3d2lpOWkwbzBuZStXNGJVb3lWb3lTZFUzU2hpY0tBZFMrczZSeFRW?=
 =?utf-8?B?NC9GRHhHN0VmcGMvN016VjJKb0V5aW90ZUVqV3FJSGtHWS9IZUpRVk5jclI0?=
 =?utf-8?B?ZDREd0ZrVURFanNmdHMraUxFeEN6RlJubWdUWnB5UXVsVzhVR1Q3eFZqbngy?=
 =?utf-8?B?bzVxQmkxWm5HOVBDWmJ2VnM4emI1L1poTlBSWll4dkJpNXNMSmY4NFJ3PT0=?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR10MB7224.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?d0R3RWdkdzIreURVUnNCZzU5K3hvaXE3SDRpQjFLcjllenVBa2xHU1JYd1JM?=
 =?utf-8?B?TzRETjJvOGJ3WWloNFVOOWR2dGhYWlVoUnRXWE1oWDBGblJTbHN4dWovdS8x?=
 =?utf-8?B?ai9STSs3UE14S2p4aENjOU9aVWRHa05PbzdWYllXeWQ2Sklob3VwNW9Fb25C?=
 =?utf-8?B?OUx6WUROZVRjcHpCbUovVUIvODk4L1lWdWJ2T2VuWWxqL0xIdjN3KzFYZ1Vp?=
 =?utf-8?B?aVljZGtycHN6U0tHYXp2VVR0VWpsWHg2YTdrNVB1bDZwRTF0eEUxd0g5WE5I?=
 =?utf-8?B?YjNKbyt2VnhGNDNRMTJJWGM2aGR0RmpxSjlIazNXVVQyVUlRWDlRUS8wb1Y0?=
 =?utf-8?B?Y0N5TlB1L2F5MWtnQkEzY0k0cVgrUUpQNFNXZHVzamZPbVNrcHc1aEtVRElk?=
 =?utf-8?B?MTByU0RlRGRqK3FaL3VmOU11aDN4RkRENzhGUmt4OGw1YUU3a1NpZ2cxMzRZ?=
 =?utf-8?B?OXF5Uy9wMit1bjN1Y1NiT2NybzlrTjN2V0RDSUROOGNNK09GY21HMEIzYjhy?=
 =?utf-8?B?bkRHdjBRTmF2MlZna3Q1dHJaYWlrV0tzYVRNbHl2d2xUZkxkV0NRK0ZPWkxx?=
 =?utf-8?B?TVVpSWZqTENBSFNnZVBpWmd3RUZBOFFwNWtCTm5IMmZjeHRKZFlFQUlOYWtQ?=
 =?utf-8?B?TE10YTRtc284eDRGc0VCaFJWTVRvZzAwVUxjdEtIWjdEcUxGTE02MnNjVjhl?=
 =?utf-8?B?T1FvQWJCRHppNnJqMkJNczF3ZFo3V3JHWlFjUDhQQ2RJczNnakcvaWJOakhE?=
 =?utf-8?B?SjN3cGlYTFRWRU5pdDc5d0srUlpaMEJTZDhWTEY0enB6OHBrcTZSVmJxSDZx?=
 =?utf-8?B?MlJhOG9vdXZVUEYwcDZyUUwrMEU2dVZBQXhnWVJ4cUJ2UlFWQWc1KzNDWGdM?=
 =?utf-8?B?eGpaQjAxbVFKc0NHV3RiK0dOazMzaGNlTXpjSXptUGxWWk5WR29hUmFuY2Jy?=
 =?utf-8?B?bDVGRDJLRlFHSEpRQUZMNWIrU3RxV1A5aEt0dlUwWjFVTVVLTHdGb0xEL1pX?=
 =?utf-8?B?L2JValZTQ290ZmZSRlRva3FndUNZM3RKa2UxdmZrZUF2aTZVMEhYdUlCUGI0?=
 =?utf-8?B?QXNLbUdHN3djMWpJS0tEUmI0YjZFYlY4Qys2cThaRTZPbEo4RDhsS3N6V0J5?=
 =?utf-8?B?VCtFQ2JpNXhNVWp4QjlGTUJvMzdDUVhTR2htQmpzZmI3WERreHJjYkJwdzRM?=
 =?utf-8?B?YmRlenNkNWRpcTJESU9VdURvSjlIZVZvTDh6NlhVQnFBYnRwVzFyYWpueWVq?=
 =?utf-8?B?TWFjNElJMVZleEoxOGF2TXJtK2JjU1dtSitNNkJET1dINmxNWUVid0UvTjFr?=
 =?utf-8?B?SkZFT21pUzNwa1RsYTJRU0RUKy9uNUFOdFNKbXNVajNTcUZ3K05kcCtFMGtJ?=
 =?utf-8?B?bmVVZWMra2JkTTJoa2Jwc0tqbFo4a0V4Yk1FZC8zVG1zM09tK2VyWWtleDJ3?=
 =?utf-8?B?M3RHR0JCaEY3d3A4T0lVL2MxY1NmOUlzdHE0Vkdac1MxZmdmdW1QWGVCcnhD?=
 =?utf-8?B?Y2V2ajY1NFJONEd1ZnFuSDQzVTZsckUySmZIV1c4bUJXWEIrUnlWd3Q3MlRs?=
 =?utf-8?B?UW5PUFVGVDBscGJIOGM1Q3BPVTZ1bG9rTjRhNW1DR2dFUkdJd2VQSURrTlFD?=
 =?utf-8?B?NnlvakF4akdPNkJaMCtsejJFNlJIZ3laM04zM2orQzA5ZldrMnZUcGJrVWlk?=
 =?utf-8?B?SWpDVlZQcWM3UjMyQThJSEV4N2llUHprRjdtejVrbzlDSC81K2p1b2gwdE55?=
 =?utf-8?B?V29sVm1NQTVUa3VGMVUvSldyWkxnTE40RmUwcXZ1bXJuQWFycVU1bndPRk92?=
 =?utf-8?B?ZHAvTkNRZlF3cFV4dTNSMTM5Ui9mZWRPSGVOUnNDZXhkckZPSk9nRFk3MXFZ?=
 =?utf-8?B?bjUxTzZCVXY1SGFRblpLV2FrVWVjNlVKL0FIWW9Ka1lSREF3V0NtcEhLdFcw?=
 =?utf-8?B?bjlvd0I3azlXbGs0U1U5TUJZUmxlcVpnd25OQ0VHMWllVnNBdTlxOGQ1MnpR?=
 =?utf-8?B?TGdmVkM3TnNmaHZCVHhyVVBCWTdIcVp1YmQrSTRsTzRodEVlSjdoeGZwMnh2?=
 =?utf-8?B?d0VvcnJRNUhxV09ieXV1bTUydEFoU2VSRXloZThOclhVWDZlNjNMU0xVRHF0?=
 =?utf-8?B?cFE4eE9NNE9vbkk5WHI2dHMxUTI0MGZQMTZQbllQcjF1OGxGQWw0b1pzZTQz?=
 =?utf-8?B?REE9PQ==?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: 9DVVnv/0dFivdUjtXrCalUQILzlfeVv8Z0OVa8F7ZCNcSDjt9qsUAYDqSClIfwP/65YnUFDtP23UOgux0NUPyvPYTbjpI2mXM4yY1xx1sd4MtLN5OOOzVgX3nFah8c08lvYXmSU9mT+6iLVdpMarOwtMydu7fqa/hR7LMVQB7mRLfcQ2k2rhC+YtNhfImsF5ueR4ca4OvynJiM619mi8ttKMWRc6zcTd8T7tQQTpKBOOhzvH7VYB63p2cFXfbAtcGjnIN7+gEKP89E7qk5/1YXTwfcpJp9Zp7PSiMgU1kBMSLnKQRp60uDqsaz0/QoIj74KtST+/bzTvaMijFmXHXzAV8qVfjIEEojuG08oANgmgL1FJ8snnJiDQMdZOZuoKqXuDIYa36tFexSf7Uvvivj+E8AcInOhX8L6NvmYdjHsK2s9BaKntD/d/Pkf9XsqiZyOpViFL76l8a5Aq0LKq8MXE6f8XSpHodsIPSmil6fb1//6m8T9nOKoUEg7MP4Q7Wve/aYCaWdhVVAO0qyVKwq5aQx7hyAHOY5SBuUJ+QcLLP9BJpB9NLQKD10yw4Dlq5mZUyy/dWnDymZtIzb8k3mO3m3BBm3bjBJxQ2872bLs=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: abad9082-f5fd-4c90-827c-08dcee014587
X-MS-Exchange-CrossTenant-AuthSource: DS0PR10MB7224.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Oct 2024 16:40:41.0487 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8WwtJ5EeE3OQwE1YIhrymdFjDF0Hx/3aT93TFAminP+HBwUPBoti85vSJF1uyNjeOtAMYjZwpcKClIwE5ew6hELU7304/3/d+T6JUGvulk4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR10MB6665
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.62.30
 definitions=2024-10-16_13,2024-10-16_01,2024-09-30_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 mlxscore=0 phishscore=0
 adultscore=0 bulkscore=0 suspectscore=0 spamscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2409260000
 definitions=main-2410160106
X-Proofpoint-GUID: 2WUlG84cgH2mIJISXAz0QTJSVivvmr8o
X-Proofpoint-ORIG-GUID: 2WUlG84cgH2mIJISXAz0QTJSVivvmr8o
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=ross.philipson@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
From: Ross Philipson via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: ross.philipson@oracle.com, alec.r.brown@oracle.com,
 jan.setjeeilers@oracle.com, phcoder@gmail.com, pjones@redhat.com,
 mate.kukri@canonical.com
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gMTAvMTYvMjQgNjowNCBBTSwgRGFuaWVsIEtpcGVyIHdyb3RlOgo+IFJlbmFtZSBoYXMgYmVl
biBza2lwcGVkIGJ5IG1pc3Rha2UgaW4gdGhlIG9yaWdpbmFsIGNvbW1pdC4KPiAKPiBGaXhlczog
OTQ2NDljMDI2IChueDogU2V0IHBhZ2UgcGVybWlzc2lvbnMgZm9yIGxvYWRlZCBtb2R1bGVzKQo+
IAo+IFNpZ25lZC1vZmYtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+
CgpSZXZpZXdlZC1ieTogUm9zcyBQaGlsaXBzb24gPHJvc3MucGhpbGlwc29uQG9yYWNsZS5jb20+
Cgo+IC0tLQo+ICAgZ3J1Yi1jb3JlL2tlcm4vZGwuYyB8IDIgKy0KPiAgIDEgZmlsZSBjaGFuZ2Vk
LCAxIGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQo+IAo+IGRpZmYgLS1naXQgYS9ncnViLWNv
cmUva2Vybi9kbC5jIGIvZ3J1Yi1jb3JlL2tlcm4vZGwuYwo+IGluZGV4IDVhNjZlMDg4Ni4uOGFk
MDE1YjA3IDEwMDY0NAo+IC0tLSBhL2dydWItY29yZS9rZXJuL2RsLmMKPiArKysgYi9ncnViLWNv
cmUva2Vybi9kbC5jCj4gQEAgLTY0Niw3ICs2NDYsNyBAQCBncnViX2RsX3NldF9tZW1fYXR0cnMg
KGdydWJfZGxfdCBtb2QsIHZvaWQgKmVoZHIpCj4gICAgIGdydWJfZXJyX3QgZXJyOwo+ICAgI2lm
ICFkZWZpbmVkIChfX2kzODZfXykgJiYgIWRlZmluZWQgKF9feDg2XzY0X18pICYmICFkZWZpbmVk
KF9fcmlzY3YpICYmIFwKPiAgICAgIWRlZmluZWQgKF9fbG9vbmdhcmNoX18pCj4gLSAgZ3J1Yl9z
aXplX3QgYXJjaF9hZGRyYWxpZ24gPSBHUlVCX0RMX0FMSUdOOwo+ICsgIGdydWJfc2l6ZV90IGFy
Y2hfYWRkcmFsaWduID0gRExfQUxJR047Cj4gICAgIGdydWJfYWRkcl90IHRnYWRkcjsKPiAgICAg
Z3J1Yl9zaXplX3QgdGdzejsKPiAgICNlbmRpZgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxA
Z251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVs
Cg==
