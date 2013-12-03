Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VnrzC-00031q-GG
	for mharc-grub-devel@gnu.org; Tue, 03 Dec 2013 10:34:06 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57358)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vnrz4-0002nu-6A
	for grub-devel@gnu.org; Tue, 03 Dec 2013 10:34:03 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vnryx-0006hN-DW
	for grub-devel@gnu.org; Tue, 03 Dec 2013 10:33:58 -0500
Received: from mail-wi0-x22c.google.com ([2a00:1450:400c:c05::22c]:44737)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vnryx-0006h4-2l
	for grub-devel@gnu.org; Tue, 03 Dec 2013 10:33:51 -0500
Received: by mail-wi0-f172.google.com with SMTP id en1so6708475wid.11
	for <grub-devel@gnu.org>; Tue, 03 Dec 2013 07:33:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=z1q/CluyMgoVC+Bd4+avIZJ75Gigta5ExLWzBNuMd8g=;
	b=gVPFcsOXVgt2eGlAgFdwfdhM+Rl28iN/+0M+fd0kj00PmSqhYkEW/n07U5rjFT3Huv
	ClXqhkyNg6+viD9thOJ+9I9J/bZMkfOZJzjRcxszhhK2Cm3fGfCE1uIDW6oDDrBUj4UU
	SQzTERl85MMA11dAef48CnD+BW3apXpXuerjrgLtuYdzrC0Z5LXCoo7ah1ySZTa9Uquq
	s249CjSlqSr+Yf11D1F07BrIRNhm+4qPN1GsMslx9OLNyaOLUg3zYPhMHiGCqD4s/qkT
	OwKk5g+SRtUeoAqtnro3rTYlgMCvZx9s3teu391Owb11A3Ydlf0g3sPC7DN/GbRUT/xB
	sBvA==
X-Received: by 10.194.63.228 with SMTP id j4mr6711757wjs.34.1386084830031;
	Tue, 03 Dec 2013 07:33:50 -0800 (PST)
Received: from [192.168.42.154] (194-227.197-178.cust.bluewin.ch.
	[178.197.227.194])
	by mx.google.com with ESMTPSA id hv5sm6466026wib.2.2013.12.03.07.33.45
	for <multiple recipients>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Tue, 03 Dec 2013 07:33:49 -0800 (PST)
Message-ID: <529DF9D5.2060301@gmail.com>
Date: Tue, 03 Dec 2013 16:33:41 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: Fabio Fantoni <fabio.fantoni@m2r.biz>, 
	The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: [Xen-devel] pvgrub2 is merged
References: <527EA084.6000706@gmail.com>	<alpine.DEB.2.00.1311141657530.28334@procyon.dur.ac.uk>	<52850918.1040406@gmail.com>	<alpine.DEB.2.00.1311141835430.28334@procyon.dur.ac.uk>	<52851D28.1090905@gmail.com>	<52851D77.6060203@gmail.com>	<alpine.DEB.2.00.1311142058000.23922@procyon.dur.ac.uk>	<5285440B.2040301@gmail.com>	<5293733B.3090604@m2r.biz>	<alpine.DEB.2.00.1311251913210.16022@procyon.dur.ac.uk>	<5294E157.90708@m2r.biz>	<20131126221221.3fe316e3@opensuse.site>	<5295D867.9050306@m2r.biz>	<5295DCA0.2010805@gmail.com>	<529616EA.4000504@m2r.biz>	<529617B7.2020507@gmail.com>	<52961CD5.1040009@m2r.biz>
	<20131127213552.3120f5e5@opensuse.site>
	<52973FF8.7040502@m2r.biz> <52974D98.3090608@gmail.com>
	<5297508C.40607@m2r.biz> <52987A43.9070806@m2r.biz>
	<52987D7F.3050006@gmail.com> <52988F86.6050008@m2r.biz>
	<529DB2F1.4080509@m2r.biz> <529DB363.7080003@gmail.com>
	<529DBED9.80105@m2r.biz> <529DC07E.8000201@gmail.com>
	<529DE3FD.90002@m2r.biz>
In-Reply-To: <529DE3FD.90002@m2r.biz>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2XXONKREMVVSEFGIQCXCV"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::22c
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
X-List-Received-Date: Tue, 03 Dec 2013 15:34:05 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2XXONKREMVVSEFGIQCXCV
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 03.12.2013 15:00, Fabio Fantoni wrote:
> Il 03/12/2013 12:29, Vladimir '=CF=86-coder/phcoder' Serbinenko ha scri=
tto:
>> On 03.12.2013 12:22, Fabio Fantoni wrote:
>>> Il 03/12/2013 11:33, Vladimir '=CF=86-coder/phcoder' Serbinenko ha sc=
ritto:
>>>> On 03.12.2013 11:31, Fabio Fantoni wrote:
>>>>> If you need more tests/informations tell me and I'll post them.
>>>> I've already asked you for exact kernel that I can download (and SHA=
512
>>>> to check it's the same one) and got only vague response
>>>>
>>> Thanks for reply.
>>> The actual kernel used is from this package:
>>> http://packages.debian.org/sid/linux-image-3.11-2-amd64
>>>
>>> I already checked kernel's files integrity with md5 (using the debian=

>>> package's md5sums file and is correct).
>>> Same domU with pygrub with manual and minimal grub.cfg configuration =
and
>>> it boots correctly, but with pvgrub2 and grub.cfg created automatical=
ly
>>> (see attachment of previous mail) it doesn't boot.
>>>
>> With HEAD:
>> phcoder@debian:12:21:06:~/compile/bt/x86_64-xen$ ar x
>> ~/downloads/linux-image-3.11-2-amd64_3.11.8-1_amd64.deb
>> phcoder@debian:12:23:29:~/compile/bt/x86_64-xen$ tar --xz -xf data.tar=
=2Exz
>> phcoder@debian:12:28:36:~/compile/bt/x86_64-xen$ sha512sum
>> boot/vmlinuz-3.11-2-amd64
>> 002bc39cfc0191614ec380a44993d20691e1dc8791a8c6f3a163777ef6fb733243d3da=
48760b2eedfc3ab9b8bd7b8fe2d473cdd3a91eb3d855eb4f3db9f7b6df
>>
>>   boot/vmlinuz-3.11-2-amd64
>> phcoder@debian:12:23:38:~/compile/bt/x86_64-xen$ ./grub-mkstandalone
>> --grub-mkimage=3D./grub-mkimage -o grub.xen -O x86_64-xen -d grub-core=
/
>> boot/vmlinuz-3.11-2-amd64
>>
>>                               GNU GRUB  version 2.00
>>
>>     Minimal BASH-like line editing is supported. For the first word, T=
AB
>>     lists possible command completions. Anywhere else TAB lists possib=
le
>>     device or file completions.
>>
>>
>> grub> insmod xzio
>> grub> linux /boot/vmlinuz-3.11-2-amd64
>> grub> boot
>> [    0.000000] Initializing cgroup subsys cpuset
>> [    0.000000] Initializing cgroup subsys cpu
>> [    0.000000] Initializing cgroup subsys cpuacct
>>
>> I've uploaded my grub.xen to
>> http://download-mirror.savannah.gnu.org/releases/grub/phcoder/grub.xen=
=2Exz
>>
>>> Thanks for any reply.
>>>
>>
>=20
> Thanks for your reply.
> I tried with your build and gave me:
>=20
> Caricamento Linux 3.11-2-amd64...
> errore: not xen image.
> Caricamento ramdisk iniziale...
> errore: ? necessario caricare il kernel prima.
>=20
> I also rebuilt pvgrub2 from clean directory, full logs of configure,
> make and xl create on attachment.
> Also in this case domU destroys on kernel and initrd loading.
> I not understand what are my errors and/or forgetfulness.
>=20
$ sha512sum /boot/vmlinuz-3.11-2-amd64
Did you try with kernel embed in GRUB?
Did you try root/linux/initrd/boot sequence manually?


------enig2XXONKREMVVSEFGIQCXCV
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlKd+dYACgkQmBXlbbo5nOs/tAD+PIUqmF/MGgoYoVEsw3Pr7Psv
kCuwu09iAQqZOjHJS2AA/Rw+D+5uuq93ml71YK+9CIdCMuBh2zrBUd09xo64muNZ
=iIpX
-----END PGP SIGNATURE-----

------enig2XXONKREMVVSEFGIQCXCV--

