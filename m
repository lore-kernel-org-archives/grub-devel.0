Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KEmN5-0005Yh-E5
	for mharc-grub-devel@gnu.org; Fri, 04 Jul 2008 10:34:47 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KEmN2-0005YX-RW
	for grub-devel@gnu.org; Fri, 04 Jul 2008 10:34:44 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KEmN1-0005Y8-BB
	for grub-devel@gnu.org; Fri, 04 Jul 2008 10:34:44 -0400
Received: from [199.232.76.173] (port=43129 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KEmN1-0005Y5-52
	for grub-devel@gnu.org; Fri, 04 Jul 2008 10:34:43 -0400
Received: from ug-out-1314.google.com ([66.249.92.171]:29031)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <lordhabbit@gmail.com>) id 1KEmN0-0003oX-LP
	for grub-devel@gnu.org; Fri, 04 Jul 2008 10:34:42 -0400
Received: by ug-out-1314.google.com with SMTP id l31so1149055ugc.48
	for <grub-devel@gnu.org>; Fri, 04 Jul 2008 07:34:41 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:subject:from:to:in-reply-to
	:references:content-type:date:message-id:mime-version:x-mailer;
	bh=OuUFv91B3T6p3xpnmZB5+XZgTzE1V4jbYlPfpjzb8dU=;
	b=mEHRr3N8ODzYU1kWaCBknkR90biPIreSW8f9y8QHw9vlIgfd3Lj/vOK/wwCx6w9Rff
	6AkhI9QDvEpobdhrcARi9F/+1GlpkJagiau24gJn7Klx4eZQc6LPQv464CJlGyPs6TN9
	MtT0YV2Y93+vLYdKEMD6hmny9MfkTkShWmMwE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=subject:from:to:in-reply-to:references:content-type:date:message-id
	:mime-version:x-mailer;
	b=IuDIyuxN7Y8dZMRGviD5lRszzx5Xcrnifd6YHHj4CLskKRtS1XlVFwb3vmldK2LGsI
	iZAOaws9Ki/rE7AVHlczz3RnKHk8OKm5HPqIo7aYvy9ikamUJ9SdEenoSM8k+0L0Apym
	YFrUN23LJ5saV8KIhvY0R5YoiwxvnGEMVP8+0=
Received: by 10.67.103.10 with SMTP id f10mr2514259ugm.3.1215182081500;
	Fri, 04 Jul 2008 07:34:41 -0700 (PDT)
Received: from ?192.168.1.100? ( [213.37.137.93])
	by mx.google.com with ESMTPS id i39sm656152ugd.75.2008.07.04.07.34.39
	(version=SSLv3 cipher=RC4-MD5); Fri, 04 Jul 2008 07:34:40 -0700 (PDT)
From: Javier =?ISO-8859-1?Q?Mart=EDn?= <lordhabbit@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <ca0f59980807040711r764538acq3944a0edc02bd09f@mail.gmail.com>
References: <ca0f59980806300527u5ccf6967g30948d8ce6f0e6c1@mail.gmail.com>
	<1215027160.9353.125.camel@localhost> <20080703140211.GA19341@thorin>
	<1215104875.8123.23.camel@localhost> <20080704000829.GE4074@thorin>
	<1215135163.26019.44.camel@localhost>
	<ca0f59980807032349w600fba75ncf58f8302d0052cd@mail.gmail.com>
	<1215167690.26019.78.camel@localhost>
	<ca0f59980807040429m4ff58badta90063f22737097b@mail.gmail.com>
	<1215172834.26019.97.camel@localhost>
	<ca0f59980807040711r764538acq3944a0edc02bd09f@mail.gmail.com>
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="=-uFMI4lUGjquKIRLS5FZ7"
Date: Fri, 04 Jul 2008 16:34:56 +0200
Message-Id: <1215182096.26019.124.camel@localhost>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.2 
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: grub-probe detects ext4 wronly as ext2
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 04 Jul 2008 14:34:45 -0000


--=-uFMI4lUGjquKIRLS5FZ7
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

El vie, 04-07-2008 a las 22:11 +0800, Bean escribi=C3=B3:
> About the flags, no one can guarantee that the incompat bit would
> result in an unreadable fs. The journal is a good example. Even with
> journal enabled, we can read from it most of the time.
The journal: EXT3_FEATURE_COMPAT_HAS_JOURNAL (R/W compatibility)
The btree: EXT2_FEATURE_RO_COMPAT_BTREE_DIR (R/O compatibility)
Can you grasp the difference between these back-compatible additions to
the filesystem and incompatible changes that break readers like the
EXT2_FEATURE_INCOMPAT_META_BG lazy inode writing I mentioner earlier?

> Note that the
> /boot directory is rarely touched, and we sync twice when modifying
> it. You may argue that there is still a chance of failure. Well, there
> certainly is, but should we disable install to ext3 ?
>=20
No, because the journal flag has read-write compatibility: we are
guaranteed to be able to mess with the FS with our current driver.

--=-uFMI4lUGjquKIRLS5FZ7
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: Esta parte del mensaje =?ISO-8859-1?Q?est=E1?= firmada
	digitalmente

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iQIVAwUASG41EKSl+Fbdeo72AQJU3xAApPn98q5RmOWaRNNxWQ7Bl386ikcw0Thu
75h/2Vk2zGN5BRfE50vOjR0cuDgyLT2uvFBm3pSCF1OqLr34P1oDGcEAhWHaAX8G
4dWlOhYhOt60O9I89GwXpB0oDCefEXo4arYiwTWw3fZatQl7iljksy+iYLgMN6Xk
1+NZUFRaz1tKhZmvxBlLR4FuaHJirHey9RV+Gnq2Z3wYf7a968cJH5EPOJ69hiSo
8zQHZi7Kyd7OrNzpXriTwS7G4Z0dxYOxIH1qReTu0wTOhFo46mzOnGIq3HYCtR5T
+eOpjjLt6JNb6kXTsfgU1pfJwvpErHKlOz/JtvsZIJqR5r1u0lDbOsujKTwxGlib
J81V2my96nd7Nnx1pBEkzJV6FWlfF8jAa6W7ANz3IUi6eDa4xL3bzLk1q1FFMOgX
vzfG1cQnEOnjY1r5sXBR6FyQ/uvmTN6jQ2TmP5zqVosSl/rYX5ef9KkLslqjtPw0
6IuSN+NpG2Gi4o3RwB6VGP9MAe8wXWMX5lBta3Mf7F49TK4UQS2nqk1PYRt6dHcf
LkY6wYhgPfqjl+SKOXHe5gwpJwhsofDfNh+VjQqbWPQWmAba/ULTlPxW4hbZZZ5I
sj6NRmmlwg4aI6Ze0ym0tuz6os3KV4wCdns4XSGZq9TaE2nPmGE+zzXLC8Jm12kr
3BvcKOjgaxw=
=BQYJ
-----END PGP SIGNATURE-----

--=-uFMI4lUGjquKIRLS5FZ7--



