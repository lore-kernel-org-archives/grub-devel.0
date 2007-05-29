Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HszRw-0000H2-Dz
	for mharc-grub-devel@gnu.org; Tue, 29 May 2007 07:01:12 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HszRu-0000Cu-Le
	for grub-devel@gnu.org; Tue, 29 May 2007 07:01:10 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HszRt-00007I-5S
	for grub-devel@gnu.org; Tue, 29 May 2007 07:01:10 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HszRs-00006x-UB
	for grub-devel@gnu.org; Tue, 29 May 2007 07:01:08 -0400
Received: from main.gmane.org ([80.91.229.2] helo=ciao.gmane.org)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <gcbgd-grub-devel@m.gmane.org>)
	id 1HszRs-0002oC-9f
	for grub-devel@gnu.org; Tue, 29 May 2007 07:01:08 -0400
Received: from list by ciao.gmane.org with local (Exim 4.43)
	id 1HszRf-0006Tm-1J
	for grub-devel@gnu.org; Tue, 29 May 2007 13:00:55 +0200
Received: from 62-31-146-25.cable.ubr12.azte.blueyonder.co.uk ([62.31.146.25])
	by main.gmane.org with esmtp (Gmexim 0.1 (Debian))
	id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Tue, 29 May 2007 13:00:55 +0200
Received: from sam by 62-31-146-25.cable.ubr12.azte.blueyonder.co.uk with
	local (Gmexim 0.1 (Debian)) id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Tue, 29 May 2007 13:00:55 +0200
X-Injected-Via-Gmane: http://gmane.org/
To: grub-devel@gnu.org
From: Sam Morris <sam@robots.org.uk>
Date: Tue, 29 May 2007 11:00:25 +0000 (UTC)
Message-ID: <pan.2007.05.29.11.00.24@robots.org.uk>
References: <1180320551.24543.8.camel@xerces>
	<1180406222.19258.55.camel@localhost.localdomain>
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Complaints-To: usenet@sea.gmane.org
X-Gmane-NNTP-Posting-Host: 62-31-146-25.cable.ubr12.azte.blueyonder.co.uk
User-Agent: Pan/0.129 (Benson & Hedges Moscow Gold)
Sender: news <news@sea.gmane.org>
X-detected-kernel: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: patch for partmap probing on RAID/LVM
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
X-List-Received-Date: Tue, 29 May 2007 11:01:10 -0000

On Tue, 29 May 2007 14:37:02 +1200, Centurion Computer Technology (2005)
Ltd wrote:

> On Mon, 2007-05-28 at 03:49 +0100, Sam Morris wrote:
>> Here's the beginning of a patch for grub-probe itself to make it handle
>> RAID/LVM more intelligently. This will work for the most common
>> use-cases; the comments describe an idea to make the probing process
>> recursive to handle more interesting situations such as LVM-on-RAID.
> 
> I assume this isn't complete or working yet.

Well, it works well enough for me at the moment, but it's not complete. 
_How_ complete it will get depends on how thoroughly you want grub to 
search for possible partition maps, lvm and raid layouts, etc...

> By the way I don't think that LVM on LVM is actually supported by LVM
> itself, and raid on LVM is an unlikely scenario.

Fair enough--LVM on raid is pretty common though, well I have a few 
systems that use it at least. Of course, they all have a separate 
filesystem for /boot that is on RAID-1, so that grub-legacy can boot 
them. :)

-- 
Sam Morris
http://robots.org.uk/

PGP key id 1024D/5EA01078
3412 EA18 1277 354B 991B  C869 B219 7FDB 5EA0 1078



