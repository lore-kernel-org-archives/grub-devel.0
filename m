Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NGwon-00043A-Gc
	for mharc-grub-devel@gnu.org; Sat, 05 Dec 2009 10:45:09 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NGwok-00041Z-67
	for grub-devel@gnu.org; Sat, 05 Dec 2009 10:45:06 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NGwof-00040N-JQ
	for grub-devel@gnu.org; Sat, 05 Dec 2009 10:45:05 -0500
Received: from [199.232.76.173] (port=55155 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NGwof-00040K-DZ
	for grub-devel@gnu.org; Sat, 05 Dec 2009 10:45:01 -0500
Received: from mail-bw0-f215.google.com ([209.85.218.215]:46212)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1NGwoe-0001FH-Oq
	for grub-devel@gnu.org; Sat, 05 Dec 2009 10:45:01 -0500
Received: by bwz7 with SMTP id 7so2870765bwz.26
	for <grub-devel@gnu.org>; Sat, 05 Dec 2009 07:44:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=IakYMFSKJl1uydCU3q2sLmPy/ixnQTYc7XolOXxAZv8=;
	b=V+qbML76ny9cej1xi8pflgLCUzq9TlqOizYBJsoC7QrNHt4N32cZp8K9Mczfxcn0X9
	8SOix+xKGdYkhE4sJEKjzqPzLw23gaJOcDam46UiLQUFVBhPutX6jI5WWlYXujNXBQcb
	RcuAOpgGd8oxSAQZxjZ+/LPFSih07G8SC2P/Q=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=fezVSfWMeyLb3Ln7YAlQDINVTppu92VkAn2hF8SIGcCH1mXQSWLqWYKIzw4QHrdOMB
	Yi+YFxAd2VphmWHNS10O7oOAfp1dYgQFYxVEurTSKzynFomLA6BPjauqd1uyJj7Y2lq3
	A3n7+n7flsSHmQEja5zcOMf6cQku56UJsHnBQ=
Received: by 10.204.153.27 with SMTP id i27mr4694766bkw.155.1260027899449;
	Sat, 05 Dec 2009 07:44:59 -0800 (PST)
Received: from debian.bg45.phnet (176-232.2-85.cust.bluewin.ch [85.2.232.176])
	by mx.google.com with ESMTPS id 16sm1136286bwz.11.2009.12.05.07.44.57
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sat, 05 Dec 2009 07:44:57 -0800 (PST)
Message-ID: <4B1A7FF1.6030604@gmail.com>
Date: Sat, 05 Dec 2009 16:44:49 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <4B015812.3040808@gmail.com> <20091117122107.GA11991@thorin>
	<20091117125626.GA12325@thorin>
In-Reply-To: <20091117125626.GA12325@thorin>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig53D3377CE3433A26EBE63793"
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Cryptography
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
X-List-Received-Date: Sat, 05 Dec 2009 15:45:06 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig53D3377CE3433A26EBE63793
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Robert Millan wrote:
> On Tue, Nov 17, 2009 at 01:21:07PM +0100, Robert Millan wrote:
>  =20
>> On Mon, Nov 16, 2009 at 02:48:02PM +0100, Vladimir 'phcoder' Serbinenk=
o wrote:
>>    =20
>>> =3D=3D=3D added file 'include/grub/cipher_wrap.h'
>>> --- include/grub/cipher_wrap.h	1970-01-01 00:00:00 +0000
>>> +++ include/grub/cipher_wrap.h	2009-11-13 16:51:09 +0000
>>>      =20
>> Can we avoid cluttering the grub/ namespace with glue code?
>>    =20
>
> Sorry, what I said is confusing.  I didn't mean the grub/ namespace, I =
mean
> the "default" namespace (in which grub/* is included but also multiboot=
=2Eh).
>
> lib-linux has its own namespace where we put things like linux/* and as=
m/*,
> I think a similar approach would be desireable for consistency.
>
>  =20
This and other problems were fixed and now crypto is in experimental
except Simon Peter's and Michael Gorven's work

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig53D3377CE3433A26EBE63793
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAksaf/gACgkQNak7dOguQgk6UgD/WtARaUDMSAIcFCdjoUBrA2yP
M2W3Vhyhd26B7e16dkIA/RqTANacXrqV91GYqj+hVbx6+UlunCJ9u1dTWXIFKm1C
=rCPK
-----END PGP SIGNATURE-----

--------------enig53D3377CE3433A26EBE63793--


