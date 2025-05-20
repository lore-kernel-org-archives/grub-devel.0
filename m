Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6F8B0C3DA6D
	for <grub-devel@archiver.kernel.org>; Tue, 20 May 2025 13:46:30 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uHNIO-00078M-Jh; Tue, 20 May 2025 09:46:16 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uHNIM-00078D-8S
 for grub-devel@gnu.org; Tue, 20 May 2025 09:46:14 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uHNIK-0003Jx-Dp
 for grub-devel@gnu.org; Tue, 20 May 2025 09:46:14 -0400
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 54KCtv5W014416;
 Tue, 20 May 2025 13:46:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2025-04-25; bh=QSsFdSZb8iDDh+yBiB
 kSzKP1WNd9Si0AYg8lGDVI0e4=; b=O+FpT4Gt/Y8Lxp+v334fjPI9ph0u7VtUET
 li1lI+6mEEZeh39EtmLFhmi9TlDr8/wGvIwc0Tn+h58PACIN2XfUCUpijtB4S3oc
 DuFrfyB83Ri2AP1XZQ8lEAK8qFPtXr4eRrOEUUTE2rK8cEFO1NvoPA8kXibSxPyp
 iunCK1DxWliddrS+UJjzSVXz278rLR78jHNthlYa4wGoCHvRB9atr5sUwHDiur/f
 XhG842MAhX6xHmxTmgg2Nk0iiXjPrj+rkZ6tAZmeNIjtkdGMsc2xeSdwYLugPNJB
 VLHWKo6kf9ss4KzTPB71vwOzdypcTpTeF3d67E/MfqTejYE+H8DQ==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 46rdny9c82-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 20 May 2025 13:46:07 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 54KCN3Qb015663; Tue, 20 May 2025 13:46:06 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2042.outbound.protection.outlook.com [104.47.55.42])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 46pgw7seys-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 20 May 2025 13:46:06 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EakUrDqvhmWVejckSgqBxe3vloIflUJKvLntv6137lcgjmCMsAb20FzMcpqQjb0ibXvWbnZzMGThr3PuCmi5/bp3OOLEkTnA2ghnfz2k7rZdfcIFyMG1+NTEl6yuviXkzce7EtQOe92XobpzdxgHtwbDRaRq/s00q3xb0pnvUfU/H/L97DCpbNRz5/r6dmOwmEl8reqfONYWun+fMROVGOT/K7teeNlHzZKzfxKDFy07ZsZZlFUPpQaxIn5hQ248jkQTE8qYHtc7Ge28CaPlxUY2YGs7Au3yK7RuK3VjGthx0jDymtPQp1o4JuyvG0DmF7+hUipYUMwbcSXNs8/Y0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QSsFdSZb8iDDh+yBiBkSzKP1WNd9Si0AYg8lGDVI0e4=;
 b=ukN+msHgGDGP380Z1uWz+iNZL4FVuuB/MflFGkOZ2MynkUENJH9yovItDxcq4ZX2UbNyoQ3ds6YmYOs6E4z+CDRrDqgJh9r01/4iLlG1oFL4KjoBMDac6ZWMplKCh8YtR1+ASxLDlXbCn1/Y+plIgRKH/+B+CDEeTd0I6bhhy4JqFVwvjMHwb2BvNrPX/WhzsddaDkosE6KocliunDK3FZKgI8J0TGJhslbyhSnlGum7nOfSRJaubU8dt9Axm6XPIrpKjs0OGfrHL6GpDM+h85nqN8TewW/pB7sjqZfZ98TM4TwZRJLwFwu/Oa74mZkuAXPkfe7Hiap1zvv42GMAdw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QSsFdSZb8iDDh+yBiBkSzKP1WNd9Si0AYg8lGDVI0e4=;
 b=BgYVIRJ7EIDjBVhLT8fPucmvFVTX/rjb89ywt4XNa3dZy207E0G+qn5OTQXH5f8lUJgcN1sJWLcFlJz/ixIrZ81fVN7uK8NVI1a5VTppq44lc4h9lvFtnXeDUyFCUt9sV3Ou6ZKRP0zpwJBskvqvohVBy7PuN8pXvhb9DPkt7YY=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by CH0PR10MB5081.namprd10.prod.outlook.com (2603:10b6:610:c2::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8746.30; Tue, 20 May
 2025 13:46:04 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b%4]) with mapi id 15.20.8746.030; Tue, 20 May 2025
 13:46:04 +0000
Date: Tue, 20 May 2025 15:45:57 +0200
To: Shreenidhi Shedi <yesshedi@gmail.com>
Subject: Re: [PATCH v2 2/2] cmdline: fix command line parsing in grub
Message-ID: <aCyHlZJrEx7AmpEP@tomti.i.net-space.pl>
References: <20250519181955.94588-1-yesshedi@gmail.com>
 <20250519181955.94588-3-yesshedi@gmail.com>
Content-Disposition: inline
In-Reply-To: <20250519181955.94588-3-yesshedi@gmail.com>
X-ClientProxiedBy: FR2P281CA0145.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:98::17) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|CH0PR10MB5081:EE_
X-MS-Office365-Filtering-Correlation-Id: 0ea8595d-81fa-4314-8928-08dd97a4aa35
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?eV9nrYz8QBztfKtNjUnDsKvyAOen346Tm/TIE4eW/rSLGYHi1xESIbQ2ARVJ?=
 =?us-ascii?Q?AsJVgt89Rx0Z2tJ5Bb8pAGMaTn7ukyULrO1Qo3cnI/1m8R0rTG4vGRcA55UM?=
 =?us-ascii?Q?BxAWt5JBJFc1IGBW/7vybY01kM16KWkOIvVIsxC/ygWZUhCkwnMz1AiKDjDq?=
 =?us-ascii?Q?4HiIRLl5b6EobyjcruCSN4N9l/8MH7Mf+sqKVHOlRrjZOciEvkqVoNB4spVF?=
 =?us-ascii?Q?AOL7JVqAEeXAogs8oyOuq4TpS0Zulb5mnPeXpuRwpxs0h00mBS4lkKR33Nwi?=
 =?us-ascii?Q?5TaIIEwEhWy/qPhnHLitfPk7BWcpyR0kooT+o7uEm8jMXsTYZ5P43lOd22yH?=
 =?us-ascii?Q?7PFD3w2k+Aj3t5XCaCJciehzjZbxDFAWZLJcRk1D43pH6P2SS2aBbXbW13+Z?=
 =?us-ascii?Q?iAB9b72sDSau2uvF9yui92K02ksyM9DCpAvdNH4Fnf004prQR6tIjr2ktEvT?=
 =?us-ascii?Q?zSPTZDyGjJK6fZrEm4J11xNHfAm3P3IyHFALLW9o2Tj1Ia8VsbXTLqcJn4cb?=
 =?us-ascii?Q?oabGfcBuv74jqmkSmTKnPjppgVGNQnqH6jgnuavZMOJpdqlyZAL9GfyUMvf+?=
 =?us-ascii?Q?vM770WlKsiBZp4UFOkXQN5hyJPHVAkIYLn+uWYEZGeJbdCSO5dxSGJn9dlm7?=
 =?us-ascii?Q?R+bTL35v0XWDPJZrpJkP1Un3gd/HYBPEI6AfzSoLgtb+nX3Ut53Vcrr4Uks1?=
 =?us-ascii?Q?D8+yg/o0BKHoYWLC245RIDtZP3BU/GwNs7QoIg7VMrr61xoOB9Z0lcqrasMt?=
 =?us-ascii?Q?difDD38US4gxd1vXVUfC5vDZILiheRkp03jQY+zcwH+mQsq/6XivUfFdDwOB?=
 =?us-ascii?Q?MZ1rFMGdQSEoYx7MQrHY9dc9acEV8R4qYdE3wQIyf0vBVVhLrixG8Lxyhb6i?=
 =?us-ascii?Q?zZjZM9l6pFtdG7WHgE0p+SqmftELcciJUThOFZjcNWrkn6yrh3L+1aMJYBcD?=
 =?us-ascii?Q?MW8rW/S02SeuK93QoUBhKxEUC+P0EoztYQOr0nwtsqMiMjxZpXGhOn1c1AXY?=
 =?us-ascii?Q?wgLAU6FhNXIl2TA+iDhsJ9hAk5dRG2burRBXTjDLeX4sfIzZdyXGOP/Ghsp/?=
 =?us-ascii?Q?GOkBGu0pRQ/BrLZkRyN94IfvpGqa1KAXSj2VH9viFQRvQDRpFG8O/29ua+VJ?=
 =?us-ascii?Q?qnVdyele4eUetaDhH0ZQIG7wkzq4denQ9xObPxvTzugki8ATbt5rvEMsGhou?=
 =?us-ascii?Q?TiKDDcV0tAEAtutipbTvlVU2B5f790HUSp+wgoByL9zQxvMknjlc5qth3Vbv?=
 =?us-ascii?Q?skJb67bChSpn90R9XVDfUwZ3eGSk4iBC2faMIf9WelQb85351Xufk8+YpbrJ?=
 =?us-ascii?Q?agUe3yS8MEl6Ri1JoPUNz8wuvUC2K0Tm4w08DSBg24fKyKIkcmIJNJFl7RPC?=
 =?us-ascii?Q?7O0vXNZUG2fbemPxz7tRBBf2WDe8foUgyx1qix9wn5ZIjlwkd0eyvJ0nzIRV?=
 =?us-ascii?Q?7jgfN8u4Yv4=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?CtM/WbqJ2pWjanVrk7KbFBA5Gm3UWpA1PDjilvsMe3OXSnEZrchjp+FIdGxH?=
 =?us-ascii?Q?EmCdFnBpu6p8EJMt4EKtDxTfIlclWofIYONRPfBL52CLtwaHH6eyC0xcRMJe?=
 =?us-ascii?Q?6A6Zkm91ot5SavZ6k6CYwlnZKuMDViyw7CiSK5HHa+tgKHBdFqgcXa4Rat7I?=
 =?us-ascii?Q?y/7/Lfr987C9l4p5IH6tl+ST17XMuIOgXOT6LNyVybNDCj++4tade5w6PXn1?=
 =?us-ascii?Q?Wt7AtmtNg5icm/OPluQeT/6VMHCvgF8OhA+iF2ZgNEyOkuQo3kL4xzbVknLb?=
 =?us-ascii?Q?ynUPkcZsVGhfmclbpJCXpd7mcRxqnwp0ojbqen0DVtVnaLGhJX9WjDWZjPM1?=
 =?us-ascii?Q?xy1g6XKjZF2S3+++KSH97gJhxUIkVAayN7gHVtbXaWvrnPzD6sge7WUoA0RQ?=
 =?us-ascii?Q?M63T3KHlHUfCt3McYSBJ4xMjdhI+TibMa2w4k/Vc34yq9kUl4uCYh4sA3yHq?=
 =?us-ascii?Q?RncsUZvxFOaN1qL8tVx+ipKbRUgKdDAa8Sn16tIsDHPcX7iZmUAeQEXRDKDr?=
 =?us-ascii?Q?YHKKLew64jE+vqFIQNjMaQEuP+jzWj4gjUGxBWqkG1WiZuVxGHEvzC+yg6Qt?=
 =?us-ascii?Q?M//jUhSGmk5PDiiABnLiIexiDE7daU953rlg4EglR4yooE9t80Ldc/54jJoe?=
 =?us-ascii?Q?FvtBorLUjrWNZSSo75m9Quq0Qpe9+ddxLR5D67/5+p3VPfibxSE1ibgdcJy2?=
 =?us-ascii?Q?9iZsDnYm4pf/oEV3GRj+QuYhO5lzz4C4tpAFFCDWl+erKWOljoWhZdkA6Lu7?=
 =?us-ascii?Q?QfUYUey9hiVgWzzwcAoIef0OxKc1fibQVMdX6YrzMW2+/QQ7Tl+Uc1KNt1hB?=
 =?us-ascii?Q?Xk4xaHDrpk6h9l9+AlV0lLzvgnqBdduYos4b82Soz4R/e+iEPYPB64Q7bCJp?=
 =?us-ascii?Q?OyZPRWAIj1MEyyrYzuNrJGYfLmbonSd471OPzk5kAjmmjs61McZh0XPQ9Osi?=
 =?us-ascii?Q?5oVNRKXNu7Lx91PTRIMKS5xjuE2DTaqeTX6jqxwkV8pCWU+0G54+KXb3AIlJ?=
 =?us-ascii?Q?CDh5BJg3il4d601Y4HrSg1+WeL9TiuGTpgI7fCSxmai/rPHyuKTE7yAFUB63?=
 =?us-ascii?Q?o9GHLvufo9BEWtcQuHvMtMNqh2PgMIM9QM/4bmIH7B3ROOVSvn3Lf8sTWx/V?=
 =?us-ascii?Q?1w1QNkt3LOO0XXO5j7E35lj6zRLqHBZ2aQV43l89WI9dut10b+BcmuJuTthz?=
 =?us-ascii?Q?PQ0jOJFw60kDXWw+yHldVtLXFdH+4MRepEfBDN1lIWoqX4NiXAXCajltspye?=
 =?us-ascii?Q?LrQPeMMLxl5VG2HxaK243Evhy9wCRuo2spvBUpVJBY+2YwtPMwWQMYIKgdMx?=
 =?us-ascii?Q?blTOPZwlgQQwm3P9JTG42j8tk7A/hd+pFOAP3LmQ2ZLd7PWYqJ1kqubHmWzU?=
 =?us-ascii?Q?+JdiSvvN7xYS5L6m8jsjUebyegYycHw5/FeTe7cMvMpl06jJbrTHuO9vYWEC?=
 =?us-ascii?Q?46DkVLjJKi7AvumTV3AhoOIQXXFH9b+xxwOppLJ2OjdRCT2mzrJ5WkCB94yZ?=
 =?us-ascii?Q?6aHFCd3E8kH0C3Frg4S8RdkuZ3w85CV7zno7nzOtYF8bAXp7NfH7fmQBQvjj?=
 =?us-ascii?Q?QCkAmCCAJrcIMjjMpIOquqWPMZTWwY4ogLvbvAta?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: 8yyqX7DMJyTNqG4USMq6G0sJWCa+s5OXhWcyIiTZRlfxT42K2l5l5IL/8DP1BI1CBA81y+Dh6VtkhwwxoRv4vjhTguGtUKi/pBodn2jBH78X0Fe0C5XInAHtGbYk622kkGcp1Qb8saberqWY1Es2Ny0U0P6zITpiW2PrWgcuSA/omrIJFQ6RCkciBFuC3EjuJh6gWbmdLCPpNCT1r8A+GayEgG4HenAgT2xtyUMsl82z6zPGgjA6WlIfdgHyjs8heYP6STP0Zw1Rt51J4j8WofpPLsaSfloK9R2O1OYJWTSYeIDVoGFMiqTlNEo4C5fqGLz1nQSYrJqQjC+cZBb3O86D6ud533I/7SkDgmiRUEI4p6NyaEc3jUiavFbNdXnfJf1+y+Qzmqhxbn8iI/0wzGDsMRpOGoCm/TFYvuyoW1qw4RA7nPLHdejNues2HFxvKekRlNM/qA8XXV/ZD5Vc9Ei0Rq849fIbfI5nHtfq0ycm4osWWgWY1oCAurt2XXDOfX/izpznZ+DIk/rRXlhg9I6iVJXo5ByPO8lUzaVmosUZwMlW3PjmJVX88QKixtcf9nEVU0VBikBfmTgcz7LvDzLpG6ZBUBHb6sIIBFbY2/s=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0ea8595d-81fa-4314-8928-08dd97a4aa35
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 20 May 2025 13:46:04.3613 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 09aFyiQBCdC2fEbzV6GLfVofDPD4fAIXwLls9KITb84hbKxcdO9NkFGM58iPKwVsKBP98AfSH+KaBfMx6eu/Aw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR10MB5081
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.0.736,FMLib:17.12.80.40
 definitions=2025-05-20_05,2025-05-16_03,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 suspectscore=0
 bulkscore=0 mlxscore=0 spamscore=0 mlxlogscore=999 adultscore=0
 phishscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2505070000 definitions=main-2505200110
X-Authority-Analysis: v=2.4 cv=S93ZwJsP c=1 sm=1 tr=0 ts=682c879f cx=c_pps
 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:117 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:17
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=wKuvFiaSGQ0qltdbU6+NXLB8nM8=:19
 a=Ol13hO9ccFRV9qXi2t6ftBPywas=:19 a=xqWC_Br6kY4A:10
 a=kj9zAlcOel0A:10 a=dt9VzEwgFbYA:10 a=GoEa3M9JfhUA:10 a=Q-fNiiVtAAAA:8
 a=THK--p-AjBwlHG1qw8YA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNTIwMDExMCBTYWx0ZWRfX31uilVl822EK
 fJzbO1JIGf6bytPwvhye8MWuH2Fe0myzzjj+Ph0jZxokIqxftBG1CLqPkzscmuT0IV7553flFzi
 HAHfjvpwWS52zmipkiJS08L9HC2WTNzyXkikv3/T9YXMNpB5xSVu8KCXJEPNxeRiLF8Glx+5Nzy
 wwvJ/nFix3Xd69cBDo6cAcuhI2OGEkWvyO6R+l/OBwqHwPAEap0n4zKaiLeaLr1DTtQ38HJX9Qj
 rSXAuvT+YFLZbDMmmb8C88nxm1+1dBcRsciA4eLn9ik3WYWXT2ohaPNH5z0pGqj3REaCUXPpAip
 MPeWUUhgbjZIV3yJ8gYBvZ+2e0tNELjjhibFxyNt++HfD5U/Wu2R9BzNEg2r5b9x0VouwOUKRCC
 iDJvL3Glugfb1G+at9sO4L443gUe0krWP9ElXA7QxEMETq14GORbzIk3Z3rXUE5m6CA26YXP
X-Proofpoint-GUID: niljNY5dGwMufC-qG1BhAgSUqQ2b-VCb
X-Proofpoint-ORIG-GUID: niljNY5dGwMufC-qG1BhAgSUqQ2b-VCb
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org,
 alexey.makhalov@broadcom.com, Shreenidhi Shedi <shreenidhi.shedi@broadcom.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gTW9uLCBNYXkgMTksIDIwMjUgYXQgMTE6NDk6NTVQTSArMDUzMCwgU2hyZWVuaWRoaSBTaGVk
aSB3cm90ZToKPiBGcm9tOiBTaHJlZW5pZGhpIFNoZWRpIDxzaHJlZW5pZGhpLnNoZWRpQGJyb2Fk
Y29tLmNvbT4KPgo+IFByZXZpb3VzbHksIHRoZSBjb21tYW5kIGxpbmUgY29uc3RydWN0aW9uIGZ1
bmN0aW9uCj4gKGdydWJfY3JlYXRlX2xvYWRlcl9jbWRsaW5lKSBlc2NhcGVkIHNpbmdsZSBhbmQg
ZG91YmxlIHF1b3Rlcywgd2hpY2ggaXMKPiB1bm5lY2Vzc2FyeSBhbmQgcG90ZW50aWFsbHkgcHJv
YmxlbWF0aWMgc2luY2UgdGhlIGtlcm5lbCBjb21tYW5kIGxpbmUKPiBoYW5kbGVyIGRvZXMgbm90
IHN1cHBvcnQgZXNjYXBlZCBxdW90ZXMuIFRoaXMgcGF0Y2ggcmVtb3ZlcyB0aGUgZXNjYXBpbmcK
PiBvZiB0aGVzZSBjaGFyYWN0ZXJzLCBlbnN1cmluZyB0aGF0IHRoZSBjb25zdHJ1Y3RlZCBjb21t
YW5kIGxpbmUgaXMKPiBwYXNzZWQgdG8gdGhlIGtlcm5lbCBhcyBpbnRlbmRlZC4KPgo+IEZvciBl
eGFtcGxlOgo+Cj4gSW4gL2Jvb3QvZ3J1Yi9ncnViLmNmZwo+IC4uLgo+IHNldCB1c2VyX2NtZGxp
bmU9ImR5bmRiZz0nK3A7IGZ1bmMgc21wX2NhbGxpbiAtcCciCj4gLi4uCj4gbWVudWVudHJ5ICJQ
aG90b24iIHsKPiAgIGxpbnV4IC9ib290LyRwaG90b25fbGludXggcm9vdD0kcm9vdHBhcnRpdGlv
biAkcGhvdG9uX2NtZGxpbmUgJHN5c3RlbWRfY21kbGluZSAkdXNlcl9jbWRsaW5lCj4gICBpZiBb
IC1mIC9ib290LyRwaG90b25faW5pdHJkIF07IHRoZW4KPiAgICAgaW5pdHJkIC9ib290LyRwaG90
b25faW5pdHJkCj4gICBmaQo+IH0KPiAuLi4KPgo+IFBvc3QgcmVib290LAo+Cj4gJCBjYXQgL3By
b2MvY21kbGluZQo+IC4uLiBkeW5kYmc9XCcrcDsgZnVuYyBzbXBfY2FsbGluIC1wXCcKCkFGSUFD
VCBWbGFkaW1pciBoYXMgbW9yZSBjb21wbGV0ZSBmaXggZm9yIHRoaXMgaXNzdWUuIEkgYXNrZWQg
aGltIHRvCnBvc3QgaXQgb25jZSBhZ2Fpbi4uLgoKRGFuaWVsCgpfX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnVi
LWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1
Yi1kZXZlbAo=
