Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1P1ep0-0007RH-Fy
	for mharc-grub-devel@gnu.org; Fri, 01 Oct 2010 08:34:42 -0400
Received: from [140.186.70.92] (port=49104 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1P1eo9-0002KJ-KK
	for grub-devel@gnu.org; Fri, 01 Oct 2010 08:34:40 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1P1eVb-0007Qw-NI
	for grub-devel@gnu.org; Fri, 01 Oct 2010 08:15:43 -0400
Received: from mail-fx0-f41.google.com ([209.85.161.41]:62768)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1P1eVb-0007Qm-H2
	for grub-devel@gnu.org; Fri, 01 Oct 2010 08:14:39 -0400
Received: by fxm10 with SMTP id 10so2595624fxm.0
	for <grub-devel@gnu.org>; Fri, 01 Oct 2010 05:14:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=cOuv4yMbmGXadCMqbSzdrI1D84BWV1w08H3eggqZ5dY=;
	b=mJ8Rh95MAn+mAT707My7apklz3bNqgicf8IwfqJEGlrcY3hCV7CTDdxHwedE7cutgP
	TGH409pTvVkFx5WkBB0vYcJDwdsdWVy/OTZ8GervsiJXABTv/U2EiYmjsvNlTuIi/Zeg
	exds0tTm0a4HgFY/Or+iQKc+p4JM9gAUiVXPA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=niRtSyWf7jTgDmvpv/Devfrnvp1EkJhTJzu5gt0Td8IKjCGnHQ58vAAsCvtLIPbKxd
	A04DMo4HTkzuC4nvSQnqAQl/dZni9t4ztykY/DKWCbIpVl+2KHvCf/vsq1mmuZjuxgHl
	dayHauAq4umvnJOKzAiluJa7DBDkcnObiqA6I=
Received: by 10.223.108.19 with SMTP id d19mr5313340fap.11.1285935278734;
	Fri, 01 Oct 2010 05:14:38 -0700 (PDT)
Received: from debian.bg45.phnet (gprs59.swisscom-mobile.ch [193.247.250.59])
	by mx.google.com with ESMTPS id u8sm530327fah.12.2010.10.01.05.14.33
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Fri, 01 Oct 2010 05:14:35 -0700 (PDT)
Message-ID: <4CA5D0A0.70107@gmail.com>
Date: Fri, 01 Oct 2010 14:14:24 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.11) Gecko/20100805 Icedove/3.0.6
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <AANLkTinujimneCJbqm_zC_hY0wctJQZzF9BNigPybNfR@mail.gmail.com>
In-Reply-To: <AANLkTinujimneCJbqm_zC_hY0wctJQZzF9BNigPybNfR@mail.gmail.com>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig76DD1DAF5AD7DA3AF730077C"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: jpeg image does not show in background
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
X-List-Received-Date: Fri, 01 Oct 2010 12:34:40 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig76DD1DAF5AD7DA3AF730077C
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 10/01/2010 02:10 PM, Piscium wrote:
> I got a jpeg image from the net, set it as background, and it was not
> shown. I converted it to png and the png was shown fine. I am trying
> to find why jpeg background is not working (I do have insmod jpeg and
> insmod png).
>
> Googling I found this ubuntu bug that includes a patch:
> https://bugs.launchpad.net/ubuntu/+source/grub2/+bug/541670
>
> The author welcomes pushing upstream, but as the bug is not even
> assigned, I assume that never happened (I searched this list archives
> for "huffman" and there was no recent message).
>
> I know nothing about jpeg. My question is if there are known
> limitations on the types of jpeg file that can be read by grub2, and
> if so, what they are. I am using v. 1.98.
>
>  =20
Upgrade
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>  =20


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig76DD1DAF5AD7DA3AF730077C
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAkyl0KcACgkQNak7dOguQgnp4wD/QeCXMA3j/SC3ceO1aGoy/D1x
dFU6+lV8Gd0/fLsBxoMBAIeRNpuO6VtSEO4fODLwyunhZSJxz2vUeqE1yw0ZAGxw
=2aKM
-----END PGP SIGNATURE-----

--------------enig76DD1DAF5AD7DA3AF730077C--

