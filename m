Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Pne7W-0005sa-Oq
	for mharc-grub-devel@gnu.org; Thu, 10 Feb 2011 16:32:10 -0500
Received: from [140.186.70.92] (port=57252 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Pne7U-0005ph-7s
	for grub-devel@gnu.org; Thu, 10 Feb 2011 16:32:09 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Pne7T-00087c-5X
	for grub-devel@gnu.org; Thu, 10 Feb 2011 16:32:08 -0500
Received: from mail-ew0-f41.google.com ([209.85.215.41]:45223)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Pne7T-00087R-15
	for grub-devel@gnu.org; Thu, 10 Feb 2011 16:32:07 -0500
Received: by ewy27 with SMTP id 27so1041702ewy.0
	for <grub-devel@gnu.org>; Thu, 10 Feb 2011 13:32:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=BqXo8Z0tAuRZrmo5qVR18sIHLfhivE9JA130VcMX2QY=;
	b=BgD6AHP/z+Lfy2SwqC3r3rQxPUj/OZlQ8iw0m/IvG7ZwgY3Eyul1a2qZn1BhtnJwX7
	B1vwYSUlrG7Y8hPTwaQSUtbf37eaaVAEYBfXEeFtD+WGGHuBr+Ws77nyYtfwLB7AINIF
	zSqvs1upVNolsrS9Q4m9BD9Md8M98OyNarlAI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=R+xtl75TBOd6HZsoKDWx+IxryA08Ieq1WBmKReRhxg/0pAKdophkRZ0ZvSopXJyp7t
	CKjewP5O/Mj54i01jkOMqgbWFZ6lVWLVqTpyrWGKATQqB9ybXkzVRcnVpi+SU+cXyHji
	uyH0AAti0dX1LW32wsueQi3bBtVD7m8L+YuDw=
Received: by 10.14.127.206 with SMTP id d54mr10960089eei.36.1297373525633;
	Thu, 10 Feb 2011 13:32:05 -0800 (PST)
Received: from debian.x201.phnet (vpn-global-dhcp3-047.ethz.ch
	[129.132.210.47])
	by mx.google.com with ESMTPS id b52sm52800eei.19.2011.02.10.13.32.03
	(version=TLSv1/SSLv3 cipher=OTHER);
	Thu, 10 Feb 2011 13:32:03 -0800 (PST)
Message-ID: <4D545947.8070404@gmail.com>
Date: Fri, 11 Feb 2011 00:31:51 +0300
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.16) Gecko/20101226 Icedove/3.0.11
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <20110209134530.GB8349@riva.ucam.org>
	<AANLkTikGvwyShNt_bH_jeBpW=F08gv8xUv5c_aQNXNh7@mail.gmail.com>
In-Reply-To: <AANLkTikGvwyShNt_bH_jeBpW=F08gv8xUv5c_aQNXNh7@mail.gmail.com>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig2C35EEBD8D093D5AA2DC82D3"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.215.41
Subject: Re: FreeBSD relocator crash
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
X-List-Received-Date: Thu, 10 Feb 2011 21:32:09 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig2C35EEBD8D093D5AA2DC82D3
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 02/11/2011 12:15 AM, Robert Millan wrote:
> 2011/2/9 Colin Watson <cjwatson@ubuntu.com>:
>  =20
>> While working on Debian bug #612128 in a KVM instance, I found that an=
y
>> call to kfreebsd_module_elf seems to crash GRUB (1.99~rc1).  I
>> reproduced this with both FreeBSD 7.2 + acpi.ko and FreeBSD 8.1 +
>> ufs.ko.  This sequence of commands:
>>
>>  kfreebsd /boot/kfreebsd-8.1-1-686.gz
>>  set debug=3Dall
>>  kfreebsd_module_elf /lib/modules/8.1-1-686/ufs.ko
>>
>> ... results in this sequence of debug messages just before hanging:
>>    =20
> I suggest a regression search. The following combination is
> widely tested and known to work:
>
> - GRUB 1.98+20100804-14
> - kfreebsd /boot/kfreebsd-8.1-1-amd64.gz
> - kfreebsd_module_elf /lib/modules/8.1-1-amd64/opensolaris.ko
> - kfreebsd_module_elf /lib/modules/8.1-1-amd64/zfs.ko
>
>  =20
Switch to relocator postdates 20100804 AFAIR.


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig2C35EEBD8D093D5AA2DC82D3
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk1UWVEACgkQNak7dOguQgkuOgEAvHdeAi+I0LpxpUoFlOsssP5M
EW14e/QIQ53gr0TnZA4A/2F4h3tq9VBopnD+B2sBsYgsB6sGhMgFHgHAm0wETsF1
=5tPD
-----END PGP SIGNATURE-----

--------------enig2C35EEBD8D093D5AA2DC82D3--

