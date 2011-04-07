Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q7tMS-0006zs-R9
	for mharc-grub-devel@gnu.org; Thu, 07 Apr 2011 13:51:16 -0400
Received: from [140.186.70.92] (port=50875 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q7tMP-0006wq-Bv
	for grub-devel@gnu.org; Thu, 07 Apr 2011 13:51:15 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Q7tMN-0002rF-VP
	for grub-devel@gnu.org; Thu, 07 Apr 2011 13:51:13 -0400
Received: from mail-bw0-f41.google.com ([209.85.214.41]:38915)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Q7tMN-0002rA-Pc
	for grub-devel@gnu.org; Thu, 07 Apr 2011 13:51:11 -0400
Received: by bwz17 with SMTP id 17so2579889bwz.0
	for <grub-devel@gnu.org>; Thu, 07 Apr 2011 10:51:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:cc:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=9id2XYlDPQEas3Ux0tvOOLxJpvMbOzj+61jO+lidOaE=;
	b=SjCIHoL1YZz+hZd/qkhgSmI3NbC5zbBcDFivPBG/uvj5JJJ4q1R8y36VuIloSKcl8g
	Uk5fbonI/0oi9RepJasYRFQo59LRSAqk2w36Zst4yd0hDg4IEN+z/JaAD9auLf5pem/Z
	y1WxtYNm4pn4v6JXGu9TsqV4SRD4trX4oDAzA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	b=QXHlzuGDXOPjTfAb2luKBt51WlIRwAbzTaRFL5uZSFYWGdbmB1B+9f3uCGosi9Xlck
	tAVC4GgLztNq09UQCeLLpXf51zDbUeQ0dgRr6YdPta6i9ddB1ai7ozjc1Goc/MYlMLTX
	c95NH2z25uWiBh2xAwOGmQBrjZM7HmL3ckdbY=
Received: by 10.204.141.17 with SMTP id k17mr1091759bku.41.1302198670837;
	Thu, 07 Apr 2011 10:51:10 -0700 (PDT)
Received: from debian.x201.phnet (gprs59.swisscom-mobile.ch [193.247.250.59])
	by mx.google.com with ESMTPS id t1sm1206620bkx.19.2011.04.07.10.51.08
	(version=TLSv1/SSLv3 cipher=OTHER);
	Thu, 07 Apr 2011 10:51:09 -0700 (PDT)
Message-ID: <4D9DF982.3010505@gmail.com>
Date: Thu, 07 Apr 2011 19:50:58 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.15) Gecko/20110402 Iceowl/1.0b2 Icedove/3.1.9
MIME-Version: 1.0
To: Goswin von Brederlow <goswin-v-b@web.de>
References: <87r59efek1.fsf@frosties.localnet>
	<4D9DB463.20903@gmail.com>	<87y63mnmja.fsf@frosties.localnet>
	<4D9DD0CD.5040904@gmail.com> <87y63motm0.fsf@frosties.localnet>
In-Reply-To: <87y63motm0.fsf@frosties.localnet>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigBC15ACE2CD4412ACA023A0AB"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.214.41
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Would a cleanup+extending of docs/multiboot.h be acceptable?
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
X-List-Received-Date: Thu, 07 Apr 2011 17:51:15 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigBC15ACE2CD4412ACA023A0AB
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 07.04.2011 19:32, Goswin von Brederlow wrote:
> I see that you have added 32bit MIPS support. No 64bit x86_64 support
> though. So my trampoline + 64bit kernel stuff would still be interestin=
g
> to people.
We already have the needed infrastructure to load in 64-bit mode. Have a
look at loader/i386/bsd.c. Mostly you just need to use
grub_relocator64_boot and not grub_relocator32_boot. The main issue is
clear specification of intended behaviour.

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigBC15ACE2CD4412ACA023A0AB
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk2d+YIACgkQNak7dOguQgkT1wD+OrhLwmdwU/I8em1ZK3Qrf2ez
xRv26Ck+Pzq8YpRf+FAA/01jy31ZNQ6IK0ueBcnjG0b8u2TIoAiI694f/025CL+N
=VJKv
-----END PGP SIGNATURE-----

--------------enigBC15ACE2CD4412ACA023A0AB--

