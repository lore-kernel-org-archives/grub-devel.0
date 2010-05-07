Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OANuG-0002t1-Eq
	for mharc-grub-devel@gnu.org; Fri, 07 May 2010 09:47:56 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1OANuC-0002qZ-W9
	for grub-devel@gnu.org; Fri, 07 May 2010 09:47:53 -0400
Received: from [140.186.70.92] (port=46810 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OANu6-0005km-E7
	for grub-devel@gnu.org; Fri, 07 May 2010 09:47:52 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <john.sheu@gmail.com>) id 1OAIok-0004w9-84
	for grub-devel@gnu.org; Fri, 07 May 2010 04:22:00 -0400
Received: from mail-qy0-f187.google.com ([209.85.221.187]:44181)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <john.sheu@gmail.com>) id 1OAIoj-0004vN-A9
	for grub-devel@gnu.org; Fri, 07 May 2010 04:21:54 -0400
Received: by qyk17 with SMTP id 17so1248850qyk.12
	for <grub-devel@gnu.org>; Fri, 07 May 2010 01:21:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:date:message-id
	:subject:from:to:content-type:content-transfer-encoding;
	bh=ZYyTEwbMP+pDV0UqRhndDMMX9rKkI3He+68e4QS2C7I=;
	b=X+yx3Osu6H0DkHZsOF1HGDLlMc22j/gr4IhrondYnJhLkv18kW8NyJtJWq6Lno0Isu
	dZ6Nq5qVPKyVzL+arEcXwY3venjDtF8RKV0wzKBrvit3tnjhzgA2k6yo5PluQ9JmtLjU
	+LhVWqCHG7JynevUAzpDPWri4dIB8WCbhwKuw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=FrkdymqOymBe4Gb7WmsXeVlPX487qcNhnrpDEptIvStZ/ANGjpWUPfErn3L/vsXkT3
	s5Y4lRTF+P4+2dUxc4Dh2Goxw1M2Gg9Ug8XcMdgL2UmZin+Wa6GLIHjRnaOcDUbJMpfk
	oPGhR//IyvXRsHX/OiJ7V2Oc2BrPbZWBAPC9I=
MIME-Version: 1.0
Received: by 10.229.227.10 with SMTP id iy10mr1459105qcb.48.1273220510899; 
	Fri, 07 May 2010 01:21:50 -0700 (PDT)
Received: by 10.229.26.76 with HTTP; Fri, 7 May 2010 01:21:50 -0700 (PDT)
Date: Fri, 7 May 2010 01:21:50 -0700
Message-ID: <g2x6598f8b91005070121z3015af6fnbb7f5c769966ac1b@mail.gmail.com>
From: John Sheu <john.sheu@gmail.com>
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: GRUB2 and Fedora 12 Intel FakeRAID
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
X-List-Received-Date: Fri, 07 May 2010 13:47:53 -0000

First post.=A0 Well, this better be good.

I've been having issues with trying to install GRUB2 on a system
running Fedora 12.=A0 My disk setup is one fakeRAIDed RAID5 array (of 4
disks), partitioned into a few OS partitions.=A0 On the OS partition
where Fedora 12 is living, I've broken up the space into the usual /,
/home, swap, etc. partitions using LVM2.=A0 So I'm essentially dealing
with a LVM2-root-on-Intel-fakeRAID setup of doubled complication.=A0 But
the LVM2 is not what's giving me trouble.

During the execution of grub-install, I get this snippet of debug
spew.=A0 Note that the fake-RAID array is designated /dev/md127:

---- begin spew ----
pulsar grub-1.98 # grub-install /dev/md127 --debug
=A0=A0=A0 <snip>
+ /sbin/grub-setup --verbose --directory=3D/boot/grub
--device-map=3D/boot/grub/device.map /dev/md127
/sbin/grub-setup: info: Cannot stat `/dev/mapper/raid0', skipping.
/sbin/grub-setup: info: the size of gentoo_10-root is 41943040.
/sbin/grub-setup: info: the size of gentoo_10-root is 41943040.
/sbin/grub-setup: info: the size of gentoo_10-root is 41943040.
/sbin/grub-setup: info: the size of gentoo_10-root is 41943040.
/sbin/grub-setup: info: changing current directory to /dev.
/sbin/grub-setup: info: changing current directory to gentoo_10.
/sbin/grub-setup: info: changing current directory to md.
/sbin/grub-setup: info: changing current directory to snd.
/sbin/grub-setup: info: changing current directory to by-path.
/sbin/grub-setup: info: changing current directory to net.
/sbin/grub-setup: info: changing current directory to fedora_12.
/sbin/grub-setup: info: changing current directory to disk.
/sbin/grub-setup: info: changing current directory to by-label.
/sbin/grub-setup: info: changing current directory to by-uuid.
/sbin/grub-setup: info: changing current directory to by-path.
/sbin/grub-setup: info: changing current directory to by-id.
/sbin/grub-setup: info: changing current directory to raw.
/sbin/grub-setup: info: changing current directory to mapper.
/sbin/grub-setup: info: getting the size of /boot/grub/boot.img.
/sbin/grub-setup: info: reading /boot/grub/boot.img.
/sbin/grub-setup: info: getting the size of /boot/grub/boot.img.
/sbin/grub-setup: info: getting the size of /boot/grub/core.img.
/sbin/grub-setup: info: reading /boot/grub/core.img.
/sbin/grub-setup: info: getting the size of /boot/grub/core.img.
/sbin/grub-setup: info: the size of gentoo_10-root is 41943040.
/sbin/grub-setup: info: the size of /dev/sdd is 625142448.
/sbin/grub-setup: info: setting the root device to `gentoo_10-root'.
/sbin/grub-setup: info: dos partition is -1, bsd partition is -1.
/sbin/grub-setup: warn: Attempting to install GRUB to a partitionless
disk.=A0 This is a BAD idea..
/sbin/grub-setup: error: embedding is not possible, but this is
required when the root device is on a RAID array or LVM volume.
+ exit 1
---- end spew ----

All right, that was fun.  I popped open gdb and traced down the issue
to this, at line 781 in util/i386/pc/grub-setup.c:

---- begin code ----
  if (dest_dev[0] =3D=3D 'm' && dest_dev[1] =3D=3D 'd'
      && dest_dev[2] >=3D '0' && dest_dev[2] <=3D '9')
    {
      char **devicelist;
      int i;

      devicelist =3D grub_util_raid_getmembers (dest_dev);

      for (i =3D 0; devicelist[i]; i++)
	{
	  setup (dir ? : DEFAULT_DIRECTORY,
		 boot_file ? : DEFAULT_BOOT_FILE,
		 core_file ? : DEFAULT_CORE_FILE,
		 root_dev, grub_util_get_grub_dev (devicelist[i]), 1, force, fs_probe);
	}
    }
---- end code ----

So there's the issue.  GRUB2 is assuming that destination devices of
the form /dev/md# must be Linux software RAID.  I'm inferring that the
way Linux software RAID is done, the MBR on each RAID member is not
actually RAIDed itself, so GRUB2 finds it necessary to install itself
to the MBR of each RAID member individually.  For fakeRAID setups,
which are normally handled through dmraid, it should be done as a
straight-up write to the RAID set, as the BIOS will present the set as
a simple "int 0x13" disk device on bootup, and GRUB2 doesn't actually
have to work software RAID magic to read the MBR in that case.  A
problem arises in Fedora 12 because this distro uses mdadm to handle
fakeRAID setups, instead of using dmraid.  So instead of creating a
device under /dev/mapper, fakeRAID devices also show up as /dev/md#
devices, which means GRUB2 thinks it's a Linux software RAID set, and
it tries to do the per-member MBR install.  This fails when GRUB2
tries to read the partition table on each member, as being RAIDed, the
MBR contents are invalid (being striped/parity-calculated/whatever).

At this point, I think the solution is a more robust detection of
whether the underlying destination device is a Linux software RAID
(i.e. mdadm raid), or a fakeRAID (i.e. dmraid) array.  Doing this by
just checking for "md#" isn't cutting it.

Is this evaluation correct?

Thanks,
-John Sheu


