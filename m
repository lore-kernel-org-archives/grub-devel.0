Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MTfdj-0000kM-D8
	for mharc-grub-devel@gnu.org; Wed, 22 Jul 2009 13:30:03 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MTfdi-0000kA-7z
	for grub-devel@gnu.org; Wed, 22 Jul 2009 13:30:02 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MTfdd-0000gN-HP
	for grub-devel@gnu.org; Wed, 22 Jul 2009 13:30:01 -0400
Received: from [199.232.76.173] (port=42153 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MTfdd-0000g1-7z
	for grub-devel@gnu.org; Wed, 22 Jul 2009 13:29:57 -0400
Received: from mx20.gnu.org ([199.232.41.8]:46439)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MTfdc-0000UQ-TV
	for grub-devel@gnu.org; Wed, 22 Jul 2009 13:29:57 -0400
Received: from aybabtu.com ([69.60.117.155])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <rmh@aybabtu.com>) id 1MTfdc-0006bx-BO
	for grub-devel@gnu.org; Wed, 22 Jul 2009 13:29:56 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MTeXq-000797-H7
	for grub-devel@gnu.org; Wed, 22 Jul 2009 18:19:54 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MTfda-0002Kc-DV
	for grub-devel@gnu.org; Wed, 22 Jul 2009 19:29:54 +0200
Date: Wed, 22 Jul 2009 19:29:54 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090722172954.GG8706@thorin>
References: <ca0f59980907180711v43dd94d9ya9241873c8bd3f17@mail.gmail.com>
	<20090718191114.GK8867@thorin>
	<ca0f59980907181243r6fec6becl8042851e0c88f3b3@mail.gmail.com>
	<d7ead6de0907181259h3ef5436ala23e12110dccbfc7@mail.gmail.com>
	<20090718200529.GC14330@thorin>
	<ca0f59980907190241j5e123256x8634c020ddd93e00@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ca0f59980907190241j5e123256x8634c020ddd93e00@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Detected-Operating-System: by mx20.gnu.org: GNU/Linux 2.6 (newer, 1)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: [PATCH] Bug fix for LVM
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
X-List-Received-Date: Wed, 22 Jul 2009 17:30:02 -0000

On Sun, Jul 19, 2009 at 05:41:04PM +0800, Bean wrote:
> 
> Hi,
> 
> I've come up an alternative solution to grub_raid_rescan, we can use
> the same trick as lvm, call fini and then init function, this would
> have the same effect of rescanning. Now that grub_raid_rescan is gone,
> I can simply raid.c further by moving grub_raid_scan_device into
> grub_raid_register.

Good idea.  I was certain this could be simplified :-)

> As for dynamically scanning, I think it's not common to mount lvm/raid
> in loopback files, we could just ignore it for now.

Sure.  Just an idea we can discuss sometime.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


