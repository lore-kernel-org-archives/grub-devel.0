Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aDyde-0007Q5-9e
	for mharc-grub-devel@gnu.org; Tue, 29 Dec 2015 13:04:50 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35552)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aDydb-0007Ps-SX
	for grub-devel@gnu.org; Tue, 29 Dec 2015 13:04:48 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aDydY-0003Rw-MW
	for grub-devel@gnu.org; Tue, 29 Dec 2015 13:04:47 -0500
Received: from mail-lf0-x22b.google.com ([2a00:1450:4010:c07::22b]:35141)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aDydY-0003Rk-FY
	for grub-devel@gnu.org; Tue, 29 Dec 2015 13:04:44 -0500
Received: by mail-lf0-x22b.google.com with SMTP id c192so39496080lfe.2
	for <grub-devel@gnu.org>; Tue, 29 Dec 2015 10:04:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to:content-type;
	bh=xJ7ufDRHrXEPwfw7bv0UjWRXzISnCk2qbyyy4VaR4X8=;
	b=YiFZXI0R8oYilT4aQN9G83/Wbsb99oKydmir+jkJOeEX8XR96mhAJLVdvb9rIObQwq
	2+fA1xAjBCn0nP2bfDT9oqpL8JcNrOYGMndBgxvIFxKhmp8je7XoHbtC4LX6ih+kyhA/
	R+NPYSiJjEUAIGyTStmdmABNyUjdolrm/Oq6Oyi34404lPYFmU+Kcd8A2LUVxk9qA7Rv
	PwBIy3v0MFCCl780pqc5PaT17nGbDlrHGVjXha38MQtFSyJlv77X7k3hl0sqZB6oJD9y
	VglWfJQAH0TvpT995MhGdoVS3Jy4QCOP7cYMZ6/UVM9ixgfwH6FKGGpuI68WBt1wA0Nm
	l0gA==
X-Received: by 10.25.152.148 with SMTP id a142mr3780746lfe.139.1451412283487; 
	Tue, 29 Dec 2015 10:04:43 -0800 (PST)
Received: from [192.168.1.41] (ppp91-76-25-247.pppoe.mtu-net.ru.
	[91.76.25.247]) by smtp.gmail.com with ESMTPSA id
	xt2sm11197517lbb.47.2015.12.29.10.04.42 for <grub-devel@gnu.org>
	(version=TLSv1/SSLv3 cipher=OTHER);
	Tue, 29 Dec 2015 10:04:42 -0800 (PST)
Subject: Re: Each grub-mkrescue run leaves a file in /tmp/
To: grub-devel@gnu.org
References: <21871572876213560699@scdbackup.webframe.org>
	<5680AF1D.80905@gmail.com> <5682B9F4.3040700@gmail.com>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Message-ID: <5682CB39.5050402@gmail.com>
Date: Tue, 29 Dec 2015 21:04:41 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:38.0) Gecko/20100101
	Thunderbird/38.4.0
MIME-Version: 1.0
In-Reply-To: <5682B9F4.3040700@gmail.com>
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="8P6OWAt1B9l3fqeaJoPkDGK7ESBn05Vam"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c07::22b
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
X-List-Received-Date: Tue, 29 Dec 2015 18:04:48 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--8P6OWAt1B9l3fqeaJoPkDGK7ESBn05Vam
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

29.12.2015 19:51, Vladimir '=CF=86-coder/phcoder' Serbinenko =D0=BF=D0=B8=
=D1=88=D0=B5=D1=82:
> On 28.12.2015 04:40, Andrei Borzenkov wrote:
>> 27.12.2015 23:48, Thomas Schmitt =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>>> Hi,
>>>
>>> when running grub-mkrescue from Debian Sid, i get a
>>> growing collection of files in /tmp. One per run.
>>>
>>> Names are like:
>>>   /tmp/grub.00529W
>>>
>>> Content is always the same:
>>>   insmod part_acorn
>>>   insmod part_amiga
>>>   insmod part_apple
>>>   insmod part_bsd
>>>   insmod part_dfly
>>>   insmod part_dvh
>>>   insmod part_gpt
>>>   insmod part_msdos
>>>   insmod part_plan
>>>   insmod part_sun
>>>   insmod part_sunpc
>>>
>>
>> That's load.cfg used to build image. I'm surprised this is the only on=
e
>> left, there should be more.
>>
>>> grub-mkrescue -V
>>>   grub-mkrescue (GRUB) 2.02~beta2-33
>>>
>>> Where to report ? Upstream or distro ?
>>>
>>
>> Yes, I have this hanging around. Not because of garbage in /tmp, but t=
o
>> better documentation of generated image (load.cfg is stored by
>> grub-install as well).
>>
>> Vladimir?
>>
> Fixed. It was just omission of delete. We leave load.cfg in our
> directory (boot/grub)

No, we do not.



--8P6OWAt1B9l3fqeaJoPkDGK7ESBn05Vam
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.22 (GNU/Linux)

iEYEARECAAYFAlaCyzkACgkQR6LMutpd94wAdgCcDbeTsNtSm3qZ0q2alfB+hEtz
S2kAn1oQ8t8DPpa83E70RLtygCPIPGH+
=QhLp
-----END PGP SIGNATURE-----

--8P6OWAt1B9l3fqeaJoPkDGK7ESBn05Vam--

