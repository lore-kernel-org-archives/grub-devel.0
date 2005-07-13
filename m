Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DsoXj-000212-QT
	for mharc-grub-devel@gnu.org; Wed, 13 Jul 2005 17:13:24 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DsoXf-0001wl-1i
	for grub-devel@gnu.org; Wed, 13 Jul 2005 17:13:19 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DsoXa-0001uD-MU
	for grub-devel@gnu.org; Wed, 13 Jul 2005 17:13:17 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DsoXZ-0001sV-2b
	for grub-devel@gnu.org; Wed, 13 Jul 2005 17:13:13 -0400
Received: from [217.12.11.33] (helo=smtp002.mail.ukl.yahoo.com)
	by monty-python.gnu.org with smtp (Exim 4.34) id 1Dsoaf-0003x3-JY
	for grub-devel@gnu.org; Wed, 13 Jul 2005 17:16:25 -0400
Received: (qmail 56467 invoked from network); 13 Jul 2005 21:08:15 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.fr;
	h=Received:Message-ID:Date:From:User-Agent:X-Accept-Language:MIME-Version:To:Subject:References:In-Reply-To:X-Enigmail-Version:Content-Type:Content-Transfer-Encoding;
	b=OpRv5EOoRStq332GC3hVaUfloEjVqAVzAloKlpSsTPmZ5Ir1vIJM2k2ANTTOmUo/B9PV5mWkvPbCwR4VV6gWY7W94xDHwlqeK28FKkdtGLxBMusvBx1yygPxh7cYgBp6mDrlwZReu9A0hOF4useMSYSgOkiWqvxSoBkUHdLGbnw=
	; 
Received: from unknown (HELO ?192.168.0.2?) (subdino2004@83.194.181.220 with
	plain)
	by smtp002.mail.ukl.yahoo.com with SMTP; 13 Jul 2005 21:08:14 -0000
Message-ID: <42D582BE.1060609@yahoo.fr>
Date: Wed, 13 Jul 2005 23:08:14 +0200
From: Vincent Pelletier <subdino2004@yahoo.fr>
User-Agent: Debian Thunderbird 1.0.2 (X11/20050602)
X-Accept-Language: en-us, en
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <42D41B87.1020107@yahoo.fr> <874qayacw6.fsf@student.han.nl>
In-Reply-To: <874qayacw6.fsf@student.han.nl>
X-Enigmail-Version: 0.91.0.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Subject: Re: [FILE] Play command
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
X-List-Received-Date: Wed, 13 Jul 2005 21:13:19 -0000

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

Marco Gerards wrote:
> Cool!  Won't it be nice to use a user readable fileformat?  It is not
> a requirement from my side, just a suggestion. :)

It might require some [f|s]scanf function, and I don't think it is
welcome in the core just because it is used in such peripheral function.
I thought first about using such format, because it's way easier to
edit... But I finally resigned. Maybe a fscanf function could be added
in this module, then moved in the core if it turns out to be useful.

> This should be 2002, 2004, 2005 if I am not mistaken.  The years 2002,
> 2004 for the Hurd code and 2005 for your changes.  I do not know where
> 2003 comes from.

Grub cat command I think :) . I sadly don't pay much attention to the
sources header :$ .

> Is it possible to share this code?  We need it for VGA and now for
> play, we will need it more often for other code which we will write in
> the future.

Maybe could they be added to kern/i386/pc/startup.S .

Vincent Pelletier
-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.1 (GNU/Linux)

iD8DBQFC1YK+FEQoKRQyjtURAqE7AJ4oZWUXEHGGUn4S/vRTC8TCG5CkYQCePphj
TR+SdKebKNI7KusrtHCJo6I=
=qRrY
-----END PGP SIGNATURE-----

	

	
		
___________________________________________________________________________ 
Appel audio GRATUIT partout dans le monde avec le nouveau Yahoo! Messenger 
Téléchargez cette version sur http://fr.messenger.yahoo.com



