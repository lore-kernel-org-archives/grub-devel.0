Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WLLxh-0003bg-6A
	for mharc-grub-devel@gnu.org; Wed, 05 Mar 2014 19:14:57 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34035)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rsb@ttmail.com>) id 1WLGwV-0001cW-1v
	for grub-devel@gnu.org; Wed, 05 Mar 2014 13:53:31 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <rsb@ttmail.com>) id 1WLGwM-0005Zd-Uf
	for grub-devel@gnu.org; Wed, 05 Mar 2014 13:53:22 -0500
Received: from smtp01.ttnetwebim.com ([93.155.108.162]:53610)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rsb@ttmail.com>) id 1WLGwM-0005Yk-M7
	for grub-devel@gnu.org; Wed, 05 Mar 2014 13:53:14 -0500
Received: from mail-ve0-f170.google.com ([209.85.128.170])
	by smtp01.ttnetwebim.com with esmtpsa (TLSv1:RC4-SHA:128)
	(Exim 4.80.1) (envelope-from <rsb@ttmail.com>) id 1WLGwG-0007Qu-M9
	for grub-devel@gnu.org; Wed, 05 Mar 2014 20:53:09 +0200
Received: by mail-ve0-f170.google.com with SMTP id pa12so1514313veb.29
	for <grub-devel@gnu.org>; Wed, 05 Mar 2014 10:53:05 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:date:message-id:subject:from:to
	:content-type;
	bh=Bs7h5BRhzv1NVBgWKdLvA/fkr9LXuX05gDGlGOhGeKk=;
	b=ZN3Sxxb12jxtdgTR7kmzhXPv9NOHHcz82KH0w09xeoblh62N+yUryCBopBrPmmVOFE
	V1km1U41JGKg575Wa/hZWS/dTOt8FURKfxurVnglfMt8VM3r0mC9zcUqYyxEvE9YRp3x
	K3YGr9E5wSBa5D6wHgGoJIocZDO43L21526wGLBDtlgXzwOVFFETxLtHHuqRySyVToM/
	LI5X7JljOZPZxDFvLWTIW0je3Kd38Wm0LTskDftMqcz7JqCm1YhbnJ8K723Av9MnaO64
	aUt3nWwjpNVq3l4Y/bTcirDdzZBiy8XqaGacWLbGlMUFnbfQ6ErYCpCUkOf67FAwBpfb
	Yr1Q==
X-Gm-Message-State: ALoCoQmSoqcwAD3Rm43jdhzfsMSjFOelme2mhlghE9JQ0FLhigOR9sgwbqw9ctCqb3hVkfs+UZ11
MIME-Version: 1.0
X-Received: by 10.221.20.199 with SMTP id qp7mr1235341vcb.24.1394045585848;
	Wed, 05 Mar 2014 10:53:05 -0800 (PST)
Received: by 10.220.146.145 with HTTP; Wed, 5 Mar 2014 10:53:05 -0800 (PST)
X-Originating-IP: [83.66.215.190]
Date: Wed, 5 Mar 2014 20:53:05 +0200
Message-ID: <CAPSTsksOYYX2xZkAL1hV=D60wcyHYbjQxL07oRh6zjoZfEqfGg@mail.gmail.com>
Subject: pxe-nfs-loop-iso syntax in grub.cfg
From: rsb <rsb@ttmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a11339e2ef2126f04f3e08755
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 93.155.108.162
X-Mailman-Approved-At: Wed, 05 Mar 2014 19:14:55 -0500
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
X-List-Received-Date: Wed, 05 Mar 2014 18:53:31 -0000

--001a11339e2ef2126f04f3e08755
Content-Type: text/plain; charset=ISO-8859-1

How do you pass a pxe-nfs-loop-iso syntax in grub.cfg? I'm trying to boot
iso file (loopback) over pxe. I get far as the grub.cfg menu, but the entry
below aborts with "no loop disk".  "grub-cli> ls" shows nothing (no pxe
listing).

insmod loopback
insmod  gzio
insmod  iso9660
menuentry 'Lubuntu 13.04' {
set root='pxe'
set isofile="path/file"
loopback loop (pxe)$isofile
linux (loop)/casper/vmlinuz boot=casper iso-scan/filename=$isofile
initrd (loop)/casper/initrd.lz     }

I also think that above entry would be sending the file over tftp and not
nfs. An alternative menu entry for example that I came accross:
* linux  (pxe)/gentoo32/mnt/isolinux/gentoo loop=/image.squashfs
root=/dev/ram0 init=/linuxrc looptype=squashfs
nfsroot=<IP>:/dist/gentoo32/mnt cdroot=1 real_root=/dev/nfs

--001a11339e2ef2126f04f3e08755
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>How do you pass a pxe-nfs-loop-iso syntax in grub.cfg=
? I&#39;m trying to boot iso file (loopback) over pxe. I get far as the gru=
b.cfg menu, but the entry below aborts with &quot;no loop disk&quot;.=A0 &q=
uot;grub-cli&gt; ls&quot; shows nothing (no pxe listing).<br>
<br>insmod loopback<br>insmod=A0 gzio<br>insmod=A0 iso9660<br>menuentry &#3=
9;Lubuntu 13.04&#39; {<br>set root=3D&#39;pxe&#39; <br>set isofile=3D&quot;=
path/file&quot;<br>loopback loop (pxe)$isofile<br>linux (loop)/casper/vmlin=
uz boot=3Dcasper iso-scan/filename=3D$isofile<br>
initrd (loop)/casper/initrd.lz=A0=A0=A0=A0 }<br><br> I also think that abov=
e entry would be sending the file over tftp and not nfs. An alternative men=
u entry for example that I came accross:<br>* linux=A0 (pxe)/gentoo32/mnt/i=
solinux/gentoo loop=3D/image.squashfs=20
root=3D/dev/ram0 init=3D/linuxrc looptype=3Dsquashfs=20
nfsroot=3D&lt;IP&gt;:/dist/gentoo32/mnt cdroot=3D1 real_root=3D/dev/nfs <br=
></div></div>

--001a11339e2ef2126f04f3e08755--

