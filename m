Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Oprg9-0005I3-95
	for mharc-grub-devel@gnu.org; Sun, 29 Aug 2010 19:52:49 -0400
Received: from [140.186.70.92] (port=44041 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Oprg6-0005Hl-KC
	for grub-devel@gnu.org; Sun, 29 Aug 2010 19:52:47 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1Oprg5-0007Hl-7A
	for grub-devel@gnu.org; Sun, 29 Aug 2010 19:52:46 -0400
Received: from mail-bw0-f41.google.com ([209.85.214.41]:60736)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1Oprg4-0007Hc-UO
	for grub-devel@gnu.org; Sun, 29 Aug 2010 19:52:45 -0400
Received: by bwz6 with SMTP id 6so4449333bwz.0
	for <grub-devel@gnu.org>; Sun, 29 Aug 2010 16:52:43 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=nCmWqzoqSE/wf9CKSW74huY7ihOqTnVL8XMfKdBbU7M=;
	b=iBisV8/0lYq0DwceE18tp0fRzVWZy7oac2bbBxPtfU1fqzeqexIav1hWOl+B0pwrWG
	UE7KpRmEvCW+56z4vFCxROxKLAV/kF5UukyJttGkUhiGf9rZ+CbYSzEDevsRnooal/yX
	HJkrWTApoX7VW1i0aUjLOMfQQUq8Y5tcWy4s8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=VVO0cLcPRIQ4fA8m/7hUhMFGb9L1aTlO9EKz8XbdxFxrEs0+GSPXJQPCoOhc8kq47E
	rLphZOPxV67A7il9kWaL7oKjrXWmdaxDqsEGuaW0CVP7ARiZLmxLvN5z+WncbI51ZO+s
	5pq68iMhLK0hERYYqbeCz4iy0ytCWJ1lwFRhE=
Received: by 10.204.56.148 with SMTP id y20mr631071bkg.199.1283125960187;
	Sun, 29 Aug 2010 16:52:40 -0700 (PDT)
Received: from debian.bg45.phnet (76-170.203-62.cust.bluewin.ch
	[62.203.170.76])
	by mx.google.com with ESMTPS id y19sm4692449bkw.6.2010.08.29.16.52.37
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sun, 29 Aug 2010 16:52:38 -0700 (PDT)
Message-ID: <4C7AF2BB.2040606@gmail.com>
Date: Mon, 30 Aug 2010 01:52:27 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.11) Gecko/20100805 Icedove/3.0.6
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <4C7519E8.90907@gmail.com>
	<20100826230527.GA26246@pina.cat>	<4C76F58D.6020304@gmail.com>
	<1282995082.14285.4.camel@pracovna>
In-Reply-To: <1282995082.14285.4.camel@pracovna>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigFADB02311274AE2BDDC9A7F8"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Plans on 1.99 release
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
X-List-Received-Date: Sun, 29 Aug 2010 23:52:48 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigFADB02311274AE2BDDC9A7F8
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 08/28/2010 01:31 PM, Ale=C5=A1 Nesrsta wrote:
> Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
>  =20
>> On 08/27/2010 01:05 AM, Carles Pina i Estany wrote:
>>    =20
>>>> 3) Keyboard layouts and related USB improvements
>>>>        =20
>>>  =20
>>> Maybe I've missed something. When I did it some months ago was workin=
g
>>> fine, but we had some design issue (I think that Vladimir wanted to
>>> change something, I don't remember if I changed or I didn't).
>>>
>>> In any case: if nobody has done anything after that, I'll try to catc=
hup
>>> and make the required changes.
>>>
>>>  =20
>>>      =20
>> It's sitting in
>> sftp://bzr.savannah.gnu.org/srv/bzr/grub/branches/kbdlayouts/. I alrea=
dy
>> did most of the necessary changes. There are still issues with
>> grub-kbcomp, some USB issues (hub code,
>>    =20
> Hi Vladimir,
> what is the issue(s) with USB (hub code) ?
>  =20
The issue was that we were using getStatus every time we polled for new
devices which suposedly (I fixed few other bugs in the code I used at
the time so, I'm not sure) drove hub in my USB keyboard crazy. The
correct way is to poll interrupt pipe.
Another thing I added is the ability to do background transfers. It is
important for USB keyboard support because otherwise we lose messages on
keyboard interrupt pipe. It triggered a bug in uhci module. Now there
are 2 issues:
1) code is new or modified. Needs testing.
2) On yeeloong the data read from mass storage is sometimes corrupted.
Happens in mainline, not sure about other branches. It seems that it
wasn't the case before. It's either a regression (perhaps from my code
for partial transfers) or cache issues (some cache isn't correctly flushe=
d)
> Could I help You with it - at least with testing ?
>  =20
Yes, a test run of keylayouts branch on your hardware would be helpful.
Especially I'm interested if USB data corruption happens in your case too=
=2E
> Regards
> Ales
>
>  =20
>>  I have solution but it needs
>> more testing) and some AT issues (have solution, needs testing)
>>    =20
>>> Probably more news soon.
>>>
>>>  =20
>>>      =20
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>    =20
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



--------------enigFADB02311274AE2BDDC9A7F8
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAkx68sIACgkQNak7dOguQgnnRAD/fWcsMy1S0NeYhYtE6+ml+S1P
HZjcBF9P/cejd01tD3AA/3KrMxY4s6kv+FdZGmkDotDLv9E9gEOT649+b8zgXJaW
=6Nkk
-----END PGP SIGNATURE-----

--------------enigFADB02311274AE2BDDC9A7F8--

