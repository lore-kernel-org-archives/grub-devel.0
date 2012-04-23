Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SMKtQ-0005u0-CM
	for mharc-grub-devel@gnu.org; Mon, 23 Apr 2012 11:09:32 -0400
Received: from eggs.gnu.org ([208.118.235.92]:52257)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SMKtK-0005sp-9v
	for grub-devel@gnu.org; Mon, 23 Apr 2012 11:09:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SMKtI-00005W-1r
	for grub-devel@gnu.org; Mon, 23 Apr 2012 11:09:25 -0400
Received: from mail-wg0-f49.google.com ([74.125.82.49]:55304)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SMKtH-00004w-O4
	for grub-devel@gnu.org; Mon, 23 Apr 2012 11:09:23 -0400
Received: by wgbdr1 with SMTP id dr1so8842698wgb.30
	for <grub-devel@gnu.org>; Mon, 23 Apr 2012 08:09:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=nufj1pkqhS/Jq8bBFq4vuj25Ln/ROkEoxutbu9E7Af4=;
	b=NdhBvd99ecpOq57y67X6TgCBIEopx7K+H9097sZoRz4iq3lctpLB0QQ20Lg+dwko9K
	h0+usmFq/g2m9/USUMLdNFK3X1Xn0W0EUBR6rrtWpYMvDyt29KmMU3+g02pCp1ZbZZ2L
	AUbzaY/iXX8QuWRUODXYGNugbBjEtusUu2kD76VYDOV1xslOx3/QnsgWlCZuancxGzVU
	xyRKTd0udx+suu/vW1ubkjno57dQRArfEunyw+vZ2rE9CV/NHl7OfbtK4rnYxBcnhK5F
	cH/QKHSjcLusBa3UmgXUIRqPXxTDnZyEC9rYoGFL3jW/kaltJFYzCwZMqsM8OlT6b4Vi
	Qz3Q==
Received: by 10.180.80.70 with SMTP id p6mr22043126wix.21.1335193761800;
	Mon, 23 Apr 2012 08:09:21 -0700 (PDT)
Received: from debian.x201.phnet (1-234.197-178.cust.bluewin.ch.
	[178.197.234.1])
	by mx.google.com with ESMTPS id j3sm35963065wiw.1.2012.04.23.08.09.18
	(version=TLSv1/SSLv3 cipher=OTHER);
	Mon, 23 Apr 2012 08:09:20 -0700 (PDT)
Message-ID: <4F957096.7050706@gmail.com>
Date: Mon, 23 Apr 2012 17:09:10 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.3) Gecko/20120329 Icedove/10.0.3
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: grub2 md-linear unsupported?
References: <20120423131942.GB31280@omroep.nl> <4F95607A.8070300@kiilerich.com>
	<20120423142543.GD31280@omroep.nl>
	<CAF-6-Q17QqLYLeyRXUkgnVsgd56k9yAtOQV24duN1FkMxp2T0Q@mail.gmail.com>
In-Reply-To: <CAF-6-Q17QqLYLeyRXUkgnVsgd56k9yAtOQV24duN1FkMxp2T0Q@mail.gmail.com>
X-Enigmail-Version: 1.4
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigF73139A6D72B730F0C912244"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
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
X-List-Received-Date: Mon, 23 Apr 2012 15:09:31 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigF73139A6D72B730F0C912244
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 23.04.2012 17:02, Bean wrote:
> Hi,
>
> I believe it only support raid level 0/1/4/5/6/10. It's easy to add
> linear support, but i guess grub2 is currently in frozen state so you
> might need to wait a bit.
It depends on the kind of the problem. If it's just small probe issue
(like I suppose given that mdraid1x_linux.c has code to alias -1 to 0)
then it can be fixed before 2.00. If it's something more serious it will
have to wait.
>
> On Mon, Apr 23, 2012 at 10:25 PM, Leo Baltus
> <Leo.Baltus+grub2@tech.omroep.nl> wrote:
>> Op 23/04/2012 om 16:00:26 +0200, schreef Mads Kiilerich:
>>> On 04/23/2012 03:19 PM, Leo Baltus wrote:
>>>> Hi,
>>>>
>>>> I just tested with grub2-1.99-13 (fedora16) on an md-device with rai=
d-
>>>> level 'linear'.
>>>>
>>>> On grub2-install is says:
>>> Exactly which full command is it that fails?
>> Im am working from a busybox shell, prepare my disk, mount on /mnt,
>> polulate it with rsync, bind mount dev on it and do
>>
>>        chroot /mnt grub2-install /dev/sda
>>> What do you have in /boot/grub2/device.map?
>>>
>> I'm not using a device.map
>>
>>>> error: unsupported RAID level: -1.
>>>> /sbin/grub2-probe: error: no such disk.
>>>> Auto-detection of a filesystem of /dev/md0 failed.
>>>>
>>>> Is this really unsupported?
>>>>
>> --
>> Leo Baltus, internetbeheerder                         /\
>> NPO ICT Internet Services                            /NPO/\
>> Sumatralaan 45, 1217 GP Hilversum, Filmcentrum, west \  /\/
>> beheer@omroep.nl, 035-6773555                         \/
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigF73139A6D72B730F0C912244
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk+VcJYACgkQNak7dOguQgnRkQD+MLqAZRXXHyd64BjPRHVzZx/1
GNmfCq7FRrUeUpUuIWYBAL1kmoNFavUvHoeC953O8FEw494tgycnBpsHZ3BlE+lU
=Rzh0
-----END PGP SIGNATURE-----

--------------enigF73139A6D72B730F0C912244--

