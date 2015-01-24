Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YF5ru-0002sW-Nm
	for mharc-grub-devel@gnu.org; Sat, 24 Jan 2015 13:55:38 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39180)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YF5rr-0002sQ-TQ
	for grub-devel@gnu.org; Sat, 24 Jan 2015 13:55:36 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YF5rq-0003qX-Ow
	for grub-devel@gnu.org; Sat, 24 Jan 2015 13:55:35 -0500
Received: from mail-we0-x22f.google.com ([2a00:1450:400c:c03::22f]:53185)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YF5rq-0003qT-GY
	for grub-devel@gnu.org; Sat, 24 Jan 2015 13:55:34 -0500
Received: by mail-we0-f175.google.com with SMTP id p10so2848064wes.6
	for <grub-devel@gnu.org>; Sat, 24 Jan 2015 10:55:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=/btUUv2kpNqbfh+FIPhXm/htdiiwH67lSrMAGKKVvqU=;
	b=mfKTWrTEZb5xUrgeWiveEbxHjKGZPkOUIHzlyhhVac5ireZV4PD70qRSheYerjpcXQ
	bvII818l1XWsGn8hSkZClEISgdCrbifTzKji7MsTa4zx1xt549IzluUWfwvuD0O8DHJp
	uJOhvAqUavQ2efFG/xaefVWD1bUMDwhk55ZO9HwflMxTIkWedZaZzMbTOdHVavkTCQ48
	YJVH85/FHOD9pihOLiroZ4WWNmp4jzw0+VqEKU3agjIT3/SsQ1KrddV5PrNIUmmFPKYm
	3suYaEVnGsac/C/hatNz8H/AesBKprWq96uOpS/MRnvOWX3yLTici6r7FTFUVtasalay
	pvCQ==
X-Received: by 10.194.89.3 with SMTP id bk3mr27790579wjb.92.1422125733777;
	Sat, 24 Jan 2015 10:55:33 -0800 (PST)
Received: from ?IPv6:2a02:120b:c3d4:2030:c6e9:2fff:fe57:96ed?
	([2a02:120b:c3d4:2030:c6e9:2fff:fe57:96ed])
	by mx.google.com with ESMTPSA id jp3sm6878855wid.9.2015.01.24.10.55.32
	for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sat, 24 Jan 2015 10:55:32 -0800 (PST)
Message-ID: <54C3EAA4.3010008@gmail.com>
Date: Sat, 24 Jan 2015 19:55:32 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:31.0) Gecko/20100101 Icedove/31.3.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: ChangeLog is generated from gitlog now.
References: <54C3C968.4040808@gmail.com>
	<20150124213749.52165c07@opensuse.site>
In-Reply-To: <20150124213749.52165c07@opensuse.site>
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="gTXEfjokpdxq1SCCBxuts8A0BfcMNHWHR"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c03::22f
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
X-List-Received-Date: Sat, 24 Jan 2015 18:55:37 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--gTXEfjokpdxq1SCCBxuts8A0BfcMNHWHR
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On 24.01.2015 19:37, Andrei Borzenkov wrote:
> =D0=92 Sat, 24 Jan 2015 17:33:44 +0100
> Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com> =D0=BF=D0=
=B8=D1=88=D0=B5=D1=82:
>=20
>> It's generated only on creation of dist archive.
>> This also has implications to the git commit message format used.
>> Now git commit message follows standard git commit writing rules rathe=
r
>> than one-off rules which resulted from CSV->SVN->BZR->Git transitions.=

>>
>=20
>> +ChangeLog: FORCE
>> +       if test -d $(top_srcdir)/.git; then \
>> +               $(gitlog_to_changelog) --srcdir=3D$(top_srcdir) --sinc=
e=3D$(changelog_start_date) > '$@.tmp'; \
>> +               rm -f '$@'; mv '$@.tmp' '$@'; \
>> +       fi
>> +
>> +EXTRA_DIST +=3D ChangeLog ChangeLog-2015
>=20
>=20
> This breaks make dist from git checkout, where repository is not
> available. May be empty ChangeLog should be created by autogen.sh.
>=20
Would this patch fix your issue?
diff --git a/Makefile.am b/Makefile.am
index df0a728..a9f5780 100644
--- a/Makefile.am
+++ b/Makefile.am
@@ -447,6 +447,8 @@ ChangeLog: FORCE
        if test -d $(top_srcdir)/.git; then \
                $(gitlog_to_changelog) --srcdir=3D$(top_srcdir)
--since=3D$(changelog_start_date) > '$@.tmp'; \
                rm -f '$@'; mv '$@.tmp' '$@'; \
+       else \
+               touch $@; \
        fi

 EXTRA_DIST +=3D ChangeLog ChangeLog-2015

>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



--gTXEfjokpdxq1SCCBxuts8A0BfcMNHWHR
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1

iF4EAREKAAYFAlTD6qQACgkQmBXlbbo5nOvWpwD9HDp/H4y8h1UDVgxwqNjyqygF
0bQT8tKuitn25kTWRPAA/1lE1NVLVa7yMxrAdJJVqG7I6q2kKZ+cqIkISqvBgGhI
=V8pD
-----END PGP SIGNATURE-----

--gTXEfjokpdxq1SCCBxuts8A0BfcMNHWHR--

