Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1o6tn8-0005f8-37
	for mharc-grub-devel@gnu.org; Thu, 30 Jun 2022 09:01:06 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:33800)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1o6tn4-0005YV-D6
 for grub-devel@gnu.org; Thu, 30 Jun 2022 09:01:04 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32]:16392)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1o6tn0-00064H-VW
 for grub-devel@gnu.org; Thu, 30 Jun 2022 09:01:02 -0400
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.5/8.17.1.5) with ESMTP id 25UCws29009828;
 Thu, 30 Jun 2022 13:00:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2021-07-09;
 bh=4QxsbXCXmCcobPzLi9mpa+Oab2+81h7NGNSrg2m4y3M=;
 b=f4ovPTD9GT/MEouN+8XfF5Psv0Sc3LpWSFueSvFQDI9UF5oJT0Uv8g2mwM8Jlce2yiiK
 E56JBUW3oAxW/LtgLV/LPcG4WN2NaSFyzG9bSpYlVNqy6BcJaeWo01ZW/1yfKPpJ5A83
 KSYvANVsazYjwQdT2tOP8osuTjOQq3bJAMBI8zL+kslVvr9QJ8z73VSiBmfUOd0sKcou
 HTohXGDfjsFf7HguZyMe1i3FtKzy6brNXSv/+91r/yhbXPr9xifnbOpb+PCUooak4lVB
 OscPkscVNMccUzalJBA/0vBMlTOIjt2UBdHpNsGG4SvKwEpZEu9ykAoZsDaxzcmY4snd Kw== 
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3gwtwuc6d3-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 30 Jun 2022 13:00:32 +0000
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.16.1.2/8.16.1.2)
 with SMTP id 25UD0TD8026429; Thu, 30 Jun 2022 13:00:30 GMT
Received: from nam11-co1-obe.outbound.protection.outlook.com
 (mail-co1nam11lp2173.outbound.protection.outlook.com [104.47.56.173])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com with ESMTP id
 3gwrt40m2f-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 30 Jun 2022 13:00:30 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=IX/seo+QOPxDN+0SB4JDYC/2iKFA3LTsgIh44GaGlkbJL+VlqsKy6iWP7ltupwv/M/PAYV8M38Z4P6Vec0JDFYVPPbsZgnppWXdvCIRxeAEBD+up8oDv8jjd1ZvZl2/P1wqz+6PM30ouklzTPfqWX1uwQ/WcKth7PcrvHE9Yc12PMU18AVAvuVk7f0j9Xen/Y4WHVNGYIiSEz4QxRkwYDXqfKRQ9ljIw6kogGT7p4BYNa31hqA9D+D4gljTOSUUIeNFNH/Rt1MWqxakCuPQHOK+Ne8wKA5mqU7SozDIBVnyCoeXIyEGE4M95rRjP29XNbEZbZKRZz6Y6Sr94SPnuoQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4QxsbXCXmCcobPzLi9mpa+Oab2+81h7NGNSrg2m4y3M=;
 b=EzjA0w97uhbQ3aj4mfc1TOoU1deH4yycIgYLL17jroG/kTsSgPwmSIIFwBz6cgreehhWeH0zW+v+cWpHwhKAuAFu4YX69y07GWjJIx+CKqivccjlc4JO7h+1xQmDWn1KZvM4jU+HpzaV0npw/0NSSQQ8Kd9Jvd8vvrsbfMP97YpaFsBkhjmw3c5ixuliqPQRgQ6dAoLxDxQd9kRPChCHNge4OQ3/NHNB3C/t8HsRtB2HQt+X/fKUWTxMbHZ/W9MwZABZqxH0QwUwBO8sP77iwOY5TsIA20AZsBv4tjPconzPkMF4E1X5PimkvRturlMMIL02nEzH2mplI2SwEoXPhw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4QxsbXCXmCcobPzLi9mpa+Oab2+81h7NGNSrg2m4y3M=;
 b=dkpgCbD8U4kNLR7I7t/8aDUY7DuJ0NZwygTxruO95rqZt7N0sovJkySBJ3Y3qrxdLb3QqMdGmWqA/kOhFWpHVckT9WKCPzq1XN8D5+s+5g0CeYeMso2LCj6za20FauzvmQrxk/ztHk3MLlb0UEzLO3/LOuOQ8WoRMCBI08wSNzA=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by BLAPR10MB5025.namprd10.prod.outlook.com (2603:10b6:208:30d::24)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5395.14; Thu, 30 Jun
 2022 13:00:26 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::adab:a074:4b4:c596]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::adab:a074:4b4:c596%6]) with mapi id 15.20.5373.018; Thu, 30 Jun 2022
 13:00:25 +0000
Date: Thu, 30 Jun 2022 15:00:18 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Xiaotian Wu <wuxiaotian@loongson.cn>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 WANG Xuerui <git@xen0n.name>, ardb@kernel.org, arei@altlinux.org,
 atish.patra@wdc.com, leif@nuviainc.com, tekkamanninja@gmail.com,
 xypron.glpk@gmx.de
Subject: Re: GRUB 2.12 release, etc.
Message-ID: <20220630130018.hrlw3zzijfxda7ks@tomti.i.net-space.pl>
References: <20220610172058.6qqt4mkgktg5zlan@tomti.i.net-space.pl>
 <8de55d6a-3c1a-e803-b1b7-cf17c89607f4@loongson.cn>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <8de55d6a-3c1a-e803-b1b7-cf17c89607f4@loongson.cn>
User-Agent: NeoMutt/20170113 (1.7.2)
X-ClientProxiedBy: BE1P281CA0018.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:15::20) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 155a3fff-a28a-4b8b-854a-08da5a988019
X-MS-TrafficTypeDiagnostic: BLAPR10MB5025:EE_
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: mFWmcnsdzRMZfETMg8AnOUdt7GBttwoqFfsbxjhJVdjP3UJx9htpR4XZDvg5r4K41h5dWTBwuxKE2bh3BSMVYgrLTuiLA4mRRujuPNrlE/uzWPw1+h9pQpHIvCD09+3mZatxWNZvNvqFP/NdrZTTgcl0yjVE2YBdfCySK2DifHWNYTcxEAwbY/Jm7VuRtfqv8dE3nNnmwBEMEL7d/WrSxezeWKCXS0vYkYuDDZgDNA5GvRS8Z1W26SonEMsS+DAIByYFv67UEw18G/s0LEZQV1ckqPZRNySWiw6qedu+imkhrjsDli7DwnQtYkuqeRQjBWb0nXOI8O10/p6Nlm8lUbhGBxdRyLMYf99CMlb0P3d24DgVmAZti/yrWOrEcl25lv6IYo25KOibgnssgKGts2/EGtP0LnFGxJfwZzyce6i6QEx3zzUIN79gG9lTVxQxc8axLnMTFoY//fWHHb3hS8SKdqaNgLWlQjuXMCMo2q0TFPbgFMDbRFfIpuFkkwcIfat1g1KH7qwCK9H1iHdIjBZ7g7LJXbM8RID0kpw6b4dXRFvXpqrXgzK7FWrNl9JkjA2A5ALe6cZdp1PwAsFLj7syrcCEna3ImNK9Saw00JeNsTt86RDgK6pO7IQ/L2eLndHMKfiMXNJD6/VG0KksdVRkxaqjwVkC8AJG4XZqLjvRzsydtO30qRV0Z5ufIMg5hRdwkXYq2lUhPHXNuO7JY32M4BfcohDsTTiKRdCrP2UmJy0VbZzIUYLoL66Z52+/QmIFHQbTDkNxj7wNDWAXPAYo7aXqje5EXoUUYTh07mR44UWVeR7qxi4pbpDmJQAPqobotH0Zd3MmcE/MDwVQQvPjUvAflW1/IUO48OOVtC0UIZamRWGig1yK3G1oo7lO
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230016)(136003)(346002)(396003)(366004)(376002)(39860400002)(478600001)(966005)(38350700002)(66556008)(38100700002)(6486002)(52116002)(26005)(6512007)(1076003)(9686003)(6506007)(8936002)(86362001)(6666004)(83380400001)(186003)(2906002)(41300700001)(8676002)(4326008)(44832011)(5660300002)(6916009)(54906003)(316002)(66946007)(66476007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?LP2TyviwgyqmzMySmjd8u4kQSEr5wikyNtErId614KXi+2ZVF454/P48WW8R?=
 =?us-ascii?Q?xufLOUMSXef2yIOuatTBu16g4dcx524pdHH7YkdNBQS/uhfN7XSbowZJYyTv?=
 =?us-ascii?Q?yP99mIjy8bHC3mG4cmtl7jADbkBItdwAND/VOrHv3sim9bMVh83cYI1ghrFq?=
 =?us-ascii?Q?rjNFrXo1MSnEFUj2UQVNUMa6p0e8bA2x6aqkMbNsTxz+j8vURrTg1+zYjkwU?=
 =?us-ascii?Q?PtiTWvQ8hAvEIVuc0Miz7Ot9qJ6fwk5mBBiQg+PIXnjYxHG6AB+DpwdiulVK?=
 =?us-ascii?Q?qjvDyIcHYb2/woLUTbt4Dx8e+PKYXFG9UTbxXntmVRq1C9OSkVKaSRifNSLt?=
 =?us-ascii?Q?cBUZWfnCTgHRzAPI+bDDJwEQUGgUFiKfkNri6LF63jurBF58abgTGfam0gq1?=
 =?us-ascii?Q?NQsSHqoHwTNkB+EL1XxessLXRwcOtpFNayT0Z8XPyQbNsDuras6o5DQeqQj6?=
 =?us-ascii?Q?CgZfFMc0PUoaaXE1nH2NUV9TStdkCPhVRlcnzfDpVw0qckbF4pny+IVDkTN7?=
 =?us-ascii?Q?TLTfiIf8xe8HqD6GtNdvZOP3Rv6X6o9arHHo7wlEFlzWoYPL9nWgrWJxYnB6?=
 =?us-ascii?Q?pjbFINK3UIAbmwnlVROHyXZk+AMsP+M5lc8tLWZ0vtQEK0sRjxIXx2vz0/Dw?=
 =?us-ascii?Q?BqYGnWUru1w5DCyTXkJ1kScutPdyUzyZGhWPFQgnU0RTKcxOuAwQZkcFt/56?=
 =?us-ascii?Q?b7InSa/ivKhIKjDBJjqrBuGdskaP14PdENPO3f7pf+nVhvJ26lriiSyllo1y?=
 =?us-ascii?Q?aDYCF4CGiJOhssjUsKk0or+ZPbJdEqbgQRev9GhvgvkNFkt3KqqYuyqMeG0S?=
 =?us-ascii?Q?Ei7+i/wGwEya0E4Lt4R6kRoCjkkSLO4dpX5q2vt2RrV8RuW8LalzSNGUSCKF?=
 =?us-ascii?Q?x0howtUnnsTISmDU1smC4SfrKljR8rAfZ7W0sttRZx51FC/p3hWErnFc/n7o?=
 =?us-ascii?Q?6aL+iIt6kKPPzQ3uq+jKIukQrTOyyJ5QyuLbNNpIcszavQK8PgRWMTM1Wrlu?=
 =?us-ascii?Q?4rV38v71xetk0k4olQVFzWUeQIsSDzH6yfbUZESHOlTgqB9sZ4v5HOOL2OHO?=
 =?us-ascii?Q?TbnIcEuDa9QBeOABNh4Axieo+bYD7HdMgwrMQy+mzYOHkxJnTZUHL84bicpU?=
 =?us-ascii?Q?dadv2cO6DUpgIHb+GLqdaLhK6fKg9OWuL5GAbyV5XC4mo8W3XYZAlfXttY8J?=
 =?us-ascii?Q?kVSbkSve3kWnoO5UJzwst7MORaOxm+DGhB/OtxVrypoK4TkH50/E23ylhiRI?=
 =?us-ascii?Q?1SMxo108lL/6S1rq8U1fQ/u2UsRQeu+04F211J389A9Wl1Pa2BFIdbC3GVNp?=
 =?us-ascii?Q?feVZCY0bVxamgzBVnrmnwXDQS6Py5k/t5NaIOx8PRYoJQxk2Y+f7PPUUbC2h?=
 =?us-ascii?Q?GolUX8AvW+s3GbXyJmVbdLeY3otjZ9mhtafhUxon+C5Xqr+aVbn6TbATkZc8?=
 =?us-ascii?Q?NRAoRw8fcN5ZIf4p3s9goM3jrg/D5Eh+iKEqhfPAepgUgZcumkhqkJaMzmQj?=
 =?us-ascii?Q?ASeqxOenm+RPC7RfT/0b3rz+D9CRJnTFdKweIK9e9MjdtUQzoZhHL7X6/wmm?=
 =?us-ascii?Q?V8onatLxbvHOnKJzSPs8MsN87GWGCjGoR4ZF1ARJXcTGjnnUGacOwf6jaWhD?=
 =?us-ascii?Q?Bw=3D=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 155a3fff-a28a-4b8b-854a-08da5a988019
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Jun 2022 13:00:25.8593 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NsHqoMjD0xE3L5VctIzetblp/Qr3z1RUHhDeut0tR8Hac5omXUM3j+k7iDV2DtrSIJPvZTVabA4a1r1D9FwnWA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BLAPR10MB5025
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:6.0.517, 18.0.883
 definitions=2022-06-30_09:2022-06-28,
 2022-06-30 signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 mlxscore=0 phishscore=0
 malwarescore=0 mlxlogscore=719 spamscore=0 adultscore=0 bulkscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2204290000
 definitions=main-2206300052
X-Proofpoint-ORIG-GUID: jwuzG3DSjT2X_jo-7r6VrXKVEKrlhFhl
X-Proofpoint-GUID: jwuzG3DSjT2X_jo-7r6VrXKVEKrlhFhl
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Thu, 30 Jun 2022 13:01:04 -0000

Hi,

Adding Ard, Atish, Fu, Heinrich, Leif and Nikita...

On Tue, Jun 14, 2022 at 05:48:39PM +0800, Xiaotian Wu wrote:
> Hi Daniel.
>
> Thank you for your release plan.
>
> I would like to ask, can GRUB-2.12 add a new LoongArch architecture support?

Sure, I will start reviewing them in the following weeks...

> LoongArch is a RISC instruction set from China. Currently, Linux-5.19 adds
> LoongArch CPU support and will support complete EFIStub in version 5.20.
>
> On GRUB, including 2 patch sets:
>
> 1. Add the basic support of LoongArch so that GRUB can run on the LoongArch
> machine. See https://github.com/loongarch64/grub/tree/dev/patchwork/base
>
> 2. Add the loader for kernel, but it depends on a series of patch of
> Loadfile2. See https://github.com/loongarch64/grub/tree/dev/patchwork/efi

Oh, LoadFile2, I think it would be nice if somebody revives this patch
series [1], [2]. I sent my comments a few months ago and nothing happened.
Nikita or anybody else, could you take my comments into account and post v4?

> These patchs are already available, and tested on CLFS and Archlinux for
> LoongArch.
>
> If we plan to support LoongArch in GRUB-2.12, I will update these patchs and
> release the 4th version of the patch for review.

If you could rebase them on latest master that would be perfect.

Daniel

[1] https://lists.gnu.org/archive/html/grub-devel/2021-10/msg00209.html
[2] https://lists.gnu.org/archive/html/grub-devel/2021-11/msg00084.html

