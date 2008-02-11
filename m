Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JOgZO-0008SU-4M
	for mharc-grub-devel@gnu.org; Mon, 11 Feb 2008 16:52:10 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JOgZM-0008S6-RJ
	for grub-devel@gnu.org; Mon, 11 Feb 2008 16:52:08 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JOgZI-0008Qo-Oe
	for grub-devel@gnu.org; Mon, 11 Feb 2008 16:52:08 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JOgZI-0008Qe-K1
	for grub-devel@gnu.org; Mon, 11 Feb 2008 16:52:04 -0500
Received: from main.gmane.org ([80.91.229.2] helo=ciao.gmane.org)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <gcbgd-grub-devel@m.gmane.org>)
	id 1JOgZI-0007u2-Ay
	for grub-devel@gnu.org; Mon, 11 Feb 2008 16:52:04 -0500
Received: from list by ciao.gmane.org with local (Exim 4.43)
	id 1JOgZB-0002Go-Nd
	for grub-devel@gnu.org; Mon, 11 Feb 2008 21:51:57 +0000
Received: from adsl-69-234-204-125.dsl.irvnca.pacbell.net ([69.234.204.125])
	by main.gmane.org with esmtp (Gmexim 0.1 (Debian))
	id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Mon, 11 Feb 2008 21:51:57 +0000
Received: from wa1ter by adsl-69-234-204-125.dsl.irvnca.pacbell.net with local
	(Gmexim 0.1 (Debian)) id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Mon, 11 Feb 2008 21:51:57 +0000
X-Injected-Via-Gmane: http://gmane.org/
To: grub-devel@gnu.org
From: walt <wa1ter@myrealbox.com>
Date: Mon, 11 Feb 2008 13:51:49 -0800
Message-ID: <1202766709.5108.7.camel@k9.localnet>
References: <ca0f59980802091041g7971cffeq74083b91bb229c5e@mail.gmail.com>
	<fol7j5$481$1@ger.gmane.org>
	<ca0f59980802092133k7e02406et94f7daf26df44367@mail.gmail.com>
	<fonfl2$kj5$1@ger.gmane.org>
	<ca0f59980802101428j33f31b63t3ec0f1d2575c78fb@mail.gmail.com>
	<fopl01$k6u$1@ger.gmane.org>
	<ca0f59980802110628n5813d59bq7bc204c42ca6166e@mail.gmail.com>
	<ca0f59980802111245u20674c61h9435e19d3053c49a@mail.gmail.com>
	<ca0f59980802111246v35aadc23s85c0e12910950d6a@mail.gmail.com>
Mime-Version: 1.0
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Complaints-To: usenet@ger.gmane.org
X-Gmane-NNTP-Posting-Host: adsl-69-234-204-125.dsl.irvnca.pacbell.net
In-Reply-To: <ca0f59980802111246v35aadc23s85c0e12910950d6a@mail.gmail.com>
X-Mailer: Evolution 2.12.3 
Sender: news <news@ger.gmane.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: [PATCH] a.out support for multiboot and freebsd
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
X-List-Received-Date: Mon, 11 Feb 2008 21:52:09 -0000


On Tue, 2008-02-12 at 04:46 +0800, Bean wrote:
> On Feb 12, 2008 4:45 AM, Bean <bean123ch@gmail.com> wrote:
> > Hi,
> >
> > Change in this patch:
> >
> > 1. support OpenBSD kernel:
> >
> > set root=(hd0,3,a)
> > openbsd /bsd
> >
> > The modules name is changed to bsd.mod.
> >
> > 2. Support setting kernel flags
> >
> > one character represent one flag, for FreeBSD, it's "DhaCcdgmnpqrsv",
> > for OpenBSD, it's "abcsd".
> >
> > for example, to enable ask for root device name, single user mode and
> > verbose output in FreeBSD:
> >
> > set root=(hd0,2,a)
> > freebsd /boot/loader asv

Any BSD kernel I try to load, including /boot/loader, gives me a 'free 
magic broken' error.  Same with 'multiboot netbsd'.

A separate problem is that 'ls' will list the root directory of my
OpenBSD partition, but not any of the subdirectories like usr, etc,
home....  It just says 'out of disk' when I try.





