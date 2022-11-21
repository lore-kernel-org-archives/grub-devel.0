Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ox8ms-0000zW-Vr
	for mharc-grub-devel@gnu.org; Mon, 21 Nov 2022 10:32:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1ox8mr-0000y2-F3
 for grub-devel@gnu.org; Mon, 21 Nov 2022 10:32:45 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1ox8mn-00073g-8T
 for grub-devel@gnu.org; Mon, 21 Nov 2022 10:32:44 -0500
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 2ALEuBK3031449; Mon, 21 Nov 2022 15:32:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : content-type : content-transfer-encoding :
 mime-version; s=corp-2022-7-12;
 bh=M0KyrLHhdrOnpqnKppXr+P4U8ObNIXi1vj62Ghsm3HQ=;
 b=Y/Z8bPn0bgOdfq+/uP6n8X+xdCPIpFFjth1OoCJfQiPSzcj4CSg+CfuQEqq2GaF0oywe
 mkfUiGSyhh9IKJ3sV20TZGeMsGgooI1tGUFNCSh1HQ0GAxeesl7AycscaNrOfb4vsXFl
 WcLlXbCxnPjO5BfmBh9PjqX0+kSuDb7BknsKYwYIaZIs/FYKGedSv3487kimmEpJXIZn
 1Zb5V5FxtUdqcdmDB8gQDs5u8roeDsiL227srLqZz2+LhBwNa5l8sEAy4HU8Kzv3oukJ
 caIjjE8tpBkNPKf9//E6MFO4MpkTx3LXy40+ODU4GNH8fPMLCFYqBcF0qVm0ah7m+J7a Hg== 
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3kxs57n176-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 21 Nov 2022 15:32:01 +0000
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.5/8.17.1.5)
 with ESMTP id 2ALFH0XR002203; Mon, 21 Nov 2022 15:31:54 GMT
Received: from nam11-co1-obe.outbound.protection.outlook.com
 (mail-co1nam11lp2169.outbound.protection.outlook.com [104.47.56.169])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3kxnkamvth-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 21 Nov 2022 15:31:54 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=B3PN+UZl0ilBKkaws3gRaTuk45YAFUxQdjjQNCQx8qvNgNVl7NLlY7R5MRSSrVhXZSl/v7PfEMX26hAcu2c5FNO1wxeJ2MVjfTP2GciTDitgYwHzfsg2mur6YkdALoAjB5/+deNCVI2BpJivd9el5c78s+8TMVOWdzg7+e0l99p8ETZAeug+nW3zPdo81R+1oxnZcFp22Ojji38AwbNywlM7OoDVk9cj5MvwtNGYRTMDaNcLt8eHiK2X/SP5Gft7gE7aGwi32rPAqo4ClNcrY/+ohCmL1AiccLBXy1V2lHzvgERX6jS/OwfY3Bp8LTc7im313ERHWB8m6tBaCKbJ5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=M0KyrLHhdrOnpqnKppXr+P4U8ObNIXi1vj62Ghsm3HQ=;
 b=Y1RluuOHQhY0MeZ7LjBzx4m24cRDDcr3u8T2DW1oRf+OADM1IlEIL6EMzmHZbK5SoN21vdL2TzK/NkXhq8A1nlNJd1OE03YBtkhk84i7rAvU2lGE/vN7TWc8OdwLhNhAssH8LaYqfaUh7Ivus4zQ5IEbn+VXdSmRNEW7IkJcL/WEh5jo8rLKp7TTcC94aRlkks90iDxs7WnfBfhBbL2j6lX9AS4JVa2Aj8oJI7gPbDoA8CGdtpjsL7Jose287N/7QHaq0L6seDvLwt9G443Mhuv7rIPuaWAdfgpOrfev55BponDXQaacLUD4nardiAWmm4m1cPJVjZ581/Yg+myB/w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=M0KyrLHhdrOnpqnKppXr+P4U8ObNIXi1vj62Ghsm3HQ=;
 b=Jcwl54nZ1N1FzkOXq06s89uB9gqbqjQFJaN9oSTWLyQjIeLwPDANtNlffceurWDl0nL22k9RcwWYzRzNvXr8RlhgJaBP1JZfXz8Ah+jskov1/DQq6ktzlAbS7hCFRLvY/F5pcB2Q/K7/7S47SP79qZEXB0NMzCy1dJx14cowH3s=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by BN0PR10MB5016.namprd10.prod.outlook.com (2603:10b6:408:12e::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5834.11; Mon, 21 Nov
 2022 15:31:52 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::8781:9b5f:7205:b8b7]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::8781:9b5f:7205:b8b7%7]) with mapi id 15.20.5834.015; Mon, 21 Nov 2022
 15:31:52 +0000
Date: Mon, 21 Nov 2022 16:31:46 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, michal.zygowski@3mdeb.com
Subject: [ANNOUNCEMENT] Open Source Firmware, BMC and Bootloader devroom at
 FOSDEM'23 - CfP
Message-ID: <Y3uZ4mHKGCWb4+mU@tomti.i.net-space.pl>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: BE0P281CA0009.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:a::19) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN0PR10MB4822:EE_|BN0PR10MB5016:EE_
X-MS-Office365-Filtering-Correlation-Id: 6a15bea4-c51c-4e0b-c6bf-08dacbd58376
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: MSHMng/L80IvMw4YJP7N7EhKICELwbJEhsUtqc+jMU5GMwFu8jD4wHdkQ9y4bkyKzYWaJ10z+i+yXv1HmMeP7qXwZ+puWiGUz/9CTfou4h2sN3gQxRWwf3fSk5PJJOLlTq8RllR3rvdLy1YvLjvb27QpU93w8BxJfPKW9V+RAU7UfWyAfF9lpLtmztu32Zq5ItpeQxa52Eh9pInsmfmqWYzjT5+lo5nwoaOhosfuKSsGXNg0BGOwcqkJdrdSuu1O4dD4W5E8acIxDPQNMhdGgUd9Uh+jfVIx563JCR8iDnEMrc7GoavUmN+s8jba3N43mFNNNRjcDXJlhMtf6p+IJ8GZqch6My07CpcMKiTW+ak23ZqyFRbOa90WcQTUufIYoJhv7Mx1zrgmJt3XpoKRQrancGm8utj40/fOz/fx8d0TCd9CW5Ba7Xlc7C4GhB/KEhs9Z2SQTPn76S1Mh35Gn6X9IRVE6LbnlFFiygqxOIB8Z5NTPEbaAWupt9XFG9622+aRiTgTY3bVKg4WTI/Du1UUQ1p3GKYW8s9CcugGRtGY7pk5ENpKkupHikuucMPn2JsboAGevbElCjWSfj2pEiah/RoeGC05+HWaSN6MI3DDCOOPji0bCpV0zD1TibB/RYTJi6lARMJPUdlh6GLpuVWphrfBAdrn5s2I16tvdW5DNDa999E1bAWQJYJAi+6YzRbYW8C7ehHHQUschpHbp/xz6X4Fib6guZT4VPUCAMH2pioMpII79MWEBxWaPW4/
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230022)(346002)(366004)(376002)(136003)(396003)(39860400002)(451199015)(44832011)(966005)(6512007)(6666004)(6506007)(2906002)(478600001)(86362001)(26005)(83380400001)(38100700002)(4001150100001)(9686003)(186003)(4744005)(8936002)(41300700001)(6486002)(8676002)(66556008)(5660300002)(66476007)(66946007)(6916009)(316002)(4326008)(533714002)(67856001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TGhKL3N0WWs0YmxlV3c1NmJDSmJwZkpScnFYL0N5K1RjMUpaVzRVZWE3TG82?=
 =?utf-8?B?YXVLYnBSYkw5bHNZaWRCKy9RbWNJTzZINEtla0NrSjZMNzRibmpabTQ5K1NF?=
 =?utf-8?B?N0dVeFdicWp4elVwQ1VicVJiVndQYkFZT0UzQVRlbHBCaTVIMFlRVXd5TU14?=
 =?utf-8?B?ejUxUVVhc0JsTk5MTzZSbDRqbmlIQ2Q1YjE4eXc5K0YyTmtnQWdUYjZGdzB6?=
 =?utf-8?B?ZUcrdU9CSjZ5dGVkdVZkMDlKY29ZWllackxsL1hQdnNZYTdpTThIek0yQnBu?=
 =?utf-8?B?R2ZSb0o5cUduQ25GS3lTMVoyQlZkRFl4R3VHaWVwN3VyczIxK2ZuL2RYQXhD?=
 =?utf-8?B?QmpkbHEyeFpSYVdyUzVSUU5JYnJuS3h3OXhCd1ZXclBXMjdhaVQvSEpRdnB2?=
 =?utf-8?B?Q24xekliOXJrN3pkVkowc3czMmJrZHJMTFBMYVlWeXdBM2h3M2J5Y1hDdHA0?=
 =?utf-8?B?NldEVUx5S1JrMklMV3QydUltclhKWnYxelNUU0xDWXg3VkNUR1NZNlRpT3dN?=
 =?utf-8?B?cVFEU0dHbjd0Nzc0ZDdYUExUMTJRaWFzL1RncjhBVXlscXZtbzdNN3dOcWNy?=
 =?utf-8?B?SWZtWTN0SEpXNWJVdFJoYkNwdHEyM01jNFFhM0prS09OaFQxZk55VE9ROE1a?=
 =?utf-8?B?S2g5ak9PYlM0VXBQaEFGMitRakNYWit6ajV0UUlOamxrci9wTDZoeWNLWHRP?=
 =?utf-8?B?RDlRSTR2YnM5akdnWGpkMURETGRZUm4zby8wVjNURFVwTnN0cHNiOTh2ZlBw?=
 =?utf-8?B?ZzVhYlY0dWRjNlJSSEd0MElJMjg5TStqVkRINlFzY0ZZaERMUC9DcmZYeHg3?=
 =?utf-8?B?RDB2ZEQwNkxWWmt6TUFmbUVDZ3c2U0gwcjk4d2ZrR2d0NTlNWENnMGIwNHVq?=
 =?utf-8?B?K2N1ZkxNTXJvT3hHNnpmS3N5QlFycExMRC9DaWxpMmg5azhsTlFvQ0V6SGpI?=
 =?utf-8?B?WFM2RzBqK1JmSGIvUThESVlDNUx6WDFOcU10MmpvUWQ3a0RPU0pObWoxZWF0?=
 =?utf-8?B?K3QrTDBhNVc4UVhCRzVlNlg5MWV5VFNMZ2d6TEdHUXhhNUFRV1JDb2xsbDZS?=
 =?utf-8?B?N3owcnVmcjVxSUovZFpQdmtpaEw0T1ZLbFUxUUVMRGZZM1Zyb3F4bmd3SlZD?=
 =?utf-8?B?aUl1WS82Mm1xN3Rjd1dRRWM2SUM0UUhLdENGUzFRbzU2RFJJNHFkWmtRSHhh?=
 =?utf-8?B?S0VHUmhnY3lKeTNUSFFSRGNucnlHK1cyNmdYVTVXM1VQZndzVGgrcnpnRU9v?=
 =?utf-8?B?c3pkazdjNjkvN2poY000cWFhVHMrKzU1aWJuRm1kbFNBckhaUjJYcEJXdlZl?=
 =?utf-8?B?WmdMeGQxcnZUY2ZTWCtMMnVPUUxuOGE2aVp2M0ExNVhQK3UrY3l6ZUNEQ1Mr?=
 =?utf-8?B?SlRhbjVHOXAzWjFkMjVoRmthcVNBR2hWc3Q0NDgxUzMzazJCdVcwVzQzamty?=
 =?utf-8?B?RDFZdUoyeEVFVDdydDJxNWswVENuUXM0VDlLaVNycVlDRERCK0trelZsYktj?=
 =?utf-8?B?V0hKSG1kMzZ5c2JhbDdadnl6YkFXRUp6TDVJbjZQbDBxNktYSVpxcjE4bUdw?=
 =?utf-8?B?aWo0SmtoZXhBODdsTmRVOUdyMHFlaDJLTkUzTmpZN0pWSWFIT0JtSE9EenBB?=
 =?utf-8?B?ZTRuUDRtQzB5SmNzTDUxeW11ekgzMTNXZnVvbmk1elBPNldSSVhYOUkwL1pq?=
 =?utf-8?B?a3Vaa1ZYRmhhUEpwZUZWYkRkQVN6cEpzblhGYVNSOEk3K3dEK3I3aUFHMHRp?=
 =?utf-8?B?dk9RbUI4Kzh2UFB4VU5SeTJ6dFdOZFFOVkF0Z2RJbEdBN2tiUGFWNGxGQVo3?=
 =?utf-8?B?S2JXbUUrOW16aHQyd25BRk5oRUxlUXBhblhUK3lMM2Fqb0tScjdnUlVVS1Iz?=
 =?utf-8?B?T0hiT2RZUlFUVjNTNi9xaTZRRVFBcGwrT3Z3b3NzL1R1QytiZDViSFMrZHVh?=
 =?utf-8?B?ZmVMaE9FQUx5OHloV3RNSTltQzBpR0g5UCttL0ZQZXdnRFk0eHlGQnpuUUlB?=
 =?utf-8?B?ek9lVzFxRkpnSUdWR1RPNTVsSitGTCtJQS9iRjYxZWU5TzM3WlFYSTBHZ2V4?=
 =?utf-8?B?OVdJU254QU0zdUVjMjFnRU1SbE1iVTNSano4cEVSYTNLQ1U0c2NSWXM1aU1H?=
 =?utf-8?Q?byOJKcZq49Kjdw+bpI5qPSac4?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: Fat12HtbH6aAEUdy+/Fl2iN+Yjmh+MuO8x/dCRHjUtAY9V3pTbkB2+eBSvj0Slwl8GB1bgzKZrHriplBdt4frZi2fOua+QYy6igHkSJyiW1EhKZubvN39DCWkpmu6/Ds9O4CX+IarvyJvDJ4jsRyMac/QhvMa5E9ZMrEfdz16ueijDLTGix3nUJdcOPzhkF02gIF9CwxLcN69de8DG3GA5Gn9C2bwq/yotSZ++jNxr3zVLS+o7mX+NgI6S6/D6KpldJpT3soh0Ev/AYfpq1zoQjqaYvvXVZX1bBWE3nGcH5bhImo5EsZjFJuXm5wDXK1hDnWFzoNUTPLdiWX2qlgQz/GkUDYgcyYFIUvLw1Ic5nc3b6wJ0QjJk4535sC8VklAnLIG3TZ7Erh5VhRWrs/3xF2XRhMxVGDw251vr9ZaqCITR7PThB344c9vxdpE4Dx/y7a1catjpMImno4v9B99umdV2HhpFnFZG/XLACZAcGmwre8LXbUCnyVPcd0mLJI0ZHnD7g5BVfcKzYssWg3skz10WXfsyJWmymVRjOgWKtIAs99f+vyWv632flzW0ydAT12OxQQwqat21Fv3CKUw84z16sLx/f2D/Qa9LgR5M+kpFe6Ru9gpAzCTr9S4FjHb4Jb+LI96EUKJjofr+dlcR1uaBVqb9mwoZDAR+lcsOrZ2OO1mQhN0+K/SyYt+nS/uRr7g/MpWeBzg56PKMBI9Rq1tZ+5X1t6vSv5hdCTATByT8kfGKCVfG86bM9XTCV46zRf+2zIYsUscWXzUnAmKw==
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6a15bea4-c51c-4e0b-c6bf-08dacbd58376
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Nov 2022 15:31:52.1198 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2kcDI3B8Hep4BLhvnw11CNY/V4Fj7eqoKjK1o/OZ7q4HOk36NhQoIoXCk8d2DJiY31isJgufaE2XxtOynlqvEw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN0PR10MB5016
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.219,Aquarius:18.0.895,Hydra:6.0.545,FMLib:17.11.122.1
 definitions=2022-11-21_14,2022-11-18_01,2022-06-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 bulkscore=0
 mlxlogscore=938 malwarescore=0 spamscore=0 mlxscore=0 adultscore=0
 suspectscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2210170000 definitions=main-2211210120
X-Proofpoint-ORIG-GUID: 5nheHxFyUx3UMJKpKv6456r_Iu2EKqHg
X-Proofpoint-GUID: 5nheHxFyUx3UMJKpKv6456r_Iu2EKqHg
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Mon, 21 Nov 2022 15:32:45 -0000

Hi,

It is our pleasure to inform you that Open Source Firmware, BMC and Bootloader
devroom will take place again at FOSDEM. The conference will be held in
Brussels, Belgium on 4 & 5 February 2023. We opened the call for papers and
want to invite you to send us your proposals of topics to discuss which touch
everything around open source firmware, BMCs and bootloaders. More details
about FOSDEM'23 you can find at [1][2] and about Open Source Firmware, BMC and
Bootloader devroom CfP in particular at [3]. The CfP is open until
12th of December 2022 23:59:59 UTC.

If you have any questions please drop us a line.

Daniel & Michał

[1] https://fosdem.org/2023/
[2] https://fosdem.org/2023/news/2022-11-13-call-for-presentations/
[3] https://lists.fosdem.org/pipermail/fosdem/2022q4/003467.html

