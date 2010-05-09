Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OB6QL-0006xu-56
	for mharc-grub-devel@gnu.org; Sun, 09 May 2010 09:20:01 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1OB6QJ-0006xe-Kc
	for grub-devel@gnu.org; Sun, 09 May 2010 09:19:59 -0400
Received: from [140.186.70.92] (port=60253 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OB6QH-0006xW-B2
	for grub-devel@gnu.org; Sun, 09 May 2010 09:19:58 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OB6QG-0004LV-4r
	for grub-devel@gnu.org; Sun, 09 May 2010 09:19:57 -0400
Received: from fg-out-1718.google.com ([72.14.220.152]:36592)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OB6QG-0004LM-0B
	for grub-devel@gnu.org; Sun, 09 May 2010 09:19:56 -0400
Received: by fg-out-1718.google.com with SMTP id e12so1718412fga.12
	for <grub-devel@gnu.org>; Sun, 09 May 2010 06:19:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=EBkv+45UFvm0yEL4wpwKQTIXPWv+uMYCNUXkI8mnOV8=;
	b=czMp4gAZDMh/6uSdmkJidgLUKUOHqR58OV7xHFarrKZMtW+Vw93VjtcRBrlsjo10bH
	3bRWIhe8mW5b1uOTqAtjIP4BOXvoIZEhhuBgXVwTNozNBQPH5z4CU3W4KywnrC6s2DxA
	SBHgiuShabbyxX5sieZmWP3l/bM1cVM+VJ07I=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=IeFUw8+qXz94UzzEMYCkLhDK/ADXnZ0gtwc19eYA5MlvuiX/vkuIEWN876NzfHKakV
	Jar1+nTyiRzWm1TtdZdCIeE0YuXjmFWSlohPhTr5dyXQMUksZg6fiLMHwF3QpKqvm0nr
	8VcAOARzcmRpGY3PfCqCoreSgADNnMVnt3N5A=
Received: by 10.87.73.1 with SMTP id a1mr7639786fgl.17.1273411195285;
	Sun, 09 May 2010 06:19:55 -0700 (PDT)
Received: from debian.bg45.phnet (4-97.203-62.cust.bluewin.ch [62.203.97.4])
	by mx.google.com with ESMTPS id l12sm2399637fgb.12.2010.05.09.06.19.54
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sun, 09 May 2010 06:19:54 -0700 (PDT)
Message-ID: <4BE6B679.9090105@gmail.com>
Date: Sun, 09 May 2010 15:19:53 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <x2xd019d53c1005050156k93d26c57p3536efe7ca92467@mail.gmail.com>
In-Reply-To: <x2xd019d53c1005050156k93d26c57p3536efe7ca92467@mail.gmail.com>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigFB2961D3C5085B66F81CE0B1"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Remove grub_script_cmdblock
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 09 May 2010 13:19:59 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigFB2961D3C5085B66F81CE0B1
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

BVK Chaitanya wrote:
> Hi,
>
>
> Attached patch removes grub_script_cmdblock struct from GRUB script
> code.  It is useless and doesn't provide any benefits.  Also,
> functions that deal with list of commands are now renamed to use
> _cmdlist suffix.
>
>  =20
ok for exp
>  =20
> -----------------------------------------------------------------------=
-
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigFB2961D3C5085B66F81CE0B1
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAkvmtnkACgkQNak7dOguQglKJAEAsO3WWuGnVkTUr8xDKDdFOTaK
yW8KZntutf/A7c8ht/oA/RjPvKAjLsOKOcOMDOiojYCIRRnrXGIVvCUcE2lAgnnn
=C7IA
-----END PGP SIGNATURE-----

--------------enigFB2961D3C5085B66F81CE0B1--


