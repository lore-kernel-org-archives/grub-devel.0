Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RuAMT-0004Za-EV
	for mharc-grub-devel@gnu.org; Sun, 05 Feb 2012 17:15:05 -0500
Received: from eggs.gnu.org ([140.186.70.92]:57468)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <kurtz.alex@googlemail.com>) id 1RuAMN-0004Wt-Ln
	for grub-devel@gnu.org; Sun, 05 Feb 2012 17:15:03 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <kurtz.alex@googlemail.com>) id 1RuAMJ-0000sc-KK
	for grub-devel@gnu.org; Sun, 05 Feb 2012 17:14:59 -0500
Received: from mail-bk0-f41.google.com ([209.85.214.41]:40464)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <kurtz.alex@googlemail.com>) id 1RuAMJ-0000sP-2g
	for grub-devel@gnu.org; Sun, 05 Feb 2012 17:14:55 -0500
Received: by bkbzs2 with SMTP id zs2so5102422bkb.0
	for <grub-devel@gnu.org>; Sun, 05 Feb 2012 14:14:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=googlemail.com; s=gamma;
	h=message-id:subject:from:to:cc:date:in-reply-to:references
	:content-type:x-mailer:mime-version;
	bh=cZKXGPL+HRofqjHq/fTVC4BMG9Iba0puUlaccd+cZaI=;
	b=GUabj2mVh/NqjyTvVSFy36b+tInKPfKQWTvggnPCbuJfTNSLFhXsEGtfZNhaOkdn/3
	tn2YuUxpQwkcb2InjpRt6NGRI1NChaVeBSePJ5ZogcEhh8vhewjqrTNCy71YYVwRfJ9L
	ypyBplrQsa4EMrRIYj0iD4XmanCremQclhRvM=
Received: by 10.204.141.11 with SMTP id k11mr7451361bku.5.1328480093833;
	Sun, 05 Feb 2012 14:14:53 -0800 (PST)
Received: from [192.168.2.2] (p57B1F9B4.dip.t-dialin.net. [87.177.249.180])
	by mx.google.com with ESMTPS id bw9sm38890569bkb.8.2012.02.05.14.14.52
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sun, 05 Feb 2012 14:14:53 -0800 (PST)
Message-ID: <1328480103.20697.25.camel@puppet>
Subject: Re: New configuration variables for setting GRUB's colors in
	/etc/default/grub (Debian bug #608283)
From: Alexander Kurtz <kurtz.alex@googlemail.com>
To: Vladimir =?UTF-8?Q?=27=CF=86-coder/phcoder=27?= Serbinenko
	<phcoder@gmail.com>
Date: Sun, 05 Feb 2012 23:15:03 +0100
In-Reply-To: <4F2D17CA.1020500@gmail.com>
References: <1306413279.3096.32.camel@alexander> <4F2D17CA.1020500@gmail.com>
Content-Type: multipart/signed; micalg="pgp-sha1";
	protocol="application/pgp-signature"; 
	boundary="=-xu5icn0ZssH64h6knDg7"
X-Mailer: Evolution 3.2.2-1 
Mime-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.214.41
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Sun, 05 Feb 2012 22:15:03 -0000


--=-xu5icn0ZssH64h6knDg7
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, 2012-02-04 at 12:34 +0100, Vladimir '=CF=86-coder/phcoder' Serbinen=
ko wrote:
> On 26.05.2011 14:34, Alexander Kurtz wrote:
> > I have attached a patch which makes grub-mkconfig export these new
> > variables. What do you think?
> This patch does only exporting, not any actual usage.

You are correct. I want to use these new variables to improve
Debian's /etc/grub.d/05_debian_theme[0]. As written earlier, many Debian
and Ubuntu users want a comfortable way to customize menu colors.
However, I think the basic configuration options shouldn't be specific
to Debian or Ubuntu. That's what this patch is for. Will you include it?

Best regards

Alexander Kurtz=20

[0] http://bugs.debian.org/cgi-bin/bugreport.cgi?bug=3D608283#80

--=-xu5icn0ZssH64h6knDg7
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part
Content-Transfer-Encoding: 7bit

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)

iQIcBAABAgAGBQJPLv9nAAoJECmUnEL6df6Rkz4P/1X9GbMEU3UxyQjOXxBICED2
6bO7tjKONsYifQ3FFagIJj8AzE3aZBwEAuT6nUVM7e9rTQr5nWiwt2vGKCyL6jeV
MYVTRUW8FJwZmyZYEIBZ7o6GV2bLy0WAXS7Z864J9xZk74RUJlnqTgc0zEgUY1ds
OgN3V7GrTcPnxf4lTu4wSMv50Eb2yMTQNySkuqZY73yCAB8KRx2JNfYKPiWYzsc6
SPVRlS3uAnbpn+AARGfX1c2c0I+drc6oGPfPjRJVzV9CF6CzmSu6YmDlqQcjWG18
txLRrj0HRGV5X70SJrYM0nvXIA4hznApYwjMgHuhY3+eRhu/1NOofmKlJotR73et
4Mvv3Rej5TvhgiIKQL2Ki938RmjylVSgKhCx6SlE3afMQbWANEW11cE7+1jBGYX/
Jj4RiCVdEGwkbVLjpP+1wvINkJYXb5RsjvsoPzhGYgxuWf8LWlXcg3SgcTwacz7j
MNWRLpgb4A9njrGLBwOgbO61/qWsbX+mlWuxiy7rJ6EkQFWggjBz+lmVVKJY9WyM
IUsBOinsaLLz5IyhfpCq8j+7ykWvieGnRID77TrDmepY1+4m4OSLOedF8NZsUg+Q
iJ2tGFsjp5IKnU/kYNhIFiemmHz6bY0aimm33yV2ELfSNuGqIAxf/ZeXEltGZnzJ
d3bP5ek0tRlrZvawqOiM
=C0h0
-----END PGP SIGNATURE-----

--=-xu5icn0ZssH64h6knDg7--


