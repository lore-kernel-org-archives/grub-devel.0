Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HbKhI-0008S4-8a
	for mharc-grub-devel@gnu.org; Tue, 10 Apr 2007 14:04:04 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HbKhG-0008Rz-U9
	for grub-devel@gnu.org; Tue, 10 Apr 2007 14:04:02 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HbKhE-0008Rn-Gl
	for grub-devel@gnu.org; Tue, 10 Apr 2007 14:04:01 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HbKhE-0008Rk-BB
	for grub-devel@gnu.org; Tue, 10 Apr 2007 14:04:00 -0400
Received: from wx-out-0506.google.com ([66.249.82.238])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jyckcrl@gmail.com>) id 1HbKdG-0002EV-FZ
	for grub-devel@gnu.org; Tue, 10 Apr 2007 13:59:54 -0400
Received: by wx-out-0506.google.com with SMTP id s17so1876574wxc
	for <grub-devel@gnu.org>; Tue, 10 Apr 2007 10:59:53 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:mime-version:content-type;
	b=pWczAws1hZU8wVFPZcufKNeDRE++vsV9U755n+LX1iZWFFwOlxzjbrHwK+anHFu5jKZRDJM10ZMEycrNn8WuZQN8WRisGdc6hKt3dTv0w+YGTQ80JIGDojFdKHgSlCH2+oPjRuCyydM3HGiq1FSgIhhoYXpHB3rJbZJ0B0t6UYE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:mime-version:content-type;
	b=c2nnLIYkwzNcx9Kd0lGUVbGbb5OXZjv7vO8Q7zohSwVI7GEpvQh6GVw+pBQvW/fsPb2iMI+v8OpjEygnSzDlgcizQTdZgdY7AVZRy9em5pxJ0S3EmfazJ9f7Mc9d+9jaLn1TdS8vpBthwU3L44pYLVzCY6hFqMd07SvX2NKnsec=
Received: by 10.70.116.14 with SMTP id o14mr13215272wxc.1176227993390;
	Tue, 10 Apr 2007 10:59:53 -0700 (PDT)
Received: by 10.70.110.16 with HTTP; Tue, 10 Apr 2007 10:59:53 -0700 (PDT)
Message-ID: <5f4e66f70704101059h7530ccf0o3ef790e199436c8b@mail.gmail.com>
Date: Tue, 10 Apr 2007 19:59:53 +0200
From: "=?ISO-8859-1?Q?Javier_Rodr=EDguez_S=E1nchez?=" <jyckcrl@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_6298_25166488.1176227993332"
X-detected-kernel: Linux 2.4-2.6 (Google crawlbot)
Subject: grub2 LVM support on boot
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
X-List-Received-Date: Tue, 10 Apr 2007 18:04:03 -0000

------=_Part_6298_25166488.1176227993332
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hello for everybody,

I have a problem with LVM support on /boot partition. This is my partition
scheme:

I have 4 primary partitions in the device node sda (sda1,sda2,sda3,sda4), I
have a Intel C2D macbook pro, sda1 is for EFI, sda2 for MacOSX, sda3 for
Linux and sda4 for Windows. I cannot create more primary partitions and I
need to use LVM2.

I use LVM2 on sda3 partition:

PV: /dev/sda3
VG: Gentoo
LV: Gentoo-boot         /boot
      Gentoo-root     /
      Gentoo-home  /home
      Gentoo-swap   swap

------=_Part_6298_25166488.1176227993332
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hello for everybody,<br><br>I have a problem with LVM support on /boot partition. This is my partition scheme:<br><br>I have 4 primary partitions in the device node sda (sda1,sda2,sda3,sda4), I have a Intel C2D macbook pro, sda1 is for EFI, sda2 for MacOSX, sda3 for Linux and sda4 for Windows. I cannot create more primary partitions and I need to use LVM2.
<br><br>I use LVM2 on sda3 partition:<br><br>PV: /dev/sda3<br>VG: Gentoo<br>LV: Gentoo-boot&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; /boot<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Gentoo-root&nbsp;&nbsp;&nbsp;&nbsp; /<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Gentoo-home&nbsp; /home<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Gentoo-swap&nbsp;&nbsp; swap<br>

------=_Part_6298_25166488.1176227993332--


