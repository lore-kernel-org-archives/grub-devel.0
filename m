Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ns0gC-0007Ia-RL
	for mharc-grub-devel@gnu.org; Wed, 17 Mar 2010 17:21:28 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ns0gA-0007GL-KY
	for grub-devel@gnu.org; Wed, 17 Mar 2010 17:21:26 -0400
Received: from [140.186.70.92] (port=52319 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ns0g8-0007ED-R7
	for grub-devel@gnu.org; Wed, 17 Mar 2010 17:21:26 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1Ns0g7-0003po-M2
	for grub-devel@gnu.org; Wed, 17 Mar 2010 17:21:24 -0400
Received: from mail-bw0-f221.google.com ([209.85.218.221]:43103)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1Ns0g7-0003pa-HJ
	for grub-devel@gnu.org; Wed, 17 Mar 2010 17:21:23 -0400
Received: by bwz21 with SMTP id 21so1596637bwz.15
	for <grub-devel@gnu.org>; Wed, 17 Mar 2010 14:21:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=HO7av/b8URe2GZSLVVYd3fxr9OWRKDUASAUPuI3y3zQ=;
	b=bC4kfRxYaxz5DltKo8asLuAc5solQVIak4gXChHJfkiF7k408J5PnxGdLdJmy3X+1s
	v5QkYgbDWmqUUSBD+HvZEbu76shaGKD6YyIIlDigd643de/oo+/ySSC8JfY37j90Q02V
	DgEbpfbBP+EGaEzYKtBMOy8IqPKAfS2l0B5hM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=RIRDaiPQOh+/usKeUoR7q5m2V+v+IpZL9P59y2I2nlLADcu+BvfpW61ImsmNkPsFIv
	kba4dWainX1ZlQDAFVvclpZDJyCYpFk+o3qRS0S7uXou/Y5qg/Jqhr79FXGxPaQ6dfrX
	RpjYq8PAGMG7olWto4s1IZynQnzOWS0GISbEs=
Received: by 10.204.145.2 with SMTP id b2mr1682091bkv.93.1268860881568;
	Wed, 17 Mar 2010 14:21:21 -0700 (PDT)
Received: from debian.bg45.phnet (gprs37.swisscom-mobile.ch [193.247.250.37])
	by mx.google.com with ESMTPS id 13sm4947885bwz.3.2010.03.17.14.21.18
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Wed, 17 Mar 2010 14:21:19 -0700 (PDT)
Message-ID: <4BA147C1.9040409@gmail.com>
Date: Wed, 17 Mar 2010 22:21:05 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <1267019540.8797.9.camel@EK> <1268738549.9019.3.camel@EK>
In-Reply-To: <1268738549.9019.3.camel@EK>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig08CCBC27D3FCEE614D6CF6B9"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Font antialiasing v2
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
X-List-Received-Date: Wed, 17 Mar 2010 21:21:26 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig08CCBC27D3FCEE614D6CF6B9
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Evgeny Kolesnikov wrote:
> Hello, all!
>
> I understand that everyone was busy working on
> recent release of GRUB, but does anybody have
> any comments on this version of patch?
>  =20
Like many other mails this one is "on my desk". I'm happy that community
is active but this and next week I have other concerns but I'll process
the pile once I have time
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>  =20


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig08CCBC27D3FCEE614D6CF6B9
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAkuhR8cACgkQNak7dOguQgkZ6gEAmvD/iBZjrsNmw/THI8xaJW9Q
GN8D9o6whMfGlfYEnKoA/1jIfetx5AkKrDpRQYOHoClvVcqJxoZ6r/Y/64Ay2YW9
=GxEL
-----END PGP SIGNATURE-----

--------------enig08CCBC27D3FCEE614D6CF6B9--


