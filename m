Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0CFECC4332F
	for <grub-devel@archiver.kernel.org>; Thu, 14 Dec 2023 18:26:37 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rDqPW-0003cl-LD; Thu, 14 Dec 2023 13:26:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1rDqPU-0003cJ-Iy
 for grub-devel@gnu.org; Thu, 14 Dec 2023 13:26:12 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1rDqPQ-00037o-1z
 for grub-devel@gnu.org; Thu, 14 Dec 2023 13:26:12 -0500
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 3BEIE0Q0012037
 for <grub-devel@gnu.org>; Thu, 14 Dec 2023 18:26:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2023-11-20;
 bh=7KkCm8j4NcgF/LzYQ0Ph5d2BRSTH6zdw9UBOXUx23p0=;
 b=gAZliHGaDg6dScVK0I/Ze7Urk2yvcSjsGlzuG4G3kBx511P91gwbXzxjV8lTKp4Y5frR
 1irmPRU9jdUPxTtXHPv1f8jLrqvi3+HSSRhbIWZpJZzN2oyxa2ANFqAj2WdaUqBiTKDb
 xpo60iH3aNMRBHY5tLeVm4FlhlviEs+1pw3yl3Xicm4RIbOCIz5HQi61z/+VrO5stDgc
 0CQu0uylChIhXwo6GHASBTVfs8Vmf1yRHYO2zMYikvgGK85JXBJr825qm7Nr8PyI2KYl
 Im+jSDYjzOJ4Cbxv3JsK8KO0oDskLBR9HCDVmJEiz2PBicuOqpTkTAKrGyiWBaJ6zLis LQ== 
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3uwgn3sqek-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Thu, 14 Dec 2023 18:26:04 +0000
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 3BEH2GPc003106
 for <grub-devel@gnu.org>; Thu, 14 Dec 2023 18:26:03 GMT
Received: from nam12-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam12lp2168.outbound.protection.outlook.com [104.47.59.168])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3uvepahr42-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Thu, 14 Dec 2023 18:26:03 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=FO9krzNEgEGhN9RIRhnLwgjO5QlHrQ8wexJXJfH4/s7PWVhGak5h1l6xd3EA0NRk1DH2dVx1M6Qdu9J7FcaHw0TQOCNRw0oBB5jCWFnD76bTzO53eda+Yn80b1WFnGV4HVNUcAGvPrU9oe49xIS/BZR2NNMqzhSkHWQzrbyWaKKJe0p7Bcs56ESgyNKpLNyBwFJGdOm+x2YlcIM6hajPH4kH3lHm/l8qIR9wXsYGc5Jprch6F45z6lPYwO4cFM99yBiJPOnt7qq3BGjobIRsFM/1ui4RWvGj7B5QMDbX/omXGs4auwIvxd350+mU/8iesTudHf1pPVwtg5pJkWJZKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7KkCm8j4NcgF/LzYQ0Ph5d2BRSTH6zdw9UBOXUx23p0=;
 b=Tu1ruGFlmWiKDmv4+ASjW3TgGWBYjP8l0NEBGQ/ZIy36EW/ohrmeYuH9aCADfJ6O8r/AciuSZvbinQI1PkrB3p7yXQrdLQs6Bg/t2xK8H+SGsLN7NGHigwMAD1IJXUNVMgWGN7ujTwsOyHi/3O5Ll1Te+U3wNwh9I4LN3Gp7Vpx37sE/3M+CpsFts9Vfu91og7IVa7YJtYoVkCY5lP4qeyEYxjkYrVKhrTo+we0bI07rbpxgmGDAL+HKOr0yjexMJwbYKRW79JSdVYLVeBn29fYc80uOK9PldeLyXTG8ZKxvaaRO32sLQDf9rr/J8toYHy8OCoPz3TvmcG3M8ttwPQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7KkCm8j4NcgF/LzYQ0Ph5d2BRSTH6zdw9UBOXUx23p0=;
 b=wZERPm9Qm3seQWupsyk01gD9gwBw5dCRbfiOS2Vw1t7TKQf2iIAzHJo3HeKRVNhtHHJB+N1sqW8RnUYjFKeaXbmx8RcEKOSrhSxeGELXuyQTULX4p4O3iNPDcL1LML5Y4TAiwg3KdEqHZ9IUVCvphmAhV45UQ8Sab9ssI4OMB7Q=
Received: from LV8PR10MB7920.namprd10.prod.outlook.com (2603:10b6:408:1fd::10)
 by CY5PR10MB5988.namprd10.prod.outlook.com (2603:10b6:930:28::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.7091.28; Thu, 14 Dec
 2023 18:26:00 +0000
Received: from LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::ea30:cfc5:4d6f:8f0f]) by LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::ea30:cfc5:4d6f:8f0f%5]) with mapi id 15.20.7091.028; Thu, 14 Dec 2023
 18:26:00 +0000
Date: Thu, 14 Dec 2023 19:25:55 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Alec Brown <alec.r.brown@oracle.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] gfxmenu/gui_image.c: Fix double free of bitmap
Message-ID: <ZXtIs5ru523FIXST@tomti.i.net-space.pl>
References: <20231213222513.2197285-1-alec.r.brown@oracle.com>
Content-Disposition: inline
In-Reply-To: <20231213222513.2197285-1-alec.r.brown@oracle.com>
X-ClientProxiedBy: BE1P281CA0254.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:8b::7) To LV8PR10MB7920.namprd10.prod.outlook.com
 (2603:10b6:408:1fd::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR10MB7920:EE_|CY5PR10MB5988:EE_
X-MS-Office365-Filtering-Correlation-Id: d0653712-8fdc-4e66-7452-08dbfcd21f9c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: x5nq2N4ul9phlNmde4XEBEQbvSg1CQ2Enkwr64IxnQAlGvOkC4l6SrRH6xcAZUFHm3VaKCJp7ck+bLE7N6Q2Bg4V+ZpEmJdD6Q3yFSElJxPDuJqb0D6rf0aPAE2Q4oSvgm4fiv50UeZsX8zukXq6MLJMxlMc2fSW6mMkIrjf/6NdUl+meI1CAuJ0gd/mv5K9rTSLFYh8/EKMu3MCpMxbeDKhZ7T+2lvfsvueMN5YRd3+nosN4+g0KDn5z3eJ9l12qIQo7Bfy4rgAZRJc1iUJbF29M+Si3wQiF2hb57GdEsdasimphEyX7ELbZqTUcBtcfKqchxgGVunQd+0/Kbu992gm+NnlRfmbLql0fyvDgUGATPQ7/RFyFVqG6mOFpRVV9Dqx6dHKGHnvVpOqYlHHme2BjVEBaZoXhkS7TZyvpUUeAOVWlFFVGN+EUik4vj7Hko4FQ0SXDBtU4ZkXpHcFWL/v7BD8xcq2lJPMsyyj8wE79q4HQUYkTnMuKamkAWu6hfS0c90RX7GLGSfD0y0qKsfZZDxBIOrEj+wfYKqxPpGzb7xP/4+XhkIR+6+0MQG0
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8PR10MB7920.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230031)(366004)(376002)(39860400002)(136003)(346002)(396003)(230922051799003)(1800799012)(186009)(451199024)(64100799003)(6512007)(6666004)(9686003)(66556008)(478600001)(26005)(6486002)(86362001)(83380400001)(6862004)(4326008)(8936002)(8676002)(66476007)(66946007)(6636002)(316002)(6506007)(44832011)(5660300002)(4744005)(38100700002)(41300700001)(2906002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?519AQm0DjyCZebT2gW4MZKfnxUwD9H2fAcoEvkJaODz9KP0gQ6tu6s1hqLaG?=
 =?us-ascii?Q?eTETK/33iadtmrSbtkKLIdAk/arPMFto9v9/vG0RhJQRkmTNrBh3RyNiAZ83?=
 =?us-ascii?Q?T2UJYSxw8UoM18t4xJnH7EEb+SdOFMGy0iBPqhLaL3MHSSFo9Ug3fN/m7PnW?=
 =?us-ascii?Q?ea9R7fFKkkzr8QmbxCyNKLitK7Bo51s7rxdb5cvsXQqgwC87d52/+Zj2pIpS?=
 =?us-ascii?Q?LKTrvHQbZ0Ph8ayWgXVBDhxiN8n+l2ervawN2SsCTeYA7IfkeNCDpdCxGgm0?=
 =?us-ascii?Q?W8iWE/dRB0GRsL5n8exEpg0LukRN6guEpDbjJHGS/5DF3YWFGLhbXX0qkBHu?=
 =?us-ascii?Q?SC5KuWHkzbwk7nUN3UUHK035cCusUoAydJA7khlJ0SZorIquC+NuBXEcsazb?=
 =?us-ascii?Q?nA5tue/ZL0yhocef3ONW0z0V7MkofF28E4zD3ZeCT/C0Gs5gcyb1Ex/74LZl?=
 =?us-ascii?Q?GAbx6IcqMQtoyqTvDOgxyVgJ//MhwUdMWRsXWbIvwxYBoM8ClEznQDFpjPeF?=
 =?us-ascii?Q?f414q5kHZLk51v/G3i2jezP10GvCON0ACsC95ZL5nsIAyuRUS+rOZtOS51Jb?=
 =?us-ascii?Q?wEmTeXL5jxXYbVzRYyYvjKwxnyLs3odXoxn4+cuw4VyookvENCYhNCX+f4iP?=
 =?us-ascii?Q?wIrM0ZMAFiwBohCc0cS8Mtf9gB2oMPcWQbeNXNk5eVCReSCzTEEDz8KV5Sck?=
 =?us-ascii?Q?GnIsxpH9EYqyOrgcZj/UPyvIW91kFiAT0k3ix1jrv3qb/n8ImaE80Yw2MZG3?=
 =?us-ascii?Q?FCeF8jtaL+LfqFPFn7cUm/hkpvHj4Fjp3dL5giHDro2EXGgeVA0nF9ENf1VY?=
 =?us-ascii?Q?tTbIBm9i2zPUF88GQna5u/X6emBu5LtANmQW6nW7mfnkrwYu3qjiY8BVZFuy?=
 =?us-ascii?Q?MrjNHDiAiB4vQT/TB2CWm/2+cwQRPWMLpi7NrAeOdIuZxtr7jtVb/lO1xPSe?=
 =?us-ascii?Q?HE4ao4llthLVNOa+nVkgg4ATZuxHplA7PakhRNmdOdKTI0kuMq/cQXO8XE4z?=
 =?us-ascii?Q?ZpGjSpoYow52GSfjNm7RjEcHfDvp9mnweMDOc2eq6ugXbrlXLI9+DNUWtMHk?=
 =?us-ascii?Q?OwWASAk4FViyZ9S3h3SAAXSheJ8DnKvRMCW+AMCU9+ivOXA92ZZhqeuFp+4H?=
 =?us-ascii?Q?1QKkhPQc/qKyn+ENZ0zIuIWnPhinv93KvsXQineCCfwsC1WfSdan25VsoDSt?=
 =?us-ascii?Q?aqa5uDKfmk9WJFXqfVrqVxKSul0UDBKUMRL3H2wgdnoYAfaxCZO9TwKrYPnS?=
 =?us-ascii?Q?Q08BUfhsOWQjpim78/zc6J8R9zWJmRa7Teg5keX08oUAZsvHHHO1vxnZyUop?=
 =?us-ascii?Q?WGexKelLiY+fdEt/Adlll/qXJjW29vUjwtFdjHuuAJ8ACOT4iPggD3GdpZ2p?=
 =?us-ascii?Q?l1TetqMn0HGZiT3xMJ/ECJ1Xsjekq/s+tRKGil1dhEIrmn79k93VwjN87sj3?=
 =?us-ascii?Q?QpxIXgc2prAzyfcrW/GcKVf1lKbhFAAKlVaOFn1Xqgj06FZKi6P3BQr1I3vg?=
 =?us-ascii?Q?5Mmhfa0IsxlZ3ql1TEGrczhkLiFKP5ZJKpuiacoDgCnEgF9mmY/10wSHOZzO?=
 =?us-ascii?Q?JxaNzbocR5334v0S0UXbpQVyYYfMfqfs/0sq4ft9?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: lN0+YsAiEygH7FRPzQo2EtzLv9L8MpFw4L33ybjRbW9uCd6gfdAATHNsjE7HSzX9N6qpFWasCNOW9dg9dcXisMyioNIBzWb3mPgUyuPdYNcRinsLChVRfDfpeJs1RHq3c1VoIz4tGnu8NiuIQg3On0yaJyogkSNXK01H4fx7gmhOcDWUbQqZCiA01CxaC7wCd29Erp1hQ5IrO2kwY78yKS/viIYSAwYAWyS2wdqT1wnZ0NX6wGcSpRAFIvGGSRDN0bPuVKBUlDtkKdBLmiwrEQr/BgGKstIdyUNgIwd3X3Q3lc6KxsM/LdUnISrRd7NgLRJKMYrJ/2JsMw6gLQW5LR/1dScq1t52XZ8OzqdH1N8Csz9hp9gaiESSrmp0JqaqQdCkIeiKbq5QQJDPvwcSN3INbRcc2jcmBUx0XC2n8xhwZIGnP+UOSmKXVidbr/NYtcT5+LgjPTUaIkXUWhUlmeV0p/aze9P0A98ea6F+MUcncDasSif9QWAkRY7nIEJTSafttACAEjwdw3+Y9EjXZPk0wWjTXpZeJy8OBRtKqNSAQU+srtPtLwt5kzQKRbr7nTz/s3fKSMlvzTkHWnPquLG6eiOcq7BcAwMrxPmnuiQ=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d0653712-8fdc-4e66-7452-08dbfcd21f9c
X-MS-Exchange-CrossTenant-AuthSource: LV8PR10MB7920.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2023 18:26:00.7837 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ak4gHt6lX5wp2pJmK0uJrWOwvD3lRKHB9uJdN/BKpH7wPEHcLFXOk/CEGk2LP8jswDad3dZGVKmP81WGaPvZxQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR10MB5988
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.997,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-12-14_13,2023-12-14_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 bulkscore=0 spamscore=0
 malwarescore=0 mlxscore=0 mlxlogscore=623 adultscore=0 suspectscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2311290000
 definitions=main-2312140130
X-Proofpoint-ORIG-GUID: iyA3v9RiQFxrtGh58E6EPUQEvddIS1RP
X-Proofpoint-GUID: iyA3v9RiQFxrtGh58E6EPUQEvddIS1RP
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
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

T24gV2VkLCBEZWMgMTMsIDIwMjMgYXQgMTA6MjU6MTNQTSArMDAwMCwgQWxlYyBCcm93biB3cm90
ZToKPiBJbiBncnViLWNvcmUvZ2Z4bWVudS9ndWlfaW1hZ2UuYywgY292ZXJpdHkgZGV0ZWN0ZWQg
YSBkb3VibGUgZnJlZSBpbiB0aGUKPiBmdW5jdGlvbiBsb2FkX2ltYWdlKCkuIFRoZSBmdW5jdGlv
biBjaGVja3MgaWYgc2VsZi0+Yml0bWFwIGFuZCBzZWxmLT5yYXdfYml0bWFwCj4gYXJlbid0IE5V
TEwgYW5kIHRoZW4gZnJlZXMgdGhlbS4gSW4gdGhlIGNhc2Ugc2VsZi0+Yml0bWFwIGFuZCBzZWxm
LT5yYXdfYml0bWFwCj4gYXJlIHRoZSBzYW1lLCBvbmx5IHNlbGYtPnJhd19iaXRtYXAgaXMgZnJl
ZWQgd2hpY2ggd291bGQgYWxzbyBmcmVlIHRoZSBtZW1vcnkKPiB1c2VkIGJ5IHNlbGYtPmJpdG1h
cC4gSG93ZXZlciwgaW4gdGhpcyBjYXNlIHNlbGYtPmJpdG1hcCBpc24ndCBiZWluZyBzZXQgdG8g
TlVMTAo+IHdoaWNoIGNvdWxkIGxlYWQgdG8gYSBkb3VibGUgZnJlZSBsYXRlciBpbiB0aGUgY29k
ZS4gQWZ0ZXIgc2VsZi0+cmF3X2JpdG1hcCBpcwo+IGZyZWVkLCBpdCBnZXRzIHNldCB0byB0aGUg
dmFyaWFibGUgYml0bWFwLiBJZiB0aGlzIHZhcmlhYmxlIGlzIE5VTEwsIHRoZSBjb2RlCj4gY291
bGQgaGF2ZSBhIHBhdGggdGhhdCB3b3VsZCBmcmVlIHNlbGYtPmJpdG1hcCBhIHNlY29uZCB0aW1l
IGluIHRoZSBmdW5jdGlvbgo+IHJlc2NhbGVfaW1hZ2UoKS4KPgo+IEZpeGVzOiBDSUQgMjkyNDcy
Cj4KPiBTaWduZWQtb2ZmLWJ5OiBBbGVjIEJyb3duIDxhbGVjLnIuYnJvd25Ab3JhY2xlLmNvbT4K
ClJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgoKRGFu
aWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnVi
LWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUu
b3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
