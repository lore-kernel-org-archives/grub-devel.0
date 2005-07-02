Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DofJe-0002XH-63
	for mharc-grub-devel@gnu.org; Sat, 02 Jul 2005 06:33:42 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DofJS-0002Se-VU
	for grub-devel@gnu.org; Sat, 02 Jul 2005 06:33:31 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DofJO-0002Oj-4r
	for grub-devel@gnu.org; Sat, 02 Jul 2005 06:33:28 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DofJN-0002Gm-1w
	for grub-devel@gnu.org; Sat, 02 Jul 2005 06:33:25 -0400
Received: from [217.12.11.32] (helo=smtp001.mail.ukl.yahoo.com)
	by monty-python.gnu.org with smtp (Exim 4.34) id 1DofBr-0005TK-DN
	for grub-devel@gnu.org; Sat, 02 Jul 2005 06:25:39 -0400
Received: (qmail 58842 invoked from network); 2 Jul 2005 10:19:31 -0000
Received: from unknown (HELO ?192.168.0.2?) (subdino2004@83.203.224.64 with
	plain)
	by smtp001.mail.ukl.yahoo.com with SMTP; 2 Jul 2005 10:19:31 -0000
Message-ID: <42C66A33.1090201@yahoo.fr>
Date: Sat, 02 Jul 2005 12:19:31 +0200
From: Vincent Pelletier <subdino2004@yahoo.fr>
User-Agent: Debian Thunderbird 1.0.2 (X11/20050602)
X-Accept-Language: en-us, en
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20050629083358.250134cc@localhost>	<42C2BC69.8080102@yahoo.fr>	<42C2C55F.9010203@yahoo.fr>	<87irzwf9ix.fsf@student.han.nl>
	<42C3C8FC.6050600@yahoo.fr>
In-Reply-To: <42C3C8FC.6050600@yahoo.fr>
X-Enigmail-Version: 0.91.0.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Subject: Re: [Bulk] Re: [Bulk] Re: [PATCH] grub2: commands/cmp.c:
	grub_cmd_cmp()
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
X-List-Received-Date: Sat, 02 Jul 2005 10:33:34 -0000

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

I haven't changed the BUFFER_SIZE (512). Please do if you think it is
appropriate.

2005-06-29  Vincent Pelletier  <subdino2004@yahoo.fr>

    * commands/cmp.c
      (BUFFER_SIZE): New macro.
      (grub_cmd_cmp): Close the right file at the right time.  Compare
      only data just read.  Don't report files of different size as
      identical.  Dynamically allocate buffers.  Move variable
      declarations at the beginning of function.
-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.1 (GNU/Linux)

iD8DBQFCxmozFEQoKRQyjtURAhgIAJ9lR04VeEhMHnnTe1KJVorjRMzCbwCfYXDT
7qkbXSTMF7bGi8gaxS35/RI=
=N0Ed
-----END PGP SIGNATURE-----

	

	
		
___________________________________________________________________________ 
Appel audio GRATUIT partout dans le monde avec le nouveau Yahoo! Messenger 
Téléchargez cette version sur http://fr.messenger.yahoo.com



