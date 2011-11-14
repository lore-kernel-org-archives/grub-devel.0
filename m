Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RPkJ9-0002Av-AW
	for mharc-grub-devel@gnu.org; Sun, 13 Nov 2011 19:21:55 -0500
Received: from eggs.gnu.org ([140.186.70.92]:33349)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RPkJ6-00029Q-C2
	for grub-devel@gnu.org; Sun, 13 Nov 2011 19:21:53 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RPkJ4-0002wk-P6
	for grub-devel@gnu.org; Sun, 13 Nov 2011 19:21:52 -0500
Received: from mail-bw0-f41.google.com ([209.85.214.41]:36489)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RPkJ4-0002wf-G9
	for grub-devel@gnu.org; Sun, 13 Nov 2011 19:21:50 -0500
Received: by bke17 with SMTP id 17so4988538bke.0
	for <grub-devel@gnu.org>; Sun, 13 Nov 2011 16:21:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=mJ7Jwxobn3cmcKKv55FG0kZgZB9C7fDZVmUdIHNPERQ=;
	b=XWA8uU2US5sSKJEzpCrmj46l9mPWwEChuNKwCfoa5X4YFSbng3j+vEP9LDuMe9Nb/S
	yfcX+SdH343e3QbmFgUTNRfFxsxsPtO3TvYXNIM0YZXa87TZOQZFgnu2tGO8efPpOweL
	5lJpqwHIqOzKanI5Alv6OTBeM9p8HBomNgtbM=
Received: by 10.205.127.16 with SMTP id gy16mr9260767bkc.136.1321230108309;
	Sun, 13 Nov 2011 16:21:48 -0800 (PST)
Received: from debian.x201.phnet (251-51.62-81.cust.bluewin.ch. [81.62.51.251])
	by mx.google.com with ESMTPS id e18sm7695126bkr.15.2011.11.13.16.21.46
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sun, 13 Nov 2011 16:21:47 -0800 (PST)
Message-ID: <4EC05F17.8070108@gmail.com>
Date: Mon, 14 Nov 2011 01:21:43 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.23) Gecko/20111010 Iceowl/1.0b2 Icedove/3.1.15
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: [FEATURE REQUEST] firewire IEEE 1394 (ohci) module
References: <j9pld1$70s$1@dough.gmane.org>
In-Reply-To: <j9pld1$70s$1@dough.gmane.org>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig35C5F1426AE616D519A6EF63"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.214.41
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
X-List-Received-Date: Mon, 14 Nov 2011 00:21:53 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig35C5F1426AE616D519A6EF63
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 14.11.2011 00:55, Robert wrote:
> I'd like to boot from Grub into Firewire IEEE 1394 (ohci)   ;-)
>
That's one thing we don't risk having soon. Few people even have such
hardware (my laptop has no firewire connector at all). Some of my test
machines have it but I have no firewire HDD. Even fewer of these people
have required skills (it requires someone who had a similar experience
like Ale=C5=A1 or me). And even less have motivation. Additionally since =
most
of external HDDs supporting firewire also support USB, it seems pretty
pointless. So it will probably never happen.
Of course, you can back up your feature request with work (a patch, make
sure you don't include any license-incompatible code, consult before
including any third-party code) or money (by sponsoring hardware and
putting a bounty).
> Robert
>
>
> PS: USB UHCI modules do already exist, but they seem to not work
> properly (v1.98)
That's old. USB has evolved a lot since then.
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



--------------enig35C5F1426AE616D519A6EF63
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk7AXxgACgkQNak7dOguQgmlZAEArdA8meybdI0E4VI9UcLQ5vSL
NvMrcfcvq8cT7i3lxWQBAMKq2/SAzA/xGj/4J2oq77q1GMjFt2UT3QeEXW1RpSai
=gJ8x
-----END PGP SIGNATURE-----

--------------enig35C5F1426AE616D519A6EF63--

