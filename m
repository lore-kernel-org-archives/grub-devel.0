Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gtZNF-0007Oh-Rd
	for mharc-grub-devel@gnu.org; Tue, 12 Feb 2019 09:49:25 -0500
Received: from eggs.gnu.org ([209.51.188.92]:36910)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <moocan2112@yahoo.fr>) id 1gtZNE-0007ND-4V
	for grub-devel@gnu.org; Tue, 12 Feb 2019 09:49:25 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <moocan2112@yahoo.fr>) id 1gtZN5-0003cK-Kh
	for grub-devel@gnu.org; Tue, 12 Feb 2019 09:49:20 -0500
Received: from sonic306-20.consmr.mail.ir2.yahoo.com ([77.238.176.206]:42735)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <moocan2112@yahoo.fr>) id 1gtZN4-0003Yt-KJ
	for grub-devel@gnu.org; Tue, 12 Feb 2019 09:49:15 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.fr; s=s2048;
	t=1549982952; bh=hGgCXQoEGi0IiwIuHNpO/0ZZ7lnFQa3jAsNPtndUt7I=;
	h=Date:From:To:Subject:References:From:Subject;
	b=VkzMVZQV+2JWSliI+q15PPSMIeDVchcJDMFl9xj5k/gRae+a6giDjMwJ+8j8Zx/r8VOfEyk2KsoijZE+tk8KN9n5ydrWaFFuk/C47whmQmJaa/cO6f4lXpnlQXRLWOqG7Bl6CNsb7cdaBa6BvpTEcASgyHd2e4hIhRM/iTAVvdX1cqJkLwYyPABR38BzEdFnAY8oNpA3XD4arEaTSVuEeCM2WbAnT5QrpnOV4FQ9x58UnilyH8BdD+H3FP+cdHXSMf/NUyOfEtEp79PITaThaw62Akov9f6lUhspgnV1ezbP+oiVBb+aZqWi7OAAbM357dq7Su8IxzxKl96adBNCJQ==
X-YMail-OSG: Z2rgb8EVM1kWwdbAlMNvkTwOjIm5gXyRc7QfJcBGELo4Wc0HIFljvNNuJSuTLsE
	aUsH6CDnbJ8cMhoDVwVyvJBHhSJpVBanBFC1WxG12ZQayrhUJumhB4oNaF.CmiW_7njTBJUX4UV2
	uIwU7aTc2vMNPUuSVjLvxiTmnIomGjtmrLxL95INUEoe0BPBQC9RUzT0KujSEJxf2UfuVY_KEf0a
	CHzohEOjVRKOUQYy.HUXl.EjcrOIBR5hBd.aw9heXW95jBhqak55555dMlX8U2aD6dAjMrBkMWdd
	LTuVGt.FQKMtl03xcnFOHfEXYqpeUK0v9PLhkcxTX8ZIsvr1.RAcctzfewvX6s8jBWcOmHP2yOWf
	TuW1hCQSIm5i1tT6N1HD4KkSdmhfQR3ahQu5Yx4MKfAlniDX1BYxhQdpOAdQdjILwdFdRXroyV9n
	uJlBJPZWoKh6xeEUz3sBOiOOXHtQm9OWyPr3FvpRB6GYn6kltxmZ2yW79teK68gHRJGLyFhspmdA
	sSEXNBwej1YpmFBn6tPCn5Kc4AmrB7MD4P8k2f_J4ucZ_RRZ20ZZVvhyf7lKndkO6WfbnhzVoeRZ
	S2PVUVK.7Ml9HA.iHjO3guGSJRRyINswiW2qhe7CWoW9kzcJLHiej_YpgM8tWsQmh8SAVcSz5b0b
	xskfWzlO0.dM1wfpCMui9kshiDSotfjmwcMHTghcL_.DK1Wo_BglB9f2qb0nRcI5LKT1EaqEat1X
	V8_2cTKgFpfsf.GybJvvMnlSVyepw1jt6.PsN.jdeqqqzWRefje5hMzEhTSYe_TTkwo3o1yUBhlB
	c1w_qyNK0SFnsS3WqIiLbrMEJUdHeeYh_6_FnjBs10W5ta63W3ySZ0da99tOH6pDX59BFZM0c8dN
	Rr1yqvXppRvwIEHWJGb0jgZxEYX7y92Zzkpgjo.DbZVtb_H40vfjge34HxPuuYKUwcxVcM6vqhOn
	AnIxxDojBd0oHlIDa94BZtwd2JphJdGMkuyl7L3Jmt_d0xkktXTdiEya0C0yIpyJTwwkQ2R07PqF
	Nve2KxTPcuIIKzxzBGS6u8KQoXB8Bmp2cy2blVSuYxyLRQhhJbhoC8cJC
Received: from sonic.gate.mail.ne1.yahoo.com by
	sonic306.consmr.mail.ir2.yahoo.com with HTTP;
	Tue, 12 Feb 2019 14:49:12 +0000
Date: Tue, 12 Feb 2019 14:48:59 +0000 (UTC)
From: moo can <moocan2112@yahoo.fr>
To: grub-devel@gnu.org
Message-ID: <1155552533.3804905.1549982939368@mail.yahoo.com>
Subject: Boot from RAW disk image
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_3804904_483909402.1549982939366"
References: <1155552533.3804905.1549982939368.ref@mail.yahoo.com>
X-Mailer: WebService/1.1.13041 YMailNorrin Mozilla/5.0 (Windows NT 10.0; Win64;
	x64; rv:63.0) Gecko/20100101 Firefox/63.0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 77.238.176.206
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 12 Feb 2019 14:49:25 -0000

------=_Part_3804904_483909402.1549982939366
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Dear developers,
To update many old production servers never updated I need to use an old CentOS 5.6 live CD (CentOS-5.6-i386-LiveCD.iso) which does not support loopback method. Impossible to get it to work, impossible to boot it always cannot find root file system!
dd'ing this iso to an USB key does not work too. LiveCD does not boot.
So I have using severals method and created a HDD which is booting and working.
This HDD has the following settings:Disk /dev/sdb: 775,2 MiB, 812851200 bytes, 1587600 sectors 
Units: sectors of 1 * 512 = 512 bytes 
Sector size (logical/physical): 512 bytes / 512 bytes I/O size (minimum/optimal): 512 bytes / 512 bytes
Disklabel type: dos 
Disk identifier: 0x8a965d8b

Device     Boot Start     End Sectors  Size Id Type
/dev/sdb1  * 128 1583231 1583104  773M  c W95 FAT32 (LBA)
I made a raw image of this disk using dd.
Here is the settings of the disk image:Units: sectors of 1 * 512 = 512 bytes 
Sector size (logical/physical): 512 bytes / 512 bytes I/O size (minimum/optimal): 512 bytes / 512 bytes 
Disklabel type: dos Disk identifier: 0x8a965d8b

Device                                                                
CentOS-5.6-i386-LiveHDD-Working.img
Boot Start     End Sectors  Size Id Type
*      128 1583231 1583104  773M c W95 FAT32 (LBA)
if I try to boot directly from GRUB the physical HDD it is working. 
grub ls return: (hdd) (hdd,msdos1)
set root=(hdd)
chainloader +1
But if I try to boot from the raw disk imageinsmod part_msdos
insmod fat
loopback hdd /boot/img/CentOS-5.6-i386-LiveHDD-Working.img
grub ls return : (hdd) (hdd,msdos1)
set root=(hdd)
chainloader +1This does not boot and I have an empty screen with a blinking cursor.
I tried to export MBR from the physical disk using dddd if=/dev/sdb of=~/CentOS-5.6-i386-LiveHDD-Working.mbr bs=512 count=1
and boot from itinsmod part_msdos
insmod fat
loopback hdd /boot/img/CentOS-5.6-i386-LiveHDD-Working.img
set root=(hdd)
chainloader (hd0,gpt1)/boot/img/CentOS-5.6-i386-LiveHDD-Working.mbr
This does not boot too and I have an empty screen with a blinking cursor.

Is it possible to boot from a RAW disk image ?
Kind RegardsFabien




------=_Part_3804904_483909402.1549982939366
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<html><head></head><body><div class=3D"ydp650de71dyahoo-style-wrap" style=
=3D"font-family:Helvetica Neue, Helvetica, Arial, sans-serif;font-size:13px=
;">Dear developers,</div><div class=3D"ydp650de71dyahoo-style-wrap" style=
=3D"font-family:Helvetica Neue, Helvetica, Arial, sans-serif;font-size:13px=
;"><br></div><div class=3D"ydp650de71dyahoo-style-wrap" style=3D"font-famil=
y:Helvetica Neue, Helvetica, Arial, sans-serif;font-size:13px;"><span>To up=
date many old production servers never updated I need to use an old
 CentOS 5.6 live CD (CentOS-5.6-i386-LiveCD.iso) which does not support loo=
pback method. Impossible to get it to=20
work, impossible to boot it always <code>cannot find root file system!</cod=
e></span></div><div class=3D"ydp650de71dyahoo-style-wrap" style=3D"font-fam=
ily:Helvetica Neue, Helvetica, Arial, sans-serif;font-size:13px;"><span><co=
de><br></code></span></div><div class=3D"ydp650de71dyahoo-style-wrap" style=
=3D"font-family:Helvetica Neue, Helvetica, Arial, sans-serif;font-size:13px=
;"><span>dd'ing this iso to an USB key does not work too. LiveCD does not b=
oot.</span></div><div class=3D"ydp650de71dyahoo-style-wrap" style=3D"font-f=
amily:Helvetica Neue, Helvetica, Arial, sans-serif;font-size:13px;"><span><=
br></span></div><div class=3D"ydp650de71dyahoo-style-wrap" style=3D"font-fa=
mily:Helvetica Neue, Helvetica, Arial, sans-serif;font-size:13px;"><span>So=
 I have using severals method and created a HDD which is booting and workin=
g.</span></div><div class=3D"ydp650de71dyahoo-style-wrap" style=3D"font-fam=
ily:Helvetica Neue, Helvetica, Arial, sans-serif;font-size:13px;"><span><br=
></span></div><div class=3D"ydp650de71dyahoo-style-wrap" style=3D"font-fami=
ly:Helvetica Neue, Helvetica, Arial, sans-serif;font-size:13px;"><span>This=
 HDD has the following settings:</span></div><div class=3D"ydp650de71dyahoo=
-style-wrap" style=3D"font-family:Helvetica Neue, Helvetica, Arial, sans-se=
rif;font-size:13px;"><span><span><pre><code>Disk /dev/sdb: 775,2 MiB, 81285=
1200 bytes, 1587600 sectors=20
Units: sectors of 1 * 512 =3D 512 bytes=20
Sector size (logical/physical): 512 bytes / 512 bytes I/O size (minimum/opt=
imal): 512 bytes / 512 bytes
Disklabel type: dos=20
Disk identifier: 0x8a965d8b

Device     Boot Start     End Sectors  Size Id Type
/dev/sdb1  * 128 1583231 1583104  773M  c W95 FAT32 (LBA)</code></pre></spa=
n></span><div><br></div><div>I made a raw image of this disk using dd.</div=
><div><br></div><div><span>Here is the settings of the disk image:</span></=
div><div><span><span><pre><code>Units: sectors of 1 * 512 =3D 512 bytes=20
Sector size (logical/physical): 512 bytes / 512 bytes I/O size (minimum/opt=
imal): 512 bytes / 512 bytes=20
Disklabel type: dos Disk identifier: 0x8a965d8b

Device                                                               =20
CentOS-5.6-i386-LiveHDD-Working.img
Boot Start     End Sectors  Size Id Type
*      128 1583231 1583104  773M c W95 FAT32 (LBA)</code></pre></span></spa=
n><span></span><div><br></div><div>if I try to boot directly from GRUB the =
physical HDD it is working.</div> <span><p><code>grub ls</code> return: <co=
de>(hdd) (hdd,msdos1)</code></p>

<pre><code>set root=3D(hdd)
chainloader +1
</code></pre></span><span></span><div><div>But if I try to boot from the ra=
w disk image</div><div><span><pre><code>insmod part_msdos
insmod fat
loopback hdd /boot/img/CentOS-5.6-i386-LiveHDD-Working.img</code></pre></sp=
an><span><p><code>grub ls</code> return : <code>(hdd) (hdd,msdos1)</code></=
p></span><span><pre><code>set root=3D(hdd)
chainloader +1</code></pre></span><div>This does not boot and I have an emp=
ty screen with a blinking cursor.</div><div><br></div><div>I tried to expor=
t MBR from the physical disk using dd<span><pre>dd if=3D<i>/dev/sdb</i> of=
=3D~/CentOS-5.6-i386-LiveHDD-Working.mbr bs=3D512 count=3D1<span><span><br>=
</span></span></pre></span>and boot from it</div><span><span><pre><code>ins=
mod part_msdos
insmod fat
loopback hdd /boot/img/CentOS-5.6-i386-LiveHDD-Working.img<br><span><span><=
pre><code>set root=3D(hdd)
chainloader (hd0,gpt1)/boot/img/CentOS-5.6-i386-LiveHDD-Working.mbr</code><=
code></code><br><code></code></pre></span></span></code></pre></span></span=
></div><div><span>This does not boot too and I have an empty screen with a =
blinking cursor.</span><br></div></div></div><div><span><br></span></div><d=
iv><span>Is it possible to boot from a RAW disk image ?</span></div><div><s=
pan><br></span></div><div><span>Kind Regards</span></div><div><span>Fabien<=
br></span></div><div><span><br></span></div><div><span></span><br></div><di=
v><br></div></div></body></html>
------=_Part_3804904_483909402.1549982939366--

