Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1W0QKs-0000jX-FV
	for mharc-grub-devel@gnu.org; Tue, 07 Jan 2014 01:40:22 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47016)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1W0QKg-0000hZ-T5
	for grub-devel@gnu.org; Tue, 07 Jan 2014 01:40:19 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1W0QKW-0003n7-93
	for grub-devel@gnu.org; Tue, 07 Jan 2014 01:40:10 -0500
Received: from mail-la0-x22d.google.com ([2a00:1450:4010:c03::22d]:58460)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1W0QKW-0003n2-0a
	for grub-devel@gnu.org; Tue, 07 Jan 2014 01:40:00 -0500
Received: by mail-la0-f45.google.com with SMTP id eh20so10554573lab.18
	for <grub-devel@gnu.org>; Mon, 06 Jan 2014 22:39:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:subject:from:to:date:in-reply-to:references:content-type
	:mime-version; bh=iwJKxHdbE+D+1pKl933TzEqWaov5OmmkiSlihRuN9xE=;
	b=luo18khvlM8I32k2PX1Nmd0JXb6l6QmwgNbyI5bMYJiqhHbR+ngoaJD8PX0AKKOs5u
	L5bNemgDGSRhlKJKlvYcyU3AoDjTTOc/yexe+Dw3gJUsLuddtJilaSgMuSruyJ0znBQI
	KG+lhyfcOEuLsoDnpM+xeRpN8t9dAMZGIMLmI6gxJL8mwcxS7/sm/cLksm5bt3q4ktIf
	s5aX0kdBMxnV5m/TbFlvwjYAY5rMy83Do8uGXymYUjwxo47HvAbogetJw+OqrPdDYuec
	zfjN2JAukTndgdqtqPZLMrlWguazAnDQIjJlieptrHcGmNSi46HTjNSNEDOTvg488h2B
	xy4g==
X-Received: by 10.112.155.198 with SMTP id vy6mr85676lbb.91.1389076798870;
	Mon, 06 Jan 2014 22:39:58 -0800 (PST)
Received: from [192.168.1.44] (ppp91-76-134-134.pppoe.mtu-net.ru.
	[91.76.134.134])
	by mx.google.com with ESMTPSA id a8sm56923322lae.5.2014.01.06.22.39.57
	for <grub-devel@gnu.org> (version=SSLv3 cipher=RC4-SHA bits=128/128);
	Mon, 06 Jan 2014 22:39:58 -0800 (PST)
Message-ID: <1389076795.918.204.camel@opensuse.site>
Subject: Re: [PATCH] fix name of default boot image on AArch64
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: grub-devel@gnu.org
Date: Tue, 07 Jan 2014 10:39:55 +0400
In-Reply-To: <52CAED08.9040007@gmail.com>
References: <1388566476-1312-1-git-send-email-arvidjaar@gmail.com>
	<20140106113425.GG29433@bivouac.eciton.net>
	<1389025771.918.202.camel@opensuse.site> <52CAED08.9040007@gmail.com>
Content-Type: multipart/signed; micalg="pgp-sha1";
	protocol="application/pgp-signature"; 
	boundary="=-p4HyN2oxNP/NA3WaP1ZI"
X-Mailer: Evolution 3.10.2 
Mime-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c03::22d
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 07 Jan 2014 06:40:19 -0000


--=-p4HyN2oxNP/NA3WaP1ZI
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D0=92 =D0=9F=D0=BD, 06/01/2014 =D0=B2 18:51 +0100, Vladimir '=CF=86-coder/=
phcoder' Serbinenko
=D0=BF=D0=B8=D1=88=D0=B5=D1=82:
> On 06.01.2014 17:29, Andrey Borzenkov wrote:
> > =D0=92 =D0=9F=D0=BD, 06/01/2014 =D0=B2 11:34 +0000, Leif Lindholm =D0=
=BF=D0=B8=D1=88=D0=B5=D1=82:
> >> On Wed, Jan 01, 2014 at 12:54:36PM +0400, Andrey Borzenkov wrote:
> >>> According to UEFI 2.4 specification, default boot file name on AArch6=
4
> >>> is BOOTAA64.EFI (3.4.1.1 Removable Media Boot Behavior).
> >>>
> >>> ---
> >>>  util/grub-install.c | 2 +-
> >>>  1 file changed, 1 insertion(+), 1 deletion(-)
> >>>
> >>> diff --git a/util/grub-install.c b/util/grub-install.c
> >>> index 8cfe0ea..d3b9db7 100644
> >>> --- a/util/grub-install.c
> >>> +++ b/util/grub-install.c
> >>> @@ -1091,7 +1091,7 @@ main (int argc, char *argv[])
> >>>  	      efi_file =3D "BOOTARM.EFI";
> >>>  	      break;
> >>>  	    case GRUB_INSTALL_PLATFORM_ARM64_EFI:
> >>> -	      efi_file =3D "BOOTAARCH64.EFI";
> >>> +	      efi_file =3D "BOOTAA64.EFI";
> >>>  	      break;
> >>>  	    default:
> >>>  	      grub_util_error ("%s", _("You've found a bug"));
> >>> --=20
> >>> tg: (668add2..) u/aarch64-default-boot (depends on: master)
> >>
> >> Oops - muscle memory override.
> >> My only excuse is that current Tianocore Bds for arm* is not conforman=
t
> >> to the removable media boot behaviour, so this could not currently be
> >> tested. Fixing this is on my to-do list for Q1.
> >> Could this be applied please?
> >>
> >=20
> > Should not grubarm64 be changed into grubaa64 as well, even to just fit
> > into 8+3 name? Having them consistent makes life easier. And now is jus=
t
> > the right point in time before name is set in stone.
> >=20
> Agreed. Could you do it?

Done.


--=-p4HyN2oxNP/NA3WaP1ZI
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part
Content-Transfer-Encoding: 7bit

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.22 (GNU/Linux)

iEYEABECAAYFAlLLoTwACgkQR6LMutpd94xzGwCgwgY+A9sbVt10PBsiNEzuQ0YA
VGUAoIBhpoFXOiOrvc8yq2/Z9UZYs+bE
=hoqe
-----END PGP SIGNATURE-----

--=-p4HyN2oxNP/NA3WaP1ZI--


