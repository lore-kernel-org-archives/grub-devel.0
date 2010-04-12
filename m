Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1O1NSl-0003Mn-GI
	for mharc-grub-devel@gnu.org; Mon, 12 Apr 2010 13:30:19 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1O1NSj-0003LP-VJ
	for grub-devel@gnu.org; Mon, 12 Apr 2010 13:30:18 -0400
Received: from [140.186.70.92] (port=52909 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1O1NSi-0003KR-Dc
	for grub-devel@gnu.org; Mon, 12 Apr 2010 13:30:17 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1O1NSg-0000ln-L0
	for grub-devel@gnu.org; Mon, 12 Apr 2010 13:30:16 -0400
Received: from mail-bw0-f223.google.com ([209.85.218.223]:57151)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1O1NSf-0000lZ-Ql
	for grub-devel@gnu.org; Mon, 12 Apr 2010 13:30:14 -0400
Received: by bwz23 with SMTP id 23so2624249bwz.26
	for <grub-devel@gnu.org>; Mon, 12 Apr 2010 10:30:12 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=KHB0VBKclpRrLwQxB/+6rEgykQ4t7zU+SuNPScnAssI=;
	b=nz8LNrJHRWdycES1/0PSKCBuMqRTnUcqQeT7mf5oSL5eyofnBd4N/1yW+bbUsUSrEB
	DZZ2ryPdx8HEW/F7HaSt86LhuRRg+wdnIzC4MnrOoWejGnTm1Bjkd3ocVssXIJxqV8ln
	m1jCBKcpyVLUW2AlK0JSAZJCOvyDEjj6C1ue0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=A6N8TIQwNRY9CwFSi51EA8xtyCXawtNjj9E7z5NePghGyBgVHxpy1jcAtwpLywtVeS
	pDniutkpAX7JquT2mo06wh4ae60HMxUYJs8zAxU/6KFCWJ6W39dMLS83JP7CJxDKplfT
	okNpOoPKmdhoahGWUH4+Fs/9vIic7SWVzydvY=
Received: by 10.204.9.21 with SMTP id j21mr1361852bkj.180.1271093411746;
	Mon, 12 Apr 2010 10:30:11 -0700 (PDT)
Received: from debian.bg45.phnet (gprs51.swisscom-mobile.ch [193.247.250.51])
	by mx.google.com with ESMTPS id 14sm1877634bwz.14.2010.04.12.10.30.10
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Mon, 12 Apr 2010 10:30:10 -0700 (PDT)
Message-ID: <4BC35898.3090005@gmail.com>
Date: Mon, 12 Apr 2010 19:30:00 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <1267019540.8797.9.camel@EK> <4BB65231.10205@gmail.com>
	<1270446606.2581.41.camel@EK> <4BBF69BF.1060105@gmail.com>
	<20100409125638.7fd2bd84@svelte> <4BC2CC6C.9050205@gmail.com>
	<20100412072409.4d09d67d@svelte>	<dc9540d12e6d0a8171704ef175237f6c@webmail.rootnode.net>
	<p2pa5d587fb1004121024x6dc23bbva67922fe73d7ce09@mail.gmail.com>
In-Reply-To: <p2pa5d587fb1004121024x6dc23bbva67922fe73d7ce09@mail.gmail.com>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigCD6B696F2D017C250F02791A"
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
X-List-Received-Date: Mon, 12 Apr 2010 17:30:18 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigCD6B696F2D017C250F02791A
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable


> You can also buffer the block offsets so that you can seek in the part
> of the file you have seen already.
>
>  =20
Decompressor is stateful so you'll need to save the sate as well which
may eat more RAM than decompressing the whole uncompressed file. It also
doesn't solve the issue of retrieving e.g. the last character from
compressed file without retrieving all preceding ones
> Thanks
>
> Michal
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



--------------enigCD6B696F2D017C250F02791A
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAkvDWJ8ACgkQNak7dOguQgkrJwEAipRL50915rs9f7KvRRMWRQlZ
x4l8GQLlKWrQ3XM78usBAMP7ucxZpFcQP8HzzeLqr5coP26lfh9EDuSujB4SnGgP
=6N7z
-----END PGP SIGNATURE-----

--------------enigCD6B696F2D017C250F02791A--


