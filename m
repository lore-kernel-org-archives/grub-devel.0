Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 90F21CDB47E
	for <grub-devel@archiver.kernel.org>; Wed, 18 Oct 2023 16:10:44 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qt96u-0002ua-L1; Wed, 18 Oct 2023 12:09:28 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1qt96r-0002gj-WF
 for grub-devel@gnu.org; Wed, 18 Oct 2023 12:09:26 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1qt96p-0001Xe-Lx
 for grub-devel@gnu.org; Wed, 18 Oct 2023 12:09:25 -0400
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 39IFT6CB004327
 for <grub-devel@gnu.org>; Wed, 18 Oct 2023 16:09:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2023-03-30;
 bh=+ALaCoZRVaYi1nJX/i3PaR0oeuPsNNIpOYIq/prRELw=;
 b=U1M7XBuM1lgCs59defRNoFPdDellOfWn9Lokmz+tuaf6gsM9MpfPTE8Gw5eVUmwDAfV3
 CGuPiJnFszQQ+BJt5RMWbXNPBO2jcIIHs0vgWZOdZVMv5PYXJcZWIFYAbqCw220jE2iI
 SHVTX8UQ7WknCbyZVQLTVsATC+skrl5/W3XlbnWjpkvlB87QG8IbEoJfECcNyJZ3vwWv
 hvEpm6LaGx5lQisU7r03nsMUhD311E2OzLr1JtbuOW4VA/VzBdSP85l6ntlD27ilKIJ7
 9Xri7tDC9qSFR7iGI16J0qFryidRXJOdxVsc7x5dvccJA+fD5p4ImMqLAxLPFRymiNyG 5Q== 
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3tqk1bqwge-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Wed, 18 Oct 2023 16:09:19 +0000
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 39IF4i60040672
 for <grub-devel@gnu.org>; Wed, 18 Oct 2023 16:09:18 GMT
Received: from nam02-sn1-obe.outbound.protection.outlook.com
 (mail-sn1nam02lp2040.outbound.protection.outlook.com [104.47.57.40])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3trfynydgm-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Wed, 18 Oct 2023 16:09:18 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=SzRI1UhlJDzzeIHdnQ6s+OdF+2vzDF/SOiZgG8WFFo95dkJZtZWgACi7AI6wIcrTLnp90Xx7klzyTBo2NOs1SegTlSr6cU11tXTZreTL7PgkcnVwG8zOXe3pxrMdeIPpJN90qWfUmrB1OUWjDKEvW1Y+Yh4iu3JrtvU3PJEDLGlsg4+aLRUb+mGYu+pqQp2WFIn30uRZqDf4/7Tq+d4i1gd84KLPNZdN956q1SLupCNw4SkJQA0b0fQFAl/obSXSH+bf6C2PtRVP4Sj9klOmlQU/B9ceJTjaemKUQSeVNIduTG8tyPNVj5K9nmM4CumGvT3UtufsD44g3jfN/Zn6gA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+ALaCoZRVaYi1nJX/i3PaR0oeuPsNNIpOYIq/prRELw=;
 b=eak+yB7Nj1ZKFWlSCkp5FNR+yQ1jQlyZGIUQpt3Dv630JQ5B0Nb5wOCkWbw0AFekJaDN/9CD6LsaMbmFh0HlkKffrFg4M0mQCamsiYa5JCkvEfWbzQ7rLBGhqTfreiYJo8/OC+k/6rV+nD02EYj6gd9Ykiwv2b8dfbkJvgG4mPuHgApHK3TdKz8AOuMEjgs/Bt0QmhxibiAfB6oJhQnKSZP+mhFCXVUwPxzBuySsyYkLepyt08y6AAdJ3y0Oz09y2rlI8Z/wLG/d0/z1KjgJNxkPaQSLNFXLikApsoU2AqWhcafRx+FoaitWK292bLiZrD0UOIHYvxdol0jy4xbOTA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+ALaCoZRVaYi1nJX/i3PaR0oeuPsNNIpOYIq/prRELw=;
 b=gokPCHiDxGkBY6antXJlqUnt8lFgwAVswZbA8j+3q6EQJhC2xDfHt2yq4bsLDsZj4l4VXDGO078TQvXnd8BmKr2gT8wj3LKKsmy3EjPVOcL3FJ0PkCz4+rW1+AvVsghCjl8eWC7x1q34uptGOsLuJIiYIGO5m4QsMuimHnef51w=
Received: from LV8PR10MB7920.namprd10.prod.outlook.com (2603:10b6:408:1fd::10)
 by MW4PR10MB6371.namprd10.prod.outlook.com (2603:10b6:303:1ea::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6907.21; Wed, 18 Oct
 2023 16:09:16 +0000
Received: from LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::511e:308b:285c:4dc9]) by LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::511e:308b:285c:4dc9%4]) with mapi id 15.20.6863.046; Wed, 18 Oct 2023
 16:09:16 +0000
Date: Wed, 18 Oct 2023 18:09:11 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Lidong Chen <lidong.chen@oracle.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 1/1] fs/xfs: Incorrect short form directory data boundary
 check
Message-ID: <ZTADJ/lLcQbL3Zin@tomti.i.net-space.pl>
References: <20230928223344.4027957-1-lidong.chen@oracle.com>
Content-Disposition: inline
In-Reply-To: <20230928223344.4027957-1-lidong.chen@oracle.com>
X-ClientProxiedBy: WA2P291CA0047.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1f::16) To LV8PR10MB7920.namprd10.prod.outlook.com
 (2603:10b6:408:1fd::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR10MB7920:EE_|MW4PR10MB6371:EE_
X-MS-Office365-Filtering-Correlation-Id: 17a37ce0-d06a-4c19-05b4-08dbcff493db
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: Az4vLnO/lRxky8ZHNLipF4msLpmPXaB/1Od32ogXERTucnxkGjGfszTKgWyLcesHblwjzBzWvOhzKyb3DqFYtD1tmN0TQSRHouzZKlEOs7BZ0ZDsVOEZv4+KzrbS3GGOyIXAAFmAz04wbMlzvro/sw+5t4DcJRTPwYKwq28szTuJWZHGK8Rfy+9i/eay3hDSb5mNgC2Ps6A1P7aT2TAiZf0rq0cLhnabls4Z9GyvbAspn0pUYUMKZ+cijvAxCY6lad2o0VcsOKpxbasrsOgrdgil0ja+T3o9TmalIdoLMJExLmK5Uw9AH1rlUk1cii2IPmiLjUW0bf7wy+AX1IAm7MNERV4oGTr7vqKPkZmhrptfyvvpDPyXltf2I0QpFUXXLjBYOenJwMveINuarvvQoOeuHLMTCR0hPtyAh13t7z7cMJnyus4/ahmuIFKLcuEl2u3iL97DajBLCt8cSPPtkdwgr/LB8dgb+A7P74S0Eu8gREAgXRYXPzaZz/xEgeoKnl2wCkObxQe67xzFryfEvqDxTDqROlzWc0WvCn/4P1ISyt8YaH3jGeaFATKlhr+F
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8PR10MB7920.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230031)(376002)(136003)(346002)(39860400002)(396003)(366004)(230922051799003)(64100799003)(186009)(1800799009)(451199024)(316002)(6486002)(66556008)(66946007)(66476007)(6636002)(26005)(83380400001)(38100700002)(86362001)(478600001)(9686003)(6512007)(6506007)(6666004)(2906002)(4744005)(41300700001)(5660300002)(44832011)(8676002)(6862004)(8936002)(4326008);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?nD5ZJojiXVVCDz9oRR3nLqzUeImjt/pL9fmhYVC0RFJOVDMYd0lY40Cg3zBQ?=
 =?us-ascii?Q?dFpfF4y/0nuyxxTyLkmzHtaxUyUyvyWOFChPwvHOl4fe21RrdQiW/XfwKBCv?=
 =?us-ascii?Q?GfUAZyob9Cl5Rclrg+2y0uTkHT8FZYXFuaEOzcSqXcWnMoqEHHY2/EWZPqL9?=
 =?us-ascii?Q?GC6Ox1s+QMISqzzzNMgvN/vYHjKkJeFz6GZxIZRu86OYy9NAKj2STWOQZmUj?=
 =?us-ascii?Q?6oXKr0bsWQ0Tw4iubX+V9ocvcOz3UXUSxPjreVuKz5j1ASaAsWqIG521UqWH?=
 =?us-ascii?Q?yZwPhYVuEQ7Kj6/xpeAqTfryA9JqSP44Dl2QDGC8Q4aWcztEBGcZieGZ/TkD?=
 =?us-ascii?Q?JbQzh9tBiWbgU4guonpuhGBY0pbD7GA1hv3ve4lc4LaxBoUFnkX3qcVjO6lN?=
 =?us-ascii?Q?7FPvYbh+ltU2lhdEI1H7vZHrYwd3OxlmPH4CnwgC9aUYCjFTnOxWI83izwFP?=
 =?us-ascii?Q?6I0pS9JMIRVdGJxojQWoOdzHUbjxCtIh/RR234v2jHSpC7Rmosq7VfLMD1bB?=
 =?us-ascii?Q?b5On07/VvvQlkOZKXv9m+5XwIyYojt74V2l4fnhsN/5Qk75qKRMGEo8Y565y?=
 =?us-ascii?Q?HCfZuFIMQZlkuGZOZWrsZVCXlTB96p7Ao3rdOX0vWCDEnL8vGTTXjOjhgglB?=
 =?us-ascii?Q?u/itzHaA4GC3rz0JNUDEiqVQ2qb94v5PEz8fmy38GKSrD3lpxlMmhbPENtab?=
 =?us-ascii?Q?fypFQo2V8BnVzHB+ZZPCCx6A6hFfEGTngcKT/JVKmNwH5hK3jvb051Mh1LPg?=
 =?us-ascii?Q?ExsCWibnlashWu2TNOaZpOtcoO9e20XUk9ue+fRUGN3k7vKzanYPuU17JDyn?=
 =?us-ascii?Q?gw5h9xvFBH7pz65BxyUPUA3nTI4O5MWEzlOLCyjlRgB9DOkw+Xl82/GjpVbO?=
 =?us-ascii?Q?qvIVNpjby5sl9K1IAuLEopbK2HpOENkBB59gJk0TiQ1H8ZEw7gXCos/QU32o?=
 =?us-ascii?Q?D6pvMTwIR+nk6D/F4YJNMBDvh+owTtIS8txZF4pBOESiOjYrrPO6gRzOrFNF?=
 =?us-ascii?Q?o2ql/1ImafvFrp6stRjpKR5/0P4akfDdpksUB5YW+DmUlaLLGpWuQwTg8bny?=
 =?us-ascii?Q?BuqdZbzCuM1n9UoO01tdtKp6C/r6r+5ot4WEupQmzdNHiycsMO1O4QRBvoxx?=
 =?us-ascii?Q?5WV7LKkPa9hBPG8ZwKQRdw5vrpXcm21pZx56yU9FzSCvnCU+RT45F86EOb41?=
 =?us-ascii?Q?JuDgOf/74Bz3h0hEGopJn5dorr2EjbfSwI4fcITa1pF8aq9ze0SIyL8rvMxE?=
 =?us-ascii?Q?MmnKRTTUVDC1GQ5SS/wc6rWE/ofCtHfcHLCgPbQsXM3nZf2IaQlZoP4oDsms?=
 =?us-ascii?Q?D6NhBK8iyT4CyMzvJ3PqAfCW1unZ1a+zlEHc/TQq7pDQbkVSBITQ6LnKgfOu?=
 =?us-ascii?Q?FX4nSuaT7AaoBbvczhe+go3MlWD/FMLQtnlts3NifrLeOYbC9JspNIRnQ9rJ?=
 =?us-ascii?Q?Jf5xDYYAgsx8wTwtOrKx644NtPIhBPOpTyRIySF+h8sZN5zAZb1npgS9t/lA?=
 =?us-ascii?Q?3F12b2a0ibbTL1qR9Xe9iKGJJywQLzALO8E00NU6xzJI9qvgOiw/woY3avGV?=
 =?us-ascii?Q?mNoUBDw91ANFB6TmaArAu5jTSRnlmvdF0YedSxp7?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: 4bT1p/mYLVwo6hAMHnvr/NWOK/rIuegAXReZLSu1TZheyMfe+QBYzOtU8tNFkBbJFUZy6ClZ5p1VI2RUUX/yRlVnqioc9rICLZ2heUf4ccJpH3ZSeOkBDFRIJEwb5qYJIu+Yd93OOT/lutxgJyY1afdR4iiUaHNZlmhohePzdO5pedLg16/kHPBVuVEW9jFzxm4He+OYRgG5070Ao9tEXZjGktZKFKVvpHtIL249W56O4+xxYgkJu4MG51YubJiZp9gg5RheLwirR8tzmcbrLa3pU5JgieYlxz5EgvCPssZ/Qp022iAs6Z/lvByaxuqhJYNrX/12UfxVmL3MlVRejVpsMGR09nEZnsfDAK5C+y4egVP6OlvnK+pTOjmTQeI1601LvIE+vRIZSAWZseZ4u4Sbu1jvlv3Bqo7ZOVWRjTa8pqBI9z/htOInvuCRMktsfHdUFkkrMR+CowikyVmfe5jdVSJa5rKOQ+jJwsqutDrpJRchJ9TaRMU+wmx8YNzQ+7s77S9n0l3CeTwUNbKLrFFEe8HXK94i5BbHzhmXWRrXAeZNKtt3VnAZhpGz14p0sUUJ2mHfpyHdZsumBGYp7RnLhI6R1oRhSFsF38duW3h5yKBTYgDsegCvNQE+nLzzHQ4jYz/ZcNSJHqEArkt6pxdFfRaS02v7tz2LGT2y1DcC/S8AINuacxeXU4UQwKj4RXO+QgU9Dt3WCGxtFX4MBvPYN6vqMazT1aBJwuXlSZsvIojZAA6N++2AR3ur3thH
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 17a37ce0-d06a-4c19-05b4-08dbcff493db
X-MS-Exchange-CrossTenant-AuthSource: LV8PR10MB7920.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Oct 2023 16:09:16.3818 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rWEeX1bxacfTjZThzBtA5qx4SdLpj2TeZrWDOj46VGwK+plfB6XNhkhAMk3sEEnd6+HqrFaG7wdSc5uKPkft0g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR10MB6371
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.980,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-10-18_15,2023-10-18_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 adultscore=0
 phishscore=0 spamscore=0 suspectscore=0 malwarescore=0 bulkscore=0
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2309180000 definitions=main-2310180131
X-Proofpoint-GUID: GKqUilhMEjZccf79EzOiuRwCJtgsHaX4
X-Proofpoint-ORIG-GUID: GKqUilhMEjZccf79EzOiuRwCJtgsHaX4
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVGh1LCBTZXAgMjgsIDIwMjMgYXQgMTA6MzM6NDRQTSArMDAwMCwgTGlkb25nIENoZW4gd3Jv
dGU6Cj4gQWZ0ZXIgcGFyc2luZyBvZiB0aGUgY3VycmVudCBlbnRyeSwgdGhlIGVudHJ5IHBvaW50
ZXIgaXMgYWR2YW5jZWQKPiB0byB0aGUgbmV4dCBlbnRyeSBhdCB0aGUgZW5kIG9mIHRoZSAnZm9y
JyBsb29wLiBJbiBjYXNlIHdoZXJlIHRoZQo+IGxhc3QgZW50cnkgaXMgYXQgdGhlIGVuZCBvZiB0
aGUgZGF0YSBib3VuZGFyeSwgdGhlIGFkdmFuY2VkIGVudHJ5Cj4gcG9pbnRlciBjYW4gcG9pbnQg
b2ZmIHRoZSBkYXRhIGJvdW5kYXJ5LiBUaGUgc3Vic2VxdWVudCBib3VuZGFyeQo+IGNoZWNrIGZv
ciB0aGUgYWR2YW5jZWQgZW50cnkgcG9pbnRlciBjYW4gY2F1c2UgYSBmYWlsdXJlLgo+Cj4gVGhl
IGZpeCBpcyB0byBpbmNsdWRlIHRoZSBib3VuZGFyeSBjaGVjayBpbnRvIHRoZSAnZm9yJyBsb29w
Cj4gY29uZGl0aW9uLgo+Cj4gU2lnbmVkLW9mZi1ieTogTGlkb25nIENoZW4gPGxpZG9uZy5jaGVu
QG9yYWNsZS5jb20+CgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3Jh
Y2xlLmNvbT4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBz
Oi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
