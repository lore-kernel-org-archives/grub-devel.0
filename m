Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DD82FC021B0
	for <grub-devel@archiver.kernel.org>; Tue, 18 Feb 2025 18:05:29 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tkRxo-0001hi-8k; Tue, 18 Feb 2025 13:04:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRxh-0001Cd-38
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:04:49 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRxf-0005Wu-FS
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:04:48 -0500
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51IGMWZh004619
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:04:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=cGODPuD9TnUl3xSoin
 yhDa1dhMQt++nnaul9deF98DA=; b=WB14Q0vSYZcKW6N9hxvI8qTN3RQqWBzjyU
 xTdvAZqWVulGSfemM2yoy9r7RvMqOxjmd4eYHqp2Mxia5ukOxzCYjwEjUVLHDXyJ
 yxO6iEU+sJLdQb9MrPThWY0ZAS7usUAwsXDfc986d2na2u4cSJJr+9o10B2qNLSf
 oaPVUtGOPXe1emY5Ad+oAdSXDfb0iCd5i/XmyiUoNyCY+Fyn+8at3lnML1QYB1fn
 SH+McArSlco2/Cm7H/xJgo6jPXwpIk9edxW8/aLmKQXvJImqg2EhGzKTIy7Ml/qY
 VWpdJcqj9SgPRcrSuKOmJCpBAWT41OlnbXXGrjYJBiJVm5udJogg==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 44tjybyg6y-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:04:46 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 51IHc7kF024903
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:04:45 GMT
Received: from nam12-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam12lp2042.outbound.protection.outlook.com [104.47.66.42])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 44thc9cp6s-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:04:45 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Swsf5dF5ARBCtonTFJnl14CKYeCOs4T9z7z4uQtoctdvyLNhH1LA6t6pMOCxmileQ2eLAJNdjv9qFRXKJm/1gdi9xmSmBQsajR9QWnYATzM9dxvXi3P2i8nZ5fc3yEYWTw8li5rnz49+8/rJMd6dBA3wMQ8+u4phqG1i/oAJK+hImBxcsX7A7TXxBv78JpLrvoh0x4t//f8xzeBNkL63Gs3gOu4qnXz/qmlk0e2UrrquXxICbYQwVB11tmNIt5M8P7KEG6MqTCC6QbSZTgrDdnVdZealIGbE6aQRwqndOA7PsHoC4Cbu63fi81irRHlT37Wq/1ewBmgQVs5bvijg9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cGODPuD9TnUl3xSoinyhDa1dhMQt++nnaul9deF98DA=;
 b=MHLiHV9Wx7etE/QCVhgr6U5OQXxvsiHwAIv/7lk66Ahf8aPYsMik5oWjNaCfIsqbahMuyZn7ougJK/6Jz/pGDKZ/kcijIHAwVhiWOA55HENM6hsFtw9Q504rhsd25hwBJnjRkX05hSMZeCRsc8KdCya5E6PX5XSabls7iQouoQbRGw7br+/7QGRu+Biq0reJwVsOBHYRQV9HiE1jkz4unE83oZ4+v8NSXWJo0WsGG9GsyGS5LndQw7VHgKTvNB8fu1xcQvxflkjCfw9v/IpJSEyR+APy+uz4/kNsgopVQpLZKXoQIBY0NzhyYP/aJ6Z61ng8Nh/SH3fNBiap4QT0WA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cGODPuD9TnUl3xSoinyhDa1dhMQt++nnaul9deF98DA=;
 b=nku9GEq+PW//zZd+gUoUFp0co8p+qX4HpbIRb7sfcd7eNcMvJNsY0iAZUVkmQkuSQtB5BZ7thP9IqoiZqMScUynPjxmf7lROjpnHUqG32j9WHU7tcFW2Z4+rq5Kc80MTT5wfnsZTD/lv2Bf6vP8VE2kbXdXibllrYJxDiyGxqjs=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by PH0PR10MB5845.namprd10.prod.outlook.com (2603:10b6:510:14b::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8445.16; Tue, 18 Feb
 2025 18:04:41 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8445.019; Tue, 18 Feb 2025
 18:04:41 +0000
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 60/73] fs/zfs: Add missing NULL check after
 grub_strdup() call
Date: Tue, 18 Feb 2025 19:01:06 +0100
Message-Id: <20250218180119.16617-60-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
X-ClientProxiedBy: WA1P291CA0018.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:19::25) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|PH0PR10MB5845:EE_
X-MS-Office365-Filtering-Correlation-Id: 923893f1-bff3-4d32-e93a-08dd5046b75b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?wxAy47WMCz7I9sahs6hG2VBvtMnHXBbVGo+hG9Haid23U93ZhKJdGmklYRkM?=
 =?us-ascii?Q?9nNAnzfBWzeXsssgf7kFqB0wOxjuKmUA4fe/CgBKQHnNUamqv0dmnV1r/mFN?=
 =?us-ascii?Q?CvnKNOkCd9G/Oc6WCHy5I6Eqz7xv1eT4xmcHQNcbHYxR6F23Q1/hKAaR8neB?=
 =?us-ascii?Q?TZAyu890rBIqgP6mjRx1aQJ2eLDjxbRZc7bdNYXFM9W1rwiKE142zR23m4/+?=
 =?us-ascii?Q?NZAH6AImd2mp1Wi4fP2g9lSLttyZgOuG77JssLMByU9G6mbmsOBjorKPcr+t?=
 =?us-ascii?Q?Q98QVY8tUyV0l+kX0dbDNdabR7Y2lY2FxRK3coT9uA4nGkENYRFhg2P5yCjE?=
 =?us-ascii?Q?GRwR8+4b6cHwrCBB+NGnMHq9bmxYFsIG4enNo/s3D0w5/PVzWNRa3Kk1VF20?=
 =?us-ascii?Q?67ytTtS+Bx4DystktdC+O1jR5PximO0dZ7oYojipakgcYfdOkxmlY53qGsu/?=
 =?us-ascii?Q?7wbDNRMM7ElZ0xpVT2S/cMiyeHQEGTr1y9FbWsV348C7KU/KsGZQ5MFcwvhF?=
 =?us-ascii?Q?fkRrcYrsIGKhByHgYg6To5N0SH2vtF8VHsg6D/9d8s4t5XSk9juf+DxG+p/3?=
 =?us-ascii?Q?Wkd61oJsJwX4VpdU5QiOqBWVXmYjH6PbFdRkIy27sSeHELMY0l8evZ3WlfZz?=
 =?us-ascii?Q?msP/hHhBnKo1+XpbJLXGhhuRDOguARXxXMH71VREjeLGDRZH44G/fdaifHdv?=
 =?us-ascii?Q?kznPSGBFIn+2TWOpJGHg7hitQI5HljTy6OL19gPfbelMvn+pDtdkjPjnFthW?=
 =?us-ascii?Q?VuCSqjVhKodlRsrXsQi0CObHFeB2qRxFVkRffiLKa/hAZ+2UCSwZx3pDqlAB?=
 =?us-ascii?Q?kilFV1Y9Tu/OzLLqlp7+KZQdu+1hc2xinpRZQstZCY3H3aqcduQ9wi9Z7p/+?=
 =?us-ascii?Q?zdWcVWjs8vTSjZSg0z0VWC2X1qGgP4+IwbTpVAdgmY4mZVX4LPm94Ru0mZND?=
 =?us-ascii?Q?eiQ8Y9GlvWVpMnv3UpYJ/5pYZvvVWFx1mOqp9Gwd3fFMHppRnGP7jYMfg/iG?=
 =?us-ascii?Q?9sZwGuStDaHjIqSD5r1s6QdMMDzzMClDsKHCh4wQOUFTWSqqi2SRTvHQvPva?=
 =?us-ascii?Q?oeMyoVjc/QBkdlpbYwsotb/VPUPjkDsh3vMqOXS00NzDCYYgRHjJV4gtrl6+?=
 =?us-ascii?Q?r2r96hxj8PIPYrKTJA/xYCSDePXjsrEstaZPwb+HeeIfeMt8cvPDIdG1OcT4?=
 =?us-ascii?Q?Jd0r7W8whkOZx8JhSIPTi+4U+xvoY6cfKNbNQDx7y38RLYk6+0BQ34nc53iM?=
 =?us-ascii?Q?gln4jseOCHfR0OSE9zWfJZInt2Ijx9usm3YW4wKvdkLBguUs0HM8bRYkJPfA?=
 =?us-ascii?Q?sAwdotcr7Rcsit9VPB8HKm2aTS1KJ3fQ1uSPvfV08AeSE/r6OUulDUOmEaaH?=
 =?us-ascii?Q?Vz0vwj+Vv2HS5IEZQ3AHmtCDfd3I?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?SwVGhyTecsFmLlK/4zwU6ysXcg/iop6S+MQR+MWWcW8pdmHNeAUsmKZsTZYD?=
 =?us-ascii?Q?np+SN3dV5cqL5DxTAB/U3Co5G0a3mGbTJd+Vu2a/GYT7y7movO6dsIAqjTf/?=
 =?us-ascii?Q?loT1PoWIl3G6wvorK0kMak4moT96SCfIUtwMAwAnDr+XiY3gqBpAR17gZ+XD?=
 =?us-ascii?Q?svCtiXvGzVvzDW6fYs5gANocII37G7QXxOORigQmdF2dm68Q0rHyB+gB0Cd+?=
 =?us-ascii?Q?68rVPDuVxkYwlOXQ7hyvQ3utmwbxcqapawDpiA4MMTprSYLf5FimtU4yNjNs?=
 =?us-ascii?Q?cWCO7tZ+Kjb7Z324WATb30PfVpYd0VUwEyDlGO1PrPnSn7eRjXv8CKQcSEmq?=
 =?us-ascii?Q?VxgfHTjIprTFaf2oTGLP6bmJLeRv3h7XuXeNRdVCqJzy1kLf1gsQjo19h1NH?=
 =?us-ascii?Q?bhJ1H5RkBrCLlCPDIdFuYyJOJeAoxj5jz1LKVMZDnQAXLYlEwgdNC4xLyDyG?=
 =?us-ascii?Q?eLP0cInze8SpEB9lC4rtthLhSEUD9WHlZD5oUVcCp7Jwv1CL9eGbOqAl59qg?=
 =?us-ascii?Q?3H2mhXqA+UIyY1KAZc0H6JHOjCKqsKUiFPkysTZUyD6Bor+UU4cccB1VBxK9?=
 =?us-ascii?Q?iWB+nrNzVBzjuceo8AKM8YHNE7WcHTx9NgtoqUAclMjtZRFidhz/aHGLLgxy?=
 =?us-ascii?Q?e4nQqAH1AHSk50x/6EjyfTgn8UTMVXVLVt7Pri/FZ/m+b15Iric/C4TD2Ays?=
 =?us-ascii?Q?caL1KvTMRtfewg9ASej8hw8xH/RBmureVTsxcNQN0fdK7iH/K3x1ix3wB+OV?=
 =?us-ascii?Q?l9z5DQ5g6dTpq3ns49yTreXcV9QXN7sIjsJsTSBPczoUftgZu+pF9KlWa+Al?=
 =?us-ascii?Q?VzK9IgMcpFgEqzHo6c/qzsjLOMPsH2A8uylN8SskBzx0iSi+bRzxYIMFGI9R?=
 =?us-ascii?Q?dddgyrFUTdgwnZP77WwSGN9SB1eqbejuGvdMw+5Yv27+AreyNu4ryc5yvdNk?=
 =?us-ascii?Q?V7gujMRjDwe/EWikfNAgSJ7NaniPRvcoLkyL7JbvCbwh4h8Lhw4yNXucYTQh?=
 =?us-ascii?Q?XHwvThLiQ0JCZn18EENaBxg+icasaIm2z3DP9ZgBToiGEtp02bYKNyOyDouC?=
 =?us-ascii?Q?Gir7Bqiflj5dFDuAq+tcwYB3Mww19XLr1nM5bPSUjnBOqczNEtzkhQxB+Twy?=
 =?us-ascii?Q?1jm7Vf/xdOoQTm8+D4JaexG4q4j8MJeqJ1h04U1j76QY82m30SC2WHASAmkK?=
 =?us-ascii?Q?+kWd2arGxObRVp8fIVr4NtZF7yLPdHwjD1xd3n/mPbLUr59S70LYFF3VZi/+?=
 =?us-ascii?Q?XzvwMnwYgakmMkFldW90+kduuVycT4Vh1XocKN0vGyQVP3a+fsfyxBAJ6L/K?=
 =?us-ascii?Q?r5dVFoVlLjzJ07KO7ogHeAHeQZyV7O6mvSZAt50cI06rqyD9ZZyf4VXmJwKd?=
 =?us-ascii?Q?JzP+jwaSRMtO7+1lFyfqBu5WkPdYXtf2CyoaUV2oF2KCrJ5WiJbVg6cN9F8m?=
 =?us-ascii?Q?pKq7oGx01bDGim23sSes3Z4c76SoHOTISqZkPrhlghsaydPKAjLXpNuW+lym?=
 =?us-ascii?Q?pmplITjr9T5mzPo430P3hlQLhkXpy8DuPYsKrDROKp0ihUvm+l2sQ1bhCDei?=
 =?us-ascii?Q?KnW0fpYR4zCwUamjGSkWBTnkiVR64CT5vQOceess0UOqIqKlPkUTVzBoDW/G?=
 =?us-ascii?Q?Yg=3D=3D?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: uwA9Mgnzph/VH/IxA26oiDIiKndxBiyQN9mF8DIhtNLR1ahtdIRMdcEphqPnawNG+Q3mYM+ix6ZkTe8V3dIWHlo3WWhuC0jRfu09eLp7HNsIaeWvJIEdCIjfV8rLCY9Xp2ROKxqDdw0vSTzm3zI2lrOPVL98lP59mEHptHMKjm3zIhjfma6Q24/pAvP/sb4KY7SfA/jn2iZo0lCmtBhS0xFeCv99kLpt996QYT40IzzS40VDdfH2aQOAeekh/BPLVg850brBHUBU+f1whFeo0P/G1pmqLOqxHeYf+0KdjTRUfm+8vAbbXDLhmjDAITGxrQTrSOJflZPN84rzE8XvmBZ0wU6PFsok+vVmPbsXQcyn5EOXID+Y3vn8P89DzjAz5WNMFJ4KzaasPInNTs/pS5VGH+Y3sJt6Wr/hMxs6+f/+wEhryeri+1OMmbgGP7Ll9HoZ0WfkYanIfRXB98Ew0c45bkmliezsulU8ULGtmrrnivLUrCIqKdOcL67Hg5yJnQoJ45bzcfgdlqJ65LtWnZFBeaQiU5BQyWIgdmuDB4ztAfAnzN+nlpLKUiijcWQ0DEIND0Q0Td3lnPFnHvNW7XcKG4TZ56zvVGaxUGoMkGA=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 923893f1-bff3-4d32-e93a-08dd5046b75b
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Feb 2025 18:04:41.1417 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1lnk3C3LQfdjdtJJRSnYqPNVcGAmzO/1FYEyuwUcOj1RUh2qcC2JugjiM9s6DrKTvF8T6jzHrPRpQkpNqtMrew==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR10MB5845
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-18_08,2025-02-18_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 adultscore=0 spamscore=0
 mlxlogscore=999 phishscore=0 bulkscore=0 suspectscore=0 mlxscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2501170000
 definitions=main-2502180127
X-Proofpoint-GUID: yTdmg0nZ6HYhVaks8iw5ME66kI3sXm9F
X-Proofpoint-ORIG-GUID: yTdmg0nZ6HYhVaks8iw5ME66kI3sXm9F
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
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
From: Daniel Kiper via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RnJvbTogTGlkb25nIENoZW4gPGxpZG9uZy5jaGVuQG9yYWNsZS5jb20+CgpTaWduZWQtb2ZmLWJ5
OiBMaWRvbmcgQ2hlbiA8bGlkb25nLmNoZW5Ab3JhY2xlLmNvbT4KUmV2aWV3ZWQtYnk6IERhbmll
bCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+Ci0tLQogZ3J1Yi1jb3JlL2ZzL3pmcy96
ZnMuYyB8IDIgKysKIDEgZmlsZSBjaGFuZ2VkLCAyIGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQg
YS9ncnViLWNvcmUvZnMvemZzL3pmcy5jIGIvZ3J1Yi1jb3JlL2ZzL3pmcy96ZnMuYwppbmRleCA2
YTk2NDk3NGYuLjM3NjA0MjYzMSAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2ZzL3pmcy96ZnMuYwor
KysgYi9ncnViLWNvcmUvZnMvemZzL3pmcy5jCkBAIC0zMzQ5LDYgKzMzNDksOCBAQCBkbm9kZV9n
ZXRfZnVsbHBhdGggKGNvbnN0IGNoYXIgKmZ1bGxwYXRoLCBzdHJ1Y3Qgc3Vidm9sdW1lICpzdWJ2
b2wsCiAgICAgICBmaWxlbmFtZSA9IDA7CiAgICAgICBzbmFwbmFtZSA9IDA7CiAgICAgICBmc25h
bWUgPSBncnViX3N0cmR1cCAoZnVsbHBhdGgpOworICAgICAgaWYgKCFmc25hbWUpCisJcmV0dXJu
IGdydWJfZXJybm87CiAgICAgfQogICBlbHNlCiAgICAgewotLSAKMi4xMS4wCgoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5n
IGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2dydWItZGV2ZWwK
