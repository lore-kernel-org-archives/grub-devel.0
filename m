Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OcOvO-0003cX-5n
	for mharc-grub-devel@gnu.org; Fri, 23 Jul 2010 16:32:54 -0400
Received: from [140.186.70.92] (port=34576 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OcOvL-0003bU-Ue
	for grub-devel@gnu.org; Fri, 23 Jul 2010 16:32:53 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <seth.goldberg@oracle.com>) id 1OcOvK-00006C-N6
	for grub-devel@gnu.org; Fri, 23 Jul 2010 16:32:51 -0400
Received: from rcsinet10.oracle.com ([148.87.113.121]:26677)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <seth.goldberg@oracle.com>) id 1OcOvK-00005y-Ho
	for grub-devel@gnu.org; Fri, 23 Jul 2010 16:32:50 -0400
Received: from rcsinet15.oracle.com (rcsinet15.oracle.com [148.87.113.117])
	by rcsinet10.oracle.com (Switch-3.4.2/Switch-3.4.2) with ESMTP id
	o6NKWmS2005591
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Fri, 23 Jul 2010 20:32:49 GMT
Received: from acsmt354.oracle.com (acsmt354.oracle.com [141.146.40.154])
	by rcsinet15.oracle.com (Switch-3.4.2/Switch-3.4.1) with ESMTP id
	o6NKWkOv026472
	for <grub-devel@gnu.org>; Fri, 23 Jul 2010 20:32:46 GMT
Received: from abhmt009.oracle.com by acsmt354.oracle.com
	with ESMTP id 453668821279917098; Fri, 23 Jul 2010 13:31:38 -0700
Received: from bergsoft (/129.153.3.87)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Fri, 23 Jul 2010 13:31:38 -0700
Date: Fri, 23 Jul 2010 13:30:37 -0700 (PDT)
From: Seth Goldberg <seth.goldberg@oracle.com>
X-X-Sender: sethg@bergsoft.local
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <AANLkTik6RrDUPXuGbQeOusge_AJntOBzNuuisNDHoGM5@mail.gmail.com>
Message-ID: <alpine.GSO.2.00.1007231327580.101472@oretfbsg.ybpny>
References: <AANLkTikXMUh6OP2g_r2Ah_KCfTVuU3S6XwvZ7YA6nGWX@mail.gmail.com>
	<4C476C56.3070106@gmail.com>
	<alpine.GSO.2.00.1007211455180.101472@oretfbsg.ybpny>
	<AANLkTinn8nQaqrqv-OO54JNrKk5gbdo-4iRbT-sAeRB1@mail.gmail.com>
	<AANLkTik6RrDUPXuGbQeOusge_AJntOBzNuuisNDHoGM5@mail.gmail.com>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; charset=US-ASCII; format=flowed
X-Source-IP: acsmt354.oracle.com [141.146.40.154]
X-Auth-Type: Internal IP
X-CT-RefId: str=0001.0A090203.4C49FC70.0021:SCFMA4539814,ss=1,fgs=0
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
X-List-Received-Date: Fri, 23 Jul 2010 20:32:53 -0000



Quoting Robert Millan, who wrote the following on Fri, 23 Jul 2010:

> The problem I see with current zfs.mod is that it integrates with GRUB using
> the "filesystem model", i.e. each pool has one
> backend (the storage device) and one frontend (the filesystem).
>
> But ZFS is different in both ends: each pool can use N storage devices
> and provide M filesystems. In the current representation this yields
> two problems
> for GRUB:
>
> - zpools where more than one device is essential (i.e. not just
> mirror like RAID1)
>   aren't accessible.

   Very true, and if non-mirrored root pools are supported in the future, that 
will be a problem.

>
> - To allow more more than one filesystem in a zpool, filesystems are
> selected in
>   a special manner, e.g.:
>   (hd0)/@/
>   (hd0)/foo@/
>   This collides with an assumption consistently made by GRUB utilities
>   and scripts: that you can construct a GRUB path by combining the result
>   of make_path_relative_to_its_root() (known at install time) with the device
>   that contains this filesystem (usually known at run time).

   Well, that still does work -- you just need to modify 
make_path_relative_to_its_root ;).


> My impression is representing ZFS as a filesystem is doable, but not
> the best fit.
> ZFS is much more like what GRUB calls an "abstraction" (RAID or LVM). In fact
> if you take LVM interface:
>
> grub> ls
> (hd0) (hd1)
> grub> insmod lvm
> grub> ls
> (hd0) (hd1) (foo) (bar)
>
> the only difference for ZFS is that (foo) and (bar) are provided directly as
> filesystems (like pxe.mod does) instead of block devices for GRUB to probe.

   How do you deal with multiple pools each with the same filesystem names?  We 
do need a namespace -- top-level should be (<poolname>) (though keep in mind 
it's possible for different pools with the same pool name to exist, so we'd 
need a uniquifier here also).

> So my intention is to readjust zfs.mod to follow this interface. Aside from 
> enabling multi-device pools, this will also make it much easier to support 
> ZFS in the install utilities and scripts later.
>
> Comments / objections / suggestions?

   Sounds like an interesting experiment, at least :).

  --S

