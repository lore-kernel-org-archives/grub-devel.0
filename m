Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OfbOX-00023a-DY
	for mharc-grub-devel@gnu.org; Sun, 01 Aug 2010 12:28:13 -0400
Received: from [140.186.70.92] (port=48439 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OfbOO-0001Oo-6M
	for grub-devel@gnu.org; Sun, 01 Aug 2010 12:28:07 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OfahC-000613-OG
	for grub-devel@gnu.org; Sun, 01 Aug 2010 11:43:28 -0400
Received: from mail-bw0-f41.google.com ([209.85.214.41]:39472)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OfahC-0005xq-Hq
	for grub-devel@gnu.org; Sun, 01 Aug 2010 11:43:26 -0400
Received: by mail-bw0-f41.google.com with SMTP id 9so1781391bwz.0
	for <grub-devel@gnu.org>; Sun, 01 Aug 2010 08:43:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=EDQz+wGjPWHG72/pFGlv1F6x+RIRlphiT06gnEZ0b28=;
	b=l+iftFJisgegIRv0/GMU2BqF2H0hR/mnnr03FbuL4vab+9U0RXlj1ro9FtAwV9wGJ2
	23927UHAfdZpPx6ne3xnOjOlvyJL4CWtWma6L1tvOaceYuBZQfGkT3Lhh0zd2SrjU6xY
	+yDAsmdoo1N5DnPsEM+IDnjnZuKIefhUqUsAI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=SY/DRJQh2s3KGLUAXtGOs+rosQTyheh/+dLiUFX2UvElWInztuZA0H3tI5xPv8AZqO
	MxtOf8+1ieikgKGGWEu0DOz4ylDghINFAn+6h1UAz30+wdtHvI7pdq/Bmn8Ot/k5keeT
	6Suf/F594un+DQe+C6WZtRu17PJo9Xrp1rlE8=
Received: by 10.204.179.19 with SMTP id bo19mr3135448bkb.209.1280677405703;
	Sun, 01 Aug 2010 08:43:25 -0700 (PDT)
Received: from debian.bg45.phnet (195-75.203-62.cust.bluewin.ch
	[62.203.75.195])
	by mx.google.com with ESMTPS id s34sm3313540bkk.1.2010.08.01.08.43.22
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sun, 01 Aug 2010 08:43:23 -0700 (PDT)
Message-ID: <4C5595A1.3070209@gmail.com>
Date: Sun, 01 Aug 2010 17:41:21 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.10) Gecko/20100620 Icedove/3.0.5
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <AANLkTinNa5Z14lEDVGlQzrQErNNrfD1saC_KBELung2q@mail.gmail.com>	<4C2E1FCA.2000300@gmail.com>
	<1278350082.4721.23.camel@pracovna>	<AANLkTin2uxCW8DljqN4VzXER9jzvzelf_gECviyGPprF@mail.gmail.com>	<1278359918.4721.131.camel@pracovna>	<AANLkTikqCyoC25wUWw3IaLxNiyMkHfqg1cs9KPh6an8a@mail.gmail.com>	<AANLkTikjgeEWMbcdmxFM6MU7blFf9H_Xm1T0qEpUxd6L@mail.gmail.com>	<1279995315.4817.134.camel@pracovna>
	<7E79416ABDDDFC4E8C85571D0B5CAB3F137CE453A6@INBANSXCHMBSA1.in.alcatel-lucent.com>
In-Reply-To: <7E79416ABDDDFC4E8C85571D0B5CAB3F137CE453A6@INBANSXCHMBSA1.in.alcatel-lucent.com>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigDB81241B1CCE2899CA485721"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: USB Driver uhci.c legacy mode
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
X-List-Received-Date: Sun, 01 Aug 2010 16:28:08 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigDB81241B1CCE2899CA485721
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 07/27/2010 06:54 AM, D, Eshwar (Eshwar) wrote:
> HI,
>    I would like to contribute for EHCI driver.. Let me know if any spac=
e is available for me... By the way I already spoke to Ales & Vladimir...=
=20
>
>  =20
AFAIK nobody else is working on EHCI even if it's important.
Unfortunately I can't give you write access to offical bzr both because
of legal and technical reasons. I recommend creating an account at
launchpad. Also I recommend sending early patches to ML even if they
don't work so nobody gets an impression that you've just disappeared and
so we can comment early on your code. Some mistakes may go unnoticed on
some hardware but be fatal on some other hardware.
> Regards
> Eshwar
>
>  =20
>> -----Original Message-----
>> From: grub-devel-bounces+eshwar.d=3Dalcatel-lucent.com@gnu.org=20
>> [mailto:grub-devel-bounces+eshwar.d=3Dalcatel-lucent.com@gnu.org
>> ] On Behalf Of Ale=C5=A1 Nesrsta
>> Sent: Saturday, July 24, 2010 11:45 PM
>> To: The development of GNU GRUB
>> Subject: Re: USB Driver uhci.c legacy mode
>>
>> Hi, I am sorry to be late with answer, unfortunately, I have=20
>> few time during our school holidays...
>> To Your questions, chronologically:
>>
>>    =20
>>> how would i surely know that grub usb driver would not work on this=20
>>> platform?
>>>      =20
>> None of current USB drivers will work if Your PC is EHCI-only=20
>> PC. One way how to find it I described before (via lspci).=20
>> But You have to be sure You have properly set USB part in=20
>> BIOS (or You should try all possible USB BIOS configurations=20
>> etc. ...).
>> Another way is for example to find detailed specification of=20
>> Your laptop HW. I tried shortly to find something on Internet=20
>> but there are specifications like "USB 2.0 compatible" etc.=20
>> and the same specifications are often used also for=20
>> controllers which includes OHCI/UHCI USB 1.0 too - so, I am not sure.
>>
>> Definitely You can find it by check of HCSPARAMS register of EHCI.
>> According EHCI specification, this 32-bit register should be=20
>> at USBBASE
>> + 08h (USBBASE pointer should be in PCI configuration registers at PCI=

>> base + 10h).
>> Bits 15:12 of HCSPARAMS should be nonzero. If You find zero=20
>> there, You have EHCI-only controller (without OHCI/UHCI=20
>> companion controllers) in Your PC, i.e., Your USB controller=20
>> is currently not directly supported by GRUB :-(
>>
>>
>>    =20
>>> jonatan perry wrote:
>>> i have another question regarding grub usb ehci support - is such=20
>>> support under development? is such support are planned to=20
>>>      =20
>> be? what is=20
>>    =20
>>> the current status?
>>>      =20
>> Hm, I am not the right person to answer these questions=20
>> properly, I am not coordinator... Maybe Vladimir Serbinenko=20
>> will answer it better.
>>
>> >From my point of view:
>> - Development of EHCI is planned.
>> - Current status of EHCI driver development - probably 0%.=20
>> AFAIK, nobody is currently working on EHCI support. But I=20
>> could be wrong and it can change at any time.
>>
>> I was asked some months ago by Vladimir, if I am interesting=20
>> also in EHCI. I answered "no" originally - because I thought=20
>> that all EHCI controllers have also companion OHCI/EHCI=20
>> controllers and speed of USB
>> 1.0/1.1 devices is not critical for GRUB (because it is "only"
>> bootloader...).
>> I changed point of view from some reasons short time ago. I=20
>> wanted, at least, find why some devices are not working on my=20
>> EHCI/UHCI port - it looks like problem is on powering of=20
>> ports (but UHCI has no power control of its ports - or, at=20
>> least, it is not written in UHCI specification...). I think=20
>> that this problem is maybe somewhere in EHCI, so I want to=20
>> start some experiments with EHCI.
>>
>> But:
>> - GRUB USB development is currently focused on enhancement=20
>> and debugging of current USB drivers and related code - for=20
>> example hot-plugging and hub support. I want to help with=20
>> these things first before doing something new (and generate=20
>> new bugs...).
>> - EHCI is different and more complex than OHCI/UHCI
>> - it looks like I will too busy in next weeks/months. So, if=20
>> EHCI support will depend only on me, it will take very long=20
>> time... Maybe somebody else will start development of EHCI=20
>> driver sooner (or maybe it is started?)...?
>>
>> With regards
>> Ales
>>
>>
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
>>    =20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>  =20


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigDB81241B1CCE2899CA485721
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAkxVlaEACgkQNak7dOguQglZ3gEAgKLaCZP6+3gYZKii/bDGaTS+
2f+1yfS9UIMyOdtHaCcA/icNBJF30OEXJvdpVPh6bWHlq2Ivi19K8z605WJZMO9a
=t8e6
-----END PGP SIGNATURE-----

--------------enigDB81241B1CCE2899CA485721--

