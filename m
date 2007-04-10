Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HbKow-0000sB-Bw
	for mharc-grub-devel@gnu.org; Tue, 10 Apr 2007 14:11:58 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HbKot-0000rl-IX
	for grub-devel@gnu.org; Tue, 10 Apr 2007 14:11:55 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HbKos-0000rZ-2p
	for grub-devel@gnu.org; Tue, 10 Apr 2007 14:11:55 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HbKos-0000rW-0i
	for grub-devel@gnu.org; Tue, 10 Apr 2007 14:11:54 -0400
Received: from wx-out-0506.google.com ([66.249.82.234])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jyckcrl@gmail.com>) id 1HbKkt-0003FL-TY
	for grub-devel@gnu.org; Tue, 10 Apr 2007 14:07:48 -0400
Received: by wx-out-0506.google.com with SMTP id s17so1879372wxc
	for <grub-devel@gnu.org>; Tue, 10 Apr 2007 11:07:47 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:references;
	b=JtXslyK9vhFkPH6x7756VNEsLckMbkUpq4hv7/0Z80vBGxKsTk7zuUj8ZhBEp/zFVJNrCYZ7ASuCDeSoDKYC7lFHV1OfeFOrvj2ViAdRuPVDH1zRjzLmWwVL5Kw9tXrPpd/IALEZGI0bXCuHu5cwFr1r1uwM6KHqbZ0aQP2Q3TM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:references;
	b=kX/1G7I2yIhY1yJGr86lzMSJ3+/lb4524ZdamGCcGaRJQW7rr3mNp/aoEcRGaCsQ4wXkJ/E9Uz272txvt7qEldmNffGgv7xmYrJHp+ve5ltIjbUfdDZJ+VdNKc6A+PV5lE7DQGyNPSf+uNjpMlNub43Hr+oJk8NFQWXks9pw+pY=
Received: by 10.70.44.4 with SMTP id r4mr13261972wxr.1176228467499;
	Tue, 10 Apr 2007 11:07:47 -0700 (PDT)
Received: by 10.70.110.16 with HTTP; Tue, 10 Apr 2007 11:07:47 -0700 (PDT)
Message-ID: <5f4e66f70704101107r38c9dd16m1caecca737a91fea@mail.gmail.com>
Date: Tue, 10 Apr 2007 20:07:47 +0200
From: "=?ISO-8859-1?Q?Javier_Rodr=EDguez_S=E1nchez?=" <jyckcrl@gmail.com>
To: grub-devel@gnu.org
In-Reply-To: <5f4e66f70704101059h7530ccf0o3ef790e199436c8b@mail.gmail.com>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_6338_2032743.1176228467444"
References: <5f4e66f70704101059h7530ccf0o3ef790e199436c8b@mail.gmail.com>
X-detected-kernel: Linux 2.4-2.6 (Google crawlbot)
Subject: Re: grub2 LVM support on boot
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 10 Apr 2007 18:11:55 -0000

------=_Part_6338_2032743.1176228467444
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

Hello for everybody,

>
> I have a problem with LVM support on /boot partition. This is my partitio=
n
> scheme:
>
> I have 4 primary partitions in the device node sda (sda1,sda2,sda3,sda4),
> I have a Intel C2D macbook pro, sda1 is for EFI, sda2 for MacOSX, sda3 fo=
r
> Linux and sda4 for Windows. I cannot create more primary partitions and I
> need to use LVM2.
>
> I use LVM2 on sda3 partition:
>
> PV: /dev/sda3
> VG: Gentoo
> LV: Gentoo-boot         /boot
>       Gentoo-root     /
>       Gentoo-home  /home
>       Gentoo-swap   swap


I download grub2 from CVS and run ./configure, make and make install.

I create the core.img by this way:

# grub-mkimage -o /boot/grub/core.img pc lvm ext2 _chain

and after I run grub-setup:

# grub-setup -r =B4(Gentoo-root)=B4 =B4(hd0)=B4

I create grub.cfg with my config and reboot the system.
When the PC is booting I only get a black screen with the GRUB word and the
computer doesn't boot.

my device.map only have this line:

(hd0) /dev/sda


Somebody knows how-to make working grub2 with LVM2 boot partition?

Thx

PD:Sorry for my english

------=_Part_6338_2032743.1176228467444
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

Hello for everybody,<br><div><blockquote class=3D"gmail_quote" style=3D"bor=
der-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-=
left: 1ex;"><br>I have a problem with LVM support on /boot partition. This =
is my partition scheme:
<br><br>I have 4 primary partitions in the device node sda (sda1,sda2,sda3,=
sda4), I have a Intel C2D macbook pro, sda1 is for EFI, sda2 for MacOSX, sd=
a3 for Linux and sda4 for Windows. I cannot create more primary partitions =
and I need to use LVM2.
<br><br>I use LVM2 on sda3 partition:<br><br>PV: /dev/sda3<br>VG: Gentoo<br=
>LV: Gentoo-boot&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; /boot<br>&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Gentoo-root&nbsp;&nbsp;&nbsp;&nbsp; /<br>&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp; Gentoo-home&nbsp; /home<br>&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp; Gentoo-swap&nbsp;&nbsp; swap</blockquote><div><br>I download grub=
2 from CVS and run ./configure, make and make install.=20
<br><br>I create the core.img by this way:<br><br># grub-mkimage -o /boot/g=
rub/core.img pc lvm ext2 _chain<br><br>and after I run grub-setup:<br><br>#=
 grub-setup -r =B4(Gentoo-root)=B4 =B4(hd0)=B4<br><br>I create grub.cfg wit=
h my config and reboot the system.
<br>When the PC is booting I only get a black screen with the GRUB word and=
 the computer doesn&#39;t boot.<br><br>my device.map only have this line:<b=
r><br>(hd0) /dev/sda<br><br><br>Somebody knows how-to make working grub2 wi=
th LVM2 boot partition?
<br><br>Thx<br><br>PD:Sorry for my english<br></div><br></div><br>

------=_Part_6338_2032743.1176228467444--


