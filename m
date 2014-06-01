Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Wr9x1-0003de-QA
	for mharc-grub-devel@gnu.org; Sun, 01 Jun 2014 13:53:43 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46600)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zaphod@berentweb.com>) id 1Wr9wt-0003d4-5t
	for grub-devel@gnu.org; Sun, 01 Jun 2014 13:53:41 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <zaphod@berentweb.com>) id 1Wr9wn-0003I1-0v
	for grub-devel@gnu.org; Sun, 01 Jun 2014 13:53:35 -0400
Received: from mail-vc0-x231.google.com ([2607:f8b0:400c:c03::231]:57568)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zaphod@berentweb.com>) id 1Wr9wm-0003Ht-Rl
	for grub-devel@gnu.org; Sun, 01 Jun 2014 13:53:28 -0400
Received: by mail-vc0-f177.google.com with SMTP id hy4so1213667vcb.36
	for <grub-devel@gnu.org>; Sun, 01 Jun 2014 10:53:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=berentweb.com; s=google;
	h=mime-version:reply-to:date:message-id:subject:from:to:content-type;
	bh=hUXZbfFdFWLS+ivex4gc7fG4GP8gynPWWDU4az3xAHs=;
	b=IetndZrhPiKbTwA7Ro+mYs14jEjmpYYSEhIP3kmoMSW8mmu0V7VJm7fl6eYVZmqer8
	XJY2oo0SmNN57gbzJ2A7fw4wqWoL2gLqsQJ08Lcm+aZQwbJn8zf5kTzlB3H9C/UzKfV0
	jswfP5d6AOBvs7wtyHVeeOW3SVi1KYAxw+kb8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:reply-to:date:message-id:subject
	:from:to:content-type;
	bh=hUXZbfFdFWLS+ivex4gc7fG4GP8gynPWWDU4az3xAHs=;
	b=eTIIaHFCvl5tY0PncWMrzSTYp45c9TBEpk0/lezuZxrE2SriXIFNUDhp+YJlY0ih2v
	6/hHQmZM44EtTXzPEvQvw6M31wEhjfPkqW7nclP1QTWZpPycascw1S2cFLsE5BI/5DJ4
	XCS6ek9IIhMiMc4LXqPEfUP4IFdV1nNMHjxti6FHSAvuRRgJD6sJ1vQTOcHdqiaGwWCQ
	bbndZZfWSvnVF97e7DWk6UHqmgnrKa4DRb593Q4DQf+wIXR1msaIeq9n/Mm7WlFgTBXi
	8OocoO80C2GoSkMuUF6s7gBcU1eEJZUkk46S9BausMiJQMl5dkzUXRqG6aryVgmuOnLi
	AA4A==
X-Gm-Message-State: ALoCoQnhnHPqPuX8cXcJvrFBFy/vwxPwGPKOiRTvIIxwMhUUZCxnDD5wBHzgC/n2sDfHpGjHO+pV
X-Received: by 10.221.19.196 with SMTP id ql4mr63338vcb.64.1401645207626;
	Sun, 01 Jun 2014 10:53:27 -0700 (PDT)
Received: from mail-ve0-f173.google.com (mail-ve0-f173.google.com
	[209.85.128.173])
	by mx.google.com with ESMTPSA id j8sm11362667vet.7.2014.06.01.10.53.27
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sun, 01 Jun 2014 10:53:27 -0700 (PDT)
Received: by mail-ve0-f173.google.com with SMTP id pa12so4222516veb.18
	for <grub-devel@gnu.org>; Sun, 01 Jun 2014 10:53:27 -0700 (PDT)
MIME-Version: 1.0
X-Received: by 10.221.50.70 with SMTP id vd6mr70271vcb.51.1401645207223; Sun,
	01 Jun 2014 10:53:27 -0700 (PDT)
Received: by 10.221.57.5 with HTTP; Sun, 1 Jun 2014 10:53:27 -0700 (PDT)
X-Originating-IP: [83.66.220.90]
Date: Sun, 1 Jun 2014 20:53:27 +0300
Message-ID: <CAPSTsks1k2vCP5Nq6doz5_cRV4H2_MRXi30PDNiOHDrQLDiHJg@mail.gmail.com>
Subject: PXE boot over NFS please
From: Beeblebrox <zaphod@berentweb.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a11339a76ad944904fac9f4ec
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400c:c03::231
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
X-List-Received-Date: Sun, 01 Jun 2014 17:53:42 -0000

--001a11339a76ad944904fac9f4ec
Content-Type: text/plain; charset=UTF-8

In a previous discussion on this list, I was advised grub does not boot
over NFS, and that it must use TFTP only.

I had asked the questionn because of this article [
http://www.wonkity.com/~wblock/docs/html/pxe.html) where it states:

gpxelinux.0 from the SYSLINUX project will be used as a PXE boot loader

XUbuntu With NFS: This menu entry sets the netboot and nfsroot options.
"label xubuntu \   menu label XUbuntu \   kernel
images/xubuntu/casper/vmlinuz \ append boot=casper netboot=nfs \
nfsroot=192.168.1.1:/usr/tftpboot/images/xubuntu \  initrd
images/xubuntu/casper/initrd.lz"

I just wanted to advise that, although I have not tried it, SysLinux seems
able to boot over NFS. I hope one day Grub will be able to as well.

Thanks and Regards.

--001a11339a76ad944904fac9f4ec
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>In a previous discussion on this list, I was advised =
grub does not boot over NFS, and that it must use TFTP only.</div><br>I had=
 asked the questionn because of this article [<a href=3D"http://www.wonkity=
.com/~wblock/docs/html/pxe.html">http://www.wonkity.com/~wblock/docs/html/p=
xe.html</a>)=C2=A0where it states:<div>
<br></div><div>gpxelinux.0 from the SYSLINUX project will be used as a PXE =
boot loader<br><br></div><div>XUbuntu With NFS:=C2=A0This menu entry sets t=
he netboot and nfsroot options.<div>&quot;label xubuntu \=C2=A0=C2=A0 menu =
label XUbuntu \=C2=A0=C2=A0 kernel images/xubuntu/casper/vmlinuz \=C2=A0app=
end boot=3Dcasper netboot=3Dnfs \ nfsroot=3D192.168.1.1:/usr/tftpboot/image=
s/xubuntu \=C2=A0 initrd images/xubuntu/casper/initrd.lz&quot;<br>
<br>I just wanted to advise that, although I have not tried it, SysLinux se=
ems able to boot over NFS. I hope one day Grub will be able to as well.</di=
v><div><br></div></div><div>Thanks and Regards.</div></div>

--001a11339a76ad944904fac9f4ec--

