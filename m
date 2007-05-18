Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HowCH-00032E-4L
	for mharc-grub-devel@gnu.org; Fri, 18 May 2007 02:44:17 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HowCF-000329-A2
	for grub-devel@gnu.org; Fri, 18 May 2007 02:44:15 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HowCD-00031x-5S
	for grub-devel@gnu.org; Fri, 18 May 2007 02:44:14 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HowCD-00031u-2N
	for grub-devel@gnu.org; Fri, 18 May 2007 02:44:13 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1How40-0002rz-EU
	for grub-devel@gnu.org; Fri, 18 May 2007 02:35:44 -0400
Received: from [192.168.10.6] (helo=aragorn)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1How3t-0007iJ-Lp
	for grub-devel@gnu.org; Fri, 18 May 2007 08:35:38 +0200
Received: from rmh by aragorn with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1How5n-0000W7-EB
	for grub-devel@gnu.org; Fri, 18 May 2007 08:37:35 +0200
Date: Fri, 18 May 2007 08:37:35 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20070518063735.GB1783@aragorn>
References: <20070511160314.GA30111@aragorn>
	<200705152216.11272.okuji@enbug.org>
	<20070516062524.GB22567@aragorn>
	<200705172118.41691.okuji@enbug.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <200705172118.41691.okuji@enbug.org>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: Genre and OS details not recognized.
Subject: Re: [PATCH] grub-install for EFI
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 18 May 2007 06:44:15 -0000

On Thu, May 17, 2007 at 09:18:41PM +0200, Yoshinori K. Okuji wrote:
> On Wednesday 16 May 2007 08:25, Robert Millan wrote:
> > On Tue, May 15, 2007 at 10:16:11PM +0200, Yoshinori K. Okuji wrote:
> > > On Friday 11 May 2007 18:03, Robert Millan wrote:
> > > > Please have a look at this patch that adds grub-install for EFI and
> > > > tell me what you think.  I have some doubts/comments myself, and I'll
> > > > reply to my own message to use the patch context.
> > >
> > > In my opinion, grub-install is not very useful without grub-setup.
> >
> > It saves a pair of things to the user (figuring out which modules are
> > needed, and what to do with the resulting grub.efi image).  From Debian
> > POV, it's very important so that grub installs can be automated from
> > debian-installer (without duplicating code, that is).
> 
> Providing a rudimentary tool rather harms the user.

What do you mean?  It's almost the same that the powerpc version does.

> > > As I
> > > haven't reverse-engineered "bless" yet, I don't know how to implement it.
> > > I guess it just modifies some bytes in a superblock or somewhere, though.
> >
> > What is bless needed for?  In my environment (Debian GNU/Linux on a qemu
> > sandbox with EFI firmware), it was not necessary to get grub.efi booting
> > (although later it had issues accessing filesystems other than the EFI
> > partition, but I suppose this might be a qemu/firmware bug).
> 
> http://www.hmug.org/man/8/bless.php

I see.. but user still can boot grub.efi manualy via EFI shell, right?

-- 
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended
for spam harvesters.  Writing to it will get you added to my black list.


