Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 41E18C021AA
	for <grub-devel@archiver.kernel.org>; Tue, 18 Feb 2025 18:02:48 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tkRvd-0001ZG-Rh; Tue, 18 Feb 2025 13:02:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRvZ-0001KO-1Y
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:02:38 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRvX-0004zf-GJ
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:02:36 -0500
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51IGMZqB031380
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:02:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=T4EI1WhaN3rjnVI55p
 qaARD6HmzZT0pSqPQ1CShjikg=; b=XDaaFbAKE7YJe8vQx4BABbaQyQVH2JOS9t
 q6xU/xlXh3iFZCUf53qdhjwp3rCdHSDH2XsfKu6NahfIXSy9k7p0dJ0QNS/vCWJQ
 qNJv7vE/s092aAV/nlI6YPTfPgOqFAalhZ/JMIOBI93y0I+hXFUHaxoqcMr7wLGJ
 8QNpX6VJvcEtOQwSBTFMx64V32duRuqw4OoRBBhf1L2LQr/CjIoNvIc4sYHjYMHN
 +/rMnlsjVemV1zsAqiLYnqNlMnDqc32i6ta67OdNvc4ghH30OHjlRdRVnVPvtFRI
 frYFnptVo/fxulIijk/jO9gL74m3DPA/7Rr0NYahtTBUiVQ920vw==
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 44tqxh6umy-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:02:33 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 51IHZVJ6005178
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:02:33 GMT
Received: from nam10-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam10lp2041.outbound.protection.outlook.com [104.47.58.41])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 44thc94ada-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:02:33 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=D5q/AhOogNc8J815WgrEFwWJ8C7wg9XjM1dqn48tTQ6Uxl63kkOdrV1wJKIRrj9hNP7a6BsTN79KR8NKC/654nKLDkkrBSOFMiNefxjkR8nCAoxECEqFIRhf24njmY6d/TeWU00D32/yFpPf58M4Mi5iefrsqJm2xtPUo22KTiltWvWqqvNqwE8JmFcj9LuNXAji0Splv7O/DiZqDwKU2ESsUZVkoSsXBh3gTeE3GayG8e6WNsSeW0hQHlK6GV6KRhgSHJYjJapkIU8Sbn/wh4xwZOfIuFLjJX9E/KQkAEWLnL8DmAvmdQ9n5C/+a1+j0Egxqg4ra+F02zsHGd+fRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=T4EI1WhaN3rjnVI55pqaARD6HmzZT0pSqPQ1CShjikg=;
 b=KPvoeUY4icsiTwO/0eMNU4SPOq98jirnaiIyiQqNPtbgycUrUvU6T6AyWOPSMUHIv5xiMjpJoZI20wjIUel6cR7tQd9SmkCMQxAYJZxHbBWwoFab0QzUvkfJPukGb2V29BdHEP7pS0u1FYzDdTgZ7YYNrtpbL/CrFtaZADnW7xpoVfw83Q8mBSsb7QNdhaHmYe5nSe1oQ21x7TIN3XIgks1f7cvBPkxwIh6zN1ReM68EPq3Evzkn0d3H8JOrm8lfZo32CGDXh5iU/x4dosaOw5iU6lMrlJ7l4pwK/HxmRe98NgLfRriDWCHL8J7h7/dsTvobEUWYkprftD87YszBtQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=T4EI1WhaN3rjnVI55pqaARD6HmzZT0pSqPQ1CShjikg=;
 b=qUr+YUxDhNO0QrjZPc4oeUM1zqxMVirMWij8VLr8n/JUatxhTtdXvgPeidOaS1ARPd3Hlt7zvexFs7imrRGyPF49DohDiCg+KAScklEpCe0khwSHLn9kk6F/TW9ucoco0HG/i70ADBdmhY/YcC7fHawE04kAxSVPLCErs1RcszY=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by DS0PR10MB6847.namprd10.prod.outlook.com (2603:10b6:8:11e::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8445.19; Tue, 18 Feb
 2025 18:02:30 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8445.019; Tue, 18 Feb 2025
 18:02:30 +0000
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 21/73] kern/file: Ensure file->data is set
Date: Tue, 18 Feb 2025 19:00:27 +0100
Message-Id: <20250218180119.16617-21-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
X-ClientProxiedBy: WA2P291CA0027.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1f::18) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|DS0PR10MB6847:EE_
X-MS-Office365-Filtering-Correlation-Id: 4151472e-0b98-4833-0c04-08dd50466961
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?NXbTX91qtA2UR33wb1w2U7/ksav3VcICg1ZQZgkCKZETkpwCXz9dIaP9fReH?=
 =?us-ascii?Q?TBA+2GEIykPkr5jIBVRdK0M7yxHGuwTOl9vJiQ1fqgJOGsCNhxE6oDPoEFWV?=
 =?us-ascii?Q?AHdZX34ysDd9NzAJK6Epu1E2G7cKab1wnpO8FzeaC3HsKt6eMKnBdMfI5Vv5?=
 =?us-ascii?Q?+6wTLCAg6SF2boAKbRAWjsc5Nq/gO1vdOKJJTO6vnmCcvFzc+ptEk18sKSWo?=
 =?us-ascii?Q?n30OVbRUukVocuLoLGEqzcF+DLqthUfRy9Ebk7giV20tUc4HCcJsIv7qkMEt?=
 =?us-ascii?Q?fjgrbqjxddiGmd8YDp+Wp4HldtIpjTfxcLMJKmUoj3ybDfq6YK25fI8KHlpx?=
 =?us-ascii?Q?FivYgRP3Tgw8PYjeBb9B2xXOHONZTeIrE07+8AjCk2n+b+nBGblsoT20FG51?=
 =?us-ascii?Q?+HsSxRg82VnvJAg0+myCDZe1boTmYLZ8NzpEfqqSJji8B1zqbdeoS+4h51QG?=
 =?us-ascii?Q?BKh4ApA8+ANsnSVBY9G2H/LX7BZk0LcGRQSrSodXXapoJ6ueVYI6a7h/DnrM?=
 =?us-ascii?Q?4lTQV6bofeQQQgFcrHzfImjwSrffAD0Ks1S7Zu9MPEMURCs1v4UUgI3A9u5O?=
 =?us-ascii?Q?4ARgwCW7x+adKOM/t56DkTtYp/X13tqSYX++xhiPja2bSD7DLRE4NtglT7bn?=
 =?us-ascii?Q?jfw4GomXaO1kG3jBqjIdUQ3Prt77/RZXdHUo+dD1pIUuRzQ5EAIIvuKK5cLh?=
 =?us-ascii?Q?vxN12UcjLS15MOVxganpIoaPhqAvPXLh6cQeQqAvU0cLjWNsIXQhPZXJsNZP?=
 =?us-ascii?Q?q2eSAm6PxcMeMhGC5+c7rpANWoW46d0mJfSAHq8VX7CIaZZcRa3q3h9wNppG?=
 =?us-ascii?Q?P8V2Sy1vgmq8YOGPJ7tDKUVTnML6XEIaZ2G5kQiPSG2kOx9Dp++Q2gquLaT0?=
 =?us-ascii?Q?/UDM/sn3KnkSeHBjHmbsOvT0arZeskyU6G7MnY+RM8GEldhoTTzMjohL9qmi?=
 =?us-ascii?Q?xdkmEK5v3G674SaB/AzQEbwtGb/JyDTDOvfwaX+5nLy/XAAo4zGt3Zymh/bR?=
 =?us-ascii?Q?+ypvojnfJEUefueLe+WgJn7qEOCAcz5s6PmUS12/qUmvzXS5OZyYAqK6lLE2?=
 =?us-ascii?Q?Rvg7IFphwNs1cFIyopfgpJZ8RThzIV4+FhUZwXHjD5LaJs9R6BuybnARGwm6?=
 =?us-ascii?Q?O/rMj7pcDic3YympxejrQmCArOIyqGIvKIoN8gBhilx7tjxNiJEt0lO723Xf?=
 =?us-ascii?Q?0qZhvWlPCn90LkH5RT2P9j3jyFGIJfy4kS5xLJm0CLH7kHDBskEdSaMNyzsq?=
 =?us-ascii?Q?z7f6OG9X+fxPXgIuqFQMfHhfkwcJ4AeKSMjKg7Q5+WKKpBou02qZCjE3hAmg?=
 =?us-ascii?Q?XLZj9JyUKVI86Drrl1RHR4GpwH+JgHFlDdCJ10rPUNm8kjcYbsJDaCKHl/68?=
 =?us-ascii?Q?DM5TWAv/GeIrC6g3EpGouQlbcC2u?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?PFRztvxIbzG9/FuMoRX8TQV77OCKi2OAnHHBbxLyUfd6R5MIJ1TWLmBREJn/?=
 =?us-ascii?Q?KZKCBgyDZdpV9ioUb3wA4VPWtXqkaUKDeNOJ36Ef58WWopW2B5SF81O5KzQr?=
 =?us-ascii?Q?/zikIub+sgoabebhYzU2L4OSF5pGCfPB0E1TrUmegtrYOkoFkDjLtc2R1bB/?=
 =?us-ascii?Q?QeoBWvuM86k5XF4YgpUWB1P2UbY7I8rsXv2Gwt9vQlGi0HttNdNRi9t7aPWL?=
 =?us-ascii?Q?FE45oTb1EjTy7Hy1zqlQylwRLzUgBWERK4KutR0KL1sXTX8Jj7MN7DSEGneZ?=
 =?us-ascii?Q?u5vdd1SGfCdda17Ji8ThzknbMLsO/Gap/w0oIf6vvELOHKUIp/oflmiZh7dP?=
 =?us-ascii?Q?VVjz9u8NtIuID8QAav0qQn0TztQGCJLVs7v2c69edj0HgZGzT1v450t9WIoz?=
 =?us-ascii?Q?exwgghW07bQSsNrgE+PjEToTPT6/rcSLEI+oIW2gLncDvbo98RhlmmBzsi/b?=
 =?us-ascii?Q?jVJSxXq31xxTJ37FUyJZpFbMFKLk2TIQLaMdRKBV9OdjBot9CkXNzfbzkI4v?=
 =?us-ascii?Q?Ed2299h2o4G47Fqpak7Vvcla2H4cvBr5uRofQNggwZFGW6oYzIpfeeM6KPOg?=
 =?us-ascii?Q?xgJorQa4ypKKr6BCmrm2773dA15zM6GLBd4Eq8lU6bHRHkxkDjFNekb5nLlF?=
 =?us-ascii?Q?kOgtWT2t2Q/fW3U1+9uI19XhgW9fZgvKP+9L2iIun4UoARBVyW7OdelfcNrZ?=
 =?us-ascii?Q?GPo3cC3aSSKvRmx3YZCbgCYIYHDkcZ1n3t9vbt7Up2PLBhvlBTSdiK5dSUXx?=
 =?us-ascii?Q?RJgZcr8xNUFCAyBfELoPO2zpvaMiMcUDXSM2yeUE0qdrALq6/UbkAIOnmUOG?=
 =?us-ascii?Q?ddZuhy5cVJ92bscBcPQMMM895qunCttG2SEtAfyCjppPqC8ZpdlaNKo2lCYD?=
 =?us-ascii?Q?S49C5hKl1MFv9/3eJQf00GzDBhnlSgpE+9UxJr+7Hy3hyKOT2ZXHz4pnlZzI?=
 =?us-ascii?Q?L+SvdMkS7ElreIaX5ICIk09VUh3ZsTGd59+zXgwkp5k+8FumoWqdLOq3JYDl?=
 =?us-ascii?Q?s+pMqaJdbC5ANitylsNe5TTDBtNsrZGjNhj8EH4CrYKGujm82lLGj2qTgTLw?=
 =?us-ascii?Q?KwNFz6pvw2wf4NRk2aLw0zm39TmUZwt6nGBUX9+zr0fd/uPkfFGUUgmUxzV0?=
 =?us-ascii?Q?wHfpR/1vAQMjazx0UJPyQuLU0iPurCPeenzq6cNJCzWy0JzvhpSEIfjIwNOi?=
 =?us-ascii?Q?orVCasDOuNE6ECYapxRVM6SiCLL2g0hrMr1+e9t9jeDbU9zAxC18XZo+oSjU?=
 =?us-ascii?Q?VKOso1+yA71uMak8KOfJNnGKLUi4fFrL8ExWN5p/bXYfkLPteD6AK/AtAJxT?=
 =?us-ascii?Q?v6aO9ZsiEqfK0EUPBJawtqy0aMHtPIWdMoy/Flb4stN0piT1lNOM+bNeNDBv?=
 =?us-ascii?Q?BQlTw+3ygFLOkbZM37JQIeH5yA/ZEHdP0cTAVioAyfkQkokNz0Fz+nRjpD2n?=
 =?us-ascii?Q?5EgJao0XCIuAE//X+B44LUuNOMVK8u06LFVIZj8+6PhbJbb3L8PWGgkBkA6S?=
 =?us-ascii?Q?6VkmRpJBfdXDyxJISBVw7Q6s8aE2wX2wLC95SbMYRJEBbuO2jdKSSwceYd0d?=
 =?us-ascii?Q?v+7iJ3POibmzSE24vRyEt0PAtvyDrhw6ba68CV4wBYk68RXmI7IaPSX5BJC5?=
 =?us-ascii?Q?TQ=3D=3D?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: QXZ/vjWa550uljVtNbN90pQzOtUH7plss/ED5XUf8tEkqZg/P/rCm/yZsEmxglchEjNQrOBE06XeHXglar1fPPjcJ2GmbmmMdbZ9h1Dgg0vBIw/Ui5omdUekJ/aMdKz80t5kmGdG4hZxeEk+IPY7vz58BaHzuNkopIS6gvpdnXJsYRS6DNqC/xRRY2y37UoE0L5pf+JaECWsFAMf79dJed2bw48stnaNnmXCjVbQIBo1iwwosSLwS2FcKenahynvjcNbh0UYky4Aoji9QALz2zonGCPHwSLlTbrfdmI/S4LEJS8BR9C/cWLptDMjiISzOuYMCwJHX5B8Fn44DjSOfNIeFxhjigz76lhaDjp9Twwja9znGqXxRKbnirpRJEm7iTDmZKIhibppjhouR/3YXENm1CRhj1PKlrfMNuBtF0f4MkO51CTmd8eRHPu6gAeu3v9EbVfjnQET8OO7kATUqSN7WtTZrS4RvnkfffcQgslUJeFagLYbWI2TrrpLc8KaLKBuaRPPracCw7qqJCAJOMLCixF702qpS51fdiZQNnVgQSBPknWKNbKP+0h8xLoHkLwpOmRleGvTIbHe6iKK5aFaQy8KQoMGFg0otSwt1qY=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4151472e-0b98-4833-0c04-08dd50466961
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Feb 2025 18:02:30.3047 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4Qw/xat/3XbItxfP3eI9vxqob4SijgOO7JLoJRS3FDSlM1F2qb/omVTqP+hFga8JZ15/9xX81bLVVdcigdnM3A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR10MB6847
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-18_08,2025-02-18_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 phishscore=0
 adultscore=0 mlxscore=0 spamscore=0 mlxlogscore=999 bulkscore=0
 suspectscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2501170000 definitions=main-2502180127
X-Proofpoint-ORIG-GUID: BFl4BjtwZ4_z9x282Vvccof38t6hxprW
X-Proofpoint-GUID: BFl4BjtwZ4_z9x282Vvccof38t6hxprW
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=0.001,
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RnJvbTogQiBIb3JuIDxiQGhvcm4udWs+CgpUaGlzIGlzIHRvIGF2b2lkIGEgZ2VuZXJpYyBpc3N1
ZSB3ZXJlIHNvbWUgZmlsZXN5c3RlbXMgd291bGQgbm90IHNldApkYXRhIGFuZCBhbHNvIG5vdCBz
ZXQgYSBncnViX2Vycm5vLiBUaGlzIG1lYW50IGl0IHdhcyBwb3NzaWJsZSBmb3IgbWFueQpmaWxl
c3lzdGVtcyB0byBncnViX2RsX3VucmVmKCkgdGhlbXNlbHZlcyBtdWx0aXBsZSB0aW1lcyByZXN1
bHRpbmcgaW4KaXQgYmVpbmcgcG9zc2libGUgdG8gdW5sb2FkIHRoZSBmaWxlc3lzdGVtcyB3aGls
ZSB0aGVyZSB3ZXJlIHN0aWxsCnJlZmVyZW5jZXMgdG8gdGhlbSwgZS5nLiwgdmlhIGEgbG9vcGJh
Y2suCgpSZXBvcnRlZC1ieTogQiBIb3JuIDxiQGhvcm4udWs+ClNpZ25lZC1vZmYtYnk6IEIgSG9y
biA8YkBob3JuLnVrPgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3Jh
Y2xlLmNvbT4KLS0tCiBncnViLWNvcmUva2Vybi9maWxlLmMgfCAzICsrKwogMSBmaWxlIGNoYW5n
ZWQsIDMgaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9rZXJuL2ZpbGUuYyBi
L2dydWItY29yZS9rZXJuL2ZpbGUuYwppbmRleCA3NTAxNzcyNDguLmU5OTA1MDdmYyAxMDA2NDQK
LS0tIGEvZ3J1Yi1jb3JlL2tlcm4vZmlsZS5jCisrKyBiL2dydWItY29yZS9rZXJuL2ZpbGUuYwpA
QCAtMTE0LDYgKzExNCw5IEBAIGdydWJfZmlsZV9vcGVuIChjb25zdCBjaGFyICpuYW1lLCBlbnVt
IGdydWJfZmlsZV90eXBlIHR5cGUpCiAgIGlmICgoZmlsZS0+ZnMtPmZzX29wZW4pIChmaWxlLCBm
aWxlX25hbWUpICE9IEdSVUJfRVJSX05PTkUpCiAgICAgZ290byBmYWlsOwogCisgIGlmIChmaWxl
LT5kYXRhID09IE5VTEwpCisgICAgZ290byBmYWlsOworCiAgIGZpbGUtPm5hbWUgPSBncnViX3N0
cmR1cCAobmFtZSk7CiAgIGdydWJfZXJybm8gPSBHUlVCX0VSUl9OT05FOwogCi0tIAoyLjExLjAK
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRl
dmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3Jn
L21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
