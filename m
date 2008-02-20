Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JRwLr-0000Jj-VP
	for mharc-grub-devel@gnu.org; Wed, 20 Feb 2008 16:19:40 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JRwLq-0000GO-AQ
	for grub-devel@gnu.org; Wed, 20 Feb 2008 16:19:38 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JRwLl-00009i-KC
	for grub-devel@gnu.org; Wed, 20 Feb 2008 16:19:37 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JRwLl-00009Y-GX
	for grub-devel@gnu.org; Wed, 20 Feb 2008 16:19:33 -0500
Received: from bigbox.boeglin.org ([88.191.20.48])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <alex@boeglin.org>) id 1JRwLl-0006ZC-7b
	for grub-devel@gnu.org; Wed, 20 Feb 2008 16:19:33 -0500
Received: by bigbox.boeglin.org (Postfix, from userid 1000)
	id B15DD9408A; Wed, 20 Feb 2008 22:20:30 +0100 (CET)
Date: Wed, 20 Feb 2008 22:20:30 +0100
From: Alexandre Boeglin <alex@boeglin.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080220212030.GA26472@boeglin.org>
References: <351467290802191105t30355cc3o9d66ba7f9954f613@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
In-Reply-To: <351467290802191105t30355cc3o9d66ba7f9954f613@mail.gmail.com>
User-Agent: Mutt/1.5.17+20080114 (2008-01-14)
Content-Transfer-Encoding: quoted-printable
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Grub 2 on Intel Macs?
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
X-List-Received-Date: Wed, 20 Feb 2008 21:19:38 -0000

Le mar 19 f=E9v 2008 =E0 13:05:32 -0600, Daedius a =E9crit :
> I was wondering if anyone is doing any testing of Grub 2 on intel
> Macintosh computers.

Hello,

Basically, booting Mac OS X and a efi-aware Linux have been tested and sh=
ould
work, and everything else does not yet ;)

> A test matrix someone would be nice for the
> status status of the various systems (mac mini, macbooks, mac pro, and
> xserve).

Here again, it's quite easy: 32bit EFI works, 64bit EFI does not work yet=
.
Apple provided firmware updates that should fix the keyboard issues that =
have
been reported some time ago, so make sure to update your machine if you h=
ave
such troubles.


Alex


