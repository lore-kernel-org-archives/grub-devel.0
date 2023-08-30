Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7894BC6FA8F
	for <grub-devel@archiver.kernel.org>; Wed, 30 Aug 2023 13:40:07 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qbLQF-0006eA-Ue; Wed, 30 Aug 2023 09:39:52 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1qbLQE-0006dr-K0
 for grub-devel@gnu.org; Wed, 30 Aug 2023 09:39:50 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1qbLQB-0007DX-N2
 for grub-devel@gnu.org; Wed, 30 Aug 2023 09:39:50 -0400
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 37U9n9LU029559; Wed, 30 Aug 2023 13:39:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2023-03-30;
 bh=pK8qHdBJkqI7M+6RY25Nzx2VcwqRrz1b8R11N1Gm+As=;
 b=IUAb8UlCEUhC74R9cgxCR5KtBPnZ6EOFMgv09CDe+NCJiRzbTNlwt2afV3qKWvd9ogGS
 oTAoK0VotQ0WJ01zu5mBlVFcmm8TI8rnoKpH6qwBJAASnPkpfU2mJtTUGKz4ecVvvNp8
 t+858fkcNFAha9skbwC5Lz7CXCZ9+vhB7ts4wanyXU25ARD6UhsPWVwdx2Ef8ds3Fdql
 Srl/VeejzVf6jKzMcaHO891qZSquN4qwfci8SUybav3Mz8ROeNTZldl9ibIJHnihhQVD
 fGSSbWhWmrRW+kLmEPym81wI658DIHAJkc9sMCLWQXxOGRzTjHbjiUdY3MHHxITHioRK FA== 
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3sq9nyy7em-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 30 Aug 2023 13:39:41 +0000
Received: from pps.filterd
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 37UCSL3B001235; Wed, 30 Aug 2023 13:39:40 GMT
Received: from nam12-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam12lp2168.outbound.protection.outlook.com [104.47.55.168])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3ssyw3q42b-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 30 Aug 2023 13:39:40 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=ffVyuQWbkxhbD8ywxNrJpVHe8WX9jBduD8s+f8mHnG+EvVJDDmUgWCbVEdhL4kOt0z5+KDsVqt1eXaMfn9krLUNIC7n4P+ymWtWFoATTExyKms2uWOUPHy9E02OrJe+Jo8YDBiaP/7IH7Vi9DqOZJRsFiGENsRnVJuTZFYPkgS+WcxLXuu/uCT+wYlUacvAIHytajc2cWBbKnAsFJdMsHToj9NKUPQdAAAecNlvHTnu5cWmuvbtKMV8fJwXZ8PXzrWxUEIOrbda95UX/p7JDLphzueS3XfbpegusXUPsUowq27huE0aIIf8PUswDYC2BUGUQN245kxHZJMNWfejUfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pK8qHdBJkqI7M+6RY25Nzx2VcwqRrz1b8R11N1Gm+As=;
 b=MiMBuRMpXEiitDOIhL8bdCgQH2WdkjoR6fbMaa4NGkazBKxRJJ+F2PxzKgEzyHs2zw0GyvZixzv2fQWP49Gzc7nQm4Eh3YNeAAfmheTU6Xo9w+GGqkE5Ckna11u6vsZfMmbA5ETCXDmGF+rcfSvc7o7RCo3D0kvrITCJQQVJOFPgkZGZ2PH5DRJZgNALotqjJbcZIEPibQBTq82D7EiqNEOqK6n+EDeJ9v420gL3qiMR2lF2uhh0KrcHosRJmBjTNaRsMnEyjQzRgB+KrMDmEB1GvtNqBspbfhnou67K1fqydgK/90pYNMda6rWdfIhsda/tRaFwqhG06QVFfjEzoA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pK8qHdBJkqI7M+6RY25Nzx2VcwqRrz1b8R11N1Gm+As=;
 b=XI8O0x8g0zMVXuWycAfhuM50+eGjPOVVIsAY7wN2rIEM5GFx3lRI2SBqEGk4NqjGwHrkJE/bujLG/314QGAMbvslEz6cTD8QZsrhvCgTn2gkQh8omzt0vjeJHXh9a2Nen8NawHAI1jr9NTXPwDzIn6ps8zT+PscvKl3ENjsNw6U=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by IA1PR10MB6196.namprd10.prod.outlook.com (2603:10b6:208:3a4::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6745.20; Wed, 30 Aug
 2023 13:39:39 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::2c21:ccf9:ae49:b813]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::2c21:ccf9:ae49:b813%3]) with mapi id 15.20.6745.020; Wed, 30 Aug 2023
 13:39:39 +0000
Date: Wed, 30 Aug 2023 15:39:33 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Glenn Washburn <development@efficientek.com>
Cc: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>,
 The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH 1/1] efi/gop: require shadow if PixelBltOnly
Message-ID: <ZO9GlQil1uamOeGU@tomti.i.net-space.pl>
References: <20230828215009.118241-1-heinrich.schuchardt@canonical.com>
 <20230829132559.3eb479c3@crass-HP-ZBook-15-G2>
Content-Disposition: inline
In-Reply-To: <20230829132559.3eb479c3@crass-HP-ZBook-15-G2>
X-ClientProxiedBy: BE1P281CA0494.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:7e::13) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN0PR10MB4822:EE_|IA1PR10MB6196:EE_
X-MS-Office365-Filtering-Correlation-Id: 7402ff28-0625-431c-d875-08dba95e8eec
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 54ya1V0EV7LImd/1vV/X1NjTgOIr0SQ4NhH+wpw/Q3jmReCHA6BrkLjAgvbWw5Jp0z+a8aUR/FlGh+nw/b8HGzTG2knw8PjX0TXDu9dUua++3w+uJFpLxVAE3He/AneI6v6340aywWCNft4kk045pz0+YL+GfxKTVdzwaeFYPjbGklGAzbcsyvlkUnJXfslpUWsZ2XGA/5VyrQk9rg0KlsXditXp/WUDwmvhIfeEhRM3giFrOk6d1czstB1ENMTT4E6tioI63/JP4pfuJ5L5IgCVzRo66dTpaSf9F3Urw/Gq/sRbyoMX+NkYa6u1TiggfIj+mqsTvYmgIlcq0RgftfRAK8l8MIejeQsupwYMH6gFdK7ZB/IH9ZpSXGNa4JoINhSuVu5enIc7cLmFADxabhTF71eJBVH40Rmq6KwMJ8CTfbLHuEfSCsiEcrD0DIxO7IZufHgguV/aOK1CspQeErUc2cr2mIT85S9eUYEi8YBNu+uKg95hXlbbqRxIvweBwgSM3/JAN6muhQ6rkMq4lV9nvqzgD2gTjL76EIF8EYVToMK5frBebofpxt/jSSF3
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230031)(396003)(136003)(376002)(366004)(39860400002)(346002)(1800799009)(186009)(451199024)(2906002)(5660300002)(86362001)(44832011)(38100700002)(8676002)(4326008)(41300700001)(8936002)(66556008)(26005)(316002)(9686003)(6512007)(6916009)(6506007)(6486002)(54906003)(6666004)(66476007)(478600001)(66946007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?1i4Y0jetPuCQFzxaEjPAqousiJanU2gt1giTy7MSH4WFiiQh8HFpSpJZg18x?=
 =?us-ascii?Q?sW1uS/5TNpNXabvFBo7FqFHNb4lAc+Aevs+GtRqLnoOT2GMosIzcsOpKHDd/?=
 =?us-ascii?Q?RHWIC/02C02dJz7f9kghjlS4tTQ4h8V1m20GqrV9CSQqhYw8/wXL09Nu1V/Z?=
 =?us-ascii?Q?VdO7V631wdRDykbZwhRqFWdp0Ymeob/5qsGp4cc/+fmMDFPhMMxZzfV6NLQC?=
 =?us-ascii?Q?k8rFjb4kHycZTK8rUh9mIMdfchr+NM44CF2wRpM8LfhHzZ6CSCtP3PHyTrCn?=
 =?us-ascii?Q?3WsE3zPoggFz+Rw6fDuEu1bnTYlJTtOqmbVDWcTOFJcP1c0YxpXGbvzsBIOq?=
 =?us-ascii?Q?odexR87vuN/PnpgvL1PUgdVILhI3zly/Sw4/7g81Gr4q7G28s+uXPzP3wK7S?=
 =?us-ascii?Q?78gbDI5F6kjUj9EKZEzFEyS9T3/VJnPsaS0iTs1WsA+WPyCJ3iToOg2NuTtc?=
 =?us-ascii?Q?uGO2FsY7/SvSFUgMHWDhDehqrfKZdF2oHwiQqhGUrZjd8+Tzgo7myUWOEJmM?=
 =?us-ascii?Q?Izksu76fAQuNSpX1NoRdkRA+eVv/j0owonkBP88mfXmTBswSQ5s/HVd2O2x/?=
 =?us-ascii?Q?CBhJNdvcdT2vSf9+3p/CQvR9fXJD5Xfea1rx1Z09njyGdyTPh1mTHEwWIVkE?=
 =?us-ascii?Q?Sb8FT42X2VLkqDD/jhGBJLnHmeJHbbsvJZA510MlUHg4XFJ+5gKhtWJpBHlI?=
 =?us-ascii?Q?p9W9rQCXk7f1ERi99Kdj7AQk78CSr1M21S9f23awwKjvAHu9TO5FlZNsdqQp?=
 =?us-ascii?Q?iaLezOFcghvPkMWs+e42gpVP/xQ3H6g79TkewU3M8OlFwnyjAaxUdVdDyzmU?=
 =?us-ascii?Q?SKNERO0jJpCQUxQYdqeDtm5ffBihM8ZZAjd6GCg+8+245xM9YQIaz731X0gN?=
 =?us-ascii?Q?ZZhrg7IwAp14GWOVOOjd/rF8DHJSlninGq2tfvYiuhFLEEi3ik8DDAAZGaXG?=
 =?us-ascii?Q?fjQbSjYyLwfwy76G7vQE3z5yfM8OmLVc9iGOoyR+GhrrwtCRdBFzs1iMNbJ7?=
 =?us-ascii?Q?gSUiCDEjeGbdoJEL1kV//GrxkmJhS0IwbO1WRuXKXT4pknuofe3sSTlVJfb+?=
 =?us-ascii?Q?D3DTZwJdTWc1t0rUy4J142qAy3B7pXKp92vfWmm+Y8e0oa3ikl1kpqIM3/uG?=
 =?us-ascii?Q?Pd0lhO2N99Wh/6t1I4m/tQGOozrIdqjqU1C4CykVZNYJD7Il7QQcCKxrkvSX?=
 =?us-ascii?Q?PGq+2sC6ktUskuV+j7Bkt1P2nH/CI/MkVj5c5ppYnAr17OMnOZzuoE9OfK01?=
 =?us-ascii?Q?wJSvDKi07nwqehSCczPSbjYmuUIuAS4lh/C1lIAIrIEeymezScS17W3Pjj1J?=
 =?us-ascii?Q?Y5iKbIOlDDmlmhfAfNPR0Tuyf0JGnAJa0QoucLc/cElRgT9tu83x1GwR6Fuo?=
 =?us-ascii?Q?/AyMx/wqrZUjJlN+limTNO500Ovo5OY8CDfefBdwUF5GczvpGMqfMcrEc72d?=
 =?us-ascii?Q?BX2uXzHae/7GdA9h4x/S16gKWLSwonC52+va0uwGtnx/OEC9oJMTzIpAI07t?=
 =?us-ascii?Q?F0mWcJcSpyrTYEpNPQEhLnnj8xVwnAqntJlaiXbiIq9dJqLTRx50MoUD9vm5?=
 =?us-ascii?Q?m7S9u7IRtJUANLu9/iG0VN8pOD2n6WuKo6mSvkZT?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: ZfXLZzD4qqqpdYqBYqB+7KuXM5nj+xL70wRI71chto+dfxdwr6eTWtkGkuzrFUk7BDgwuIwMXOQnrkGfJiL2BOjrruQV8YdorDi8gdvzaVW7ypyKBDwoGWVN6U5ui1kyHH0cIaLp/1Uwna52KEq3tAVjvrN0vCjjXKk9oebEc7SeVTttByU1h/3i4xate1v12p3pKp58pfqak9Dbm5Oh1HXF6MQLjpnqd/rsdzsOJfICpQgVNGK+5Hr0OLVYtAzKbYUKk9mNWmzqYf6ydspnMCJdWc7nz6uFNpSt7bpC74XyAhffrRnHPE+E+jpyxzm6y/ZcwBSAu94X+gJxTZUpGXiFrmifvyNPXskYx9GoQPRwN0/nY5qLeL1a+uBljaFbY0VoHkh3eqF135JEBeLC+73NvKPtnIpVfzEjt20JRwZvVU8EUvaK8xCK4Yaz2rAU2Nlq4uJLOjyybeAAIBr8WzpXaMeZKUYL9Pg92Zpt7rLhw6EYtMaURi8WeuHHRePsEibT+N1Choh1byj3KErLLqJE6QHhC5LToQ7q2s5A09DJJhx3+AqD+RFESyfbgyJr02OQAK38e0P0bMxUduQHqQE1/NRjUJ8A18lWlrYwJRp7UH7l+vEV3QWqdCfKS0I10/miHispz3eOJaozygwMIqgDwTApW7SzcmY+VSBIhrU5nJvgkuYEzhsMuYZFuntH4r7vMOLodjaSf3QV82x7F1z+O2WoL24VnAye0AJvMAkKQ3rp0L6FSq10gFYlk2JPD14kuH/gSSZE+Oe3HZ3yPHjcseKYHBlfKQRCcOLIs2clQ+oANru28X06ydBO6Gl7
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7402ff28-0625-431c-d875-08dba95e8eec
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Aug 2023 13:39:39.4068 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: DzCJXAANITvZU4MNX8Isr6UDp2YX6RXi48QJ1lzMM3ITIFDDbCjq3mBRb2kslu1c2EMrSXV+YVZu6w8wNeNJFg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR10MB6196
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.267,Aquarius:18.0.957,Hydra:6.0.601,FMLib:17.11.176.26
 definitions=2023-08-29_16,2023-08-29_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 suspectscore=0
 phishscore=0 mlxscore=0 malwarescore=0 spamscore=0 mlxlogscore=999
 bulkscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2308100000 definitions=main-2308300127
X-Proofpoint-ORIG-GUID: HOWeThRJWNwhxSTnNSEcvHwEWtyhVGIh
X-Proofpoint-GUID: HOWeThRJWNwhxSTnNSEcvHwEWtyhVGIh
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

T24gVHVlLCBBdWcgMjksIDIwMjMgYXQgMDE6MjU6NTlQTSAtMDUwMCwgR2xlbm4gV2FzaGJ1cm4g
d3JvdGU6Cj4gT24gTW9uLCAyOCBBdWcgMjAyMyAyMzo1MDowOSArMDIwMAo+IEhlaW5yaWNoIFNj
aHVjaGFyZHQgPGhlaW5yaWNoLnNjaHVjaGFyZHRAY2Fub25pY2FsLmNvbT4gd3JvdGU6Cj4KPiA+
IElmIHRoZSBFRkkgZ3JhcGhpY3MgcGl4ZWwgZm9ybWF0IGlzIFBpeGVsQmx0T25seSwgd2UgY2Fu
bm90IHdyaXRlIGRpcmVjdGx5Cj4gPiB0byB0aGUgZnJhbWUgYnVmZmVyLiBXZSBuZWVkIHRoZSBz
aGFkb3cgZnJhbWUgYnVmZmVyIHdoaWNoIHdlIGNvcHkgdmlhCj4gPiB0aGUgQml0Qmx0IG9wZXJh
dGlvbiB0byB0aGUgaGFyZHdhcmUuCj4gPgo+ID4gSWYgdGhlIHBpeGVsIGZvcm1hdCBpcyBQaXhl
bEJsdE9ubHkgYW5kIGFsbG9jYXRpb24gb2YgdGhlIHNoYWRvdyBmcmFtZQo+ID4gYnVmZmVyIGZh
aWxzLCB3ZSBtdXN0IHJhaXNlIGFuIGVycm9yIHRvIHNpZ25hbCB0aGF0IHRoZSBFRkkgR09QIHBy
b3RvY29sIGlzCj4gPiBub3QgdXNhYmxlLgo+ID4KPiA+IFNpZ25lZC1vZmYtYnk6IEhlaW5yaWNo
IFNjaHVjaGFyZHQgPGhlaW5yaWNoLnNjaHVjaGFyZHRAY2Fub25pY2FsLmNvbT4KPiA+IC0tLQo+
ID4gIGdydWItY29yZS92aWRlby9lZmlfZ29wLmMgfCA0ICsrKysKPiA+ICAxIGZpbGUgY2hhbmdl
ZCwgNCBpbnNlcnRpb25zKCspCj4gPgo+ID4gZGlmZiAtLWdpdCBhL2dydWItY29yZS92aWRlby9l
ZmlfZ29wLmMgYi9ncnViLWNvcmUvdmlkZW8vZWZpX2dvcC5jCj4gPiBpbmRleCA3MjQ3YWVlYTcu
LjA5ZWU3MWI0NSAxMDA2NDQKPiA+IC0tLSBhL2dydWItY29yZS92aWRlby9lZmlfZ29wLmMKPiA+
ICsrKyBiL2dydWItY29yZS92aWRlby9lZmlfZ29wLmMKPiA+IEBAIC00ODAsNiArNDgwLDEwIEBA
IGdydWJfdmlkZW9fZ29wX3NldHVwICh1bnNpZ25lZCBpbnQgd2lkdGgsIHVuc2lnbmVkIGludCBo
ZWlnaHQsCj4gPiAgICBpZiAoIWJ1ZmZlcikKPiA+ICAgICAgewo+ID4gICAgICAgIGdydWJfZHBy
aW50ZiAoInZpZGVvIiwgIkdPUDogY291bGRuJ3QgYWxsb2NhdGUgc2hhZG93XG4iKTsKPiA+ICsg
ICAgICBpZiAoaW5mby0+cGl4ZWxfZm9ybWF0ID09IEdSVUJfRUZJX0dPVF9CTFRfT05MWSkKPiA+
ICsgICAgICAgIHsKPiA+ICsgICAgICAgICAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX09V
VF9PRl9NRU1PUlksIE5fKCJvdXQgb2YgbWVtb3J5IikpOwo+ID4gKyAgICAgICAgfQo+Cj4gVHJp
dmlhbCBuaXQuIFNob3VsZG4ndCB0aGVzZSB1bm5lY2Vzc2FyeSBicmFjZXMgYmUgcmVtb3ZlZD8K
Ckdvb2QgcG9pbnQhIEkgd2lsbCBkcm9wIHRoZW0gYmVmb3JlIHB1c2guLi4KClRoYW5rcywKCkRh
bmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1
Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
