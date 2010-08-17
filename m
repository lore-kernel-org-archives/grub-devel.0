Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OlRY5-0000GH-Rd
	for mharc-grub-devel@gnu.org; Tue, 17 Aug 2010 15:10:13 -0400
Received: from [140.186.70.92] (port=60935 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OlRWY-00005T-Sa
	for grub-devel@gnu.org; Tue, 17 Aug 2010 15:10:11 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <seth.goldberg@oracle.com>) id 1OlRVf-0006Fc-9w
	for grub-devel@gnu.org; Tue, 17 Aug 2010 15:08:38 -0400
Received: from rcsinet10.oracle.com ([148.87.113.121]:32005)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <seth.goldberg@oracle.com>) id 1OlRVf-0006Eh-4l
	for grub-devel@gnu.org; Tue, 17 Aug 2010 15:07:43 -0400
Received: from acsinet15.oracle.com (acsinet15.oracle.com [141.146.126.227])
	by rcsinet10.oracle.com (Switch-3.4.2/Switch-3.4.2) with ESMTP id
	o7HJ7cvk014268
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Tue, 17 Aug 2010 19:07:40 GMT
Received: from acsmt354.oracle.com (acsmt354.oracle.com [141.146.40.154])
	by acsinet15.oracle.com (Switch-3.4.2/Switch-3.4.1) with ESMTP id
	o7H6ache008509
	for <grub-devel@gnu.org>; Tue, 17 Aug 2010 19:07:38 GMT
Received: from abhmt004.oracle.com by acsmt353.oracle.com
	with ESMTP id 504735141282072051; Tue, 17 Aug 2010 12:07:31 -0700
Received: from kasha (/10.1.48.74) by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Tue, 17 Aug 2010 12:07:31 -0700
Date: Tue, 17 Aug 2010 12:06:01 -0700 (PDT)
From: Seth Goldberg <seth.goldberg@oracle.com>
X-X-Sender: sethg@bergsoft.local
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <AANLkTim6ZjgDCti4Y_tuWa2_TbviBf6x6Drq1qMir-hz@mail.gmail.com>
Message-ID: <alpine.GSO.2.00.1008171203591.930352@oretfbsg.ybpny>
References: <AANLkTinT=JKEahHZ0tnN7NRq8OuqMCvki68CTjvsvGOn@mail.gmail.com>
	<alpine.GSO.2.00.1008152354310.823942@oretfbsg.ybpny>
	<AANLkTim6ZjgDCti4Y_tuWa2_TbviBf6x6Drq1qMir-hz@mail.gmail.com>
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
X-List-Received-Date: Tue, 17 Aug 2010 19:10:12 -0000


> Sorry, it would work.  I just didn't think of this possibility because I find it
> confusing.

  Why is it confusing?  If one has a set of disks that compose a root pool, all 
of those disks should be bootable.

>
> In a mirrored setup, grub-setup does what user expects (copiing core.img
> to each disk).  In a non-mirrored array, user could think grub-setup will do
> the analogous (interleaving core.img), but this wouldn't work, so what
> you propose is to do something different which would work but is probably
> not what user expects.

   I wouldn't think that interleaving core.img is the right thing to do -- 
even if there's a firmware implementation of zfs that can read from the 
device, for redundancy, core.img should be written to each disk.

>
> Not that this matters a lot (in the end user can boot), but I can't see any
> advantage in providing two ways to do the same thing, specially when it
> isn't obvious they are equivalent.

   What is the alternative?  core.img would need to be installed on each disk 
in turn in both cases.

  --S

