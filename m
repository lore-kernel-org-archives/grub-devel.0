Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OktfU-0005PC-0P
	for mharc-grub-devel@gnu.org; Mon, 16 Aug 2010 02:59:36 -0400
Received: from [140.186.70.92] (port=59616 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OktfM-0005LI-3C
	for grub-devel@gnu.org; Mon, 16 Aug 2010 02:59:33 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <seth.goldberg@oracle.com>) id 1OktfH-0000cW-Rs
	for grub-devel@gnu.org; Mon, 16 Aug 2010 02:59:27 -0400
Received: from rcsinet10.oracle.com ([148.87.113.121]:18012)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <seth.goldberg@oracle.com>) id 1OktfH-0000c8-Ms
	for grub-devel@gnu.org; Mon, 16 Aug 2010 02:59:23 -0400
Received: from acsinet15.oracle.com (acsinet15.oracle.com [141.146.126.227])
	by rcsinet10.oracle.com (Switch-3.4.2/Switch-3.4.2) with ESMTP id
	o7G6xI7g029499
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Mon, 16 Aug 2010 06:59:20 GMT
Received: from acsmt354.oracle.com (acsmt354.oracle.com [141.146.40.154])
	by acsinet15.oracle.com (Switch-3.4.2/Switch-3.4.1) with ESMTP id
	o7G6xH9I005838
	for <grub-devel@gnu.org>; Mon, 16 Aug 2010 06:59:17 GMT
Received: from abhmt006.oracle.com by acsmt355.oracle.com
	with ESMTP id 498217411281941892; Sun, 15 Aug 2010 23:58:12 -0700
Received: from kasha (/10.1.48.74) by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Sun, 15 Aug 2010 23:58:12 -0700
Date: Sun, 15 Aug 2010 23:56:40 -0700 (PDT)
From: Seth Goldberg <seth.goldberg@oracle.com>
X-X-Sender: sethg@bergsoft.local
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <AANLkTinT=JKEahHZ0tnN7NRq8OuqMCvki68CTjvsvGOn@mail.gmail.com>
Message-ID: <alpine.GSO.2.00.1008152354310.823942@oretfbsg.ybpny>
References: <AANLkTinT=JKEahHZ0tnN7NRq8OuqMCvki68CTjvsvGOn@mail.gmail.com>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; charset=US-ASCII; format=flowed
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: grub-setup on ZFS (Re: [PATCH] Enable `grub-probe -t device' 
 resolution on ZFS)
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
X-List-Received-Date: Mon, 16 Aug 2010 06:59:33 -0000



Quoting Robert Millan, who wrote the following on Wed, 4 Aug 2010:

> 2010/8/4, Seth Goldberg <seth.goldberg@oracle.com>:
>>> I don't think this is the appropiate place for this kind of sanity check.
>>> Keep in mind "grub-probe -t device" has many purposes, and for some of
>>> them
>>> (e.g. determining the partmap) the ZFS status is irrelevant.
>>
>>    Hmm.  I do see your point here, but then I'd ask how you plan to handle
>> ensuring that all disks in a mirror are properly updated with boot/core.
>> I think the proper thing would be either to have grub-probe output a set of
>> devices, onto which grub-setup would iterate and install boot/core, or
>> implement an abstraction that allows that to happen behind the scenes.  How
>> does this work for lvm or other raids?
>
> There are two approaches, one of them is simply to run grub-install for each
> of the intended devices.  This is what Debian scripts do, and is independant
> on the content in the partitions of those devices (lvm, raid, zfs, whatever).
>
> The other is giving grub-setup special knowledge of the abstraction. We do
> this for RAID1, see the code around:
>
> util/i386/pc/grub-setup.c:      devicelist = grub_util_raid_getmembers
> (dest_dev);
>
> which allows user to e.g. "grub-install /dev/md0". Then the scripts
> embed raid.mod
> into core.img, and (in principle) after core.img has been loaded GRUB has RAID
> mirroring protection to access /boot/grub/.
>
> I suppose it's possible to do something similar for ZFS mirror layouts.

   I think that's a great idea.  Doing it outside grub-setup seems a bit more 
error-prone to me (but that's actually what we do today in Solaris).

>
>>    The question is: should GRUB2's installation be implicit or explicit for
>> all members of a mirrored root pool when grub-setup is invoked.
>
> Implicit approach only works for mirrored setup.  If you want to install to all
> members in a non-mirrored pool, you still need explicit approach, so I'd only
> implement implicit one if there's a clear benefit, such as the protection
> offered by mirroring.  I would check if zfs.mod from grub-extras provides this
> protection before trying to answer this question.

   That's true -- right now, we only support root on an n-way mirrored pool. 
If support is expanded in the future, why wouldn't a similar 
grub_util_raid_getmembers() not work in an analagous way to the mirrored case?

  --S

