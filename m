Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RK6MM-0002Kk-JG
	for mharc-grub-devel@gnu.org; Sat, 29 Oct 2011 06:41:54 -0400
Received: from eggs.gnu.org ([140.186.70.92]:48140)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RK6MK-0002KP-Mk
	for grub-devel@gnu.org; Sat, 29 Oct 2011 06:41:53 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RK6MJ-0006Vo-KH
	for grub-devel@gnu.org; Sat, 29 Oct 2011 06:41:52 -0400
Received: from mail-wy0-f169.google.com ([74.125.82.169]:46808)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RK6MJ-0006Vk-EG
	for grub-devel@gnu.org; Sat, 29 Oct 2011 06:41:51 -0400
Received: by wyg34 with SMTP id 34so5625453wyg.0
	for <grub-devel@gnu.org>; Sat, 29 Oct 2011 03:41:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=jJkffJb2RAozZQ2MH2ywFNyYWMj9SQyYUWdywGPvUQs=;
	b=G8LHcOoPuaj4rFvu/pWXg4xxBi8/cpohW6HpoBG0Nr247tqxEHBDDTtt4MWZq8HYXA
	XpudBzOcp7d3c7NH4Pqow9EK0bocjaiGzWMq4qMZPpHMc57w7aysrNPRfM4LaTr/sE6a
	8zSFIlicS9S9mUjwxeP/BbYBqqF2hPSCiUq0g=
Received: by 10.227.205.213 with SMTP id fr21mr8421207wbb.16.1319884909506;
	Sat, 29 Oct 2011 03:41:49 -0700 (PDT)
Received: from debian.x201.phnet (gprs21.swisscom-mobile.ch. [193.247.250.21])
	by mx.google.com with ESMTPS id
	x40sm20505144wbn.19.2011.10.29.03.41.47
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sat, 29 Oct 2011 03:41:48 -0700 (PDT)
Message-ID: <4EABD869.5040801@gmail.com>
Date: Sat, 29 Oct 2011 12:41:45 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.23) Gecko/20111005 Iceowl/1.0b2 Icedove/3.1.15
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: [bug] Wrong machtype argument passed for fuloong-2f
References: <87y5w4f8bj.fsf@snail.Pool>
	<20111029103758.GM4110@mails.so.argh.org>
In-Reply-To: <20111029103758.GM4110@mails.so.argh.org>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig30754D80834C2C6E402B5181"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.169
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
X-List-Received-Date: Sat, 29 Oct 2011 10:41:53 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig30754D80834C2C6E402B5181
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 29.10.2011 12:37, Andreas Barth wrote:
> * David Kuehling (dvdkhlng@gmx.de) [111029 11:37]:
>> according to my /proc/cmdline grub passes
>> machtype=3Dlemote-fuloong-2f-unknown as first argument to the linux
>> kernel.
> Did you see any issues because of that in Linux? Fallback within linux
> is MACH_LEMOTE_FL2F which is the one used with the argument
> "lemote-fuloong-2f-box" (not saying this bug shouldn't be fixed, but
> ...). Also I think grub should just forward the parameters added by
> pmon, but not adding them itself (except for the parameters via the
> grub configuration, e.g. root=3D...).
GRUB isn't restricted ot pmon environments so this argument makes little
sense to me.
>
> Andi
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig30754D80834C2C6E402B5181
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk6r2GkACgkQNak7dOguQgluOgEAmFoMUgp2G9pZLCLjbh3emLi+
m2Iw74jMxMWH61cJqdkA/iCrSGb+x6GWOtobWpKa5umaceCO9QMnEOCuDyIXRLfg
=pybA
-----END PGP SIGNATURE-----

--------------enig30754D80834C2C6E402B5181--

