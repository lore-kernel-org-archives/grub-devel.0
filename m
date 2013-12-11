Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VqiNN-0004RF-6J
	for mharc-grub-devel@gnu.org; Wed, 11 Dec 2013 06:54:49 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57775)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VqiNH-0004Px-7A
	for grub-devel@gnu.org; Wed, 11 Dec 2013 06:54:47 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VqiNC-0006Yc-U1
	for grub-devel@gnu.org; Wed, 11 Dec 2013 06:54:43 -0500
Received: from mail-ee0-x22e.google.com ([2a00:1450:4013:c00::22e]:55761)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VqiNC-0006YL-MQ
	for grub-devel@gnu.org; Wed, 11 Dec 2013 06:54:38 -0500
Received: by mail-ee0-f46.google.com with SMTP id d49so2824270eek.19
	for <grub-devel@gnu.org>; Wed, 11 Dec 2013 03:54:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:content-type;
	bh=csnYajYKL8lyUcsQvAmaBn1x05+m0wjDy6OhD6x78mI=;
	b=y7cm2KWzzhQsJl7IuBegyynv2HPbt7qaMy170ryVYXQICAAQYRlqcCbpH9YqERgFhI
	8lgZo5cgCw7iGnigofY+U+PdMmTt212i8bKCIRhFPlMnFJfRF9/LDN0XvZnA59tAJmQ7
	ms6TEphTY+UnMSlUKu2QFQGlrC4BITv1WYDQogXxCuHcdjnA4PlOJ4dkp9cd5lpk0tag
	xGiNWql+gBJut1P4ZADc3DhS/MiDjZerhls9qXFdRBY6LKICurfdZcWVVhAUWSYzNjd/
	LqJDKKZuz1qjHipMUr695q29twT351qe4MY71x6iS0cQ/JH5OZs0Kq+NCcjUw0myHG+q
	JzpQ==
X-Received: by 10.14.179.130 with SMTP id h2mr1501732eem.34.1386762877805;
	Wed, 11 Dec 2013 03:54:37 -0800 (PST)
Received: from [192.168.1.16] (85-188.196-178.cust.bluewin.ch.
	[178.196.188.85])
	by mx.google.com with ESMTPSA id g7sm52691256eet.12.2013.12.11.03.54.36
	for <multiple recipients>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Wed, 11 Dec 2013 03:54:36 -0800 (PST)
Message-ID: <52A8527B.2090402@gmail.com>
Date: Wed, 11 Dec 2013 12:54:35 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131103 Icedove/17.0.10
MIME-Version: 1.0
To: Ian Campbell <Ian.Campbell@citrix.com>
Subject: Re: [Xen-devel] pvgrub2 is merged
References: <527EA084.6000706@gmail.com>
	<1384360619.29080.0.camel@kazak.uk.xensource.com>
	<5283C406.7010708@gmail.com>
	<1384418221.7059.30.camel@dagon.hellion.org.uk>
	<52A850D4.40900@gmail.com>
	<1386762709.30271.60.camel@kazak.uk.xensource.com>
In-Reply-To: <1386762709.30271.60.camel@kazak.uk.xensource.com>
X-Enigmail-Version: 1.6
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="XCiI0g4QTK7G08R1CmHTbAb0q0D5GXtHH"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c00::22e
Cc: The development of GRUB 2 <grub-devel@gnu.org>,
	"xen-devel@lists.xen.org" <xen-devel@lists.xen.org>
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
X-List-Received-Date: Wed, 11 Dec 2013 11:54:47 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--XCiI0g4QTK7G08R1CmHTbAb0q0D5GXtHH
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 11.12.2013 12:51, Ian Campbell wrote:
> On Wed, 2013-12-11 at 12:47 +0100, Vladimir '=CF=86-coder/phcoder' Serb=
inenko
> wrote:
>> I can't confirm for 100% now, but I'll be 90-95% at FOSDEM and if I'll=

>> be ther I'm ok to give a talk. Is this offer still on the table?
>=20
> I'm afraid the deadline for submissions has passed (IIRC it was 1
> December, at least for the virt devroom).
>=20
Ok, np
> Ian.
>=20
>> On 14.11.2013 09:37, Ian Campbell wrote:
>>> On Wed, 2013-11-13 at 19:25 +0100, Vladimir '=CF=86-coder/phcoder' Se=
rbinenko
>>> wrote:
>>>> On 13.11.2013 17:36, Ian Campbell wrote:
>>>>> On Sat, 2013-11-09 at 21:52 +0100, Vladimir '=CF=86-coder/phcoder' =
Serbinenko
>>>>> wrote:
>>>>>> Hello, all. pvgrub2 has just became part of upstream grub as ports=
 i386-xen and x86_64-xen.
>>>>>> http://git.savannah.gnu.org/cgit/grub.git
>>>>>
>>>>> I was just talking to some folks here and we thought this might mak=
e an
>>>>> interesting topic for a talk at fosdem e.g. in the virt and iaas ro=
om.
>>>>> http://lists.xen.org/archives/html/xen-devel/2013-10/msg01824.html
>>>>> http://www.xenproject.org/about/events/viewevent/74-fosdem-2014-vir=
tualization-and-iaas-devroom.html
>>>>>
>>>>> I guess you have some interesting war stories from doing a pv port =
and
>>>>> all the kexec/launching stuff?
>>>>>
>>>> Yes, I can give a talk. Even though it's not clear to me what yet wh=
at
>>>> the contents will be.
>>>
>>> AFAICT you did this port with only a pretty minimal amount of input f=
rom
>>> Xen developers, xen-devel, etc which is pretty impressive. I thought =
you
>>> might have some interesting insights into some of the murkier corners=
 of
>>> the Xen PV architecture, things that were easier/harder than expected=
,
>>> perhaps some general thoughts or advice on doing a PV OS port etc.
>>>
>>>>  Does giving a talk gives right to stay at student
>>>> campus there? (it's the case for some conferences but not all)
>>>
>>> I can't find the reference but I seem to remember seeing somewhere th=
at
>>> fosdem offer neither travel not accommodation subsidies.
>>>
>>> Also, this is a devroom rather than main track. When I've given a
>>> devroom talk in the past it was never suggested to me, but I also nev=
er
>>> asked.
>>>
>>> Ian.
>>>
>>>
>>
>>
>=20
>=20
>=20



--XCiI0g4QTK7G08R1CmHTbAb0q0D5GXtHH
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlKoUnsACgkQmBXlbbo5nOt8KQD/amgrIUIIC8PIunbJTMmlcOgX
BEw3IYYxuJ3BY89AGQYA+wdJvntiTygCNSckuOuosceFqV9Cs+k4QJOd6Bm8Mw8L
=WLwO
-----END PGP SIGNATURE-----

--XCiI0g4QTK7G08R1CmHTbAb0q0D5GXtHH--

