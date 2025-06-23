Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CBBAFC7115B
	for <grub-devel@archiver.kernel.org>; Mon, 23 Jun 2025 17:41:39 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uTlAP-0001tO-Nm; Mon, 23 Jun 2025 13:41:13 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uTlAN-0001t4-Ew
 for grub-devel@gnu.org; Mon, 23 Jun 2025 13:41:11 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uTlAL-0000co-7j
 for grub-devel@gnu.org; Mon, 23 Jun 2025 13:41:11 -0400
Received: from pps.filterd (m0333521.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 55NGXZjj029748;
 Mon, 23 Jun 2025 17:41:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2025-04-25; bh=4VFnO+xyap2m0ZG8MS
 8CJpNwOm+aAjTOILzSktLYdQU=; b=IodBlR8d8vHycFgIj5CS8iJ1W7IfaiTV1/
 DUPrkYSdeH0kpJBcrmEQKP1JpW1YITKqNiHlHcqRxS8gxuruRgcid5Ka5HunpjMK
 u/XcqM+Um3KlvCPkJieyGbqM9JurzD2LfvvoQcT8rEmDpYnHAJzSnilHwL0cxrT6
 uzzLqi0dKMn/BFsR+nNLN/bMoifNKzJTtZhXxjy5Pm/PDbtURwmeg2Lx4SfPoX66
 3TXQM9r+DxG1H2HjfPw6pGqI865k2tZ+BW8bCxVc5eqwSKpOcXTtpr3E6fzLWIzF
 U2k0jIM/8ZAm9W3FCYzFfmt9hk8X4Ou9zSyyPOZgqYVG3/GlUQzw==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 47ds87u9u1-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 23 Jun 2025 17:41:05 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 55NH0csv002085; Mon, 23 Jun 2025 17:41:04 GMT
Received: from nam11-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam11on2073.outbound.protection.outlook.com [40.107.236.73])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 47ehpc4uh0-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 23 Jun 2025 17:41:04 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uQadxoLV0y+pEotCIUSVHzyRIoNmow4AHFhxb/HRSeDojaNpwmJ9ovTomgsRY52Ev/oTls+hOfHDjvZ4Mg6ZD3K7mFyDtlV7c/GQtOnI6DxFJ7NBt1nkgEch0qZD4ZGcjTkQ6HZgItsbU1niGZFjich+ERaJMqiXAdxL00guAECeMXe1G3aoMwoITIbLUxSnTB0RDvzJq5h+WsxPuCErdRMTdvKDNtWfq1Uk/M7P4tcA8CJjC84ru/CXlMUXe64cZgg9aLlSb+CPNTFbsgk+0pLyiBiYmRg9PI2ki1ZRfZiBU0y0gpQpususOhUYDHz+zx7mj55agZQH+m97rUY9/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4VFnO+xyap2m0ZG8MS8CJpNwOm+aAjTOILzSktLYdQU=;
 b=qjlguAUWFg3DUYhBtSzT4iKLSDWKQVad3nNpS5ocbx389RGkRdHp+crS+InnImE8Zrr9yAaew0guaY35+FPpgSFIr3B3tg/0haCZbJ7MG05tOOC/CywBuauDuKJf/QVQkXM3U/TR7rxhKWbNlsTgY/6SXW52WEqgyalibKAr3w+H/gSHb0YbxalnDXu7ZD70oX9L1f/LYDeUCsm1UxjoST7MXH3BeaDUoUm404X5SmQlq9OBxcQmhyLJkq+tycTtcQR9cad97q1/DcMKrvFSIZEq800Oy7FSsFvTjmJpcf7yEb42NvtWOzdHxcNh+FQ3O9XoiJspAc5eP7dDVrvW0Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4VFnO+xyap2m0ZG8MS8CJpNwOm+aAjTOILzSktLYdQU=;
 b=e5HioA8B7r4FdpqDcViOY6MZWfkKQfG4is09e/j55dxGK1+xmuOTjmQzYznzu9jRM3BwyCNTja6NlktnW0jrgjA0hVTjgg3oM7EsjnIzHcpir3lg1S8DpgpK73CYlEaU6fZpoxzWa4xFV+K92LP6tzHkP2MzOxv4/7f0NDDoIow=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by IA0PR10MB7273.namprd10.prod.outlook.com (2603:10b6:208:40b::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8857.28; Mon, 23 Jun
 2025 17:41:01 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b%5]) with mapi id 15.20.8857.026; Mon, 23 Jun 2025
 17:41:01 +0000
Date: Mon, 23 Jun 2025 19:40:57 +0200
To: Andrew Hamilton <adhamilt@gmail.com>
Subject: Re: [PATCH 1/1] tests: Correct netboot and file_filter test failure
Message-ID: <aFmRqSFDrtCAK3S9@tomti.i.net-space.pl>
References: <20250621155038.146060-1-adhamilt@gmail.com>
 <20250621155038.146060-2-adhamilt@gmail.com>
Content-Disposition: inline
In-Reply-To: <20250621155038.146060-2-adhamilt@gmail.com>
X-ClientProxiedBy: WA0P291CA0021.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1::25) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|IA0PR10MB7273:EE_
X-MS-Office365-Filtering-Correlation-Id: 9554283f-3286-4a59-f78c-08ddb27d1ede
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|366016|1800799024|7053199007;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?hh+8DsIX+Wkv23BzEN5THZwXE6Nwfjj5sOUm8HEIQr/F0aB59ge2OmDOKDri?=
 =?us-ascii?Q?tNa9XHTfErS69JOpGes34ykLsIKZQPr63dGUGTObW2WJnHUXrLlwVjysI6WX?=
 =?us-ascii?Q?fr5UoRxZFpDpize1P3XZeVYfTqWe4FKVqZvy192ZM2WeGOODPZmACirb5pVG?=
 =?us-ascii?Q?TLxu7tKJkebkk50OZB+kMVKM5ooJ4mjM+zdvdj4jkIMxwvW9DzHR97QQ1dHK?=
 =?us-ascii?Q?XMLvorA7/eiP5laUHm0kBDbW7GEMGXLELdA7Iz1lGBRNNuQbNvFd/eZOh5m9?=
 =?us-ascii?Q?kgA/wlHGeXeFlwEogaT1692Z3+DlEKqKWt1+l7/c5tkf7J7NzEUiNJteuwVL?=
 =?us-ascii?Q?3UtsCv+vCGn6Dei644NSYTGgwruw8vzf+mQxVA4x5Xz8WvydOOSH2jZmJ3NP?=
 =?us-ascii?Q?EQAk7LNC76osFdsfFkO32JB2E7SHU08j7F8cKAkLVLOnIMj1IvtE+lKd24zS?=
 =?us-ascii?Q?QW1yIRHXvrUsb+Y3H1VVRIV6A1xVmFYZ4amQBSBdzxC4NYhyFe4r/v92DWw0?=
 =?us-ascii?Q?Idq3x7lKEMhwxb98O+sXzcCa1cBkNstkJPtiSrb62lKjrPWoPqe4v2hoemI9?=
 =?us-ascii?Q?vmZxXUkP2BM/ITOaMbGHXDP9ue1y8X+b3IlJaUottXH6j2kG4qOWYUCdYuf9?=
 =?us-ascii?Q?erfZRWmVURL1DvqS5itMJwHY43jEDO2kDlBqYlfC6uegxDYuwIVTDw/NIOZT?=
 =?us-ascii?Q?BW876h0d/VCuTc8zuuDfgq8HloxOjgNu8RGsdIChhjhNxcJ2ldESqgA6RHPp?=
 =?us-ascii?Q?czzrmWsPY/7pF4zo9l2ST7o3DtxU8+1iSh++6sgMqUXl9uyThmxhRRVXNKBM?=
 =?us-ascii?Q?TSrfusYNUclWV8zwpMNMpKq61VRol/CFabMavr1bbZw2WxVg/SgHrhCreULJ?=
 =?us-ascii?Q?4MxVt2Fz4/LXLp305Lzwl1X+T7Mn28WwGkyHqSlNQHKj+oK/L3yINoDZdTeB?=
 =?us-ascii?Q?2yU5Lq88G5mazjxCGgjBEsKBngELBaL119M5vDF659GmbsDGkAvMa9xFR7rp?=
 =?us-ascii?Q?9pv/eimVS5AhDwP3atZ8nP43pviAjU/60uLeGDR48k6HTisZD8IW8OmYfjjS?=
 =?us-ascii?Q?fQtqp7C7HzJJ4MggUKzkoVSizXzyLelBtcHUh8P08z0cFpXN6rh0PXa/ISlf?=
 =?us-ascii?Q?gvj14Qixzch1FQFAGSNmn4L/rMEhapoTIDtLN13V0fw9FxZUzbiyuwk+sUha?=
 =?us-ascii?Q?+8u2JGK/6HTHFJXbnUr8u9TKmUjKJlrCnBbQg6ZTvQ8VhHxGI21loZd0f0Dt?=
 =?us-ascii?Q?L4TjznVFV8wa5qoduANE58WPZ2YMB3/J1zPWXlHoh/nGwFl9YrVxKHbU5lPf?=
 =?us-ascii?Q?F0iw7sPyr2XibpNTrXzWHAillQcdkfjDDKLVTRhc5HzjuNz2PXveysquS+IO?=
 =?us-ascii?Q?r10aohXB2h5exMIUoc2bC17r02/Y6Ymb+ZEDspPFW9bfYMu+Q5H4ooF14v59?=
 =?us-ascii?Q?fBZwwdg9lNk=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(1800799024)(7053199007); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?eUUp2u79iTwmmTz88+xTeBlpmMl6jmPTmuNi+lJMcaOGIIWmcwhDIZtOXMAS?=
 =?us-ascii?Q?KLEssTy21y9gjuTzcaj2Wxn3fVFCVgVE1TDeWPpKakGqaplnEKTbxap8c/HF?=
 =?us-ascii?Q?Jm5P9yqYTq623ju7Lyp92coGtbudHXjbs00yM6DS3YHrAHWMUResh54JaM5f?=
 =?us-ascii?Q?I5qD+574tZ8wawWC2TUP7G4a4vs6F3COIHPT2Klbf5nsCg4D9lEYYuJ/Wyft?=
 =?us-ascii?Q?nXf2KmqLreg7ZaN3l2HoUydQDymXuAyfZB7ol16t7LflSABC53/ZVte1cNdq?=
 =?us-ascii?Q?OgEsv/R7f2if/FV4cNckSdtuIICV+WMcEFElyM8IvHSjWCFRJCaaTlg3i6Oi?=
 =?us-ascii?Q?bBDEzlb3zDC3Zol8ssGTXU20AK81jqv9YESrG5hPI6onBYg0HHq0Rw0dyBNe?=
 =?us-ascii?Q?R1jmzAwhjnD61IGNfKBtGs6PvCLYvOUZOakcrkfHeU5/j6JqhnMBSpNUGRUv?=
 =?us-ascii?Q?FLYT4m9P6gxUDrvgPy8IYF96S3ig8TnGWtKFbAFTM9ZHwIE0tZP1VocpYVUr?=
 =?us-ascii?Q?bNvcQB8sWVt3fwXhwXdIs7ml/8LNzxH7N/xtg3kKMfpUA4bJZa83V4bi6H5X?=
 =?us-ascii?Q?un0Q9w7jcHK7UB2fbZc98fSbKpz6YthN/E1iezqrx86Z83eNIJdtULI7GRVQ?=
 =?us-ascii?Q?zkvG7d6xOAW0j3oDJgBWnZgM8jucQxt/yWnuP3qpcVu25tAPgNlAUlaT3RcP?=
 =?us-ascii?Q?k8WrkST6rqkyFsUXt+Q6u+cNibQDGr6nkP0hNJSVUUYHCfYIh/soq/fzRrqD?=
 =?us-ascii?Q?pRja2C612isghpptbnlnzG+GV6GHofqq9apwgdOL+W+lQfL1Wp0kf+Vwzkpl?=
 =?us-ascii?Q?hv3guVp7yATWVWP689gdQjYtbkfeQl6pZzD3b2cWl0xGz1Ps7N+jsvhrGxn6?=
 =?us-ascii?Q?dsVibCpgO9wSf2lBvYBxYciWYdJOj9Sc7C2Rs08JrKbfQQOA5ybcse3xL+7J?=
 =?us-ascii?Q?iTukhFOnStEf3bw2rP6YulMYDAZgpif7K/QSgvdlKS3ipsSAIgWTiJIsonj0?=
 =?us-ascii?Q?oxUemDYz1c3bSuBMpdncP6nqwNo+w61+ykJDt/YoZrlCS3KStvlHOXAEd6Qz?=
 =?us-ascii?Q?sXzs2YQoy8g8X+DgHICIy4P6QTf+tImHl5Ts2Kc1zAFHc5kXT6G1oN7la8kD?=
 =?us-ascii?Q?HJxpZplCzC3hp/PFEF+a2cRvRvCiDGcLfM3WNa8ylEytdFq24V22yHSqxn1I?=
 =?us-ascii?Q?wq3r6Mlsw3WNyr9C5SvJmTmd8UBUZopHDS5fNvm6pPpZdHM02uF/mVooc8zf?=
 =?us-ascii?Q?GyJS/NkuB3mA3GEpgSFw3uR1bS+LSkj6E1fd4HmKN4JnC6F4aRh1tPIrDztH?=
 =?us-ascii?Q?AGx6ro9bozCmH/AV2hxGWhZgim+1RJyDyt0GEKnQ6jFUkubRkute/w0e82C4?=
 =?us-ascii?Q?UANGltkLkMqUkEzNZ3DOg/PEkthKuOUz6hHqsxyoQVx6U5XggagnSMCaKWed?=
 =?us-ascii?Q?uboNVmwFvImnoDGRVvsjKTk7eFEoAu13j5zaJPYRtCv0S39Qdw/dENHbWEuT?=
 =?us-ascii?Q?f1PYrQthPKe0eFV025TeGwH7Q1uBcF+Vq+LUhRGa8+qBIpJ5gkIOW4whIGJ8?=
 =?us-ascii?Q?sg/HpvLKCHCz+M0N6wQH640M87cw6dScGpNt/2Wa?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: Izzf9yHRLtPEtOW9zYhHU3owNYzqyKyLzxNEbualXvMXh1ORGDG3MGod0CflZIsHfviZC+UcTA92u5p+c4U8ETKAKVrQmfc2fwu9kebhRRsF1hffLmmHzbe1dW9Sg20AKn9yk92kYxdN7DtwQqgRz051QUAGghLUmoGFemgF5mqtR7J3coPXTL5V865l+JO8dRlNwfqOtd7VhRLuMF0lnaZu8PSB1q8CujDJHEIr1u3Cxgudb2sJh8EWOvulKTPg7/tLr02MHbtujwQj6PqQ67cm37RNjXeln47J0FABbj+kZuV9Nbd0ZSMfUO2aXf7r9Ft7Ry4t0SYx9zbId5upuY5XsGnwfosbn2g+uAzl5eV2KVHwx0w49p1gqdYQW+8HqR/qGD04jRR1IWQrqxBZKcHXkULQx9EmQdxZMm5xvM3JPcl+Zfx4C4Sw39g2oYHFC5witDYL554miejKgv1aXUW8F0cx7piGl5WEN/+v1022UkrSp3HrKnqGi22rBViwIbfaHtYI9bEnf+Tvi8mP4Z+DydzsymaO52gQR368pWvooP/bK1iXL6alfnYTv8lOFhGixWsoSccPW6BkTOXakyZuoP1v+6sifsn1uTdb21A=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9554283f-3286-4a59-f78c-08ddb27d1ede
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Jun 2025 17:41:01.5969 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Z6WXWiLDQ0iWE9ynh+slEhMNCNvSQ/9VOM32j+GXcpaPbaBUwo2BlMt7/3whCPOqQA/ivAYydy1swx5MPQnwbA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR10MB7273
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.7,FMLib:17.12.80.40
 definitions=2025-06-23_05,2025-06-23_07,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 phishscore=0
 suspectscore=0 spamscore=0 mlxlogscore=999 mlxscore=0 malwarescore=0
 bulkscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2505160000 definitions=main-2506230109
X-Authority-Analysis: v=2.4 cv=a8gw9VSF c=1 sm=1 tr=0 ts=685991b1 b=1 cx=c_pps
 a=WeWmnZmh0fydH62SvGsd2A==:117 a=WeWmnZmh0fydH62SvGsd2A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=wKuvFiaSGQ0qltdbU6+NXLB8nM8=:19
 a=Ol13hO9ccFRV9qXi2t6ftBPywas=:19 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=6IFa9wvqVegA:10 a=GoEa3M9JfhUA:10 a=pGLkceISAAAA:8 a=yPCof4ZbAAAA:8
 a=aBKcbqpVFA6c1KwOK50A:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNjIzMDEwOSBTYWx0ZWRfX45kBUpFucdcG
 //3GAo8BbH2sbPRIFXc5aCS9TlA27dlpjZJXHedM045i2z/Eektf8nUIR8okLDmIX5aKhdDNsfk
 4gbR7N8A1PzMylClf1rrlguSVd7lso00TgZMAejVSM3ClaiGw4LUWJRBBMAs++VJg8br27UUFMi
 Gjvo1DQrNOJ/DNzgTAHcpwoipJ2NXq0IsQPB3JZEt3rBWNkR+yQWJo63ie04BJZFII2dWcZJCpX
 YHJVLWlt1CkdDdB6crxSdQEUJoD1soMQMGRAwLsfVUqIhjdXXzAU5jGu77KZaDNGijXqnRM7B3J
 ZmSaG2pAzDbJNdxJM0ov+PcDjHqdzti72TJ+RgeTYjbuidtlVHgylnxh93VDTK59502YO9sMapZ
 qINoddG0TPofqy4Tyy9LEZiWk92vapQjDKzvrBPVEC7FRWglnABroqW/3lGz3FEucSvby9ji
X-Proofpoint-GUID: j5ZU5q6y31EW5hHoHaoT4GTWa5fN1EHw
X-Proofpoint-ORIG-GUID: j5ZU5q6y31EW5hHoHaoT4GTWa5fN1EHw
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gU2F0LCBKdW4gMjEsIDIwMjUgYXQgMTA6NTA6MzhBTSAtMDUwMCwgQW5kcmV3IEhhbWlsdG9u
IHdyb3RlOgo+IENvcnJlY3QgYSB0ZXN0IGZhaWx1cmUgaW4gbmV0Ym9vdF90ZXN0IGFuZCBmaWxl
X2ZpbHRlcl90ZXN0Cj4gY2F1c2VkIGJ5IGFuIGlzc3VlIGNsZWFuaW5nIHVwIHRoZSB0bXAgZGly
ZWN0b3J5IGNyZWF0ZWQKPiBmb3IgbmV0Ym9vdC4gTmV0Ym9vdCBjcmVhdGVzIGEgc3ViZGlyZWN0
b3J5IGluIHRoZSB0bXAKPiBmb2xkZXIgdGhhdCBjYXVzZXMgdGhlIHJtZGlyIHRvIGZhaWwgLSBz
byBjbGVhbnVwIHRoZQo+IHN1YmRpcmVjdG9yeSBmaXJzdC4KPgo+IEZpeGVzOiAxZDU5ZjM5YjVm
MWIgKCJ0ZXN0cy91dGlsL2dydWItc2hlbGw6IFJlbW92ZSB0aGUKPiB3b3JrIGRpcmVjdG9yeSBv
biBzdWNjZXNzZnVsIHJ1biBhbmQgZGVidWcgaXMgbm90IG9uIikKPgo+IFNpZ25lZC1vZmYtYnk6
IEFuZHJldyBIYW1pbHRvbiA8YWRoYW1pbHRAZ21haWwuY29tPgoKUmV2aWV3ZWQtYnk6IERhbmll
bCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+CgpEYW5pZWwKCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0
CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5m
by9ncnViLWRldmVsCg==
