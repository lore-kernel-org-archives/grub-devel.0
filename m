Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lJofR-0005XH-7E
	for mharc-grub-devel@gnu.org; Tue, 09 Mar 2021 21:33:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:33894)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1lJofK-0005Wr-8c
 for grub-devel@gnu.org; Tue, 09 Mar 2021 21:33:40 -0500
Received: from de-smtp-delivery-102.mimecast.com ([194.104.109.102]:33287)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_CBC_SHA1:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1lJofE-0006Ka-1H
 for grub-devel@gnu.org; Tue, 09 Mar 2021 21:33:36 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com;
 s=mimecast20200619; t=1615343607;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=ieoqRDoCj7EBIJ8FG3DY2g+mwKwDv6pottwGznkjhjo=;
 b=TGqbP3ZcUfq3hJQbU9+Pvo34tzebT0126LuPo56ddRRcq/PbpdRpVELTkLHXME3I3iPP6P
 Z/3Sk2fBGWS8GtWB1eFw9H5rsvoTGLfxuA0qOqjikh+FhTxTt4uiOnKxEWjPbGZdO+9lHD
 46u3Waq5Sfi9r3D+4itinxZKJxkUbrI=
Received: from EUR05-DB8-obe.outbound.protection.outlook.com
 (mail-db8eur05lp2105.outbound.protection.outlook.com [104.47.17.105])
 (Using TLS) by relay.mimecast.com with ESMTP id
 de-mta-21-g24VC58NO6Scd-RGZlfAMw-1; Wed, 10 Mar 2021 03:33:25 +0100
X-MC-Unique: g24VC58NO6Scd-RGZlfAMw-1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=nqahQ2FQZ3cscNbXDqJttQ0DSSEF2WOcakJytlRP2JhAEAekaPledNtoD+py7HodWuNwGL44tl7SVW0IyImw7X2ChzzPXWBKYxzzuGtJ0F5cVyamxFuTWoKUxI1eIOK8SY5hNn3HmIQT0gAELmUntmFD5VmcxiEfN9GIxMAsIXdWU/E5+dIZVTSEkSo+5V1dv32IpFbLka0pvEGhPsC4Ubd0x5qLmSkd5ykc9d5+O2q+voRUhrPkOwNVAaEX7Nw2FYudM1Tstex6OtJM4VAVU/Tq4ZD3m04B7It4ymxO1fkctkR4AGhwDelMrrFP2Gn4EP5lHnUrQoAI+Sut2+tGHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ieoqRDoCj7EBIJ8FG3DY2g+mwKwDv6pottwGznkjhjo=;
 b=I4j+mVDlo1F0NPOxTncbhowQ0LCQXEBQLwTcxrGo07xELtukY2VZmS2HGkTyGZXq3qVkbwzwf+zD8hsVKDJdw8SDQuDZmBmlRe0EvfXYgJq/QxUuFUjwTd0WIKxMDQ7kd3GFCHSeFms1kCqanmL0iXYuGyCgGsMjxmcJMFy5B99jifTTVnCd5Lw6MIKdHqft/aQXhB5dUcNqm5FUoRcyAbCVZb3NnEQJPU0ZNEtJYhhqxpbBTyXGBpWt56H8QOOvUQ/9QLFN0b3wsef2sa0MXfvsFoDgG4tKZlHPNmJj25MdDB98Idr2yYDoOLeSkfAnfZch4eiMfcyfCYxx1uxOaA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
Authentication-Results: gmail.com; dkim=none (message not signed)
 header.d=none;gmail.com; dmarc=none action=none header.from=suse.com;
Received: from VI1PR04MB4991.eurprd04.prod.outlook.com (2603:10a6:803:57::28)
 by VI1PR04MB6957.eurprd04.prod.outlook.com (2603:10a6:803:135::24)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3912.27; Wed, 10 Mar
 2021 02:33:23 +0000
Received: from VI1PR04MB4991.eurprd04.prod.outlook.com
 ([fe80::28b7:e423:c3d7:7ccf]) by VI1PR04MB4991.eurprd04.prod.outlook.com
 ([fe80::28b7:e423:c3d7:7ccf%6]) with mapi id 15.20.3912.028; Wed, 10 Mar 2021
 02:33:23 +0000
Date: Wed, 10 Mar 2021 10:33:13 +0800
From: Michael Chang <mchang@suse.com>
To: Thomas Frauendorfer <thomas.frauendorfer@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Dimitri John Ledkov <dimitri.ledkov@canonical.com>
Subject: Re: [PATCH] Add chainloaded image as shim's verifiable object
Message-ID: <20210310023313.GA4560@mercury>
References: <20210305121126.23928-1-mchang@suse.com>
 <CADWks+bYZCws0V3D_aXJ1YN+=xVS6OGdY+Xq4xvJ9-ERYGrxjw@mail.gmail.com>
 <20210305133430.GA30371@mercury>
 <CADWks+a17CDUrzzWaNR9mPAaLC=_-NTfTf1QekpH7fr_7QXKBg@mail.gmail.com>
 <20210308045905.GD5747@mercury>
 <CAChj19Of7Z684ywMz13N3CEzZObLMNXfvucKuAiRHeo7k1LBLQ@mail.gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAChj19Of7Z684ywMz13N3CEzZObLMNXfvucKuAiRHeo7k1LBLQ@mail.gmail.com>
User-Agent: Mutt/1.10.1 (2018-07-13)
X-Originating-IP: [2001:b011:30d0:19a2:5231:f6e2:a0cb:7586]
X-ClientProxiedBy: HK0PR03CA0110.apcprd03.prod.outlook.com
 (2603:1096:203:b0::26) To VI1PR04MB4991.eurprd04.prod.outlook.com
 (2603:10a6:803:57::28)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from mercury (2001:b011:30d0:19a2:5231:f6e2:a0cb:7586) by
 HK0PR03CA0110.apcprd03.prod.outlook.com (2603:1096:203:b0::26) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.3912.17 via Frontend Transport; Wed, 10 Mar 2021 02:33:22 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: f8930ef7-9d6b-4345-ab74-08d8e36ce066
X-MS-TrafficTypeDiagnostic: VI1PR04MB6957:
X-Microsoft-Antispam-PRVS: <VI1PR04MB6957877ABF8E3509A9942532AB919@VI1PR04MB6957.eurprd04.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:10000;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: M+4W1kQqFPhl9/nSyVbx3kmaCbL/m/C3sCa2PLg4g0Vq3xpIBcEBoiR58Hpp8QsC9LTwIzyG2dktfEYhc8mlpxLQ7IVnkCrHGi2YXE4AGHu3H6UkgHHlWrJo69+K3e1Eu0rYpw4yVaKkjNNCptQszcQga2H4iLfQG3eD9YQS7qc85U/dHlqFRufih7CmQlcRy3b10pt010YCfLlmE+u6dbHlV//MdeFkEq+YSXe4XQvKquEs/BeFb5GHO3GSb+YqZ9jwRKrIpbHyipnaQZp4WefvFzskXVVIaKFmX2K+BAVetEgbaYEc7Xvqr5op+MYrZzlI3Ln6H5PhGAiqo0K1bRQ07wM2lbKxYuOQuTWyfmS+56e75esk91ErUmkCRU28zPXCdAZ8Vfah2Un3YbRA3Xjsl8ybj9dXFTRkQZKUnOWHxhta5UPz2uJ0z2/odiz5+GTT1r4rVP7J/XNcpoZkXyaXdX59N8sUEQSrZgfSYVbrLxeRuulu3NjX/c9Sh9+vBF9sX8fXt6IRSb3ROi1Lqg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:VI1PR04MB4991.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(396003)(376002)(136003)(366004)(39860400002)(346002)(66946007)(66476007)(66556008)(8676002)(6916009)(186003)(5660300002)(1076003)(83380400001)(6666004)(55016002)(16526019)(8936002)(86362001)(9576002)(9686003)(52116002)(6496006)(2906002)(316002)(53546011)(33656002)(33716001)(4326008)(54906003)(478600001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?p0fX/fTVau8yphvVBVWYu1FZdVk1udOlv1Hgo78M+ZaLiaQCeS2LF6Fvi+dR?=
 =?us-ascii?Q?TgbtkIlnbMvCxvsU5M0pwqb4ROKZbIr7r2KbkfMBPa/OCqnGs+Q3HdbA1oGX?=
 =?us-ascii?Q?84niIw1NonqLtrYfIAW+bab6RotbrfiX8QM9Xduat3hhIMiPhZdPyQuggIFr?=
 =?us-ascii?Q?bCYorZ4b8qNEi07P9VTyuuk0mymLxIWGIrnWo5eylQd55NUQBwEVzHs+u+t6?=
 =?us-ascii?Q?z/DM+2L518xdpQ5JjYU5w5V9cQ90Fhsg4nrYO7WcIbnAJnb/tbvdY7Zqf/Ji?=
 =?us-ascii?Q?YUo8cGUXcV5jbbv4g1+HKlp1zjurBioo4yyAoRKy2eD/DJ5f6Syuoe27PMlb?=
 =?us-ascii?Q?xRG7NEzK4O65zmBRMQ0vk4XoGZv77wz3QIEtMl4Rt9emt8qYRmR1L4d8MpPd?=
 =?us-ascii?Q?ui2YwJUgLQscn0o87XWYjrbS0D0j8AQWUBtvx5UdcQtTRkpjPvLUe6VsVWL2?=
 =?us-ascii?Q?URbYK78uu2VUCY2MQ9JHYzaZGV8fuFfUlYu9UwoLBNts9oMEuk6anxlBWOJU?=
 =?us-ascii?Q?wH5yAh6iJnvOwifc9PHfh4Kne3q0n6+GDzuLxfV/+EVCnKvWdaphmjzd0pvs?=
 =?us-ascii?Q?oZSUx4xO3LebAyIXb+srumA83+J6tP7nspE16KWABj73rjpihmvMmY0oq4ER?=
 =?us-ascii?Q?9z1M+797f0cj8YBKZevkpubJUNPUt6PNHizDKob5/YPjCQSCLWLLGdfPrITv?=
 =?us-ascii?Q?u1Mmy95/AoLDa9a0vUHC3mw5YtwSQXe7k30d8VUgEiwk5FxklsoPGd/QWD/p?=
 =?us-ascii?Q?dKyhOB/jonWWJoUIDMFifv77OKTpoB0RL4KjudZbPF6pC5v4GsFd06gd5UcJ?=
 =?us-ascii?Q?fa94a+PMGwsWm+pDGb+qut+taNX7q1VAYVf5cxtVwTK6X9ZWRM7PvsJfn5b8?=
 =?us-ascii?Q?U2UAKYZj5YYsbfulxiNbZ6Fm6uO3H4Slptb5430CqgXBJXjnY61uQu7/Nlfl?=
 =?us-ascii?Q?LI9rZHtopW6CdmxnBDsnIaaVaSHbEZ/8W83G6MlPZWSum7uyact7EbbAfP6y?=
 =?us-ascii?Q?2NmnB2GYvGrMc3mjpfYP8Hy8TdYBpCDlelTitVJP+RkTOOUTfy+D8Z8uZdKI?=
 =?us-ascii?Q?TMJBcejdRPwXFnIZ+Cri3tBl5M4/p5vst4XYrnEpHc0XJ8tE2+m4XNC6ECAG?=
 =?us-ascii?Q?Sh5fKZeeqVvcyCJjsQWVT1cQGfUe2m6STU2Ijv/fB+v38x6VNxyBxT9ob/a1?=
 =?us-ascii?Q?VifupmjMVddUXNrJP43p2hjB4rXB+l8zd11DLYREq5PQYJ0baElT/FJI6eKV?=
 =?us-ascii?Q?ZuZB7ZhJul03no+63DpxVtnufdYnsbqK6Em5seWGaGP99bar2jTZoEDc49kP?=
 =?us-ascii?Q?tHMZmK14IVF2K03WI8zCk8vMjy4b2L+B+/KQQhzvPuDVfejYJ+Aw7p71HcrY?=
 =?us-ascii?Q?GuuiJdwA9GeuavhZfUz69roZUeNr?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f8930ef7-9d6b-4345-ab74-08d8e36ce066
X-MS-Exchange-CrossTenant-AuthSource: VI1PR04MB4991.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Mar 2021 02:33:23.5981 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZfRIb7up4OwmbpT+f4+9dzy/IdBexu6h/XjMISXT/m13FyqFMr0kV1FimF7Uvns3
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR04MB6957
Received-SPF: pass client-ip=194.104.109.102; envelope-from=mchang@suse.com;
 helo=de-smtp-delivery-102.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Wed, 10 Mar 2021 02:33:41 -0000

On Tue, Mar 09, 2021 at 07:45:55PM +0100, Thomas Frauendorfer wrote:
> On Mon, Mar 8, 2021 at 5:59 AM Michael Chang via Grub-devel
> <grub-devel@gnu.org> wrote:
> >
> > On Fri, Mar 05, 2021 at 01:49:00PM +0000, Dimitri John Ledkov wrote:
> > > On Fri, Mar 5, 2021 at 1:34 PM Michael Chang <mchang@suse.com> wrote:
> > > >
> > > > On Fri, Mar 05, 2021 at 12:21:49PM +0000, Dimitri John Ledkov wrote:
> > > > > This is not an oversight but intentional.
> > > > >
> > > > > Currently there is no chainloader support with SBAT as further
> > > > > development is required to ensure policy is applied correctly. Once
> > > > > SBAT support for chainloading is defined, it will be introduced.
> > > >
> > > > Hm. What I heard is that shim wouldn't enfore SBAT validation for the
> > > > "indirect" image loaded by grub for now. So we should still able to
> > > > boot, eg, kernel and other efi image loaded by grub which is still in
> > > > lacking of SBAT support.
> > > >
> > >
> > > There is a difference between chainloading a new bootloader, or
> > > booting a linux kernel.
> > > When chainloading a different grub that is verified by the vendor-db
> > > in shim, sbat should be enforced, if the current grub has sbat.
> > > When chainloading windows bootmgr, which is signed by things in db,
> > > sbat need not be enforced.
> >
> > Can't this be done in shim and shim_lock itself ? It should be able to
> > discern that the .sbat is missing and therefore skip vendor-db. For the
> > linux distribution they should only take care rotating out their signing
> > keys for this boothole2 update and use shim_lock to reject degrarded
> > pre-boothole2 grub release.
> >
> > Or did I miss anything here ?
> 
> As far as I understand it there is one thing to keep in mind when
> using chainloader with the upcoming shim:
> 
> If a new vulnerability is discovered in Grub any time in the future,
> then the SBAT revocation has to be done for the Shim, not Grub.
> Then a new Shim would need to blacklist all vulnerable Grub versions
> that were signed with the embedded key.
> 
> This is because a new, fixed Grub would still load the vulnerable Grub
> through chainloader and Shim would accept it because it does not check
> the SBAT section on that verification path.
> 
> Of course the revocation can be handled on a per distribution / product basis.
> 
> But this is probably something to discuss on the shim review board.

Thanks for your clarification.

Yes, granted that chainloader could be a potential vehicle to bypass the
the verification in the future sbat revocation is a thing we have to
keep in mind and discuss in the future.

But given we are still relying on the key revocation mechanism currently
for this second round of boothole security update, in that the
verification of chainloaded image remain covered by shim lock
(vendor_dbx) properly. It is therefore unexpect to see chainloader to be
rejected at this moment for this round of security update by the
upstream.

I hope this also makes my point clear. And last I would like to take the
opportunity to thank all who worked on this securiy update. It is
tremendous !

Thanks,
Michael

> 


