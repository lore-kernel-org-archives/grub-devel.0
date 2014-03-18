Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WPpQt-0002cd-4H
	for mharc-grub-devel@gnu.org; Tue, 18 Mar 2014 04:31:35 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51501)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rsb@ttmail.com>) id 1WPpQj-0002bq-BT
	for grub-devel@gnu.org; Tue, 18 Mar 2014 04:31:32 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <rsb@ttmail.com>) id 1WPpQb-0002zG-Vu
	for grub-devel@gnu.org; Tue, 18 Mar 2014 04:31:25 -0400
Received: from webmail01.ttnetwebim.com ([93.155.108.172]:39520)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rsb@ttmail.com>) id 1WPpQb-0002ys-Nh
	for grub-devel@gnu.org; Tue, 18 Mar 2014 04:31:17 -0400
Received: from localhost ([127.0.0.1])
	by webmail01.ttnetwebim.com with esmtp (Exim 4.80.1)
	(envelope-from <rsb@ttmail.com>)
	id 1WPpQS-0004Zz-J6; Tue, 18 Mar 2014 10:31:08 +0200
Message-Id: <02fe71751e42596a39642fbec68a0f4626c44b9d@webmail.ttnetwebim.com>
From: rsb@ttmail.com
To: "Andrey Borzenkov" <arvidjaar@gmail.com>,
	"The development of GNU GRUB" <grub-devel@gnu.org>
X-Mailer: Atmail 7.2.0.14467
X-Originating-IP: 83.66.214.126
in-reply-to: <20140313095706.3ee79700@opensuse.site>
Subject: Re: pxe-nfs-loop-iso syntax in grub.cfg
Date: Tue, 18 Mar 2014 10:31:08 +0200
Content-Type: multipart/alternative;
	boundary="=_3e490ed0d1ae422d1cf98af5ecbd3af6"
MIME-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 93.155.108.172
Cc: rsb@ttmail.com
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
X-List-Received-Date: Tue, 18 Mar 2014 08:31:32 -0000

--=_3e490ed0d1ae422d1cf98af5ecbd3af6
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

 > How do you pass a pxe-nfs-loop-iso syntax in grub.cfg?=0AFor a start,=
 grub does not support NFS.=0A=0AYes I see, my mistake. Does grub suppor=
t transfers other than tftp?=0AHTTP, for example?=0A=0A=C2=A0 > (grub) a=
borts with "no loop disk".How do you boot grub? PXE is=0Aactive only if=
 you have actually booted over network; =0AGrub is booted over network.=
 System starts, "boot from network" >=0Aobtains IP from dhcpd > grub men=
u from server (laptop grub menu has=0Adifferent entries than what server=
 grub menu has) =0A=0A Regards.

--=_3e490ed0d1ae422d1cf98af5ecbd3af6
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<html><body style=3D"font-family: 'Helvetica Neue',Helvetica,Arial,sans-=
serif; font-size: 12px;"><div class=3D"im"><blockquote class=3D"gmail_qu=
ote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:=
1ex;"><div>=0A&gt; How do you pass a pxe-nfs-loop-iso syntax in grub.cfg=
?<br /></div>For a start, grub does not support NFS.<br /></blockquote><=
/div><div><br />Yes I see, my mistake. Does grub support transfers other=
 than tftp? HTTP, for example?<br /></div><div><br />=C2=A0</div><blockq=
uote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #c=
cc solid;padding-left:1ex;">=0A=0A<div>&gt; (grub) aborts with "no loop=
 disk".</div></blockquote><div class=3D"im"><blockquote class=3D"gmail_q=
uote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left=
:1ex;">How do you boot grub? PXE is active only if you have actually boo=
ted over network;</blockquote>=0A</div><div><br />Grub is booted over ne=
twork. System starts, "boot from =0Anetwork" &gt; obtains IP from dhcpd=
 &gt; grub menu from server (laptop =0Agrub menu has different entries t=
han what server grub menu has) <br /><br /></div>=0ARegards.</body></htm=
l>

--=_3e490ed0d1ae422d1cf98af5ecbd3af6--


