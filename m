Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JOZMc-0006l2-6w
	for mharc-grub-devel@gnu.org; Mon, 11 Feb 2008 09:10:30 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JOZMZ-0006iB-7w
	for grub-devel@gnu.org; Mon, 11 Feb 2008 09:10:27 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JOZMW-0006fM-G2
	for grub-devel@gnu.org; Mon, 11 Feb 2008 09:10:26 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JOZMW-0006fA-Bo
	for grub-devel@gnu.org; Mon, 11 Feb 2008 09:10:24 -0500
Received: from main.gmane.org ([80.91.229.2] helo=ciao.gmane.org)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <gcbgd-grub-devel@m.gmane.org>)
	id 1JOZMW-0003nO-5s
	for grub-devel@gnu.org; Mon, 11 Feb 2008 09:10:24 -0500
Received: from list by ciao.gmane.org with local (Exim 4.43)
	id 1JOZMN-0000qm-Q1
	for grub-devel@gnu.org; Mon, 11 Feb 2008 14:10:15 +0000
Received: from adsl-69-234-204-125.dsl.irvnca.pacbell.net ([69.234.204.125])
	by main.gmane.org with esmtp (Gmexim 0.1 (Debian))
	id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Mon, 11 Feb 2008 14:10:15 +0000
Received: from wa1ter by adsl-69-234-204-125.dsl.irvnca.pacbell.net with local
	(Gmexim 0.1 (Debian)) id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Mon, 11 Feb 2008 14:10:15 +0000
X-Injected-Via-Gmane: http://gmane.org/
To: grub-devel@gnu.org
From: walt <wa1ter@myrealbox.com>
Date: Mon, 11 Feb 2008 06:11:08 -0800
Organization: none
Message-ID: <fopl01$k6u$1@ger.gmane.org>
References: <ca0f59980802091041g7971cffeq74083b91bb229c5e@mail.gmail.com>	<fol7j5$481$1@ger.gmane.org>	<ca0f59980802092133k7e02406et94f7daf26df44367@mail.gmail.com>	<fonfl2$kj5$1@ger.gmane.org>
	<ca0f59980802101428j33f31b63t3ec0f1d2575c78fb@mail.gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-Complaints-To: usenet@ger.gmane.org
X-Gmane-NNTP-Posting-Host: adsl-69-234-204-125.dsl.irvnca.pacbell.net
User-Agent: Thunderbird 3.0a1pre (X11/2008021105)
In-Reply-To: <ca0f59980802101428j33f31b63t3ec0f1d2575c78fb@mail.gmail.com>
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
X-List-Received-Date: Mon, 11 Feb 2008 14:10:27 -0000

Bean wrote:
> Hi,
>
> The following patch support freebsd a.out and elf, now you can load
> the kernel directly.
>
> 1. Boot through loader:
>
> set root=(hd0,0,a)
> freebsd /boot/loader
>
> It should be able to deduce the root device from the root variable.

I still see currdev=disk0s1c but that should be s1a, not s1c.

>
> 2. Booting directly:
> freebsd (hd0,0,a)/boot/kernel/kernel

At this point I see 'broken magic at 0x6b30'.  I'm running FreeBSD
CURRENT, not stable.  Could that be the problem?



