Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 50551E7AD78
	for <grub-devel@archiver.kernel.org>; Tue,  3 Oct 2023 17:10:53 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qniun-00076f-SC; Tue, 03 Oct 2023 13:10:33 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1qniul-00075E-EJ
 for grub-devel@gnu.org; Tue, 03 Oct 2023 13:10:31 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1qniug-00033G-Rp
 for grub-devel@gnu.org; Tue, 03 Oct 2023 13:10:31 -0400
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 393Dwq84015976; Tue, 3 Oct 2023 17:10:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : content-type : mime-version; s=corp-2023-03-30;
 bh=qQ3r0DBxV99UZkKUej0aOiSmDHZmTFzFILBBHRoFJms=;
 b=eMUKAhdDwGQwoAKd6mnGZ8NLabAUCHDV1SjBwC57kGFsJcnW7iSwOa1GrSe4IP7+Blcx
 vkO4AykImQbMUbSs3t19Qr/+0agPvuTSSB0MSCOvUThvmtc1qKwv+QAeFZeNOoFDZsER
 Pksl5hTUX1TKXsWk4QxeIRNLtjBJYuWtO9umGOGZSBMG97fd8Ht0mz3x7/PHQ6Da1gS2
 uIw33jKGzS4zmmiQ7EPftBMlibF9cn3dBgMSMOVqfOUYHepEzvEIUGQKTxGtRU0mxa+p
 TdiH8yIjZ4lpOUPIgnQwtjL71pGeeB3fLAhTimq77D0PIA7UpBy4jL8luaTyWOd5ZqAT bA== 
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3tebqdw96v-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 03 Oct 2023 17:10:23 +0000
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 393GbXbW002853; Tue, 3 Oct 2023 17:10:22 GMT
Received: from nam11-co1-obe.outbound.protection.outlook.com
 (mail-co1nam11lp2169.outbound.protection.outlook.com [104.47.56.169])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3tea46ae5k-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 03 Oct 2023 17:10:22 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=Ua1rmqnmXf+cAkny+cN94c3QB/pqi2Dv+VbydrUZeAdZzogIhh/Hg21rle5xYbYVCvvIIyYfKsztyKRkbdeYSCcJ1hC04HGYg8fUJF7Lm+3qOZOPhWzD3Y3VjNVMx7nPkK+WWmEHtmToxyfSNXPWxu/8cEdWOSQF3H9FLqUac10JZxhYsJwsDFLGeaWeM7JjMCfOjjLgkdI9qcYta9LxWRHDwVeHXUZa8XQApcZ8BYxphlzoJwjyzbwy+qNTkuJMOEeMHDGed8kNkau0bCqVacc3oEau/a7DjnIzQyLq1UOeo/9GwoNp5+GMmi5KPss8hPqcGXHAQOkyem22dnwmIA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qQ3r0DBxV99UZkKUej0aOiSmDHZmTFzFILBBHRoFJms=;
 b=LCmfFX2Kg0xAWHgAkqH+9iGeuXRKGOI42cmSGPPPWb2m/iePGslAVQCBgzMuphqh3VHijcjuWQ34TDXkwCvue18+qeXKx072v64tESXCsayrppbfIVaui/5sCXo9dgZ/BRRdId+0NkiwHpNUk4gUI3XB7rJPWVubzHLHmRbgGiTFfbdo+YUnfWN66dJzQJjeVx2wpaEtcXvPHyWD3bzoqSmmnj1mbIb19/83rpRfyNqe4UMbhrqTjN9NoKd3z9PIkyKwLN/jppWEZg0db5zBd9A7hsZ8PtcJGXDKSdRPgl2ZP4CSJhl2STNUVutWBybVpHhQHAYZs7Tyz+7I9IaFdQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qQ3r0DBxV99UZkKUej0aOiSmDHZmTFzFILBBHRoFJms=;
 b=s2od7yMTkcL6sZPVu4p6FAAbfnl/e9ENorSIrpeP5burZ2ovWaDAXid7lVkySLSV1dYd5ST8H0hr057VXPIhqTibo0yfE9EsgNdLJaPdQ6P2Tzzfb66r7ZGkgvRjZt+mCvmDslqlhTpUkLVotqqgArud6zC6v2e4APfknvK1BlE=
Received: from LV8PR10MB7920.namprd10.prod.outlook.com (2603:10b6:408:1fd::10)
 by LV8PR10MB7968.namprd10.prod.outlook.com (2603:10b6:408:200::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6838.33; Tue, 3 Oct
 2023 17:10:20 +0000
Received: from LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::511e:308b:285c:4dc9]) by LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::511e:308b:285c:4dc9%4]) with mapi id 15.20.6838.024; Tue, 3 Oct 2023
 17:10:19 +0000
Date: Tue, 3 Oct 2023 19:10:10 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Cc: dfirblog@gmail.com
Subject: [SECURITY PATCH 0/6] GRUB2 NTFS driver vulnerabilities - 2023/10/03
Message-ID: <ZRxK8s4nQV2jBq/9@tomti.i.net-space.pl>
Content-Disposition: inline
X-ClientProxiedBy: WA2P291CA0024.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1e::15) To LV8PR10MB7920.namprd10.prod.outlook.com
 (2603:10b6:408:1fd::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR10MB7920:EE_|LV8PR10MB7968:EE_
X-MS-Office365-Filtering-Correlation-Id: 4c3246df-d8ff-4485-4279-08dbc4339ed5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: agm+3uAl3p8lc2dPljeCDAragdPUbmdZW6kAPcLtqBkZRSIP3zKkdhUMNXaTy0FuSI7Zi6YFoQX8lvLmOgR8CnJ+YsdMANQ4LEpacaAEeJ2GWMG5zQEhN4wRrWg16WZal2W9P2j8n2yd3wWmnr4JdneYLdeA74Er6kJZZIHFWLaxfRNtdgaCwBfcW4BY/SiEpWiUFd4/hh1tSV1/4gviXhKq4R4003oXQsEEDRFM3pYnkJfz7h/CZVMikjBJsSYGro48My1w7yAL+cxk0ajG+eTEigZ1O7zqwYFg/KCYIEKDDxMCid/wVmaAivaDXacZ9nCU+umMdJ0fb2RSifQhcWa62tmDjOS7r4e8noxTqxPaT3XWtmeuVIcFp3rRrdHHqaqIuB8Y80njeCq0zKSZJpOCNFcTY5S0KTbHrPWAIe+Hs2Es31FvMjSRAEHmV6X663IDAPVxq5lEeGCjgOMdyHXL7deYfX8r3U0ZeCFNz8xbQ5bUJ98F+2NmGrEkGlYlZCsSrWl2v1Kyh5mT3P7x0YdBKgFt6cPW79Gdi6PLLwA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8PR10MB7920.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230031)(366004)(136003)(346002)(396003)(376002)(39860400002)(230922051799003)(1800799009)(64100799003)(186009)(451199024)(966005)(6506007)(6666004)(478600001)(6486002)(6512007)(9686003)(26005)(83380400001)(15650500001)(2906002)(6916009)(41300700001)(66556008)(44832011)(66946007)(5660300002)(8676002)(8936002)(66476007)(4326008)(316002)(38100700002)(86362001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?lyUz//AThN2DpHwTje09beOHdSWwUnZw4gOXfXeIOWcUAv9gslwDj840QZZL?=
 =?us-ascii?Q?YoMQFmhfj9PN22K8gnrhIEsrtQ69xb+Keo9oHSuQLQQ8rEMwnhy3y8jhSzJz?=
 =?us-ascii?Q?z1YyguqffOaLsyUP+pkHWbHCwtrPBCacizJmk/1on40FPL+D4vZLdmS/rBkq?=
 =?us-ascii?Q?xCAxRNUwQU+GmC/W5fCdXmxfIk8ZADcuTSiB2kYsNcCy3MChA8cOBU30VbZg?=
 =?us-ascii?Q?pZWNqRUyE6w/huhYenq0vmwaD721MVSRjNp+6ZEBskKdar/b1W3eGqgbdGlW?=
 =?us-ascii?Q?BHsuDKUby4oPlcJcp5342KP4yUkQf41H6yIKS6lNudRqlpHVB9870y4gItuI?=
 =?us-ascii?Q?nfpt8iW21PKPxf+Q91rgP1DHg0t7dVJRLgI2HvUaBJlLeD6FjpQbrPbd58/n?=
 =?us-ascii?Q?gM5pTkLI5uIYHzmRqYOEcC4Wok90W3RC88wXto9ymyND/iQ4n1c4ERORqexC?=
 =?us-ascii?Q?v+s1bFq9Cw4ENWxYWytxTBRYt+sJNf7g6Ts4I7eGQ9/3m2jvvd3Qerg8SC4i?=
 =?us-ascii?Q?O/nODrSNif3bFX4geWm0vVXoWYhfIdWRioTKTNQPJdH5aLBD1p6AcFCcr6NH?=
 =?us-ascii?Q?nLlI5+ONXjhqPDnzXs0hLwV5D0tJm28t08+QgL4sD/yx4QuKSn0yjHNc84rw?=
 =?us-ascii?Q?W9XPLJ/Ssyz4kSghdKS1prZl3k6y72nVE4Ae4LKMtLxZUZa7IyCzmhXY2vxV?=
 =?us-ascii?Q?dcyFdNfUsOv4iHVygSHBTyXqGhNWvjspAqkv1MfsQe7kuweegxiDMs1t9b4a?=
 =?us-ascii?Q?3f0alopZax2F1TBGoPOja2q47Wlk5W2yvLslylfov5P4KZS0TqiM8gqfvbbp?=
 =?us-ascii?Q?dyFjEI3QstFn7iDyi/tY/rCDJXh2sot7aC8dOC5fI28dDyuc8pBWroDOys7D?=
 =?us-ascii?Q?5XzjOKkO123cWvumOx05+FGuzcYau6C4N9To2YshC2LxtMcoJF8pIgOWgxUu?=
 =?us-ascii?Q?1GCklhPQ2hyFkiQblhKpPn1rDPoknyZbLNnlBwGBx8yDPQrzKaMzHzob6vSf?=
 =?us-ascii?Q?IckkzDUURqbR8Isr8vwxdmkMCXIz2i9/QzhsADYbLnwPOwlKoV1HojqYW5go?=
 =?us-ascii?Q?DgLlWOwe/fWGIdNrvv3U911UUX4plLjVvvgqiZNVQuUSnh75epjdI+z7K7kF?=
 =?us-ascii?Q?DrhfYJOOrM+fqupMdCEYkI1VQPqoFySYGl546d8hIlp21no2CijghYAc4yI2?=
 =?us-ascii?Q?MJofxkmaWGuTSPkAW6dB20RmCubqch5K0122wYM2Dg701FLKV0Q2OO40ocE4?=
 =?us-ascii?Q?3woOaybZtgBVVYvNZOSYFs9lFuAVlLScLKJXrvsYve/1zAv7Fhf9nfde5VbP?=
 =?us-ascii?Q?ul9CNrcf+KigsfWZMn6Jmv2lOI+gjG0yzj0+fpGmUWJL4zMHkHW7cTjx1HBd?=
 =?us-ascii?Q?2gjqfqeN31f6sk54sEHI7XzdP2nAbVQdr90DrE2Em7WM/k9c75V9h4XVhNDL?=
 =?us-ascii?Q?INrakTEd9wyic/c1uFh5HyQf4QgXgpv0/E3IvQP39dtwfP/oRAIpfrgXrtP1?=
 =?us-ascii?Q?QBCG9NSdNiQNROE9JNQoe8g6nQfi6xhnMETCrCK01AzEslBiy/u44he21iDJ?=
 =?us-ascii?Q?NoJ61C+p4pe1bUC4S+/l+yPybwlc55Dq7roKpdp3?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: Ro/8TbUnZdkQlyXhrI+Rm3+Tp+JaGguwUJFOCbOqp0rcBh0X6JCHl2lYkYHvIVAov8vshB9jovc9eQkSGi7g7AEHkLNfAZJNc40S+uxipjjMEuCAcl8XbwK0gLNbrf01xqwlKjAh74d7DW0CB51QHGR7Bfmfy8yNgFnDYNr73fc+SYO5BkDIKFgJGF1c3yKdw/3CGRny/zNGO8lpOL8t1lPWzaiW+Gp11OBUVg85uuOUa9j1ywpVXS7RSTnpqARqJML4y3OOpGAhH+IhcQWOU5gPv41afVOll7A7bgpGghiw1qVup4fUqKpgpLJmgODsJikgMiZIbmen2y1JeSaVYko+lqswxZx4DTWkgu9qypQJd2YjpWG8R+CaujxGk8GdCK7gygz+8+vVyp2XgzPwxTNWW4zdh5TVdoXDjklQZwJUFVOPjv7kn9dT6qTGDI/vKD1PifLR2IqYhqWHrzAIIDvb79tkL+tcHge46vO6DnXKj62dv1teIUWldZvP+PfjF6i31yHSweWNkBx0I0S2Qxshy22CxIMIwxskmvrsCqm7En2uL1P6zwng37crE5l/YaujyfQ2mNW5C2zCmvS2Q7zbw6kN5lELSJJ7cmQmfSBvbAhdj/GVdVWNGC9pLqwDW0TtEjAi1hQdS14FOlZ3CIjkYR+6cYvCTRhewF0lnqGGNsB0T3ery9Vypja24anKhoDBZ3OslsI/U3roLmZzruk15hetorBDnkq6WhfJ3ykxIyXoSkV+dG3fy/qgWgNXHHWJsJWzp4yPtOWO30UkUQ==
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4c3246df-d8ff-4485-4279-08dbc4339ed5
X-MS-Exchange-CrossTenant-AuthSource: LV8PR10MB7920.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Oct 2023 17:10:19.1132 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CS8yte6neOxRN3wyJmKFZdS4zqP8C2S82VPTIvcGibkHtVf5qL4w8q8NfPzsRStIhbPkWEtXA4+JBOqF8I847w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR10MB7968
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.267,Aquarius:18.0.980,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-10-03_14,2023-10-02_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxlogscore=999 mlxscore=0
 spamscore=0 malwarescore=0 suspectscore=0 phishscore=0 bulkscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2309180000
 definitions=main-2310030130
X-Proofpoint-GUID: fmb7CBZ3B6PqNT6aHbyjuLsDMyL1SNFf
X-Proofpoint-ORIG-GUID: fmb7CBZ3B6PqNT6aHbyjuLsDMyL1SNFf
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

SGkgYWxsLAoKVGhpcyBwYXRjaCBzZXQgY29udGFpbnMgYSBidW5kbGUgb2YgZml4ZXMgZm9yIHZh
cmlvdXMgc2VjdXJpdHkgZmxhd3MgZGlzY292ZXJlZAppbiB0aGUgR1JVQjIgTlRGUyBkcml2ZXIg
Y29kZSByZWNlbnRseS4gVGhlIG1vc3Qgc2V2ZXJlIG9uZXMsIGkuZS4gcG90ZW50aWFsbHkKZXhw
bG9pdGFibGUsIGhhdmUgQ1ZFcyBhc3NpZ25lZCBhbmQgYXJlIGxpc3RlZCBhdCB0aGUgZW5kIG9m
IHRoaXMgZW1haWwuCgpEZXRhaWxzIG9mIGV4YWN0bHkgd2hhdCBuZWVkcyB1cGRhdGluZyB3aWxs
IGJlIHByb3ZpZGVkIGJ5IHRoZSByZXNwZWN0aXZlCmRpc3Ryb3MgYW5kIHZlbmRvcnMgd2hlbiB1
cGRhdGVzIGJlY29tZSBhdmFpbGFibGUuCgpGdWxsIG1pdGlnYXRpb24gYWdhaW5zdCBhbGwgQ1ZF
cyB3aWxsIHJlcXVpcmUgdXBkYXRlZCBzaGltIHdpdGggbGF0ZXN0IFNCQVQKKFNlY3VyZSBCb290
IEFkdmFuY2VkIFRhcmdldGluZykgWzFdIGRhdGEgcHJvdmlkZWQgYnkgZGlzdHJvcyBhbmQgdmVu
ZG9ycy4KVGhpcyB0aW1lIFVFRkkgcmV2b2NhdGlvbiBsaXN0IChkYngpIHdpbGwgbm90IGJlIHVz
ZWQgYW5kIHJldm9jYXRpb24gb2YgYnJva2VuCmFydGlmYWN0cyB3aWxsIGJlIGRvbmUgd2l0aCBT
QkFUIG9ubHkuIEZvciBpbmZvcm1hdGlvbiBvbiBob3cgdG8gYXBwbHkgdGhlCmxhdGVzdCBTQkFU
IHJldm9jYXRpb25zLCBwbGVhc2Ugc2VlIG1va3V0aWwoMSkuIFZlbmRvciBzaGltcyBtYXkgZXhw
bGljaXRseQpwZXJtaXQga25vd24gb2xkZXIgYm9vdCBhcnRpZmFjdHMgdG8gYm9vdC4KClVwZGF0
ZWQgR1JVQjIsIHNoaW0gYW5kIG90aGVyIGJvb3QgYXJ0aWZhY3RzIGZyb20gYWxsIHRoZSBhZmZl
Y3RlZCB2ZW5kb3JzIHdpbGwKYmUgbWFkZSBhdmFpbGFibGUgd2hlbiB0aGUgZW1iYXJnbyBsaWZ0
cyBvciBzb21lIHRpbWUgdGhlcmVhZnRlci4KCkkgYW0gcG9zdGluZyBhbGwgdGhlIEdSVUIyIHVw
c3RyZWFtIHBhdGNoZXMgd2hpY2ggZml4IGFsbCBzZWN1cml0eSBidWdzIGZvdW5kCmFuZCByZXBv
cnRlZCB1cCB1bnRpbCBub3cuIE1ham9yIExpbnV4IGRpc3Ryb3MgY2Fycnkgb3Igd2lsbCBjYXJy
eSBzb29uIG9uZQpmb3JtIG9yIGFub3RoZXIgb2YgdGhlc2UgcGF0Y2hlcy4gTm93IGFsbCB0aGUg
R1JVQjIgdXBzdHJlYW0gcGF0Y2hlcyBhcmUgaW4KdGhlIEdSVUIyIGdpdCByZXBvc2l0b3J5IFsy
XSB0b28uCgpJIHdvdWxkIGxpa2UgdG8gdGhhbmsgTWF4aW0gU3VoYW5vdiBmb3IgcmVzcG9uc2li
bGUgZGlzY2xvc3VyZSBhbmQgcHJlcGFyYXRpb24Kb2YgcGF0Y2hlcyByZXF1aXJlZCB0byBmdWxs
eSBmaXggYWxsIGtub3duIGlzc3Vlcy4KCkRhbmllbAoKWzFdIGh0dHBzOi8vZ2l0aHViLmNvbS9y
aGJvb3Qvc2hpbS9ibG9iL21haW4vU0JBVC5tZAoKWzJdIGh0dHBzOi8vZ2l0LnNhdmFubmFoLmdu
dS5vcmcvZ2l0d2ViLz9wPWdydWIuZ2l0CiAgICBodHRwczovL2dpdC5zYXZhbm5haC5nbnUub3Jn
L2dpdC9ncnViLmdpdAoKKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioq
KioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKgoKQ1ZFLTIwMjMtNDY5MiBncnVi
MjogT09CIHdyaXRlIHdoZW4gcGFyc2luZyB0aGUgJEFUVFJJQlVURV9MSVNUIGF0dHJpYnV0ZSBm
b3IgdGhlICRNRlQgZmlsZQo1LjMvQVY6TC9BQzpIL1BSOkgvVUk6Ti9TOkMvQzpOL0k6SC9BOk4K
ClRoZXJlIGlzIGFuIG91dC1vZi1ib3VuZHMgd3JpdGUgaW4gZ3J1Yi1jb3JlL2ZzL250ZnMuYy4g
QW4gYXR0YWNrZXIgbWF5CmxldmVyYWdlIHRoaXMgdnVsbmVyYWJpbGl0eSBieSBwcmVzZW50aW5n
IGEgc3BlY2lhbGx5IGNyYWZ0ZWQgTlRGUyBmaWxlc3lzdGVtCmltYWdlIGxlYWRpbmcgdG8gR1JV
QidzIGhlYXAgbWV0YWRhdGEgY29ycnVwdGlvbi4gQWRkaXRpb25hbGx5LCBpbiBzb21lCmNpcmN1
bXN0YW5jZXMsIHRoZSBhdHRhY2sgbWF5IGFsc28gY29ycnVwdCB0aGUgVUVGSSBmaXJtd2FyZSBo
ZWFwIG1ldGFkYXRhLgpBcyBhIHJlc3VsdCBhcmJpdHJhcnkgY29kZSBleGVjdXRpb24gYW5kIHNl
Y3VyZSBib290IHByb3RlY3Rpb24gYnlwYXNzIG1heQpiZSBhY2hpZXZlZC4KClJlcG9ydGVkLWJ5
OiBNYXhpbSBTdWhhbm92CgoqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioq
KioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqCgpDVkUtMjAyMy00NjkzIGdy
dWIyOiBPT0IgcmVhZCB3aGVuIHJlYWRpbmcgZGF0YSBmcm9tIHRoZSByZXNpZGVudCAkREFUQSBh
dHRyaWJ1dGUKNS4zL0FWOlAvQUM6TC9QUjpOL1VJOk4vUzpDL0M6SC9JOk4vQTpOCgpUaGVyZSBp
cyBhbiBvdXQtb2YtYm91bmRzIHJlYWQgYXQgZ3J1Yi1jb3JlL2ZzL250ZnMuYy4gQSBwaHlzaWNh
bGx5IHByZXNlbnQKYXR0YWNrZXIgbWF5IGxldmVyYWdlIHRoYXQgYnkgcHJlc2VudGluZyBhIHNw
ZWNpYWxseSBjcmFmdGVkIE5URlMgZmlsZSBzeXN0ZW0KaW1hZ2UgdG8gcmVhZCBhcmJpdHJhcnkg
bWVtb3J5IGxvY2F0aW9ucy4gQSBzdWNjZXNzZnVsIGF0dGFjayBtYXkgYWxsb3cKc2Vuc2l0aXZl
IGRhdGEgY2FjaGVkIGluIG1lbW9yeSBvciBFRkkgdmFyaWFibGVzIHZhbHVlcyB0byBiZSBsZWFr
ZWQgcHJlc2VudGluZwphIGhpZ2ggY29uZmlkZW50aWFsaXR5IHJpc2suCgpSZXBvcnRlZC1ieTog
TWF4aW0gU3VoYW5vdgoKKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioq
KioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKgoKIGdydWItY29yZS9mcy9udGZz
LmMgfCAxMjEgKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysr
KysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysr
LS0tLS0tLS0tLS0tLS0tLQogMSBmaWxlIGNoYW5nZWQsIDEwNSBpbnNlcnRpb25zKCspLCAxNiBk
ZWxldGlvbnMoLSkKCk1heGltIFN1aGFub3YgKDYpOgogICAgICBmcy9udGZzOiBGaXggYW4gT09C
IHdyaXRlIHdoZW4gcGFyc2luZyB0aGUgJEFUVFJJQlVURV9MSVNUIGF0dHJpYnV0ZSBmb3IgdGhl
ICRNRlQgZmlsZQogICAgICBmcy9udGZzOiBGaXggYW4gT09CIHJlYWQgd2hlbiByZWFkaW5nIGRh
dGEgZnJvbSB0aGUgcmVzaWRlbnQgJERBVEEgYXR0cmlidXRlCiAgICAgIGZzL250ZnM6IEZpeCBh
biBPT0IgcmVhZCB3aGVuIHBhcnNpbmcgZGlyZWN0b3J5IGVudHJpZXMgZnJvbSByZXNpZGVudCBh
bmQgbm9uLXJlc2lkZW50IGluZGV4IGF0dHJpYnV0ZXMKICAgICAgZnMvbnRmczogRml4IGFuIE9P
QiByZWFkIHdoZW4gcGFyc2luZyBiaXRtYXBzIGZvciBpbmRleCBhdHRyaWJ1dGVzCiAgICAgIGZz
L250ZnM6IEZpeCBhbiBPT0IgcmVhZCB3aGVuIHBhcnNpbmcgYSB2b2x1bWUgbGFiZWwKICAgICAg
ZnMvbnRmczogTWFrZSBjb2RlIG1vcmUgcmVhZGFibGUKCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2
ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRl
dmVsCg==
