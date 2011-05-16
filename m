Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QM3k1-0002rv-HW
	for mharc-grub-devel@gnu.org; Mon, 16 May 2011 15:46:09 -0400
Received: from eggs.gnu.org ([140.186.70.92]:59540)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QM3jz-0002qX-3B
	for grub-devel@gnu.org; Mon, 16 May 2011 15:46:08 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QM3jy-00020r-1h
	for grub-devel@gnu.org; Mon, 16 May 2011 15:46:07 -0400
Received: from mail-wy0-f169.google.com ([74.125.82.169]:52031)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>)
	id 1QM3jv-0001yP-16; Mon, 16 May 2011 15:46:03 -0400
Received: by wyf19 with SMTP id 19so4599543wyf.0
	for <multiple recipients>; Mon, 16 May 2011 12:46:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=faURbpva5Uytpprx4BJbuTKocM2TxVWkbEdWqCN4qPs=;
	b=PKb7ZxYeNA7qBWw3W4+2wH8Zt67n6jTRm4+P3sp5JQfeY37Cx/i9rf4Q4R1zinBWpR
	TeViac6csgrnFTinInOlbwg4ND8JKPMzm6IQXnPRphhTpFNf4pBds/GT1bS6bAgQBGcl
	PANStUqqVmLLmGNqaNWISn/lOmaR/80nqVqCs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=VeofV/OsiSnZQzo2+uI/HfolfkbL+FUZjQDj7w/sS1a2ncvPUGxGjEyUl0xzrfN73Y
	VNDUkMDzTr6Q0vSH1BTdOy90bjI7DeIUSn8ke4LGZc3aj7/exaS4rMJ+t4Tt+7fAzVNa
	rSSxejE8KzZZceFXshm8Vu/9jGpiOVNtMSC4M=
Received: by 10.216.150.153 with SMTP id z25mr4401995wej.89.1305575162067;
	Mon, 16 May 2011 12:46:02 -0700 (PDT)
Received: from debian.x201.phnet (gprs13.swisscom-mobile.ch [193.247.250.13])
	by mx.google.com with ESMTPS id
	f30sm2739620wef.31.2011.05.16.12.46.00
	(version=TLSv1/SSLv3 cipher=OTHER);
	Mon, 16 May 2011 12:46:01 -0700 (PDT)
Message-ID: <4DD17EF4.10003@gmail.com>
Date: Mon, 16 May 2011 21:45:56 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.15) Gecko/20110402 Iceowl/1.0b2 Icedove/3.1.9
MIME-Version: 1.0
To: gnewsense-dev <gnewsense-dev@nongnu.org>, 
	rms / fsf sysadmin / fsf volunteers / lemote <lemote@gnu.org>,
	loongson-dev@googlegroups.com, 
	The development of GRUB 2 <grub-devel@gnu.org>,
	Danny Clark <djbclark@freedomincluded.com>
Subject: Re: Fuloong liberated
References: <4DD0EA8A.4080301@gmail.com>
In-Reply-To: <4DD0EA8A.4080301@gmail.com>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig8BD4CCD8FCEC0322F73BC772"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.169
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
X-List-Received-Date: Mon, 16 May 2011 19:46:08 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig8BD4CCD8FCEC0322F73BC772
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 16.05.2011 11:12, Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
> Hello all. As you all probably know the Floong as shipped by lemote use=
s
> a 64K binary blob to initialize the video which makes it non-free.
> Fortunately now there is an alternative: GRUB2. To generate firmware
> image do:
> bzr branch http://bzr.savannah.gnu.org/r/grub/trunk/grub
> cd grub
> ./configure --target=3Dmipsel --with-platform=3Dloongson
> make
> ./grub-mkimage -C xz -O mipsel-fuloong-flash -o grub.img -d grub-core/
> normal linux ata usb_keyboard ohci part_msdos ext2 xfs part_gpt ls halt=

> reboot usbms gzio
This selection gives you a shell. On more ideas how to customize it a
page about our Coreboot port is handy (many parts are similar with some
adjustments, I'll write manual entry later):
http://74.6.238.254/search/srpcache?ei=3DUTF-8&p=3Dhttp%3A%2F%2Fgrub.enbu=
g.org%2FCoreBoot&u=3Dhttp://cc.bingj.com/cache.aspx?q=3Dhttp%3a%2f%2fgrub=
=2Eenbug.org%2fCoreBoot&d=3D4866528855460123&mkt=3Den-US&setlang=3Den-US&=
w=3D2a582f22,ed203179&icp=3D1&.intl=3Dus&sig=3DI2yqDI7Mj.pG4UxQZUE_PA--
(our server is down, it's link to a cached version)
> The resulting grub.img can be flashed using flashrom
> http://flashrom.org/Flashrom. Be sure to have backup chip before
> flashing. Fortunately the chip is socketed so you can easily replace it=
=2E
> Although the image such created worked fine for me, it wasn't tested
> enough yet so have a backup chip and please, report if you encounter an=
y
> problems.
>
> Have fun
>
> @Danny, @Lemote: is anybody interested in distributing Fuloongs with GR=
UB
> @FSF, rms: if anybody distributes Fuloong this way can it be endorsed b=
y
> FSF?
>


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig8BD4CCD8FCEC0322F73BC772
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk3RfvQACgkQNak7dOguQgmmmwEAwzn9GzAQlc6DgoP+uFusrbkd
TC+pe+ZeWQ5bgDLKlvQA/AiVMugnJPbO8WlJZm8bubBvaiRFsw5fPGg2OtTXpOD9
=oPtT
-----END PGP SIGNATURE-----

--------------enig8BD4CCD8FCEC0322F73BC772--

