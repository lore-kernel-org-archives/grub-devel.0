Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 42C12C46CCD
	for <grub-devel@archiver.kernel.org>; Wed, 20 Dec 2023 17:11:46 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rG06F-00089K-Eq; Wed, 20 Dec 2023 12:11:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1rG06D-00089A-Os
 for grub-devel@gnu.org; Wed, 20 Dec 2023 12:11:13 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1rG06B-0007wc-Fq
 for grub-devel@gnu.org; Wed, 20 Dec 2023 12:11:13 -0500
Received: from pps.filterd (m0333521.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 3BKEHmYf016500; Wed, 20 Dec 2023 17:11:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : content-type : mime-version; s=corp-2023-11-20;
 bh=DJu3kYTFJ15co2MLmCA6ryMuR4fYNYW6Ojnoo3Af+88=;
 b=FIUoWPLec3llpQrJmvTPCe7P69JR0O2mTA5Gz4r1m58UgvTWqhz9USBtEHK+H3hlGw2K
 ywjFVILEim3sRwykpPD3zXQw0SflZE5QTU3DdoTinTkm0L+5xV2yQgTxq13KKPkEV0k5
 CjtiFR4x+G3804syNtflzgbbBdvSirT+w5bwu09Ko/l48/vKk9134p8HTeItBGqnvcTB
 OhOZq4uO+0s47JbHkwaGKJ/l12MuNCPfPHGNiLL0mv4t8rJEFhWyL15Xo/I8Ob3SkmuN
 gvj0bBlbjuCaJ4sWjtaArHs1enEyajbU8b4mWUo5wkxfIMH6BSrXeXZvvM4nlmJnkjsB Ng== 
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3v12tc90w0-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 20 Dec 2023 17:11:06 +0000
Received: from pps.filterd
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 3BKGnvAW029130; Wed, 20 Dec 2023 17:11:05 GMT
Received: from nam02-bn1-obe.outbound.protection.outlook.com
 (mail-bn1nam02lp2041.outbound.protection.outlook.com [104.47.51.41])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 3v12b8ubq7-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 20 Dec 2023 17:11:05 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=YMW5XCCjTpNW8Hp6o4JkJQVxrAmrQxzwE7MoGZ5s9reGPBTwtG2IUOl47lPawsoTdxunVInUKw3TX+CpHPg53ZsmINe2J9XmuLAvgT7c+hjm0EQadQIH8g4Fg8e1dXteeyVDUaBVTZ6FG/zd3FV2VQSwtA6ciJ2m9fuxvtqBf6HegxmcVlAzcqjdFWp3aJW+X5AgYjfCZ4o1yTBDZEWfoe7wzwPCFpVRhU1S2jw6V9+v38WAyEthUzFzKDAbftPJpgPuDl5H7eb4itO5UdI5W54OSWifmu0ZD/CE1iMpzOtU/tjEXuRQ/qGHXsU+znJIPoGnrG5SgsaezPvBh1bbDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DJu3kYTFJ15co2MLmCA6ryMuR4fYNYW6Ojnoo3Af+88=;
 b=O5l6cgnIJ4jdeQ9mxOPVBvCD7kUOB9K0Cea7gNCtW75xtUzJVGfcyEOAuoyG7DCDRWtdoPff5keYbvFLpGnyHGkjADprKuMq38Hgx/lzWH6QyLViC7fwgYXbbn6kC9tNJoimxZ1lttN90kJJUJtCTqF6sFNxWmvwKHf7d5NIFJ0/POdvPiaifH5OAnRgKuzHrX9H+hHUIh++Sug67tj3Wj8J2KTPb0vmX9qEAngFcvv2f+wTBwoT6St5Vwr1PrXvZUj3K92KlxxjJ9G+jBT5l32ZhVQUHZlaRfp32pDIVXHYHdstTJjfM6OwaXHYW9wsEzsb5Y1Ieulhc07/ivD/3w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DJu3kYTFJ15co2MLmCA6ryMuR4fYNYW6Ojnoo3Af+88=;
 b=S55H5EQday67CtErhBYgk9JqhUkMDD0c+MlutbHT8rM5ZBsS/aE1YHkq+sQGwVCVRsaCmQ68kCT0IVVHaKmwkAbjCWTKwDkQPfasI+dFEXXTwv7byam003BozzJ64497z3B03A6+CR+KiyAR+qWCf9dpg5Fc0FuV/oBsQbNw38U=
Received: from LV8PR10MB7920.namprd10.prod.outlook.com (2603:10b6:408:1fd::10)
 by DS7PR10MB7297.namprd10.prod.outlook.com (2603:10b6:8:d8::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.7113.18; Wed, 20 Dec
 2023 17:11:02 +0000
Received: from LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::ea30:cfc5:4d6f:8f0f]) by LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::ea30:cfc5:4d6f:8f0f%5]) with mapi id 15.20.7113.016; Wed, 20 Dec 2023
 17:11:02 +0000
Date: Wed, 20 Dec 2023 18:10:57 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Cc: alexander.burmashev@oracle.com, phcoder@gmail.com
Subject: GRUB 2.12 released
Message-ID: <ZYMgIWh22neEPu2y@tomti.i.net-space.pl>
Content-Disposition: inline
X-ClientProxiedBy: WA0P291CA0011.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1::23) To LV8PR10MB7920.namprd10.prod.outlook.com
 (2603:10b6:408:1fd::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR10MB7920:EE_|DS7PR10MB7297:EE_
X-MS-Office365-Filtering-Correlation-Id: ea6197b2-2d3d-49aa-7c07-08dc017ea4e0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: eylW/DhOnWU+oa6PK+G7oOYP6RtCM2grSvSO4d8foqs3PQE7LtSJ4QLYqOv7lTD0FqIZsQEgvKE9hxnWHD7YaT3zOWM5qrX6ynTtiN7nqnymuOzKO8ynnPuvp1lDS/sh3oQ/iSh/u8YV31ABg7ZYJzV1yc50LFZj1guxV0cDoA0N/c7tHr917u/DB+qbIHHHdhT3UXKPLu7igDSlXkuyw8AMPahhZLRbiHYK8NS65vYHvPm2f3jAWzgCfKWwB46KSqcw4iwvMtiB764qjwRQilvZB3Ye1wKyyQ173KuKAYHtcUk7hEnYLqYigRMLupJy08ugEuqzG+e001LbGQegv9s2s0SDAgcl575rP6zoc2ysNEBrGnOYb06ykkLWO+Aqlaq1aYEuGaPIlc5WQH+ZKYQUBKK6tOoFjYiOAzIlRCDuIntxGS7yzVHLblYryfNWyCPHtew/8wHRQcRRxK2xcA6z2C/VMKMRXeT7aNwSiLtjJ/r/cL1npL1oSwKzY2Ua+896PayKSUCKgtwUdFWKRKv6wCacTEmaIcIsNwJpPv8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8PR10MB7920.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230031)(376002)(396003)(366004)(136003)(346002)(39860400002)(230922051799003)(451199024)(1800799012)(186009)(64100799003)(41300700001)(44832011)(316002)(86362001)(8936002)(8676002)(2906002)(66476007)(6916009)(66556008)(66946007)(966005)(6486002)(5660300002)(7116003)(4326008)(478600001)(9686003)(38100700002)(6666004)(6512007)(6506007)(26005)(83380400001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?0vl5Jt2j920tQWIXMaBjbs04LuIJMKtabznHX/NgYyGHU2lPhb75LXcOytcH?=
 =?us-ascii?Q?bBW7mRs9YNOQ2kNPFZ2EcikH+q8rxJYmySp6/w/i5LcoI1VG9Hycn3mOUq+P?=
 =?us-ascii?Q?lPCPxeqMDatGqrDPdyjnaOJrutMhQL8F56bp79y66YbXSbO/k55mntUjBdTy?=
 =?us-ascii?Q?71EvTg3i8STHZ2GZLCP4xqiJZl8/snaXw7gSzsIIZGqgDHnF6Mt6grL3CsMd?=
 =?us-ascii?Q?VfzK+O5G+fAlCiwqQkdwagcDjWqEP4uwnd0gXot9F5HE4FSEDGkYPSRYiG66?=
 =?us-ascii?Q?+wVbSELsbl3LQgnWN5BOclXrhSOxOHJDGLOjWldPqNrdzsu/5oWZno2z6A3Y?=
 =?us-ascii?Q?gvJ5CQbrSWN9LqeygCB1AaFfBpsYtmaferg9ZuS1rVd1VRlEwl3Eq3TS5b4Z?=
 =?us-ascii?Q?t0fhxI8ZYXq3UBD1qeKRj7Fb81zgcKCFSrGESMndWNI6WquqkU8LDmnb17Hq?=
 =?us-ascii?Q?BoqkgHzVC1RheOJ64o7uZPLR9yDRS5JEI51r+111VSyqLx7uLMq6U+CZhNSc?=
 =?us-ascii?Q?bEkC2BMHhCeWuMrQ1DOa6oEdXsLm2IZz8oz5R8rJAkFU2r5b0Qdv/XQkEaxS?=
 =?us-ascii?Q?puPOMzDyUAI6onpqQ30khtG1S2lCz26mXobLZTDjcKNv82QAzbjXQg/taUUR?=
 =?us-ascii?Q?itcX0kaADBMvIC+BlH9VwjWUN1BeLfCPH2oR5aDDr3uD+UxGmBZUKzDh56Km?=
 =?us-ascii?Q?+oHfibLgYgV0BcOs9E7zrtOqIz++9IoBY0iRyILhwmEapVATSAxpZITPVI5M?=
 =?us-ascii?Q?DhgGijSyGHOLX3Hx5IWTXGYMSkY/kfqzgcEj1Af4ici397Frtcuflkhwyoyi?=
 =?us-ascii?Q?fGPuGd3eSX7aTfZVLJYESaswxoW6UdS0BCesLmNbjWra9qAHwNOE19qQe5l3?=
 =?us-ascii?Q?ebMmz7OJgRhr1gb0zfkrnJlGytc01TKiUO2KhHDZdF4s068Rz93NNCBPO5rH?=
 =?us-ascii?Q?QiEhd6w5tySf+ZsG9qF4Coc3I6T9yXu3pbHs1VCORDzKaDpzm7RV6Do3v9z5?=
 =?us-ascii?Q?mtvTtDPredl8RLJVOuidrYRqhjUecsiuKxTMZdbuyDbDTA61KuLyOSifVN42?=
 =?us-ascii?Q?t22ISkVqX1jHfaL6ZcgFtqcxfx7maQhLNRfURilDxNWj4o6ix4FjJbv3HpvL?=
 =?us-ascii?Q?1yqShIgoVhnaOfmTgZ3Ft86vfFC1P8XYKZm+EsSsU4Gr3Yv2WJNhrUCqVsMQ?=
 =?us-ascii?Q?37qz50lsKWKAOMM13CbrST5RlWlM65Y4zXyjJZTPdkLQc+wM++GSwREBhotx?=
 =?us-ascii?Q?R1E+AhnrmCq+hER3dYXWBGl73TihVcN8tNIOBInZD442FopdJGz9a1IyCxpf?=
 =?us-ascii?Q?0HpTDxFeBmMLdK06/lsL6F+f0wFh+YoAR/gFUvvxeYy/LMCqw79mIyE1BOYj?=
 =?us-ascii?Q?jyNzNRrVBYvd4ndingwNfBScO7M5dmx0KGbUDO1rIsPd41tt3fL79KAb9wSE?=
 =?us-ascii?Q?VHGKAaABco889ZcGo6qFdHtcRDBUaQFo/SifRtrX8NUkd4qO9CSqJHcmLUdd?=
 =?us-ascii?Q?VL/wa/06x7JzmUyGr+WfyZ4qikOkkDuslLYqflWdKzpVP6BDDb5C5mFq/O7t?=
 =?us-ascii?Q?5UOt01pSi/FsG+ezK5U40wUGL9T8OK2hHsHJaEL3?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: BW0PGyyEMnELYmXIyYQbG6neF/ZB9bxhAG2s3HP2Iah2Cb7vC4e4+zakQ+DaHJRpWKHLoTXb3B44wNuWDtLP0N8jMpV5ZERG2FdUF/Wnz32ukVtA9XjpIdHRz8WsvvCVs+vkbp6KkEl6ILIga7Dg0boMBsefUdqrgXkiKDDxbDOD3I+YSpcegB3iXbvZFbe9k6QFn9y97I2oLOkggWtKM0fww3oblXKRtRpslNwNPm/XIuiVpQMAS50BJtSdQIN4/yjprnbmYBHG079r3YWjnJN/hCzVQpivZssnoS25MiVJqnpzmvhsoBtW4Ej87bxAyUaAUcMFjD8JLMVKX7FVRUVHKJorY+PTZ5ldYDO0Yoy287Y7VJI72cRn4eW2wcK65aZsBmWu+x21mCa+p4vthMZUMKDa2KxsTYnBiuizfaRuQB8BcAVp6QKR28G2LMwndTDteJ/GbRQal6niN5qGedVvJOT3j/4Y/KGKUrKzppURZp0UJi5KwJkMFwbgHUoubo7N+TPr1lMJop5oBmPGDj0xVzCFcAQpHtV9AIGcVnlqxnrvAr5CljU0UWoym9Y4CiUUBS+DiQJAYcLEzA+DctB6dgLdGYQ2iMyn1lKVyvI=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ea6197b2-2d3d-49aa-7c07-08dc017ea4e0
X-MS-Exchange-CrossTenant-AuthSource: LV8PR10MB7920.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 20 Dec 2023 17:11:02.4521 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: p/Sot9Qe4QeGMvrpL7yBmLNEpZQ5skxNMDI9SiNGsyaAyHAZ+md2LvdftN0LhgtkMEwOiR4vwH+6BXCPJHo1LA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR10MB7297
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.997,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-12-20_11,2023-12-20_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=763
 adultscore=0
 malwarescore=0 phishscore=0 mlxscore=0 bulkscore=0 spamscore=0
 suspectscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2311290000 definitions=main-2312200122
X-Proofpoint-ORIG-GUID: 2Vrp7hD5A-lqVB61RFu-PfVogjph4dEX
X-Proofpoint-GUID: 2Vrp7hD5A-lqVB61RFu-PfVogjph4dEX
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

SGkgYWxsLAoKR1JVQiBtYWludGFpbmVycyBhcmUgcHJvdWQgdG8gYW5ub3VuY2UgR1JVQiAyLjEy
IHRoYXQgaGFzIGJlZW4ganVzdCByZWxlYXNlZC4KWW91IGNhbiBmaW5kIGxpc3Qgb2YgbmV3IGZl
YXR1cmVzIGFuZCBtYWpvciBmaXhlcyBzaW5jZSByZWxlYXNlIDIuMDYgaW4gdGhlCk5FV1MgZmls
ZS4KCldlIHdvdWxkIGxpa2UgdG8gdGhhbmsgYWxsIHRoZSBwZW9wbGUgd2hvIGhhdmUgY29udHJp
YnV0ZWQgdG8gdGhlIHByb2plY3QuCgpUaGUgdGFyYmFsbCBpcyBhdmFpbGFibGUgYXQgaHR0cHM6
Ly9mdHAuZ251Lm9yZy9nbnUvZ3J1Yi9ncnViLTIuMTIudGFyLnh6CmFuZCBpdHMgc2lnbmF0dXJl
IGF0IGh0dHBzOi8vZnRwLmdudS5vcmcvZ251L2dydWIvZ3J1Yi0yLjEyLnRhci54ei5zaWcKClJl
bGVhc2UgaXMgc2lnbmVkIHdpdGggdGhlIGZvbGxvd2luZyBmaW5nZXJwcmludDoKICBCRTVDIDIz
MjAgOUFDRCBEQUNFIEIyMEQgIEIwQTIgOEM4MSA4OUYxIDk4OEMgMjE2NgoKSXQncyBhbHNvIGF2
YWlsYWJsZSBhcyBhIHNpZ25lZCBncnViLTIuMTIgdGFnIGluIG9mZmljaWFsIGdpdCByZXBvc2l0
b3J5LgoKSWYgeW91IGRvIG5vdCBoYXZlIHh6IHN1cHBvcnQgYWx0ZXJuYXRpdmVseSB5b3UgbWF5
IGNvbnNpZGVyIGZpbGUKaHR0cHM6Ly9mdHAuZ251Lm9yZy9nbnUvZ3J1Yi9ncnViLTIuMTIudGFy
Lmd6IGFuZCBpdHMgc2lnbmF0dXJlIGF0Cmh0dHBzOi8vZnRwLmdudS5vcmcvZ251L2dydWIvZ3J1
Yi0yLjEyLnRhci5nei5zaWcKCklmIHlvdSB3YW50IGEgYmluYXJ5IHZlcnNpb24gZm9yIFdpbmRv
d3MgKGkzODYtcGMsIGkzODYtZWZpIGFuZCB4ODZfNjQtZWZpCmZsYXZvcnMpIGl0IGlzIGF2YWls
YWJsZSB1bmRlciBodHRwczovL2Z0cC5nbnUub3JnL2dudS9ncnViL2dydWItMi4xMi1mb3Itd2lu
ZG93cy56aXAKYW5kIGl0cyBzaWduYXR1cmUgYXQgaHR0cHM6Ly9mdHAuZ251Lm9yZy9nbnUvZ3J1
Yi9ncnViLTIuMTItZm9yLXdpbmRvd3MuemlwLnNpZwoKVGhlIEdSVUIgZG9jdW1lbnRhdGlvbiBo
YXMgYmVlbiBhbHNvIHVwZGF0ZWQgYW5kIGlzIGF2YWlsYWJsZSBhdApodHRwczovL3d3dy5nbnUu
b3JnL3NvZnR3YXJlL2dydWIvZ3J1Yi1kb2N1bWVudGF0aW9uLmh0bWwKCkRhbmllbAoKX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWls
aW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2dydWItZGV2ZWwK
