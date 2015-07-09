Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZD7Nq-00012B-7H
	for mharc-grub-devel@gnu.org; Thu, 09 Jul 2015 04:40:42 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39832)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <luccons@gmail.com>) id 1ZD7Nm-00011d-3s
	for grub-devel@gnu.org; Thu, 09 Jul 2015 04:40:39 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <luccons@gmail.com>) id 1ZD7Nk-0000Ui-LC
	for grub-devel@gnu.org; Thu, 09 Jul 2015 04:40:38 -0400
Received: from mail-ie0-x22e.google.com ([2607:f8b0:4001:c03::22e]:36832)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <luccons@gmail.com>) id 1ZD7Nk-0000Ty-Ec
	for grub-devel@gnu.org; Thu, 09 Jul 2015 04:40:36 -0400
Received: by iecvh10 with SMTP id vh10so172455217iec.3
	for <grub-devel@gnu.org>; Thu, 09 Jul 2015 01:40:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to:content-type;
	bh=rl4sDC9kpme7gyWefjJ7Nswmh5OyLRqYuKKIOfCF6kM=;
	b=s9WtaNhKApLJ9Lm7PO8m+eSKNyU3370tLCUza1SjwoJOvB5rzOmX8yC2Q4IL/i2MlM
	UaGDHrpf6TD6PRfhDVhzwxi7jufRMx4udYmBAxdzrAUMIfYkHYX/b0GGHqUMFoWmg03k
	HKS47LZ3e6aTWJtxGRGXk8HEs1dHt8//FrjUZA5vCgjI4Wi7EqBdJmQWH1qus9YCHhPM
	aftbkX7pl8W7fwssfYkVO+OalEl0c8lNcd7g1XNacT+ZVsCvVuJJigDFL+Re4ocTVE9X
	JBxqeCPT+OFZCNHGmHQ5p99nEx1UYqyHbFBd9MtQCNv2aH14mwFmmgkWSUqiU3/wafrA
	R5bg==
MIME-Version: 1.0
X-Received: by 10.50.62.106 with SMTP id x10mr4424863igr.29.1436431234984;
	Thu, 09 Jul 2015 01:40:34 -0700 (PDT)
Received: by 10.107.134.91 with HTTP; Thu, 9 Jul 2015 01:40:34 -0700 (PDT)
Date: Thu, 9 Jul 2015 10:40:34 +0200
Message-ID: <CAKauJMrECoFsvM8BGO69jzr7zKFL_Lfb_Qd1PKbRwU-ZWDEsxw@mail.gmail.com>
Subject: install grub-legacy for a loop device
From: Francesco Lucconi <luccons@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=047d7b3a82188171a5051a6d35a4
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4001:c03::22e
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
X-List-Received-Date: Thu, 09 Jul 2015 08:40:40 -0000

--047d7b3a82188171a5051a6d35a4
Content-Type: text/plain; charset=UTF-8

Hi guys,
I'm working with grub bootloader (legacy version 0.97) for target i386-pc
and I try to  install within my loop device /dev/loop0 where I created
several ext4 partitions.
My goal is to install grub inside /dev/loop0p1, so I've used the following
instructions:

sudo mount -t ext4 /dev/loop0p1 tmp_dir
sudo cp grub-0.97/lib/grub/i386-pc/stage* tmp_dir/boot/grub/
cat grub-0.97/lib/grub/i386-pc/stage1 grub-0.97/lib/grub/i386-pc/stage2 >
grub-boot.img

sudo qemu-system-i386 -boot a -fda grub-boot.img -hda /dev/loop0

I expected that I could complete the procedure with qemu window (as shown
below)....

# grub> root (hd0,0)
# grub> find /boot/grub/stage2
#  (hd0,0)
# grub> setup (hd0)
#  Checking if "/boot/grub/stage1" exists... yes
#  Checking if "/boot/grub/stage2" exists... yes
#  Checking if "/boot/grub/e2fs_stage1_5" exists... yes
#  Running "embed /boot/grub/e2fs_stage1_5 (hd0)"... 16 sectors are
embedded.
# succeeded
#  Running "install /boot/grub/stage1 (hd0) (hd0)1+16 p
(hd0,0)/boot/grub/stage2 /boot/grub/menu.lst"... succeeded
# Done.

.....but it doesn't happen and instead my virtual machine is hanged on
after "GRUB Loading stage2..........." print

What had I done wrong? Can you give me any kind of tip to solve that?
Regards,
Francesco


Now I want to enable ethernet drivers within grub but I haven't found yet
the configure options that I need for the activation. Furtermore using the
command "net_ls_cards" the grub shows me nothing.
Can you give me any tips to solve that?

--047d7b3a82188171a5051a6d35a4
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div><div><div>Hi guys,<br></div>I&#39;m working with grub=
 bootloader (legacy version 0.97) for target i386-pc and I try to=C2=A0 ins=
tall within my loop device /dev/loop0 where I created several ext4 partitio=
ns.<br>My goal is to install grub inside /dev/loop0p1, so I&#39;ve used the=
 following instructions:<br><br>sudo mount -t ext4 /dev/loop0p1 tmp_dir<br>=
sudo cp grub-0.97/lib/grub/i386-pc/stage* tmp_dir/boot/grub/<br>cat grub-0.=
97/lib/grub/i386-pc/stage1 grub-0.97/lib/grub/i386-pc/stage2 &gt; grub-boot=
.img<br><br>sudo qemu-system-i386 -boot a -fda grub-boot.img -hda /dev/loop=
0<br><br></div><div>I expected that I could complete the procedure with qem=
u window (as shown below)....<br><br># grub&gt; root (hd0,0)<br># grub&gt; =
find /boot/grub/stage2<br>#=C2=A0 (hd0,0)<br># grub&gt; setup (hd0)<br>#=C2=
=A0 Checking if &quot;/boot/grub/stage1&quot; exists... yes<br>#=C2=A0 Chec=
king if &quot;/boot/grub/stage2&quot; exists... yes<br>#=C2=A0 Checking if =
&quot;/boot/grub/e2fs_stage1_5&quot; exists... yes<br>#=C2=A0 Running &quot=
;embed /boot/grub/e2fs_stage1_5 (hd0)&quot;... 16 sectors are embedded.<br>=
# succeeded<br>#=C2=A0 Running &quot;install /boot/grub/stage1 (hd0) (hd0)1=
+16 p (hd0,0)/boot/grub/stage2 /boot/grub/menu.lst&quot;... succeeded<br># =
Done.<br><br></div><div>.....but it doesn&#39;t happen and instead my virtu=
al machine is hanged on after &quot;GRUB Loading stage2...........&quot; pr=
int <br><br></div><div>What had I done wrong? Can you give me any kind of t=
ip to solve that?<br></div><div>Regards, <br></div><div>Francesco<br></div>=
<div><br></div><div><br></div>Now
 I want to enable ethernet drivers within grub but I haven&#39;t found yet=
=20
the configure options that I need for the activation. Furtermore using=20
the command &quot;net_ls_cards&quot; the grub shows me nothing.<br></div>Ca=
n you give me any tips to solve that?</div>

--047d7b3a82188171a5051a6d35a4--

