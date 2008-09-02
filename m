Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KaZfP-0001bg-M9
	for mharc-grub-devel@gnu.org; Tue, 02 Sep 2008 13:27:47 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KaZfM-0001Z9-SQ
	for grub-devel@gnu.org; Tue, 02 Sep 2008 13:27:44 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KaZfK-0001Wm-JL
	for grub-devel@gnu.org; Tue, 02 Sep 2008 13:27:44 -0400
Received: from [199.232.76.173] (port=37631 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KaZfK-0001WT-8Y
	for grub-devel@gnu.org; Tue, 02 Sep 2008 13:27:42 -0400
Received: from ug-out-1314.google.com ([66.249.92.171]:45580)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <lordhabbit@gmail.com>) id 1KaZfI-0003X0-9R
	for grub-devel@gnu.org; Tue, 02 Sep 2008 13:27:41 -0400
Received: by ug-out-1314.google.com with SMTP id m2so2296830uge.17
	for <grub-devel@gnu.org>; Tue, 02 Sep 2008 10:27:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:subject:from:to:in-reply-to
	:references:content-type:date:message-id:mime-version:x-mailer;
	bh=+dfaLEOf417Agrs3m2RAJToNZ+HcxxvMXHb12AbJc54=;
	b=PjyelTIMr2S4VmQYzDVbarSDzFIRbRo0HhUjXu0ocm2Gn9r2/tbXRilCMMGhqHkwTd
	gckNB8+Q6M3n6Z4yVqRZoSzCkaKvQKFQuMJhEV7vCrPTrDV8Vu/V2c1qafYnfiNSMvbE
	0SJ9GK5bwQeU0q1JsJ83GJ3BQEdtvKYr7w4tM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=subject:from:to:in-reply-to:references:content-type:date:message-id
	:mime-version:x-mailer;
	b=R/B7hOQ143/ofs2+VtPBLvuRJPOX4fR7YsK8myZsQ1vjD+Z3PbWtg6ODmeS6xGISCJ
	U1rv3em7Uzm3XLXXVsozLncOmRrf2VIJC/t/ZS4fThiwSriB4PRh1/Gaz0W2Ajp0TpJM
	mzH5Ed2Sg3wV3PCP0aDU3L943jmPN9j0TANN8=
Received: by 10.66.241.13 with SMTP id o13mr4124607ugh.78.1220376457763;
	Tue, 02 Sep 2008 10:27:37 -0700 (PDT)
Received: from ?192.168.1.100? ( [213.37.137.93])
	by mx.google.com with ESMTPS id p39sm4845085ugd.47.2008.09.02.10.27.35
	(version=SSLv3 cipher=RC4-MD5); Tue, 02 Sep 2008 10:27:36 -0700 (PDT)
From: Javier =?ISO-8859-1?Q?Mart=EDn?= <lordhabbit@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1220373834.6359.42.camel@fz.local>
References: <1220373834.6359.42.camel@fz.local>
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="=-sajJ0GT+u7fo1JHGh1ec"
Date: Tue, 02 Sep 2008 19:30:27 +0200
Message-Id: <1220376627.23879.32.camel@localhost>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [RFC] make output of compiling a bit less verbose to make
	warnings more visible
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
X-List-Received-Date: Tue, 02 Sep 2008 17:27:45 -0000


--=-sajJ0GT+u7fo1JHGh1ec
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

El mar, 02-09-2008 a las 18:43 +0200, Felix Zielcke escribi=C3=B3:
> Hello,
>=20
> I think it would be good if the output from compiling wouldn't be that
> verbose.
> Just like on compiling the Linux kernel.
> It shows only something like:
>=20
> CC source.c
> LD built-in.o
> VDSO-SYM? bla
>=20
> instead of that whole `gcc -D GRUB_UTIL -o xx x.c ...' thing.
>=20
> I haven't bothered to check yet how complicated it would be to implement
> this but I think it would be better to ask first if you even like this
> idea :)
>=20
This was discussed earlier; some people argued about warnings and such,
and the OP said this would make warnings stand out _more_, not less.
After some more posts that I don't really remember the discussion died.
the link to the full thread is at [0].

I tried to implement the proposal myself, but modifying the Ruby file
that creates the *.mk files from the *.rmk files proved to be a royal
PITA. I recall I proposed a switch over to a more common tool as Python
and... western-rolling-ball-crossing-the-street. Feel free to try!

-Habbit

[0] http://lists.gnu.org/archive/html/grub-devel/2008-06/msg00248.html

--=-sajJ0GT+u7fo1JHGh1ec
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: Esta parte del mensaje =?ISO-8859-1?Q?est=E1?= firmada
	digitalmente

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iQIVAwUASL14MqSl+Fbdeo72AQKiIw//aDFqWn8HJM/On9QNl+yi7cII5+aXOEnj
7yr9QGTJOPMdN7Fpc6XpYX3wioKNkid8AgoDlDCW2r0JUvijnDEejLZcDt9JA0Mf
36i0vZkG1i7jEECFrkszaGg/Gc7pao/KIYYYzzBXJ1EilX65l8RkfKZvdJ98OSwY
ePfw632hxv/60VRFwykgLjy9jBaOHSdhX0bmd9qhE4GHMArFixIu7qx0vs/hFRWJ
i7AN9wCzAXeM+Y9fzMXnHB6H5+OTheCWnrEC7N7jlJqmS2aGuwsOzYfynO+ZofCZ
DgSG/6kjGiMBy4pgzKqHbEqkdBRasXEOdwr8+7r4008+A1Xu1QL283kls+yyVBw7
n2YNwF5qg85sU/jd0ocguAesyzYatc56y8paH47cpgrg1RJf/GYlunb3TWu3rGRn
JXOpFUWMmmU96nnfJ2PUe9Nfx3CYyByxzjKNoKbnWv5duiUZombvHGWcYq7q4yJG
b72oclle4z29zr9azgRt07afdLf3Mv7T1iGqlyxhN9wb1QKLP1hC4lIA0RBHmD5m
QRHAL1/9jhfk8l06nKGMZo+vaWuv13W7reGsDcK5ifflTGHcLffjoVQxOECELd4F
YFtb3bjtuuD4NepZY9ncKy5H9ysAPjCN6+UwgpP6a/NjJOXD7IzDohbr/t/Zek7h
XtOwqNldgRk=
=ACZt
-----END PGP SIGNATURE-----

--=-sajJ0GT+u7fo1JHGh1ec--



