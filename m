Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KFAdF-0006O5-3t
	for mharc-grub-devel@gnu.org; Sat, 05 Jul 2008 12:29:05 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KFAdD-0006Mn-3K
	for grub-devel@gnu.org; Sat, 05 Jul 2008 12:29:03 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KFAdB-0006Lv-Fh
	for grub-devel@gnu.org; Sat, 05 Jul 2008 12:29:02 -0400
Received: from [199.232.76.173] (port=33843 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KFAdB-0006Lq-4T
	for grub-devel@gnu.org; Sat, 05 Jul 2008 12:29:01 -0400
Received: from mx20.gnu.org ([199.232.41.8]:22175)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <lordhabbit@gmail.com>)
	id 1KFAdA-0000XT-As
	for grub-devel@gnu.org; Sat, 05 Jul 2008 12:29:00 -0400
Received: from ik-out-1112.google.com ([66.249.90.180])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <lordhabbit@gmail.com>) id 1KF7lR-0001Tw-LK
	for grub-devel@gnu.org; Sat, 05 Jul 2008 09:25:21 -0400
Received: by ik-out-1112.google.com with SMTP id c21so704160ika.2
	for <grub-devel@gnu.org>; Sat, 05 Jul 2008 06:25:16 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:subject:from:to:in-reply-to
	:references:content-type:date:message-id:mime-version:x-mailer;
	bh=oE0yCee213NZRQbmjWL1u6FOmcJrPgQSDMAvn9ws9i8=;
	b=lC9M774ttIcLIHKZOFhuY67pJkNfsZrUDlsmmSeY6pC1LwU4s+iKhAg9bD4qOULGl/
	LajC9vCE3dwZCkEeSYEV+95O0DcFNPz8yodzAyLhSpY6x85B2c6VxxF5uouNlwgD5MP+
	ul/CIWZoqsF4V80K9f0dfhg61GU7EclAivoJM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=subject:from:to:in-reply-to:references:content-type:date:message-id
	:mime-version:x-mailer;
	b=Wcv5dZw5erQ1FMsG6rPSxfk02imh7I4NfjuxMyBVXjyAkUjcQLIswGgXiPlT1JvazL
	H4Xc8rt9OIw3fJMMlUwdIHKFKuD/VRHn04dYPDNvIocM6OglKU+Sink3agASN5ly+9cZ
	UPkD7tirrfSf7x1xVzIT0IUfatcq7yMV/T1E8=
Received: by 10.210.59.14 with SMTP id h14mr1255113eba.13.1215264316215;
	Sat, 05 Jul 2008 06:25:16 -0700 (PDT)
Received: from ?192.168.1.100? ( [213.37.137.93])
	by mx.google.com with ESMTPS id y34sm2592990iky.10.2008.07.05.06.25.14
	(version=SSLv3 cipher=RC4-MD5); Sat, 05 Jul 2008 06:25:15 -0700 (PDT)
From: Javier =?ISO-8859-1?Q?Mart=EDn?= <lordhabbit@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <093372862DBE4609B5E55A4C604737C8@fz>
References: <ca0f59980807041059u7fc01857tc225ab1bbd0df5e1@mail.gmail.com>
	<093372862DBE4609B5E55A4C604737C8@fz>
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="=-j5p7sTsgqd0b+7yYMOjB"
Date: Sat, 05 Jul 2008 15:25:43 +0200
Message-Id: <1215264343.26019.156.camel@localhost>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.2 
X-detected-kernel: by mx20.gnu.org: Linux 2.6 (newer, 2)
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: [PATCH] ext4 extent support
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
X-List-Received-Date: Sat, 05 Jul 2008 16:29:03 -0000


--=-j5p7sTsgqd0b+7yYMOjB
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

El s=C3=A1b, 05-07-2008 a las 11:39 +0200, Felix Zielcke escribi=C3=B3:
> GRUB now works fine with 31 MB /boot ext4 with extent
Wonderful!! Bean, you're awesome!

> and flex_bg, though=20
> flex_bg shouldn't make a difference on that small partiton
I think flex_bg support is unimplemented right now (at least I didn't
see it anywhere), but it "worked" because it's not being used? Just a
guess

--=-j5p7sTsgqd0b+7yYMOjB
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: Esta parte del mensaje =?ISO-8859-1?Q?est=E1?= firmada
	digitalmente

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iQIVAwUASG92VqSl+Fbdeo72AQK45g/+PBOMAHqOaSKVt5ejArVDQlDjyWRx/7u7
+Kqm09bAZkWQ0NMLp7wdgiH42SL4v/cZqtHUHj03oFWD8+1CvUPRtYHrQCfwf6pr
uVUVY1/frM6+8+qCZiUyxtkjpyfu2WBX0cBs4uLB2IurnjdqDdjM5QaQuDmyrS/6
HWpmFlOXW0V5WWUmMg3QvVVBBvQMU6fgFuJmz8Xfe/PhjOLAwauvLw1eBPQ22JyC
dhq98OV0zL0yFRyr4kRB7gEQ/HlmOaJIFwZcqoZsmq5emXqAOuNXShKMov4HhXM1
6etzsGlqDAwX9/EC1+qJZQe2mrjDppVAccS+dlfQ6/fh1SI+OwdLjuXybMompat1
mED6iB8tqI6vuk0XV3NwZdwGx5cndeX6QE1n8S8x2jNyQKbXfWxTFX4gwEWQxq9O
DznmxN2v2W8RzXvEgNLyyt5EjcT68X9QZLbplhpud0W07jn59+C/NB+8vnS57BBW
o4ZYrMy1F0KbYoS1KjvZyg6wKAvbQTIgzUKNcN6e/MUzBqzp/hfmU9fKaTVhow/X
sFqUdWqTkT6IYGFRNOOWUg/TQAVoJL2UOsXeC+9eihEpXEwp69mkcd+KO7hU5UvT
uXQ4Op/4gQjo3TOaWaCTf5sF21ZGzAM6LJHGhItIDAQ8FA7s1seFrm3EHUdQCs7+
hs70ipxQoMA=
=H3xK
-----END PGP SIGNATURE-----

--=-j5p7sTsgqd0b+7yYMOjB--



