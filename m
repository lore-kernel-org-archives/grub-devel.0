Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UPuRu-00039d-Fn
	for mharc-grub-devel@gnu.org; Wed, 10 Apr 2013 08:48:26 -0400
Received: from eggs.gnu.org ([208.118.235.92]:45211)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UPuRr-00038x-GH
	for grub-devel@gnu.org; Wed, 10 Apr 2013 08:48:24 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UPuRo-00011Z-21
	for grub-devel@gnu.org; Wed, 10 Apr 2013 08:48:23 -0400
Received: from mail-ee0-f46.google.com ([74.125.83.46]:49166)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UPuRn-00011H-P6
	for grub-devel@gnu.org; Wed, 10 Apr 2013 08:48:19 -0400
Received: by mail-ee0-f46.google.com with SMTP id d49so215037eek.33
	for <grub-devel@gnu.org>; Wed, 10 Apr 2013 05:48:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:message-id:date:from:user-agent:mime-version:to:cc
	:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=2YvRcEkXVROn1i5Q+wSRISePK6vJhUntlCbDtIZwrn4=;
	b=tMLy3uyHvg5UGYhA3qBv5tY7Dan/xGVzOauelnfYoB1MB6Gg5/PSl8AtTQQdVZk2f/
	rLGmbc2Mc+DpHgpAF91WFHJ/EYj3CmDkKcrOQXazPuYYoMOtJNiKKE9TUhJ4At6CCf+a
	fx8ihticBLjMO4bWZtQxzDtqiaWD6kiqGfkChhaneZTuHajl6GQZ7DY4uvnLJvt+uhOy
	KDL1JkC3VDM8NeqSlq8x8cOmhekNvZb6Bl0KzH8v8E+t2qAtRYyYgd/u0IibtT9FULSA
	fabliY7WcxuO6vHx/a118P+Lc2Dc6su32R4vSrT6c6p0/RDnkhlc5iNntR50k9uBJNcs
	bb9Q==
X-Received: by 10.14.218.66 with SMTP id j42mr5125607eep.46.1365598098428;
	Wed, 10 Apr 2013 05:48:18 -0700 (PDT)
Received: from debian.x201.phnet (245-188.1-85.cust.bluewin.ch. [85.1.188.245])
	by mx.google.com with ESMTPS id a41sm9281799eei.4.2013.04.10.05.48.17
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Wed, 10 Apr 2013 05:48:17 -0700 (PDT)
Message-ID: <51655F89.6050807@gmail.com>
Date: Wed, 10 Apr 2013 14:48:09 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.12) Gecko/20130116 Icedove/10.0.12
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH 0/5] ZFS Feature flags and LZ4 compression support
References: <510F9696.4040608@massimo-maggi.eu>
	<51655C8B.90603@massimo-maggi.eu>
In-Reply-To: <51655C8B.90603@massimo-maggi.eu>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigFAC6C7A08114424DD448475A"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 74.125.83.46
Cc: dajhorn@vanadac.com, christopher.siden@delphix.com,
	Massimo Maggi <me@massimo-maggi.eu>, skiselkov.ml@gmail.com,
	ryao@cs.stonybrook.edu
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
X-List-Received-Date: Wed, 10 Apr 2013 12:48:25 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigFAC6C7A08114424DD448475A
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 10.04.2013 14:35, Massimo Maggi wrote:

> This fact made me assume that there are no licensing problems, however
> to ease the merging procedure, a public statement (on the grub-devel
> mailing list, as requested from the mantainer) from the original author=
s
> of the code about the legality of this porting would be greatly appreci=
ated.
> Regards,

Specifically my main concern is that CDDL code might have been copied
when creating those files.


--------------enigFAC6C7A08114424DD448475A
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAlFlX5AACgkQNak7dOguQgk7EAD+OsqkpMHSHoti5bofJFqHuJAf
uzQjp5qy+WRdxfuDpSABALY4HOUk/JV7pqLwkmblYN87Ap75rqPLfgDCMwQKiaPY
=ykhk
-----END PGP SIGNATURE-----

--------------enigFAC6C7A08114424DD448475A--

