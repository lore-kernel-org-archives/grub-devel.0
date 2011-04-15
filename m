Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QAd0V-0006O6-W9
	for mharc-grub-devel@gnu.org; Fri, 15 Apr 2011 02:59:56 -0400
Received: from eggs.gnu.org ([140.186.70.92]:51183)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QAd0U-0006Nz-Ni
	for grub-devel@gnu.org; Fri, 15 Apr 2011 02:59:55 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QAd0T-0002EY-OD
	for grub-devel@gnu.org; Fri, 15 Apr 2011 02:59:54 -0400
Received: from mail-wy0-f169.google.com ([74.125.82.169]:44234)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QAd0T-0002EK-Hv
	for grub-devel@gnu.org; Fri, 15 Apr 2011 02:59:53 -0400
Received: by wyf19 with SMTP id 19so2445334wyf.0
	for <grub-devel@gnu.org>; Thu, 14 Apr 2011 23:59:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=aQeLL4sDhnhEl0EqjzclcC6FKAOqiaU0zp+2EpoAgBg=;
	b=kGqv01sPhOuAmSEgU5rDyNocPUrJxkP0kKoy8CLoUGyf43WytGvUPKVr7oe8znAvSG
	Un+fj/OI9j5uqeTXk9ephYgPc7XwyKuhGULC6ph/1xv5L/48dNDmWlzJID7MIHPCYeuw
	C4apNadwiUWAKwRWgN3orfkMh/Ewsg33gb8RQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=R/a5dzSoRlughURfnXEn4yVfH1A+Wp8xqzhuAC5s5iN6rZjKqG/hyg8zLIG86E5dGa
	2cXeLg1pYxJppHre/d4XxhuMLUFJmKVunsIGOrcO1YBbM2EAwyOBwgqjQv9DUFJd7Pwh
	6/25weiCQXUW/U/i7Xsgt3TnNXRjcEF+ROFBk=
Received: by 10.216.142.221 with SMTP id i71mr1584741wej.93.1302850792513;
	Thu, 14 Apr 2011 23:59:52 -0700 (PDT)
Received: from debian.x201.phnet (gprs15.swisscom-mobile.ch [193.247.250.15])
	by mx.google.com with ESMTPS id
	j49sm1134929wer.38.2011.04.14.23.59.50
	(version=TLSv1/SSLv3 cipher=OTHER);
	Thu, 14 Apr 2011 23:59:51 -0700 (PDT)
Message-ID: <4DA7ECE2.4060906@gmail.com>
Date: Fri, 15 Apr 2011 08:59:46 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.15) Gecko/20110402 Iceowl/1.0b2 Icedove/3.1.9
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: Recovery Partitions
References: <mailman.154.1302710422.11976.grub-devel@gnu.org>
	<900682.51580.qm@web24103.mail.ird.yahoo.com>
In-Reply-To: <900682.51580.qm@web24103.mail.ird.yahoo.com>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig2309E6D98AC5E22640D5D60F"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.169
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 15 Apr 2011 06:59:55 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig2309E6D98AC5E22640D5D60F
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 15.04.2011 08:01, Tom Davies wrote:
> Hi :)
> Could grub2 give a menu item for Recovery Partitions?  It finds
> Windows on sda2 on Ntfs but not the Windows Recovery Partition on sda1
> on Fat16?  Could i edit the menu "on the fly" as i might have done
> with grub legacy or would the prober thing need editing?
You can go to GRUB command line with 'c' or edit any entry with 'e'. You
can add custom entries to /boot/grub/custom.cfg
As for OS probing, os-prober isn't maintained by us but by debian-boot te=
am
> Apols for the broken way Yahoo sends emails btw.  I have tried
> complaining to them and once found an obscure way of breaking my
> emails to everyone else except mailing lists but it was not viable.
Then boycott a service which doesn't serve anything.
> So, apols and regards from
> Tom :)
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig2309E6D98AC5E22640D5D60F
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk2n7OIACgkQNak7dOguQglyDAEAgAiKw1bhMuT7xnywRu8ZNQfd
A0rAKONyS/yyATORfrQBAK3S8E98+UxwVQzCoFD+YcnGQGDj+FsdW4v15TWq7kOr
=OIYQ
-----END PGP SIGNATURE-----

--------------enig2309E6D98AC5E22640D5D60F--

