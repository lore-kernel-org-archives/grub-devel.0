Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QJT13-0007rI-Nn
	for mharc-grub-devel@gnu.org; Mon, 09 May 2011 12:09:01 -0400
Received: from eggs.gnu.org ([140.186.70.92]:33372)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QJT11-0007r6-6y
	for grub-devel@gnu.org; Mon, 09 May 2011 12:09:00 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QJT10-0007Sg-6B
	for grub-devel@gnu.org; Mon, 09 May 2011 12:08:59 -0400
Received: from mail-ww0-f41.google.com ([74.125.82.41]:40353)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QJT10-0007SZ-0c
	for grub-devel@gnu.org; Mon, 09 May 2011 12:08:58 -0400
Received: by wwi18 with SMTP id 18so2530088wwi.0
	for <grub-devel@gnu.org>; Mon, 09 May 2011 09:08:57 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:cc:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=raXB6FH0zWNtK3e2Fu33W88/ETpJZz1tmqp8PT/MLwQ=;
	b=NVdgOtOw/YQTY85iFHkb0/bOwpNbD6sUiiKdXKvWHBhCUaK93WHIh93mNh63bRwGmM
	WGzdYI9GOhlf7aKi/VuvWR20KXwkPEhhWuz9xZUWoGT0NC7HPB9fhxUaXEtcbMZmXj/F
	JAMQdamO9CpNPJzTAJ/Ey1yQ7gAGiP4whlxGg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	b=fyjJSABpcH+IxdPhqJtc1l4xfTfIrP911I/bfdJCx/yQflt7AuonP3PB+Og2lWMYs9
	PmoQ+fmaBLh3rBB26B1po8XfzKFfFMqc96J1NUvxRSquTccIVo6i6LPCJKJR7J7oR5tz
	glqHzZg2o22PI7S2zmxQBVJUW36Ks3zyoAm1w=
Received: by 10.227.128.138 with SMTP id k10mr7148318wbs.82.1304957336877;
	Mon, 09 May 2011 09:08:56 -0700 (PDT)
Received: from debian.x201.phnet (gprs53.swisscom-mobile.ch [193.247.250.53])
	by mx.google.com with ESMTPS id
	w25sm2535536wbd.22.2011.05.09.09.08.52
	(version=TLSv1/SSLv3 cipher=OTHER);
	Mon, 09 May 2011 09:08:53 -0700 (PDT)
Message-ID: <4DC8118B.3000001@gmail.com>
Date: Mon, 09 May 2011 18:08:43 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.15) Gecko/20110402 Iceowl/1.0b2 Icedove/3.1.9
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: Grub IA64
References: <86571.91888.qm@web58308.mail.re3.yahoo.com>
In-Reply-To: <86571.91888.qm@web58308.mail.re3.yahoo.com>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigD62E5E92F3E5DF9B51B7671B"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.41
Cc: tgingold@free.fr, Chinces Diana <chincesdiana@yahoo.com>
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
X-List-Received-Date: Mon, 09 May 2011 16:09:00 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigD62E5E92F3E5DF9B51B7671B
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 14.07.2010 14:39, Chinces Diana wrote:
>
> =20
>
> =09
>
> Hi all,
>
> =20
>
> We would be very interested in replacing elilo (the current Itanium
> boot loader) with grub.
>
> =20
>
> Could you help us with answering a few questions about this boot loader=
?
>
> 1.       Can you tell us if this type of architecture is supported or
> will be supported?
>
I've merged yesterday IA64 support in experimental. Refer to my
yesterday announcement.
@Tristan: I filled many missing parts like e.g. grub-mkimage and module
loading support.
>
> 2.       Is there a way in which we could contribute on making this
> happen?
>
> 3.       How does chainloading behave on network boot? Is this possible=
?
>
> =20
>
> Thanks,
>
> Diana chinces
>
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigD62E5E92F3E5DF9B51B7671B
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk3IEZEACgkQNak7dOguQgktfAD6A/823RMMdO//5eIewxxxFxNo
Q3NWUbKIG7Jomy3D9Q8BAL75PyzRgLgwJGER+76oPpKONY1ASDK+D6O4yiA7ftxb
=aB/d
-----END PGP SIGNATURE-----

--------------enigD62E5E92F3E5DF9B51B7671B--

