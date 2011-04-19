Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QC4Ld-0000LC-IT
	for mharc-grub-devel@gnu.org; Tue, 19 Apr 2011 02:23:41 -0400
Received: from eggs.gnu.org ([140.186.70.92]:42570)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QC4Lb-0000Kj-TX
	for grub-devel@gnu.org; Tue, 19 Apr 2011 02:23:40 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QC4La-0002Xb-OK
	for grub-devel@gnu.org; Tue, 19 Apr 2011 02:23:39 -0400
Received: from mail-ww0-f41.google.com ([74.125.82.41]:34394)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QC4La-0002XX-Iw
	for grub-devel@gnu.org; Tue, 19 Apr 2011 02:23:38 -0400
Received: by wwi18 with SMTP id 18so2576006wwi.0
	for <grub-devel@gnu.org>; Mon, 18 Apr 2011 23:23:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=L3OKh8863vpewou0kOmVIMQ+O9ZbQdUSjWAk0X5Fvbo=;
	b=gCXS7i+3AB0D+c31LC5o3TmSqudg8u9dVIfN84KejbarNsu5II/99GGCW/FVaU0iKO
	HOGWjoB7/rFqH3y8M4yKp1J+myTwHjtA+4VIlCSm6vVzgdzRmuIinuqt45epV+06VNeP
	4UqSn7rP627A5xUZ+hF7SoRrHqqgpsWG3uKd4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=WVYqu1Pj0ywNC7bET7S5ScjMF0V2bghUgErak1oNEmJBbqRU1JCxtNyusk93FLknYE
	nf/zuI2Dlv3ejbaRQdtCNfdC7N2ic0SGi0lO5ezNv5TpCgnZOWguEhysjpyloYAasdLJ
	YczSZ3ALW3mwmhrPBkyn77ne+qRHuvGyCbq80=
Received: by 10.227.172.7 with SMTP id j7mr1198673wbz.60.1303194216084;
	Mon, 18 Apr 2011 23:23:36 -0700 (PDT)
Received: from debian.x201.phnet (gprs51.swisscom-mobile.ch [193.247.250.51])
	by mx.google.com with ESMTPS id
	o23sm3671474wbc.44.2011.04.18.23.23.33
	(version=TLSv1/SSLv3 cipher=OTHER);
	Mon, 18 Apr 2011 23:23:34 -0700 (PDT)
Message-ID: <4DAD2A5D.1030102@gmail.com>
Date: Tue, 19 Apr 2011 08:23:25 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.15) Gecko/20110402 Iceowl/1.0b2 Icedove/3.1.9
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: How can write the menu grub on the right in arabic language?
References: <BANLkTimU75SyjFU_FaWE4iVO0Wn3HnbbJQ@mail.gmail.com>
In-Reply-To: <BANLkTimU75SyjFU_FaWE4iVO0Wn3HnbbJQ@mail.gmail.com>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig117BEEFC1794CBDB98AF3CE1"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.41
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 19 Apr 2011 06:23:40 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig117BEEFC1794CBDB98AF3CE1
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 19.04.2011 07:59, Elham Rastgoo wrote:
>
> > >  When I write the menu grub in arabic language and move title to  t=
he
> > > right
> > >    in grub.cfg , it just stays on  the left :(
> > >    Whereas I can move english title to the left or right !!!
> > >    why??
> Easy: you put the spaces before, so they are rendered to the *right* of=

> the text, not to the left.
> as for the theme, I'll retest it. Have you tried with apebox theme?
> yes, I have tried apebox theme, it doesn't work too,
> I undrestand grub cann't load boot_menu tag, when I remove that from
> theme, other tag load correctly!!
> why?=20
>
Please don't use HTML mail and use the quotation marks ">". Also don't
excessively use exclamation marks. It makes your messages unreadable.
Does the problem happen with unmodified theme.txt:
4f4a7f29cab5da71305eb40a1e72e946  /boot/grub/themes/winter/theme.txt
Did you paste your grub.cfg completely? Doesn't look so. Could you
attach rather than paste?
> --=20
> Best Regards
> E.R
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig117BEEFC1794CBDB98AF3CE1
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk2tKl0ACgkQNak7dOguQgkmbAD/a2hxEFv958DGUsbWPuEL1Bei
eQ3QK+1Hr1eE/XVN0A8A/REzNgftE5Uvym+kQ1Pvn7AB7gXABEF2YQMglm1vLw3P
=LTy1
-----END PGP SIGNATURE-----

--------------enig117BEEFC1794CBDB98AF3CE1--

