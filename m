Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N92f6-0001Cf-Rd
	for mharc-grub-devel@gnu.org; Fri, 13 Nov 2009 15:22:28 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N92f5-0001Bk-UJ
	for grub-devel@gnu.org; Fri, 13 Nov 2009 15:22:27 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N92f1-00016a-Qu
	for grub-devel@gnu.org; Fri, 13 Nov 2009 15:22:27 -0500
Received: from [199.232.76.173] (port=59403 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N92f1-00016I-KV
	for grub-devel@gnu.org; Fri, 13 Nov 2009 15:22:23 -0500
Received: from gv-out-0910.google.com ([216.239.58.191]:38093)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1N92f1-0008Te-7d
	for grub-devel@gnu.org; Fri, 13 Nov 2009 15:22:23 -0500
Received: by gv-out-0910.google.com with SMTP id c6so584076gvd.17
	for <grub-devel@gnu.org>; Fri, 13 Nov 2009 12:22:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=cXaCDipck+A2WDAr58SHn9sMOSU/6tfGpKvxUGi60Pw=;
	b=EeetQmfeXjaM3wI9N7TgJ2mfcj0XTKls79ebMdO3lJBHl1eqL/PZeGZCCIm9IzKaZm
	nE0BOMQC1DT/+mQAh0q707le+hDL4PZsO6r8AG5WQSJByZbyqXSqaZQKVp9pWNweA+Zt
	HwkwZjDV6v1E3DfWoC+G77F1BhnOh6IoU51pY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=aIs7A3i3hGuNTHjlm8aJZhInL6xNqnUflR4QQPZn1ggLLEtv9crr3X2EulFypUBUs4
	Q2P3YrIdhCBOC/EFv3j0PKsXJn36o3E7kECGgzWQpGwhOy2V3FwDKvEJz0QudnGiPXTi
	C4Yx+4PFbkc2oJyQPULQKMsQKuNXhwC8d/9Wk=
Received: by 10.213.99.212 with SMTP id v20mr3256892ebn.87.1258143742091;
	Fri, 13 Nov 2009 12:22:22 -0800 (PST)
Received: from debian.bg45.phnet (gprs37.swisscom-mobile.ch [193.247.250.37])
	by mx.google.com with ESMTPS id 23sm2020254eya.28.2009.11.13.12.22.20
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Fri, 13 Nov 2009 12:22:21 -0800 (PST)
Message-ID: <4AFDBFEB.6060702@gmail.com>
Date: Fri, 13 Nov 2009 21:22:03 +0100
From: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <e763acc10911101938h131a1a0p7e4a9714e6d8d511@mail.gmail.com>	<20091112103856.GA27359@thorin>	<e763acc10911130008u42bf8c08wb39a5967af34e4ee@mail.gmail.com>	<4AFD48DA.2050903@gmail.com>	<e763acc10911130734vdf74ce3l2f604ce35e8b842a@mail.gmail.com>	<ca0f59980911131012i139fd72bs11fc15a6fc261683@mail.gmail.com>	<20091113190629.GA7123@thorin>
	<ca0f59980911131134x4ff1d1a4qb625d8431afc428c@mail.gmail.com>
In-Reply-To: <ca0f59980911131134x4ff1d1a4qb625d8431afc428c@mail.gmail.com>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig2E935F9F7B83DF6AA4353271"
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Roadmap for LUA support in GRUB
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
X-List-Received-Date: Fri, 13 Nov 2009 20:22:28 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig2E935F9F7B83DF6AA4353271
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Bean wrote:
> On Sat, Nov 14, 2009 at 3:06 AM, Robert Millan <rmh@aybabtu.com> wrote:=

>  =20
>> On Sat, Nov 14, 2009 at 02:12:38AM +0800, Bean wrote:
>>    =20
>>> But no worry, I've created a fork project BURG that contains some
>>> brand-new features, the LUA engine will be added back soon.
>>>      =20
>> Does that make it any easier than maintaining LUA in grub-extras?
>>
>> When moving it there, I made it clear [1] that anyone who wishes to wo=
rk
>> on LUA is welcome to use the grub-extras repository for that purpose [=
1].
>>
>> I expected a reply from you, but there was none.
>>
>> [1] http://lists.gnu.org/archive/html/grub-devel/2009-09/msg00424.html=

>>    =20
>
> Hi,
>
> As I see it, one problem of grub-extra is that it can't be compiled
> separately, so user have to setup an environment to build it, which is
> not straightforward.=20
Then propose a better system. I don't find any problem with setting
GRUB_CONTRIB
> And as they have two revision system, this make
> it difficult to track previous bug. For example, it's hard to tell
> which revision of grub-extra can compile with which main stream
> revision.=20
It's always latest-to-latest. And it's how it's done in Debian.
> And it's also the question of confidence, I don't see anyone
> claim responsibility for grub-extra, it' more like a garbage dump to
> me. It's hard to convince others to send patches on something that's
> not actively maintained.
>  =20
The same code wouldn't have recieved more attention if it was in the
mainline.
You can pretty much say nobody looks into hello/hello.c but is it a
reason to tell it garbage.
I personally handle grub-extras the same way as GRUB2
Actually the same people that take care of mainline also take care of
grub-extras. I also have two new things on the queue for grub-extras:
LUKS and gPXE import.


--=20
Regards
Vladimir 'phcoder' Serbinenko



--------------enig2E935F9F7B83DF6AA4353271
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAkr9v/gACgkQNak7dOguQgnvbwEAtcJsxmbQGFR5Te37T8Ytvvjc
LtOikuHOkQuNn/JJIxgBAI+wcBupvcEacvtxussbWURDlQYIv5isCl3DkZP3E34+
=JEog
-----END PGP SIGNATURE-----

--------------enig2E935F9F7B83DF6AA4353271--


