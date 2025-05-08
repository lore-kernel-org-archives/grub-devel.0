Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 423AEC3ABC6
	for <grub-devel@archiver.kernel.org>; Thu,  8 May 2025 17:03:25 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uD4eG-0001mW-QI; Thu, 08 May 2025 13:03:06 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uD4dq-0001NM-Jq
 for grub-devel@gnu.org; Thu, 08 May 2025 13:02:40 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uD4dm-0004EA-Jn
 for grub-devel@gnu.org; Thu, 08 May 2025 13:02:37 -0400
Received: from pps.filterd (m0333521.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 548GlWS2020688;
 Thu, 8 May 2025 17:02:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:message-id:mime-version:subject:to; s=
 corp-2025-04-25; bh=zwJzm9VEGwEeioQbHh1RHKIPkDLMKkZQJJ+xdPoeXX4=; b=
 kWiaNf5s2Ok6W5IxmQCgIxHtFvFWwpfMWndrkiOfoWDPO1m+qnzx+O0at5pwshNi
 jpsvfPthckxiF8Uq0GF4Lxd8gwjdQ2l/soAAOGZQpQ5W5uNFinuQmR9F2yVtZ/W/
 AD0UTYu0ejVLVOnKPqyAZuhZnuXzQzl3bDJh4dfPqonE2+APV8dYHkGanVcPQpZL
 S41VxjF39gWvATHIBHvAVLh6iLH3gTVbR8quDvsYn//0Ivdk6ga5O7NBbTuaABZQ
 1E0ALqoZsbbZnuDAhsNsfVELlcNJAfHlo1KvMRBMZTBbiI+jZvrepn1LGBZNEGr0
 jEHz/cYaRbT/XllVhwokuw==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 46h0eh00x5-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 08 May 2025 17:02:26 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 548Fhu3O007327; Thu, 8 May 2025 17:02:25 GMT
Received: from ch5pr02cu005.outbound.protection.outlook.com
 (mail-northcentralusazlp17012052.outbound.protection.outlook.com
 [40.93.20.52])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 46fmsahjrc-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 08 May 2025 17:02:25 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tstr1PTQbOCpS1RrlxEM5AjXkzxzenFFL/8H1014zZiBrn+7mtQe7mjf8axMEQLXHEPNWSwd1JsQHuvBgYbsNA+dJwOyphbNi/+j69E/wJfs6lnydjROR238aM0CKRsIUt6xFfyquevj5uxC/2YXxrIlpIRos5Fohu98ke5rhPHiVDfHGHcyvMbItDOmK/6ahVJrIlRqLHujv3RxK3v2B/B8yn6cw7tD1226JJLmTKd7ju5ImdiOfwqw7RqwSUL5OSYpvEX0imcKsFufffCdz0WpJPd0IN8ObzSCDEneo/Qfb7JB5/9Yx9naYWX455EnUjI6Ui7qqxsjfYs8ym1KNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zwJzm9VEGwEeioQbHh1RHKIPkDLMKkZQJJ+xdPoeXX4=;
 b=y3Yo3lL5IllgVv7qrIed/8qA53aeQfwhtWxI/PSpAZXHXAcOFqUg00Zehg+iAZonaoE42HOklMtC3taEl2VsH1IQ4j910nZ2Z1DeLhlVTTt+fjvfO91HFxp7gCZAxvihECXCXNhPbTUQew+gbrDyPeO+v+5BKNhU2ezG87qgz3BJ6zunucCRhBHFlF4J4IP/pkPjox8HPfHqlbQ7XgGsNmv8TX0GyYY3lFx9mekZ7G3YG10UrfpQ9EWUGp68RPOGCip1xLf1kFtWKsDpuq6hGb7Xz4lv3cLlPVtdmtP3JYdcooReXefvmJSlZCZEX1w0kkB17gahb1Ft3ppY5nybRw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zwJzm9VEGwEeioQbHh1RHKIPkDLMKkZQJJ+xdPoeXX4=;
 b=rfMgjEPpespfSQRRnZzTYVYHBLCwrhzaHw8ZWMZczdbo8FXQTicZ1yHo+1fAT7zMntiH2lGTBWA37nXE6TfFy1KOvwBqjz9rgvrAYWWbCfkH29hXp53NrXaRO5ac1W2CnPff5Sn3C7vrelh5yXmjjsZuEQm/OzVDyRTHtc8Xp9A=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by SA6PR10MB8160.namprd10.prod.outlook.com (2603:10b6:806:43f::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8722.21; Thu, 8 May
 2025 17:02:21 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b%5]) with mapi id 15.20.8722.018; Thu, 8 May 2025
 17:02:21 +0000
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 00/08] GRUB2 vulnerabilities - 2025/05/08
Date: Thu,  8 May 2025 19:02:06 +0200
Message-Id: <20250508170214.26577-1-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
X-ClientProxiedBy: FR5P281CA0043.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:f3::14) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|SA6PR10MB8160:EE_
X-MS-Office365-Filtering-Correlation-Id: a252b50e-bbff-43a0-bd64-08dd8e521921
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|376014|1800799024;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?D1XXdyOXTFzQlQM803IXxh8v+90Vd7288o7nPtXJ4Eayba62zGw2rH3o6nne?=
 =?us-ascii?Q?6Kqb67klXOqYO+DGXtBfysMcZAyE0oxVMItgt8PV/Ab1k3qzKB9Ngd9cAj7x?=
 =?us-ascii?Q?TigkaP9LAIDO/XK68xnynuEIpBP/Y8Ds7z+uqlYpJENItnLeOgNZ1Kh5AmXK?=
 =?us-ascii?Q?GTwLqOIGWK9jpkxfdHTviTA9Eb12GlaPHHNHRkSMDvtd9RYH64KBbAChTQKQ?=
 =?us-ascii?Q?KxQxJiZFtMHt3RQkMw4qa4GGtR13+gbyt5AeWEcqg7IW4LHWDE7rRrep7dea?=
 =?us-ascii?Q?mvn1+VjivMsCTwc5EICnc/E27ITx7OZ/CbWxCWrx9/oJLk8mPL7JJKHfo76m?=
 =?us-ascii?Q?qbRCzTBuQF2hreBPt0e7EUOgqiwBRrhV3WewRb1MXGLQKWNvSEQeHH0kNgRH?=
 =?us-ascii?Q?get2Vd6ojUGqDdmZPLwFaL2DKn2KPKc97zIZBA5cFR00Ak+5LKbhADnNUW8r?=
 =?us-ascii?Q?3OwwUVQGBUSz59RZGST9hzRJr5J5V5f6iwKeURyJbgAqcWrE8htHiTDmvqYO?=
 =?us-ascii?Q?zOY4wQAjCj6biFx/eSjIi88gxw5OefGv09UC/o6BwV1V5nhpRuq7W0ynLkuM?=
 =?us-ascii?Q?O1RWqDM+u3hspuAq+Rj6yNTHb6x6UPv5heapD7wdVVk5YYwDHzecDVQL6sY4?=
 =?us-ascii?Q?nWM0GuKu+d7e1KU6CdDunCXFkcHamtJEn5eY3cgUe1ftAWxDvbKm6l+p5IQG?=
 =?us-ascii?Q?0PRfQX6cVX4T18iop0hYsXviuSy/SU2MMWxqKO4sCgI17IrIvObLWcMkSduy?=
 =?us-ascii?Q?+X1O2lXUQfiAgfIYcRTSZdB9SHpyxkaOvtmHxnPPSldOqcBHQdbIqfADmwmi?=
 =?us-ascii?Q?omcaL6T5BwBoW6/+n6PzVB9eSKtIxDbK1L4NOxuKpeqwQYOSRf4PaO/bdwW/?=
 =?us-ascii?Q?iaxDQ1yWfQOT3nYSYwxr8GNgMMEWRDif1U3Isj26BoohMoWVyfbBSfnx3xTA?=
 =?us-ascii?Q?FeTpCnd8InhfMpe5VhD2NrOW047Zm9jmDHqESSoffgxbmI9tcBThjgYayrWf?=
 =?us-ascii?Q?1uMC3t7wI8pa0ZnjKTClelj3u97SBgqWSgT98oiMSEzX/MIfu0dNdc9t1qsp?=
 =?us-ascii?Q?r2dzM0ZLSf4VVLB4Z5rUa7Npy5+A94jBN/wZ1/RFrrJcUbRBDyLR5KYX3h6K?=
 =?us-ascii?Q?Eu9lI4msQL0d3orYwiOV8wNMRvGekk1DpWjjoG3b8+MiEVTJgGkRoCuJqZCF?=
 =?us-ascii?Q?BsbONdd5M++FpdO26t/LIb9wxXiWeSy49+YQzkl+Ytcg3Tj+3KHaR1DUgn7Z?=
 =?us-ascii?Q?1XFsnUEQxWuoE0Ri7dTdskqvIOS253sFq0OVZDpEyZFFtZGeXI5gkZ44ePq9?=
 =?us-ascii?Q?v2X+Wxn4YFij8+Sy3jrdYMAdtL0eCRqVaFHScOK1coc7QravZT2kZEHJNc7m?=
 =?us-ascii?Q?WLwy/FO8+gn2Zr7d0zIgq2t5sml1FQEzizX7xJORBmgUnvpP7d+xk+YhcTmk?=
 =?us-ascii?Q?N9vw9vB5YCI=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?HkdgbjSDIdzRcZW43MbkYE1sxHwsdE5L4JdyunJWrKtGnaZAw+i9cYF4cbVZ?=
 =?us-ascii?Q?QkapYZzdFvgK1S5kF4LpsC9eAPlorKM2Ww6+h7csodxn2d2HAPZl4W6qwO/A?=
 =?us-ascii?Q?BHdC4EI1lNs5umBHjczADeSBDx0eT+da09SRy8QKA5JclGc79Bz8inXnUvow?=
 =?us-ascii?Q?0LqTuLA4fMEoMl+7YlmXhLNwf+awbHR2l71QvbF0Cnou9TsHZaurCgVhF9JJ?=
 =?us-ascii?Q?9RTW2TA+HZ1WK7niRfkzkhUEFq5XMmczgWkOcQndqIMGDd8EqMCkf/77ZA4p?=
 =?us-ascii?Q?8u5xaNvHKzA6CDmBZdxhtnkx/nuKeNuN2sPbLMonPqFNoP+w7HQXpmw42VrB?=
 =?us-ascii?Q?91i9ech0yn1hw5dIODMVuK7KWvH3v3EEgBA5fc2j7luOxFYmFDTlBJIVTK6t?=
 =?us-ascii?Q?cF1+iXvFNLaOKTxASrUm+Tps5pzov22JL5ngLfaduKDoEOWs9beDE1qzVGOa?=
 =?us-ascii?Q?puKLFe7B5Cjg54ZbGSHWT9C+UtpDOUm/+lvDiFLveOK4c/9wvX0ELXi5EKD5?=
 =?us-ascii?Q?KJNFhtF1A9qBcmBvKIsl2bDwBcPrYUr/2FwswlAtqOWFYYyll6bwU9CT8ZWR?=
 =?us-ascii?Q?i3o8V3kXaTSrTTfRpUk+NocSFBnFYb8JPYpXmkCTkOtWe1cHrR57P1DI3hgS?=
 =?us-ascii?Q?M/0YLkpGs43LBjbjWV6c5mfk15Syb0sEFibqhHYvoO48rCXt1NQVmQoFe9yg?=
 =?us-ascii?Q?bpb0MftlYhQh3jQ0UEuvbYoGBl862evfa8b06P/xTeq/txpvF8+UE7Qy2nBE?=
 =?us-ascii?Q?1A5QvsFpjVhU3XOCamtYBOQRJ0atX9SCes/wJFGfn73LJI8c6S3yOxYhyqmS?=
 =?us-ascii?Q?zes6++R5/TThchMNwqF2u0VYXXH3Q7OyfgW8gWxsrF4IBfgJAbQRT9PVcCtU?=
 =?us-ascii?Q?ssTQnBsL0Uy4xdkr1VH2mnSf+zzdLzVrAFtx8nAQlmM4GweXh9dMYZg787rr?=
 =?us-ascii?Q?qqcLMM/hW4IqY3z0rRzrsTD+IVqSlw/XLMFDEDW8bzlf2B3EIc5mh2zFEnhs?=
 =?us-ascii?Q?5uylnFLftTPJBWJIEtcqysm/yFlBFsubSO9D1fkQsnbiouwILa0/W6J8aEow?=
 =?us-ascii?Q?dH+vRwXNP9p7Z9js2LHlwhpg+JCfOzDSGsCYr6eCNHq7hm6Enk5mfi0HjS1C?=
 =?us-ascii?Q?COyk9D83avG4b6UIoGKcrkIXJ7DMe/ML+Y88k9Bu+SXCVPw44R9R9x69FqzS?=
 =?us-ascii?Q?Cds3ckX52BC8zSC1qi1dG+E2YDjsVgcDDuqq2Fv4Stt8Qvc21FDSsrG4LpRr?=
 =?us-ascii?Q?Q1gnJSjUs+MM1RFSVwMhvgVAzQ0YOJtekc1B/KWuyeJ8YVRhaGFLWhGuK/SU?=
 =?us-ascii?Q?H0oJllIBl9RM4vvXlso6/oQ+uFsDTNlgqisbW/w+eOFJM8Ch6Dkm+7+kBtj2?=
 =?us-ascii?Q?JTL6spZXXISEcuXPsVaESoOfQntwxxY8P/mWoIlSBPiPJxO6U+x/cJUUt/G+?=
 =?us-ascii?Q?nPBnCtL8uHRovAjL+3fL3n0+Mm0BSSSvqeq4cEvEbW6Me+g8GWnbrzxW2ZD+?=
 =?us-ascii?Q?JuyJ4n3QMZmcABFeMs5jCpTSe4TmjTPNYx0sjemT2jxEzKWNfc2f8nJGGdeL?=
 =?us-ascii?Q?HkwRqSxKsLffkatIt6xmkHzrNOiRbNHSm8xCa8/v?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: 3pjcePJ9PIBH9FAy9IL8xBED3rdTfRAXJblspVBfbjR+Dn+Ggy1GAkK6T5SHopGEZ/I6BYAISwmLrTh8o/euMnLfLNG1x+JvVHCBXd3QyBpJbR7bJJ0NAk47RRXgGecrGZUDVBn2s+QcyShLE6PUjZgDKgt0BAIeizj5IJrcaN6SPdwGjEEjUO26m6N2WeTkECpHco0yWssOamZfe+FAYRQ8LizUx111+NStioIKAqSj+R5qJPYMzBwKBhj84jn9FdZdaeQhZ0csDR81svx0l2Xjnjjrhc9+PpaCNX6OMH/qojXhLrR45fr9oaw2Vr2s1/un64f4emZY5O5AHBlqVjgT0c7wuQqppI4mv6CHQEnjwFI4RQlm330dQjP/KYZB06NWbN3j/0rHgtjtSBtLaw4v9IJ94vx9eyoFd6NkpG8ZT/pfX6tGD6fdJsjkioCnXiKLOLr5UrfB6xkjKtcIV1n4zFP1yAI0mEIIh+g0arvjxl4BYa34mVLASTNZIogg1m2eB4ntSCsIDfdPuRfMAvEgVHfI/GWcIHyE+Q05kt2JJrvv5j/nt3BWI+jIPa1CgWR9xJcSJHvRXoFYJLZU/XAyvXBoFe4sFMVUbylM1l4=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a252b50e-bbff-43a0-bd64-08dd8e521921
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 May 2025 17:02:21.7556 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xcY60XjgCkel+DC5SU26ALwytoM7iFVsasLj8BZWH+cJLq3+X1TwDnuSk6QGAUT5ODcFx+6capbr/+B0F/rq2Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA6PR10MB8160
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.0.736,FMLib:17.12.80.40
 definitions=2025-05-08_05,2025-05-08_02,2025-02-21_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 mlxscore=0 spamscore=0
 mlxlogscore=999 malwarescore=0 suspectscore=0 phishscore=0 adultscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2504070000
 definitions=main-2505080149
X-Proofpoint-ORIG-GUID: ZtVRBvPGsViv0H56tud9L8rU5CPegymt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNTA4MDE0OSBTYWx0ZWRfXxd/A29vJJQfq
 baVq68hDTd9Efd86j+jGf/CPGrE9Mgg2wZxCw8XtEc3HTOh2pigWVtdOlyWWD9C3TApPlLbLO63
 Nk1ybytnmOJdo7AEWdx//Q65et/vcXRjCNDAgr7aESBhzO8sleSwVy+5pfaXI/+upUiE5dBj/WL
 epW/IB+8qFQo7/4QVuWS89qk5bP1jkiSvBBSg+9Epgn1Nv4sLMsFnRO2aUK+KkdmR2Cgjs7PLtY
 AC2mljCQ34gwVufEIcAN50lJ28doKa2SkzsfWxtj07KBQvV7YhYlXX2Tju/v43MLYj5ch3xR+7F
 X9sq0NGuxD5GYGrFqkuQ33Vt3pp57B9tDfPk4G/Ste8CXRRSYRJtfOsL1aeMHmtioeM851AKHd7
 VGM7Qyqz1Kc6C8cv5p+qS9AEurVwfqLTJXciTsDs5joW9Qk77IzYv3m7K9Az/HAGtj5RlafR
X-Proofpoint-GUID: ZtVRBvPGsViv0H56tud9L8rU5CPegymt
X-Authority-Analysis: v=2.4 cv=GdQXnRXL c=1 sm=1 tr=0 ts=681ce3a2 b=1 cx=c_pps
 a=e1sVV491RgrpLwSTMOnk8w==:117 a=e1sVV491RgrpLwSTMOnk8w==:17
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=wKuvFiaSGQ0qltdbU6+NXLB8nM8=:19
 a=Ol13hO9ccFRV9qXi2t6ftBPywas=:19
 a=xqWC_Br6kY4A:10 a=dt9VzEwgFbYA:10 a=GoEa3M9JfhUA:10 a=NEAV23lmAAAA:8
 a=mDV3o1hIAAAA:8 a=3QmQaIoZVU84x_1sk4cA:9 cc=ntf awl=host:14694
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>, dfirblog@gmail.com,
 eworm@archlinux.org, glin@suse.com, mbenatto@redhat.com, mchang@suse.com,
 meissner@suse.com, tpowa@archlinux.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SGkgYWxsLAoKVGhpcyBwYXRjaCBzZXQgY29udGFpbnMgYSBidW5kbGUgb2YgZml4ZXMgZm9yIHZh
cmlvdXMgc2VjdXJpdHkgZmxhd3MKZGlzY292ZXJlZCwgYXMgcGFydCBvZiBhIHByby1hY3RpdmUg
aGFyZGVuaW5nIGVmZm9ydCwgaW4gdGhlIEdSVUIyIGNvZGUKcmVjZW50bHkuIFRoZSBtb3N0IHNl
dmVyZSBvbmUsIGkuZS4gcG90ZW50aWFsbHkgZXhwbG9pdGFibGUsIGhhcyBDVkUKYXNzaWduZWQg
YW5kIGlzIGxpc3RlZCBhdCB0aGUgZW5kIG9mIHRoaXMgZW1haWwuCgpEZXRhaWxzIG9mIGV4YWN0
bHkgd2hhdCBuZWVkcyB1cGRhdGluZyB3aWxsIGJlIHByb3ZpZGVkIGJ5IHRoZSByZXNwZWN0aXZl
CmRpc3Ryb3MgYW5kIHZlbmRvcnMgd2hlbiB1cGRhdGVzIGJlY29tZSBhdmFpbGFibGUuCgpGdWxs
IG1pdGlnYXRpb24gYWdhaW5zdCBDVkUgd2lsbCByZXF1aXJlIHVwZGF0ZWQgc2hpbSB3aXRoIGxh
dGVzdCBTQkFUCihTZWN1cmUgQm9vdCBBZHZhbmNlZCBUYXJnZXRpbmcpIFsxXSBkYXRhIHByb3Zp
ZGVkIGJ5IGRpc3Ryb3MgYW5kIHZlbmRvcnMuClRoaXMgdGltZSBVRUZJIHJldm9jYXRpb24gbGlz
dCAoZGJ4KSB3aWxsIG5vdCBiZSB1c2VkIGFuZCByZXZvY2F0aW9uIG9mIGJyb2tlbgphcnRpZmFj
dHMgd2lsbCBiZSBkb25lIHdpdGggU0JBVCBvbmx5LiBGb3IgaW5mb3JtYXRpb24gb24gaG93IHRv
IGFwcGx5IHRoZQpsYXRlc3QgU0JBVCByZXZvY2F0aW9ucywgcGxlYXNlIHNlZSBtb2t1dGlsKDEp
LiBWZW5kb3Igc2hpbXMgbWF5IGV4cGxpY2l0bHkKcGVybWl0IGtub3duIG9sZGVyIGJvb3QgYXJ0
aWZhY3RzIHRvIGJvb3QuCgpVcGRhdGVkIEdSVUIyLCBzaGltIGFuZCBvdGhlciBib290IGFydGlm
YWN0cyBmcm9tIGFsbCB0aGUgYWZmZWN0ZWQgdmVuZG9ycyB3aWxsCmJlIG1hZGUgYXZhaWxhYmxl
IHdoZW4gdGhlIGVtYmFyZ28gbGlmdHMgb3Igc29tZSB0aW1lIHRoZXJlYWZ0ZXIuCgpJIGFtIHBv
c3RpbmcgYWxsIHRoZSBHUlVCMiB1cHN0cmVhbSBwYXRjaGVzIHdoaWNoIGZpeCBhbGwgc2VjdXJp
dHkgYnVncyBmb3VuZAphbmQgcmVwb3J0ZWQgdXAgdW50aWwgbm93LiBBZmZlY3RlZCBMaW51eCBk
aXN0cm9zIGNhcnJ5IG9yIHdpbGwgY2Fycnkgc29vbiBvbmUKZm9ybSBvciBhbm90aGVyIG9mIHRo
ZXNlIHBhdGNoZXMuIE5vdyBhbGwgdGhlIEdSVUIyIHVwc3RyZWFtIHBhdGNoZXMgYXJlIGluCnRo
ZSBHUlVCMiBnaXQgcmVwb3NpdG9yeSBbMl0gdG9vLgoKSSB3b3VsZCBsaWtlIHRvIHRoYW5rIE1h
eGltIFN1aGFub3YgZm9yIHJlc3BvbnNpYmxlIGRpc2Nsb3N1cmUgYW5kIHByZXBhcmF0aW9uCm9m
IHBhdGNoZXMgbmVlZGVkIHRvIGZpeCBrbm93biBpc3N1ZXMuIE1pY2hhZWwgQ2hhbmcgaGFzIGJl
ZW4gaGVscGluZyB3aXRoCmZpeGluZyBhbmQgdGVzdGluZyB0aGUgcGF0Y2hlcy4gVGhhbmsgeW91
IQoKRGFuaWVsCgpbMV0gaHR0cHM6Ly9naXRodWIuY29tL3JoYm9vdC9zaGltL2Jsb2IvbWFpbi9T
QkFULm1kCiAgICBodHRwczovL2dpdGh1Yi5jb20vcmhib290L3NoaW0vYmxvYi9tYWluL0RlbGl2
ZXJpbmdfU2JhdF9SZXZvY2F0aW9ucy5tZAoKWzJdIGh0dHBzOi8vZ2l0LnNhdmFubmFoLmdudS5v
cmcvZ2l0d2ViLz9wPWdydWIuZ2l0CiAgICBodHRwczovL2dpdC5zYXZhbm5haC5nbnUub3JnL2dp
dC9ncnViLmdpdAoKKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioq
KioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKgoKQ1ZFLTIwMjUtNDM4MjogR1JVQiBh
bGxvd3MgYWNjZXNzIHRvIGVuY3J5cHRlZCBkZXZpY2UgdGhyb3VnaCBDTEkgb25jZSByb290IGRl
dmljZSBpcyB1bmxvY2tlZCB2aWEgVFBNCkNWU1M6My4xL0FWOlAvQUM6TC9QUjpML1VJOk4vUzpV
L0M6SC9JOkgvQTpOIC0gNS45CgpBIGZsYXcgd2FzIGZvdW5kIGluIHN5c3RlbXMgdXRpbGl6aW5n
IExVS1MtZW5jcnlwdGVkIGRpc2tzIHdpdGggR1JVQiBjb25maWd1cmVkCmZvciBUUE0tYmFzZWQg
YXV0by1kZWNyeXB0aW9uLiBXaGVuIEdSVUIgaXMgc2V0IHRvIGF1dG9tYXRpY2FsbHkgZGVjcnlw
dCBkaXNrcwp1c2luZyBrZXlzIHN0b3JlZCBpbiB0aGUgVFBNLCBpdCByZWFkcyB0aGUgZGVjcnlw
dGlvbiBrZXkgaW50byBzeXN0ZW0gbWVtb3J5LgpJZiBhbiBhdHRhY2tlciB3aXRoIHBoeXNpY2Fs
IGFjY2VzcyBjYW4gY29ycnVwdCB0aGUgdW5kZXJseWluZyBmaWxlc3lzdGVtCnN1cGVyYmxvY2ss
IEdSVUIgd2lsbCBmYWlsIHRvIGxvY2F0ZSBhIHZhbGlkIGZpbGVzeXN0ZW0gYW5kIGVudGVyIHJl
c2N1ZSBtb2RlLgpBdCB0aGlzIHBvaW50LCB0aGUgZGlzayBpcyBhbHJlYWR5IGRlY3J5cHRlZCwg
YW5kIHRoZSBkZWNyeXB0aW9uIGtleSByZW1haW5zCmxvYWRlZCBpbiBzeXN0ZW0gbWVtb3J5LiBU
aGlzIHNjZW5hcmlvIG1heSBhbGxvdyBhbiBhdHRhY2tlciB3aXRoIHBoeXNpY2FsCmFjY2VzcyB0
byBhY2Nlc3MgdGhlIHVuZW5jcnlwdGVkIGRhdGEgd2l0aG91dCBhbnkgZnVydGhlciBhdXRoZW50
aWNhdGlvbiwKdGhlcmVieSBjb21wcm9taXNpbmcgZGF0YSBjb25maWRlbnRpYWxpdHkuIEZ1cnRo
ZXJtb3JlLCB0aGUgYWJpbGl0eSB0byBmb3JjZQp0aGlzIHN0YXRlIHRocm91Z2ggZmlsZXN5c3Rl
bSBjb3JydXB0aW9uIGFsc28gcHJlc2VudHMgYSBkYXRhIGludGVncml0eSBjb25jZXJuLgoKUmVw
b3J0ZWQtYnk6IE1heGltIFN1aGFub3YKCioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioq
KioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioKCiBkb2NzL2dy
dWIudGV4aSAgICAgICAgICAgICAgICAgICB8IDMyICsrKysrKysrKysrKysrKysrKysrKysrKysr
KysrKystCiBncnViLWNvcmUvY29tbWFuZHMvbWluaWNtZC5jICAgICB8IDExICsrKysrKysrKysr
CiBncnViLWNvcmUvY29tbWFuZHMvc2VhcmNoLmMgICAgICB8IDU1ICsrKysrKysrKysrKysrKysr
KysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysKIGdydWItY29yZS9jb21tYW5k
cy9zZWFyY2hfd3JhcC5jIHwgIDcgKysrKysrLQogZ3J1Yi1jb3JlL2Rpc2svY3J5cHRvZGlzay5j
ICAgICAgfCAyOSArKysrKysrKysrKysrKysrKysrKysrKysrKysrKwogZ3J1Yi1jb3JlL2Rpc2sv
ZGlza2ZpbHRlci5jICAgICAgfCA4OCArKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysr
KysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrCiBn
cnViLWNvcmUva2Vybi9yZXNjdWVfcmVhZGVyLmMgICB8ICAyICstCiBncnViLWNvcmUvbm9ybWFs
L21haW4uYyAgICAgICAgICB8ICAzICsrLQogaW5jbHVkZS9ncnViL2NyeXB0b2Rpc2suaCAgICAg
ICAgfCAgMSArCiBpbmNsdWRlL2dydWIvc2VhcmNoLmggICAgICAgICAgICB8ICA3ICsrKystLS0K
IDEwIGZpbGVzIGNoYW5nZWQsIDIyOCBpbnNlcnRpb25zKCspLCA3IGRlbGV0aW9ucygtKQoKTWF4
aW0gU3VoYW5vdiAoNyk6CiAgICAgIGtlcm4vcmVzY3VlX3JlYWRlcjogQmxvY2sgdGhlIHJlc2N1
ZSBtb2RlIHVudGlsIHRoZSBDTEkgYXV0aGVudGljYXRpb24KICAgICAgY29tbWFuZHMvc2VhcmNo
OiBJbnRyb2R1Y2UgdGhlIC0tY3J5cHRvZGlzay1vbmx5IGFyZ3VtZW50CiAgICAgIGRpc2svZGlz
a2ZpbHRlcjogSW50cm9kdWNlIHRoZSAiY3J5cHRvY2hlY2siIGNvbW1hbmQKICAgICAgY29tbWFu
ZHMvc2VhcmNoOiBBZGQgdGhlIGRpc2tmaWx0ZXIgc3VwcG9ydAogICAgICBkb2NzOiBEb2N1bWVu
dCBhdmFpbGFibGUgY3J5cHRvIGRpc2tzIGNoZWNrcwogICAgICBkaXNrL2NyeXB0b2Rpc2s6IEFk
ZCB0aGUgImVyYXNlIHNlY3JldHMiIGZ1bmN0aW9uCiAgICAgIGRpc2svY3J5cHRvZGlzazogV2lw
ZSB0aGUgcGFzc3BocmFzZSBmcm9tIG1lbW9yeQoKTWljaGFlbCBDaGFuZyAoMSk6CiAgICAgIGNy
eXB0b2NoZWNrOiBBZGQgLS1xdWlldCBvcHRpb24KCgpfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVs
QGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZl
bAo=
