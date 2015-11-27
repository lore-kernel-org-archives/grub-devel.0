Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1a2Gwd-00067d-OR
	for mharc-grub-devel@gnu.org; Fri, 27 Nov 2015 06:12:03 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59462)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1a2Gwa-00063B-BB
	for grub-devel@gnu.org; Fri, 27 Nov 2015 06:12:01 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1a2GwU-0006ym-Qc
	for grub-devel@gnu.org; Fri, 27 Nov 2015 06:12:00 -0500
Received: from mail-wm0-x236.google.com ([2a00:1450:400c:c09::236]:33239)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1a2GwU-0006yf-Jm
	for grub-devel@gnu.org; Fri, 27 Nov 2015 06:11:54 -0500
Received: by wmec201 with SMTP id c201so65687076wme.0
	for <grub-devel@gnu.org>; Fri, 27 Nov 2015 03:11:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to:content-type;
	bh=lAwWZnSjmBJEcr3y/OrbTzGd1pO7j1Az3YxFGoy/gOo=;
	b=AoQnAE5yaHH7+8pGoSzq0G7ve9LZKWemt5woUCghVTreMqO5coLaP8iHwYGCSNKdpy
	pUzAV/3y4vPhDc7cnjkZX2l2VdtxqApe/1pRnGzbvpzoyqrzSf1Q6UvpT19hTp+dnaLT
	RWoRGddFj43MHlBAaFziOmAjOQNbX0Fvrt5TTfTVrQ37/15wic0tzUEz8bjfox7GKc8B
	SvHs2LEKVu9WxJQ3Kfa7bKkebZynCP789CE6uCok2F1JEHOD/5aB9YtdFLDt5Nwrn9m6
	MjCvxGLRolM9mSvH6D4QazYMwzpTAndJtHxiiZIlmoT+W9Cs82bSsOnnHBKahQ1uIJkv
	qHTQ==
X-Received: by 10.28.188.67 with SMTP id m64mr9443867wmf.60.1448622714008;
	Fri, 27 Nov 2015 03:11:54 -0800 (PST)
Received: from ?IPv6:2620:0:105f:fd00:a2a8:cdff:fe64:b3b5?
	([2620:0:105f:fd00:a2a8:cdff:fe64:b3b5])
	by smtp.gmail.com with ESMTPSA id a63sm6970174wmc.5.2015.11.27.03.11.53
	for <grub-devel@gnu.org> (version=TLSv1/SSLv3 cipher=OTHER);
	Fri, 27 Nov 2015 03:11:53 -0800 (PST)
Subject: Re: flex version
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <BLU436-SMTP79119ED68DBE5E0870412DB5100@phx.gbl>
	<56482583.9050908@gmail.com>
From: =?UTF-8?Q?Vladimir_'=cf=86-coder/phcoder'_Serbinenko?=
	<phcoder@gmail.com>
Message-ID: <56583A78.9080908@gmail.com>
Date: Fri, 27 Nov 2015 12:11:52 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:38.0) Gecko/20100101
	Icedove/38.3.0
MIME-Version: 1.0
In-Reply-To: <56482583.9050908@gmail.com>
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="03sSn8dBU2Eah8U87SFmpoRts4qxNhasw"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c09::236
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
X-List-Received-Date: Fri, 27 Nov 2015 11:12:01 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--03sSn8dBU2Eah8U87SFmpoRts4qxNhasw
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Andrei, could you please commit this patch?
On 15.11.2015 07:26, Andrei Borzenkov wrote:
> 14.11.2015 19:22, Peter Cheung =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>> hi
>>     my flex in mac is installed using macports.
>>
>> $flex --version
>> flex 2.5.35 Apple(flex-31)
>>
>> And the line in configure fail
>>
>> version=3D`$LEX --version | $AWK '{ split($NF,x,"."); print
>> x[1]*10000+x[2]*100+x[3]; }=E2=80=99`
>>
>> Better to change it to:
>>
>> version=3D`$LEX --version | sed 's/flex //'|sed 's/ .*//'| $AWK '{
>> split($NF,x,"."); print x[1]*10000+x[2]*100+x[3]; }=E2=80=99`
>>
>=20
> Does attached patch help?
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



--03sSn8dBU2Eah8U87SFmpoRts4qxNhasw
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2

iF4EAREKAAYFAlZYOngACgkQmBXlbbo5nOtn9gD+NNQhPcWlyGfb7D9pwrP40atv
WW6BdruKHxwzCyLdVzcA/jhRqubnk8k35KVPzlZ3z7Hwk/5Wt0S/RdYhEDmTTQ1Y
=3CHC
-----END PGP SIGNATURE-----

--03sSn8dBU2Eah8U87SFmpoRts4qxNhasw--

