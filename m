Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DpaQu-0005RG-48
	for mharc-grub-devel@gnu.org; Mon, 04 Jul 2005 19:33:00 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DpaQi-0005Jz-9j
	for grub-devel@gnu.org; Mon, 04 Jul 2005 19:32:48 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DpaQe-0005HR-8M
	for grub-devel@gnu.org; Mon, 04 Jul 2005 19:32:46 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DpaQC-0003yp-3R
	for grub-devel@gnu.org; Mon, 04 Jul 2005 19:32:16 -0400
Received: from [217.12.11.34] (helo=smtp003.mail.ukl.yahoo.com)
	by monty-python.gnu.org with smtp (Exim 4.34) id 1DpaJX-0008DY-DK
	for grub-devel@gnu.org; Mon, 04 Jul 2005 19:25:23 -0400
Received: (qmail 45645 invoked from network); 4 Jul 2005 23:19:17 -0000
Received: from unknown (HELO ?192.168.0.2?) (subdino2004@83.194.178.101 with
	plain)
	by smtp003.mail.ukl.yahoo.com with SMTP; 4 Jul 2005 23:19:17 -0000
Message-ID: <42C9C3FB.9030307@yahoo.fr>
Date: Tue, 05 Jul 2005 01:19:23 +0200
From: Vincent Pelletier <subdino2004@yahoo.fr>
User-Agent: Debian Thunderbird 1.0.2 (X11/20050602)
X-Accept-Language: en-us, en
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <42C85357.20500@yahoo.fr> <200507050105.54961.okuji@enbug.org>
In-Reply-To: <200507050105.54961.okuji@enbug.org>
X-Enigmail-Version: 0.91.0.0
Content-Type: text/plain; charset=iso-8859-15
Content-Transfer-Encoding: 7bit
Subject: Re: FIXME: These should be dynamically obtained from a terminal.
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
X-List-Received-Date: Mon, 04 Jul 2005 23:32:49 -0000

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

Yoshinori K. Okuji wrote:
> We need to call grub_getwh only once. Possibly in grub_menu_init_page.

So we have to redesign the way sizes are computed to use something else
than macros.

> BTW, is the VGA terminal working well? Since Marco changed the mode to 0x10 
> from 0x12, the screen is a bit smaller than before, and I'm not sure if the 
> menu entry editor works with this.

It wasn't working, and that's why I started studying the getwh idea :) .
There is one line missing at the bottom of the screen, so when it's
initialy drawn (frame + comments) it scrolls up one line. Then, when
entries are drawn, they are drawn at the right absolute place, so one
line below the top of the menu.

Maybe see you tomorr^Wtoday at the LSM :).

Vincent Pelletier
-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.1 (GNU/Linux)

iD8DBQFCycP7FEQoKRQyjtURAvB6AJwMZ1ppB3e+sVxF0o2933WjFunNvgCfcaj0
ZpJw03aghGX1VP4v81oLvkc=
=7FD8
-----END PGP SIGNATURE-----

	

	
		
___________________________________________________________________________ 
Appel audio GRATUIT partout dans le monde avec le nouveau Yahoo! Messenger 
Téléchargez cette version sur http://fr.messenger.yahoo.com



