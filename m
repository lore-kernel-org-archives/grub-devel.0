Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MJIr0-0005Jn-Bz
	for mharc-grub-devel@gnu.org; Tue, 23 Jun 2009 23:08:54 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MJIqy-0005Je-8H
	for grub-devel@gnu.org; Tue, 23 Jun 2009 23:08:52 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MJIqt-0005J5-JB
	for grub-devel@gnu.org; Tue, 23 Jun 2009 23:08:51 -0400
Received: from [199.232.76.173] (port=51708 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MJIqt-0005J2-EX
	for grub-devel@gnu.org; Tue, 23 Jun 2009 23:08:47 -0400
Received: from main.gmane.org ([80.91.229.2]:46316 helo=ciao.gmane.org)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <gcbgd-grub-devel@m.gmane.org>)
	id 1MJIqs-0000Ne-S0
	for grub-devel@gnu.org; Tue, 23 Jun 2009 23:08:47 -0400
Received: from list by ciao.gmane.org with local (Exim 4.43)
	id 1MJIqo-0003Op-8l
	for grub-devel@gnu.org; Wed, 24 Jun 2009 03:08:42 +0000
Received: from ppp121-45-196-62.lns10.adl2.internode.on.net ([121.45.196.62])
	by main.gmane.org with esmtp (Gmexim 0.1 (Debian))
	id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Wed, 24 Jun 2009 03:08:42 +0000
Received: from arthur.marsh by ppp121-45-196-62.lns10.adl2.internode.on.net
	with local (Gmexim 0.1 (Debian)) id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Wed, 24 Jun 2009 03:08:42 +0000
X-Injected-Via-Gmane: http://gmane.org/
To: grub-devel@gnu.org
From: Arthur Marsh <arthur.marsh@internode.on.net>
Date: Wed, 24 Jun 2009 12:33:52 +0930
Message-ID: <tlh8h6-i1j.ln1@ppp121-45-136-118.lns11.adl6.internode.on.net>
References: <20090622234859.GA16795@thorin>
	<1245721895.809.18.camel@mj>	<20090623115027.GC24028@thorin>
	<1245791842.3204.8.camel@mj> <20090623215507.GA10614@thorin>
Mime-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-Complaints-To: usenet@ger.gmane.org
X-Gmane-NNTP-Posting-Host: ppp121-45-196-62.lns10.adl2.internode.on.net
User-Agent: Mozilla-Thunderbird 2.0.0.19 (X11/20090103)
In-Reply-To: <20090623215507.GA10614@thorin>
Sender: news <news@ger.gmane.org>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: [PATCH] search -d|--disk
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
X-List-Received-Date: Wed, 24 Jun 2009 03:08:52 -0000

Robert Millan wrote, on 24/06/09 07:25:
> On Tue, Jun 23, 2009 at 05:17:22PM -0400, Pavel Roskin wrote:
>>> QEMU has a feature in which you can specify the boot drive from command
>>> line (-boot parameter).  After i386-qemu port is merged, I plan to add
>>> some code to read this from CMOS and export it to some variable.
>>>
>>> When on GRUB, it is up to the user to decide what "boot this drive" means.
>>> An interesting option is to search for a specific file in the disk we're told,
>>> and then act upon it (e.g. configfile /grub.cfg, multiboot /grub.elf,
>>> linux /vmlinuz, whatever).
>> I think the convention is to load the first sector of the disk.
> 
> That's the BIOS convention, which is useful when there's a BIOS.  Otherwise
> there isn't much you can do with 512 bytes of code.
> 
>> Maybe we could pass
>> environment variables using some qemu facility.
> 
> Yes, qemu exports -boot parameter to CMOS, just like memory size.  GRUB can
> read it from there.
> 
>>> I implemented it only for files.  It's trivial to do it for labels/uuids
>>> too, but it's annoying because doing so results in code duplication.
>> Yes, it's annoying, but partial implementations are annoying to the end users.
>>
>> Perhaps it should be possible to implement disk filtering using the
>> mechanism used to skip floppies.
> 
> I'll see what I can do.
> 

Please cc: me when this patch is merged - I'd like to get to the bottom 
of why:

search --no-floppy --fs-uuid --set bfdeb6d6-0b77-4beb-a63d-bdc3e455b8ea

fails. (See https://savannah.gnu.org/bugs/?26834 )

Being able to only search the correct disk (and produce meaningful 
debugging output) would help find the source of this problem which 
prevents automatic booting with GRUB2.

Regards,

Arthur.



