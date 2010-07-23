Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OcOqv-0002CF-Ou
	for mharc-grub-devel@gnu.org; Fri, 23 Jul 2010 16:28:17 -0400
Received: from [140.186.70.92] (port=38542 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OcOqs-0002BV-Pv
	for grub-devel@gnu.org; Fri, 23 Jul 2010 16:28:16 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <seth.goldberg@oracle.com>) id 1OcOqr-0007st-6a
	for grub-devel@gnu.org; Fri, 23 Jul 2010 16:28:14 -0400
Received: from rcsinet10.oracle.com ([148.87.113.121]:20581)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <seth.goldberg@oracle.com>) id 1OcOqr-0007s7-11
	for grub-devel@gnu.org; Fri, 23 Jul 2010 16:28:13 -0400
Received: from acsinet15.oracle.com (acsinet15.oracle.com [141.146.126.227])
	by rcsinet10.oracle.com (Switch-3.4.2/Switch-3.4.2) with ESMTP id
	o6NKS7XL029109
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Fri, 23 Jul 2010 20:28:09 GMT
Received: from acsmt355.oracle.com (acsmt355.oracle.com [141.146.40.155])
	by acsinet15.oracle.com (Switch-3.4.2/Switch-3.4.1) with ESMTP id
	o6N9hhNu027424
	for <grub-devel@gnu.org>; Fri, 23 Jul 2010 20:28:07 GMT
Received: from abhmt009.oracle.com by acsmt355.oracle.com
	with ESMTP id 432254571279916871; Fri, 23 Jul 2010 13:27:51 -0700
Received: from kasha (/10.1.48.74) by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Fri, 23 Jul 2010 13:27:50 -0700
Date: Fri, 23 Jul 2010 13:26:49 -0700 (PDT)
From: Seth Goldberg <seth.goldberg@oracle.com>
X-X-Sender: sethg@bergsoft.local
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <AANLkTin5Gf3sD8YDT9FjuarW-+1KFV6aRmH10EuaR1oV@mail.gmail.com>
Message-ID: <alpine.GSO.2.00.1007231316410.101472@oretfbsg.ybpny>
References: <AANLkTikXMUh6OP2g_r2Ah_KCfTVuU3S6XwvZ7YA6nGWX@mail.gmail.com>
	<4C476C56.3070106@gmail.com>
	<alpine.GSO.2.00.1007211455180.101472@oretfbsg.ybpny>
	<AANLkTinn8nQaqrqv-OO54JNrKk5gbdo-4iRbT-sAeRB1@mail.gmail.com>
	<alpine.GSO.2.00.1007221116000.101472@oretfbsg.ybpny>
	<AANLkTin5Gf3sD8YDT9FjuarW-+1KFV6aRmH10EuaR1oV@mail.gmail.com>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
MIME-Version: 1.0
Content-Type: MULTIPART/MIXED;
	BOUNDARY="-559023410-1607110595-1279916810=:101472"
X-Source-IP: acsmt355.oracle.com [141.146.40.155]
X-Auth-Type: Internal IP
X-CT-RefId: str=0001.0A090203.4C49FB57.01C6:SCFMA4539814,ss=1,fgs=0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: ZFS on Debian GNU/kFreeBSD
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
X-List-Received-Date: Fri, 23 Jul 2010 20:28:16 -0000

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

---559023410-1607110595-1279916810=:101472
Content-Type: TEXT/PLAIN; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: QUOTED-PRINTABLE



Quoting Robert Millan, who wrote the following on Fri, 23 Jul 2010:

> 2010/7/22 Seth Goldberg <seth.goldberg@oracle.com>
>>> I guess the API exported by libzfs can serve for this? =A0But first, I
>>> have some concern about zfs.mod, I'll write a detailed mail about that
>>> later.
>>
>> =A0That's how I'm implementing it, though libzfs is technically an uncom=
mitted interface.
>
> What are you currently implementing? I just want to make sure I don't
> duplicate existing work.

  Sure -- The code I currently have in getroot.c and util.c is ugly (it's=
=20
filesystem-aware), because of the disparity in the design as you mentioned.=
=20
The code currently stat()s the given file, gets the st_dev and uses that to=
=20
correlate the filesystem with the major/minor available via getextmntent().=
=20
It then looks at mnt_special (which is the zpool/zfs name) and looks up the=
=20
pool via libzfs's zpool_get_physpath() (which only returns one device,=20
incidentally, which is fine for now for testing, but is not good enough for=
 a=20
fault-tolerant configuration).  I also made modifications to=20
grub_make_system_path_relative_to_its_root() to adapt the pathname passed i=
n=20
to Vladimir's current zfs design (/<fsname>@/<path>).  I now have working=
=20
grub-probe and grub-setup (For Solaris's uses, I'm modifying grub-setup to =
use=20
the boot slice in a Solaris partition instead of the zfs filesystem slice=
=20
(because that's where our tools look for the boot loader on disk). Other OS=
es=20
that use zfs can simply embed core into the zfs boot block area (which is o=
ver=20
3M in size).

I like the idea of having the zfs stuff conform to the abstraction (though =
I=20
think it's unique in its ability to use different-size disks, arbitrary=20
partitions, etc, as part of its pool, so assuming that's workable in the GR=
UB2=20
design, I'd much rather see (<poolname>)/filesystem[@snapshot]/<path> at th=
e=20
top-level than have to deal with the disk partitions individually).  Since=
=20
it's not an abstraction today, the code to deal with it has been a bit ugly=
 --=20
I'm all for clean design here.


>
>>> Uhm this sounds wrong, grub-setup isn't meant to handle filesystems
>>> (it does something like you describe for RAID1, but only because it
>>> can rely on the storage backend being 1:1).
>>
>> =A0[...] To be truly fault-tolerant, if we're booting from a zfs pool, t=
here must be an embedded config file that searches for a (non-faulted) root=
 device from the pool's mirrors as well. =A0Separate invocations for each d=
evice in the root pool mirror are fine, though.
>
> Ah, I understand you now. You want to take advantage of ZFS' fault-toller=
ancy
> for boot blocks. I'm not sure this would make sense, because we have to g=
ive
> up at some point (e.g. boot.img can't benefit from this), so we're just m=
oving
> the line. In any case, I just want the basic functionality to work and it=
's not

  Actually, that's not true.  Even boot.img can benefit if the system firmw=
are=20
cannot read from the disk (then fails over to the next bootable device in t=
he=20
device list -- and that's exactly what we do today on BIOS systems, and it=
=20
works well).

  --S
---559023410-1607110595-1279916810=:101472--

