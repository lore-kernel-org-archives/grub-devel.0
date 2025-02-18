Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D98E5C021AA
	for <grub-devel@archiver.kernel.org>; Tue, 18 Feb 2025 18:03:57 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tkRwI-0003li-Ks; Tue, 18 Feb 2025 13:03:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRw4-0002si-Hz
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:03:09 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRw2-00054S-UA
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:03:08 -0500
Received: from pps.filterd (m0333521.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51IGMYdc013976
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:03:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=IFq25DdAjtJRiyUEDd
 jpvkBc/NJvQ6SP4Z+EwW3Zt/o=; b=ES2bWX02tM4yYDn1vrRBd/Sj1N4LbqpPiv
 aTP0PaFyK29azQPwko205gsVViIywN1qZXwlS9sC9+r8NuX1lDr9Xo4bQcb3zd3d
 VwEoQym8xx3Sruwp5eeowf8iMDen0cvTJZ3L+lkaLVHSFvjcbtDSY5DNPB6je3R5
 ff33kjele7Zay9fkMNnTJcGNGE/sPnpb8ETYk2Nvmprn+Cj8jtEfPXoyTgvlmG+a
 Z+DhdlWY+LxuIb+Tky1cTUeLjq2iqvwpVrQNGvom6VfNoSajyu5qnKhT7zSazs9J
 ogXdtirapeNvO0HZRRJto+WKFkh6SE61WAjQPbiTyqP3QAjevd+Q==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 44thuaf5r4-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:03:05 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 51IHmbTd024889
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:03:04 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2041.outbound.protection.outlook.com [104.47.55.41])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 44thc9ckvw-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:03:04 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ll6gk8P1FJmWRQHnkG7XVLad/Rre6XOv2c0yUV2oz4gwJXqo+eUr2Xuzx1HxKEmAjbHX/Xs2ksksKuk4rn1V+eXV9Jr1QeSTKgp9NkrtFhOAgNMtPQzVdai0v31USoDTVEZp900hQol8ec26P0uj34Ei/xNWNGOcRiLDuDjcCFzPquctj54+V2fCRWgK3QjMAI+LqCOhKfj+neqON//czbWy4N1mf0TumGiqUCZG31gf9b59LI1/HVOoOpSMcrbTRkPBZ/TgU7McCpNKZy0ANJAko02WBuQmj2qYJtif+k3ba/yrKx8OUw65ioYWeqyRYx9hB6Ar6W/7iNq88yr6Ng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IFq25DdAjtJRiyUEDdjpvkBc/NJvQ6SP4Z+EwW3Zt/o=;
 b=oo3bO5vz16t3eNFcE9QhWOtQX11nFvbgnQOxY4P/E2ZoXVj3XncOMluxsKgvKnQPDo+l0uekPvI4OOJfokZfgSPtZeqPuHINeiu2EaXhvraN0OAHD30pzeslg1jHmqDoLRn9kEneJfEcahvtXXDDqIFqvkOEZIqvIa17SoTab0WYyMfWxoyu2eG4PC44qAfd7hgKlaKs02zdvECWll4E+uRkRSyzW0JQvVY/qpBMqiklT3coU3vNtoHsh65fqAMADWQ/ca6VD5HedTTk+Z0cs6lKf7uUbwT8P0fPZTUrvW/3sVtHlVxVAGVOG3Mmd5e/tjGMkH5HprmD1i4jQ66erA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IFq25DdAjtJRiyUEDdjpvkBc/NJvQ6SP4Z+EwW3Zt/o=;
 b=EEnpScGb1pKcbzwIZhLyWFWR0rN06AjegULpz+t7QAkc5Lm/3JTcHlYgLoedyJLtDuR9mP0ctSO9DlBGYKM+KvNW1bDugJLMnuIOi0WzaRL2f3wXNv8zPK0b9F6LLp9jgpT3rJUdpW8wLFmPes8gSYFA4x7Ix3qxl5RoEdb4dfA=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by IA1PR10MB6267.namprd10.prod.outlook.com (2603:10b6:208:3a1::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8445.16; Tue, 18 Feb
 2025 18:03:01 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8445.019; Tue, 18 Feb 2025
 18:03:01 +0000
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 30/73] net: Fix OOB write in
 grub_net_search_config_file()
Date: Tue, 18 Feb 2025 19:00:36 +0100
Message-Id: <20250218180119.16617-30-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
X-ClientProxiedBy: WA1P291CA0014.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:19::22) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|IA1PR10MB6267:EE_
X-MS-Office365-Filtering-Correlation-Id: b32731f8-dfc9-4fa7-5bfb-08dd50467bf3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?Ww+iEA4P9Btkb0qF+rWCggi5efXdH1jL3K32RfcVPJ6L+uW3C65oAw/GXheM?=
 =?us-ascii?Q?8gXHQuiqXhh1bsGbl4VzeZoCz37LGOMtca7Z8GCL7ToiQ0c4j4CJ+VqsJ76q?=
 =?us-ascii?Q?vjLPgt3J+1iaNN9ghbiSnaueaUsuEZNhz+tsCX8uoInDfk3yDNPj8OW7XCBO?=
 =?us-ascii?Q?vCV6PTgjZY2hylyeakFDTpuBoU4PQBq+RWdt8r88d8uTgD5rYikkBkRMJz7k?=
 =?us-ascii?Q?NAF/IgxANkv/pFq7M7PN5rzjy+UhP6C0Rcf8mXQs8Xj4sxQQ7dJaU+QQglfP?=
 =?us-ascii?Q?+Ucez5W07DnTzd6vG/EnbyS32zZfjlU6nxDLoI5ehylGdXamCZaSK7AXhgi5?=
 =?us-ascii?Q?iMk4ni8DMTfJBWAJJq7OzlGjpqUwfZNJHZAtgDu897Ri5JdpXaku5iwS+Iuk?=
 =?us-ascii?Q?rNByyO2LyDdaXTgBR27Or9NVzrcgzF16j1dwiewziGgLLqUqPUNpvo0yM64R?=
 =?us-ascii?Q?hTt4obZ428J/k3ECqb5FWzXt7wC6i/Jx9vgCbkzGBU8EnFO0WbltUCw8Gll4?=
 =?us-ascii?Q?aNzS+3YYH2rY5nWifpPhRXLyglC+BdGuHsj2tOKeTfUoP/i/ovfzRxauBAD3?=
 =?us-ascii?Q?0uVt3/ZHmK74K7GxFEQDZ94UZ7TPWS2YaWyhMNtoWFV3x+A87nVx/ziKzaWS?=
 =?us-ascii?Q?QBe4il17zKlASdMfEB9Ye9i/JcIGfMtH31xM/EVLo5hHorWJKD1jvdo9vehx?=
 =?us-ascii?Q?Ee9uAVmd7Vrqo+e5hSiTo6RqUr+tCMfEuT0UrJeuWKp3XESRGh5Kr2MuklRh?=
 =?us-ascii?Q?PhQJxKIRFcxFYy0S9F5epg69vIQy3CNuGtvpx9vjvt6wDIcJxRiXQzUPdWPB?=
 =?us-ascii?Q?p4RFGlSoSe3vlqBoYo1O9mKbW+ASJh5bpQAgi0WUw2nE+yh+HoX4b+A56/88?=
 =?us-ascii?Q?99lKu2PURM4ZIsL3AslkbQ6/iKh+iqLQ3ADROYytiO6xATNgmZw88FLId6w/?=
 =?us-ascii?Q?W7Pr5X8ds33xWP/3wqPkJwjHaZYRoyq8UOBUD8W1chc4Kw8BMWithb5yjtho?=
 =?us-ascii?Q?9j2KNNociRQ8VDrmpuN5Ilo99MVW7h6xYmV94r6ZkvEmxZeuHmGRyrzhY6At?=
 =?us-ascii?Q?Mjw37APJYvUdkYrkeDp58K+38/6V+Ci4mY9KFch4cvPvkdr14IQl7XEMFaaH?=
 =?us-ascii?Q?jHKvcBsxCVq/y+EBddLCU6DAqDtpA9yA1+CgjjXiqI7G8icuc5U5nyqxB4mj?=
 =?us-ascii?Q?AT/qUVR1AKAZJTEjBnJLu6297OjAv0V0vSUbHq8Va9KGiy92hfQvcA0J6s2O?=
 =?us-ascii?Q?hWrjDC/pXUm66OPkMUJ3+W2NRcLQBW1tzM4QnJwoNaoWiAhegR4eD0Hyt8mF?=
 =?us-ascii?Q?OaWUQjGYreRkusEXmol6b71jd3ZRo10ahAXgmGitcKFNE2B+1ozXXMmkWORK?=
 =?us-ascii?Q?T85DJJbUw4+RJpZ/EMlsFRtOEhY7?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?JNdtbjLyeaP5ea91+de3y965x0xpvkNgV3STpD9tTJXeVLUE+e0RWyVNHYEW?=
 =?us-ascii?Q?8BVRSJbsfzGkw1DfHFXJ2FQpWowAIYDWlkeSnEo4+zKa89MSSINGy8ZbkEGz?=
 =?us-ascii?Q?hFz6PyQYgzTGq9RP5pf44vatXWCoKyIQDRE+b2pjU/4cLpiA7QvgucdusIEz?=
 =?us-ascii?Q?0Ozh0Q8iy0RXyiBnhxlw/siU7eTRK9p3jJUlmt6tRAIWAIgpkkVNhZY3B817?=
 =?us-ascii?Q?Nex2lLHHKiEPpQI+MyAFI0oWVPyy7D2WCKSVEQbt+BIkuh6uf5aqD7W766Ir?=
 =?us-ascii?Q?JQ6x1I5dF4y3Em5QEwPQsL0VECsb0dZ+wL11BV5EqZekCcxQzkvGuCdqw06F?=
 =?us-ascii?Q?rldgzhGQhFlPr4ta0+C1G46OuhZv6Zf8GiveAXZpLsUuMP7VC6PqaxH99Ebf?=
 =?us-ascii?Q?WCrofidk+15V3k1GygbTg9qDzeQ65OAWapheTfdKPbHEHGU2A70v06YngNhm?=
 =?us-ascii?Q?VOFL+aYsx9fOfPVcUvJfBYOeaKQ1yHmwYFFCVfyGQRWNv657gsCak0o33s1P?=
 =?us-ascii?Q?IKf1DXckNA0padcMhA+fCH9xMj5JosLmB0pbdxXLSwqfxvdT0LS8LRItJDUZ?=
 =?us-ascii?Q?C+3wEgPOorHEMKGpUHRvcsJJAVcpbax66fUnieveYmZxdMmuJPzX5HBWsCRM?=
 =?us-ascii?Q?MMGP5/eVOnahz2wZl9Mx1GmsjckCQ78Z6NI2IMGP+tkTlD5ckBgLzZXbsWEL?=
 =?us-ascii?Q?KHY8e5jEk922YAt2nhUViLPOmewss4gW4VCEcp/XlheZ2AQGG5nI2puq8Tkb?=
 =?us-ascii?Q?TIroCuzGDCW9urPaSe6+MDpMizsjnFhjZ1q4y9jEYyDpa0PRIzsr/QbCaC0r?=
 =?us-ascii?Q?FFcVOk6qF6xjn5cAND2896Uzlzr1lPLm6ZNKmqt9yhYSAd9nfmGCSuSOehDh?=
 =?us-ascii?Q?CZ7roYwX0zlVSjo/zjNZaYpXSwQ1DeaUeQQHb4oS/zrJKuaHkwqQ7f674P89?=
 =?us-ascii?Q?xrNtPjTSk4JL0JV9DTzPRKMXVzxgEDPtD/nTSq7kRIU8bSBvpZfxo8jisBiD?=
 =?us-ascii?Q?DgMZX7TicUUKZduOJGW2iuYOTV3K0Brs7/7odkhisliRapzTXhN0EteZXhtj?=
 =?us-ascii?Q?DXtA0JkuRPzb75tV3iB1jpWWDfz/Da275NAdr5zNjtj0MC0JZVEmXpOfKG9G?=
 =?us-ascii?Q?Ip9w5wxGcaMZIrpw7nbIzbnWmoq5nnAxhzZxU7x3gLwFlIBNOMPweAJ9TDbY?=
 =?us-ascii?Q?Tfl5H5yfXFNYRO2+kEQwsmY3N3G/Fvrwjl+pFNiEr1JfDXtgL2fdN2qr0jHT?=
 =?us-ascii?Q?li0DiEr9Bl1aTvlHXmE4bQfKV39TfEFY71yALbpk3w0yaDSNOiL0rlMIFDSE?=
 =?us-ascii?Q?2J2Q67kiF+YrzmHqu9ZR613PbdtKOsNGCyx7FFxLL2pBoQ1P/Mq4Xyrorepr?=
 =?us-ascii?Q?GCLmN7rIdLcxsklObq0j30Wo2nMxBg8mXTgwm5gu5Uv6Rg79Gi17BXaB2R5M?=
 =?us-ascii?Q?DuvWgc2eWa7Un2HYA/zmaksf7rehAGCY12UhtagHlsMeqBkGhQhz5DdZAEP6?=
 =?us-ascii?Q?9UMBC9j8xte5wfZOt/O6ShTX6JdovTzm6mWOIIwSALskAXt3B/LJAoVL1VC3?=
 =?us-ascii?Q?ygOtGW5rJ1tjqHlonBEbeiwOddWUp13afsD0c7Nr2Lm6VuPMEe6hqKgWaaJG?=
 =?us-ascii?Q?5Q=3D=3D?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: MBFguzWUNBTo2tvL0pWqNdazVv7mJZp/JxaC+cZ3XIAyMhFZlYcB9V0qWhD3nQD0YJX9aj/j6IoBynrK+8LxZQ/kZt6kM11mANFoLEyq7kW5Pdp1TkbwBCAS1GIHkwxIy5IPARast6uuTCJ9myp+bOwLSfrFtbPZRCCtQV9b1F6cAi/qMmPGE4o7nwSFzKlE1yP/z2RacRIYDTA08s2phV10Wf1Drb7qX6KASheCFvCVfNpGCel+hvtcerq0f8az2++3HnZDzjOImovJrVmNFSHh3XoXyOxCTLQeZRuCeDqozvlymhxcKqD7wYgFyL72QvQMpV2lyxaZbcqocETHBY7cgEmBEv4yRDtN8mLDX08RFTmeoIqwwgltIQS9q73mTwVMercBzlxQJ394zzYUKGh3+OPs1bodDTKOf4x+JqH7ooo+4etDmAhT6gnzEmAiV/i50QpTV1r0H5/vIOJ4CP0g1qPZ76Y7qzCvs+v+mrRxJL12S+9OLXcmDt6NugRW0KiZYPXeLmG76Uye/FpWgETT2WKHS58l+l1vtWZ8qLmdLbXfXIVTO2loeZdZ//WgZojcjHVbaTsANBnAjD/IdrxUWDNZg55SoXvXkZPP8VA=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b32731f8-dfc9-4fa7-5bfb-08dd50467bf3
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Feb 2025 18:03:01.4688 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0oMbHLl4+JkrlxlwEz68VhXJz/yq4AxKO3ZejkO4tXLOLItmdbkc+rj8NYG8aQ4K6rEMj1JonrI+xg2SLOBsog==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR10MB6267
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-18_08,2025-02-18_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 adultscore=0 spamscore=0
 mlxlogscore=999 phishscore=0 bulkscore=0 suspectscore=0 mlxscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2501170000
 definitions=main-2502180127
X-Proofpoint-GUID: eY9-euJ_wyeb0S8gV-xakcTjChkxTwlo
X-Proofpoint-ORIG-GUID: eY9-euJ_wyeb0S8gV-xakcTjChkxTwlo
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

RnJvbTogQiBIb3JuIDxiQGhvcm4udWs+CgpUaGUgZnVuY3Rpb24gaW5jbHVkZWQgYSBjYWxsIHRv
IGdydWJfc3RyY3B5KCkgd2hpY2ggY29waWVkIGRhdGEgZnJvbSBhbgplbnZpcm9ubWVudCB2YXJp
YWJsZSB0byBhIGJ1ZmZlciBhbGxvY2F0ZWQgaW4gZ3J1Yl9jbWRfbm9ybWFsKCkuIFRoZQpncnVi
X2NtZF9ub3JtYWwoKSBkaWRuJ3QgY29uc2lkZXIgdGhlIGxlbmd0aCBvZiB0aGUgZW52aXJvbm1l
bnQgdmFyaWFibGUuClNvLCB0aGUgY29weSBvcGVyYXRpb24gY291bGQgZXhjZWVkIHRoZSBhbGxv
Y2F0aW9uIGFuZCBsZWFkIHRvIGFuIE9PQgp3cml0ZS4gRml4IHRoZSBpc3N1ZSBieSByZXBsYWNp
bmcgZ3J1Yl9zdHJjcHkoKSB3aXRoIGdydWJfc3RybGNweSgpIGFuZApwYXNzIHRoZSB1bmRlcmx5
aW5nIGJ1ZmZlcnMgc2l6ZSB0byB0aGUgZ3J1Yl9uZXRfc2VhcmNoX2NvbmZpZ19maWxlKCkuCgpG
aXhlczogQ1ZFLTIwMjUtMDYyNAoKUmVwb3J0ZWQtYnk6IEIgSG9ybiA8YkBob3JuLnVrPgpTaWdu
ZWQtb2ZmLWJ5OiBCIEhvcm4gPGJAaG9ybi51az4KUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8
ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+Ci0tLQogZ3J1Yi1jb3JlL25ldC9uZXQuYyAgICAgfCA3
ICsrKystLS0KIGdydWItY29yZS9ub3JtYWwvbWFpbi5jIHwgMiArLQogaW5jbHVkZS9ncnViL25l
dC5oICAgICAgfCAyICstCiAzIGZpbGVzIGNoYW5nZWQsIDYgaW5zZXJ0aW9ucygrKSwgNSBkZWxl
dGlvbnMoLSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvbmV0L25ldC5jIGIvZ3J1Yi1jb3JlL25l
dC9uZXQuYwppbmRleCAwZTQxZTIxYTUuLjk5MzlmZjYwMSAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3Jl
L25ldC9uZXQuYworKysgYi9ncnViLWNvcmUvbmV0L25ldC5jCkBAIC0xOTQxLDE0ICsxOTQxLDE1
IEBAIGdydWJfY29uZmlnX3NlYXJjaF90aHJvdWdoIChjaGFyICpjb25maWcsIGNoYXIgKnN1ZmZp
eCwKIH0KIAogZ3J1Yl9lcnJfdAotZ3J1Yl9uZXRfc2VhcmNoX2NvbmZpZ19maWxlIChjaGFyICpj
b25maWcpCitncnViX25ldF9zZWFyY2hfY29uZmlnX2ZpbGUgKGNoYXIgKmNvbmZpZywgZ3J1Yl9z
aXplX3QgY29uZmlnX2J1Zl9sZW4pCiB7Ci0gIGdydWJfc2l6ZV90IGNvbmZpZ19sZW47CisgIGdy
dWJfc2l6ZV90IGNvbmZpZ19sZW4sIHN1ZmZpeF9sZW47CiAgIGNoYXIgKnN1ZmZpeDsKIAogICBj
b25maWdfbGVuID0gZ3J1Yl9zdHJsZW4gKGNvbmZpZyk7CiAgIGNvbmZpZ1tjb25maWdfbGVuXSA9
ICctJzsKICAgc3VmZml4ID0gY29uZmlnICsgY29uZmlnX2xlbiArIDE7CisgIHN1ZmZpeF9sZW4g
PSBjb25maWdfYnVmX2xlbiAtIChjb25maWdfbGVuICsgMSk7CiAKICAgc3RydWN0IGdydWJfbmV0
X25ldHdvcmtfbGV2ZWxfaW50ZXJmYWNlICppbmY7CiAgIEZPUl9ORVRfTkVUV09SS19MRVZFTF9J
TlRFUkZBQ0VTIChpbmYpCkBAIC0xOTc0LDcgKzE5NzUsNyBAQCBncnViX25ldF9zZWFyY2hfY29u
ZmlnX2ZpbGUgKGNoYXIgKmNvbmZpZykKIAogICAgICAgaWYgKGNsaWVudF91dWlkKQogICAgICAg
ICB7Ci0gICAgICAgICAgZ3J1Yl9zdHJjcHkgKHN1ZmZpeCwgY2xpZW50X3V1aWQpOworICAgICAg
ICAgIGdydWJfc3RybGNweSAoc3VmZml4LCBjbGllbnRfdXVpZCwgc3VmZml4X2xlbik7CiAgICAg
ICAgICAgaWYgKGdydWJfY29uZmlnX3NlYXJjaF90aHJvdWdoIChjb25maWcsIHN1ZmZpeCwgMSwg
MCkgPT0gMCkKICAgICAgICAgICAgIHJldHVybiBHUlVCX0VSUl9OT05FOwogICAgICAgICB9CmRp
ZmYgLS1naXQgYS9ncnViLWNvcmUvbm9ybWFsL21haW4uYyBiL2dydWItY29yZS9ub3JtYWwvbWFp
bi5jCmluZGV4IDkwODc5ZGMyMS4uODM4ZjU3ZmE1IDEwMDY0NAotLS0gYS9ncnViLWNvcmUvbm9y
bWFsL21haW4uYworKysgYi9ncnViLWNvcmUvbm9ybWFsL21haW4uYwpAQCAtMzQ0LDcgKzM0NCw3
IEBAIGdydWJfY21kX25vcm1hbCAoc3RydWN0IGdydWJfY29tbWFuZCAqY21kIF9fYXR0cmlidXRl
X18gKCh1bnVzZWQpKSwKIAogICAgICAgICAgIGlmIChncnViX3N0cm5jbXAgKHByZWZpeCArIDEs
ICJ0ZnRwIiwgc2l6ZW9mICgidGZ0cCIpIC0gMSkgPT0gMCAmJgogICAgICAgICAgICAgICAhZGlz
YWJsZV9uZXRfc2VhcmNoKQotICAgICAgICAgICAgZ3J1Yl9uZXRfc2VhcmNoX2NvbmZpZ19maWxl
IChjb25maWcpOworICAgICAgICAgICAgZ3J1Yl9uZXRfc2VhcmNoX2NvbmZpZ19maWxlIChjb25m
aWcsIGNvbmZpZ19sZW4pOwogCiAJICBncnViX2VudGVyX25vcm1hbF9tb2RlIChjb25maWcpOwog
CSAgZ3J1Yl9mcmVlIChjb25maWcpOwpkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnViL25ldC5oIGIv
aW5jbHVkZS9ncnViL25ldC5oCmluZGV4IDIyOGQwNDk2My4uNThhNGY4M2ZjIDEwMDY0NAotLS0g
YS9pbmNsdWRlL2dydWIvbmV0LmgKKysrIGIvaW5jbHVkZS9ncnViL25ldC5oCkBAIC01NzAsNyAr
NTcwLDcgQEAgdm9pZAogZ3J1Yl9uZXRfcmVtb3ZlX2Ruc19zZXJ2ZXIgKGNvbnN0IHN0cnVjdCBn
cnViX25ldF9uZXR3b3JrX2xldmVsX2FkZHJlc3MgKnMpOwogCiBncnViX2Vycl90Ci1ncnViX25l
dF9zZWFyY2hfY29uZmlnX2ZpbGUgKGNoYXIgKmNvbmZpZyk7CitncnViX25ldF9zZWFyY2hfY29u
ZmlnX2ZpbGUgKGNoYXIgKmNvbmZpZywgZ3J1Yl9zaXplX3QgY29uZmlnX2J1Zl9sZW4pOwogCiBl
eHRlcm4gY2hhciAqZ3J1Yl9uZXRfZGVmYXVsdF9zZXJ2ZXI7CiAKLS0gCjIuMTEuMAoKCl9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFp
bGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1h
bi9saXN0aW5mby9ncnViLWRldmVsCg==
