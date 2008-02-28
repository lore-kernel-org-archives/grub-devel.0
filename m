Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JUcuN-0004Ob-Gl
	for mharc-grub-devel@gnu.org; Thu, 28 Feb 2008 02:10:23 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JUcuL-0004OK-Ru
	for grub-devel@gnu.org; Thu, 28 Feb 2008 02:10:21 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JUcuK-0004O4-CF
	for grub-devel@gnu.org; Thu, 28 Feb 2008 02:10:21 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JUcuK-0004Ny-77
	for grub-devel@gnu.org; Thu, 28 Feb 2008 02:10:20 -0500
Received: from c60.cesmail.net ([216.154.195.49])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1JUcuJ-00076S-S1
	for grub-devel@gnu.org; Thu, 28 Feb 2008 02:10:20 -0500
Received: from unknown (HELO epsilon2) ([192.168.1.60])
	by c60.cesmail.net with ESMTP; 28 Feb 2008 02:10:19 -0500
Received: from pool-96-227-20-21.phlapa.east.verizon.net
	(pool-96-227-20-21.phlapa.east.verizon.net [96.227.20.21]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Thu, 28 Feb 2008
	02:10:18 -0500
Message-ID: <20080228021018.ufh0qbr20wc8coww@webmail.spamcop.net>
Date: Thu, 28 Feb 2008 02:10:18 -0500
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>, shirish
	<shirishag75@gmail.com>
References: <511f47f50802272300l143d3d4cw1c33acb4bd4710f6@mail.gmail.com>
In-Reply-To: <511f47f50802272300l143d3d4cw1c33acb4bd4710f6@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain;
	charset=UTF-8;
	DelSp="Yes";
	format="flowed"
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
User-Agent: Internet Messaging Program (IMP) H3 (4.1.4)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: 
Subject: Re: Latest kernel shown at last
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
X-List-Received-Date: Thu, 28 Feb 2008 07:10:22 -0000

Quoting shirish <shirishag75@gmail.com>:

> Hi all,
>  Please look at the following :-
>
> shirish@Mugglewille:~$ sudo update-grub
> [sudo] password for shirish:
> Updating /boot/grub/grub.cfg ...
> Found Debian background: debian-blueish-wallpaper-640x480.png
> Found linux image: /boot/vmlinuz-2.6.24-8-generic
> Found initrd image: /boot/initrd.img-2.6.24-8-generic
> Found linux image: /boot/vmlinuz-2.6.24-7-generic
> Found initrd image: /boot/initrd.img-2.6.24-7-generic
> Found linux image: /boot/vmlinuz-2.6.24-5-generic
> Found initrd image: /boot/initrd.img-2.6.24-5-generic
> Found linux image: /boot/vmlinuz-2.6.24-10-generic
> Found initrd image: /boot/initrd.img-2.6.24-10-generic
> Found memtest86+ image: /boot/memtest86+.bin
> done
[skip]
> AFAIK the convention has been always that the latest kernel shows at the t=
op.

Yes.  At least that's the idea.

> This is on grub2 (1.96+20080203-1ubuntu1) dunno whether its a bug
> which should be filed in grub2 here or something which got messed up
> while packaging it for ubuntu. Any help/guidance would be nice.

Please note that 1 is less than 5.  The Debian revision is compared as =20
string, not as number.

Correct comparing of Linux versions is very hard.  At very least, all =20
sequences of digits should be compared numerically.  I don't think GNU =20
sort can do that.  And then there is an issue with comparing "-pre", =20
"-rc", "-test", "-mm" and other suffixes.  And the separators have =20
different meanings - think of comparing 2.6.24-10 and 2.6.24.2-1.

I was thinking of fixing it, but I'm not sure it can even be done in =20
shell script.  We may need to write a helper in C just for that, or =20
resort to bashisms.

--=20
Regards,
Pavel Roskin


