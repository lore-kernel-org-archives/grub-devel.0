Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JQRX2-00073C-6H
	for mharc-grub-devel@gnu.org; Sat, 16 Feb 2008 13:13:00 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JQRX0-00072R-3t
	for grub-devel@gnu.org; Sat, 16 Feb 2008 13:12:58 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JQRWy-00071g-F0
	for grub-devel@gnu.org; Sat, 16 Feb 2008 13:12:57 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JQRWy-00071a-5a
	for grub-devel@gnu.org; Sat, 16 Feb 2008 13:12:56 -0500
Received: from main.gmane.org ([80.91.229.2] helo=ciao.gmane.org)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <gcbgd-grub-devel@m.gmane.org>)
	id 1JQRWx-0000bK-Vl
	for grub-devel@gnu.org; Sat, 16 Feb 2008 13:12:56 -0500
Received: from list by ciao.gmane.org with local (Exim 4.43)
	id 1JQRWv-0001B3-4u
	for grub-devel@gnu.org; Sat, 16 Feb 2008 18:12:53 +0000
Received: from adsl-69-234-212-241.dsl.irvnca.pacbell.net ([69.234.212.241])
	by main.gmane.org with esmtp (Gmexim 0.1 (Debian))
	id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Sat, 16 Feb 2008 18:12:53 +0000
Received: from wa1ter by adsl-69-234-212-241.dsl.irvnca.pacbell.net with local
	(Gmexim 0.1 (Debian)) id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Sat, 16 Feb 2008 18:12:53 +0000
X-Injected-Via-Gmane: http://gmane.org/
To: grub-devel@gnu.org
From: walt <wa1ter@myrealbox.com>
Date: Sat, 16 Feb 2008 10:12:43 -0800
Message-ID: <1203185563.5135.5.camel@k9.localnet>
References: <ca0f59980802092133k7e02406et94f7daf26df44367@mail.gmail.com>
	<20080212193650.GA3319@thorin>
	<ca0f59980802130240nfa34e5fw8b02ddf297ea6c84@mail.gmail.com>
	<fov95d$7sn$1@ger.gmane.org>
	<ca0f59980802130937w19d47caap68e43c19ebcb90d7@mail.gmail.com>
	<fovk0e$j4c$1@ger.gmane.org>
	<ca0f59980802131843u7524dc5ew1d32cc07448306c7@mail.gmail.com>
	<fp442l$dpl$1@ger.gmane.org>
	<ca0f59980802150614k5b1e1295s29c9a4648db73ed8@mail.gmail.com>
	<fp4mft$nog$1@ger.gmane.org>
	<ca0f59980802160843w57dd776bybd4bbec1d0479913@mail.gmail.com>
Mime-Version: 1.0
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Complaints-To: usenet@ger.gmane.org
X-Gmane-NNTP-Posting-Host: adsl-69-234-212-241.dsl.irvnca.pacbell.net
In-Reply-To: <ca0f59980802160843w57dd776bybd4bbec1d0479913@mail.gmail.com>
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
X-List-Received-Date: Sat, 16 Feb 2008 18:12:58 -0000


On Sun, 2008-02-17 at 00:43 +0800, Bean wrote:
> ...
> Anyway, i think the bsd module should be fine, here is the whole
> patch, if nobody objects, i would like to commit it soon...

I vote yes, thanks.  I can boot freebsd directly, openbsd directly,
netbsd directly or using multiboot.  The only problem is that 'aout'
doesn't appear as one of the commands I can choose, so I couldn't
try it.  When I used grub-mkimage I included aout.mod -- should that
be needed in addition to bsd.mod?

Great work, Bean, thanks.





