Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 53B97C197A0
	for <grub-devel@archiver.kernel.org>; Mon, 20 Nov 2023 19:42:32 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r5A9o-0002Rf-6R; Mon, 20 Nov 2023 14:42:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1r5A9m-0002RM-1B
 for grub-devel@gnu.org; Mon, 20 Nov 2023 14:42:06 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1r5A9j-0002kI-3m
 for grub-devel@gnu.org; Mon, 20 Nov 2023 14:42:05 -0500
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AKInuks003507; Mon, 20 Nov 2023 19:41:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : content-type : content-transfer-encoding :
 mime-version; s=corp-2023-03-30;
 bh=iWrkDQBPptI6Qj2moO+NI+1WfZ4BtDJ4BoJF3EYX8eY=;
 b=C0PCSBlremMXB82/BOqK2ZMqaWtNRnnFXZYhOEbT3f8AwyLXvZXmcKo6+AYMd241inzl
 /5wQFaMHXVg8qUUqCe5oBBMk2JKW2gmDPQgzbuEzMTq6LiTCIBQHhwUpny1f3EDkNaCN
 Cc+sy4DdTr3tQanYQGNeQN6HMeqpiZ39j5blhc0rr5iF6P9aX8J/unNONr5+3pMcr3ag
 SLYhnjT5FX2lS9IAvxbcjI7qlwAOcrOcUekFjg43Ue3Lt/vkFa+dIFOSkBlCL3mtyPve
 QkC4ETNaEtq+K5vb/5xMdjeExE78kqeab+XrCJIDLIP9gRmfIgSGr/WxpgVxJ+Pa8XVG OQ== 
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3uekv2ugxp-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 20 Nov 2023 19:41:55 +0000
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 3AKJdFKx037597; Mon, 20 Nov 2023 19:41:54 GMT
Received: from nam04-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam04lp2041.outbound.protection.outlook.com [104.47.73.41])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3uekq5v59p-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 20 Nov 2023 19:41:54 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=VAq1OF5dTlSKnU6Ttnk1fc6Z/c/2619vuIOAf4zJpib/62xOnnSBZyc7gU9lsCzZ4NAcvujNuR4NsezMrLPyew9VU+isjbw3FEqAe5vaM/ruL/Z4j66zJDI+DTLgKV5Zi8AQIwUORGj8qvyH8Fh967qbSCkfNOuHsoEYTaR3KpwOWAySWVKlkc0ARS5m74SrYb+E7i3X8LP/BNKnWvxi2wiv4Q5kf0dT0QuWS72xbk2d8iuvhHpn/0vWqsw2HF4xnV/ax660OkZXM0BC/RcaZewS3fZ23aMKwJQSE5VFIlWoV6jj0PBgTSztKB1FZZAqhbr8IDTkhQtQRAa2VmhY9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iWrkDQBPptI6Qj2moO+NI+1WfZ4BtDJ4BoJF3EYX8eY=;
 b=bbdTB65DUpsfHPlOJ9quqWDoRxXykzE0aqMvQz2aBa61hcn6P/HtHHg+UZHjMVgB8llRSszLPaelVQQvrU8D1vWCNBVQNbECoYbtgh5RZSakc2HWAUpR7drsFyYMFCBySDgFUEffO8fo4yX6ebVdKmkOkKJm+Ay94FqvREpaLQQeivMXtux6v0Ge+AeNOaHGRgGXYXhhyTQktXY339fDAvzwEq2S/MkL4f73J16ZF+xj/jLhUDz3g2Wca8fI1taQBqWjpor5eYgV4EAHyqiE/ZIURT0qy5vHplzmMA29wX9dAkekqNvxAxyiQ08bGN+MvOMHJS/2US1GSTIUfmpaqQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iWrkDQBPptI6Qj2moO+NI+1WfZ4BtDJ4BoJF3EYX8eY=;
 b=tLI4rnXtTR/trqLlCOhsD+4/pK4aqkcjieoLpjpnAkdSdgzsbjHPRELVBz06NJwYFHjp1AVLW2C93SuA6XV/Jl1NSyiB5eCx4uxVH8gcrRlsCDxERlgxom9lMyvGciMiPWaDYyfPH2WNFrSnuNdG5jQbXxcMIm0uc+TJKY2EcyM=
Received: from LV8PR10MB7920.namprd10.prod.outlook.com (2603:10b6:408:1fd::10)
 by CYXPR10MB7897.namprd10.prod.outlook.com (2603:10b6:930:da::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.7002.27; Mon, 20 Nov
 2023 19:41:52 +0000
Received: from LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::aaa6:775d:ec55:240e]) by LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::aaa6:775d:ec55:240e%6]) with mapi id 15.20.7002.027; Mon, 20 Nov 2023
 19:41:52 +0000
Date: Mon, 20 Nov 2023 20:41:47 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, michal.zygowski@3mdeb.com, piotr.krol@3mdeb.com
Subject: [ANNOUNCEMENT] Open Source Firmware, BMC and Bootloader devroom at
 FOSDEM'24 - CfP
Message-ID: <ZVu2e2odWID3D8r9@tomti.i.net-space.pl>
Content-Disposition: inline
X-ClientProxiedBy: WA1P291CA0016.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:19::27) To LV8PR10MB7920.namprd10.prod.outlook.com
 (2603:10b6:408:1fd::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR10MB7920:EE_|CYXPR10MB7897:EE_
X-MS-Office365-Filtering-Correlation-Id: f02a6804-b8c6-4a8b-b6f1-08dbea00be81
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: +wtWNV8peHKBER7zrIu2Q1/DURB8gwp9Z/a8cwT8xnccFzGVMpt21781v0FIOpOY4wc7kLn7CRdYuxhCLNUfgy3ih2FaYEXQ1EoNXztEasWQQ9q5LgU4agHqM5/Zw9IlexvnONFCf4jxDBouLSqPAWtWJwkNuWyCsZ8rUEfNv/TwJDasSF4QULZyhQWk9a+xddXqr/OF+H6HtJysUUsY7jFr/FnwK2/HhATe+b/BfnWQgiyOohOkyo52DhrX07Gf0tIQfd9td3pK2Z/u7cXiVeA12za/xyPSYIqhg7QwdvBXtHtdCNIRx0x8WLnA8cPD011LQB4SQNybbAEM00Dr4U4z7JVumigfP1YyWXTqxUKfSb1B+37C3xuh/VzEtLjKzWaXNlwAisqyG4NFs/afm6zk3MGKdyi5m/9TZeANYVOHxWYvn3J2fl/R2wkh+4xvn/DJT2zNxkR1o9+ZAU9pGGrpPZ4dU0lqnxTiZzP5EOGX8N0yQA2Vc1j90BFxGtWEGNtO0Y5Mi2nxUsXFWDutt9Nkocx1Y3qooSfrq/I0zQYXtkpxjwVELKBAz4ZmHw5oGkPAkC6lc8Bc4GTPTWAyl7edhGKo512uB4GQkzVgvq0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8PR10MB7920.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230031)(136003)(376002)(346002)(366004)(39860400002)(396003)(230922051799003)(451199024)(186009)(64100799003)(1800799012)(83380400001)(9686003)(6512007)(26005)(8676002)(41300700001)(4326008)(8936002)(38100700002)(2906002)(4744005)(44832011)(5660300002)(478600001)(966005)(6486002)(6506007)(6666004)(6916009)(66476007)(66556008)(66946007)(316002)(86362001)(533714008);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Yys2OGRlWTQ0V09uUVV4SW1GMTkyM0VMdVJvWVpjSWlUSXkveVNEV2FVWThT?=
 =?utf-8?B?dVNkUUNXZXNRbDRQbUZxdU50WmdseEdobC9CZ0lwK2pUdm9NVjVobEZjRm9q?=
 =?utf-8?B?S2FmS3VBWUVDSUNsSDJ5Wk5CV0lCUHB6R1FBeXVWR2Uwc0F6aStHNGpoLytZ?=
 =?utf-8?B?NU9IQlowcElhaGM1Tm4vM3VDRkJqK3ZoR2RBTmUxaWFMQ3o1bEdFYWJKZ1VS?=
 =?utf-8?B?V3ZJa253Mk1VUEpFZE84WjhoT2JQQnZBdU9iS1AwL0txWmFRUXZNczhGaG53?=
 =?utf-8?B?YWZiNTdVb09DWkRESHk5dE9XNmozMDNPb1gzRlo1cDNmZWRLMEwxb1lKRVZh?=
 =?utf-8?B?M2N5ZnhyZXQ0QWErcXRqb1Ywbko4WERGN3U5Y2RlTEJPMkU3ZWttQWNVeHJC?=
 =?utf-8?B?K1dhY1d0ZEhIMXlBZmVwWHhzQi9iOFpxc2hVcFJIN1NmV2hCNENwTHZqL1Nv?=
 =?utf-8?B?Q1NKOXlJTCsxTE50RG5ZVXpMRDlRbTg1N3FYNVNtbW9UeENzQUF3alBPQ0p3?=
 =?utf-8?B?bnR5c3ZQZVFicmV2b1VxY2FKTWo3NitSWmtDVkU3b1Uwc2VHYnZUc01Ia1lr?=
 =?utf-8?B?K1IrNjhsMXV5QmpocStWKzlXK3ZqZFRydzZydVhyR2UxQ000NkFMQUczaDVS?=
 =?utf-8?B?bEdWQmkwN2FhUHU3SWR6d2l2VnBPc3NVN3pweEVEcnczUGpCV0pDcmtkTDlB?=
 =?utf-8?B?dXJ3SHlVWis2NkQxZVhCNldSQURMSzlqd2FCTGsxS21rdjU1MkhXL2lHVjJ5?=
 =?utf-8?B?QTlEamQ4Vnp3ZXp5ajltUnd5Y3Q3K096eXpJa1ZZNko5L2wxM3NORE4wajdG?=
 =?utf-8?B?S0V4M2swbDF1RkRGQ2x1Q3dUTVhNSldrWnE3ZDF1S0c5LzYwRmhxTU81eUtl?=
 =?utf-8?B?RlNJcG1Ya0g0ZmpzaW0vUFFNOEkzS054c3ZoSFJScmhySWMrVWtSVkR2OGM3?=
 =?utf-8?B?eTg3OXI0RnE1S1VVRjFHZkdCMHNCcUsrMUR6RXdoQ0g1Skc0VWR3RUFEZDQy?=
 =?utf-8?B?RG1tekh6bW9kZ2IwV29CNEU2MUh4OTh6MnVIWlFMOFZZcFZLMTlyN3JBWnBy?=
 =?utf-8?B?VU9SczJjZXRrbEE1ZWR0QnZiSFRpcHpDV3lTMWtUdk5rUTZvMXdjK242RktB?=
 =?utf-8?B?V1MzeUUxTW1zMVdmaC9YNW5kYmpBSjZqZWVkSUJCUXgrZEVLRVBVUE8yYmpI?=
 =?utf-8?B?U08rb0xRWGZoWFNrcXo1WnlKVVVjNnZuTmNCVFRJTnY2ZnNuNCtMakNSWVlL?=
 =?utf-8?B?RjFyYk8yYnN5dGtTNExHUHYxQTVNK291K3gxWWdUZENTZUJta1RYOFlkN3hy?=
 =?utf-8?B?UFNteWdhdFBzL1FxWDExNThBOVNCVkd4OExnNXFmUjVmK0lsdVQyUVlZWVFo?=
 =?utf-8?B?cUxrUHpwWlZlOVJaSmdybVcrL3R6NllhUXNSY25OdUtKaUUvdlJJMlR3RDZI?=
 =?utf-8?B?QTFRQitCc1JJVVZkdzJpdHU0WUxZVFR3UWRLbCtJMkx6UW03MHZ4KzlVeWxY?=
 =?utf-8?B?YlkybHNDV3JSUzRpclFEa05xdUNqMlpRUE14RWUrVDB5K1BpeWlaaWJPanhy?=
 =?utf-8?B?ZVhXMUZaVks0eHhTL21YcGtmenp3ZDkxM1F1NklsMW93UEtKM1VxQ1Bjc0VF?=
 =?utf-8?B?L24xMUNsdEdGaXlyY0gvQmo1RlVwaER0a05vUXBha1ZRY2dGcW9MNWQ4QkFr?=
 =?utf-8?B?eExDbFZKUU83aEd3bGtkNUJFcFZUTVE2cWtYZmtvVFgvdzAyd0xGcGhOYjFr?=
 =?utf-8?B?TWUvVjNoNjY0YUdTaVZaQ2RNQXNTL1FQQ3hiNGIwVjJKb3BuRzI0eW9lVWdy?=
 =?utf-8?B?UWhCRXcrcFV0WXJnK1NwS3JEVnRTZmlsUnY2RHVKUmpZQnozK0VUMFIrckt0?=
 =?utf-8?B?c2U1bEpzNG1PQ2ZxNytSRGFDejRrVjBjS2ZtcnVPbDNWQTlHMjRmN0RiWEly?=
 =?utf-8?B?a0lxTlJUNXk2MDZtbGJ6TDZNNzBPQjBzdithcncyK0VGRmRzYVFJeHo1TXFW?=
 =?utf-8?B?UDQ0VnFTU3lUVEYwT21CSzBzMmZoczBOR25yRjZFS3NnYmNQNHo2aWlXbzRJ?=
 =?utf-8?B?clBLWkhYbFdsRkdZUGF0Y3JEMlZDSTFRaTAwR3BaRjRVaGU1eVhvMFZvMVZr?=
 =?utf-8?Q?QzmIksH3DcvHtwQsEoMJYjMUb?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: oF02hbyc7e0ANpk20eYitUOIr/ZuxBKUn4mDbdTM577GQKxDzQXec33TjZ9MDTKXf/TpAG00lx86/f0DhJlr94EwIFBv2Fj0YshrXsOBvimeh7tuzETtMhJc+z7hTf2qcJ+uz5PcO5Ookc41ebGRN4JWl2vQQZ5lVIgDUv/MfzRJEC6cu8NhYFAysKzjYwqMK5dCAMhnWEDJ1Rz3NKBSEdxGc5/C2V4g/psahjCEULUMxqDi3JlhhzKZx8n0QKuwtXXeG/KpOEP0cZ4iPG7S9yEc4hZB+mg5FcG21+2id7KGfhDm2mkw9Rzskx8YRL1qRmgHIO4UHFCP2nW+RRhXt5JmxHhE7PyZqgkWrQUzWwht00c3eiuQMTi7fRrK7zXSREknHtiini8OvrjdQzsPfuEspTRwIuTEjff4XAH1UonsH2XcJcUoeau0FRaljYkylFleMu63s+VuMaMJ7f8LAWFUYk/7HIROUr5UaYNiJ76encaG27xbPmhisB1IjkYK0Zen8eK75gXkvcLTNiE6uvkvwOusWCdnlDcwJj8hKSSpFP9X80FF1TSbXopu2iuiKNJuwWRcuqXDPrVcJogIgdS0wM4ARKFIHD9PKVeBbviMVyGeiJ1/rG5kdujZrDZ6M2rkYmd98WC+ZWm+GLGhpSf+MsHvrORYCKr88v4NolQxMVSMWPVXwy7tZhd5awHuBbeSWYBeOr7T69npBxruSmp3y5/0yyLBUnSh1z4rXK+IgwJt4p2MMNqnwQh0SWUI9005H5gWgxlEufW7E/t4qQ==
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f02a6804-b8c6-4a8b-b6f1-08dbea00be81
X-MS-Exchange-CrossTenant-AuthSource: LV8PR10MB7920.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 20 Nov 2023 19:41:52.0962 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7iC2CKdeERJ60TGDHC6+R2X9C7a5XKvZkT82kUrntVtK74j5CeNTHBsIT3p+2uxZD5ovp60pzTv1QJ6V70nmNw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYXPR10MB7897
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.987,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-11-20_20,2023-11-20_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 spamscore=0 phishscore=0
 mlxlogscore=735 adultscore=0 bulkscore=0 malwarescore=0 suspectscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2311060000
 definitions=main-2311200143
X-Proofpoint-GUID: CgCpQMZNbSsy9PU3BnXpVT_pZw6Cokrd
X-Proofpoint-ORIG-GUID: CgCpQMZNbSsy9PU3BnXpVT_pZw6Cokrd
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SGksCgpJdCBpcyBvdXIgcGxlYXN1cmUgdG8gaW5mb3JtIHlvdSB0aGF0IE9wZW4gU291cmNlIEZp
cm13YXJlLCBCTUMgYW5kIEJvb3Rsb2FkZXIKZGV2cm9vbSB3aWxsIHRha2UgcGxhY2UgYWdhaW4g
YXQgRk9TREVNLiBUaGUgY29uZmVyZW5jZSB3aWxsIGJlIGhlbGQgaW4KQnJ1c3NlbHMsIEJlbGdp
dW0gb24gMyAmIDQgRmVicnVhcnkgMjAyNC4gV2Ugb3BlbmVkIHRoZSBjYWxsIGZvciBwYXBlcnMg
YW5kCndhbnQgdG8gaW52aXRlIHlvdSB0byBzZW5kIHVzIHlvdXIgcHJvcG9zYWxzIG9mIHRvcGlj
cyB0byBkaXNjdXNzIHdoaWNoIHRvdWNoCmV2ZXJ5dGhpbmcgYXJvdW5kIG9wZW4gc291cmNlIGZp
cm13YXJlLCBCTUNzIGFuZCBib290bG9hZGVycy4gTW9yZSBkZXRhaWxzCmFib3V0IEZPU0RFTScy
NCB5b3UgY2FuIGZpbmQgYXQgWzFdIGFuZCBhYm91dCBPcGVuIFNvdXJjZSBGaXJtd2FyZSwgQk1D
IGFuZApCb290bG9hZGVyIGRldnJvb20gQ2ZQIGluIHBhcnRpY3VsYXIgYXQgWzJdLiBUaGUgQ2ZQ
IGlzIG9wZW4gdW50aWwgTW9uZGF5LAoxMXRoIG9mIERlY2VtYmVyIDIwMjMgMjM6NTk6NTkgVVRD
LgoKSWYgeW91IGhhdmUgYW55IHF1ZXN0aW9ucyBwbGVhc2UgZHJvcCB1cyBhIGxpbmUuCgpEYW5p
ZWwgJiBNaWNoYcWCICYgUGlvdHIKClsxXSBodHRwczovL2Zvc2RlbS5vcmcvMjAyNC8KWzJdIGh0
dHBzOi8vbGlzdHMuZm9zZGVtLm9yZy9waXBlcm1haWwvZm9zZGVtLzIwMjNxNC8wMDM1MjQuaHRt
bAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1k
ZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
