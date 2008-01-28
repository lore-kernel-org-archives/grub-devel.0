Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JJV76-0004ja-11
	for mharc-grub-devel@gnu.org; Mon, 28 Jan 2008 09:37:32 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JJV73-0004jB-BO
	for grub-devel@gnu.org; Mon, 28 Jan 2008 09:37:29 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JJV71-0004ix-TA
	for grub-devel@gnu.org; Mon, 28 Jan 2008 09:37:29 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JJV71-0004iu-NN
	for grub-devel@gnu.org; Mon, 28 Jan 2008 09:37:27 -0500
Received: from main.gmane.org ([80.91.229.2] helo=ciao.gmane.org)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <gcbgd-grub-devel@m.gmane.org>)
	id 1JJV71-0005mI-Ln
	for grub-devel@gnu.org; Mon, 28 Jan 2008 09:37:27 -0500
Received: from list by ciao.gmane.org with local (Exim 4.43)
	id 1JJV6x-00058n-Ge
	for grub-devel@gnu.org; Mon, 28 Jan 2008 14:37:23 +0000
Received: from adsl-69-234-211-197.dsl.irvnca.pacbell.net ([69.234.211.197])
	by main.gmane.org with esmtp (Gmexim 0.1 (Debian))
	id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Mon, 28 Jan 2008 14:37:23 +0000
Received: from wa1ter by adsl-69-234-211-197.dsl.irvnca.pacbell.net with local
	(Gmexim 0.1 (Debian)) id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Mon, 28 Jan 2008 14:37:23 +0000
X-Injected-Via-Gmane: http://gmane.org/
To: grub-devel@gnu.org
From: walt <wa1ter@myrealbox.com>
Date: Mon, 28 Jan 2008 06:37:16 -0800
Message-ID: <1201531036.5105.12.camel@k9.localnet>
References: <ca0f59980801271053s49b8dfbes356e6e496687759b@mail.gmail.com>
	<20080127194135.GA7041@thorin>
	<ca0f59980801271155w1890348fr7c0ac3a0f0e7c60c@mail.gmail.com>
	<20080127200634.GA8249@thorin>
	<ca0f59980801271210o276831acs9ca4eca2badf4f8a@mail.gmail.com>
	<20080128091133.GA14058@thorin>
	<ca0f59980801280348r686d3445qc24a7641228ffd29@mail.gmail.com>
Mime-Version: 1.0
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Complaints-To: usenet@ger.gmane.org
X-Gmane-NNTP-Posting-Host: adsl-69-234-211-197.dsl.irvnca.pacbell.net
In-Reply-To: <ca0f59980801280348r686d3445qc24a7641228ffd29@mail.gmail.com>
X-Mailer: Evolution 2.12.2 
Sender: news <news@ger.gmane.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: [PATCH] a.out kernel loader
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
X-List-Received-Date: Mon, 28 Jan 2008 14:37:29 -0000


On Mon, 2008-01-28 at 19:48 +0800, Bean wrote:
> On Jan 28, 2008 5:11 PM, Robert Millan <rmh@aybabtu.com> wrote:
> > On Mon, Jan 28, 2008 at 04:10:42AM +0800, Bean wrote:
> > > > > >
> > > > > > How FreeBSD-specific is this?  Will the same module apply to other a.out
> > > > > > binaries ?  (I ask since you gave it a generic name)
> > > > >
> > > > > it's an old format of the unix system:
> > > > >
> > > > > http://en.wikipedia.org/wiki/A.out
> > > >
> > > > I know.. I was referring to your loader.
> > >
> > > it should be generic, but i only test it using the loader from freebsd.
> >
> > In that case, I'd suggest putting it directly in loader/ (without i386/pc/).
> >
> > Moving files on CVS is a PITA :-/
> 
> ok, here is the new patch...

Good news and bad news.  With this patch and your most recent ufs patch
I can aout /boot/loader or multiboot /netbsd from a UFS partition, that
is the good news.

The bad news is that when I type 'boot', /boot/loader prints out its one
line of text to identify itself and then hangs forever.

When I type 'boot' after loading the netbsd kernel with multiboot, the
machine reboots instantly instead of starting the OS.

Any ideas?





