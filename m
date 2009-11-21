Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NBzED-0004lZ-0R
	for mharc-grub-devel@gnu.org; Sat, 21 Nov 2009 18:18:53 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NBzEB-0004ks-3b
	for grub-devel@gnu.org; Sat, 21 Nov 2009 18:18:51 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NBzE9-0004kY-T2
	for grub-devel@gnu.org; Sat, 21 Nov 2009 18:18:50 -0500
Received: from [199.232.76.173] (port=33798 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NBzE9-0004kV-P5
	for grub-devel@gnu.org; Sat, 21 Nov 2009 18:18:49 -0500
Received: from fg-out-1718.google.com ([72.14.220.159]:25238)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1NBzE9-0003B6-EJ
	for grub-devel@gnu.org; Sat, 21 Nov 2009 18:18:49 -0500
Received: by fg-out-1718.google.com with SMTP id e21so478771fga.12
	for <grub-devel@gnu.org>; Sat, 21 Nov 2009 15:18:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=jFkC1rOAV16rLKbgPWZPyRfJDdswFI/FQqf8qrQBFmE=;
	b=hFKVzpWrLUGLadavtGQZ7FU+3C8tWvdf4QN78/nP4ROGk+dBtwaUN6/FrCKHJac/ww
	fmCVXMaCndh26RejFsjznK45OTpPakNc1AJ9Hlj5Mhwq884Ehre2PU7XWcZlDdkScuWW
	lgaxmVLsxEfKvzwX35aZtgFNWAoBU2XOlvisc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=plwcRDTXC9fifEZ7S8ovPTC0rLedp7yHYYz5NlR018LYucN+dvmp3LvCqeKhh1mgGs
	4GqXJxG3OKOKaG1dtkZ9porrsB10UOl61ZiiO4l4nzm7hXHV7IXzWlU1hA9ScWaSMOZw
	yc/NP7YVaFRrL4Y4cm7aS/MZRiXF4lbbr3LH4=
Received: by 10.87.45.21 with SMTP id x21mr802106fgj.33.1258845528053;
	Sat, 21 Nov 2009 15:18:48 -0800 (PST)
Received: from debian.bg45.phnet (247-248.2-85.cust.bluewin.ch [85.2.248.247])
	by mx.google.com with ESMTPS id 3sm3152955fge.25.2009.11.21.15.18.46
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sat, 21 Nov 2009 15:18:46 -0800 (PST)
Message-ID: <4B08754B.5000108@gmail.com>
Date: Sun, 22 Nov 2009 00:18:35 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <20091121212712.GA25254@pina.cat>
	<20091121220054.GA29354@thorin>	<20091121221410.GA26442@pina.cat>
	<20091121230904.GA29740@thorin>
In-Reply-To: <20091121230904.GA29740@thorin>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigA4A2F364771E5A44B7DB5E4B"
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: merging of gettext branch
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
X-List-Received-Date: Sat, 21 Nov 2009 23:18:51 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigA4A2F364771E5A44B7DB5E4B
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Robert Millan wrote:
>> +  /*
>> +  Do we want .mo.gz files? Then, the code:
>> +  file =3D grub_gzio_open (io, 0); // 0: transparent
>> +  if (! file)
>> +    {
>> +      grub_printf("Problems opening the file\n");
>> +      grub_file_close (io);
>> +      return 0;
>> +    }
>> +  */
>>    =20
>
> Uhm I wonder if we could answer this question before the code is merged=
; what
> does everyone think about .mo.gz?
>
>  =20
If it doesn't hurt to support them, then we should.
BTW it's
  file =3D grub_gzfile_open (argv[0], 1);
actually. But what with seeking in .gz ? Is it efficient?

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigA4A2F364771E5A44B7DB5E4B
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAksIdVMACgkQNak7dOguQgnHoAEAjKIlvum5N+pQ5AtnOMznYsKj
nwazXCzjNMEZSFgLpKUA/jGCVgsrOrYA4LuCSD4IHSgPFh56qn9k0v+6Z/mNtXPl
=5urW
-----END PGP SIGNATURE-----

--------------enigA4A2F364771E5A44B7DB5E4B--


