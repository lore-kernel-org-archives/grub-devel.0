Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PeR8H-0003jG-N0
	for mharc-grub-devel@gnu.org; Sun, 16 Jan 2011 06:50:53 -0500
Received: from [140.186.70.92] (port=48460 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PeR8E-0003hj-Bw
	for grub-devel@gnu.org; Sun, 16 Jan 2011 06:50:52 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1PeR8D-000751-6c
	for grub-devel@gnu.org; Sun, 16 Jan 2011 06:50:50 -0500
Received: from mail-ww0-f49.google.com ([74.125.82.49]:42284)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1PeR8D-00074n-0s
	for grub-devel@gnu.org; Sun, 16 Jan 2011 06:50:49 -0500
Received: by wwb17 with SMTP id 17so4328234wwb.30
	for <grub-devel@gnu.org>; Sun, 16 Jan 2011 03:50:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=Otpb4QC/bKsdskwvsloRNS4ql04/Z/4Yho+KFTs1rF4=;
	b=BWbt30xvzIfL6u9ohKpRM6InFh43hRqgnzyZqKVnmhLsYdxfIgpjIYWnuEg3VctN48
	ChJ9FdDL00sU4+JXv2oPwzDi5glUX41nRrMjD9LbCPN2XV6LNbPcimVh1rKcmObW1wVT
	5HfamZbEQ9LH4/eBoVWszIvmsjXqQhzXOn9tY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=Nch0rGCzkeiOJpx38+mNs6AzL7XtocW64GmmwCn+RVdjFRynNwN7xGSf999+UcFSio
	40jYyQfsTS4ezvGmqx6SYdN2u2l9+fcsPEehieNaqZPf6eXYsIWf5FaAGUx3RMPOvz43
	U/Hqt72h3+ZsOEWQk5UvL/n9R8bYT0B/qhQ8Y=
Received: by 10.216.22.131 with SMTP id t3mr2324513wet.2.1295178648023;
	Sun, 16 Jan 2011 03:50:48 -0800 (PST)
Received: from debian.x201.phnet (74-230.203-62.cust.bluewin.ch
	[62.203.230.74])
	by mx.google.com with ESMTPS id f52sm1741767wes.11.2011.01.16.03.50.43
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sun, 16 Jan 2011 03:50:46 -0800 (PST)
Message-ID: <4D32DB86.4000908@gmail.com>
Date: Sun, 16 Jan 2011 12:50:30 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.16) Gecko/20101226 Icedove/3.0.11
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <AANLkTik2ggAQF0RFkD=K1BdAODuGe2qwt3b+WZ-s23qq@mail.gmail.com>
	<AANLkTinntN25yMQcNWsmR+eksnJV6S7NfR3=mkE-8Hd5@mail.gmail.com>
In-Reply-To: <AANLkTinntN25yMQcNWsmR+eksnJV6S7NfR3=mkE-8Hd5@mail.gmail.com>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig6AFE1F9FB82A07052CCD5CDA"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Bugs in GfxMenu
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
X-List-Received-Date: Sun, 16 Jan 2011 11:50:52 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig6AFE1F9FB82A07052CCD5CDA
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 01/14/2011 02:02 AM, Matt Sturgeon wrote:
> Another major bug is that GRUB does not load fonts used by themes autom=
atically.
>
> update-grub or grub-mkconfig should parse the theme configuration file
> (usually theme.txt) referanced by /etc/default/grub and load fonts in
> the directory (and sub-directories) of the theme file.
> Or, better still, fonts could be installed to /usr/share/grub/fonts,
> /boot/grub/fonts or /boot/grub/fonts (depending on the directory
> choosen by GRUB developers, not theme developers/users) and use that
> as a standard directory to store fonts for autoload if called by the
> choosen theme during the process of running update-grub or
> grub-mkconfig.
>
>  =20
All fonts in theme directory (the directory containing theme.txt file)
are loaded as long as they have pf2 extension.
> Therefore, there is no neccisessity to place scripts into /etc/grub.d/
> just to have GRUB include fonts.
>
> On 14 January 2011 00:54, Matt Sturgeon <mttza1@gmail.com> wrote:
>  =20
>> Hi, as demonstrated by the attatched screenshots, the following key
>> undesireble behaviour is beeing displayed by gfxmenu in GRUB 1.99:
>>
>> * No icons are beeing printed for Ubuntu (probobly all Operating Syste=
ms)
>> * The selected pixmap is beeing drawn at a larger scale than the Boot =
Menu.
>> * The boxes with pixmaps (Selected, Boot Menu and Terminal) should
>> draw all content within the '_c.png' pixmap, as this is the center or
>> "content" area or the pixmap - this is mainly noticed in the terminal,=

>> as the contend is printed OVER the north ('_n.png') pixmap.
>> *  The Terminal prints a black background, even though the '_c.png' is=

>> designed to be used as the content-background.
>>
>> Thanks for the good work.
>>
>>    =20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>  =20


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig6AFE1F9FB82A07052CCD5CDA
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk0y24YACgkQNak7dOguQgnrtgD/X2uDlNkLkFv41a2TvNghYVaK
FnJ5VYHTvJoGRaABBOEA/RteiTC9Zgvz7W9oY1JRqqQDFiAUHUyE+m0jUDGQSF7y
=Fglu
-----END PGP SIGNATURE-----

--------------enig6AFE1F9FB82A07052CCD5CDA--

