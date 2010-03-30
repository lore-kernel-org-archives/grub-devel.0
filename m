Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Nwbv7-0007fJ-FJ
	for mharc-grub-devel@gnu.org; Tue, 30 Mar 2010 09:55:53 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Nwbv5-0007eZ-KA
	for grub-devel@gnu.org; Tue, 30 Mar 2010 09:55:51 -0400
Received: from [140.186.70.92] (port=56184 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Nwbv0-0007a9-3f
	for grub-devel@gnu.org; Tue, 30 Mar 2010 09:55:50 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1Nwbuv-0004Xq-TB
	for grub-devel@gnu.org; Tue, 30 Mar 2010 09:55:45 -0400
Received: from fg-out-1718.google.com ([72.14.220.158]:49110)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1Nwbuv-0004XR-Nc
	for grub-devel@gnu.org; Tue, 30 Mar 2010 09:55:41 -0400
Received: by fg-out-1718.google.com with SMTP id d23so84124fga.12
	for <grub-devel@gnu.org>; Tue, 30 Mar 2010 06:55:40 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:x-enigmail-version:content-type;
	bh=WXtH0lpPdRm/O1kRd5UD5HYbkZXAnMoln9njPn11RXM=;
	b=SpDkwrxj/gHLd6BpQaYXaYjFc2KQP64FCxWk/tpz435Inrh+8VRpaGaW7nLhvrhp1f
	G8U6sYSY2vSpU2QXhr8uqnjitfwPFrAw7TG1VOgNmRSxOeI9ip4t9bCGflBSYkMGbmud
	jWyhR+RRrOSBLB1FCt7ZDLBjgX3283TZL5yiY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject
	:x-enigmail-version:content-type;
	b=R0BTCkeFFPZWtYLR6GcWvK97HVKCJ8FlgZthzf8rHxl6D4kjLm0TLK5n+6dpER4aMD
	RiMOvVKV96wnqLQiFB5PP6PsTfjhNiyFFhaVfBNLTLv17bIuO6UHljPx9R2Ca9JBp6N8
	skkBB5l1A7rgI7pk7myq+tl93D3RXwP5J7Irc=
Received: by 10.87.47.25 with SMTP id z25mr3961079fgj.13.1269957339523;
	Tue, 30 Mar 2010 06:55:39 -0700 (PDT)
Received: from debian.bg45.phnet (public-docking-hg-4-249.ethz.ch
	[129.132.244.249])
	by mx.google.com with ESMTPS id d4sm1369841fga.0.2010.03.30.06.55.38
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Tue, 30 Mar 2010 06:55:38 -0700 (PDT)
Message-ID: <4BB202D2.80208@gmail.com>
Date: Tue, 30 Mar 2010 15:55:30 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig66C0F562DCB98A371DF1A32C"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Advanced rendering in experimental
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 30 Mar 2010 13:55:52 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig66C0F562DCB98A371DF1A32C
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hello, I've just merged some more rendering support into experimental.
Now kernel is limited to ascii and whole unicode support is moved to
normal.mod. This allows size reduction and having less limits on size of
unicode support
-RTL scripts like Arabic, Hebrew, Syriac, N'ko and Thaana including
shaping and vocalisations are supported. But ligatures aren't supported
yet. So instead of =D8=B3=D9=84=D8=A7=D9=85  you will get =D8=B3=D9=84=E2=
=80=8D=E2=80=8C=E2=80=8D=D8=A7=D9=85 .
-Added support for common types of diacritics so combining characters
should mostly work
-Better word wrapping and line counting
I haven't read read all the Unicode documents andcomments of the type
"sequence A+B+C" is rendered incorrectly are welcome as long as it's not
about yet unsupported type of script (e.g. Indic scripts)

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig66C0F562DCB98A371DF1A32C
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAkuyAtkACgkQNak7dOguQgkgiAD/dKSuvg05AIimzigL0SFRNNLu
zTlsJY8jk6lHbGGznocBAITUBbqsn2NF4IAgnbMXDnv/NsWiFnoVfkU0Vu8vTlQR
=VmAL
-----END PGP SIGNATURE-----

--------------enig66C0F562DCB98A371DF1A32C--


