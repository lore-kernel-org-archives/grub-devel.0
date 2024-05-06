Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6F116C25B4F
	for <grub-devel@archiver.kernel.org>; Mon,  6 May 2024 18:27:13 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s433B-0005rR-SI; Mon, 06 May 2024 14:26:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1s4331-0005na-W1
 for grub-devel@gnu.org; Mon, 06 May 2024 14:26:48 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1s432z-0006L3-J9
 for grub-devel@gnu.org; Mon, 06 May 2024 14:26:47 -0400
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 446ApKtI007336 for <grub-devel@gnu.org>; Mon, 6 May 2024 18:26:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2023-11-20;
 bh=FRBqco7zSb34OZ1Zm19IljLBXOhJHJ61I1Sx3d+hyOw=;
 b=kx3j9RfWXTuCdJkHnsMPyFlF3r4y7OL2BICqJgQNuWIIBzb6BdF1nBag995bUko/4LPY
 LUlCSR4kS1spCUmyVN3EkZ0ATWADAxjszXIgmqImc7QrwVCzl86SAJCcMJZtaS/YDJs3
 AWaX384bQjLO39M3YAnujDA0B8YvNAp+8KRg0oru/xV8aWf2n//gpXkJxrnKItoofDJJ
 xGI+O4acc9udNhUV6N8Ynd8JDUDPxp5VP1CX1UjM8SOS14V9c0ezvOTh1dvT8jr+aKKz
 OxU8FlvVE0Y0g4YSXCxQmjD2QgY1PTgh+rbmq4ARmgbcVQDD2ztspx4SIEVc75tEB//O 2g== 
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3xwcwbu839-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Mon, 06 May 2024 18:26:43 +0000
Received: from pps.filterd
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 446HtF8M040816
 for <grub-devel@gnu.org>; Mon, 6 May 2024 18:26:41 GMT
Received: from nam12-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam12lp2169.outbound.protection.outlook.com [104.47.59.169])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3xwbf676ae-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Mon, 06 May 2024 18:26:41 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=XGC7F4lfSEiQlwuYrHYh9nudVW6Ca2gsssnV7Yxy69CvFC4CrbogypD2Vidv34N92jSLypU1Zh4Bir/xVvrKLeDDYNLUrJLj8+GqO6txs8st5ByA3RI4LKk3NC0SMW82AMsdvMiYsf0/C2pmLi5WSYqJLwsFdfvnVP/KnHODs/teedTwnkXC+U4ZfWXncPitQR4OfWT/S7Sfd85K+vTs2Ns9LzPDeznVLP8Fo7pJVsHQzBe/gmOWYopxMtrZ/tMpmg3Tj+k+ihCmM6akgU5p9JgJe1sWSOw8i8dBL+ONfWCO+cbFGPM+QKKCyeviKrupuDFsxMKteYoJ/g7N+F1ZJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FRBqco7zSb34OZ1Zm19IljLBXOhJHJ61I1Sx3d+hyOw=;
 b=No0ecuBqnXUKa2PDEeLQ+5TZF+4ODApz9PZVkQ6LVGHrPb9+7JeT39IkNl6wpMJ57P7btfFoTRmv+UMBxlRVTqa4cn9gZ4myY4KmZI8fH9VXR7qE08Zqr/hktwgqCnkfISbfMvFcagqT+ys2Had8cx6bKtcV0QxpYfJccKaFLtivzWiQwfTHQumyPoTBQZ1igTYeIcTeu58FnmiFD3a478IINrS89RMOosueItengcsTDtr9wmm0zqDoAyPC6DBo7nHAg0DGoKwUvh+3Y7L9+sxkJdn1qDdF2/+J11fX7z8/m7v6qHShU0KVVjX7KaG3J/tg7nstDssfN6eo8Bo9Jg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FRBqco7zSb34OZ1Zm19IljLBXOhJHJ61I1Sx3d+hyOw=;
 b=ovO4aq76H8MAKqOP+3PF2hc1GDpVo0MgGCEKS7gdCzIB/ni18dT3pI26NN5nmhyehEND79755PKbA3/2L//VItVqytydn+70CM7DaUhAI3zXv5k5QWdBWBdBOCa0uJj4TbgwIQNH8F6zE+ZhnfKm3duu5ag8fY9Hk83ImkWkm0U=
Received: from LV8PR10MB7920.namprd10.prod.outlook.com (2603:10b6:408:1fd::10)
 by CY5PR10MB6191.namprd10.prod.outlook.com (2603:10b6:930:31::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.7544.42; Mon, 6 May
 2024 18:26:32 +0000
Received: from LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::46e1:5367:3b8f:f3f1]) by LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::46e1:5367:3b8f:f3f1%6]) with mapi id 15.20.7544.041; Mon, 6 May 2024
 18:26:32 +0000
Date: Mon, 6 May 2024 20:26:27 +0200
To: Lidong Chen <lidong.chen@oracle.com>
Subject: Re: [PATCH] disk/mdraid1x_linux: Prevent infinite recursion
Message-ID: <Zjkg0yefUGQunpZZ@tomti.i.net-space.pl>
References: <20240429163803.68572-1-lidong.chen@oracle.com>
Content-Disposition: inline
In-Reply-To: <20240429163803.68572-1-lidong.chen@oracle.com>
X-ClientProxiedBy: WA2P291CA0009.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1e::6) To LV8PR10MB7920.namprd10.prod.outlook.com
 (2603:10b6:408:1fd::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR10MB7920:EE_|CY5PR10MB6191:EE_
X-MS-Office365-Filtering-Correlation-Id: 1235cdab-921e-4d1e-777c-08dc6dfa0dd7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230031|366007|1800799015|376005;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?NH4821tFSI4oAfVHD34cedUpzAZVptEC0g/r+qMG8Pd1CVRKEuWOFzmDuE4F?=
 =?us-ascii?Q?14KSP7FrvhKVp0cEYF76am2eaDriRrBQb3vvSdjvyvIxRGQDUTLfaUli+yOj?=
 =?us-ascii?Q?3D+w8XVpqKnFq+EeAExFSjrLKX/AayLyVuK+tuJguBcEzm2vWxnHU3mM4/eH?=
 =?us-ascii?Q?PihZ7fKmG/Ql+HGhA9kW+htknQTcMumqecCtsiZEJWZcmTHxJ7JAHx5RtxFE?=
 =?us-ascii?Q?nb5QqbQcfqLZoEohkd6TLG6xuPFZNAdY03w6ydFpAEbhwkZx3TzsPD356S4Q?=
 =?us-ascii?Q?pdThrBF8GUcsFs1ZMqEv7BvrBXXbmk4HRC6XjNSkJzv7DRHCYjcmkOgSVZoP?=
 =?us-ascii?Q?lsULfuKVO3L5yolWJszaRfMH0D5whgkWLRf1/giIK4JB/n/LXxM5/ukMWdln?=
 =?us-ascii?Q?1PaCETzQNnJt93F4HLQipzpWBuFX9IoOCS6c3pJtExzTkbq5cof2LLmxZOKh?=
 =?us-ascii?Q?3w+FEkmS3HY82CLWmUnVwDlPkoRa3j3PzZCX0tRlbCRQDCb9Zqfw1N6CuDob?=
 =?us-ascii?Q?tUifRFDbEQm4RK0QuZigvSLco7E3oWKswRM9gG3Jf78tR+upMnzGGwRfwQlW?=
 =?us-ascii?Q?RQxd1o7FhqH2p2Avs92lMBhrSzaNrjdVUyL23TkF2UkSHoGySFaSNzaQPNyS?=
 =?us-ascii?Q?QeIYt00HOUFyf1B/pniJMADX6VUUg8cDtmCnDiwSsCfGKPQgdHEIW9H3sYeQ?=
 =?us-ascii?Q?jg4hBWCemFn3Hxs41xxszn4Fi4djJrbPFmF5vdyBfULTFgS1bnd2BH4eMlqx?=
 =?us-ascii?Q?VpZtjmAYlMTEIFj3KfDdn/3g9Tuy+8NXqFIgQZj8zwGzKnV7v9dSJ1qCV7V/?=
 =?us-ascii?Q?qTd7fGxSWhJlHGAqSjSGsxf0AyH5dqlhlWJ8V6HVwWxEM+tTdoWf5V6ApmHZ?=
 =?us-ascii?Q?Szxm0xqZigqWYEle/Z5QwDYRcpx1Sw/RGGHXLR0bZbl2MgtsbYLg3DIhfj4O?=
 =?us-ascii?Q?kYPqbeEq1kILCbcVUGhjFA9tJRJqJaBbYgreWywSFNpGbw40kEmta5TOHNMA?=
 =?us-ascii?Q?nx6oOVvbDDk5b0DPheOOX+is4W+iNMZ72kOgDxQUQpvGmM8KRqAvBv8rD2Ov?=
 =?us-ascii?Q?9vDOqW3eDtGq8RYc93Nl/0feCXMZYI53Hb4r+JvMTQ3RS4PEyxQnprUx8QRO?=
 =?us-ascii?Q?psmBt49h/Y1mPTLFW0WRizz+UY96EyUFW7fuygmFzgBa+aL9b+EA3TYd+Omx?=
 =?us-ascii?Q?LvxozHRLtNXcpr7RCrxuvXfItdKMntgtbWdr1zxusLXLJ6uQhsgDe91ZeOEz?=
 =?us-ascii?Q?BJOpdsNv0Lu73OUEKEByOyZ4awDjc7HlMBtijzZrkg=3D=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8PR10MB7920.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230031)(366007)(1800799015)(376005); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?XOd5WhscW7C+kp+bjsBL2ryB245jP+IO2X8KxV+kLute2z4ctkboWr9DDFdb?=
 =?us-ascii?Q?WuVT5vkK065661Z8TY/K2gWNkPqU/bp8ud87Fh9TWOBDnPd8F3ivcB9N8M0t?=
 =?us-ascii?Q?zLZHDb3NzrIkJ/9YORhuqSuE8aEy0Mr59SPCtQ2UTUwJAJvbBhV1Jf8ICpjM?=
 =?us-ascii?Q?7Bg7sw3EJixMbSCekFYDVzS6/YlKMs7b8E2DJU9HzCskZcUMmympkur8/ka7?=
 =?us-ascii?Q?wfE3SD3YkFEbzmBCgox1DJiQ4quvTC23FSZUfuQ1uyGJJDZYQJ5phijE1f9l?=
 =?us-ascii?Q?sMCYMsCkilXncHg85uCxHi0Jw+5SbIe7meBN2euuaO02taeSJ1RZVj0YSeCL?=
 =?us-ascii?Q?Bkl/GqkqFil/CPei0mHjNcAiiMXZ9pvuxfL9QRMnFWhpSLACIjSgXB3fPIwn?=
 =?us-ascii?Q?fPL4KO3SNMoUd9aN0QMu7Pde7OYeSyJjHlyRcE3qpdpnGOj+sLW6lJFow8wF?=
 =?us-ascii?Q?J1oq01bt+7lAp8Rswt1v2cKMiST44IVNOpdFhOAUiV0gPnErKfO7ThzR2V6G?=
 =?us-ascii?Q?Gs+GHaZ6S93FsxusXiTB3yLvXtSHxCd5/Ff2M+av/KKBZnhZ5CSmVl9XjVh6?=
 =?us-ascii?Q?2MxnXD4GJJx8KMdQRjxsY9sq4yCpEjxsy6f0HqjJNpYWw2YjUMOdxQB7Oi9v?=
 =?us-ascii?Q?bqD0YoetxjHR5r7ug5RQjk/bDWQUXFVp7AQSlKTO3rwPcx/+WDG0YF/Mmb7O?=
 =?us-ascii?Q?NqapGGy0EGAB72rdYNtxnxtTeKYEsB23EDWGlUT4Q16UwUtyzO8N+Fsn+ILT?=
 =?us-ascii?Q?SWYBO5SzIFnfF6iuoo3P6ws/722Izc/BSJ+cpxgYSlzRcXz0pPlT7DeIFbiy?=
 =?us-ascii?Q?hv/75kdgFUmFcfEGQOQabZhc4dJhO4gT/lLisn/VhPm/DxxzvBm7lKMiwqbW?=
 =?us-ascii?Q?vjBE8pb34Y5jXZYADMMFS/XLRKKDslpOpFtTHK189qNWKHVCfReYf4SweoZj?=
 =?us-ascii?Q?qSC2kKbifnvKmNNG07DEeFDUfeja4VAtqjt1j7vVDL7OKUsXJ4h6rNTC5gK/?=
 =?us-ascii?Q?dQANRhhEuR3K0jxVqwKLKZ2HeEt7yvSbhTXKahfDzQ9VuE0S6Pbm61J8UoCJ?=
 =?us-ascii?Q?+PWAUXHdiGLDIE+RbO3in7W3VvgqnMczfMnjtk07PA/xzviihVCV6KvFAWxs?=
 =?us-ascii?Q?MBMnCdSIUYPLWAO5CKUNklPqqZvsGSW8PBfIZW8WDPcdNI0aJwENn6TZnb+L?=
 =?us-ascii?Q?ezDdzpJGmcXxpIeIgI3S4NJ/DkbZOBjhVgL6040ZTMdc8WCBk62Xt3agVKZZ?=
 =?us-ascii?Q?TYvEsRoucqSwC2uHxRKfxIkmNv4HRyOrvIVIXPIi1L1AVkvDAyBR3D1CuW+I?=
 =?us-ascii?Q?G0nKKhdOPXjihO3lRrssY/vJJHQQn45ryVU+SS1TCM5GKmdwMZOmgnLnmzUm?=
 =?us-ascii?Q?zp0aMQa/AqGWELbRXazP+7UgZfxc9tuViKroQ284cgvHikvckBG4zNhvHe1r?=
 =?us-ascii?Q?y7S7oG92q84nhAlb6wYhXbi0E8XyiKR2pfd212odjHiLRDjoesqBk0Gh2EMZ?=
 =?us-ascii?Q?U4Shubei3kKrwfjCLI4mokxqfd2XM8Si73LQv2QI+TNAOy//mKgEclH00tf0?=
 =?us-ascii?Q?jam49JtL9WcJBFJbZW9clAfr6iJ84d8eDHOEFkSu?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: 0RYWMI6BOVHxDORwW1p0mmWGuP6KgPk3a+gmC4ABaFm1VVxI9kTfR8istlZEJfQkqBkvQKBMZEt2cQrbo9nXGFJ3GGByD5CtzQm2gYtpbf3Z2iP4WhAlX06EiFP16mRskyavK6Ol1EVGJ6h/YFK6eSa+xf0MGK3ojQhlYIGB7SLsX1WFXYknw2qAP5dLmTfJZ8xtBZybdOpx94iKndBglhbn1kfxj7vYo29XOCEnTaHZXzBQKkiVIiMLcF+P5GqkYWRRx8W/bHKn4Dglc1QXnGiQd7Q4m5bVfCq/peq9eczCmJns7JvM7kraVUKaGMp/mLKQsPRujAV2LUySnNiq2IUqpynYCBPiwdtinXvsMp+V6qaXrTMVK6xIVf4V4VWzwQuPlwQRwHukEDtL5VbVTh5WOQNZjfAygRlF6swkySMdJBrOhLFHTv2NupMOMu0xT4KwGxW4zK6WmDzEtk3st7FLUW48G0GXbvlWsBuy6JwIJDkfOIoQnoGDaOYrpaYGWe2D2cI5Arra8nEt4bymAhHGKzqq3FExcutewMeNuv4hSLeo6AHg1a28ppH0hwJwYejgSnKkJ4MwdKaAL9G/BJUDy8DoJdbRh99KMQZmedg=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1235cdab-921e-4d1e-777c-08dc6dfa0dd7
X-MS-Exchange-CrossTenant-AuthSource: LV8PR10MB7920.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 06 May 2024 18:26:32.2238 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7/sFkZOzN6boai8vTa8bOs0VcBaCny1nYtHMT8jaXhpoyHZZpqNn4+151bV6zX/nBT6o2fKfQ5Q/1DbC8uBc+Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR10MB6191
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1039,Hydra:6.0.650,FMLib:17.11.176.26
 definitions=2024-05-06_13,2024-05-06_02,2023-05-22_02
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 mlxscore=0 spamscore=0
 suspectscore=0 adultscore=0 phishscore=0 mlxlogscore=999 bulkscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2404010000
 definitions=main-2405060132
X-Proofpoint-GUID: hI6r1uSZjT4tfqCqao3PfwNOVoUMZnZb
X-Proofpoint-ORIG-GUID: hI6r1uSZjT4tfqCqao3PfwNOVoUMZnZb
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
From: Daniel Kiper via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gTW9uLCBBcHIgMjksIDIwMjQgYXQgMDQ6Mzg6MDNQTSArMDAwMCwgTGlkb25nIENoZW4gd3Jv
dGU6Cj4gVGhlIHRlc3QgY29ycHVzIGZvciB2ZXJzaW9uLTEgUkFJRCBnZW5lcmF0ZWQgYW4gaW5m
aW5pdGUgcmVjdXJzaW9uCj4gaW4gZ3J1Yl9wYXJ0aXRpb25faXRlcmF0ZSgpIHdoaWxlIGF0dGVt
cHRpbmcgdG8gcmVhZCB0aGUgc3VwZXJibG9jay4KPiBUaGUgcmVhc29uIGZvciB0aGUgaXNzdWUg
d2FzIHRoYXQgdGhlIGRhdGEgcmVnaW9uIG92ZXJsYXBwZWQgd2l0aAo+IHRoZSBzdXBlcmJsb2Nr
Lgo+Cj4gVGhlIGluZmluaXRlIGNhbGwgbG9vcCBsb29rcyBsaWtlIHRoaXM6Cj4gZ3J1Yl9wYXJ0
aXRpb25faXRlcmF0ZSgpIC0+IHBhcnRtYXAtPml0ZXJhdGUoKSAtPgo+ICAgLT4gZ3J1Yl9kaXNr
X3JlYWQoKSAtPiBncnViX2Rpc2tfcmVhZF9zbWFsbCgpIC0+Cj4gICAtPiBncnViX2Rpc2tfcmVh
ZF9zbWFsbF9yZWFsKCkgLT4gZ3J1Yl9kaXNrZmlsdGVyX3JlYWQoKSAtPgo+ICAgLT4gcmVhZF9s
digpIC0+IHJlYWRfc2VnbWVudCgpIC0+IGdydWJfZGlza2ZpbHRlcl9yZWFkX25vZGUoKSAtPgo+
ICAgLT4gZ3J1Yl9kaXNrX3JlYWQoKSAtPiBncnViX2Rpc2tfcmVhZF9zbWFsbCgpIC0+Li4uCj4K
PiBUaGUgZml4IGFkZHMgY2hlY2tzIGZvciBib3RoIHRoZSBzdXBlcmJsb2NrIHJlZ2lvbiBhbmQg
dGhlIGRhdGEKPiByZWdpb24gd2hlbiBwYXJzaW5nIHRoZSBzdXBlcmJsb2NrIG1ldGFkYXRhIGlu
IGdydWJfbWRyYWlkX2RldGVjdCgpLgo+Cj4gU2lnbmVkLW9mZi1ieTogTGlkb25nIENoZW4gPGxp
ZG9uZy5jaGVuQG9yYWNsZS5jb20+CgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwu
a2lwZXJAb3JhY2xlLmNvbT4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUu
b3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
