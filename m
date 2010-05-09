Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OB6ZI-0001Un-RW
	for mharc-grub-devel@gnu.org; Sun, 09 May 2010 09:29:16 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1OB6ZG-0001UH-Sd
	for grub-devel@gnu.org; Sun, 09 May 2010 09:29:14 -0400
Received: from [140.186.70.92] (port=41551 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OB6ZF-0001Th-C0
	for grub-devel@gnu.org; Sun, 09 May 2010 09:29:14 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OB6ZD-0005RB-A2
	for grub-devel@gnu.org; Sun, 09 May 2010 09:29:13 -0400
Received: from fg-out-1718.google.com ([72.14.220.153]:18790)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OB6ZD-0005R3-2F
	for grub-devel@gnu.org; Sun, 09 May 2010 09:29:11 -0400
Received: by fg-out-1718.google.com with SMTP id e12so1719986fga.12
	for <grub-devel@gnu.org>; Sun, 09 May 2010 06:29:09 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=GSgxDc3zjhaz5YEm7Eb+ie6jq5cU4A7maPJY+/tpJsY=;
	b=MfophmK2X8ymxDMRVzDJx9Ioumil6Tp+T/R/q9MBuSaj65wKjJFEay+cmOMvK2DinP
	CbbHWau5Wx75NX0uPzdOhgyJL0+IB1JYS9pIJbIe+JkU+Vnn7Vn0EdvchXFfO2SWED4a
	DRnY1WhihNxWWiQQpaIL6tn2wwx6+vOVUPUm8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=XxsyEdZr8pzBoEtmgbmDNIwXa+ORRDkmJLHE++UpFxcBBdovihRH/PUZ1gpo8+0R2l
	wTnztK2kqPiQR1YUYKzwPU8it499GTpWPTJ3R9X179XkWKGIae5RcwLQJKzFDQ6N8IpC
	SNqfwZaAXN7z8a7+OnEeBtKaZEIXYSGEItZo0=
Received: by 10.86.124.35 with SMTP id w35mr7380170fgc.49.1273411749653;
	Sun, 09 May 2010 06:29:09 -0700 (PDT)
Received: from debian.bg45.phnet (4-97.203-62.cust.bluewin.ch [62.203.97.4])
	by mx.google.com with ESMTPS id l19sm2057855fgb.27.2010.05.09.06.29.06
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sun, 09 May 2010 06:29:08 -0700 (PDT)
Message-ID: <4BE6B89F.1020406@gmail.com>
Date: Sun, 09 May 2010 15:29:03 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <4BE1D239.8090207@t-online.de>
In-Reply-To: <4BE1D239.8090207@t-online.de>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig35109525A7A7AEB10A79AAB5"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Fix grub.d/10_windows for Cygwin 1.7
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
X-List-Received-Date: Sun, 09 May 2010 13:29:15 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig35109525A7A7AEB10A79AAB5
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Christian Franke wrote:
> This change is already included in Cygwin package grub-1.98-2.
>

-
+  test -z "$needmap" || cat <<EOF
+	drivemap -s (hd0) \$root
+EOF
You can't be sure on script runtime that C: is on hd0. Ironically especia=
lly when drivemap is used.
But drivemap -s (hd0) (hd0) is a nop, so no harm done.
On the other hand Vista and 7 are incompatible with drivemap so you have =
to skip drivemap on those systems. Look at 30_os-prober.in:
      case ${LONGNAME} in
        Windows\ Vista*|Windows\ 7*)
        ;;
        *)
          cat << EOF
        drivemap -s (hd0) \${root}
EOF
        ;;
      esac


> --=20
> Regards,
> Christian Franke
>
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



--------------enig35109525A7A7AEB10A79AAB5
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAkvmuJ8ACgkQNak7dOguQgnqFwD/XhthjR/em6c+4qeZ83dExdaY
kWhosIFnd4Lxxc40YDgA/1qMyUSK1ZTelHLRJl3cyA0euKqFO4oqc80YzSfS1bUG
=+xGj
-----END PGP SIGNATURE-----

--------------enig35109525A7A7AEB10A79AAB5--


