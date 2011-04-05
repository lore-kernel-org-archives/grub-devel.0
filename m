Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q79w3-0005gH-I8
	for mharc-grub-devel@gnu.org; Tue, 05 Apr 2011 13:20:59 -0400
Received: from [140.186.70.92] (port=44203 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q79w1-0005eX-Dr
	for grub-devel@gnu.org; Tue, 05 Apr 2011 13:20:58 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Q79vz-0005Eo-P5
	for grub-devel@gnu.org; Tue, 05 Apr 2011 13:20:57 -0400
Received: from mail-bw0-f41.google.com ([209.85.214.41]:54800)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Q79vz-0005E9-JN
	for grub-devel@gnu.org; Tue, 05 Apr 2011 13:20:55 -0400
Received: by bwz17 with SMTP id 17so571439bwz.0
	for <grub-devel@gnu.org>; Tue, 05 Apr 2011 10:20:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:cc:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=TuvtKy7MT5mIKianzLMtRz7pD6bTmizVS4AANOsZptI=;
	b=I+YF7suq1W8oA49YVJW3/PMCyEizt2qMaRXOpuN6BQTqMkCezOiAc1eo/pw/0qCs9I
	bgyEO+T0pIf27OAFHO7k5kFmq+7nNZ5eigT4dRJHMDjh6IGHLzFLJ7RFmOXEHTB8l4UZ
	os5ljZAjNDP66FxOSWV+A5tTvg95LNjxlUDPQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	b=UTAjLM5Rnid4ltdcKWNhr44WVmjmHU71DQKnC7fj1Lbvpkg3v0AligazoCSGHY69d6
	ZvQ/hn2/lfsfd4urbQX7i7XygHMw6IeXvQc9kC/Yy6ZwW1rtNKpu2P+xRHtkzr8VY9Wi
	Kg+5f+luijnIoWj8VEnyIe2L5B8408VPZ3NB0=
Received: by 10.204.81.203 with SMTP id y11mr1330337bkk.124.1302024054581;
	Tue, 05 Apr 2011 10:20:54 -0700 (PDT)
Received: from debian.x201.phnet (gprs31.swisscom-mobile.ch [193.247.250.31])
	by mx.google.com with ESMTPS id x6sm3885028bkv.0.2011.04.05.10.20.52
	(version=TLSv1/SSLv3 cipher=OTHER);
	Tue, 05 Apr 2011 10:20:53 -0700 (PDT)
Message-ID: <4D9B4F63.6000906@gmail.com>
Date: Tue, 05 Apr 2011 19:20:35 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.15) Gecko/20110402 Iceowl/1.0b2 Icedove/3.1.9
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <4D9B45B9.1080301@redepontocerto.com.br>
In-Reply-To: <4D9B45B9.1080301@redepontocerto.com.br>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigBF5BECE48EBA49D31397D33E"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.214.41
Cc: "gilson.santos@redepontocerto.com.br" <gilson.santos@redepontocerto.com.br>
Subject: Re: Grub-devel Digest, Vol 86, Issue 9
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
X-List-Received-Date: Tue, 05 Apr 2011 17:20:58 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigBF5BECE48EBA49D31397D33E
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 05.04.2011 18:39, gilson.santos@redepontocerto.com.br wrote:
>
> Ok, Collin
>
> So a think in use "lspci" because my two motherboard is not equal, the
> chipset and video card is different, but i think to use "lswh" i not
> shure about it works, in GRUB legancy i not see any commands for help
> with to create a performs conditions

Please don't double post. It only decreases the chances of receiving answ=
er.

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigBF5BECE48EBA49D31397D33E
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk2bT2MACgkQNak7dOguQgnE/QD/YZOyjL/3tCiMkbp7pxFid1Js
Teyi8LVX8DhEpfrURIQA/A5h35jz5pjAzwbBsYAmA/lpsxEuBkrsBNPhms2cK/Qe
=h02Y
-----END PGP SIGNATURE-----

--------------enigBF5BECE48EBA49D31397D33E--

