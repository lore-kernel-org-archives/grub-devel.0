Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1g5TRs-0003cq-24
	for mharc-grub-devel@gnu.org; Thu, 27 Sep 2018 06:23:08 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43430)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang@suse.com>) id 1g5TRp-0003cg-M5
	for grub-devel@gnu.org; Thu, 27 Sep 2018 06:23:06 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mchang@suse.com>) id 1g5TRm-0006mc-DZ
	for grub-devel@gnu.org; Thu, 27 Sep 2018 06:23:05 -0400
Received: from smtp2.provo.novell.com ([137.65.250.81]:54456)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <mchang@suse.com>) id 1g5TRm-0006l3-4s
	for grub-devel@gnu.org; Thu, 27 Sep 2018 06:23:02 -0400
Received: from mazu (prv-ext-foundry1int.gns.novell.com [137.65.251.240])
	by smtp2.provo.novell.com with ESMTP (TLS encrypted);
	Thu, 27 Sep 2018 04:22:50 -0600
Date: Thu, 27 Sep 2018 18:22:47 +0800
From: Michael Chang <mchang@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: efinet SNP issue affects iscsi boot
Message-ID: <20180927102247.d4xsycjtwamkqgvk@mazu>
Mail-Followup-To: The development of GNU GRUB <grub-devel@gnu.org>
References: <mailman.6307.1537451267.1283.grub-devel@gnu.org>
	<7bb603cb-646c-53ac-5a4a-8186ed68bd81@hpe.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <7bb603cb-646c-53ac-5a4a-8186ed68bd81@hpe.com>
User-Agent: NeoMutt/20170421 (1.8.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 137.65.250.81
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
X-List-Received-Date: Thu, 27 Sep 2018 10:23:06 -0000

On Thu, Sep 20, 2018 at 01:26:47PM -0600, Micah Parrish wrote:
> 
> 
> On 09/20/2018 07:47 AM, grub-devel-request@gnu.org wrote:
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
> > > For possible solution 3, I managed to work out patch to use MNP but is not
> > > polished, although it survived my testing. If you don't mind and willing to
> > > give it go I will post it here as RFC patch for review.
> > That would be perfect. However, there are a few things worth mentioning here.
> > 
> > The issue is never ending story. So, please look for relevant discussions
> > in grub-devel archives and take them into account if it is possible/make sense.
> > If you have any difficulties with finding them drop me a line.
> > 
> > Please do not drop SNP driver. I think that we should make MNP driver a new
> > default and SNP should stay as a backup. Just in case.
> > 
> > Additionally, a few days ago I have started looking for people interested
> > in the project. There are some. Hence, if you are going to take a stab at
> > it I will ask them to do some reviews of your work. I will drop you their
> > emails if they are happy to do so.
> 
> Thank you for the context.  I read through the archives, searching for SNP. 
> I'm willing to test whatever we come up with.

I have posted the RFC patch to the list. If you don't see it please let me know.

> I also read through the efinet.c from OpenSolaris.  It is quite different
> from the current SNP efinet.c, since it uses a ring buffer and filters.  I
> assume a naive switch over to MNP might run into the same lost packet
> problem seen before.  Was it seen across many platforms, or specific to a
> few?

I did not experience any packet loss problem. But neverthelast I would like to
have a look on the OpenSolaris patch. Where can I find it ?

Thanks,
Michael

> 
> -Micah
> 
> 

> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


