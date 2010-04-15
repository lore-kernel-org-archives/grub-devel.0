Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1O2UQw-0003rL-UZ
	for mharc-grub-devel@gnu.org; Thu, 15 Apr 2010 15:09:03 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1O2UQv-0003qT-22
	for grub-devel@gnu.org; Thu, 15 Apr 2010 15:09:01 -0400
Received: from [140.186.70.92] (port=35854 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1O2UQJ-00021j-Sr
	for grub-devel@gnu.org; Thu, 15 Apr 2010 15:09:00 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <helgeingfred@gmail.com>) id 1O2UOu-0005Ts-3s
	for grub-devel@gnu.org; Thu, 15 Apr 2010 15:08:21 -0400
Received: from ey-out-1920.google.com ([74.125.78.147]:12027)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <helgeingfred@gmail.com>) id 1O2UOt-0005TY-Ri
	for grub-devel@gnu.org; Thu, 15 Apr 2010 15:06:56 -0400
Received: by ey-out-1920.google.com with SMTP id 4so143884eyg.34
	for <grub-devel@gnu.org>; Thu, 15 Apr 2010 12:06:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:received:message-id
	:subject:from:to:content-type;
	bh=/XF4Jii+SJ8bXcErAwDlR1VLA5VaPG1Pwc2L9uATwrQ=;
	b=CrWBQohytINImDTCA27kPwcH/cdSY9CLIhfQz5zEbfXT4kfZMYp0mCoydkWJ8K6W5+
	TD1XMH/6kmLk/B/zncqEDjfdZfIx/CfGwxBGaA9G++5eIFXsbU1CCf1OfP6FxpwZPrgi
	RunBLu7yIu1r3n5mIxDiy/4tCQNj2g8IeThew=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=awktCowvuTijUOzCInGQ+JvKA8SNEqCwl82/V0QeoKPctLS2qgZ+Ko+bQBqc0emmRp
	eNIQ1ONWbrkWACjwoSTbjq7Qx2QwKQm6n4qofhQQ/01KwbMHcvpgn3cTsDK0u+IwKY0r
	ZOMsYgldntHcwp4Z/AryUubsvHIl1i3lOgFV4=
MIME-Version: 1.0
Received: by 10.213.20.81 with HTTP; Thu, 15 Apr 2010 12:06:54 -0700 (PDT)
Date: Thu, 15 Apr 2010 21:06:54 +0200
Received: by 10.213.100.20 with SMTP id w20mr4090247ebn.49.1271358414220; Thu, 
	15 Apr 2010 12:06:54 -0700 (PDT)
Message-ID: <k2tee09c6711004151206l4b40ff71y92e7909aec0dffc3@mail.gmail.com>
From: Helge Fredriksen <helgeingfred@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=00504502c718a96e2a04844b32b0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Constructing a dual boot system
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 15 Apr 2010 19:09:01 -0000

--00504502c718a96e2a04844b32b0
Content-Type: text/plain; charset=ISO-8859-1

Hello!

We have developed our own stripped version of a Ubuntu 8.04 system that
launch our own software at boot time. The distro is so small that it fits to
a 1.5 Gb partition. The PC is setup with only one partition /dev/sda1.  We
tailor this PC the way we like it and then makes an installer when we want
to deploy.

Our installer works in the following way:

* Take a dd copy of /dev/sda to a image file.
* Store this image in a Slax environment, and create a slax bootable CD
image.
* When installing, the slax environment starts a script upon startup where
the user can make some choises on IP address, name of PC etc.
* The whole template image of /dev/sda is copied directly to /dev/sda on the
target PC.
* The partition table is a bit altered, adding a swap partition and a giving
the rest of the space to /dev/sda3

Now, this has worked quite fine until many customers require us to make this
a multi boot system, where the existing Windows installation is kept.

I managed to use ntfsresize to shrink the existing partition and use parted
to delete the existing + add a new smaller windows partition.

My idea then was to add another bootable partition immediatly following the
windows partition (/dev/sda2). I thought that copying the template PC
/dev/sda1 into this partition should then enable me to boot from here
instead! Then I could just add another entry into menu.grub with hd(0,0) as
boot entry to allow me to get to the Windows booting of /dev/sda1.

But I'm not able to boot the Linux kernel in /dev/sda2 after doing this dd
copy. Any ideas why?

Any help or links to further reading on how to solve this problem would be
much appreciated.

Best regards,
Helge Fredriksen

--00504502c718a96e2a04844b32b0
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Hello!<div><br></div><div>We have developed our own stripped version of a U=
buntu 8.04 system that launch our own software at boot time. The distro is =
so small that it fits to a 1.5 Gb partition. The PC is setup with only one =
partition /dev/sda1. =A0We tailor this PC the way we like it and then makes=
 an installer when we want to deploy.</div>
<div><br></div><div>Our installer works in the following way:</div><div><br=
></div><div>* Take a dd copy of /dev/sda to a image file.</div><div>* Store=
 this image in a Slax environment, and create a slax bootable CD image.</di=
v>
<div>* When installing, the slax environment starts a script upon startup w=
here the user can make some choises on IP address, name of PC etc.</div><di=
v>* The whole template image of /dev/sda is copied directly to /dev/sda on =
the target PC.</div>
<div>* The partition table is a bit altered, adding a swap partition and a =
giving the rest of the space to /dev/sda3</div><div><br></div><div>Now, thi=
s has worked quite fine until many customers require us to make this a mult=
i boot system, where the existing Windows installation is kept.</div>
<div><br></div><div>I managed to use ntfsresize to shrink the existing part=
ition and use parted to delete the existing + add a new smaller windows par=
tition.</div><div><br></div><div>My idea then was to add another bootable p=
artition immediatly following the windows partition (/dev/sda2). I thought =
that copying the template PC /dev/sda1 into this partition should then enab=
le me to boot from here instead! Then I could just add another entry into m=
enu.grub with hd(0,0) as boot entry to allow me to get to the Windows booti=
ng of /dev/sda1.</div>
<div><br></div><div>But I&#39;m not able to boot the Linux kernel in /dev/s=
da2 after doing this dd copy. Any ideas why?</div><div><br></div><div>Any h=
elp or links to further reading on how to solve this problem would be much =
appreciated.</div>
<div><br></div><div>Best regards,</div><div>Helge Fredriksen</div>

--00504502c718a96e2a04844b32b0--


