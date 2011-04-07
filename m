Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q7ol5-0004jN-84
	for mharc-grub-devel@gnu.org; Thu, 07 Apr 2011 08:56:23 -0400
Received: from [140.186.70.92] (port=53845 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q7ol2-0004jA-Op
	for grub-devel@gnu.org; Thu, 07 Apr 2011 08:56:22 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Q7ol1-0004oO-JV
	for grub-devel@gnu.org; Thu, 07 Apr 2011 08:56:20 -0400
Received: from mail-fx0-f41.google.com ([209.85.161.41]:59779)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Q7ol1-0004oK-FC
	for grub-devel@gnu.org; Thu, 07 Apr 2011 08:56:19 -0400
Received: by fxm18 with SMTP id 18so2037484fxm.0
	for <grub-devel@gnu.org>; Thu, 07 Apr 2011 05:56:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:cc:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=w5quzyRTMmKjczIt6EYvnx+hHhCR+pUsOIb/rJQ9+NA=;
	b=VGyI7AjJyG83wtl3R/zdt+RFNQE6lcZ1VHxTULYsG4xpubvcVUr8+z2N3z19f38TJP
	BMY6ncsvA9AZFvUZV/0T7VlPWt7ljD/Ko2+7P02tPWaKrcrrQyykTFv442hv00VRjbh8
	LQfuHZBiDgEM635rltJJXQU+XuEY3NK9XBPl4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	b=lN/oXinHKyW4uJ14F39LjL8WJuq8dkiWxRn9inRHT+BKPYmWljnV/QYjWQZzzzttSt
	yKEZFZSIJBDh312WZauVsZNCBLi6oOVS6LDjy83PBFbJLsobLe2jBIG7uCFEfQE6Tk5Y
	g1sdvSMZDVIXfKXAX5aqrHyCe3154GmUhBB84=
Received: by 10.223.107.73 with SMTP id a9mr846804fap.106.1302180978216;
	Thu, 07 Apr 2011 05:56:18 -0700 (PDT)
Received: from debian.x201.phnet (gprs57.swisscom-mobile.ch [193.247.250.57])
	by mx.google.com with ESMTPS id 17sm478665far.19.2011.04.07.05.56.14
	(version=TLSv1/SSLv3 cipher=OTHER);
	Thu, 07 Apr 2011 05:56:15 -0700 (PDT)
Message-ID: <4D9DB463.20903@gmail.com>
Date: Thu, 07 Apr 2011 14:56:03 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.15) Gecko/20110402 Iceowl/1.0b2 Icedove/3.1.9
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <87r59efek1.fsf@frosties.localnet>
In-Reply-To: <87r59efek1.fsf@frosties.localnet>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig1820012A4A6E6785BF6622F0"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.161.41
Cc: Goswin von Brederlow <goswin-v-b@web.de>
Subject: Re: Would a cleanup+extending of docs/multiboot.h be acceptable?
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
X-List-Received-Date: Thu, 07 Apr 2011 12:56:22 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig1820012A4A6E6785BF6622F0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 07.04.2011 14:09, Goswin von Brederlow wrote:
> Hi,
>
> I've been working on a 32bit->64bit trampoline based on the example
> kernel that just switches to 64bit mode and executes a real kernel
> passed as module. As real kernel I want to use grubs example kernel as
> well to just verify the multiboot infos passed through the trampoline
> are intact.
Please don't use outdated code as base. Now we work on multiboot2 and
before just "let's replace all 32 with 64" some things like page table
need to be du=C3=AEscussed. Please start a discussion thread for those

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig1820012A4A6E6785BF6622F0
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk2dtGMACgkQNak7dOguQglFaAD+NvGZXUakrfs34PVoo1ztFkDf
e0cWe1QNPWGmN3VjR0MA/0DIiwXHR3JNh29v/lT5OA3CoxlJsXmZBQZp646PivSY
=aSmv
-----END PGP SIGNATURE-----

--------------enig1820012A4A6E6785BF6622F0--

