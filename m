Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1D4Ruj-0000Ko-Vx
	for mharc-grub-devel@gnu.org; Thu, 24 Feb 2005 17:56:58 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1D4Ruh-0000Js-6O
	for grub-devel@gnu.org; Thu, 24 Feb 2005 17:56:55 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1D4Rud-0000I1-F0
	for grub-devel@gnu.org; Thu, 24 Feb 2005 17:56:53 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1D4Rud-0000Hv-An
	for grub-devel@gnu.org; Thu, 24 Feb 2005 17:56:51 -0500
Received: from [217.12.11.35] (helo=smtp004.mail.ukl.yahoo.com)
	by monty-python.gnu.org with smtp (Exim 4.34) id 1D4RgS-00021B-99
	for grub-devel@gnu.org; Thu, 24 Feb 2005 17:42:12 -0500
Received: from unknown (HELO ?192.168.0.2?) (subdino2004@83.194.35.173 with
	plain)
	by smtp004.mail.ukl.yahoo.com with SMTP; 24 Feb 2005 22:42:11 -0000
Message-ID: <421E5842.4050205@yahoo.fr>
Date: Thu, 24 Feb 2005 23:42:10 +0100
From: Vincent Pelletier <subdino2004@yahoo.fr>
User-Agent: Debian Thunderbird 1.0 (X11/20050116)
X-Accept-Language: en-us, en
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <421A4CEA.5030603@yahoo.fr>	<4ecefea8af9852b4ed0a0b046d73e9ee@penguinppc.org>	<421D89FF.9010508@yahoo.fr>
	<200502242030.04298.okuji@enbug.org>
In-Reply-To: <200502242030.04298.okuji@enbug.org>
X-Enigmail-Version: 0.90.0.0
X-Enigmail-Supports: pgp-inline, pgp-mime
Content-Type: text/plain; charset=iso-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] dprintf implementation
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
X-List-Received-Date: Thu, 24 Feb 2005 22:56:56 -0000

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

Yoshinori K. Okuji wrote:
| Actually, strstr is not appropriate, because it does not consider word
| boundaries.

I think I'll write some function to find a word in a string... There is
an algorithm I would like to test.

| Strings are much better because of the flexibility.

I agree now that I exactly understand what you were talking about :).

I'm working on it.

Vincent Pelletier
-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.0 (GNU/Linux)
Comment: Using GnuPG with Thunderbird - http://enigmail.mozdev.org

iD8DBQFCHlhCFEQoKRQyjtURAhcoAJ9JSnbFh4jon7SNRbPMs52WcpR6lwCcD5qJ
zDVkYGnPV6kL0DJR/4bg9FQ=
=BTYg
-----END PGP SIGNATURE-----




