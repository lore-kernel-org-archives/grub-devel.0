Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NQJ9n-0007eK-Ml
	for mharc-grub-devel@gnu.org; Thu, 31 Dec 2009 06:25:31 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NQJ9l-0007e8-Tc
	for grub-devel@gnu.org; Thu, 31 Dec 2009 06:25:29 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NQJ9g-0007dB-Qq
	for grub-devel@gnu.org; Thu, 31 Dec 2009 06:25:29 -0500
Received: from [199.232.76.173] (port=46070 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NQJ9g-0007ct-LC
	for grub-devel@gnu.org; Thu, 31 Dec 2009 06:25:24 -0500
Received: from mail-bw0-f215.google.com ([209.85.218.215]:58028)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1NQJ9g-0001uX-65
	for grub-devel@gnu.org; Thu, 31 Dec 2009 06:25:24 -0500
Received: by bwz7 with SMTP id 7so8799260bwz.26
	for <grub-devel@gnu.org>; Thu, 31 Dec 2009 03:25:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=hD5KJOSpGYbv1VAkonJcPMEssvZwtdZbwZaD43actnM=;
	b=Ip4nmvZUpWQCnXvBgrYTJ8HWqaCoT72y7XHsyECXzfTr7G+LfBB0jrPcDD4T5GDG4s
	H85ZRk+ZthUX4iHXc12v5viWC9yxXT7RLvQyRotE1WR8ty9zh71RJ2nK6eWPIO/aogze
	6fgsDQMQIYztEDb8z6l7A+SpSxqlfgkTP1EgM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=UvmZ6wH8Aazhg426VCbpWfrbD0ZE8qhFg4Pcp4DtJmP+2+l332ZJHmsGhpEcT84UVn
	Ik+ygI9RNw9qrtmWAy2Jswa6oLRW8xcDy+dqNkrImlvOaZmL57p2k7guzU4rKHlexcSC
	l6QSKnlsAhM/MPI7oS+3qiF7Qfc0L3TqsdhuU=
Received: by 10.204.156.203 with SMTP id y11mr6612774bkw.200.1262258722482;
	Thu, 31 Dec 2009 03:25:22 -0800 (PST)
Received: from debian.bg45.phnet (198-65.0-85.cust.bluewin.ch [85.0.65.198])
	by mx.google.com with ESMTPS id 14sm4120234bwz.1.2009.12.31.03.25.20
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Thu, 31 Dec 2009 03:25:20 -0800 (PST)
Message-ID: <4B3C8A19.90603@gmail.com>
Date: Thu, 31 Dec 2009 12:25:13 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <4B157A71.5060402@gmail.com>
	<4B15A877.1080604@gmail.com>	<4B171489.4050009@gmail.com>
	<4B17A304.5000204@gmail.com>	<ea1996ba0912282027t6e7aef96q8d4d00ebd58b9417@mail.gmail.com>	<4B398DD5.3070804@gmail.com>	<ea1996ba0912282127l17bc365di41958c22750d250@mail.gmail.com>	<4B3B9BD4.3090800@gmail.com>	<ea1996ba0912301535o358544bbq81f8982fe6a2a6f8@mail.gmail.com>	<4B3BE74F.1090403@gmail.com>
	<ea1996ba0912301630rd53524fu9c13ae52d1d5cb5d@mail.gmail.com>
In-Reply-To: <ea1996ba0912301630rd53524fu9c13ae52d1d5cb5d@mail.gmail.com>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig78307CEB79FAE27DC7D38670"
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: grub.info
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 31 Dec 2009 11:25:30 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig78307CEB79FAE27DC7D38670
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Bruce O. Benson wrote:
>
> 2009/12/30 Bruce Dubbs <bruce.dubbs@gmail.com
> <mailto:bruce.dubbs@gmail.com>>
>
>     Bruce O. Benson wrote:
>
>         If the brz repo guys want to use another manual, then perhaps
>         the wiki page
>         could be moved to "QuickStart" or something fitting.
>
>
>     Ideally, the wiki 'Manual' page and the info document would track
>     each other.  I don't know how copyright issues would be handled
>     though.
>
>
> The promised actions are complete now.  The wiki manual page is called
> "GRUB 2 Manual", only to distinguish it and let it be a place to
> accumulate contributions.  It's not intended to make that the official
> page.  It can still be moved to another wiki page anytime if necessary.=

>
> All contributors can safely, legally add/merge/move stuff there if
> desired, delete anything/everything I wrote, add attributions I could
> not find, etc.
>
It's not how it works. For the documentation to be accepted to GNU
project contributors have to sign legal papers.
Now I'm going to comment on value of manual:
"Installation via Package Management" is distribution-specific so it's
inappropriate for upstream manual
"Building / Installation from Source" is a part of INSTALL and we
already have this
"Utilities" - description of tools is inappropriate. User doesn't care
if it's ELF or text file but how to use them.
"Pre-Boot" - is wrong. MBR doesn't point anywhere it's executable code.
"grub-rescue" part is wrong too
"Lua shell" is part of grub-extras, not grub itself.
In whole the manual is vague, contains inappropriate or inexact informati=
on.
If we merge any part of this manual into bzr we would need to proofread
every patch
> Enjoy,
> Bruce.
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



--------------enig78307CEB79FAE27DC7D38670
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAks8ih4ACgkQNak7dOguQgnaCgEAgLl8HNzw5bS1ZZH03PT7Jozv
2zJRfNu1zq8f6lKBPLQBALiBlVIFNWnddADw04bWv01GwWeT7bFpLAcaMspikrdj
=rFFI
-----END PGP SIGNATURE-----

--------------enig78307CEB79FAE27DC7D38670--


