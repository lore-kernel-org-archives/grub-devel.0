Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PxNMr-0008Bn-3x
	for mharc-grub-devel@gnu.org; Wed, 09 Mar 2011 12:40:13 -0500
Received: from [140.186.70.92] (port=36439 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PxNMn-000899-5O
	for grub-devel@gnu.org; Wed, 09 Mar 2011 12:40:10 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <alfaomega08@gmail.com>) id 1PxNMm-0003jk-3Y
	for grub-devel@gnu.org; Wed, 09 Mar 2011 12:40:08 -0500
Received: from mail-vx0-f169.google.com ([209.85.220.169]:44142)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <alfaomega08@gmail.com>) id 1PxNMl-0003jY-UV
	for grub-devel@gnu.org; Wed, 09 Mar 2011 12:40:08 -0500
Received: by vxc38 with SMTP id 38so890132vxc.0
	for <grub-devel@gnu.org>; Wed, 09 Mar 2011 09:40:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:date:message-id:subject:from:to
	:content-type; bh=LPlMIcuA+IUvS+bVhR/mwm3hnW9QSns32doArNw554A=;
	b=bv+fI+/lOOp90i8eJDk2vRGm8MWdrYdNRnpj2EVlOmCFJg38M86cmnsaxZKPhHFPpd
	YTbhgVmmgHoZoIylSUb9GWTZmC7LIYB7urVcFKV4YUm5qz6leIFYht0owJiF/CpuFa3f
	vXfceQUR91tdy3uLCGfqZKDn6v6m2yBg7LUK8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=bJbRhsN1UjjHmST0fbByihhdsxwaMHG4cTqR/tB/r4uzekghjFJYUOnNDXx2puO2BK
	/BlnFPfNePUE/HDXLAR2MAA4V7I7ue7fiqTVdAZjmQyvVfjvBiG64xUEh1F0TEGaKd1O
	QuRp+GD8M7vXtbed7DinfBwb+f41+HHbnHVBg=
MIME-Version: 1.0
Received: by 10.52.90.109 with SMTP id bv13mr4391827vdb.237.1299692405949;
	Wed, 09 Mar 2011 09:40:05 -0800 (PST)
Received: by 10.220.180.140 with HTTP; Wed, 9 Mar 2011 09:40:05 -0800 (PST)
Date: Wed, 9 Mar 2011 18:40:05 +0100
Message-ID: <AANLkTimoqtJ0O6bN2K68jViqx5cXVZopjnm5x0krp4UR@mail.gmail.com>
From: AlfaOmega08 <alfaomega08@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=20cf307f38e02c8313049e103864
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.220.169
Subject: Unable to boot from ISO using 1.99rc1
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
X-List-Received-Date: Wed, 09 Mar 2011 17:40:10 -0000

--20cf307f38e02c8313049e103864
Content-Type: text/plain; charset=ISO-8859-1

Hi. I'm having problem to boot my own multiboot-compliant kernel from a
CD/DVD. Using GRUB2 1.98 I did this:
grub-mkimage -p /boot -o core.img -O i386-pc biosdisk iso9660 multiboot
configfile
cat /usr/lib/grub/i386-pc/cdboot.img core.img > eltorito.img

then I prepared a directory like this:
/
 boot/
   grub/
     eltorito.img
     grub.cfg
   kernel.sys

And using mkisofs specifing eltorito.img as boot image and other parameters
I was able to boot my kernel. However with 1.99rc1 this doesn't seem to work
anymore.
I always end up to the grub shell (not the rescue one). Playing a bit with
commands, what I came to the conclusion that, even though I put the iso9660
module in grub-mkimage grub isn't able to read the filesystem. The multiboot
command always says "error: couldn't open file" and "ls (cd)" says "error:
bad filename".

Any suggestion?

--20cf307f38e02c8313049e103864
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Hi. I&#39;m having problem to boot my own multiboot-compliant kernel from a=
 CD/DVD. Using GRUB2 1.98 I did this:<br>grub-mkimage -p /boot -o core.img =
-O i386-pc biosdisk iso9660 multiboot configfile<br>cat /usr/lib/grub/i386-=
pc/cdboot.img core.img &gt; eltorito.img<br>

<br>then I prepared a directory like this:<br>/<br>=A0boot/<br>=A0=A0 grub/=
<br>=A0=A0=A0=A0 eltorito.img<br>=A0=A0=A0=A0 grub.cfg<br>=A0=A0 kernel.sys=
<br><br>And using mkisofs specifing eltorito.img as boot image and other pa=
rameters I was able to boot my kernel. However with 1.99rc1 this doesn&#39;=
t seem to work anymore.<br>

I always end up to the grub shell (not the rescue one). Playing a bit with =
commands, what I came to the conclusion that, even though I put the iso9660=
 module in grub-mkimage grub isn&#39;t able to read the filesystem. The mul=
tiboot command always says &quot;error: couldn&#39;t open file&quot; and &q=
uot;ls (cd)&quot; says &quot;error: bad filename&quot;.<br>
<br>Any suggestion?<br>

--20cf307f38e02c8313049e103864--

