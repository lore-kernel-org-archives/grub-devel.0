Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LoNjE-0000o0-Oa
	for mharc-grub-devel@gnu.org; Mon, 30 Mar 2009 16:05:04 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LoNjD-0000nF-77
	for grub-devel@gnu.org; Mon, 30 Mar 2009 16:05:03 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LoNjB-0000mU-LP
	for grub-devel@gnu.org; Mon, 30 Mar 2009 16:05:02 -0400
Received: from [199.232.76.173] (port=36575 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LoNjA-0000mJ-W3
	for grub-devel@gnu.org; Mon, 30 Mar 2009 16:05:01 -0400
Received: from ironport-smtp02.maxnet.net.nz ([123.100.71.102]:13723)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <daniel@centurion.net.nz>) id 1LoNj9-0002f6-U5
	for grub-devel@gnu.org; Mon, 30 Mar 2009 16:05:00 -0400
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-Anti-Spam-Result: ApoEAAfD0EnAqAJa/2dsb2JhbADLaYN6Bg
X-IronPort-AV: E=Sophos;i="4.38,448,1233486000"; d="scan'208";a="120244664"
Received: from smtp01.maxnet.net.nz ([123.100.71.110])
	by ironport-smtp02.maxnet.net.nz with ESMTP; 31 Mar 2009 09:04:18 +1300
Received: from [192.168.2.90] (121-73-135-210.cable.telstraclear.net
	[121.73.135.210])
	by smtp01.maxnet.net.nz (Postfix) with ESMTPA id 49BAAA3B6E
	for <grub-devel@gnu.org>; Tue, 31 Mar 2009 09:04:18 +1300 (NZDT)
From: "Centurion Computer Technology (2005) Ltd" <daniel@centurion.net.nz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain
Organization: Centurion Computer Technology (2005) Ltd
Date: Tue, 31 Mar 2009 09:04:19 +1300
Message-Id: <1238443459.6969.106.camel@localhost.localdomain>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Raid 5 on raw disk install is broken.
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
X-List-Received-Date: Mon, 30 Mar 2009 20:05:03 -0000

Hi,

I have a raid array named /dev/md/d0

The comand 

grub-setup -r "(md0,1)" "(md0)" fails with: 
grub-setup: error: Can't open /dev/md0: No such file or directory.

I have traced this down to lines 68 - 70  in util/raid.c  a copy of the
offending lines is:

  devname = xmalloc (strlen (name) + 6);
  strcpy (devname, "/dev/");
  strcpy (devname+5, name);

The problem is that it appears to sake the grub device id "md0" and
simply append it to the string "/dev/" to get /dev/md0.  This will break
any installation of grub on mdraid whole disk sets.

Can I suggest a fix might be  a similar method used by util/hostdisk
function opendisk: 
(Line 311):    strcpy (dev, map[disk->id].device);

Also,  can someone point me to the resources I need so I can build the
debian package out of the svn tree?

Thanks,
-- 
Daniel Reurich

Centurion Computer Technology (2005) Limited.
Ph: 021 797 722



