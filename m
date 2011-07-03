Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QdPGd-0004eP-SM
	for mharc-grub-devel@gnu.org; Sun, 03 Jul 2011 12:11:32 -0400
Received: from eggs.gnu.org ([140.186.70.92]:56350)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <conathan@gmail.com>) id 1QdPGX-0004ce-C3
	for grub-devel@gnu.org; Sun, 03 Jul 2011 12:11:29 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <conathan@gmail.com>) id 1QdPGO-0003h3-Rs
	for grub-devel@gnu.org; Sun, 03 Jul 2011 12:11:25 -0400
Received: from mail-vw0-f41.google.com ([209.85.212.41]:61826)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <conathan@gmail.com>) id 1QdPGO-0003gr-I8
	for grub-devel@gnu.org; Sun, 03 Jul 2011 12:11:16 -0400
Received: by vws4 with SMTP id 4so4149139vws.0
	for <grub-devel@gnu.org>; Sun, 03 Jul 2011 09:11:14 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=zewlLKHe5av7sOiUnOKLD3Lqmaj3IVeC5A6rrb3y3dQ=;
	b=KjkqgdjN0BOgPl72Ajo7pRrnhwtfN+vIxTQNs7JAinO4qYIZH9jU67+cvS0AHcvNO1
	YnhjsPFd72YjNiVCh8U2wkQKjG6LiZBcWKWmYPkXeOZ31ZhzE0BSUcWfbDIJV9fM++oa
	1Eq5bUtQyrqE1Ca6MdkXsMCwtEXNZPQ2j9huA=
MIME-Version: 1.0
Received: by 10.52.73.101 with SMTP id k5mr4773962vdv.264.1309709474835; Sun,
	03 Jul 2011 09:11:14 -0700 (PDT)
Received: by 10.52.163.69 with HTTP; Sun, 3 Jul 2011 09:11:14 -0700 (PDT)
In-Reply-To: <4E10326B.5070406@gmail.com>
References: <4E10326B.5070406@gmail.com>
Date: Sun, 3 Jul 2011 09:11:14 -0700
Message-ID: <CAFvYhDAYgZLhmQ28MZqpPm=L4rN=F51wUnnrrzspcN05H6_1Bw@mail.gmail.com>
Subject: Re: How about boot Virtual Disk Drive like VHD, DSK, VDI, VMDK
	without bootmgr?
From: Nathan Coulson <conathan@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.212.41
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
X-List-Received-Date: Sun, 03 Jul 2011 16:11:30 -0000

On Sun, Jul 3, 2011 at 2:12 AM, =EA=B9=80=EB=AF=BC=EC=A4=80 <goodwin7hongya=
ng@gmail.com> wrote:
> I think that's impossible because Micro$oft have VHD licence. So this is =
big
> dream.
> However, I think that's possible about booting other virtual disk file wi=
th
> only grub2.
>
> p.s: I'm a korean student. So my translation can't be perfect. Sorry...

I had some success using memdisk (from syslinux), for booting floppy images=
.

linux16 /boot/memdisk
initrd16 /boot/disk.img

the floppy image was just dd'd off a real floppy. 1.44mb (Handy for a tech =
cd)

I believe memdisk has options for loading virtual hard drives as well,
 but it loads the images into ram.

--=20
Nathan Coulson (conathan)
------
Location: British Columbia, Canada
Timezone: PST (-8)
Webpage: http://www.nathancoulson.com

