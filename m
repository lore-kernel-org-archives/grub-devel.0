Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1CslEf-0002Mv-0O
	for mharc-grub-devel@gnu.org; Sun, 23 Jan 2005 12:09:13 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1CslEc-0002Lc-GE
	for grub-devel@gnu.org; Sun, 23 Jan 2005 12:09:10 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1CslEb-0002LG-RX
	for grub-devel@gnu.org; Sun, 23 Jan 2005 12:09:10 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Csl5b-0000nX-Ko
	for grub-devel@gnu.org; Sun, 23 Jan 2005 11:59:51 -0500
Received: from [217.12.11.33] (helo=smtp002.mail.ukl.yahoo.com)
	by monty-python.gnu.org with smtp (Exim 4.34) id 1CskbO-0001zs-EB
	for grub-devel@gnu.org; Sun, 23 Jan 2005 11:28:38 -0500
Received: from unknown (HELO ?192.168.0.2?) (subdino2004@83.194.38.78 with
	plain)
	by smtp002.mail.ukl.yahoo.com with SMTP; 23 Jan 2005 16:28:37 -0000
Message-ID: <41F3D0B6.8080604@yahoo.fr>
Date: Sun, 23 Jan 2005 17:28:38 +0100
From: Vincent Pelletier <subdino2004@yahoo.fr>
User-Agent: Debian Thunderbird 1.0 (X11/20050116)
X-Accept-Language: en-us, en
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <200501231528.59397.okuji@enbug.org>	<87ekgc5gci.fsf@marco.marco-g.com>
	<200501231709.05842.okuji@enbug.org>
In-Reply-To: <200501231709.05842.okuji@enbug.org>
X-Enigmail-Version: 0.90.0.0
X-Enigmail-Supports: pgp-inline, pgp-mime
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Subject: Re: config file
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
X-List-Received-Date: Sun, 23 Jan 2005 17:09:10 -0000

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

Yoshinori K. Okuji wrote:
| This looks ugly, though.

What about a special block ?

entry "foo" {
~  ...
}

init {
~  timeout=10
~  splashimage (hd0,0)/boot/image.png
}

entry "bar" {
~  ...
}

Vincent Pelletier
-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.2.5 (GNU/Linux)
Comment: Using GnuPG with Thunderbird - http://enigmail.mozdev.org

iD8DBQFB89C2FEQoKRQyjtURAnnmAJ9aGxV3qpPeJ25rc3uLbBWu4fYfUwCgrgfI
IL3+8XjfmZKPrwkEec/RdHI=
=TCM3
-----END PGP SIGNATURE-----


