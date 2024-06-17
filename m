Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3388DC27C79
	for <grub-devel@archiver.kernel.org>; Mon, 17 Jun 2024 16:22:16 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sJF7A-0004uz-EQ; Mon, 17 Jun 2024 12:21:52 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1sJF78-0004uV-8O
 for grub-devel@gnu.org; Mon, 17 Jun 2024 12:21:50 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1sJF75-0002bd-JR
 for grub-devel@gnu.org; Mon, 17 Jun 2024 12:21:49 -0400
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 45HEBRcC026021;
 Mon, 17 Jun 2024 16:21:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 date:from:to:cc:subject:message-id:references:content-type
 :in-reply-to:mime-version; s=corp-2023-11-20; bh=lGuEb6Ie2LFH8Ho
 PPjk/vT0MA9hOVwfD04VZf7ZTdgI=; b=nbtzAEQCZjkYkZUhPLvgbAURTNMRyz0
 95q4GPjfFXa4O0HSmPVtBqeUHDonfOfMUwbzAJXG1hXeKzu4zWGCSpt4vF6xELIl
 MbwyrPpJ8th1KjYNTGNeKoJFP9zC3YxnPujL+N5SWJFQgjO149jPbaAv7SXmocLY
 V3Pltag7mqU6M1XSMJjQzrw0rGNjQtZjqBuBCxVximseJ19v+N+ZWl6QV1s2qMt1
 EdI34WdPe5ncW4HLl8/P6+qF90OeBImpcvv3he+eQSiqVPrIf0Skk/VnaECb/ESW
 P4RzoFEQJzdU6d43tw59CuFaBWY7L+zwq9B8wEaPGg96jXS9kj+TGkA==
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3ys1j033m3-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 17 Jun 2024 16:21:41 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 45HF4BOu007136; Mon, 17 Jun 2024 16:21:40 GMT
Received: from nam12-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam12lp2168.outbound.protection.outlook.com [104.47.59.168])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3ytp8d74ad-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 17 Jun 2024 16:21:40 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=XxP3MOdXD7dIQN3zsfYLDY9FEaGB6wcAqOqFELW8tqBQVENRI3wk8MiMXn7ZGlAV5mBb+VRry9BG1gkIb6LMoj05n5sjO3Wd4s/y5j4hjTNAZhj3O7JYQIx01VA65mDqRQ8ft/xjHt3+nDszSKuFzNr5TQdWoUtOdz0ndY/jkzwVvdPG+KD1AQ5IvcLj55G7InGmGt1PnZ5u4kBiWI4TnQUy2SyEtFPld1w0xPbi02PAjvly4P03lPCmiJ50qc68IR/3ZEDCB7o+IBrpyYi/aqBlT5ykKjDvgPw507ZSAn4G+LopDPJo3NTYG020wg0+In1UUF6btH/r4mIz94FOUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lGuEb6Ie2LFH8HoPPjk/vT0MA9hOVwfD04VZf7ZTdgI=;
 b=PwANvXa6HKQANNIc5xS2p/lIiwYnrcozxjqUJpRc/7Ao6BCc1MJsudsON8pj47B8OC4ciMMqbfrMXeYQOe6W0//dfRUngO2kxbWVCM1Nv+nxZRzWRA6GncO4FGjn1CekbyUhwri1+MuF1Gihsegb7BZ8QuThybnlJMcffOiiAQn/qBuyM7Ak1FcH7+CFBjbArrJjJvC2iPYVm9BK7AZh9Yx8n6DkgE4VYBFnLwiSXVQmwpXlxMrFKpw/NAWabmhsxKs96Nxa9ESx0Hx6YBuEFAegO1vDg4jjTDsLzypJ8sGqw8xCOBSAg545DqT3cDvPiD4W0Hn/Qkh9mBOaxUsSgQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lGuEb6Ie2LFH8HoPPjk/vT0MA9hOVwfD04VZf7ZTdgI=;
 b=F94EDgQVFUcm6aE5kIrrw75/0qsGnzyZ6D+OtJEtV2GgpXIfGrrqnPKRx+dD9zGYUOeVfFZXIPZNNmsdqjB+q65rBWH7kD0fqfPoIExLCylrAbsaVpqK9RRiCv9ugDYDyxPczqkGjFfA4cd9cMjCDGsCVShYvTa8fPVsNOZMxi0=
Received: from LV8PR10MB7920.namprd10.prod.outlook.com (2603:10b6:408:1fd::10)
 by IA3PR10MB8186.namprd10.prod.outlook.com (2603:10b6:208:511::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.7677.31; Mon, 17 Jun
 2024 16:21:38 +0000
Received: from LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::c7d2:7ee3:c9c8:296e]) by LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::c7d2:7ee3:c9c8:296e%4]) with mapi id 15.20.7677.030; Mon, 17 Jun 2024
 16:21:37 +0000
Date: Mon, 17 Jun 2024 18:21:30 +0200
To: Gary Lin <glin@suse.com>
Subject: Re: [PATCH v17 09/20] key_protector: Add key protectors framework
Message-ID: <ZnBiioM76Kx2qEIL@tomti.i.net-space.pl>
References: <20240614064553.21614-1-glin@suse.com>
 <20240614064553.21614-10-glin@suse.com>
Content-Disposition: inline
In-Reply-To: <20240614064553.21614-10-glin@suse.com>
X-ClientProxiedBy: WA2P291CA0027.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1f::18) To LV8PR10MB7920.namprd10.prod.outlook.com
 (2603:10b6:408:1fd::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR10MB7920:EE_|IA3PR10MB8186:EE_
X-MS-Office365-Filtering-Correlation-Id: 7d329b40-5798-431f-be7d-08dc8ee99044
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230037|7416011|376011|1800799021|366013;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?QCU/148768JLgFnNnsIM1hGWWd4wUlKAd7QCXr8eMAk8Nt0SpK4RwOj3DgK9?=
 =?us-ascii?Q?pi08qsFz3LrCs6tF7D9IwCMym0eHERCsRGHvbmhXlBkYaCQltW7mvyQad0ay?=
 =?us-ascii?Q?cMhgDQt+O1qWER0EJ9CzhyQgmHSZ6RIzVfnDUHJ7nR7+xKkVOmkZ+IaHJFmA?=
 =?us-ascii?Q?ATjuBQrWOrmhHkfrY3977B9zfHaN56CMw/VR0C97DVYGZg6usK8zp9Bjvoly?=
 =?us-ascii?Q?hnUpm+vtifyagTTnfMw4pV5Dc9C7a7lmYlmf7/dYbiC4BTvqGKs3Mh7x7aJS?=
 =?us-ascii?Q?OJvzRm9iNBtYf04UouR8VdMYi5VS8Y1jUB1Iz1dFZwKDPKvoS/qUGeeL+N4U?=
 =?us-ascii?Q?7iA8R50PiSC+d0H4/4aWhFl9QCuZiU6H3Hm++uH1THBTviXIVuOfEEimo2lY?=
 =?us-ascii?Q?/zPo7bJwXmoLIGyVsjJY1juUG9DhbTWUhSRdVaea/opBbXh1/MrSH2RRSCxm?=
 =?us-ascii?Q?3zRQLkXAv46iSPFZnmKNOrwNGBnPIF+JOP2gVAMI9UqcpiqukbOSNWB6jd1J?=
 =?us-ascii?Q?VpYJTId8cXzPr5td5sDm4pTJKZcxjfZkar/1GDd6FuWjjub4dJXX0LfDSmCf?=
 =?us-ascii?Q?58kQtcNQ4TtqpVbs/zeSExOJlKD00Z+4xlh8b1CPHVm0qxbKaQSUUnSAoO7p?=
 =?us-ascii?Q?VT1VGYvpbMCKc5ID+NGmFXSnlzJG3lj1ilrX8mgbihBa9YwtIH+Rolq9iq0m?=
 =?us-ascii?Q?DHdi/hoDD7fn+n5Iybg5haB++S9jBxQDFTw50B/spUg9wxLUb1ofBltgQ4Mc?=
 =?us-ascii?Q?B5vF+5pJeBLp4zEBSNeIa1D1cUqJw/teui87eQ6IdUT7Rl3gclRVJG7UvR2T?=
 =?us-ascii?Q?jlLY8OyoZurLI4U85fXIDEmEdv9u9NbT0B8rwXqGqDCi7Y3BD7eNt0gPazJK?=
 =?us-ascii?Q?N63R5ynj+m35BzuxyXESnDOj/krr36/52bJX639xuogrPJcr1uCtPMIQ2mQq?=
 =?us-ascii?Q?vS2xxqr9FsAI7iE9XPxW/OekBbiSCtizcCyVEBaQIbd7hkwD+u+DyGaoraDE?=
 =?us-ascii?Q?UXJuWMy7ou/y7YINjX46KwTJO4zLz3dub2l36NCq0S4LlBdkeDWK9d0uME7G?=
 =?us-ascii?Q?wtDIKSbUNviCLmR1SDqM6nMUIm8cLafomd+kIT/B4K9E805JbP1phXIZgaDb?=
 =?us-ascii?Q?DG8rhSCg39dWWCcmcsMx5adVsh4Cyp+WbLaK1tw+C5JcfTHPiEHFhoR/5QAO?=
 =?us-ascii?Q?C6+bKNDtSI1eZDJXHe7rCGTtoO+YSoMh10Gnden6ntuyQsfxTBUB3/d2tnwp?=
 =?us-ascii?Q?cqStMnveVDfrTDyE+7Xd0HXo1UJZrvEZG39b1ZaOgYdOw3bDgTah3QmNgP6b?=
 =?us-ascii?Q?Ku2eGMK9wSrsynnB9+7VPMy4?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8PR10MB7920.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230037)(7416011)(376011)(1800799021)(366013); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?+FuqVFregLKNAG0DaMgZbWooUdEXjzyCPQVBCFSxOtlblTsUOYWJba6X0jXn?=
 =?us-ascii?Q?c/DTHQMmcVBZdEVgv5uMwYkoY2NdsDpnD2LGG/1jJeLs+4j/ro5xaapdbZdH?=
 =?us-ascii?Q?Kyp4LJuccfbE35ZvYL54KlEgMbs+ouhblhYu3MaVyiu2NM6oRCPkBU5UM0qT?=
 =?us-ascii?Q?rCGMGSWTPOxABAgQKUYIi0RTl/gmqoBCrl+umX5E53HOTBkEUGF/ZkoI/1js?=
 =?us-ascii?Q?ajjpeJqPCxITNdCOHVDxtwJTL0YYOcVMSzLttfy8YxeIrJOf4SH/m7YEvZOm?=
 =?us-ascii?Q?kOFSIt6tPsJcWogPWeN+HucKewq6REMZV5iZxsnpf4jJlZ0c+kQbh/YmddPp?=
 =?us-ascii?Q?r8tT/1yvae/u6zLcXZtib5sujWR3TPNqjTVpAlFQHbR5WoEM62auEeoYjXh3?=
 =?us-ascii?Q?IuTW/YQkhvKP2Ge5boyfurwixPaCmdX0ns5PBwFdnTy3VWWjIyqxAmVhvHvs?=
 =?us-ascii?Q?2gTuYB0h6PJTeeBQM8c2+c0U6Yo+gqSW9mPxPkGj8Db9ixe0r+VF5Nlxx7sZ?=
 =?us-ascii?Q?us5edQOMv2ZTf3Qt3pe+si6hbaakQyAS5PYGAtW8mCT9H5Vkq9eK1fJmmPFv?=
 =?us-ascii?Q?vFBi3kWlfU/TnBS2yAKTSD7k/eKQGfMRCIUXVOst3YVXrdYaDJl9Sqn1m8Tj?=
 =?us-ascii?Q?CtU2P8BrM7xvzvlHAdldOhRi+StOizTnV75Jfw2i7m6GdgIF1dAm+bMq/Try?=
 =?us-ascii?Q?PaVEdebwJC8KNJCU936Q6SKa1WTvSNW7UT0TbbhzC3konJthyM4hBtPOiLKp?=
 =?us-ascii?Q?L7SbUvpj4VjN9YKTD9gxKdMj66YbCyFot6s8e6xkEeNNb4FXqtScdXqzxwNX?=
 =?us-ascii?Q?KRs9cuZYeFhULaWbQRUqN2ZqcWWgAL9lrSgYktaXxiTZ6QEP/Izk/n168R0Y?=
 =?us-ascii?Q?wLFTcvlx+KynFnxluh64Fmx/57A7bewSYSeYIL0CxVRcnhm0N3fe96J6dYqI?=
 =?us-ascii?Q?OA+u+GjWgUO+adeV+f6CkMBy4wqecA/lpX4fNADYkCUv4sH+8BO4Haji1tLH?=
 =?us-ascii?Q?gjfdrgEvKp27gnxeqZ6REYbJxBMOwmfXb9EXWDh7U7STLBXqZa9XiYI8YiuC?=
 =?us-ascii?Q?PNM0TpSsKMel+ZZp4uqbVsCGQu/OLBhlLGjGAykS7BKu/JODzDmFjUdBfhqp?=
 =?us-ascii?Q?OZHjTgaSTkNGH/yxoYtc2sw9Ps9fXs8WwX3jY8oQzt/UeTfOkgMeMo+SrMzD?=
 =?us-ascii?Q?JjcIyYHusrjslgaj3ACWVDrwd9UKbYjU4YYWZ5RmB5OmxFGJYh9bBCHN+B5G?=
 =?us-ascii?Q?YqkUGYy5Z8DIQcjaI4sDINlVcqu5edpbX1/VD3uG2ovm3DfRBvTlJxjE/sJx?=
 =?us-ascii?Q?F0JSTme5s7ZUJe5sh5X0/USLKOD7ltS4Pj1G/TGrYffPkfpYVi06LQHjOk/n?=
 =?us-ascii?Q?b25ajzIwH9m011sFIEWdEigS0eYV60INQwrfKDryBuG75Inc8qg5xHdWAbeX?=
 =?us-ascii?Q?93qu1EV3yrJ3GTzHeRb/Jv7mJ3uFi27jRyp9VqOfwpWuj06C4oJvqhr+bqku?=
 =?us-ascii?Q?gzMl9z5QAMaoBj6NjEP6IlaMlcQg6rC9YHz+nmzvVjUgAq7TOM/mbrvgv4oI?=
 =?us-ascii?Q?XgFtE3XETE0++BaRHAGXGMCe3ZaYtgKWMwUXl1tU?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: ffuTOJtnfNwuFQAB0EGT6kkeSY8hWrmfrejwnIgwCfpOi9AKX8ELM4ZuDX9g4Tr6DOckqdF+/+J9Pp04CPFqMTT/rxRjAOR6he4s7z6G+4c2ysTYEf38uKun/Lg78o7fSlrTPrV5vHsfSSqEIU+JAKS6OrXMFvhr+HSTpa1iehEmACnfci5+m4oG46wCjknTVLcm2YDtQVUYfu3lkGiMwk6tOjdQPHN8lkt55E4yzOYgRBUufKf8ikuU6DjkIabTOsAOnQ7kmy9Ncs7aaby+1eFsU67p/3j4Cya6lEZguql29bd7377xQxaFVzA7JTePtVppe30k3GNGR6mqPVHpEYr6vOIIm2RnKbKB2y2gk+XHNopx457OnKEXNal8+sRb1Uv4NIRw0vPNzcYJsdzV5a/3jtsdlD69EH9Ws7pm4150itNWLWZSwUncvUqEBSkzv7s3+0sD89a0EC1aJOwoa+AaC/Yi/n8oAX7oU+8VX/rIC0FfT9+gJfnXN/F1CteY/D8K/0aAVVs5YC19zc9FJSqLZugRyoN2u11+OAES/X3oa6lx19KHs4cqNlvrhL9GjzAIZiuTi3q/OupV3aR6DQxP4D4OLlCMHtU6XpwyVms=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7d329b40-5798-431f-be7d-08dc8ee99044
X-MS-Exchange-CrossTenant-AuthSource: LV8PR10MB7920.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Jun 2024 16:21:37.9607 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: EOa05gRvuFKSFU0GV1Du2tT18YiQkU4eMEIletOabDUSMPgS/uZ5ma7/S2ShRAL0QLTva346BZMPPtylhdK8NA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR10MB8186
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1039,Hydra:6.0.680,FMLib:17.12.28.16
 definitions=2024-06-17_14,2024-06-17_01,2024-05-17_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 suspectscore=0
 malwarescore=0 mlxlogscore=999 phishscore=0 bulkscore=0 adultscore=0
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2405010000 definitions=main-2406170127
X-Proofpoint-GUID: VOI8zzKGUfaeULN_EMm7zR7PM_BPyAb6
X-Proofpoint-ORIG-GUID: VOI8zzKGUfaeULN_EMm7zR7PM_BPyAb6
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 Vladimir Serbinenko <phcoder@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gRnJpLCBKdW4gMTQsIDIwMjQgYXQgMDI6NDU6NDJQTSArMDgwMCwgR2FyeSBMaW4gd3JvdGU6
Cj4gRnJvbTogSGVybmFuIEdhdHRhIDxoZWdhdHRhQGxpbnV4Lm1pY3Jvc29mdC5jb20+Cj4KPiBB
IGtleSBwcm90ZWN0b3IgZW5jYXBzdWxhdGVzIGZ1bmN0aW9uYWxpdHkgdG8gcmV0cmlldmUgYW4g
dW5sb2NraW5nIGtleQo+IGZvciBhIGZ1bGx5LWVuY3J5cHRlZCBkaXNrIGZyb20gYSBzcGVjaWZp
YyBzb3VyY2UuIEEga2V5IHByb3RlY3Rvcgo+IG1vZHVsZSByZWdpc3RlcnMgaXRzZWxmIHdpdGgg
dGhlIGtleSBwcm90ZWN0b3JzIGZyYW1ld29yayB3aGVuIGl0IGlzCj4gbG9hZGVkIGFuZCB1bnJl
Z2lzdGVycyB3aGVuIHVubG9hZGVkLiBBZGRpdGlvbmFsbHksIGEga2V5IHByb3RlY3RvciBtYXkK
PiBhY2NlcHQgcGFyYW1ldGVycyB0aGF0IGRlc2NyaWJlIGhvdyBpdCBzaG91bGQgb3BlcmF0ZS4K
Pgo+IFRoZSBrZXkgcHJvdGVjdG9ycyBmcmFtZXdvcmssIGJlc2lkZXMgb2ZmZXJpbmcgcmVnaXN0
cmF0aW9uIGFuZAo+IHVucmVnaXN0cmF0aW9uIGZ1bmN0aW9ucywgYWxzbyBvZmZlcnMgYSBvbmUt
c3RvcCByb3V0aW5lIGZvciBmaW5kaW5nIGFuZAo+IGludm9raW5nIGEga2V5IHByb3RlY3RvciBi
eSBuYW1lLiBJZiBhIGtleSBwcm90ZWN0b3Igd2l0aCB0aGUgc3BlY2lmaWVkCj4gbmFtZSBleGlz
dHMgYW5kIGlmIGFuIHVubG9ja2luZyBrZXkgaXMgc3VjY2Vzc2Z1bGx5IHJldHJpZXZlZCBieSBp
dCwgdGhlCj4gZnVuY3Rpb24gcmV0dXJucyB0byB0aGUgY2FsbGVyIHRoZSByZXRyaWV2ZWQga2V5
IGFuZCBpdHMgbGVuZ3RoLgo+Cj4gQ2M6IFZsYWRpbWlyIFNlcmJpbmVua28gPHBoY29kZXJAZ21h
aWwuY29tPgo+IFNpZ25lZC1vZmYtYnk6IEhlcm5hbiBHYXR0YSA8aGVnYXR0YUBsaW51eC5taWNy
b3NvZnQuY29tPgo+IFNpZ25lZC1vZmYtYnk6IEdhcnkgTGluIDxnbGluQHN1c2UuY29tPgo+IFJl
dmlld2VkLWJ5OiBTdGVmYW4gQmVyZ2VyIDxzdGVmYW5iQGxpbnV4LmlibS5jb20+CgpSZXZpZXdl
ZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KCkRhbmllbAoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBt
YWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWls
bWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
