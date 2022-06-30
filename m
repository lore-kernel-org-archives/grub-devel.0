Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1o6tyI-00087A-Eb
	for mharc-grub-devel@gnu.org; Thu, 30 Jun 2022 09:12:38 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37678)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1o6tyG-00083p-3H
 for grub-devel@gnu.org; Thu, 30 Jun 2022 09:12:36 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32]:52212)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1o6ty9-0001vk-Cq
 for grub-devel@gnu.org; Thu, 30 Jun 2022 09:12:33 -0400
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.5/8.17.1.5) with ESMTP id 25UCx7Ic011610;
 Thu, 30 Jun 2022 13:12:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2021-07-09;
 bh=cYjRqV5dWzzdBjdjeajMsxSotvNOk0fnAvTKCvH/opI=;
 b=xLy84WW1LeAdJ93kYxxrEjkDzRD+NkRK0nIXX/uLT5Mfdj/5e6ZmGCjbaeOXl8hwD2i2
 i3njziyzCq5itdqfS6+3YOgEcwxxF+2Oh9c5VuSuProzRwzdw6w1unAusPOd1drWYWPY
 uDlI3XRiqdiLVO7SA4EcVMRywOzB7cgC4M9UvPoI7CfSuEXb34Fb0SGBzVsBz1pfdZsd
 7QYYIDUJLr+bdMSbvuywK6x3vAeEUnIG9qikdH9hd3UMXRVcUGgKMKpnq1qpwpkxtBIk
 F2KvPkcpVDygzovkNNtyVwxEf4H0N0jH3S4KCyRRjzjXEOzqLEqtivildub7KEdNRUvU Ig== 
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3gwrsckxqn-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 30 Jun 2022 13:12:22 +0000
Received: from pps.filterd
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.16.1.2/8.16.1.2)
 with SMTP id 25UDBYAL025279; Thu, 30 Jun 2022 13:12:21 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2108.outbound.protection.outlook.com [104.47.55.108])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com with ESMTP id
 3gwrt3q0wh-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 30 Jun 2022 13:12:21 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=QIzM0qpITtNT+ft68U0tf7Rg6VV6w+DmsjQAZlxJIdTzLbELD0fZMFE/zvddU+nocDQwmhGCcTSJX+46/avLsB3EwMuLzmIsODOfS3xfwzAAzFg7eFkSa/Omzzo4Efpsy09ySzGWqt8bhfvJRwkWAIEIWDxd0+4ucPurU4JBgwtUXYQ/FHyh+z0mbAg0BJMHUOuxLsgBwIlMvgH1scJwV0inljUzUIxnMey4nT5mYjNN70vnrjU1KMFMS8LuWSKulEgiRlxd7DYXY5ZxmatuGgvBWUdgO2Z4yWOYdLnE99T615FT2Dpmk6ij2TAVOuSwuJ5Id0mnIUB9hfXKJjarKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cYjRqV5dWzzdBjdjeajMsxSotvNOk0fnAvTKCvH/opI=;
 b=Wa2KDtCB5MhyYxZqYn1Khs0GWTOYio27jilkYRGvHJE5CxD6kpi4rv1Fzi5uIvYwK6UQfJ+MUdyK9k+r2vyFUrmPE8TjTbFbX1RRZ+jJm3KMYjwl7f5p3Qz9TDFiprVTfS8a3Aowz2Yzh4HEoeftusWQX3FAzFXZGyiHGsm0vcFnJL6r/2lRdVM6r3O+6OhfsBhEfZAPhgkeRSn9nTQK5YKSXu6IoUhUKN7PsYMLbMR7HAlCwwLQ/u18w1LTf6TxJABhPzWawjcigkJYKlAcWys7IPRp1p+SlhV1IPDU77o8GG9qPLYX0oiHEDdHYui9uy4H2LBWKOCw1t8RXlqoeQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cYjRqV5dWzzdBjdjeajMsxSotvNOk0fnAvTKCvH/opI=;
 b=Gvs+8j1GtJa434KhmyDue/hfDzCC3hV3yA8/g3cYyugnhldsaV5UmInSiqNPDwPER6bvOqf6TXlnMTccS2n1iV3qRHlbaAwv2X3TUTuwyWwVjH34IM6OZyQ2sx31zZS8QRo7jcKzV1Y8uOQJGtGuJXuKuIQP/V5py9w+1QZD3pM=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by BN8PR10MB3636.namprd10.prod.outlook.com (2603:10b6:408:bb::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5395.14; Thu, 30 Jun
 2022 13:12:19 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::adab:a074:4b4:c596]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::adab:a074:4b4:c596%6]) with mapi id 15.20.5373.018; Thu, 30 Jun 2022
 13:12:19 +0000
Date: Thu, 30 Jun 2022 15:12:13 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Glenn Washburn <development@efficientek.com>
Cc: Xiaotian Wu <wuxiaotian@loongson.cn>,
 The development of GNU GRUB <grub-devel@gnu.org>,
 WANG Xuerui <git@xen0n.name>
Subject: Re: GRUB 2.12 release, etc.
Message-ID: <20220630131213.tsubekvxwcgu2zzh@tomti.i.net-space.pl>
References: <20220610172058.6qqt4mkgktg5zlan@tomti.i.net-space.pl>
 <8de55d6a-3c1a-e803-b1b7-cf17c89607f4@loongson.cn>
 <20220614113047.2a024bce@crass-HP-ZBook-15-G2>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20220614113047.2a024bce@crass-HP-ZBook-15-G2>
User-Agent: NeoMutt/20170113 (1.7.2)
X-ClientProxiedBy: BE1P281CA0053.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:23::10) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 99dbe1d8-961c-4f68-eeb0-08da5a9a296e
X-MS-TrafficTypeDiagnostic: BN8PR10MB3636:EE_
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: Qf+dynIjAMEJh3a/WMLLy3lB9/WDsvVySZcejJA7M9iXTInjmTCjUaI9k6ltl14WZxcBVYe9O2HvrOjjmU0HCLhY9fGTKHOVzPJwohd2tvvTOyRQHQzbVR54UQb1qnXWzY0i2wBPgXUfFVLwG/i0kX+BauHpDJzBqEc6pLDE6GgM0CIe5uxNxFzpZM3zX5GEQ/EXfgwr2p6RfasIMJ/rsnr63ZXV8flBKqpqwzzZvkqg4mpti/8BAeaNaT0b9WRzVjZxsNKBFjjeZB9grR3raGHSWluh9LpGizY23xZV54xtqOYrVbsQaHbhpaak3XNpixd7VyLXcnmsnnHa/HkDHr9heYyvw9JW9P23+p0Wh5xunkuMW3Fen6TLFdEt1w2zNKH1pZU2lbSQUx7zQYk7LTJwu9xhG2Ff5vy3I3AOhXHsFtZkVo08ssACkG948z/lQU6k7QVSO+5PMj8dQjZjDEhQ1hO5MA+enyUcrL1Ct3IVo6WzKySD+3LwVK7zy2nlXRsmpaP+b8KdVH8YrOipZ0o9S2RFZIhYLVCBTuulVKiOE4eG5GpNszfGcxWqBYQLiVt//YSEq3N2JKrb34febZQemXitO9gQEV7tbp2z8s+ntII3RV9AZ7CsFOl8l/6JnoxNXEm6wbt5GetPjrXf5fzjhVSpWZy6wbhe3nSmZD06z5ASAnMVGW0oE8KgDJtAnO4iFD0BXvQDm224g9USWwtTw6CkJWNXWiSQiiuFoTz7K+AcsSqn9tCGrVVkjyx4g/o8k0OqZB4Nw5s06b/MTTndmD/pMIL9TValGUhuOhZswBWtYtOiSbKNhGgmBXk8l8L+rC8vH0ebqkn38fJV7LhHEXvHBF875xseyNOftUeK/j6y7Y6lBGV4/00oGq6N
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230016)(366004)(396003)(136003)(346002)(376002)(39860400002)(186003)(6506007)(9686003)(6512007)(5660300002)(26005)(1076003)(52116002)(966005)(6666004)(41300700001)(6486002)(54906003)(4326008)(8676002)(6916009)(316002)(66556008)(8936002)(44832011)(2906002)(66946007)(83380400001)(66476007)(38100700002)(478600001)(38350700002)(86362001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?cmJZ10+PgoCm+SDv8ivKx7DGrEbHeURHkniSxCJeeHf/TNdVenKek77PC+pm?=
 =?us-ascii?Q?hJr+IbMNSMja6PAm7H8PHPZB6Q8WWKnq7nnhEr0KB7oFQyngB2v2+huMzXvA?=
 =?us-ascii?Q?DYekJ7BsjY7WrMhje5Q50AIi8B4XPqNHIpzeUF/Z0zpfbX7bbO4QPFTh7tcH?=
 =?us-ascii?Q?mUjh1ad36q59pMvPH+3voITM2spfSbNPHCmOtaji9tgOyNbQPUqDCP4lr1ZT?=
 =?us-ascii?Q?TWoAVN7AcmamI3uJvd9oAi3jJ9xEDTBx+RjcN/YWeUUioD+QC23KVNsQCLhL?=
 =?us-ascii?Q?mQ2dZvubhKMlA6cX1+JN4kOLj17X76YYZibiF10XrmqzUc94pBuwgmZF1Pxl?=
 =?us-ascii?Q?RJHCJnrgU/EkbTKyVBtIZIxxwrK/XH6A8g1VhupRsgb3FOSB+hApVX5yRRBQ?=
 =?us-ascii?Q?qsKHzx4/uXrJ8xMyvESR9vdEKD9UGKAzaQT+PIyaElOb+xNrizm19YqN72Sm?=
 =?us-ascii?Q?c7uuNezqXbTWCO/QanQkI4TC7VF54tWOXsXHMKwO31SelizUS5px2Hw6Lwpu?=
 =?us-ascii?Q?CMZOKXveEQrzIMSaJvI9LziFpabfMxc/hV7C2sn39PMbUNlLeJi9AEbKmtd5?=
 =?us-ascii?Q?8JcaK8lEYm6FT+SqJTptNFt/lAWpiMzs1ntMUgU7Mi2Nd+FL7m02yvhXS4ma?=
 =?us-ascii?Q?DgYe+kWK+ceHTIVaO8UMy7Sz3wRBIJo0MLc+1P1UO7o9QlNxbPEVSl+J1IZs?=
 =?us-ascii?Q?1DKaD9u/t/wTsLnMY/SoO8W5sSt5m2T8kKKzcXeefBBnoMeWygINqGjxvrEi?=
 =?us-ascii?Q?PhqWi6V+/Ou6mA3i0neNFF8MydaXj1IOBlgpoBfV4JNhTdUHR+5fdgDL7GS6?=
 =?us-ascii?Q?lPzrPo7V74EqzQbCriRGDMM7Cs0URGjSij08auxqs60XOp1BdQ7DeMR06IIR?=
 =?us-ascii?Q?/Oc7aK537ISkYWWLmqRiBQtuLBIzZOTG4bnyVVBS7xqsCICLjfke8+YP1TWv?=
 =?us-ascii?Q?daV5N5yn5Hjr/+EnSFsYUGS9eehycSJZ8xbxXf5iPKVHWQ9wdZtZRYI6bci3?=
 =?us-ascii?Q?uwGtsyCzs3BpKXa9duASCXmVX7sfccilWmdQZwAy8KfoBi53N0HWG8CR4xZL?=
 =?us-ascii?Q?TZlJNTftXUh1QI7iA6nGS3jS7WluZE6DE6bjQCt+Kr5mhFYTUzQR5jLIL3Uw?=
 =?us-ascii?Q?4TYeGJoqeVIbGNwrvVXNGyS8IvZyPr8blZ1pdVE4g2/PZNvUjK8eiYFbg+sQ?=
 =?us-ascii?Q?P/fn8omSztS3Ub+z9q39GV036kYNliwGUtZ3YdjAcW2/R9WcMjM5c5goOpPr?=
 =?us-ascii?Q?52tNF5JkLl/BdeWL2HUb6/FBSQaNDo3fpDNBjt0Zs4D9dqU3Wq5x33B42rmI?=
 =?us-ascii?Q?lwuJq5QlUVPlzv5KdSbcXHUrQtAe01IbIVtTJQwC22Ufq7qk4QIxxIWhgaXO?=
 =?us-ascii?Q?sUuU2lqAknTTWFQf+OHIlS1GI9EDErwGZPSzeLusPtpQmd2N1fXP3yaahZ1X?=
 =?us-ascii?Q?7TMjFoGcg3Xaep5fBImI7wU6JxEiBXsvA1GEw5E7eEz7jBjBOofoeZtC8w+b?=
 =?us-ascii?Q?fwgAgN8LdNMGBJIKhPKw0ahbG1F8vv6ifLz08iQMLdpgQGuLU/gt5cPHgQkk?=
 =?us-ascii?Q?aC5em0XtqV0fxaEi4u8AdRlROoQjPIS9/FushIzQ+iHYgPHtjIlMNce6sBQh?=
 =?us-ascii?Q?Cg=3D=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 99dbe1d8-961c-4f68-eeb0-08da5a9a296e
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Jun 2022 13:12:19.4351 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: UhlDPyUuvpQyYuu1GojWtAceAJiH612mgWqzLPuMSKw9FBxGEvSBATZOoy00L22jydy6+Wha74U67wUZ9/+e6g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN8PR10MB3636
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:6.0.517, 18.0.883
 definitions=2022-06-30_09:2022-06-28,
 2022-06-30 signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 spamscore=0 bulkscore=0
 phishscore=0 mlxlogscore=940 adultscore=0 mlxscore=0 suspectscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2204290000
 definitions=main-2206300053
X-Proofpoint-ORIG-GUID: W8yRTFqHRF48Sky_X_QIg1o3_cIILN0c
X-Proofpoint-GUID: W8yRTFqHRF48Sky_X_QIg1o3_cIILN0c
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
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
X-List-Received-Date: Thu, 30 Jun 2022 13:12:36 -0000

On Tue, Jun 14, 2022 at 11:30:47AM -0500, Glenn Washburn wrote:
> On Tue, 14 Jun 2022 17:48:39 +0800
> Xiaotian Wu <wuxiaotian@loongson.cn> wrote:
>
> > Hi Daniel.
> >
> > Thank you for your release plan.
> >
> > I would like to ask, can GRUB-2.12 add a new LoongArch architecture support?
> >
> > LoongArch is a RISC instruction set from China. Currently, Linux-5.19
> > adds LoongArch CPU support and will support complete EFIStub in version
> > 5.20.
> >
> > On GRUB, including 2 patch sets:
> >
> > 1. Add the basic support of LoongArch so that GRUB can run on the
> > LoongArch machine. See
> > https://github.com/loongarch64/grub/tree/dev/patchwork/base
> >
> > 2. Add the loader for kernel, but it depends on a series of patch of
> > Loadfile2. See https://github.com/loongarch64/grub/tree/dev/patchwork/efi
> >
> > These patchs are already available, and tested on CLFS and Archlinux for
> > LoongArch.
> >
> > If we plan to support LoongArch in GRUB-2.12, I will update these patchs
> > and release the 4th version of the patch for review.
>
> I think it would be great to have LoongArch in GRUB. It should be a hard
> requirement that support for the architecture be added for the make
> check tests. This will require that QEMU have support for LoongArch. It
> looks like the current release of QEMU does not have support for
> LoongArch, but there is a patch series[1] which adds it. I presume that

What is the status of this patch series right now? If it is in or close
by I would ask for at least minimal tests for the LoongArch support in
the GRUB.

> will get accepted at some point. I'd suggest the tests be made assuming
> that (or some other patch LoongArch patch series) will get accepted.
> The INSTALL file can be updated to indicate that QEMU > 7 is required,
> or something like that. Also, if there's any special build requirements
> those should also be noted in the INSTALL file and docs/grub*.texi
> should be updated for the new arch. For example, what's the minimum GCC
> version needed to compile?

Yeah, that would be nice if INSTALL file is updated too.

Daniel

