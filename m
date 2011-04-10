Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q8ulN-000717-EY
	for mharc-grub-devel@gnu.org; Sun, 10 Apr 2011 09:33:13 -0400
Received: from [140.186.70.92] (port=46772 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q8ulL-0006zT-Ad
	for grub-devel@gnu.org; Sun, 10 Apr 2011 09:33:12 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Q8ulK-00069W-9M
	for grub-devel@gnu.org; Sun, 10 Apr 2011 09:33:11 -0400
Received: from mail-ww0-f41.google.com ([74.125.82.41]:35720)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Q8ulK-00069J-03
	for grub-devel@gnu.org; Sun, 10 Apr 2011 09:33:10 -0400
Received: by wwi18 with SMTP id 18so1922922wwi.0
	for <grub-devel@gnu.org>; Sun, 10 Apr 2011 06:33:08 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:cc:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=rAShO4jtyxgfq6LP24deI/QwZ686MbCwcWFgVGFPYqA=;
	b=AP3ycESg9LgnZd2NifBFWoTRZVd5L7j8eNn6jH4au3wdZeAtK4n1tkCIQafndZKD0V
	SfT2Y3CLYUjCGJxNRsrl4EIFYlK1kwsyZFcE0Rw0C3zaktQxw06GxwhbKeXBRndQ1i7c
	yaZYp1ioxDuD86TOqWRF9gvVPLmlFNQdwehhI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	b=jlbZOsp1itvcT/pVHWr0lgkhAEZ9A9U+hQ3YHxynkpAPOcZJn8l6vhcKDoA3pJMBsE
	+RTndq1W1KflZ1RJvTO93Cd63qrYYWuAP/0F10SN+VRVQVNg1xT/CvsGQ4SQE1thyLOr
	+b0JV+VKDFB5wZK7dSwNXANW1HplR91L4ogEE=
Received: by 10.216.179.133 with SMTP id h5mr1617112wem.69.1302442387232;
	Sun, 10 Apr 2011 06:33:07 -0700 (PDT)
Received: from debian.x201.phnet (138-42.62-81.cust.bluewin.ch [81.62.42.138])
	by mx.google.com with ESMTPS id
	z50sm2186496weq.23.2011.04.10.06.33.04
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sun, 10 Apr 2011 06:33:05 -0700 (PDT)
Message-ID: <4DA1B18D.7060005@gmail.com>
Date: Sun, 10 Apr 2011 15:33:01 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.15) Gecko/20110402 Iceowl/1.0b2 Icedove/3.1.9
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <1302008107.14852.20.camel@alexander>	<4D9B6A7D.4090306@gmail.com>	<1302031960.30533.7.camel@localhost>	<4D9B7692.2020309@gmail.com>
	<20110405205306.GJ9163@riva.ucam.org>	<4D9B8959.4090504@gmail.com>
	<1302103913.4698.4.camel@localhost>	<4D9F1141.7090504@gmail.com>
	<1302359531.3199.3.camel@localhost>
In-Reply-To: <1302359531.3199.3.camel@localhost>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigE78C3369C5E837B87461BE5B"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.41
Cc: Debian Bug Tracking System <control@bugs.debian.org>
Subject: Re: [PATCH] add proper variable quoting to grub-mkconfig_lib (Debian
 bug #612417)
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
X-List-Received-Date: Sun, 10 Apr 2011 13:33:12 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigE78C3369C5E837B87461BE5B
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

tag 612417 fixed-upstream
thanks
On 09.04.2011 16:32, Alexander Kurtz wrote:
> Am Freitag, den 08.04.2011, 15:44 +0200 schrieb Vladimir '=CF=86-coder/=
phcoder' Serbinenko:
>> The (big) patch is mostly fine except:
>> -Please don't add brances where not needed
>> -Please don't add quoting to constants like x since x or "x" are
>> strictly identical.
> Better now?
>
Committed, thanks.
> Best regards
>
> Alexander Kurtz
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigE78C3369C5E837B87461BE5B
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk2hsY0ACgkQNak7dOguQgnt6AD7BrwISlybGi3E1xTm9sKkoG5l
CeQ0JmcOmM2YBN9C2IMA/3/UkS4dHEty9m8nT/HMbNs93/M4grTKdIHtkjQ0UZMv
=6eBb
-----END PGP SIGNATURE-----

--------------enigE78C3369C5E837B87461BE5B--

