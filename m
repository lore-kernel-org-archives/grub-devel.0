Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SOYyV-0006z1-Kg
	for mharc-grub-devel@gnu.org; Sun, 29 Apr 2012 14:35:59 -0400
Received: from eggs.gnu.org ([208.118.235.92]:33151)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SOYyS-0006yu-58
	for grub-devel@gnu.org; Sun, 29 Apr 2012 14:35:57 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SOYyQ-0001tM-9L
	for grub-devel@gnu.org; Sun, 29 Apr 2012 14:35:55 -0400
Received: from mail-wg0-f49.google.com ([74.125.82.49]:62895)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SOYyQ-0001t9-0K
	for grub-devel@gnu.org; Sun, 29 Apr 2012 14:35:54 -0400
Received: by wgbds1 with SMTP id ds1so1682380wgb.30
	for <grub-devel@gnu.org>; Sun, 29 Apr 2012 11:35:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=Fvv50iselit6ZjquNNqacbUACTVFqy5koWBjFRvvFgg=;
	b=K3RfCcYwe7+6gzgvobW83FfXZssynCIZXtUxdKPeFmglOjXMwaMOyjXWiVTbhBA6j7
	dXzx9HK3wze4Ws8bgC2FhcTyS4DX/0VKXET60dGAGeSWUu3jPC77mpryMvHVa+Gte5oK
	sMV29luxKrdm9yltv+sa+zHYhCe9RJaJIYspdXEq8e0CqqWkZbrjkm2EyVV24xOFooUo
	fWHg731uqRI2ApOFOi5CiOGc1GrB1/KI9cXXXHkqzwQbCGT7poldn6hSo3z5DLpPhrG/
	uMaqpDBVnhHe2miDo/zLLljZMnkcQvM2S1uSYu6VwVu/TLNOaEypW4VgY+CGLEihJZ5R
	+sKQ==
Received: by 10.180.85.69 with SMTP id f5mr7775458wiz.18.1335724551741;
	Sun, 29 Apr 2012 11:35:51 -0700 (PDT)
Received: from debian.x201.phnet (226-72.76-83.cust.bluewin.ch. [83.76.72.226])
	by mx.google.com with ESMTPS id fl2sm35857906wib.2.2012.04.29.11.35.49
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sun, 29 Apr 2012 11:35:50 -0700 (PDT)
Message-ID: <4F9D8A01.2060809@gmail.com>
Date: Sun, 29 Apr 2012 20:35:45 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.3) Gecko/20120329 Icedove/10.0.3
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: [PATCH] bug fix for bootp
References: <CAF-6-Q1eTKB3+fVS2aLeCqTozmzib0m1siHqDzr_NBV7hy8Ssg@mail.gmail.com>
	<4F9D6D77.6090604@gmail.com>
	<CAF-6-Q10CVuCyw=5U=M2vfkCavifaTOR5_-jTfv8RNx2NMQogA@mail.gmail.com>
In-Reply-To: <CAF-6-Q10CVuCyw=5U=M2vfkCavifaTOR5_-jTfv8RNx2NMQogA@mail.gmail.com>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig4DA186EF926E43D7C0EA1DBF"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 74.125.82.49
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
X-List-Received-Date: Sun, 29 Apr 2012 18:35:57 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig4DA186EF926E43D7C0EA1DBF
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 29.04.2012 20:26, Bean wrote:
> Hi,
>
> It should be ok, since it's inside	FOR_NET_NETWORK_LEVEL_INTERFACES
> (inf) loop and compare inf->hwaddress.mac to the current dhcp response
> packet.
It's not. You return even if packet didn't match.
> 2012/4/30 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com=
>:
>> On 29.04.2012 06:17, Bean wrote:
>>> Hi,
>>>
>>> DHCP offer can use multicast address, so instead of comparing the
>>> target address, we should compare the mac field in the dhcp packet.
>> Could you adjust this patch to the fact that there may be several
>> simultaneous bootp active requests from GRUB for different MAC address=
es?
>>>
>>> _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
>> --
>> Regards
>> Vladimir '=CF=86-coder/phcoder' Serbinenko
>>
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
>
>


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig4DA186EF926E43D7C0EA1DBF
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk+digEACgkQNak7dOguQgkaUQD/QsCi6qWnoPC9HaLjk1+9wuDy
+j4UgPhINIq/m+ejHKcA/0EZp5V3g9wSx1ijR3Ky7zfQHsg6YVO5ZlM3NNgUqrMS
=sYRl
-----END PGP SIGNATURE-----

--------------enig4DA186EF926E43D7C0EA1DBF--

