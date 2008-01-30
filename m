Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JKBzi-0004yK-H3
	for mharc-grub-devel@gnu.org; Wed, 30 Jan 2008 07:24:46 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JKBzh-0004y4-3c
	for grub-devel@gnu.org; Wed, 30 Jan 2008 07:24:45 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JKBzf-0004xc-Eq
	for grub-devel@gnu.org; Wed, 30 Jan 2008 07:24:44 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JKBzf-0004xT-4c
	for grub-devel@gnu.org; Wed, 30 Jan 2008 07:24:43 -0500
Received: from main.gmane.org ([80.91.229.2] helo=ciao.gmane.org)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <gcbgd-grub-devel@m.gmane.org>)
	id 1JKBze-0005WF-RD
	for grub-devel@gnu.org; Wed, 30 Jan 2008 07:24:43 -0500
Received: from list by ciao.gmane.org with local (Exim 4.43)
	id 1JKBzW-00065e-Sx
	for grub-devel@gnu.org; Wed, 30 Jan 2008 12:24:34 +0000
Received: from adsl-69-234-183-100.dsl.irvnca.pacbell.net ([69.234.183.100])
	by main.gmane.org with esmtp (Gmexim 0.1 (Debian))
	id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Wed, 30 Jan 2008 12:24:34 +0000
Received: from wa1ter by adsl-69-234-183-100.dsl.irvnca.pacbell.net with local
	(Gmexim 0.1 (Debian)) id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Wed, 30 Jan 2008 12:24:34 +0000
X-Injected-Via-Gmane: http://gmane.org/
To: grub-devel@gnu.org
From: walt <wa1ter@myrealbox.com>
Date: Wed, 30 Jan 2008 04:24:27 -0800
Message-ID: <1201695867.5117.6.camel@k9.localnet>
References: <ca0f59980801271053s49b8dfbes356e6e496687759b@mail.gmail.com>
	<20080127194135.GA7041@thorin>
	<ca0f59980801271155w1890348fr7c0ac3a0f0e7c60c@mail.gmail.com>
	<20080127200634.GA8249@thorin>
	<ca0f59980801271210o276831acs9ca4eca2badf4f8a@mail.gmail.com>
	<20080128091133.GA14058@thorin>
	<ca0f59980801280348r686d3445qc24a7641228ffd29@mail.gmail.com>
	<1201531036.5105.12.camel@k9.localnet>
	<ca0f59980801280642x2d08ae7ax26b77711ec8c9cba@mail.gmail.com>
	<fnljhg$hjj$1@ger.gmane.org>
	<ca0f59980801282253l6a6b2e61j96360f2b197d85b1@mail.gmail.com>
Mime-Version: 1.0
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Complaints-To: usenet@ger.gmane.org
X-Gmane-NNTP-Posting-Host: adsl-69-234-183-100.dsl.irvnca.pacbell.net
In-Reply-To: <ca0f59980801282253l6a6b2e61j96360f2b197d85b1@mail.gmail.com>
X-Mailer: Evolution 2.12.3 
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
X-List-Received-Date: Wed, 30 Jan 2008 12:24:45 -0000


On Tue, 2008-01-29 at 14:53 +0800, Bean wrote:
> On Jan 29, 2008 6:04 AM, walt <wa1ter@myrealbox.com> wrote:
> > Bean wrote:
> > > On Jan 28, 2008 10:37 PM, walt<wa1ter@myrealbox.com>  wrote:
> > ...
> > >> Good news and bad news.  With this patch and your most recent ufs patch
> > >> I can aout /boot/loader or multiboot /netbsd from a UFS partition, that
> > >> is the good news.
> > >>
> > >> The bad news is that when I type 'boot', /boot/loader prints out its one
> > >> line of text to identify itself and then hangs forever.
> > >>
> > >> When I type 'boot' after loading the netbsd kernel with multiboot, the
> > >> machine reboots instantly instead of starting the OS.
> > >>
> > >> Any ideas?
> >
> > > is grub legacy ok ?
> >
> > I'm not sure what information you are asking for.  Nothing has changed
> > at my end concerning legacy.  It still works, but why should it not?
> 
> this is strange, it's working for me. perhaps you can try to load
> netnsd kernel from the ufs image you sent.
> 
> loopback loop (hd0,0)/ufs
> multiboot (loop)/netbsd
> boot
> 
> ufs is better placed in non ufs partition.
> 
> If this works, then it means there is still bug in the ufs driver.

Sorry, I gave you incomplete information.  I can use 'multiboot' to load
the netbsd from any kind of fs, but it makes no difference:  'boot' then
causes the machine to reboot instantly.  The same applies to aout:  I
can aout load from any fs, but then 'boot' make the machine hang.  The
type of fs makes no difference.

I can still 'chainload +1' or 'linux' successfully.

All of the above applies to the latest grub2 from cvs with your most
recent ufs and aout patches applied.





