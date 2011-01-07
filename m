Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Pb9sN-0004HO-Gq
	for mharc-grub-devel@gnu.org; Fri, 07 Jan 2011 05:48:55 -0500
Received: from [140.186.70.92] (port=34277 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Pb9sJ-0004Gm-Sc
	for grub-devel@gnu.org; Fri, 07 Jan 2011 05:48:52 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Pb9sH-00042C-Uu
	for grub-devel@gnu.org; Fri, 07 Jan 2011 05:48:51 -0500
Received: from mail-wy0-f169.google.com ([74.125.82.169]:44619)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Pb9sH-000420-Lx
	for grub-devel@gnu.org; Fri, 07 Jan 2011 05:48:49 -0500
Received: by wyj26 with SMTP id 26so18040621wyj.0
	for <grub-devel@gnu.org>; Fri, 07 Jan 2011 02:48:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=5aHSZN+HZoosHCLM4by+ie0xZClsdCvEjbX2pG4RvYk=;
	b=Ag/zDmQbHgOMojt+7CmwgWA3cH3Q+HVdoX/GFzS5rNvUVssV8xu/WyEcEhjPnjEuJo
	l6esu0CAjrqwnT7tt1/egORI7/pqBk2bfBeOlJHPf9O903qx8FfDTQGhOzYUalC7mip/
	qewv0uULZ6dBnw0g1ghyNALTVe1CmBoZzAFVY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=LElLfzRj7mQd/2P3BfpaR5j8wOyippnN/xBJu8zdS9J0tpdp2RmfoVRXUcKCqSa4sj
	YqKZUmaEToPGSoks7H/6pEP7Uosl5HZ0OKa+BAl6r3HKUIblGFIlS2tOcKLoR2+kkSta
	P+508FDab9GDMgOMzpyOGd+9Ph7MQggfKgHcI=
Received: by 10.227.98.158 with SMTP id q30mr9564941wbn.151.1294397328110;
	Fri, 07 Jan 2011 02:48:48 -0800 (PST)
Received: from debian.bg45.phnet (95-19.2-85.cust.bluewin.ch [85.2.19.95])
	by mx.google.com with ESMTPS id q18sm17547149wbe.11.2011.01.07.02.48.45
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Fri, 07 Jan 2011 02:48:47 -0800 (PST)
Message-ID: <4D26EF82.10006@gmail.com>
Date: Fri, 07 Jan 2011 11:48:34 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.16) Gecko/20101226 Icedove/3.0.11
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <4D26DE69.5080106@gmail.com> <4D26EB2E.5030106@gmail.com>
In-Reply-To: <4D26EB2E.5030106@gmail.com>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigC185DD66575A864DA40C1E66"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Reserved first sector for UFS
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
X-List-Received-Date: Fri, 07 Jan 2011 10:48:52 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigC185DD66575A864DA40C1E66
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 01/07/2011 11:30 AM, Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:=

> On 01/07/2011 10:35 AM, Gr=C3=A9goire Sutre wrote:
>  =20
>> Isn't the first sector reserved for the boot block in UFS?
>>
>>    =20
> Depends on OS:
>
> /* The blocks on which the superblock can be found.  */
> static int sblocklist[] =3D { 128, 16, 0, 512, -1 };
>
>
>  =20
AFAIU:
if (superblock isn't on sector 0) and (inoblk_offs isn't 0 or inode zero
isn't used) then first sector is reserved
>> Gr=C3=A9goire
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>  =20
>>    =20
>
>  =20


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigC185DD66575A864DA40C1E66
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk0m74IACgkQNak7dOguQgleFwD/e8YwTsUerBfqPdwLFPzFy42O
KuzZLqb/eG+iA7ygtV4A/1/1WC5GUAcxgg7eybsMwYX0wt4jLYzaPURe8oLl+e1W
=lHUB
-----END PGP SIGNATURE-----

--------------enigC185DD66575A864DA40C1E66--

