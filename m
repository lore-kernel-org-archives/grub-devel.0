Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MnLDK-0006BI-K1
	for mharc-grub-devel@gnu.org; Mon, 14 Sep 2009 19:44:06 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MnLDJ-0006BD-9o
	for grub-devel@gnu.org; Mon, 14 Sep 2009 19:44:05 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MnLDD-0006Ar-S6
	for grub-devel@gnu.org; Mon, 14 Sep 2009 19:44:04 -0400
Received: from [199.232.76.173] (port=41437 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MnLDD-0006Ao-N1
	for grub-devel@gnu.org; Mon, 14 Sep 2009 19:43:59 -0400
Received: from smarthost03.mail.zen.net.uk ([212.23.3.142]:56725)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <cjwatson@ubuntu.com>) id 1MnLDD-0004YX-16
	for grub-devel@gnu.org; Mon, 14 Sep 2009 19:43:59 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost03.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1MnLDB-0006hW-Tv
	for grub-devel@gnu.org; Mon, 14 Sep 2009 23:43:58 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1MnLDA-0007RJ-00; Tue, 15 Sep 2009 00:43:56 +0100
Date: Tue, 15 Sep 2009 00:43:55 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Message-ID: <20090914234355.GS13423@riva.ucam.org>
References: <20090911131709.GC7959@thorin>
	<alpine.GSO.2.00.0909111404510.13483@oretfbsg.Jrfg.Fha.PBZ>
	<20090912125452.GB11249@thorin>
	<alpine.GSO.2.00.0909131353150.13483@oretfbsg.Jrfg.Fha.PBZ>
	<20090914153226.GA25403@thorin>
	<b1ebdcad0909141157p5d4fb743o14b807f56b35b3d8@mail.gmail.com>
	<1252955497.4336.5.camel@mj>
	<b1ebdcad0909141312m1ed21f9agabf982660c6ede66@mail.gmail.com>
	<d7ead6de0909141349n68801d92v4c2bd319b0cde7ba@mail.gmail.com>
	<b1ebdcad0909141623n5a41d770t84b6b550b37b4bb9@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <b1ebdcad0909141623n5a41d770t84b6b550b37b4bb9@mail.gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost03-IP: [82.69.40.219]
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: About firmware facilities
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
X-List-Received-Date: Mon, 14 Sep 2009 23:44:05 -0000

I don't have relevant experience regarding multiboot in general, but ...

On Tue, Sep 15, 2009 at 08:53:12AM +0930, Brendan Trotter wrote:
> The same would apply to internationalization - GRUB should tell the OS
> which language/locale it used, so that the OS can automatically use
> the same language as a default (especially for OS installation CDs).

Speaking as an OS installer developer, I'd actively prefer GRUB not to
try to do this via specialised methods like multiboot. I don't want to
have to maintain language lists and what-have-you in yet another place,
cope with all the usual slight variations (e.g. things like pt_BR, or
God-help-us something like the hopelessly inadequate language list in
the USB keyboard specification), and cope with the fact that there are
still more boot loaders out there than just GRUB and so some other
mechanism needs to be maintained anyway.

Any OS installer that can take advantage of this kind of thing almost
certainly already has facilities to simply pass the appropriate locale
code as a boot parameter. GRUB should just use that. That means it's
accessible to the scripting interface, and so any necessary fixups will
be much easier to understand and maintain.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]


