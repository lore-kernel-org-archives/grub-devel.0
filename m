Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SBv0K-0002u0-N4
	for mharc-grub-devel@gnu.org; Sun, 25 Mar 2012 17:29:36 -0400
Received: from eggs.gnu.org ([208.118.235.92]:40952)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SBv0G-0002rl-Qh
	for grub-devel@gnu.org; Sun, 25 Mar 2012 17:29:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SBv0F-0005i2-1K
	for grub-devel@gnu.org; Sun, 25 Mar 2012 17:29:32 -0400
Received: from mail-wg0-f49.google.com ([74.125.82.49]:39105)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SBv0E-0005hw-Ow
	for grub-devel@gnu.org; Sun, 25 Mar 2012 17:29:30 -0400
Received: by wgbdr1 with SMTP id dr1so2538952wgb.30
	for <grub-devel@gnu.org>; Sun, 25 Mar 2012 14:29:28 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=yr1EazNhphGbpuDPEN7V6NvCxzqWaQpJECcpzPGTrL4=;
	b=kKP3NIfx7wjSuQpkwgcr+8AuUITxJKemzI/WbR1yp/q8lac2kB/bqo/3ZPc2Jgd9gk
	nBYZVhxoreU0GUYqGFt6AgxGx5hLxTDIgX4cA97WB2DEUSAfmciWm5WKYk4w/7MAjbaE
	l5uapEBdZDx7JwobHFD6myyjz8goPijDDYF/SlYqCrnZplZiF14xEt3aDzWxB8MI43kd
	35J8OlxbmDsGcRnkYAOl4MCsgrkkgs0ntx06l9VGAZHsoh5oow9LzvMk1RGIKzXCI84B
	ct8Vw7XYkv1NTwyeKbhI/M0nD8aPdvd45aehyHyCrdEGkN2xJLcnRi6Ub+EzHNoPwOQ+
	Cr+w==
Received: by 10.180.101.231 with SMTP id fj7mr13149769wib.15.1332710968779;
	Sun, 25 Mar 2012 14:29:28 -0700 (PDT)
Received: from debian.x201.phnet (76-59.203-62.cust.bluewin.ch. [62.203.59.76])
	by mx.google.com with ESMTPS id fn2sm57896918wib.0.2012.03.25.14.29.26
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sun, 25 Mar 2012 14:29:27 -0700 (PDT)
Message-ID: <4F6F8E33.4030700@gmail.com>
Date: Sun, 25 Mar 2012 23:29:23 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:8.0) Gecko/20120216 Icedove/8.0
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: [PATCH] Big endian fixes for btrfs
References: <20120326003636.38c4fdd5@kryten> <4F6F21F7.90409@gmail.com>
	<20120326081008.37315b3c@kryten>
In-Reply-To: <20120326081008.37315b3c@kryten>
X-Enigmail-Version: 1.3.4
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigEB586357C871A1060CACA9D4"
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
X-List-Received-Date: Sun, 25 Mar 2012 21:29:34 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigEB586357C871A1060CACA9D4
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 25.03.2012 23:10, Anton Blanchard wrote:
> -  data->inode =3D key_in.object_id;
> +  data->inode =3D grub_le_to_cpu64 (key_in.object_id);
the inode field is in little-endian as well (not native endian)

>-         if (key_out.object_id !=3D ino
>+         if (grub_le_to_cpu64 (key_out.object_id) !=3D ino

Not if you keep both sides little-endian

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigEB586357C871A1060CACA9D4
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk9vjjMACgkQNak7dOguQgmVUwD/SNZTWHKOfBgLOq2ZQURsdyv0
hywwhnREMrKFYLjX/TwA/17qpFhmlan3ozeprYaT7z7XTH3sWbiZ0OsoUyUiMQCR
=50Hh
-----END PGP SIGNATURE-----

--------------enigEB586357C871A1060CACA9D4--

