Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VhfKG-0006te-94
	for mharc-grub-devel@gnu.org; Sat, 16 Nov 2013 07:50:12 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58750)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VhfK6-0006om-JF
	for grub-devel@gnu.org; Sat, 16 Nov 2013 07:50:10 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VhfJy-0003e5-7w
	for grub-devel@gnu.org; Sat, 16 Nov 2013 07:50:02 -0500
Received: from mail-ee0-x233.google.com ([2a00:1450:4013:c00::233]:59567)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VhfJy-0003dz-0z
	for grub-devel@gnu.org; Sat, 16 Nov 2013 07:49:54 -0500
Received: by mail-ee0-f51.google.com with SMTP id d41so874470eek.24
	for <grub-devel@gnu.org>; Sat, 16 Nov 2013 04:49:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=odTIfBV3+BcpwrUxDU5kBZv/g4QjlVDrgisMFDpJdDw=;
	b=hyRiAksqT53KbFperh2v4UKlVEeiPI0QCjkHiQowoTUo0RbiJsMqYWjiPxK1xLeKYU
	WXI2eD5cHQHp2ZLbWJUVL9ApF/4MKUHqJ3cQBzZS5sOmeQfSD6yNX9xV+XeL+nOXmN2N
	Ay5NVaVvBDah/IwbrDgQmaDt7G8zOxQQjSTqzHJCSX0OKeaBaV7DGXzOyoQ9oUD1L/S3
	NoT0EBsk7e7vN+sXiJZR/V6QnP4H2JStihqfCe0ACCWoxUMCH5jkH4nCU5whTqJ3+VQF
	q738kfbXOxKs2L2THCN4Bg31l0agJxQksxeaETbWFnUWZcjKdazvb+cR4OaFlI7fHogj
	KwFQ==
X-Received: by 10.14.0.72 with SMTP id 48mr1260825eea.50.1384606193076;
	Sat, 16 Nov 2013 04:49:53 -0800 (PST)
Received: from [192.168.1.16] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id l9sm16512213eew.6.2013.11.16.04.49.51
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sat, 16 Nov 2013 04:49:51 -0800 (PST)
Message-ID: <528769EF.9070207@gmail.com>
Date: Sat, 16 Nov 2013 13:49:51 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH] arm: fix u-boot port syscall interface va_arg handling (was
	Re: [PATCH] [ARM] Enable boot module for arm)
References: <51EBE025.6040302@gmail.com> <51F137FE.4030102@gmail.com>
	<51F139FF.2030402@gmail.com> <51F13E82.7040207@gmail.com>
	<20130727074625.64ad89d2@opensuse.site>
	<51F34AE4.1080709@gmail.com>
	<20131115231325.1d3fa95a@opensuse.site>
	<5286C02B.9050404@gmail.com>
	<20131116123941.GC30374@rocoto.smurfnet.nu>
In-Reply-To: <20131116123941.GC30374@rocoto.smurfnet.nu>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2DCXFRXGHMFURWRLJNSDC"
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
X-List-Received-Date: Sat, 16 Nov 2013 12:50:11 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2DCXFRXGHMFURWRLJNSDC
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 16.11.2013 13:39, Leif Lindholm wrote:
> -	str     r9, transition_space + 8
You need to save r9. Otherwise GRUB will crash if compiled with clang.


------enig2DCXFRXGHMFURWRLJNSDC
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlKHae8ACgkQmBXlbbo5nOve7gD/USHepz2RoqPTQD7VEfgwK9mI
n6qrwWF5XZ+2//JBF/UBAIVKOCXwgFusPdaQTSQNfsquULfN7dPXWW0diL20YHUV
=4V+T
-----END PGP SIGNATURE-----

------enig2DCXFRXGHMFURWRLJNSDC--

