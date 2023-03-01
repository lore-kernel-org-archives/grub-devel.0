Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pXGmW-00023n-52
	for mharc-grub-devel@gnu.org; Wed, 01 Mar 2023 02:21:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1pXGmV-00023Z-4D
 for grub-devel@gnu.org; Wed, 01 Mar 2023 02:21:43 -0500
Received: from mail-vi1eur05on20626.outbound.protection.outlook.com
 ([2a01:111:f400:7d00::626]
 helo=EUR05-VI1-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1pXGmS-0008Ju-2n
 for grub-devel@gnu.org; Wed, 01 Mar 2023 02:21:41 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=a80Oy0X7SBAcMMNgPga9SU5LIWz2IY4cdDS2cGMPZpkoCvoZSYvsJVRZta4sCOqW+kyOpJILvNi5M+jJWzqA4GFyunW4lKIjKf2A5B3p3I5J4zjTF9EEgadzb5q0p32Fl69iPYz/gCLFapHkbfA0FolPKj6sbHDJ+RqzB8cF8KKcXH3TbNqj3IOhOY7NuLfLwI4aQntrwK+4XxTYQQGfNcdIjNhefS+FuNVmqnHllnyqPYnfFP5Q4rMsRIXW4PRrY3F/rKfrTuZutSNbcK8ZBgo6kvOtmGUFEh65xQZJ1sSZ9GjRVD5FvE/a5ZeYIcUMioCFCG1PrIPMr9tVHWmXHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KBb8805/Gh5OJ5HuRrvawNO2m6jVtYgyPbREj5viDCs=;
 b=MiZFnsdHShis3IoluEWyhO68nMP86A8wNgpKrNbRY5McBaAaWKnyREWSk/egy3oYJ4ZDjJ7Gavkd+Qyk6tyJtAYjTGu10t8FMozuaBqRU8gCrWvfXigivY/uovwYDHMl3cPtV9EEfL+PVHqeihebzmzQTF8oHdpiXCsskntzTZddgjy8njdcE1aP0sWQQgPfwRPL7IrCAg6zpbdMnGE2+D9qRROS3Xa/oDSkAgKl4WxN8818OZ0Oq0E/+r/xmRQgglzsoHcadmOEENW20T9eIpRrFRZX85/2Lg0G1p4SSg3BL4nY2SoL/0ZGwaWH+9zUaDTxUcBuhgekP374425Dmw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KBb8805/Gh5OJ5HuRrvawNO2m6jVtYgyPbREj5viDCs=;
 b=1oY1WE9yHa4WmGrAenW5WNNL2z8NRnje/wAXvj7L47XO2rWopXyMJlP2cVPeX6ibFwG34Ge5AehY5PtFxMAQsXQ59KLTrTZQ2Jhj9eTgh0axiKrO+Q5teUBS/KSIhVUs8NGfMVtigT/1U3QQG7sXjjR/bbo76Y7midHgkAvpdlMz5LEcF96NCt7Lly/VxD0wZMkjI8nRYzL29E3owUvWLAYCulWvDbfhoG7j6jl3VykwSPMMBrHVzQqXCMaojDkYtxRe9ddl4UXVXDDBO8gBvSHHjQr+la7/3SmO+vNCErGwCokgqlvQkIQ7d+cWoJIIx5dRm1GzrK4VATep/QCueQ==
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=suse.com;
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com (2603:10a6:10:c7::18)
 by AM9PR04MB7489.eurprd04.prod.outlook.com (2603:10a6:20b:281::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6156.17; Wed, 1 Mar
 2023 07:16:23 +0000
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::688f:bc10:59e2:772a]) by DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::688f:bc10:59e2:772a%6]) with mapi id 15.20.6134.030; Wed, 1 Mar 2023
 07:16:23 +0000
Date: Wed, 1 Mar 2023 15:16:14 +0800
From: Gary Lin <glin@suse.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, 'Hernan Gatta ' <hegatta@linux.microsoft.com>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com,
 rharwood@redhat.com, jaredz@redhat.com, development@efficientek.com,
 jejb@linux.ibm.com, mchang@suse.com, Daniel Axtens <dja@axtens.net>
Subject: Re: [PATCH 00/14] Automatic Disk Unlock with TPM2
Message-ID: <20230301071614.kgahbwkd2mfw3jyh@GaryLaptop>
References: <20230222070054.5122-1-glin@suse.com>
 <20230228173922.2wmyvq4pf67gxvly@tomti.i.net-space.pl>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20230228173922.2wmyvq4pf67gxvly@tomti.i.net-space.pl>
X-ClientProxiedBy: FR3P281CA0081.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:1f::11) To DBBPR04MB6140.eurprd04.prod.outlook.com
 (2603:10a6:10:c7::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DBBPR04MB6140:EE_|AM9PR04MB7489:EE_
X-MS-Office365-Filtering-Correlation-Id: 7d2bb4dd-a943-47ee-7daa-08db1a24dcbd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: OVic78Qop/9QO/8KO7RjqZfqY0k+IhlPOK0XMv7iG74ixJTrsf/+tD4MKViQttNA28m0LKOmxAobYB7UxyB16vxx0pZ1TWLez+b3MdKLKQJkwrNYMaWVCXhfWs5JStzy3CRckPMYCnoRUuY/857Ysyk0QHQJL/Z1n9bfch3C/2GSWnvz1VX7vlCR/FQIYyDkqAz8TJEWPclnz5edPpmzoh/LsOVIpnu1+gdGLmOThfzfrgpJwDpwSWgppagiUxPAP4r3v7RUt+qA+OvbnVhpP/yAZjjVDVwyQGLC8ic3LQjDPL7p8Q2Zz4uD7uWXm+4jHaSthDIUFSPrpSCw0Eh73WGAdHgK0/cpYLUBOUCcTJbj7jO8iwoBEb7fyba3EEAohka5Y/Dm4e+uCnnwI0S8XyFe1tC0pkigDMlvgZ2BqXJZIhEArEmbFAPZUNkXBNESWqSf2lw3QoD3lsfu6bQH2h0CHLhwOpecPFJx4EAt0QfXUD4rORi38mYvp0BH52r6/GYphjR/m5HOu14uDtMIiJA6q1/lcLi0IwxodN0KCZG17SY5r1HUfEe7Jwx9CCWTdPT44j0o7NQGexWt46pTKWHXnBQsIEsYTNvYgcOv5MlhDNwdfvta6/ix9wLKUOfj
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DBBPR04MB6140.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230025)(7916004)(396003)(376002)(136003)(39860400002)(346002)(366004)(451199018)(86362001)(66556008)(41300700001)(66946007)(5660300002)(66476007)(7416002)(8936002)(4326008)(8676002)(6916009)(2906002)(38100700002)(6666004)(54906003)(6486002)(966005)(478600001)(316002)(33716001)(83380400001)(9686003)(186003)(26005)(6512007)(6506007)(1076003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?DD4j7FwqseCtiTm39UMu0End2ZavOAmEAJ88BXG+jzODy0lYP9OQVrtDrNOi?=
 =?us-ascii?Q?o2GlcZMGBmOTYPnH8pgNCjhm64OrTP9Pwue5EpOXWl0CwuFXjKTXPgUmgIGG?=
 =?us-ascii?Q?FfEOmj7FyTE04QMjFfgk/7eZvnyf++5SZXu2TGKnSHYXta+XfD1zyRqYtoZr?=
 =?us-ascii?Q?FQkvL0UWdD7MI6hVRafyc7iHBxWyIbDQdF5AR/LaIIC6D0uKkXc+ijcUiLuM?=
 =?us-ascii?Q?z8yqC2d1/snG9tcdr5UYtk33yxtf3vWrpG5n1MWdafI663Y6Ogq0KNHDBvUR?=
 =?us-ascii?Q?A38YPc1Lu+sglBAntNjw5bm8nY+BrHtKQWENNUDnxFpSCTpbsQQ1WEYvMwTB?=
 =?us-ascii?Q?U7SFjDMR+wTwsKK86cWvARBcADOX/Jsh5EaTyV+S752oZy3XWnZLRFgFk0HP?=
 =?us-ascii?Q?2JoM2rjHUqLGmo+5xb9w/oglz+unYPCdEIpNf/t7PCPy9BwdJKjS3R5x3Xxw?=
 =?us-ascii?Q?nrRssvxgpC4r1EdBy+zxIUzM3xZarHSRJpZ0Gms/H2zR1ojBhhPJmDFh142Z?=
 =?us-ascii?Q?TK0+UZ/vsCESFF0E72HCV7AmukICG4QoL1oBAyLLWBW2uBu7RtFDrKsx7U6U?=
 =?us-ascii?Q?nZS33TA3OuSyCFf9foyQMiK98kWRJkok2q74st6Ca1cg4zrOyFdrY2i4ccL6?=
 =?us-ascii?Q?8wTUBP6r36VZY4pVlgKgnjptUmBnOolzpjtuQn0kKNp5uhhVj1JK+/q3le+F?=
 =?us-ascii?Q?bAFzhfL8WSmk9FxKmfvFwo1yg2SzDLDEtyUdUsAky48tUFvnnosI9Xf0EgT3?=
 =?us-ascii?Q?vPZEwVnvY8M4nTJhi+0tWGpKwKmXpbchm66jLPfwDYB2ztPNmEqf4N29m2Ja?=
 =?us-ascii?Q?Mq/UbVKx3/L1K63T4CwU6PWTtVEVZayRSkSGJZx5j7EViKRz6cB5iicugyfd?=
 =?us-ascii?Q?q02QStqtd1JJ9yNXEyl5wobWlUZJetdP2KpL+QowM5QXFJlW05y6C2A8PejT?=
 =?us-ascii?Q?IJeCx5O/ret77gLKeRHfDrNtS5q9pLMk2Lv+6jtylAV8hsb9Fza6NR5iLaSU?=
 =?us-ascii?Q?s8f0QkPQSkdV9KTDGy8fD9Ky9R/PeD0qA4Ojl1Rc/GyqQlTzPissh8DZHZPz?=
 =?us-ascii?Q?LG0zbc9br0RQlCHGjQ/xdBY3Td9ZyhcZB3ZoBpd395jOUm49EZ8k/ZjEg8YR?=
 =?us-ascii?Q?cPTFBsobPUzyR4A9F/+awaoFU0qGDFD3ihKnfDlYQ/q+gToO8JdkZ9p0nyKO?=
 =?us-ascii?Q?WgfjeteZojXCFIY1s3/JjKxL823VAgot9esOuf+NyAsDuOcZYNgCl6A8M7bL?=
 =?us-ascii?Q?mWUhuZVwvmeEKgixfsMgaXGdts/THBHgH39j+e6FyM5VHbOSzXpx4ATp2pKY?=
 =?us-ascii?Q?/5axd5Fa56wQmobzH6KcFuk5N9jG9twgyn7bRuvnuR3zpgsmkIur1aGxcbyV?=
 =?us-ascii?Q?86tJPjAuzQ9EPIp1p9tZ+QTW22tPXTeKuLmCbUhe2C268X+rU+YASiztsO5l?=
 =?us-ascii?Q?3e0pNFH+aIFG1mp2TLkzUCTNTLPkrj97t1RGRXn7JukT3ioJWLF1CRTR8YLw?=
 =?us-ascii?Q?xeuIDQVfrN4gpQaHWI0rm9kbGKe2vUDmbMjBF8X3AdvZeOZZ6D/1NgLECJAP?=
 =?us-ascii?Q?M0ZmrcqPM00O6WbS9D8nLr38iazghJ74dZLuLoEZ?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7d2bb4dd-a943-47ee-7daa-08db1a24dcbd
X-MS-Exchange-CrossTenant-AuthSource: DBBPR04MB6140.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Mar 2023 07:16:22.9326 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: v+0I5dz8hvew72ViemBBaC8KwbYpTW1AhVCtP/1plBq3Qc/4i5s9AnYMrBflX9WF
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR04MB7489
Received-SPF: pass client-ip=2a01:111:f400:7d00::626;
 envelope-from=GLin@suse.com;
 helo=EUR05-VI1-obe.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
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
X-List-Received-Date: Wed, 01 Mar 2023 07:21:43 -0000

On Tue, Feb 28, 2023 at 06:39:22PM +0100, Daniel Kiper wrote:
> On Wed, Feb 22, 2023 at 03:00:40PM +0800, Gary Lin via Grub-devel wrote:
> > The patch series "Automatic TPM Disk Unlock" posted by Hernan Gatta
> > introduces the key protector framework and TPM2 stack to GRUB2, and it's
> > a useful feature for the systems to implement full disk encryption.
> > However, it seems the development was stalled for a while, and I'd like
> > to push it forward.
> 
> Thank you for updating this patch set. Certainly I want to have it in
> the GRUB upstream. Sadly I cannot consider this as a 2.12 release
> material. So, I will not review these patches immediately due to
> their low priority. Though I have a few comments below...
> 
I see.

> > Patch 1~5 are Hernan Gatta's patch series(*) with a few modifications:
> > - Converting 8 spaces into 1 tab
> > - Merging the minor build fix from Michael Chang
> >   - Replacing "lu" with "PRIuGRUB_SIZE" for grub_dprintf
> >   - Adding "enable = efi" to the tpm2 module in grub-core/Makefile.core.def
> > - Rebasing "cryptodisk: Support key protectors" to the git master
> 
> Thank you for doing all of this!
> 
> > To minimize the changes to Patch 1~5, the follow-up fixes (Patch 6~14)
> > from my colleagues and me are committed separately. Those patches fix
> > the problems we found while testing the original patchset.
> 
> Please merge all patches after #5 into original patch series and add
> your and your colleagues SOBs to relevant patches.
> 
Will merge those patchs in V2.

> And of course take into account James comments...
> 
I'm evaluating the effort to adopt the TPM 2.0 key file format. However,
the libtasn1 patches (*) are still not merged, and it's probably not
practical to implement my own asn1 parser. It'd be nice if the libtasn1
patches could be merged soon.

Thanks,

Gary Lin

(*) https://lists.gnu.org/archive/html/grub-devel/2021-06/msg00055.html

