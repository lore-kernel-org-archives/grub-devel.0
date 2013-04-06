Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UOZA9-0007sC-HH
	for mharc-grub-devel@gnu.org; Sat, 06 Apr 2013 15:52:33 -0400
Received: from eggs.gnu.org ([208.118.235.92]:54450)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UOZA1-0007r8-BC
	for grub-devel@gnu.org; Sat, 06 Apr 2013 15:52:31 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UOZ9t-0003w2-UV
	for grub-devel@gnu.org; Sat, 06 Apr 2013 15:52:25 -0400
Received: from mail-ee0-f51.google.com ([74.125.83.51]:61023)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UOZ9t-0003vj-LN
	for grub-devel@gnu.org; Sat, 06 Apr 2013 15:52:17 -0400
Received: by mail-ee0-f51.google.com with SMTP id c4so1741109eek.38
	for <grub-devel@gnu.org>; Sat, 06 Apr 2013 12:52:16 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:message-id:date:from:user-agent:mime-version:to:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	bh=f+3dtvaYdi4nv4BmPtB7LJ45nPcLcv+MBAgxrUg0azE=;
	b=kH6GrM0BpxSkWj2XIlqCzVjMZklErTziKwO0cuiSkdtpjoOsnAiT3RzczNSnIKEvWM
	FWijdJKbZBaD9AlKfkcsoRgkOJveMaLVU5dUQ4wklLxJDmOf6QAxxHh0TVT3hmE/UTho
	eoZ+EABCQ1k0HPxsFoNLtmAhHQMPyJiDbELXn9cmpmW6J4GCH5+1whR5ho8K9PizwkXn
	5ed7yEhIfbejHLqelH6OW6y8aymre5SWksM8cjaaaEkl19XjYTL6dnrQXunrBLmMW3Nr
	WLrTHahi7s7zcbhuTptLZkqqqYqaX0hhwfFWxCeZ410gIeIFwRqv2Xyxjr2u5gt+TA3A
	R3Bg==
X-Received: by 10.14.4.69 with SMTP id 45mr32689432eei.0.1365277936771;
	Sat, 06 Apr 2013 12:52:16 -0700 (PDT)
Received: from debian.x201.phnet (245-188.1-85.cust.bluewin.ch. [85.1.188.245])
	by mx.google.com with ESMTPS id bk42sm4416712eeb.3.2013.04.06.12.52.16
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sat, 06 Apr 2013 12:52:16 -0700 (PDT)
Message-ID: <51607CEF.2030408@gmail.com>
Date: Sat, 06 Apr 2013 21:52:15 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.12) Gecko/20130116 Icedove/10.0.12
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] reimplement grub-reboot to nor depend on
	GRUB_DEFAULT=saved
References: <1359536919-25986-1-git-send-email-arvidjaar@gmail.com>
In-Reply-To: <1359536919-25986-1-git-send-email-arvidjaar@gmail.com>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigBDC49C696597C9E5D654D720"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 74.125.83.51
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
X-List-Received-Date: Sat, 06 Apr 2013 19:52:32 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigBDC49C696597C9E5D654D720
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 30.01.2013 10:08, Andrey Borzenkov wrote:

> +   savenev next_entry
> +   savenev next_entry

Have you actually tested this patch? This is not a correct comand name.


--------------enigBDC49C696597C9E5D654D720
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAlFgfO8ACgkQNak7dOguQgm40wEAwexkelLjc41b91PRPcOtRMvg
7ULnKpYiIIQQnhL5X5YA/jPCS95MImh/eApxKxmbQoQ2+6C+p4ybEprQfVHIe1Cu
=xtBC
-----END PGP SIGNATURE-----

--------------enigBDC49C696597C9E5D654D720--

