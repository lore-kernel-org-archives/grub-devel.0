Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Oc0Te-0008Bn-9u
	for mharc-grub-devel@gnu.org; Thu, 22 Jul 2010 14:26:38 -0400
Received: from [140.186.70.92] (port=35646 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Oc0Tb-00089m-NT
	for grub-devel@gnu.org; Thu, 22 Jul 2010 14:26:36 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <seth.goldberg@oracle.com>) id 1Oc0Ta-0007Kc-2E
	for grub-devel@gnu.org; Thu, 22 Jul 2010 14:26:35 -0400
Received: from rcsinet10.oracle.com ([148.87.113.121]:57380)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <seth.goldberg@oracle.com>) id 1Oc0TZ-0007KP-Oq
	for grub-devel@gnu.org; Thu, 22 Jul 2010 14:26:34 -0400
Received: from rcsinet15.oracle.com (rcsinet15.oracle.com [148.87.113.117])
	by rcsinet10.oracle.com (Switch-3.4.2/Switch-3.4.2) with ESMTP id
	o6MIQTHm006613
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Thu, 22 Jul 2010 18:26:31 GMT
Received: from acsmt355.oracle.com (acsmt355.oracle.com [141.146.40.155])
	by rcsinet15.oracle.com (Switch-3.4.2/Switch-3.4.1) with ESMTP id
	o6MIQJLD002314
	for <grub-devel@gnu.org>; Thu, 22 Jul 2010 18:26:19 GMT
Received: from abhmt005.oracle.com by acsmt354.oracle.com
	with ESMTP id 450310201279823166; Thu, 22 Jul 2010 11:26:06 -0700
Received: from kasha (/10.1.48.74) by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 22 Jul 2010 11:26:06 -0700
Date: Thu, 22 Jul 2010 11:25:08 -0700 (PDT)
From: Seth Goldberg <seth.goldberg@oracle.com>
X-X-Sender: sethg@bergsoft.local
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <AANLkTinn8nQaqrqv-OO54JNrKk5gbdo-4iRbT-sAeRB1@mail.gmail.com>
Message-ID: <alpine.GSO.2.00.1007221116000.101472@oretfbsg.ybpny>
References: <AANLkTikXMUh6OP2g_r2Ah_KCfTVuU3S6XwvZ7YA6nGWX@mail.gmail.com>
	<4C476C56.3070106@gmail.com>
	<alpine.GSO.2.00.1007211455180.101472@oretfbsg.ybpny>
	<AANLkTinn8nQaqrqv-OO54JNrKk5gbdo-4iRbT-sAeRB1@mail.gmail.com>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; charset=US-ASCII; format=flowed
X-Source-IP: acsmt355.oracle.com [141.146.40.155]
X-Auth-Type: Internal IP
X-CT-RefId: str=0001.0A090207.4C488D55.01C4:SCFMA4539814,ss=1,fgs=0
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
X-List-Received-Date: Thu, 22 Jul 2010 18:26:37 -0000

Hi,

Quoting Robert Millan, who wrote the following on Thu, 22 Jul 2010:

> Hi,
>
> This has been on my radar for a while now, I'll have a look at it
> (today I start my vacation and have some spare time (but don't hold
> your breath...)).

   Nice to see you around again.  I didn't know you were doing anything with 
the zfs module :).

>
> 2010/7/21, Seth Goldberg <seth.goldberg@oracle.com>:
>> The main problem is that the st_dev that you'll get from a call to stat() of
>> a file on a ZFS filesystem won't match the major/minor of any device in /dev
>> (at least on Solaris).  You have to look deeper to figure out the pool name,
>> then query the pool to figure out its devices.
>
> I guess the API exported by libzfs can serve for this?  But first, I
> have some concern about zfs.mod, I'll write a detailed mail about that
> later.

   That's how I'm implementing it, though libzfs is technically an uncommitted 
interface.

>
>> And if you're REALLY good,
>> you'd invoke grub-setup for each member of a root pool mirror :).
>
> Uhm this sounds wrong, grub-setup isn't meant to handle filesystems
> (it does something like you describe for RAID1, but only because it
> can rely on the storage backend being 1:1).

  zfs is rather unique in this respect -- it's sorta like a filesystem but, 
really, it's pool-based, and the right thing to do is to update the boot 
blocks on all mirrors of the root pool to ensure they stay in synch.  When you 
invoke grub-setup (at least on Solaris), you'll pass it the boot slice (when 
used with a Solaris partition (the sunpc partmap).  When using it with GPT, 
you'll pass it the GPT ZFS partition (into which the core image is embedded on 
BIOS systems -- UEFI is not an issue, since the ESP is used).

  Yes, it's true that the disks used for the mirror can be different, and that 
would require grub-setup to write the boot and core image with different 
embedded information, hence the extra points for that ;).  To be truly 
fault-tolerant, if we're booting from a zfs pool, there must be an embedded 
config file that searches for a (non-faulted) root device from the pool's 
mirrors as well.  Separate invocations for each device in the root pool mirror 
are fine, though.

  BTW, I've run into a similar issue (comparing major/minors) in updating 
grub-probe to deal with zfs -- grub_make_system_path_relative_to_its_root() 
compares st_dev with the st_dev's of each path component.  This won't work on 
ZFS either because GRUB files are stored in the top-level filesystem and 
because the root filesystem (for the purposes of GRUB2's $root) is a different 
filesystem than the top-level filesystem.  GRUB2 was never designed to deal 
with this kind of disparity (even at the RAID level).

  --S

