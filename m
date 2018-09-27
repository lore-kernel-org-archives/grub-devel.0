Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1g5ZAP-0000np-FC
	for mharc-grub-devel@gnu.org; Thu, 27 Sep 2018 12:29:29 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55596)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1g5ZAM-0000mV-Oz
	for grub-devel@gnu.org; Thu, 27 Sep 2018 12:29:27 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1g5ZAJ-0001Ml-Bq
	for grub-devel@gnu.org; Thu, 27 Sep 2018 12:29:26 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:56618)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1g5ZAI-0001ER-T8
	for grub-devel@gnu.org; Thu, 27 Sep 2018 12:29:23 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@dibed.net-space.pl)) by router-fw-old.i.net-space.pl
	id S1871589AbeI0Q3U (ORCPT <rfc822;grub-devel@gnu.org>);
	Thu, 27 Sep 2018 18:29:20 +0200
Date: Thu, 27 Sep 2018 18:29:20 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: mchang@suse.com
Cc: dkiper@net-space.pl, grub-devel@gnu.org, sriram-s@hpe.com
Subject: Re: efinet SNP issue affects iscsi boot
Message-ID: <20180927162920.GE22053@router-fw-old.i.net-space.pl>
References: <75251d29-74e4-bb95-317d-bccea34e37fa@hpe.com>
	<20180920103807.sidtlmre2oztx7h3@mazu>
	<20180920120108.GA17654@router-fw-old.i.net-space.pl>
	<20180927101545.odbzxabvgs4qpj2p@mazu>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180927101545.odbzxabvgs4qpj2p@mazu>
User-Agent: Mutt/1.3.28i
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 84.10.22.86
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 27 Sep 2018 16:29:27 -0000

On Thu, Sep 27, 2018 at 06:15:45PM +0800, Michael Chang wrote:
> On Thu, Sep 20, 2018 at 02:01:08PM +0200, Daniel Kiper wrote:
> > On Thu, Sep 20, 2018 at 06:38:07PM +0800, Michael Chang wrote:
> > > On Thu, Sep 13, 2018 at 06:06:15PM -0600, Micah Parrish wrote:
> > > > Hi, new subscriber here.? We have a problem with Grub 2 and its use of SNP
> > > > instead of MNP.? Our UEFI driver for a network card parses the relevant DHCP
> > > > options for iSCSI boot, generates an iBFT table, then gets closed by Grub
> > > > when it opens the SNP interface. The driver removes the iBFT table as part
> > > > of normal unload cleanup.? I think this should happen with the Tianocore
> > > > UEFI reference driver as well.? The problem is often masked or does not
> > > > occur when there are multiple network ports enabled.? It occurs with several
> > > > different vendors NICs.
> > > >
> > > > Possible solutions I see:
> > > >
> > > > 1. Grub parses the DHCP options and creates its own iBFT.
> > > >
> > > > 2. Grub copies the already generated iBFT before destroying the interface.
> > > >
> > > > 3. Grub opens the network interface MNP instead of SNP.
> > > >
> > > > Although I am a neophyte at grub and UEFI development, I would like to start
> > > > a discussion on possible solutions.? Has anyone else seen this?
> > >
> > > For possible solution 3, I managed to work out patch to use MNP but is not
> > > polished, although it survived my testing. If you don't mind and willing to
> > > give it go I will post it here as RFC patch for review.
> >
> > That would be perfect. However, there are a few things worth mentioning here.
> >
> > The issue is never ending story. So, please look for relevant discussions
> > in grub-devel archives and take them into account if it is possible/make sense.
> > If you have any difficulties with finding them drop me a line.
>
> Thanks. I'm able to find those discussions in my mailbox. They are indeed very
> helpful for me in catching up the problems.
>
> Moreover I found that Laszlo Ersek <lersek@redhat.com> already proposed an
> approach which is very close to what I was working on,
>
> - identify NIC handles the same way you do now (I guess by enumerating
>   SNP interfaces)
> - for each handle found, look for MNPSB *first*.
> - If there is no MNPSB, then stick with the current strategy -- open
>   the SNP with exclusive access
> - However, if there *is* an MNPSB, call the CreateChild() function to
>   extract a new MNP instance
> - Use this MNP instance to send and receive packets. This MNP instance
>   will peacefully coexist with other (sibling) MNP clients.

More or less LGTM.

> > Please do not drop SNP driver. I think that we should make MNP driver a new
> > default and SNP should stay as a backup. Just in case.
>
> Yes. The patch has been worked the way you asked.

I will try to take a look at it next week.

> > Additionally, a few days ago I have started looking for people interested
> > in the project. There are some. Hence, if you are going to take a stab at
> > it I will ask them to do some reviews of your work. I will drop you their
> > emails if they are happy to do so.
>
> Please feel free to CC them to the discussion.

Will do.

Daniel

