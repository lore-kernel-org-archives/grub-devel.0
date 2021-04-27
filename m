Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lbPkd-0007SW-EQ
	for mharc-grub-devel@gnu.org; Tue, 27 Apr 2021 11:35:51 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:40068)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lbPkc-0007SP-P1
 for grub-devel@gnu.org; Tue, 27 Apr 2021 11:35:50 -0400
Received: from userp2130.oracle.com ([156.151.31.86]:51078)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lbPkV-0003vT-97
 for grub-devel@gnu.org; Tue, 27 Apr 2021 11:35:50 -0400
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
 by userp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 13RFDVNL119408;
 Tue, 27 Apr 2021 15:35:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2020-01-29;
 bh=nCgYn/UVepXevc3dc7G1u5fuvLRqFkmcxAKSjBaOb14=;
 b=PslD2ETbZNfXewR4JuFBjARr/67glYHLUyhX8ERmFyTfbLbgKTS6jgif+HcFC/9lcw/x
 SuCZvcpzAKFrKdnxxUGR/AHfjs3/NUaf6doV0uUPi2NI57XApK1TLxy2SrhuMvJJKjt0
 ydIotv/MaHwH+rdlTYRXKEbKv0WOna645+2jRJD0ifFl6rcyGIITcxggOxPXDFrywvDL
 sKR5yBLONEFCNzdL4sJDEmqfOa/z5XaMh+iexC7BxWlmVKdhbphSjLfCDhDDl6mVTl9B
 28gyJxT3VfPuEEtumSBEgsrGuXZEFto0M6hpVS71FndAUgHjhW7WcGB4NoCCmAPAaDxK VA== 
Received: from userp3030.oracle.com (userp3030.oracle.com [156.151.31.80])
 by userp2130.oracle.com with ESMTP id 385afswx27-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 27 Apr 2021 15:35:40 +0000
Received: from pps.filterd (userp3030.oracle.com [127.0.0.1])
 by userp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 13RFVVLE141256;
 Tue, 27 Apr 2021 15:35:40 GMT
Received: from nam11-co1-obe.outbound.protection.outlook.com
 (mail-co1nam11lp2177.outbound.protection.outlook.com [104.47.56.177])
 by userp3030.oracle.com with ESMTP id 3848ex5hxj-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 27 Apr 2021 15:35:40 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=nLBhJ4a7eL5TvuwPxKu8QNfoFee9juRELQQyGL426wm3wf2q2oDvPrG687z6osQ0t7fsM5JWaX1zDHclKaQvX/3KcxdO80ZwTYqvD++er5XjG1YJCOIzpzfctxTPfXs1SDNsgzz2qipkK4YFfBsFHm4dzgDEnZ012ZKPAxSdUP+kAnu8GehrH8Hrm3HwqqHombfZeEUQRNqrN2nWNadVlNYcwLyTHzDR7dgTFCcojTX+E80IBT4ILXtD6488YwFkdoAF5TJ0/qPDyyw9bO9xnX69FIzIYl6tG09YqWAP/AlAvH+97yApTfWEHfPQ8bbrPkdvul1dXdsXXp2jEYfL1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nCgYn/UVepXevc3dc7G1u5fuvLRqFkmcxAKSjBaOb14=;
 b=jfwXAWsDwiEUcMurpgdWl3uIU1eyw4dTVCQmJVhqy7oOrimD8wzftedzDbcLgiXh0CZ0aWLJms8dbrmaoyiR6WnxLCkzBn56Tr7sP4tdcRJgAaUlp2x1oEYoFTLTIsCHPOUvL25ufq3rEzFTOtXB14Ix+oiTUdjRzkN8DENTeHMrg7jDm8m2oVNg7n5E6cL5XoFPCpJYHYzXHsepIlHF55Us5Jt/Ibomrp/WFcEKI77cdLU+ShBQOJG54XUO6u+2GPHfjg1ebap7+P1bArKj0i0twZ2lIGk0zPqaAwK6nimLohRCPBbypV72ByjopZxCpV8AKwdOLCj7SYE/TCN2jg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nCgYn/UVepXevc3dc7G1u5fuvLRqFkmcxAKSjBaOb14=;
 b=KcWmgtVIgmm1MYcsRKR2L0AOzFn/tc1+K/eu0owjPk0W1PQnS2w+clxXdAWxKLS+NNgpzUjT2IV+isNEhrBJmoQYpswmfNYeI/R5xVaTejY2zWU4moZiOrQRxOTc6zo2mftfkqVqIo70ohgflBSSHTTPGdOTsz6Jui9Dxxnaxs4=
Authentication-Results: physik.fu-berlin.de; dkim=none (message not signed)
 header.d=none;physik.fu-berlin.de; dmarc=none action=none
 header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN6PR1001MB2226.namprd10.prod.outlook.com
 (2603:10b6:405:32::29) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4087.25; Tue, 27 Apr
 2021 15:35:36 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::c003:2f44:564c:5bf4]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::c003:2f44:564c:5bf4%3]) with mapi id 15.20.4065.027; Tue, 27 Apr 2021
 15:35:36 +0000
Date: Tue, 27 Apr 2021 17:35:21 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Javier Martinez Canillas <javierm@redhat.com>
Subject: Re: [PATCH v3] util/mkimage: Fix wrong PE32+ section sizes for some
 arches
Message-ID: <20210427153521.yey6z4rmyejiqzww@tomti.i.net-space.pl>
References: <20210427102508.1721280-1-javierm@redhat.com>
 <570ea405-341d-11ed-c5e4-ac260e48a1ef@physik.fu-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <570ea405-341d-11ed-c5e4-ac260e48a1ef@physik.fu-berlin.de>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Originating-IP: [84.10.22.86]
X-ClientProxiedBy: AM6PR10CA0018.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:209:89::31) To BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from tomti.i.net-space.pl (84.10.22.86) by
 AM6PR10CA0018.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:209:89::31) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.4065.21 via Frontend Transport; Tue, 27 Apr 2021 15:35:35 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 62a14474-3221-4974-d87d-08d909921a6f
X-MS-TrafficTypeDiagnostic: BN6PR1001MB2226:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN6PR1001MB2226D64F2AFC1EECE2B6C5C0E3419@BN6PR1001MB2226.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:901;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 32nF1G2NeRsv+kHXjdkGxS+UQmZUg1qtFjGo/+nU4/ADnvoSObqrs+NwRr//ldoe+bof8DdptcVehnFE5SsZX6sY6q+xQeCsVkB42BL0Q16jFeguEp3WQ+NWkM9l1xYbe2ChG/m10ip+KE4qh/hl0uxxw6thVbmtGiQrcJQYiOn4H6CcUShFU4e3pAKKgpD0KfBmEkTgoQi1h9o4MMcMzpj4k58FsGXHPj9R6Q/bXQMkNYetblX62ut+fn0kWzzKwtmT1TcMHJUpxwSyqAivz/0/Uzb/snS9100zQTLxuO0b133UBG1QQS8F3wkmDGyLFOawDTArRIQr1BFUYYevYHGf2nKWhYFu35QxxROuiUtX+oazg94afcVq0zyCKB10hX1D4cZ9NJzMDNk82OKdxDQUijBZVx7jZ0Qw+qzvoAjR4fP6D0VtGxA4Qw26vmNhOEG41dGmHv9X0Kqe8iXdS3Ca1c8zUyIECUm6ilh/KU7Q12CSqtWFE48MWfuVjWqxXE6q32q34OJwoR6IyI9MDJz8Wy7saJphc0nmoEUlPyCS3K61t0ORI4NLPUoCE7jUdeEBS4rB+6/wka3cK8OEynPdrL4hqpQ1dPGv+YZgGyu+MSte04B2lCEQHwjE7EzSBSZy92YP+DGR6oo8a+ABWQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(396003)(366004)(346002)(376002)(39860400002)(136003)(1076003)(6916009)(44832011)(7696005)(86362001)(186003)(54906003)(8676002)(16526019)(83380400001)(478600001)(8936002)(316002)(4326008)(52116002)(66946007)(956004)(66556008)(66476007)(5660300002)(38100700002)(55016002)(38350700002)(6666004)(26005)(2906002)(9686003)(6506007)(53546011);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?5q49ymGfkiwkxyIHVTgXXeMaMcvE2p0HYyiiwiCgnd5O6K1xO18w73M1CwHY?=
 =?us-ascii?Q?lqflWXY/Eq14yGcxpMsIEi3wMAvH/TBiCEAJKYSSxT7Dr7Z22eNSmvGjKVHE?=
 =?us-ascii?Q?zrN77Oesup4FbJrEzF8oA0Z47BBEQO2pPxi5tnv+wzjpqvU/uuPPIFj/8g1w?=
 =?us-ascii?Q?5VXovNwwWnylcNpMKIGGJ3PXvWVAh1+IRMIAtBh/lgdVLhjIz96pc8T1CZTa?=
 =?us-ascii?Q?bjmGKO7OQG3wNxf5bzbMeMxlHKjwKOSlQqlLIUe/prCYU7Ep+ESKJ/iHjZAD?=
 =?us-ascii?Q?MG0uMwSBb4UXo4CY31i6oUHax6eVPlex3cMG6IgLAti2J1HwA/MPb1TU/h9p?=
 =?us-ascii?Q?n1KXPEMoUmJ52VTAYV+146idZ2GugOi17oI2M+mYzz9+McAKoYnhxjbq0pIQ?=
 =?us-ascii?Q?UlQArsXnAFveMhBhtNGdFpdgnfQD/cn5aNvd4i8XhEsZ1ttZFcHd9qQc9rQO?=
 =?us-ascii?Q?sIrzB3UFQMlyvGFt0BJDur8WF83H6gTszqnOVKLSJYf5JA9qeAvyg47j2H6m?=
 =?us-ascii?Q?5Ub/hzHLvERaolS6lxp3szct2lwiYQ41bNfS29a/M7RXJhUTeWJ9n4DN1OCN?=
 =?us-ascii?Q?6dV3FaiBZJwYdc5JLZrIIef3XwrfU+kksc8L6QtIohi37/C98dfVgnwx+Efj?=
 =?us-ascii?Q?CaDvx3WDTnlZ8UZyvIf/zR8TaxEpa/C6CjftAhkAtmEgBxv/PzSmiFgmEFPt?=
 =?us-ascii?Q?+zcPMzQdWqoLaNSsRedsi/p6WWUHLgPmHCauxWh6vzU4eVBsR/95bmOb3hf0?=
 =?us-ascii?Q?Kr4pyTALICPk8F+baF4EpWdNUViM5euNsvWobUmm0MWTC4PARukpvgDVFMBn?=
 =?us-ascii?Q?EOvSvffPcADDBCoO3sR8fnhRySTW/6RToTIzPd0vuW0q2kV5DVm9hPvfEEWg?=
 =?us-ascii?Q?P2twRmiK0cEIkC8B55C9OpZ1BHs+nRCVbTZh7kNvck8mbBxncJt9ifJZ9Ku/?=
 =?us-ascii?Q?u1OtI7927RVCE0kSk2S9AnDZX5DnEq7xLTJhaha2dfWxpgKxbUw/MGFBYuDv?=
 =?us-ascii?Q?AMRZUs5I94nwraZFVBVGQy5LOjstg9lTI/SAiwJuzkCvd73Rh9uw+n4uAqeM?=
 =?us-ascii?Q?vuoCw9lyke1DRlwQbBi53xJt/hKzD50S/sVIUGdEniYTCECp77g8NokUVqTU?=
 =?us-ascii?Q?5QKkD8Qq/FEspiwafel3slSA5zehyAKdMQoYlWbA3T6d03hho6z98+/JYFHS?=
 =?us-ascii?Q?alKHfXi1oKkLhYqm4l3VAlrzhKOK3ZIKN2zurj/GoEDLl1HgmWbW0gXDHS87?=
 =?us-ascii?Q?D8eHfMAG3D+qzOSbJxrAk/EwA2rKeMSNS62OigCbLvnH1F8YYQ2TOmOIO8a/?=
 =?us-ascii?Q?Il/uh/ToD0D42ZCDMDHMNa2h?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 62a14474-3221-4974-d87d-08d909921a6f
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 27 Apr 2021 15:35:36.5047 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 13gIjW5hIVe7cmIL6qhi89OHYLb+7LY+Opx1fK6rsHLZ0Tlf6ugGmhmWRD20sW4K4uS7YNNa0MniaFdavL1dLA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN6PR1001MB2226
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9967
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 phishscore=0 spamscore=0
 mlxlogscore=999 malwarescore=0 bulkscore=0 adultscore=0 mlxscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2104060000
 definitions=main-2104270108
X-Proofpoint-GUID: nHDU2ye3yHDrCDo9Sg4qhCcvVBPPPxgd
X-Proofpoint-ORIG-GUID: nHDU2ye3yHDrCDo9Sg4qhCcvVBPPPxgd
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9967
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 impostorscore=0
 lowpriorityscore=0
 mlxlogscore=999 malwarescore=0 phishscore=0 priorityscore=1501
 clxscore=1011 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2104060000 definitions=main-2104270108
Received-SPF: pass client-ip=156.151.31.86;
 envelope-from=daniel.kiper@oracle.com; helo=userp2130.oracle.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 27 Apr 2021 15:35:51 -0000

On Tue, Apr 27, 2021 at 12:48:29PM +0200, John Paul Adrian Glaubitz wrote:
> On 4/27/21 12:25 PM, Javier Martinez Canillas wrote:
> > Commit f60ba9e5945 (util/mkimage: Refactor section setup to use a helper)
> > added a helper function to setup PE sections. But it also changed how the
> > raw data offsets were calculated since all the section sizes are aligned.
> >
> > However, for some platforms, i.e ia64-efi and arm64-efi, the kernel image
> > size is not aligned using the section alignment.
> >
> > This leads to the situation in which the mods section offset in its PE
> > section header does not match its real placement in the PE file.
> > So, finally the GRUB is not able to locate and load built-in modules.
> >
> > The problem surfaces on ia64-efi and arm64-efi because both platforms
> > require additional relocation data which is added behind .bss section.
> > So, we have to add some padding behind this extra data to make the
> > beginning of mods section properly aligned in the PE file.
> >
> > Fix it by aligning the kernel_size to the section alignment. That makes
> > the sizes and offsets in the PE section headers to match relevant sections
> > in the PE32+ binary file.
> >
> > Reported-by: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
> > Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
> > ---
> >
> > Changes in v3:
> > - Drop the RFC prefix since I'm confident now about the solution.
> > - Improve commit message (suggested by Daniel Kiper).
> > - Don't use virtual memory addresses to calculate the kernel size,
> >   but instead use the raw data sizes (suggested by Daniel Kiper).
> >
> > Changes in v2:
> > - Align up for any arch in the is_relocatable (image_target) patch and
> >   not only for MKIMAGE_ELF64 or EM_AARCH64 (suggested by Daniel Kiper).
> >
> >  util/grub-mkimagexx.c | 4 ++++
> >  1 file changed, 4 insertions(+)
> >
> > diff --git a/util/grub-mkimagexx.c b/util/grub-mkimagexx.c
> > index 00f49ccaaaf..d78fa3e5330 100644
> > --- a/util/grub-mkimagexx.c
> > +++ b/util/grub-mkimagexx.c
> > @@ -2388,6 +2388,10 @@ SUFFIX (grub_mkimage_load_image) (const char *kernel_path,
> >  	  layout->kernel_size += ALIGN_UP (layout->got_size, 16);
> >  	}
> >  #endif
> > +
> > +      if (image_target->id == IMAGE_EFI)
> > +        layout->kernel_size = ALIGN_UP (layout->kernel_size,
> > +                                        GRUB_PE32_FILE_ALIGNMENT);
> >      }
> >    else
> >      {
> >
>
> Works on my ia64 machine.
>
> Tested-by: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Javier, Adrian, thank you for working patiently on this fix.

Daniel

