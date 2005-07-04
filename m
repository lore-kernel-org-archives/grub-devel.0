Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DpSZ0-0003zf-MT
	for mharc-grub-devel@gnu.org; Mon, 04 Jul 2005 11:08:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DpSYv-0003y8-B3
	for grub-devel@gnu.org; Mon, 04 Jul 2005 11:08:45 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DpSYs-0003wU-2a
	for grub-devel@gnu.org; Mon, 04 Jul 2005 11:08:43 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DpSWZ-0002le-LZ
	for grub-devel@gnu.org; Mon, 04 Jul 2005 11:06:20 -0400
Received: from [217.12.11.35] (helo=smtp004.mail.ukl.yahoo.com)
	by monty-python.gnu.org with smtp (Exim 4.34) id 1DpSIF-0003FO-ME
	for grub-devel@gnu.org; Mon, 04 Jul 2005 10:51:32 -0400
Received: (qmail 29699 invoked from network); 4 Jul 2005 14:45:30 -0000
Received: from unknown (HELO ?192.168.0.2?) (subdino2004@83.194.178.101 with
	plain)
	by smtp004.mail.ukl.yahoo.com with SMTP; 4 Jul 2005 14:45:30 -0000
Message-ID: <42C94B8A.2070709@yahoo.fr>
Date: Mon, 04 Jul 2005 16:45:30 +0200
From: Vincent Pelletier <subdino2004@yahoo.fr>
User-Agent: Debian Thunderbird 1.0.2 (X11/20050602)
X-Accept-Language: en-us, en
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <42C84FF8.8020102@yahoo.fr>
In-Reply-To: <42C84FF8.8020102@yahoo.fr>
X-Enigmail-Version: 0.91.0.0
Content-Type: text/plain; charset=ISO-8859-15
Content-Transfer-Encoding: 7bit
Subject: Re: [Bulk] [PATCH] Small unicode problem fix in normal/menu.c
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
X-List-Received-Date: Mon, 04 Jul 2005 15:08:46 -0000

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

About the grub_getxy function...

Wouldn't it be better to change it ?

ncurses-like (not macros !) :

void grub_getyx (unsigned int &y, unsigned int &x)
void grub_getmaxyx (unsigned int &y, unsigned int &x) /* to get the term
size */

Any comment ?

Vincent Pelletier
-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.1 (GNU/Linux)

iD8DBQFCyUuKFEQoKRQyjtURAvbHAJ956t5IBtaSiMsVeJTYtfbTyk2RcgCfcfiB
J7BWr/ReX2enuBh4DUSe4a0=
=lSNu
-----END PGP SIGNATURE-----

	

	
		
___________________________________________________________________________ 
Appel audio GRATUIT partout dans le monde avec le nouveau Yahoo! Messenger 
Téléchargez cette version sur http://fr.messenger.yahoo.com



