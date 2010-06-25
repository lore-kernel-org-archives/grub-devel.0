Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OSDNA-0003ZV-D7
	for mharc-grub-devel@gnu.org; Fri, 25 Jun 2010 14:11:28 -0400
Received: from [140.186.70.92] (port=35823 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OSDN6-0003LR-Di
	for grub-devel@gnu.org; Fri, 25 Jun 2010 14:11:27 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OSDMp-0001JD-U5
	for grub-devel@gnu.org; Fri, 25 Jun 2010 14:11:09 -0400
Received: from mail-ww0-f41.google.com ([74.125.82.41]:49776)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OSDMp-0001J8-MG
	for grub-devel@gnu.org; Fri, 25 Jun 2010 14:11:07 -0400
Received: by wwf26 with SMTP id 26so1339282wwf.0
	for <grub-devel@gnu.org>; Fri, 25 Jun 2010 11:11:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=PetzoyBxRffgB8Z68N372JBBbcO8MMvPLFJQCW8fN2Q=;
	b=pJ+6OrhUeMIlr+YY1OQM++zC72YQjqHbyGjgPt3K/AuMgSx2ArtwNpeufk1fYk2RMs
	ZkD4Pwus710h+FCSmyRgVus44oMemhCtop9+RZWtcza4weluEweqXRQPRwzToUAtehlb
	1QpZxpTA2Y8fzo9l2MQqhMvHhoAUEDkRr1Ctk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=O7T17hPQGtllDaAPau0DCOF+Z1CgHWxa37God0yvIZ8XqS6ElTD4g20iwWDLxUtuch
	8oC2giHDXcPDGrvWnVy76zbiJXvaYCZqcSxWwrc0Tk2VlBckBia8g3V3qMPrLBMIgnIc
	nJtF7XYZRSiKedvXlFZt4F4m7EEAGd0XoOto8=
Received: by 10.227.137.79 with SMTP id v15mr908038wbt.163.1277489466983;
	Fri, 25 Jun 2010 11:11:06 -0700 (PDT)
Received: from debian.bg45.phnet (gprs51.swisscom-mobile.ch [193.247.250.51])
	by mx.google.com with ESMTPS id n50sm1816990weq.9.2010.06.25.11.11.00
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Fri, 25 Jun 2010 11:11:03 -0700 (PDT)
Message-ID: <4C24F133.80202@gmail.com>
Date: Fri, 25 Jun 2010 20:10:59 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.9) Gecko/20100515 Icedove/3.0.4
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <1268605383.2839.26.camel@homenes1>
	<4BB657BB.60801@gmail.com>	<1270669741.2732.129.camel@homenes1>
	<4BBCED68.3080900@gmail.com>	<1270762038.2730.37.camel@homenes1>
	<4BC892C3.3090507@gmail.com>	<1271794445.4221.93.camel@pracovna>	<1274485618.18038.56.camel@pracovna>	<4BF86523.4090509@gmail.com>
	<1274610426.5231.67.camel@pracovna>	<4BF93F58.3080307@gmail.com>
	<1274634978.6742.13.camel@pracovna>	<4BF9839A.2030704@gmail.com>
	<1274813892.18826.36.camel@pracovna>	<1275238274.6704.21.camel@pracovna>
	<4C02E60A.3060407@gmail.com>	<4C03AA29.2020807@gmail.com>
	<1275342853.4170.133.camel@pracovna>	<4C0451C4.90409@gmail.com>
	<1275426853.4968.64.camel@pracovna>	<4C05A579.7080106@gmail.com>
	<4C05C9AB.4010209@gmail.com>	<1275507597.4401.71.camel@pracovna>
	<4C06BB8D.3040300@gmail.com>	<1276451277.4592.6.camel@pracovna>
	<1277151846.14815.41.camel@pracovna>
In-Reply-To: <1277151846.14815.41.camel@pracovna>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig3B4C0031D9C84C0CA354A84C"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [RFT] Re: [Patch] [bug #26237] multiple problems with
	usb	devices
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
X-List-Received-Date: Fri, 25 Jun 2010 18:11:27 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig3B4C0031D9C84C0CA354A84C
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

>
> Hi Vladimir,
>
> now I have working SSH, so I committed my last work into usb branch
> (commented as "Faster OHCI, USB hub support, UHCI portstatus corr.",
> revision 2427).
>
> (Sorry if it is not the right way how to cooperate - should I make
> another, my own branch? Or wait first for your agreement about notified=

> patches? Or...?)
>
>  =20
It's the right way. If something is in branches/ as opposed to personal
directory it means that every dev is welcome to commit but it's highly
recommended to be present at IRC at the moment of commit and ping
original author if he's only too. The only exception is experimental
branch which is reviewed.
If you want more comments on your changes please send patches to ML
> Best regards
> Ales
>
>  =20
>> Hi Vladimir,
>>
>> one more idea:
>>
>> Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
>>    =20
>>> Hello, Ale=C5=A1. Today I merged usb branch into mainline. Now I've s=
tarted
>>> some work towards hotplugging and module autoloading. Currently it ju=
st
>>> checks portsstatus to see newly connected devices. Touble is that if =
you
>>> disconnect a device and plug a new one at its place this routine won'=
t
>>> notice anything because ports are polled only when enumerating
>>> usbdevices. We need a more reliable way to detect new devices. Perhap=
s
>>> we should try to assign addresses to any device without address and s=
ee
>>> if it responds to configuration request. If noone responds assume tha=
t
>>> no devices were newly connected.
>>> On Yeeloong 'usb' command lists hotplugged devices correctly but bulk=

>>> transfer fails with donehead=3D0.
>>>      =20
>> It can be result of bad toggling. If device does not accept
>> configuration, it does not reset toggle bits in its bulk endpoints.
>> But function grub_usb_set_configuration does reset of toggle bits in a=
ny
>> case. Perhaps function grub_usb_set_configuration should reset togglin=
g
>> only if configuration is accepted by device.
>>
>> Best regards
>> Ales
>>
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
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



--------------enig3B4C0031D9C84C0CA354A84C
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAkwk8TMACgkQNak7dOguQgmWKQEAmuK2T67uCVthV4IuZWqkYoPs
Z1lz/HVMuDThe/VAdBgBALc572qEdNlEgHKZuMj97xzxNoeiCeAUotC+a/dEGg2X
=r0Bk
-----END PGP SIGNATURE-----

--------------enig3B4C0031D9C84C0CA354A84C--

