Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RJAnz-0003XC-QI
	for mharc-grub-devel@gnu.org; Wed, 26 Oct 2011 17:14:35 -0400
Received: from eggs.gnu.org ([140.186.70.92]:41491)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RJAnx-0003X6-7r
	for grub-devel@gnu.org; Wed, 26 Oct 2011 17:14:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RJAnv-0004bj-U8
	for grub-devel@gnu.org; Wed, 26 Oct 2011 17:14:33 -0400
Received: from mail-ww0-f49.google.com ([74.125.82.49]:64756)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RJAnv-0004bd-Pl
	for grub-devel@gnu.org; Wed, 26 Oct 2011 17:14:31 -0400
Received: by wwf27 with SMTP id 27so2403615wwf.30
	for <grub-devel@gnu.org>; Wed, 26 Oct 2011 14:14:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=TnWazajS9AI4bClf8NF+TSN4rPJYPA1ljg5BIS3l6dA=;
	b=W6E/nbzS2PGc0zyDC9Sjn10kegvm7cEPNiaQ/TucJbJKc+Ek9Ht+vRRIcifLARWqA1
	FmR0rtJtgRZu8fdyTG7jn3Oo9r4KKvYhemm+Zd+21p3vUuSVeZHzRCFLxACcoYPW5XKd
	Z9IMKCPSr4W0G0uZKj7bmRxZOWFXlb4jkDVhY=
Received: by 10.227.203.132 with SMTP id fi4mr12413302wbb.6.1319663671117;
	Wed, 26 Oct 2011 14:14:31 -0700 (PDT)
Received: from debian.x201.phnet (gprs23.swisscom-mobile.ch. [193.247.250.23])
	by mx.google.com with ESMTPS id h9sm5430790wbp.14.2011.10.26.14.14.27
	(version=TLSv1/SSLv3 cipher=OTHER);
	Wed, 26 Oct 2011 14:14:30 -0700 (PDT)
Message-ID: <4EA87832.3000909@gmail.com>
Date: Wed, 26 Oct 2011 23:14:26 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.23) Gecko/20111005 Iceowl/1.0b2 Icedove/3.1.15
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: Add prefix option to grub-mkconfig
References: <CAH0pPxS_TrN0PFjJtAOHitkhFGD6PtPZVu0zz77PqYdJHCjbxw@mail.gmail.com>	<loom.20111013T232741-512@post.gmane.org>	<CAMPnHXxjWP1kes0W9_1CO8LcBxyABnH1pLwSyV51oossP6WV+A@mail.gmail.com>	<alpine.GSO.2.00.1110261347260.445683@oretfbsg>	<CAMPnHXyks35BPNSbBMjE8Y=bknGOO04mE1i=iLJPRtM2JsUs4A@mail.gmail.com>	<4EA875C0.3010803@gmail.com>
	<alpine.GSO.2.00.1110261407060.445683@oretfbsg>
In-Reply-To: <alpine.GSO.2.00.1110261407060.445683@oretfbsg>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigA48959FC6FBDC293540FD2EC"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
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
X-List-Received-Date: Wed, 26 Oct 2011 21:14:34 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigA48959FC6FBDC293540FD2EC
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 26.10.2011 23:07, Seth Goldberg wrote:
>
>
> Quoting Vladimir '=CF=86-coder/phcoder' Serbinenko, who wrote the follo=
wing
> on...:
>
>> On 26.10.2011 22:54, Keshav P R wrote:
>>> On Thu, Oct 27, 2011 at 02:18, Seth Goldberg <seth.goldberg@oracle.co=
m
>>> <mailto:seth.goldberg@oracle.com>> wrote:
>>>
>>>     Hi,
>>>
>>>      Personally, I'd love to see boot-directory go away also -- I
>>>     think you should be able to specify the exact directory you want
>>>     without worrying about /grub being appended.  Same goes for
>>> mkconfig.
>>>
>>>      --S
>>>
>>>
>>> Yes, that would be best and gives direct control to the user. For now=

>>> GRUB_PREFIX denotes that final dir (atleast in the scripts).
>>>
>> Ok, I open directory you specifiec without thinking too much and spill=

>> loads of files in it. Happy sorting.
>
>   That's kinda the way I feel about boot-directory ;).  One cannot
> protect users from themselves for everything ;).
>
Then you'll probably agree to rediscuss this issue after all
platform-specific files are moved into their subdirectories. Should take
care of the most of issue nicely.
>  --S
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigA48959FC6FBDC293540FD2EC
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk6oeDIACgkQNak7dOguQgnaeQD/ZLoE60jKUcZY/ziwoB5nebrC
Sj/Qb5H9qvYm6toaFusA/2J6lxn83B8MX9lvuQRXVG4bAtrNENF/GdS1hc8wJ5Xh
=eKF1
-----END PGP SIGNATURE-----

--------------enigA48959FC6FBDC293540FD2EC--

