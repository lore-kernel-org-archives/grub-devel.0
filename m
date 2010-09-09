Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OtbBI-00071p-0l
	for mharc-grub-devel@gnu.org; Thu, 09 Sep 2010 03:04:24 -0400
Received: from [140.186.70.92] (port=50524 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OtbBD-0006E1-19
	for grub-devel@gnu.org; Thu, 09 Sep 2010 03:04:20 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <seth.goldberg@oracle.com>) id 1Otb9v-0000g9-0a
	for grub-devel@gnu.org; Thu, 09 Sep 2010 03:02:59 -0400
Received: from rcsinet10.oracle.com ([148.87.113.121]:38827)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <seth.goldberg@oracle.com>) id 1Otb9u-0000ff-Ro
	for grub-devel@gnu.org; Thu, 09 Sep 2010 03:02:58 -0400
Received: from acsinet15.oracle.com (acsinet15.oracle.com [141.146.126.227])
	by rcsinet10.oracle.com (Switch-3.4.2/Switch-3.4.2) with ESMTP id
	o8972pjT013008
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Thu, 9 Sep 2010 07:02:53 GMT
Received: from acsmt355.oracle.com (acsmt355.oracle.com [141.146.40.155])
	by acsinet15.oracle.com (Switch-3.4.2/Switch-3.4.1) with ESMTP id
	o8972otX015499 for <grub-devel@gnu.org>; Thu, 9 Sep 2010 07:02:50 GMT
Received: from abhmt017.oracle.com by acsmt354.oracle.com
	with ESMTP id 578640531284015687; Thu, 09 Sep 2010 00:01:27 -0700
Received: from bergsoft (/129.153.3.87)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 09 Sep 2010 00:01:27 -0700
Date: Wed, 8 Sep 2010 23:59:26 -0700 (PDT)
From: Seth Goldberg <seth.goldberg@oracle.com>
X-X-Sender: sethg@bergsoft.local
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <20100908122336.GL21862@riva.ucam.org>
Message-ID: <alpine.GSO.2.00.1009082355580.782515@oretfbsg.ybpny>
References: <20100908122336.GL21862@riva.ucam.org>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; charset=US-ASCII; format=flowed
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Smarter EFI prefix handling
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
X-List-Received-Date: Thu, 09 Sep 2010 07:04:21 -0000



Quoting Colin Watson, who wrote the following on Wed, 8 Sep 2010:

> The install branch right now suffers from an interesting problem on EFI
> systems.  The EFI System Partition doesn't necessarily contain GRUB
> modules; the way it's set up right now is that the ESP is mounted on
> /efi and GRUB modules are in their usual place in /boot/grub.  This
> means that if prefix is empty then our initialisation code will default
> to setting it to the ESP, which is not going to work properly.
>
> It seems to me that the obvious way to deal with this is to try to unify
> it with how PC BIOS systems behave: use a UUID to find /boot/grub,
> unless the drive where core.img is installed is the same drive as that
> containing /boot/grub in which case we can optimise away the costly UUID
> search by simply hardcoding the partition number.

   This is a great solution -- especially for OSes that store configuration 
files and modules on another partition.  Not being forced to store those files 
on the ESP is excellent and greatly increases GRUB2's flexibility (and makes 
it more convenient versus embedding a configuration file into the image whose 
only function is to search for the location of the actual config file and 
modules).

>
> In the BIOS case, grub-setup is responsible for filling in the partition
> number.  There's no grub-setup on EFI, though, and it seems overkill to
> create one, so it seems best for grub-install to just set an appropriate
> prefix.  This means that we need a prefix notation for "partition number
> N on the same drive as core.img".  As it happens, I created such a
> notation a while back to address problems with nested partitions:

   This is excellent -- once this is in, we can enhance the find command with 
the --hint argument -- something I've wanted for some time (and should also 
speed it up when there are many partitions/disks in the system!).

  --S


