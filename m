Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OojV4-0005F7-9m
	for mharc-grub-devel@gnu.org; Thu, 26 Aug 2010 16:56:42 -0400
Received: from [140.186.70.92] (port=40447 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OojUx-0005Ci-Q5
	for grub-devel@gnu.org; Thu, 26 Aug 2010 16:56:40 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OojUq-0002DH-Vd
	for grub-devel@gnu.org; Thu, 26 Aug 2010 16:56:35 -0400
Received: from mail-bw0-f41.google.com ([209.85.214.41]:64346)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OojUq-0002DA-NI
	for grub-devel@gnu.org; Thu, 26 Aug 2010 16:56:28 -0400
Received: by bwz6 with SMTP id 6so1825785bwz.0
	for <grub-devel@gnu.org>; Thu, 26 Aug 2010 13:56:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=lTw0rGl6CoM1V55iNaDk4qRaSZ0ickfSnwkk6fg4oKs=;
	b=WyV0ocgBmtL9a+MHZPvyMX0Va8u9sHYRuwec+1RwQR2V90CoAcNjv6M54zCeRjRJ2f
	MszMf6ZwLx3E0NX0kPDW1+LZMeVmRawJtJ73WPkAYOSScVs1OG2TO27GbZn9FfkcCV2R
	5SmQl3tBJrJ8E5aja+BLuZF7+qyI5nweRmLGs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=N2SiyWXy1T41Enm6r2Uubyf26LRpZ/ioMq5GGIYrkcTIkhNmrYp6Op4fCypPoGJQ6O
	6wIaEOzWkTqRpiIReRUKm03Sr+/cTYe+U2njbmFqXKZEI+Xx9IjdjQ8xkjLY7q/aHs+p
	NLy4NwGGbFVutPuXg9327xkqAmcvUnZzXN/x0=
Received: by 10.204.67.147 with SMTP id r19mr6518586bki.176.1282856187620;
	Thu, 26 Aug 2010 13:56:27 -0700 (PDT)
Received: from debian.bg45.phnet (gprs07.swisscom-mobile.ch [193.247.250.7])
	by mx.google.com with ESMTPS id bq20sm1979716bkb.16.2010.08.26.13.56.23
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Thu, 26 Aug 2010 13:56:26 -0700 (PDT)
Message-ID: <4C76D4F2.9030402@gmail.com>
Date: Thu, 26 Aug 2010 22:56:18 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.11) Gecko/20100805 Icedove/3.0.6
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <20100826201031.GA3774@xanatos>
In-Reply-To: <20100826201031.GA3774@xanatos>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig9D46E6D1386192ED1947638F"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: GRUB and USB questions
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 26 Aug 2010 20:56:41 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig9D46E6D1386192ED1947638F
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hello, Sarah. And welcome to our mailing list. Perhaps you remember me:
we met in Bordeaux and I asked about using xhci in polling mode. I
looked into spec since then and USBSTATUS register should be enough. I
promised to write to you about it but I had too many things to do lately.=

On 08/26/2010 10:10 PM, Sarah Sharp wrote:
> I have a couple of questions about how GRUB handles USB.  I'm a Linux
> kernel developer, not a GRUB developer, so please bare with me. :)
>
> I heard that GRUB does not support EHCI host controllers yet.  Is
> that still true?
There is one person who said he'll do EHCI. However we have heard
anything from him since then, perhaps he abandonded
>   If so, how does GRUB work on the newer Intel chipsets
> with rate matching hubs (EHCI host controllers without an integrated
> UHCI/OHCI companion controller)?
>  =20
Not well. We've received a bug report about those
> Does GRUB use the PS2 keyboard emulation that the BIOS provides during
> boot?  Or does it directly use the USB device through the UHCI or OHCI
> controller?
>  =20
Default is to use BIOS services. But it's possible:
 to switch to PS/2 emulation with:
terminal_input at_keyboard
or to direct usage of USB device by:
insmod uhci
(or ohci depending on the host controller)
Currently there is an issue with the way we implement it (using
GET_REPORT instead of polling interrupt pipe). I solved it in keylayouts
branch but it needs some cleanup
> How does GRUB handle booting off of a USB device?  Will it need to have=

> support for the host controller the device is under to work, or can it
> use some support from the BIOS instead?
>  =20
There are 3 different approaches:
- BIOS support. This is needed to load the GRUB from the USB device. If
it's present GRUB uses it unless otherwise instructed. Such support is
usually present on mobos with integrated controller. Unfortunately
quality of BIOS is too often well below any expectations. It often
ignores some devices altogether (e.g. often the case with cardreaders),
mishandles SMM and causes trouble at handaout or is hit by other bugs
(like having 128GiB limit on USB even if bigger SATA drives work fine on
same platform)
- Option ROM. Basically devices (e.g. PCI-express USB card) can add sort
of plugins to BIOS. Theoretically it allows to have same functionality
as standard BIOS support. In practice many BIOSes just don't load them
or have bugs which make such devices misbehave.
- GRUB native support. This allows GRUB to load kernels even from
devices otherwise unaccessible from BIOS or in cases when no
grub+coreboot or grub by itself is used as firmware. If the machine
isn't grub-firmware-one such support still doesn't allow GRUB itself to
be loaded from such BIOS-invisible disk but allows to load kernels from
it if grub itself is installed on main disk. Experience proved this
fonctionality to be useful.
Would it be possible for Intel to spare some resources for GRUB USB
support? It's something small in comparison with e.g. Linux USB support
(we have no threads, our performance requirements are softer and so on).
Our most-qualified coders are unfortunately busy. Also in case of xHCI I
doubt anyone of them has the hardware (I know it doesn't cost a lot, but
I have no appropriate available slots for it. My laptop is pretty
unexpandable)
> Thanks!
>
> Sarah Sharp
> Open Source Technology Center
> Intel Corp
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>  =20


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig9D46E6D1386192ED1947638F
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAkx21PkACgkQNak7dOguQgnB5QEAnJdT9ntAn59DsV92XUXSymBg
AjtqDwPFjJIbn2ZdrLUA/RB+rtaQJ5m2s51BFXLM8TBjoIo/1hqN2ho6AMkjANnM
=BxXL
-----END PGP SIGNATURE-----

--------------enig9D46E6D1386192ED1947638F--

