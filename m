Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DozRP-0000Jf-BX
	for mharc-grub-devel@gnu.org; Sun, 03 Jul 2005 04:03:05 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DozRE-0000J6-P8
	for grub-devel@gnu.org; Sun, 03 Jul 2005 04:02:53 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DozR5-0000Ic-PE
	for grub-devel@gnu.org; Sun, 03 Jul 2005 04:02:45 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DozPe-00089b-3a
	for grub-devel@gnu.org; Sun, 03 Jul 2005 04:01:14 -0400
Received: from [217.12.11.32] (helo=smtp001.mail.ukl.yahoo.com)
	by monty-python.gnu.org with smtp (Exim 4.34) id 1Doz8e-0004ZT-Um
	for grub-devel@gnu.org; Sun, 03 Jul 2005 03:43:41 -0400
Received: (qmail 55119 invoked from network); 3 Jul 2005 07:37:58 -0000
Received: from unknown (HELO ?192.168.0.2?) (subdino2004@83.194.56.20 with
	plain)
	by smtp001.mail.ukl.yahoo.com with SMTP; 3 Jul 2005 07:37:57 -0000
Message-ID: <42C795E6.3010704@yahoo.fr>
Date: Sun, 03 Jul 2005 09:38:14 +0200
From: Vincent Pelletier <subdino2004@yahoo.fr>
User-Agent: Debian Thunderbird 1.0.2 (X11/20050602)
X-Accept-Language: en-us, en
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <cad70e53050702182631ffbc22@mail.gmail.com>
In-Reply-To: <cad70e53050702182631ffbc22@mail.gmail.com>
X-Enigmail-Version: 0.91.0.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Subject: Re: [Bulk] Boot from SCSI, chainload to IDE?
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
X-List-Received-Date: Sun, 03 Jul 2005 08:02:57 -0000

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

Jago Pearce wrote:
> Therefore the next drive MBR should be (hd1,0) but that does work if I
> chainload to that.

The next whole drive (containing the MBR) should be (hd1).
(hd1,0) is the first partition on it.

Vincent Pelletier
-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.1 (GNU/Linux)

iD8DBQFCx5XmFEQoKRQyjtURAjRLAJ4/HWJV+IR/r+VYs2DCE1R/uDm1GgCfY60R
2NpaP8i6pENZQrJmR+Gnomk=
=qLF0
-----END PGP SIGNATURE-----

	

	
		
___________________________________________________________________________ 
Appel audio GRATUIT partout dans le monde avec le nouveau Yahoo! Messenger 
Téléchargez cette version sur http://fr.messenger.yahoo.com



