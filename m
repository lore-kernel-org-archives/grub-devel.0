Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N94sJ-0005xK-EG
	for mharc-grub-devel@gnu.org; Fri, 13 Nov 2009 17:44:15 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N94sH-0005x7-Ct
	for grub-devel@gnu.org; Fri, 13 Nov 2009 17:44:13 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N94sC-0005wc-3Y
	for grub-devel@gnu.org; Fri, 13 Nov 2009 17:44:12 -0500
Received: from [199.232.76.173] (port=41435 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N94sB-0005wZ-UN
	for grub-devel@gnu.org; Fri, 13 Nov 2009 17:44:07 -0500
Received: from mail-bw0-f215.google.com ([209.85.218.215]:39393)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1N94sA-0004eF-LD
	for grub-devel@gnu.org; Fri, 13 Nov 2009 17:44:06 -0500
Received: by bwz7 with SMTP id 7so4008741bwz.26
	for <grub-devel@gnu.org>; Fri, 13 Nov 2009 14:44:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=TUC1qOYXLqFcvzOuxaAcEshSRe6TBBfP8PHLTC6dtOU=;
	b=Ynoy9Y+9pNfvzmpPpFbmhT+mgxi/1pT3Ip85MExdOYPWmFUvP2GoREbttCNC47D5/N
	UNJ1Z2ltSGztqcyipMK3JvUrJvjIw8Wbm98GlesHSuC2UIv9AqSrg3NKsSsLM+V6rohO
	z1LoW6UrygrlT3fybECoT/6ZdVYyRVzh84Rx8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=RI8RuZ7HWNhQs/OrYCjvrBcTULY5TwPl3heKVxJeEYx2WpFNUqnHDS7/hptHTTDZxA
	IzON66Kl6WjM66nybJ7YWY1BbRGY4r47p63B9T5OJ0jKNy2jOd+B0ZoW78sQTcvGvLeo
	u+U3akURczHdKllt9nrEcDXOwJFdtVbJVTfQs=
Received: by 10.213.24.22 with SMTP id t22mr3339456ebb.27.1258152245476;
	Fri, 13 Nov 2009 14:44:05 -0800 (PST)
Received: from debian.bg45.phnet (125-69.1-85.cust.bluewin.ch [85.1.69.125])
	by mx.google.com with ESMTPS id 10sm2073827eyd.7.2009.11.13.14.44.03
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Fri, 13 Nov 2009 14:44:03 -0800 (PST)
Message-ID: <4AFDE128.6050408@gmail.com>
Date: Fri, 13 Nov 2009 23:43:52 +0100
From: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <d019d53c0911102000ycbd0100ncdb495b1bccf650c@mail.gmail.com>	<d019d53c0911120816x5f8e89cap915f262c4a30252f@mail.gmail.com>
	<1258058194.4779.6.camel@fz.local>
In-Reply-To: <1258058194.4779.6.camel@fz.local>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig6E0295E04ED6E5374584BBDE"
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Re: Bug in read_handler_list (autoloading) ???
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
X-List-Received-Date: Fri, 13 Nov 2009 22:44:14 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig6E0295E04ED6E5374584BBDE
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Felix Zielcke wrote:
> Am Donnerstag, den 12.11.2009, 21:46 +0530 schrieb BVK:
>  =20
>> Valgrind log is attached. It also reported invalid free for the same p=
lace.
>>
>> BTW, valgrind is run as
>>
>>     sudo valgrind -v --log-file=3D/tmp/valgrind.log ./grub-emu
>>    =20
>
> Here's a grub-emu tested patch to fix this
>
>
>  =20
Why are all handlers are removed on normal.mod unload? If user e.g.
relies on special terminal he may lose terminal completely. I would say
it's better not to touch already loaded modules. I temporarily unmerged
it from experimental. We can remerge it once issues are fixed
>  =20
> -----------------------------------------------------------------------=
-
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel


--=20
Regards
Vladimir 'phcoder' Serbinenko



--------------enig6E0295E04ED6E5374584BBDE
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAkr94TIACgkQNak7dOguQgn3jAEAwZNMLILCN9nDYuFvKRY+x2/F
z1qf+/zZ7vvqVkSpyscA/iIR4zEdCtkcpWrx4bJ68kcUZpOSGLkw52VC/jbKjHu/
=zjPr
-----END PGP SIGNATURE-----

--------------enig6E0295E04ED6E5374584BBDE--


