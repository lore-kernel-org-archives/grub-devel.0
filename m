Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ops1D-0007e8-Bc
	for mharc-grub-devel@gnu.org; Sun, 29 Aug 2010 20:14:35 -0400
Received: from [140.186.70.92] (port=44589 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ops1A-0007dy-LG
	for grub-devel@gnu.org; Sun, 29 Aug 2010 20:14:33 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1Ops19-0000j0-8J
	for grub-devel@gnu.org; Sun, 29 Aug 2010 20:14:32 -0400
Received: from mail-bw0-f41.google.com ([209.85.214.41]:36757)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1Ops18-0000ir-UM
	for grub-devel@gnu.org; Sun, 29 Aug 2010 20:14:31 -0400
Received: by bwz6 with SMTP id 6so4459964bwz.0
	for <grub-devel@gnu.org>; Sun, 29 Aug 2010 17:14:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=kfxlIsub5k3l8F/fgT8+ikih4JSxky7PCruqsWHru/o=;
	b=t+vuX7ftGvyQ3CJRofrvwLEHTmw5eF2+OB6LFjnVlPiMPe2cjCLrh74cgb0EFSr7eu
	2zZOZT3J03zM3yljK3YitP9IcJ2tcdVDrw/wDACq9rus3FIPQoR3EBMmfIPw23RUHuWF
	/IMXSe+t6YFB5M3fl2vlu8szfZ+DgSAioGfao=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=qF4p30oEOfqUlPPfWHgEtS+cdhm7M35cD2QXPoyzl7J+r7AJF2ESvzpit5vHt3Yyrb
	hS2sDM/NYS/LNeYbQUpHlNn9fKFE9YcdkychBxaTBDN/IVKkd380LPrxeExGN1mPgVLo
	hkIx9x6JpWxzc8OTYDvToIQb/gWEOPksXzTK0=
Received: by 10.204.81.148 with SMTP id x20mr2687362bkk.138.1283127270068;
	Sun, 29 Aug 2010 17:14:30 -0700 (PDT)
Received: from debian.bg45.phnet (76-170.203-62.cust.bluewin.ch
	[62.203.170.76])
	by mx.google.com with ESMTPS id 24sm4703359bkr.7.2010.08.29.17.14.27
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sun, 29 Aug 2010 17:14:28 -0700 (PDT)
Message-ID: <4C7AF7E1.7020204@gmail.com>
Date: Mon, 30 Aug 2010 02:14:25 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.11) Gecko/20100805 Icedove/3.0.6
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <4C7519E8.90907@gmail.com>
	<20100826230527.GA26246@pina.cat>	<4C76F58D.6020304@gmail.com>
	<1282995082.14285.4.camel@pracovna> <4C7AF2BB.2040606@gmail.com>
In-Reply-To: <4C7AF2BB.2040606@gmail.com>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig645A9653F0D34DAF656FDEE5"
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
X-List-Received-Date: Mon, 30 Aug 2010 00:14:34 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig645A9653F0D34DAF656FDEE5
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 08/30/2010 01:52 AM, Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:=

> On 08/28/2010 01:31 PM, Ale=C5=A1 Nesrsta wrote:
>  =20
>> Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
>>  =20
>>    =20
>>> On 08/27/2010 01:05 AM, Carles Pina i Estany wrote:
>>>    =20
>>>      =20
>>>>> 3) Keyboard layouts and related USB improvements
>>>>>        =20
>>>>>          =20
>>>>  =20
>>>> Maybe I've missed something. When I did it some months ago was worki=
ng
>>>> fine, but we had some design issue (I think that Vladimir wanted to
>>>> change something, I don't remember if I changed or I didn't).
>>>>
>>>> In any case: if nobody has done anything after that, I'll try to cat=
chup
>>>> and make the required changes.
>>>>
>>>>  =20
>>>>      =20
>>>>        =20
>>> It's sitting in
>>> sftp://bzr.savannah.gnu.org/srv/bzr/grub/branches/kbdlayouts/. I alre=
ady
>>> did most of the necessary changes. There are still issues with
>>> grub-kbcomp, some USB issues (hub code,
>>>    =20
>>>      =20
>> Hi Vladimir,
>> what is the issue(s) with USB (hub code) ?
>>  =20
>>    =20
> The issue was that we were using getStatus every time we polled for new=

> devices which suposedly (I fixed few other bugs in the code I used at
> the time so, I'm not sure) drove hub in my USB keyboard crazy. The
> correct way is to poll interrupt pipe.
>  =20
Just to be clear: polling interrupt pipe on hub is what I have
implemented in keylayouts, just so you don't implement it again
> Another thing I added is the ability to do background transfers. It is
> important for USB keyboard support because otherwise we lose messages o=
n
> keyboard interrupt pipe. It triggered a bug in uhci module. Now there
> are 2 issues:
> 1) code is new or modified. Needs testing.
> 2) On yeeloong the data read from mass storage is sometimes corrupted.
> Happens in mainline, not sure about other branches. It seems that it
> wasn't the case before. It's either a regression (perhaps from my code
> for partial transfers) or cache issues (some cache isn't correctly flus=
hed)
>  =20
>> Could I help You with it - at least with testing ?
>>  =20
>>    =20
> Yes, a test run of keylayouts branch on your hardware would be helpful.=

> Especially I'm interested if USB data corruption happens in your case t=
oo.
>  =20
>> Regards
>> Ales
>>
>>  =20
>>    =20
>>>  I have solution but it needs
>>> more testing) and some AT issues (have solution, needs testing)
>>>    =20
>>>      =20
>>>> Probably more news soon.
>>>>
>>>>  =20
>>>>      =20
>>>>        =20
>>> _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>>    =20
>>>      =20
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
>>  =20
>>    =20
>
>  =20


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig645A9653F0D34DAF656FDEE5
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAkx69+EACgkQNak7dOguQgmmZwD/YmewzwqGP7jqfuFtI9QumCjc
wqx6sS5TRxOknVKYThUA/2Z4/u3rci8f2BimmF+zzT/FMZ5unoPxyZC5KmP8lj0c
=3Xkd
-----END PGP SIGNATURE-----

--------------enig645A9653F0D34DAF656FDEE5--

