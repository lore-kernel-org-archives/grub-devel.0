Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XuSXg-0005Nj-Ru
	for mharc-grub-devel@gnu.org; Fri, 28 Nov 2014 15:53:28 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58883)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1XuSXa-0005Dr-59
	for grub-devel@gnu.org; Fri, 28 Nov 2014 15:53:26 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1XuSXV-0004TX-Df
	for grub-devel@gnu.org; Fri, 28 Nov 2014 15:53:22 -0500
Received: from mail-wi0-x235.google.com ([2a00:1450:400c:c05::235]:62686)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1XuSXV-0004TR-6y
	for grub-devel@gnu.org; Fri, 28 Nov 2014 15:53:17 -0500
Received: by mail-wi0-f181.google.com with SMTP id r20so12260977wiv.14
	for <grub-devel@gnu.org>; Fri, 28 Nov 2014 12:53:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=wGi3RJXYd+tvWJ68aQol1l++s3Nh/Cbfr2S+ov+WfBk=;
	b=GBzBE2Abij7gLoiZ7GwguKbPYNkwEMq3l1pprcclVsQP5oWlmCHzXIczVnIWm7ZM75
	BeOe6E6f4ms8H/HQdk+YmCcQAGuofqJaM7mzkVpufmqpFZwc1TV0CajIofOh7EwrvdBL
	wJnMxO8ALwIZ2Nv1oi+G3G/YDl3rZ5UuIWVuNoUekWcafytQ0j/ZSOnV8fIWcqoBZIGF
	e8JyhtPpl2wpaVJWYCtCTPa9D+OXV3ievO3ZkN4If44+UmrTC78s0mY7x4eh9xYF8brp
	RWpfk5j+kkL9xQ2hWoqx1AjogLB6htU6412lZyJRyLPvHHYmRqiIjlq54HyhAaeOx/4d
	xu0A==
X-Received: by 10.194.174.40 with SMTP id bp8mr70786384wjc.104.1417207996643; 
	Fri, 28 Nov 2014 12:53:16 -0800 (PST)
Received: from [10.222.38.128] ([212.213.198.101])
	by mx.google.com with ESMTPSA id e16sm7750524wik.2.2014.11.28.12.53.15
	for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Fri, 28 Nov 2014 12:53:15 -0800 (PST)
Message-ID: <5478CCE3.2020604@gmail.com>
Date: Fri, 28 Nov 2014 21:28:35 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:31.0) Gecko/20100101 Icedove/31.2.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: building grub2 on a Mac, possible bug
References: <F68DA301-E98C-48C7-BA53-4FB56B1801B2@colorremedies.com>
	<20141027062419.26221a73@opensuse.site>
In-Reply-To: <20141027062419.26221a73@opensuse.site>
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="hKtVWFAiD0BFHRhaBSOHOobmeBdOr3ONR"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::235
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
X-List-Received-Date: Fri, 28 Nov 2014 20:53:27 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--hKtVWFAiD0BFHRhaBSOHOobmeBdOr3ONR
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On 27.10.2014 05:24, Andrei Borzenkov wrote:
> =D0=92 Sun, 26 Oct 2014 21:00:18 -0600
> Chris Murphy <lists@colorremedies.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>=20
>> This is on a macbookpro9,2, running Fedora 20, and I've git cloned fro=
m git://git.savannah.gnu.org/grub.git and I'm in master branch.
>>
>> $ ./configure
>> checking build system type... x86_64-unknown-linux-gnu
>> checking host system type... x86_64-unknown-linux-gnu
>> checking target system type=E2=80=A6 x86_64-unknown-linux-gnu
>>
>=20
> This is normal; I get the same on openSUSE and IIRC it had always been
> the case.
>=20
>> The unknown seems suspicious. And at the end I see "GRUB2 will be comp=
iled with following components:
>> Platform: i386-pc" which is also wrong.=20
>>
>=20
> Well ... short of checking for /sys/firmware/efi, how can we know we
> may need efi build?
Checking fiwmware on install is ok. But not on build. Imagine a park of
x86 machines used for building. Build result should not depend on which
firmware they're running.



--hKtVWFAiD0BFHRhaBSOHOobmeBdOr3ONR
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1

iF4EAREKAAYFAlR4zOMACgkQmBXlbbo5nOs0pwD/YhyQoPCY6SdNt44BTBaD+p8f
upYY+gQM4D1bNUhONNYA/jivFld0FbTmCu7X5qBvyw4SPchNlJn/66esx8QgS55b
=rVZD
-----END PGP SIGNATURE-----

--hKtVWFAiD0BFHRhaBSOHOobmeBdOr3ONR--

