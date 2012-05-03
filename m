Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SQ3nn-000318-FM
	for mharc-grub-devel@gnu.org; Thu, 03 May 2012 17:43:07 -0400
Received: from eggs.gnu.org ([208.118.235.92]:53845)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SQ3nk-00030m-4g
	for grub-devel@gnu.org; Thu, 03 May 2012 17:43:05 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SQ3ni-0007VA-DM
	for grub-devel@gnu.org; Thu, 03 May 2012 17:43:03 -0400
Received: from mail-wi0-f177.google.com ([209.85.212.177]:39539)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SQ3ni-0007Un-3k
	for grub-devel@gnu.org; Thu, 03 May 2012 17:43:02 -0400
Received: by wibhj13 with SMTP id hj13so644245wib.12
	for <grub-devel@gnu.org>; Thu, 03 May 2012 14:43:00 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=orrYtPeDRfIjlcJVfmD7ukrdc8YEE13lvxRzKEnf5Y8=;
	b=if4ffMRCzxXsCmZtxAj/gLzxB/3HKSJLP4dqz2t2WZiEsy3d6dmugPDaZVpRfM5Oiq
	Q5JtRon6dHo5hq1AyPN3HD3fXyxxcyyO53uyGzlvlUyjEa8sKxP3x4iPJnw+naYg2jXN
	NN7ejA9caC0WdhR2HB7tTH8VyQ953CwoPmqqPi3JQ/IKqtR4CAYGIAq1MB1p7UoJBTag
	CCYGuCrZxpJiFzXve+jYX0K7fQ6cpKEQvhfJXNwztm49QMX6RB98PzG09Q73NKYtqwZt
	T7vWrwUxbtiO3ddhvidjIqhuGp9KAFhTAnD8PfgH3cC2VZk3Ve8MGKWHER7z5geKQKUn
	phTQ==
Received: by 10.180.80.104 with SMTP id q8mr6869752wix.14.1336081380058;
	Thu, 03 May 2012 14:43:00 -0700 (PDT)
Received: from debian.x201.phnet (93-234.197-178.cust.bluewin.ch.
	[178.197.234.93])
	by mx.google.com with ESMTPS id ca3sm9419wib.6.2012.05.03.14.42.57
	(version=TLSv1/SSLv3 cipher=OTHER);
	Thu, 03 May 2012 14:42:58 -0700 (PDT)
Message-ID: <4FA2FBE0.9070603@gmail.com>
Date: Thu, 03 May 2012 23:42:56 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.3) Gecko/20120329 Icedove/10.0.3
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: [PATCH,HURD] Fix grub-probe with userland partition support
References: <20120424171358.GT4433@type.famille.thibault.fr>
	<4F9709A9.6090707@gmail.com>
	<20120424222110.GD29782@type.famille.thibault.fr>
	<4F9729BE.1060105@gmail.com>
	<20120424235202.GX29782@type.famille.thibault.fr>
	<4F973E02.9020700@gmail.com>
	<20120425002736.GB29782@type.famille.thibault.fr>
	<4F97B7AB.90400@gmail.com>
	<20120425093721.GX29782@type.famille.thibault.fr>
	<4F9AE957.1050209@gmail.com>
	<20120430185846.GA11980@type.famille.thibault.fr>
In-Reply-To: <20120430185846.GA11980@type.famille.thibault.fr>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigCA81EDEA7266624616663EE0"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.212.177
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
X-List-Received-Date: Thu, 03 May 2012 21:43:05 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigCA81EDEA7266624616663EE0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 30.04.2012 20:58, Samuel Thibault wrote:
> Here is an updated patch.
>
> Samuel
Committed.
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigCA81EDEA7266624616663EE0
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk+i++AACgkQNak7dOguQgkBVQEAoJN6HZ+0gJCh+ZM2AtKutUmD
I8CzSyckdWGVbpJI7mwBAL5iEPMYskKdnsp6YAuUcc+/LfMl80umiBa2yROqCCA6
=7STc
-----END PGP SIGNATURE-----

--------------enigCA81EDEA7266624616663EE0--

