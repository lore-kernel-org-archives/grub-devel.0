Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ia2Vr-0000Bq-1n
	for mharc-grub-devel@gnu.org; Tue, 25 Sep 2007 00:59:11 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ia2Vo-0000Bc-9W
	for grub-devel@gnu.org; Tue, 25 Sep 2007 00:59:08 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ia2Vm-0000BF-ID
	for grub-devel@gnu.org; Tue, 25 Sep 2007 00:59:07 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ia2Vm-0000BC-BC
	for grub-devel@gnu.org; Tue, 25 Sep 2007 00:59:06 -0400
Received: from relay03.pair.com ([209.68.5.17])
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <dkg@fifthhorseman.net>) id 1Ia2Vl-0007ke-TQ
	for grub-devel@gnu.org; Tue, 25 Sep 2007 00:59:06 -0400
Received: (qmail 79390 invoked from network); 25 Sep 2007 04:59:05 -0000
Received: from unknown (HELO fifthhorseman.net) (unknown)
	by unknown with SMTP; 25 Sep 2007 04:59:05 -0000
X-pair-Authenticated: 216.254.116.241
Received: (nullmailer pid 8492 invoked by uid 1000);
	Tue, 25 Sep 2007 04:59:04 -0000
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <003101c7ff0e$181bd250$6401a8c0@who8>
From: Daniel Kahn Gillmor <dkg@fifthhorseman.net>
Date: Tue, 25 Sep 2007 00:58:55 -0400
In-Reply-To: <003101c7ff0e$181bd250$6401a8c0@who8> (Gregg C. Levine's message
	of "Mon\, 24 Sep 2007 20\:49\:55 -0400")
Message-ID: <87ir5zcpdc.fsf@squeak.fifthhorseman.net>
User-Agent: Gnus/5.11 (Gnus v5.11) Emacs/22.1 (gnu/linux)
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="=-=-=";
	micalg=pgp-sha1; protocol="application/pgp-signature"
X-Detected-Kernel: Genre and OS details not recognized.
Subject: Re: pxebooting with GRUB 2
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
X-List-Received-Date: Tue, 25 Sep 2007 04:59:09 -0000

--=-=-=

On Mon 2007-09-24 20:49:55 -0400, Gregg C Levine wrote:

> To be honest I wasn't aware that anyone did do all of
> that. According to the other list members they want to accommodate
> the abillities of GRUB2 to be able to boot an operating system on
> other platforms, and then the concepts of network booting which was
> accomplished on the original GRUB-Legacy system.

ah, i hadn't realized it was that low of a priority.  thanks for the
information.

> Is there a reason why you've not tried a network boot using
> GRUB-Legacy? Or are you not working on an X86 based platform?

Perhaps i've been confused by the idea of what "grub legacy" means.
Yes, i've tried and succeeded at pxebooting with a patched version of
GRUB-legacy [0], but i thought i understood that new features/patches
weren't being accepted into GRUB Legacy.  In particular, i was hoping
to see a pxe-capable grub or grub2 packaged cleanly for my distro of
choice (debian), but interpreted a comment by Robert Millan [1] to
imply that GRUB2 netbooting or PXEbooting was superior and
better-supported in GRUB2.  I probably didn't understand the context
of his remarks well.

I suppose i should go back to pushing for in-distro GRUB-Legacy
PXE-booting support, if it's not a priority for GRUB2.  I definitely
like the idea of GRUB working on other platforms too, and i don't want
to distract from that goal.

Thanks for the help, the information, and the software.

Regards,

        --dkg

[0] http://os.inf.tu-dresden.de/~adam/grub/0.97/
[1] http://bugs.debian.org/cgi-bin/bugreport.cgi?bug=217048#46

--=-=-=
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iQIVAwUBRviVmMzS7ZTSFznpAQJLAw//UI+6QYG7P9ZB/1Up+5uP1nSx9puv2WMv
Zbjosa/JwADxlk1nDMr5FSwe1997UtDAMkr2Z1SR5fuDPeqIml8iVtrSCS59qPYw
lxEqoHD/k5rlZIWgrMOy+HvgDq1XS3zwK4TrWHkJy9tKfqoH970cCMP3LM4H0cy9
F7GXrG4SxHNKZfnz+aSp+Wp7ATGE6GSRARE05lUk5PtNM9j1A297LgYrsDprdhjg
mJ+X2JuTyQ8oTAjUhum92AhPow1QmIfHwSrZJ1RN/XxgEaZq4LZI6XoQCINDf2RP
QWpOeUqredDbp0SoM67XDire1ycnbS6yJxGgwlMJ76gvMTVivYII0ezP/PMG7PQP
P5g0IDDBz86K7czopwIEqwiVhDtCttcTaiEdXesLRWDeU+PZKs9krW/UGGXFW5Bg
QR5R4o9w9yfzWZBdcD6GzxfkPJ3UI8etJQ0adH3AczgdRkmoD6KetvXlajU2yG4A
y5nrvBoGIl6WmgXznb5XVUoQLryWO1o0E0wS7qurQ+GGOcTcNBq1j/Ye/D3CvDWW
l8MH92SuKEFh4j0Rxwx59Vy4sIhqQw0dH4rK9JauAzx/TyretDwpRxVYKho6WSHv
9FVXk0xUSVOd5cYbX302XbbpRJ0XtoUihN2VmRW6dHDUMZoEkq//qXEkwpeHzHcZ
v+K9BwqwA2M=
=OwZM
-----END PGP SIGNATURE-----
--=-=-=--


