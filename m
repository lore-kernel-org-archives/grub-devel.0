Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ODGAO-0007fA-KC
	for mharc-grub-devel@gnu.org; Sat, 15 May 2010 08:08:28 -0400
Received: from [140.186.70.92] (port=36911 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ODGAL-0007eu-Jo
	for grub-devel@gnu.org; Sat, 15 May 2010 08:08:26 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1ODGAJ-0008Qa-Fd
	for grub-devel@gnu.org; Sat, 15 May 2010 08:08:25 -0400
Received: from mail-fx0-f41.google.com ([209.85.161.41]:42847)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1ODGAJ-0008QU-At
	for grub-devel@gnu.org; Sat, 15 May 2010 08:08:23 -0400
Received: by fxm20 with SMTP id 20so1665419fxm.0
	for <grub-devel@gnu.org>; Sat, 15 May 2010 05:08:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=Oux4ZZQkRz9+fruKRn4JokZwGtLPM1v/gggKuIkzH5A=;
	b=tqOWGau5lQZZuw6+vPztyhFlrgmufK+Rn4O2wd9aOD7iKI+QPFjLsF0HrdvVJ5GA88
	h5k2J9jG43WZ+dxlpJaIyIxmICzxoHPL7lwiolzy2HTp/y39vPmyeV+XZevQMu6UVI6Z
	OoYL053SMusyHKfJUwoK+GtJcw1+h16bwreFw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=gFT1G2801mp8rcGMZ9h+KPUr11inx64hci2C4Tyy+Y7fC4mV89mTFIG8UWgXmgKMem
	WLPRp+PPFg+M71K09S4ArHP6ELi1XYZ995j3GBULk0iU8nJjAvX2ahNUxqs671YKpcvr
	9Z4hJEJUrMxgnwT/zxD291aiSK0QoACC+17yA=
Received: by 10.102.165.3 with SMTP id n3mr1694270mue.21.1273925301180;
	Sat, 15 May 2010 05:08:21 -0700 (PDT)
Received: from debian.bg45.phnet ([81.62.151.183])
	by mx.google.com with ESMTPS id j9sm13939607mue.17.2010.05.15.05.08.17
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sat, 15 May 2010 05:08:20 -0700 (PDT)
Message-ID: <4BEE8E91.2030809@gmail.com>
Date: Sat, 15 May 2010 14:07:45 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <AANLkTilXGzpim5IoA4zEsVH9BkTXw9ABllDOARPn5DAh@mail.gmail.com>
In-Reply-To: <AANLkTilXGzpim5IoA4zEsVH9BkTXw9ABllDOARPn5DAh@mail.gmail.com>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigB832DC24886493F43CC2F2AD"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: grub2 back to lilo ?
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
X-List-Received-Date: Sat, 15 May 2010 12:08:26 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigB832DC24886493F43CC2F2AD
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

bc w wrote:
> Hi
>
>      I think the problem proposed by this article is very important.
>
>     The article URL is
> http://www.linuxplanet.com/linuxplanet/tutorials/7004/1/
>                              =20
> http://www.linuxplanet.com/linuxplanet/tutorials/7004/2/
>
>
First of all this list is plain text only. No HTML.
Secondly if you don't like grub.cfg autogeneration you can simply remove
grub-mkconfig and edit grub.cfg manually as much as you want or rather
every time you need it, or rather every time you have any autodetectable
changes.
grub-mkconfig is just a convenience tool meant to have uniform grub.cfg
handling across distributions. But any distribution or user may choose
either to use it or not.
Old way of modifying menu.lst is unsuitable due to grub2 having much
more flexible syntax.
I consider current default way sane and it takes better argument than "I
feel comfortable with XYZ" to change. But it's only a default, feel free
to change on your computer
>     It said
>
> "In the distant past, Linux used a boot loader called lilo. Lilo was a
> pain, because whenever you changed anything, like adding a new kernel,
> you had to reboot into the distro where you originally installed lilo
> to update your disk's boot partition. You couldn't run lilo from
> anywhere else because of version incompatibilities. If you forgot
> which distro was the one allowed to run lilo, you were in trouble.
>
> In 2001, grub changed that -- you could make a small shared partition
> for /boot and update it from anywhere. Huge improvement!
>
> Now, 9 years later, we have grub2 -- and we're back to the bad old
> days of lilo."
>
> "Instead, you're supposed to edit files inside //etc/grub.d/, plus
> another file, //etc/default/grub/. That's all very well ... except
> that those directories aren't accessible to other distros. If you've
> set up grub on your Ubuntu 9.10 partition but you're currently running
> 10.04, or Fedora or Gentoo, what happens if you need to add a new
> grub2 entry? Apparently you're supposed to reboot back to Ubuntu 9.10,
> and lord help you if you forget and accidentally run update-grub from
> some other system. Ouch! Is this a case of "Those who don't remember
> the past are doomed to repeat it?""
>
>
> How can we solve this problem?
>
> -----------------------------------------------------------------------=
-
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>  =20


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigB832DC24886493F43CC2F2AD
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAkvujpgACgkQNak7dOguQgk63gD/cSR8fjszCCCsueF3vDG1/FbJ
4y57vGhEDPSIzG0Cm3EA/1cjadD9FdhVEfPWMd+ITYbiIHD256zHBacj9b/jop0f
=yUXe
-----END PGP SIGNATURE-----

--------------enigB832DC24886493F43CC2F2AD--

