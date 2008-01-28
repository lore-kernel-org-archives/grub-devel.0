Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JJJD2-0006Rd-To
	for mharc-grub-devel@gnu.org; Sun, 27 Jan 2008 20:54:53 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JJJD1-0006RD-AY
	for grub-devel@gnu.org; Sun, 27 Jan 2008 20:54:51 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JJJCy-0006Qh-II
	for grub-devel@gnu.org; Sun, 27 Jan 2008 20:54:49 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JJJCy-0006Qe-Cg
	for grub-devel@gnu.org; Sun, 27 Jan 2008 20:54:48 -0500
Received: from main.gmane.org ([80.91.229.2] helo=ciao.gmane.org)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <gcbgd-grub-devel@m.gmane.org>)
	id 1JJJCy-0004zT-1T
	for grub-devel@gnu.org; Sun, 27 Jan 2008 20:54:48 -0500
Received: from list by ciao.gmane.org with local (Exim 4.43)
	id 1JJJCt-0003pH-Id
	for grub-devel@gnu.org; Mon, 28 Jan 2008 01:54:43 +0000
Received: from adsl-69-234-211-197.dsl.irvnca.pacbell.net ([69.234.211.197])
	by main.gmane.org with esmtp (Gmexim 0.1 (Debian))
	id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Mon, 28 Jan 2008 01:54:43 +0000
Received: from wa1ter by adsl-69-234-211-197.dsl.irvnca.pacbell.net with local
	(Gmexim 0.1 (Debian)) id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Mon, 28 Jan 2008 01:54:43 +0000
X-Injected-Via-Gmane: http://gmane.org/
To: grub-devel@gnu.org
From: walt <wa1ter@myrealbox.com>
Date: Sun, 27 Jan 2008 17:54:26 -0800
Message-ID: <1201485266.11624.12.camel@k9.localnet>
References: <fmtfdf$ano$1@ger.gmane.org> <fna6pi$jlr$1@ger.gmane.org>
	<20080124143306.GB8248@thorin> <20080124145317.GA9385@thorin>
	<1201193272.334.2.camel@k9.localnet> <20080124171206.GA1515@thorin>
	<ca0f59980801260701t33fa019ct1a0175c9a63a8462@mail.gmail.com>
	<1201382697.541.11.camel@k9.localnet>
	<ca0f59980801261735h28939fe7s38b1d126fa4e60f6@mail.gmail.com>
	<1201464791.964.23.camel@k9>
	<ca0f59980801271225u306a6fadt5e5ed0effd4ea529@mail.gmail.com>
Mime-Version: 1.0
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Complaints-To: usenet@ger.gmane.org
X-Gmane-NNTP-Posting-Host: adsl-69-234-211-197.dsl.irvnca.pacbell.net
In-Reply-To: <ca0f59980801271225u306a6fadt5e5ed0effd4ea529@mail.gmail.com>
X-Mailer: Evolution 2.12.2 
Sender: news <news@ger.gmane.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: booting kernel of NetBSD (Re: UFS (FFS) support seems broken
	in grub2)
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
X-List-Received-Date: Mon, 28 Jan 2008 01:54:51 -0000


On Mon, 2008-01-28 at 04:25 +0800, Bean wrote:
...
> > > please make a small ufs image containing the netbsd kernel, i don't a
> > > a bsd system at hand

http://leaf.dragonflybsd.org/~wa1ter/ufs.gz

I included a small text file (motd) to demonstrate that you can cat it
okay, but when you try 'multiboot /netbsd' you should get the same error
I've been describing.


> btw, if you have time, please try the a.out loader, it should be able
> to boot /boot/loader of freebsd, i don't know if openbsd and netbsd
> use the same booting method.

diff --git a/conf/i386-pc.rmk b/conf/i386-pc.rmk

Heh.  I'm assuming an .rmk file involves ruby somehow?  The bonehead
build process that I'm using doesn't turn an .rmk into a .mk AFAICT,
but I'd like to know how to do it.





