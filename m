Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SOQ9y-0007CV-9e
	for mharc-grub-devel@gnu.org; Sun, 29 Apr 2012 05:11:14 -0400
Received: from eggs.gnu.org ([208.118.235.92]:58437)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SOQ9u-0007Bj-Nv
	for grub-devel@gnu.org; Sun, 29 Apr 2012 05:11:12 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SOQ9s-0004SM-Ob
	for grub-devel@gnu.org; Sun, 29 Apr 2012 05:11:10 -0400
Received: from mail-wg0-f49.google.com ([74.125.82.49]:43519)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SOQ9s-0004SD-Fm
	for grub-devel@gnu.org; Sun, 29 Apr 2012 05:11:08 -0400
Received: by wgbds1 with SMTP id ds1so1484812wgb.30
	for <grub-devel@gnu.org>; Sun, 29 Apr 2012 02:11:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=WuOolw3/OWcqaP7Ri7fuq0ojciGycXdlBWnFIqpZ5HY=;
	b=wcmnGtOxEBPXRjvKkyKz9GRqcPIueSn1svZEOIsnVbfzNiMdKCnEw99LoI9PtlMr7M
	kBLs9OC5LpKRS2HeOPRiRtZFnKfpX2bVoym9hvbU2tp5ebOF9Tvn8udQ/bO/i1mGq4pm
	ecFa1RrIWxaZywNPgKVHKq1IWzpkZBwFtpxkcnh7xWa7d1s0q09DzdGujHd/La6GuZap
	DB1ETnryC2MSRHaiP10jL7ip/If005pOVFE+JZRmRszvRuxxFjVqT4ksnDWlcNXnqprQ
	/lV0dLvf5U3MnfnjgbyQSEFoR8S6uDePi0EJBanusltoYLO6Z+9fawBJ2SYC5prmq9ba
	Sjkg==
Received: by 10.180.75.241 with SMTP id f17mr20210121wiw.11.1335690665510;
	Sun, 29 Apr 2012 02:11:05 -0700 (PDT)
Received: from debian.x201.phnet (226-72.76-83.cust.bluewin.ch. [83.76.72.226])
	by mx.google.com with ESMTPS id e6sm19189726wix.8.2012.04.29.02.11.03
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sun, 29 Apr 2012 02:11:04 -0700 (PDT)
Message-ID: <4F9D05A5.6000607@gmail.com>
Date: Sun, 29 Apr 2012 11:11:01 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.3) Gecko/20120329 Icedove/10.0.3
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: grub2
References: <1335651781.1819.3.camel@x60> <1335688206.1819.19.camel@x60>
In-Reply-To: <1335688206.1819.19.camel@x60>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig9B80D27A7C8179C965555463"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 74.125.82.49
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
X-List-Received-Date: Sun, 29 Apr 2012 09:11:12 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig9B80D27A7C8179C965555463
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 29.04.2012 10:30, Svante Signell wrote:
> Adding grub-devel as Cc: maybe you can help me?
Use newer GRUB
> On Sun, 2012-04-29 at 00:23 +0200, Svante Signell wrote:
>> Samuel,
>>
>> Did you really check the grub2 patch? When installing it kvm freezes,
>> and now I'm left with a dumb grub rescue prompt. The problems are in t=
he
>> post-install script. Which commands to give to boot again and to
>> repair??
> This is what I've found so far:
> Installing the latest grub2, from debian-ports:
> /var/lib/dpkg/info/grub-pc.postinst: line 557:   668 Segmentation fault=

> grub-install --force --no-floppy $real_device
>
> booting results in:
> grub rescue>
>
> Found a few commands:
> ls -> lists (hd0),(hd0,msdos1), partitions
> ls / -> OK
> ls /boot -> OK, the gnumach image is there!
>
> set root=3D(hd0,1)
> set prefix=3D(hd0,1)/boot/grub
>
> ls (hd0,1)/boot/grub ->  lists all modules, etc: Is there a pager
> available???
>
> ls (hd0,1)/boot/grub/normal.mod -> error: file not found
>
> insmod normal -> error: file not found
>
> No progress from here!
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig9B80D27A7C8179C965555463
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk+dBaUACgkQNak7dOguQgla0wEAhN5IdyN92MBpvdi8P/tNgEq2
xu44dxAjUhNmsjrDtTkA/AguEb36kQVCn+OxloxTwW/bfziIrO9iOgGy7d3FNi/3
=uCZd
-----END PGP SIGNATURE-----

--------------enig9B80D27A7C8179C965555463--

