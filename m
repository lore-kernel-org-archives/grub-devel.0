Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NXMl5-0004og-OT
	for mharc-grub-devel@gnu.org; Tue, 19 Jan 2010 17:41:11 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NXMl4-0004nw-11
	for grub-devel@gnu.org; Tue, 19 Jan 2010 17:41:10 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NXMkz-0004lz-8g
	for grub-devel@gnu.org; Tue, 19 Jan 2010 17:41:09 -0500
Received: from [199.232.76.173] (port=58902 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NXMkz-0004ls-4Y
	for grub-devel@gnu.org; Tue, 19 Jan 2010 17:41:05 -0500
Received: from mail-fx0-f215.google.com ([209.85.220.215]:43167)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1NXMky-0004yC-RG
	for grub-devel@gnu.org; Tue, 19 Jan 2010 17:41:05 -0500
Received: by fxm7 with SMTP id 7so125298fxm.8
	for <grub-devel@gnu.org>; Tue, 19 Jan 2010 14:41:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=wVegWHqReMwXFh3KpnT60CNmbRvErECIj9gdzXW4Zwk=;
	b=UfR4iGcn0LUZPanlLtHvTIY5I9qhcx03sgFcltDdZaPa/GdIEB8vbCn/ym+lMlMXaE
	tMbELvuqKEruWqRb2RUt9IeFKnacohzLUmagZxw60Gj50CYUqDl6ND6Os4FHiL1v9AnX
	+vve+Js8lnczIyuS0bfE/gSj7hPOVnNu2ZqL0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=ABzVnuOa4I13aggtK2w7I6GVnObKM9PrXJKmQP9R57/AS+SGzdPSiMaobbOl+7w9Uw
	DI5YJMWyHtgcjQuVOBOSPyL/uvaHlY9YQbsuY5NRrQTfDxK2WlVJWGu5oIYWUMluBY1I
	JkxPO70y6hD6FWqJMMH+cGkrVStQajjnqLTfU=
Received: by 10.86.22.6 with SMTP id 6mr10624973fgv.69.1263940863166;
	Tue, 19 Jan 2010 14:41:03 -0800 (PST)
Received: from debian.bg45.phnet ([81.62.94.201])
	by mx.google.com with ESMTPS id l19sm14583754fgb.13.2010.01.19.14.41.01
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Tue, 19 Jan 2010 14:41:01 -0800 (PST)
Message-ID: <4B5634F4.3000209@gmail.com>
Date: Tue, 19 Jan 2010 23:40:52 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <131780341001050857t6794b2a5o18be810f5bc30d11@mail.gmail.com>	<131780341001050915g6025cca3m60b433d168c8b3bc@mail.gmail.com>	<131780341001110917i110752f5s9327165d2f38aa9a@mail.gmail.com>	<131780341001190437h6389172cs66cc2cbf4d86ec06@mail.gmail.com>
	<20100119223408.GC8599@thorin>
In-Reply-To: <20100119223408.GC8599@thorin>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigA6665A7DB8CAF8C35EAD0543"
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: EFI boot problem with MBP 5,4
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
X-List-Received-Date: Tue, 19 Jan 2010 22:41:10 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigA6665A7DB8CAF8C35EAD0543
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Robert Millan wrote:
> On Tue, Jan 19, 2010 at 12:37:57PM +0000, Daire Byrne wrote:
>  =20
>> Is this just a kernel bug that I should report or can grub work around=

>> this? It seems to be a unique incomparability with the EFI firmware in=

>> the latest MBP because grub-efi can boot kernels with this patch on
>> earlier macbooks (e.g. MBP4,1).
>>    =20
>
> Given this note in commit log:
>
>  =20
>>     [...]  This is somewhat hacky, but it
>>     appears to be the only way to do this that does not break some som=
e
>>     set of existing bootloaders.
>>    =20
>
> I think you should report it to them.
>
>  =20
I would be ok with adjusting bootloader but I want a clean doc on it.
This commit vaguely mentions some fields. But I haven't looked into new
boot protocol docs


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigA6665A7DB8CAF8C35EAD0543
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAktWNPwACgkQNak7dOguQgn1iwD+NXgNqpqQvdIo0GAE3mrrj4uN
mG2azbZCKPe0abpdq64A/jexeTbg2kRz5Lcf9zPzvpnD69wModpcKfAlhOuW8peh
=//d4
-----END PGP SIGNATURE-----

--------------enigA6665A7DB8CAF8C35EAD0543--


