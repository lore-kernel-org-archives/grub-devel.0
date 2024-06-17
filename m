Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1E71AC2BA15
	for <grub-devel@archiver.kernel.org>; Mon, 17 Jun 2024 15:16:21 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sJE4z-0004XI-8h; Mon, 17 Jun 2024 11:15:33 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1sJE4x-0004X9-Ac
 for grub-devel@gnu.org; Mon, 17 Jun 2024 11:15:31 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1sJE4v-00056o-MU
 for grub-devel@gnu.org; Mon, 17 Jun 2024 11:15:31 -0400
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 45HEBODr026475;
 Mon, 17 Jun 2024 15:15:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 date:from:to:cc:subject:message-id:references:content-type
 :in-reply-to:mime-version; s=corp-2023-11-20; bh=H8IWKsm2OWBVT/D
 1fmLXDuyuW+icAJJ7SMZUP6fwLBI=; b=j7b2Q8rkCGanGXaI/8CRAC3qPO8SnMv
 FIUGZJyIskGZ3qhC7ockqx6x+uiBzCe9oSGmRQ1MoEnl9BkrzwGE9hRTj9mboqms
 /E1XEOhZxMlBjkuMmwOnTfv1hZTw/ECJOqrNYJ38qpbFY6NuPCEOZXjshyQ4fcxJ
 X5PmXX0G+h4ECmCDhA3y5IlnEz5AeVJQkSdcIxQuIsyb/Dh1F6VVS6tUfcS73k91
 2vDhfGXDoARxY9pI8u3nSfrOCA3HHZukYyfF19OzpUtDvVDEVoTDH0dkutC/1ysb
 PrIXKGbkvlmsK6svTmGGOnqLDr/jNLQO6fGs4g5UZVT0HxOjEYNDivA==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3ys30bjwrm-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 17 Jun 2024 15:15:26 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 45HF2EAB034578; Mon, 17 Jun 2024 15:15:26 GMT
Received: from nam11-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam11lp2168.outbound.protection.outlook.com [104.47.57.168])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3ys1dd3jxf-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 17 Jun 2024 15:15:26 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=Rcm6qLYqQfjtZx/HBL8j67FfZ0URN1WDnn4VjDh2tv4DkuiKoDYh1xtHcKjJ4dmTrBmQpceFb0ku8Hi8Prttw643AHTxg1pCacHlQxEObz7sq+AWe4OsN15MuPBa3OGeVh2G2pfspGQ5U21awKY0Q57BOROgVhQ1OxBA9U2IL5nPdCVAkja7GBUgSmhiOYHR0+h6UYWXcUyS46m9rHlOVlb6zIfyDIUTNyIHIP9LnFyKibfAMrAtkzbxIRQAmnR4h2K2K61in00wUrgg71v2q1ul/c18qKfvT90fK6NMHUKW1952S2qCQ/nQnPonWOpVe7dl75EYJj/VShgFh1gB9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=H8IWKsm2OWBVT/D1fmLXDuyuW+icAJJ7SMZUP6fwLBI=;
 b=lOSCHpiD63PJiIuz1KNb73BAjovPmfqeDjEbW4yQGXBNJdGak7+pHb/c49G3uzSXsMTzxZNh5092Cb1iW7G1+XJ3jasR1qV4VD0748jnTgMGMU+Ah2YFcWlMdlk5c8iAw96qb0AhODOsm3rSKe9ZzuQjP1fj+QszVAq2yPnqf2G4pruoVAzA+H1tnYa37cOj8/yzF//WXYeyaS1VgLTS1HDBhSCCGQOq3fT9s1A1jtXWj/N0qgmft6Y4jTSLbhlsohibUZQgjTI+7reuQm8MyyR69Zs/hrvaly995tn7fuE7Onn6vy7HfmZE++2SGzZn0xuwCDgr0NRoF57eGOpWvQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=H8IWKsm2OWBVT/D1fmLXDuyuW+icAJJ7SMZUP6fwLBI=;
 b=hIr1jG7Y2ZOc9No6RgoDk7FPKvtmNoHer+qn7TXne1EA94NkDvFPskEH8CTrJT8LvmlflfGDhkIuQmEBZ2aCJAl/Etvr0NP7RR9SGV6Jp6737inrEQp8t9nJndtMy2josjJ50UO94hzVU6bTXOugfogOOPANSJNvSgc8s7KdSb0=
Received: from LV8PR10MB7920.namprd10.prod.outlook.com (2603:10b6:408:1fd::10)
 by SA1PR10MB6637.namprd10.prod.outlook.com (2603:10b6:806:2be::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.7677.30; Mon, 17 Jun
 2024 15:15:23 +0000
Received: from LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::c7d2:7ee3:c9c8:296e]) by LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::c7d2:7ee3:c9c8:296e%4]) with mapi id 15.20.7677.030; Mon, 17 Jun 2024
 15:15:23 +0000
Date: Mon, 17 Jun 2024 17:15:16 +0200
To: Gary Lin <glin@suse.com>
Subject: Re: [PATCH v17 05/20] libtasn1: fix the potential buffer overrun
Message-ID: <ZnBTBBcLQF8owFyg@tomti.i.net-space.pl>
References: <20240614064553.21614-1-glin@suse.com>
 <20240614064553.21614-6-glin@suse.com>
Content-Disposition: inline
In-Reply-To: <20240614064553.21614-6-glin@suse.com>
X-ClientProxiedBy: WA2P291CA0009.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1e::6) To LV8PR10MB7920.namprd10.prod.outlook.com
 (2603:10b6:408:1fd::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR10MB7920:EE_|SA1PR10MB6637:EE_
X-MS-Office365-Filtering-Correlation-Id: 844b4796-dc3e-42c3-6890-08dc8ee04f64
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230037|366013|376011|7416011|1800799021;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?mG2fqmaIqu2VbJOkP4GWQFMZwYjRFJH3Mlww+MDq2h40rvBFgglDedkCly9u?=
 =?us-ascii?Q?ytTD1adetpDdOwN/ag86mR4OGh1Bb5I/fxja+7AxA0knjRn2OZIZXwN814VT?=
 =?us-ascii?Q?j7NmWFcLbltDocRZEzoTSLc21MPgLzwRAH+z0vtQ8vYRbR/WtCgNXEV9VZ6O?=
 =?us-ascii?Q?/Eji7ABc0KZzAEs4ZkeSo4SDELY6XarirMeT64ncNpWToTmrNuMLfJaITnzy?=
 =?us-ascii?Q?cfby6OkmkGH7zz2N9TCeVwTmVt4DPPeaB/HTLJ/vyeMJSQgE1J6t7MI77aaK?=
 =?us-ascii?Q?Xbls8x8kxrRdoAEdV6M/qBilVwfdHcxD3QzpVd9kRVvzcCiw5Al1ooCI3pun?=
 =?us-ascii?Q?f5Kn49zPL7ws5g+4JjN+bftzf0hDfq/COL3UqlSxbbiHCrIwDpLmeHUCktU7?=
 =?us-ascii?Q?LrMqIhrUNWeGmM6iu2PbkoGUEiGNJQSI7nvcQZvHX6zmI49oB+Z3+Gd1j1ur?=
 =?us-ascii?Q?mL6bHOKiH7pkSB/LngLnv9XMZeyNkTZBsDecWj3HGF/aHqQgm8gPXVV2Peqo?=
 =?us-ascii?Q?GoAZgNYlH9KEaEs3RzVGz2TUNYOhpGjjfrO2utDB8hYXt1Set3jaDWJD3yig?=
 =?us-ascii?Q?sByTU9fvhNol8dWVfu3LMMahwYKJzRbPjr/D06AMnLxuos1yWUFkMbcdSluC?=
 =?us-ascii?Q?yVhJIiL+qDpU+n2MF1zwmjvv42D32pN12yovNM8GWU0uENWiPy7jQkl+Q9SW?=
 =?us-ascii?Q?vpw2ez5Wl2+gA7l7CnSBVt2ArzDsmlBt7GBS3JWEQ6P2BnlvhXph4PFL7kqN?=
 =?us-ascii?Q?vAwhB2jZZRrf51CccXOmDTilM9kE3kys+Qv90CG1gtO5ctAw13okP2YdsmOU?=
 =?us-ascii?Q?nXHRJhPUiqysZnjYxOeUrwfEeoQeODkffx913e90RkZPL7FAjwDxPS2GpIYi?=
 =?us-ascii?Q?HQ1KfZcLs9fNSrafFadw8q70WMGfoZHTBolUt27yFH/lEASBAIOgAnQseAQi?=
 =?us-ascii?Q?mSXqZym3PN64enX49PdqxJVZgmOWQ0BRDHZ9UKnWUvH86BIY2/UC0fu7b9TP?=
 =?us-ascii?Q?FeaIqa+bY3L10ZGyZCRF6q4WWsEKNvjL1DIQ8cmGzc6mUSiOdKkf8QHM7Gv/?=
 =?us-ascii?Q?g15GeeyTJ9XXVIqew5ATldhGmJbLtIxwYO7AeL8F0VrQWB0LfARsi6xTM+KI?=
 =?us-ascii?Q?9mFCw43Dr9JQwmaszJD0Al+xSa+Nesw/FdPIENw4iq8HR/Xe5njBSZ0WLYXq?=
 =?us-ascii?Q?JebfRJAgEqP6TZZYBjgP4bzpfxpkoT5ePlPFTa0FAUOB52kXeMqx1Mdhn4K5?=
 =?us-ascii?Q?mWCqxF9YKxqWpqg7WGhd8eMPLGP/ZlgDNto0en9vvrQtL/InAKb5S2+Op2i2?=
 =?us-ascii?Q?yJVZcFQRtVeBpJcatemV46gA?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8PR10MB7920.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230037)(366013)(376011)(7416011)(1800799021); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?NVbVJ4bAjBYiZihaGxwRNzfweIe8czuIz6v3CLKNPX/HEi8VZ3ARvcmAHR51?=
 =?us-ascii?Q?YRtYdtqpQGqyjOp7yuL0DQLErkOx7K+GWTxJVGUShTH2xB1Em2DGW4JsU2i3?=
 =?us-ascii?Q?qj3XG9fbuzmkV5WWk5xCz5JE1j+yBSpPz0VPnCbqSKbk+XWMeyIS+lfl7KJz?=
 =?us-ascii?Q?8WYrps4NkhHhdoWdWhY3fl/wWuUOMgR8nOKRn+ynN73znMzGD7VjZORo2s5L?=
 =?us-ascii?Q?zm77Uz0RzH7vRAryJt+KLqK9Q3MrLzJTXhNtA3oWyBvI5lIxk0JkMWOWqY6c?=
 =?us-ascii?Q?0iUzrmSb4irjod9jIxUKRSUmDg1kY3LfiMaDa7wnT8ncJRq+HXX+pU2q+0R3?=
 =?us-ascii?Q?5cGy8cd65WLDBKSCisdOv83gsdCjpdzgH9hFVHzOXFE60FaJdvqQfbxpWa2I?=
 =?us-ascii?Q?qWAzHMzA9nZjh0Ily5cc6jL7BQpBiI2WgaGSpjILPw3wRZkiXcKhFrZM+xTF?=
 =?us-ascii?Q?R6+/Qsedzs8JjrcR022E3/I2LxOhCJE6BWtqn1gEQbAZUba3qqctYh6LsR/5?=
 =?us-ascii?Q?ejmsNPgboF8Fb2akN5CN0nWa2XKKEqhXLcz+8NUVgs8OynUiprDjAV/Mqmu9?=
 =?us-ascii?Q?yhy44H7hcniHY0AoNlFotzZEpRq+Ksg+W8uucP0gF4EQwdvowT+fNkies04t?=
 =?us-ascii?Q?nTlrxm3k/SZVc5JhDJHXqTc9YEDSLHHmK64AhDiGWZsjUJPUx/5d5Q1XGtih?=
 =?us-ascii?Q?njstrXWGKrq/A+PnHw9AlhG7J/IPYOBN5bMgg4KynjBkO9UUX08O/+P9jkSK?=
 =?us-ascii?Q?zSYfQskore3K1uJtHvmhfzW+BVLZJlhzFdSjeAheexx76qyOfod+iot9BCnW?=
 =?us-ascii?Q?tm1WZ/ODSIvbH1/aoGlZUQYzgNGveAAzZiOYWrkMBYsjwead3d2fMCxLAV18?=
 =?us-ascii?Q?4m0jNr8zjzaQolj2D4WUI0wTU4kfGXpC27RCMS3J0+ffvXdEkgEdcLbzD7uU?=
 =?us-ascii?Q?DRN1XWUXRoYsMfWTihXWDaNotRIWtiMJ8btG49/+wkCpcCu9O8KZzhF9/E7G?=
 =?us-ascii?Q?mCxMhutVSWgRxZq2zibMMiMcpTE9HNyN113VKNXGVyRMipu15VQblSTZ46lS?=
 =?us-ascii?Q?82zwD6yFSJmuBk6VIH+qjczg/XxQqdX3JglS/imFffHqkjip1zZ0z0wHjx7T?=
 =?us-ascii?Q?8DiICcQOfNKr9JK9uSFdHb1uXzO2abH96EpTTFxHQpRYZ5xIkW9khOHZ8Bor?=
 =?us-ascii?Q?iyEdVyp5YN3ALhcoGnaOnlYbxTC2d30cWWZfClSIcTNtSMs0Xd6Kp16fVqQQ?=
 =?us-ascii?Q?K0PGcvbme+koBCYcwF08MFGtjCIzcFLXsTUqiV03ucg0xxXgK8Lur1cgyE1X?=
 =?us-ascii?Q?dLalDFsimdOKmBrEMHwMSEgcf0ZMz06/3Jl7eSoi/7UBVvrQMzbtw321cmDx?=
 =?us-ascii?Q?jU9zmjQt9JHmdkqYA1xTCa2afHWPWxUad0d27FbqJJeGI45X7p+V8Yx0lmGC?=
 =?us-ascii?Q?hqPiuFOgLqFkqFqcF3UWOMi3Y55XmgFFitDUczNyq4tnDpxfZUKjvKHTW2RJ?=
 =?us-ascii?Q?zCjODLZRhnEMkSQtb7OWRUPyV9H+6aJx0CMkUFDuZN3smD5OB2HvX/fjahAo?=
 =?us-ascii?Q?HGFhUQ27+j4UEmouuS5893SfLySkRuhpTTQiBfwR?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: /fL/1v9JaIyLF+dbVyVPNR07svIw4CyHVaBBsY8O3Wvgg20q22EYK2RYUVnNex28guEtcHSYba40PGxwpNs4nr3/1mw0JbY0mlJ34gBkubucSbJfmXx/ZsOI2+w3LkiRr568ck1DLYjYtrbMUSgEWD3Ov6M279yoIQPHwAWNAfwbwjs/ov3fNei9mgOARUPUlpVT3oIgSPjU4w5YQxVG1ogaSM3c0w/mcjD9DoPjlq19fgCv+h6ZScJNGtnERpIrEvrWDNovN3yYN7ur4UwUC4j0ipkRnrw9oHJAUKdVnxPt5u+3oqFWsbrp8jQhR7Az2ojOys49caBopsR+7Lv4NF91ix6deAnJPnOP7+pdPZKNcFpaqjEqgPC09ESesKPkZCo4MEehuYR3v5mf6moiTIJfC6pytNE/VU3OZGikHY7wqSAK30HnmJRzrL3tw7fG+h4uRP0fo53IV/ztAT8zOjlql0jY2h+YASjelQHI4eO9XYDOxDeajmftfFfHZY9PUW6CZeJ0IJex1HAQZ3Q7mzmVSzADSHfkhahh5PL4zlKlGgCsjtyM6Lt25M4zXeGCUfUI1M2gIpors2m5qH/AP1BCn6C1j+TFz8XVrikM0qk=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 844b4796-dc3e-42c3-6890-08dc8ee04f64
X-MS-Exchange-CrossTenant-AuthSource: LV8PR10MB7920.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Jun 2024 15:15:23.6429 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TMnXx/lDnlwvMmg8U/EFBr+mToiliY0JH2IBeT/STB+D1mUd+ampAzGUxGnu5ZRirQb97YvUOTVStX4oDbai/Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR10MB6637
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1039,Hydra:6.0.680,FMLib:17.12.28.16
 definitions=2024-06-17_13,2024-06-17_01,2024-05-17_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 spamscore=0
 mlxlogscore=999 adultscore=0 bulkscore=0 malwarescore=0 mlxscore=0
 phishscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2405010000 definitions=main-2406170118
X-Proofpoint-GUID: EErahA1hhQ-pw0rCEBVRl3Db6JAymqAs
X-Proofpoint-ORIG-GUID: EErahA1hhQ-pw0rCEBVRl3Db6JAymqAs
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
From: Daniel Kiper via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 The development of GNU GRUB <grub-devel@gnu.org>,
 Hernan Gatta <hegatta@linux.microsoft.com>, Daniel Axtens <dja@axtens.net>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gRnJpLCBKdW4gMTQsIDIwMjQgYXQgMDI6NDU6MzhQTSArMDgwMCwgR2FyeSBMaW4gd3JvdGU6
Cj4gSW4gX2FzbjFfdGFnX2RlcigpLCB0aGUgZmlyc3Qgd2hpbGUgbG9vcCBmb3IgdGhlIGxvbmcg
Zm9ybSBtYXkgZW5kIHVwCj4gd2l0aCBhICdrJyB2YWx1ZSB3aXRoICdBU04xX01BWF9UQUdfU0la
RScgYW5kIGNhdXNlIHRoZSBidWZmZXIgb3ZlcnJ1bgo+IGluIHRoZSBzZWNvbmQgd2hpbGUgbG9v
cC4gVGhpcyBjb21taXQgdHdlYWtzIHRoZSBjb25kaXRpb25hbCBjaGVjayB0bwo+IGF2b2lkIHBy
b2R1Y2luZyBhIHRvbyBsYXJnZSAnaycuCj4KPiBUaGlzIGlzIGEgcXVpY2sgZml4IGFuZCBtYXkg
ZGlmZmVyIGZyb20gdGhlIG9mZmljaWFsIHVwc3RyZWFtIGZpeC4KPgo+IGxpYnRhc24xIGlzc3Vl
OiBodHRwczovL2dpdGxhYi5jb20vZ251dGxzL2xpYnRhc24xLy0vaXNzdWVzLzQ5CgpUaGlzIHBh
dGNoIGRvZXMgbm90IG5lZWQgRGFuaWVsIEF4dGVucyBTQiBvZiBjb3Vyc2UuIFNvcnJ5IGZvcgpu
b3QgYmVpbmcgcHJlY2lzZS4KCj4gU2lnbmVkLW9mZi1ieTogR2FyeSBMaW4gPGdsaW5Ac3VzZS5j
b20+CgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4K
CkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
R3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMu
Z251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
