Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q2qfe-0005Nd-T9
	for mharc-grub-devel@gnu.org; Thu, 24 Mar 2011 15:58:14 -0400
Received: from [140.186.70.92] (port=58102 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q2qfa-0005NM-RD
	for grub-devel@gnu.org; Thu, 24 Mar 2011 15:58:13 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <schauba@g.clemson.edu>) id 1Q2qfZ-0006JR-Ts
	for grub-devel@gnu.org; Thu, 24 Mar 2011 15:58:10 -0400
Received: from mail-iw0-f169.google.com ([209.85.214.169]:63600)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <schauba@g.clemson.edu>) id 1Q2qfZ-0006JK-Qs
	for grub-devel@gnu.org; Thu, 24 Mar 2011 15:58:09 -0400
Received: by iwl42 with SMTP id 42so364987iwl.0
	for <grub-devel@gnu.org>; Thu, 24 Mar 2011 12:58:08 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.43.70.210 with SMTP id yh18mr13917393icb.153.1300996688173;
	Thu, 24 Mar 2011 12:58:08 -0700 (PDT)
Sender: schauba@g.clemson.edu
Received: by 10.231.11.3 with HTTP; Thu, 24 Mar 2011 12:58:08 -0700 (PDT)
Date: Thu, 24 Mar 2011 15:58:08 -0400
X-Google-Sender-Auth: i8ntEqUW35lJs_cbwhFff_9twy4
Message-ID: <AANLkTinz2g5qq9uhDNDyK3_gR5hRrWWt3-+12FemiZsg@mail.gmail.com>
From: Swapnesh Chaubal <schauba@clemson.edu>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=bcaec51a8a4a73db60049f3fe57f
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.214.169
Subject: Query about changes to GRUB 2 for booting a physical machine using a
 virtual image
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
X-List-Received-Date: Thu, 24 Mar 2011 19:58:13 -0000

--bcaec51a8a4a73db60049f3fe57f
Content-Type: text/plain; charset=ISO-8859-1

Hello,

My name is Swapnesh Chaubal. I am a graduate student in Computer Science at
Clemson University. We are working on a project in which we would like to
boot physical machines using virtual images stored on a server (via a
network boot). I came across a tool called VBoot that manages to do this.
It works perfectly in conjunction with the windows bootloader, however, when
I try it on linux (ext2/3 file system)  and make changes to the grub as it
suggests on their website, it fails to load.

The following entry needs to be added in GRUB2 (according to their website).

menuentry "VHD Mint 9, Linux 2.6.32-21-generic" {
	linux (hd0,1)/mint-9/vmlinuz-2.6.32-21-generic root=/dev/sda1
vloop=/mint-9/mint-9-gnome-i386.vhd vlooppart=p1 quiet splash
	initrd (hd0,1)/mint-9/initrd.img-2.6.32-21-generic
}

The thing which has got me perplexed is, how do they manage to make GRUB2
understand the 'vloop' and 'vlooppart' command? Is there a way that this can
be achieved? (They do have a GRUB module called vboot.mod in thier grub
folder).

Thank you,
Swapnesh

--bcaec51a8a4a73db60049f3fe57f
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<span style=3D"font-family: verdana,sans-serif;">Hello,</span><br style=3D"=
font-family: verdana,sans-serif;"><br style=3D"font-family: verdana,sans-se=
rif;"><span style=3D"font-family: verdana,sans-serif;">My name is Swapnesh =
Chaubal. I am a graduate student in=20
Computer Science at Clemson University. We are working on a project in=20
which we would like to boot physical machines using virtual images=20
stored on a server (via a network boot). I came across a tool called VBoot =
that manages to do this.=A0
 It works perfectly in conjunction with the windows bootloader, however,
 when I try it on linux (ext2/3 file system)=A0 and make changes to the
 grub as it suggests on their website, it fails to load.</span><br style=3D=
"font-family: verdana,sans-serif;"><br style=3D"font-family: verdana,sans-s=
erif;"><span style=3D"font-family: verdana,sans-serif;">The following entry=
 needs to be added in GRUB2 (according to their website).</span><br style=
=3D"font-family: verdana,sans-serif;">
<font style=3D"font-family: verdana,sans-serif; color: rgb(0, 0, 153);" siz=
e=3D"4"></font><pre style=3D"font-family: verdana,sans-serif; color: rgb(0,=
 0, 153);"><font size=3D"2">menuentry &quot;VHD Mint 9, Linux 2.6.32-21-gen=
eric&quot; {<br>
	linux (hd0,1)/mint-9/vmlinuz-2.6.32-21-generic root=3D/dev/sda1 <span styl=
e=3D"background-color: rgb(255, 255, 0);">vloop</span>=3D/mint-9/mint-9-gno=
me-i386.vhd <span style=3D"background-color: rgb(255, 255, 51);">vlooppart<=
/span>=3Dp1 quiet splash<br>
	initrd (hd0,1)/mint-9/initrd.img-2.6.32-21-generic<br>}</font><br></pre><s=
pan style=3D"font-family: verdana,sans-serif;">The thing which has got me p=
erplexed is, how do they manage to make GRUB2 understand the &#39;vloop&#39=
; and &#39;vlooppart&#39; command? Is there a way that this can be achieved=
? (They do have a GRUB module called vboot.mod in thier grub folder).</span=
><br style=3D"font-family: verdana,sans-serif;">

<br style=3D"font-family: verdana,sans-serif;"><span style=3D"font-family: =
verdana,sans-serif;">Thank you,</span><br style=3D"font-family: verdana,san=
s-serif;"><font style=3D"font-family: verdana,sans-serif;" color=3D"#888888=
">Swapnesh =A0 </font>

--bcaec51a8a4a73db60049f3fe57f--

