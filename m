Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FOMxt-0003yN-LH
	for mharc-grub-devel@gnu.org; Tue, 28 Mar 2006 17:47:05 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FOMxs-0003vk-4t
	for grub-devel@gnu.org; Tue, 28 Mar 2006 17:47:04 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FOMxq-0003sc-5J
	for grub-devel@gnu.org; Tue, 28 Mar 2006 17:47:03 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FOMxp-0003s6-O0
	for grub-devel@gnu.org; Tue, 28 Mar 2006 17:47:01 -0500
Received: from [66.187.233.31] (helo=mx1.redhat.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FOMze-0003TZ-4v
	for grub-devel@gnu.org; Tue, 28 Mar 2006 17:48:54 -0500
Received: from int-mx1.corp.redhat.com (int-mx1.corp.redhat.com
	[172.16.52.254])
	by mx1.redhat.com (8.12.11.20060308/8.12.11) with ESMTP id
	k2SMl0Kk003993
	for <grub-devel@gnu.org>; Tue, 28 Mar 2006 17:47:00 -0500
Received: from devserv.devel.redhat.com (devserv.devel.redhat.com
	[172.16.58.1])
	by int-mx1.corp.redhat.com (8.12.11.20060308/8.11.6) with ESMTP id
	k2SMl0MG014608
	for <grub-devel@gnu.org>; Tue, 28 Mar 2006 17:47:00 -0500
Received: from vroomfondel.internal.datastacks.com
	(dhcp68.install.boston.redhat.com [10.13.0.68])
	by devserv.devel.redhat.com (8.12.11/8.12.11) with ESMTP id
	k2SMl0kP013429
	for <grub-devel@gnu.org>; Tue, 28 Mar 2006 17:47:00 -0500
Received: from localhost.localdomain (localhost.localdomain [127.0.0.1])
	by vroomfondel.internal.datastacks.com (8.13.5/8.13.4) with ESMTP id
	k2SMlCHI009726
	for <grub-devel@gnu.org>; Tue, 28 Mar 2006 17:47:12 -0500
From: Peter Jones <pjones@redhat.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <35063.195.113.21.150.1143545344.squirrel@secured.xercom.cz>
References: <44209DCE.4070208@personnelware.com> <87d5gelv81.fsf@xs4all.nl>
	<44289B57.1010906@personnelware.com>
	<4428C79F.6060106@personnelware.com>
	<35063.195.113.21.150.1143545344.squirrel@secured.xercom.cz>
Content-Type: text/plain; charset=utf-8
Organization: Red Hat, Inc.
Date: Tue, 28 Mar 2006 17:47:11 -0500
Message-Id: <1143586032.3095.65.camel@vroomfondel.internal.datastacks.com>
Mime-Version: 1.0
X-Mailer: Evolution 2.6.0 (2.6.0-1) 
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by mx1.redhat.com id
	k2SMl0Kk003993
Subject: Re: software raid1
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
X-List-Received-Date: Tue, 28 Mar 2006 22:47:04 -0000

On Tue, 2006-03-28 at 13:29 +0200, Tom=C3=A1=C5=A1 Ebenlendr wrote:
> > I was wrong.
> > md0 is hda1 + hdc1, but even after changing boot/grub/menu.lst and fs=
tab
> > entries from hda1 to md0, hda1 still gets mounted on /, but RO and th=
en
> > nothing works. when I boot to a live CD, it looks like md0 should go,
> > but I am missing somehting.
> >
> > btw - "I also need a scipt line to change hda1 to md0." is for manu.l=
st
> > and fstab.  suggestions welcome.
> >
> > I am starting on step 1 once again.
> >
> > Carl
>=20
> Hmm, I think that software raid should be setuped before it is used.
> If it is so, you need initramdisk. Search for "RAID root", there should=
 be
> some howto.

... but grub loads the kernel and the ramdisk, and then the kernel
executes the ramdisk.  The RAID has to work (for reads, anyway) before
then.

--=20
  Peter



