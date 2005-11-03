Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EXZFR-0002hv-11
	for mharc-grub-devel@gnu.org; Thu, 03 Nov 2005 02:10:57 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EXZFL-0002fg-Om
	for grub-devel@gnu.org; Thu, 03 Nov 2005 02:10:52 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EXZFG-0002dI-TR
	for grub-devel@gnu.org; Thu, 03 Nov 2005 02:10:49 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EXZFD-0002cv-03
	for grub-devel@gnu.org; Thu, 03 Nov 2005 02:10:45 -0500
Received: from [217.12.11.32] (helo=smtp001.mail.ukl.yahoo.com)
	by monty-python.gnu.org with smtp (Exim 4.34) id 1EXZFC-00016K-OC
	for grub-devel@gnu.org; Thu, 03 Nov 2005 02:10:43 -0500
Received: (qmail 80470 invoked from network); 3 Nov 2005 07:10:38 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.fr;
	h=Received:Message-ID:Date:From:User-Agent:X-Accept-Language:MIME-Version:To:Subject:References:In-Reply-To:X-Enigmail-Version:Content-Type;
	b=C49IKnOWUHav8c69fqJxVxnLh13ArA5RUuYQJPKGzOBON8FrpqXYoTnlq24UMshslJwZxFrQghrvuuObz5X4cdlSQP7i3YBjaTH3OTK80zXB8em5LKOHFsLbRHbGWWWgJ8ZOTeKRUaLcCpqZb5VKSDidMHQxtYvd2Ju/SP38o6Q=
	; 
Received: from unknown (HELO ?192.168.0.2?) (subdino2004@82.127.207.172 with
	plain)
	by smtp001.mail.ukl.yahoo.com with SMTP; 3 Nov 2005 07:10:38 -0000
Message-ID: <4369B7EA.7000500@yahoo.fr>
Date: Thu, 03 Nov 2005 08:10:34 +0100
From: Vincent Pelletier <subdino2004@yahoo.fr>
User-Agent: Debian Thunderbird 1.0.7 (X11/20051017)
X-Accept-Language: en-us, en
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <815c8c330511022010w59a07f81j97eefa15fb3c820f@mail.gmail.com>
In-Reply-To: <815c8c330511022010w59a07f81j97eefa15fb3c820f@mail.gmail.com>
X-Enigmail-Version: 0.93.0.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="------------enigA9B7BB5F4A360E88D0DC5790"
Subject: Re: singleboot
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
X-List-Received-Date: Thu, 03 Nov 2005 07:10:54 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigA9B7BB5F4A360E88D0DC5790
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Paul Tarjan wrote:
> I've been wanting for quite some time a method to be in linux, and
> reboot into windows for just this one time and keep linux as my
> default boot.

What about :

default saved

title windows
root ...
makeactive
chainloader +1

title linux
root ...
kernel ...
initrd ...
savedefault
boot

Then you can select windows and it will only boot once in windows (as
long as you don't select it again sometime).

Another solution would be, if your bios can do that, to define disk boot
order as :

windows disk
linux disk

Then if the windows disk is plugged in, it will not even run grub but
directly the windows bootloader. If nothing is plugged in place of the
windows drive, it will just skip and boot grub on the second.

I'm not sure I got your request right :
Do you want to "physically" remove the boot entry so no one can use it
later ?
Do you want it to be 100% automatic (like used as some remote automation) ?

Vincent Pelletier

--------------enigA9B7BB5F4A360E88D0DC5790
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.2 (GNU/Linux)

iD8DBQFDabfuFEQoKRQyjtURAtZGAKCP4y+v3AURX8/Fn1btOL/8mH8ElACfbmJM
VQk0dGyzMG7GxWPSVodsSk0=
=ezx/
-----END PGP SIGNATURE-----

--------------enigA9B7BB5F4A360E88D0DC5790--

	

	
		
___________________________________________________________________________ 
Appel audio GRATUIT partout dans le monde avec le nouveau Yahoo! Messenger 
Téléchargez cette version sur http://fr.messenger.yahoo.com



