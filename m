Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KXEmX-0003MX-NZ
	for mharc-grub-devel@gnu.org; Sun, 24 Aug 2008 08:33:21 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KXEmV-0003LR-3z
	for grub-devel@gnu.org; Sun, 24 Aug 2008 08:33:19 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KXEmU-0003L5-7l
	for grub-devel@gnu.org; Sun, 24 Aug 2008 08:33:18 -0400
Received: from [199.232.76.173] (port=49766 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KXEmU-0003L2-3j
	for grub-devel@gnu.org; Sun, 24 Aug 2008 08:33:18 -0400
Received: from 197.red-80-32-81.staticip.rima-tde.net ([80.32.81.197]:46944
	helo=mail.pina.cat) by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <carles@pina.cat>) id 1KXEmT-0000jq-S8
	for grub-devel@gnu.org; Sun, 24 Aug 2008 08:33:18 -0400
Received: from pinux (unknown [77.210.123.53])
	by mail.pina.cat (Postfix) with ESMTP id ADEAE28906543
	for <grub-devel@gnu.org>; Sun, 24 Aug 2008 14:33:14 +0200 (CEST)
Received: by pinux (Postfix, from userid 1000)
	id 54E6A1985E; Sun, 24 Aug 2008 14:33:04 +0200 (CEST)
Date: Sun, 24 Aug 2008 14:33:04 +0200
From: Carles Pina i Estany <carles@pina.cat>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080824123304.GA4984@pina.cat>
References: <20080823101642.GA21564@pina.cat> <48AFE7D1.3020107@nic.fi>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
In-Reply-To: <48AFE7D1.3020107@nic.fi>
User-Agent: Mutt/1.5.18 (2008-05-17)
Content-Transfer-Encoding: quoted-printable
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: GRUB_CONSOLE_KEY_NPAGE/PPAGE codes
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
X-List-Received-Date: Sun, 24 Aug 2008 12:33:19 -0000


Hello,

On Aug/23/2008, Vesa J=E4=E4skel=E4inen wrote:

> > Let's define: NPAGE (next page) =3D PGDN (PG DOWN). PPAGE (previous p=
age)
> > =3D PGUP (PG UP).  Is this assumption correct?

[...]

> Or me..  couldn't we just use GRUB_CONSOLE_KEY_PAGE_UP /
> GRUB_CONSOLE_KEY_PAGE_DOWN or something like that. NPAGE or PPAGE seems
> a bit weird. Then there is no need to hassle this next time when the
> issue is at hand :)

It seems that in Grub there is always some reason for the things :-)

In the ChangeLog from Grub (not Grub2) I can read:
--------
1999-03-13  Gordon Matzigkeit  <gord@trick.fig.org>

[...]

        * shared_src/shared.h (KEY_DELETE): Rename to KEY_DC, for
        compatibility with curses.
        (KEY_INSERT): Rename to KEY_IC.
        (KEY_PGDN): Rename to KEY_NPAGE.
        (KEY_PGUP): Rename to KEY_PPAGE.
--------

These names are still valid in libncurses5.

So, by the moment, I will send a patch for only changing the values.

Cheers,

--=20
Carles Pina i Estany		GPG id: 0x17756391
	http://pinux.info


