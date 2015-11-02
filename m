Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Zt7oD-000237-Hu
	for mharc-grub-devel@gnu.org; Mon, 02 Nov 2015 00:37:33 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44617)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jordan.uggla@gmail.com>) id 1Zt7oB-00020i-PL
	for grub-devel@gnu.org; Mon, 02 Nov 2015 00:37:32 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jordan.uggla@gmail.com>) id 1Zt7oA-00053b-HV
	for grub-devel@gnu.org; Mon, 02 Nov 2015 00:37:31 -0500
Received: from mail-ob0-x22d.google.com ([2607:f8b0:4003:c01::22d]:35911)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jordan.uggla@gmail.com>)
	id 1Zt7o7-000539-No; Mon, 02 Nov 2015 00:37:27 -0500
Received: by obdgf3 with SMTP id gf3so22811419obd.3;
	Sun, 01 Nov 2015 21:37:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type; bh=U978u+8XoykpAR/aH2Kyw49eDUS1zR/CyfRx3zjNIjQ=;
	b=cDJvoQI3z4kdj7jHm+1w38dqTZtBG8toUAbuc3Xv23GUArypbVDzZG4qc0i1Gr4h5o
	xlTbilunp1f3BP+02h16TR/u4SlEh9X5Ehv8AsHio3L16yspkeiqmZ3Q/uuM9SDSoUh0
	gp80SJTlx2sQnD5ZJUz4UTHrmcyLWvgg3zmRqpXHSg3QOL3ZsiE8XAHV2TxKdJ1XXvmx
	Fid5gHxVTZZ6OFAmHaX9+WPs0YDUXKkEKZTWTJaGCiVliqVc1zvzEDiEaF5m76nH2WvK
	8bnL1xMF+dNvDuiyZN4VxqvN7Y5uYUW2JiIOYSe8j1Nx+Fmzt1tujbFKJ8Rllpg+AI17
	y53g==
X-Received: by 10.182.142.101 with SMTP id rv5mr13817227obb.66.1446442646893; 
	Sun, 01 Nov 2015 21:37:26 -0800 (PST)
MIME-Version: 1.0
Received: by 10.76.76.225 with HTTP; Sun, 1 Nov 2015 21:36:47 -0800 (PST)
In-Reply-To: <e9fe91b3173a384d2fbfd6d3e99dbaf9@localhost>
References: <e9fe91b3173a384d2fbfd6d3e99dbaf9@localhost>
From: Jordan Uggla <jordan.uggla@gmail.com>
Date: Mon, 2 Nov 2015 05:36:47 +0000
Message-ID: <CAHh2SORddxxK1J5-QLXezvQLpXkZWy7_VwjmXi3YvQ9R16dYuw@mail.gmail.com>
Subject: Re: Exercise: Booting from a LiveUSB ISO and contents on /dev/sda6
To: The development of GNU GRUB <grub-devel@gnu.org>,
	help-grub <help-grub@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c01::22d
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
X-List-Received-Date: Mon, 02 Nov 2015 05:37:33 -0000

On Mon, Nov 2, 2015 at 3:27 AM, Philip Rhoades <phil@pricom.com.au> wrote:
> People,
>
> I want to enlarge my root partition on a Fedora 23 x86_64 system and I know
> I can boot on a LiveUSB stick and use [g]parted from there to do what I want
> but I thought I would try creating a small partition with the ISO and its
> contents in it to see if I could do what I want without needing to use the
> USB stick.

Since this is an end user support question, rather than a patch or
discussion about developing grub, it should be posted to
help-grub@gnu.org rather than grub-devel. I have CC'd helo-grub. In
your replies, please include help-grub and *remove* grub-devel from
any further replies. This problem is also actually more Fedora
specific than grub related, as explained below.

>
> The contents of /dev/sda6 is:
>
> dr-xr-xr-x   3 root root       4096 May 22 05:03 EFI
> dr-xr-xr-x   2 root root       4096 May 22 05:05 LiveOS
> dr-xr-xr-x   2 root root       4096 May 22 05:03 isolinux
> drwx------   2 root root      16384 Nov  2 06:08 lost+found
> -r--r--r--   1 root root       2460 May 22 05:04 Fedora-Legal-README.txt
> -rw-r-----   1 qemu qemu 1007681536 Oct  7 20:14
> Fedora-Live-Xfce-x86_64-22-3.iso
> -r--r--r--   1 root root       1063 May 22 05:04 LICENSE
>
>
> I have made a little progress but I still can't get a boot - here is the
> current state of the relevant section of my grub2.cfg (I have been trying
> various changes):
>
> menuentry "Fedora 22 XFCE ISO Boot (x86_64 bit)" {
>     insmod part_gpt
>     set isoname="Fedora-Live-Xfce-x86_64-22-3"
>     echo $isoname
>     set isofile="${isoname}.iso"
>     echo $isofile
>     loopback loop (hd0,gpt6)/$isofile
>     echo $loop
>     linux (loop)/isolinux/vmlinuz0 root=live:CDLABEL=${isoname}
> rootfstype=auto ro rd.live.image rd.luks=0 rd.md=0 rd.dm=0
> iso-scan/filename=${isofile}

iso-scan/filename= is a kernel parameter that Fedora does not support,
as Fedora does not support loop booting (booting from the iso file on
a filesystem rather than burned to a DVD or extracted to a hard
drive). Please file a bug report against Fedora asking them to add
such support, or extract the iso (which you have also done already),
or use a distribution that supports loop booting such as Ubuntu. For
instructions on loop booting an Ubuntu iso (or any other iso which
ships with a loopback.cfg) please see
http://www.supergrubdisk.org/wiki/Loopback.cfg#How_do_you_use_a_loopback.cfg_to_boot_an_iso.3F
.

>     initrd (loop)/isolinux/initrd0.img
> }
>
> During the attempted boot I see the first two "echo"s but then get messages
> that "linux" and "initrd" commands do not exist . . is it something simple I
> am missing?

This is a Fedora specific problem, with upstream grub you would not
have this problem. I am not very familiar with Fedora's secure boot
setup, but I suspect that is the reason that the "linux" and "initrd"
commands are not available, and that instead you need to use
"linuxefi" and "initrdefi".

>
> Thanks,
>
> Phil.
> --
> Philip Rhoades
>
> PO Box 896
> Cowra  NSW  2794
> Australia
> E-mail:  phil@pricom.com.au
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

