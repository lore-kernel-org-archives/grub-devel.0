Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UkHrv-0008AE-U4
	for mharc-grub-devel@gnu.org; Wed, 05 Jun 2013 13:51:31 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50080)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UkHrp-00085Z-IX
	for grub-devel@gnu.org; Wed, 05 Jun 2013 13:51:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UkHrk-000132-OV
	for grub-devel@gnu.org; Wed, 05 Jun 2013 13:51:25 -0400
Received: from mail-ee0-x233.google.com ([2a00:1450:4013:c00::233]:47400)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UkHrk-00012N-Jb
	for grub-devel@gnu.org; Wed, 05 Jun 2013 13:51:20 -0400
Received: by mail-ee0-f51.google.com with SMTP id e52so568315eek.24
	for <grub-devel@gnu.org>; Wed, 05 Jun 2013 10:51:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=QtP4uoDtFz0FevitH9s1IkEAVkhyOFnUGLK5PkXqS1o=;
	b=wPVJbIvO7j+PewGSznsMIhKBYspdT9uxLVMleXlDJoThhWYLZrt2Xt24Qy0aHAyDJA
	JKdpqqRqVftJasKaovLZ5hj0BZekdKSfsI7Eh4XY0Zaa8Fak6S/pQf6LFEISu1j5lGUf
	jrqnH8hsKuFjq+Xtlg4+qXPkGDpMXIDIsXK+ajjHX771AhN61Ey01gTPjXQtFZ84swZU
	TbaF0WJtgDo8O/NuO14be5VcmB3mfBE+0PNo1ru8cHQAxwiu+OW7ikETMbZi90QjaGds
	ttT86+cDKNv+lHdoBSqWlvkZZRinvSKzZmR/TNV/6MEcWWpxd7YfH0I1jjKDmtqKwDEl
	c/xw==
X-Received: by 10.15.26.69 with SMTP id m45mr5690910eeu.83.1370454679828;
	Wed, 05 Jun 2013 10:51:19 -0700 (PDT)
Received: from [192.168.1.113] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id y10sm99036320eev.3.2013.06.05.10.51.18
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Wed, 05 Jun 2013 10:51:19 -0700 (PDT)
Message-ID: <51AF7A95.1060301@gmail.com>
Date: Wed, 05 Jun 2013 19:51:17 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20130518 Icedove/17.0.5
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [RFC] Support for UEFI ESP in os-prober
References: <1348931070.2008.14.camel@opensuse.site>
	<CAEaD8JPoYzrKdG1uw6pfV_iFeeLEAvK7bbAqXCJiEv6UyikyYQ@mail.gmail.com>
	<20130531184843.235759e8@opensuse.site>
	<51A8CC08.8060303@gmail.com> <51A8D7E6.8030501@gmail.com>
	<51AF5FB8.6060101@kiilerich.com>
In-Reply-To: <51AF5FB8.6060101@kiilerich.com>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2NVCDWBOHQHBEKOJJXDMK"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c00::233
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
X-List-Received-Date: Wed, 05 Jun 2013 17:51:31 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2NVCDWBOHQHBEKOJJXDMK
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 05.06.2013 17:56, Mads Kiilerich wrote:
> On 05/31/2013 07:03 PM, Bruce Dubbs wrote:
>> Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
>>
>>> I must say I'm generally disappointed with os-prober and have
>>> ideas to move away from it. I'll start another topic for it.
>>
>> I agree.  I would prefer adding an include command so grub.cfg could
>> just do something like:
>>
>> include /boot/grub/grub.d/*.cfg
>>
>> and have an install procedure drop in one or more menu items instead
>> of every os install or update rewriting the entire grub.cfg every time=
=2E
>=20
> http://www.freedesktop.org/wiki/Specifications/BootLoaderSpec/ describe=
s
> such a configuration structure, and
This standard apparently was done without any consideration of boot
loader point of view and probably without any input from bootloader guys
at all. I'm not ok with using it as is but can be used if ammended.
> http://pkgs.fedoraproject.org/cgit/grub2.git/plain/0362-blscfg-add-blsc=
fg-module-to-parse-Boot-Loader-Specif.patch
> implements it as a grub command.
>=20
Due to design limitations of design, it will break in some completely
reasonable cases. It can't be supported as-is.
> /Mads
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel



------enig2NVCDWBOHQHBEKOJJXDMK
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlGvepUACgkQNak7dOguQgmO3gD6Ag8awknNlQqK7P0WF4XdmILk
gpC9XezxYYFpRL79rk4BAKHi60XnX4QL/29AnwSDp/AKR8UC96Fu8zVouNHsfzct
=qk1K
-----END PGP SIGNATURE-----

------enig2NVCDWBOHQHBEKOJJXDMK--

