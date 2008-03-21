Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JcVW1-0002Ry-5C
	for mharc-grub-devel@gnu.org; Thu, 20 Mar 2008 20:53:49 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JcVVy-0002RE-He
	for grub-devel@gnu.org; Thu, 20 Mar 2008 20:53:46 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JcVVx-0002Ph-9l
	for grub-devel@gnu.org; Thu, 20 Mar 2008 20:53:45 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JcVVx-0002PY-2d
	for grub-devel@gnu.org; Thu, 20 Mar 2008 20:53:45 -0400
Received: from wx-out-0506.google.com ([66.249.82.232])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <kalamatee@gmail.com>) id 1JcVVw-0004KJ-Jh
	for grub-devel@gnu.org; Thu, 20 Mar 2008 20:53:44 -0400
Received: by wx-out-0506.google.com with SMTP id s7so1270087wxc.24
	for <grub-devel@gnu.org>; Thu, 20 Mar 2008 17:53:43 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:mime-version:content-type;
	bh=oew/Ev7qhTH6bEQzpKiVrEilli4UIGEp9twJ3ewKHsg=;
	b=iXVkcKbQ3QcQ8Joo6TiDtBwPudz2M1Qtc9ZYu1dwoKjeMpBlMaugAS4io9fO/xjDK4eBcRx7kT6rw8duBLOrNFIiT3INYjqO8SqhwLN54S3yeZUsP7bmh0PT9k6g9URW60td8Setp6Li+dhMVhJvnRqF93FPCibxjY9dN9rCaF8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=message-id:date:from:to:subject:mime-version:content-type;
	b=N7CfXE9GyqWLDuJo/OQFx1Yjm47JPGSQ5pFmIaU5UaKLDUEPXzjaaKOj6BFKngWjK0iZEJKDgtraDyVi76mKaBZR7n6lj6XlJbuQVnrf7g9fQvDAARD8ODeCLzAUZdJFtKiZuBgei4lW45JiU59rxtRVNYj0qiacDbl/SR/V9cg=
Received: by 10.70.24.3 with SMTP id 3mr3393715wxx.15.1206060822899;
	Thu, 20 Mar 2008 17:53:42 -0700 (PDT)
Received: by 10.70.48.7 with HTTP; Thu, 20 Mar 2008 17:53:41 -0700 (PDT)
Message-ID: <5cc84b460803201753j2c1dbc85mc4e28e3ddfecf07b@mail.gmail.com>
Date: Fri, 21 Mar 2008 00:53:41 +0000
From: Kalamatee <kalamatee@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_6070_32070315.1206060822901"
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Problems booting AROS64's bootstrap with grub2..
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
X-List-Received-Date: Fri, 21 Mar 2008 00:53:47 -0000

------=_Part_6070_32070315.1206060822901
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

OK,

Currently theres 2 problems im aware of that I could use some verification
of ..

Firstly... Grub2 currently fails in loader/i386/pc/multiboot.c line 145 when
trying to load the elf-32 boostrap code.

heres a readelf dump of the file in question ..

http://rafb.net/p/AH4Qkx97.html

As you can see, the first program segment has a FileSiz of 0x00000, but a
MemSiz of 0x0f400.

Im not familiar with the elf specification and cant find any solid
information that says whether this is legal or not, so ive tried playing
with grub2s multboot elf loader code and found the following.

If I skip this segment completely AROS64 fails to jump into its 64bit
environment using ljmp (presumably since the bss section contains random
data causing it to jump somewhere outside of the valid memory range).  If I
change the elf loader so it only attempts the grub_read_file when
phdr->p_filesz > 0, AROS64 continues to boot as it is expected to. From this
I suspect only attempting to load the file data when filesz > 0 is the
correct behaviour (and if it is 0 but memsz > 0, it should still clear
the segments memory range) - but could do with some verification from
someone who understands the elf spec's.

Secondly, After addressing the first issue, AROS64 bails out further on.
Studying its code it appears to "require" the mmap data that grub legacy
provided - however I cant seem to find mention of it in grub2.  Am i correct
in assuming grub2 only currently passes a flat memory region to multiboot
os'es via mem_upper/mem_lower? If yes, I can atleast look at fixing AROS to
use this single region if the mmap data is unavailable.

Any help regarding these two issues would be greatly appreciated

------=_Part_6070_32070315.1206060822901
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

<div>OK,</div>
<div>&nbsp;</div>
<div>Currently theres 2 problems im aware of that I could use some verification of ..</div>
<div>&nbsp;</div>
<div>Firstly... Grub2 currently fails in loader/i386/pc/multiboot.c line 145 when trying to load the elf-32 boostrap code.</div>
<div>&nbsp;</div>
<div>heres a readelf dump of the file in question ..</div>
<div>&nbsp;</div>
<div><a href="http://rafb.net/p/AH4Qkx97.html">http://rafb.net/p/AH4Qkx97.html</a></div>
<div>&nbsp;</div>
<div>As you can see, the first program segment has a FileSiz of 0x00000, but a MemSiz&nbsp;of 0x0f400.</div>
<div>&nbsp;</div>
<div>Im not familiar with the elf specification and cant find any solid information that says whether this is legal or not, so ive tried playing with grub2s multboot elf loader code and found the following.</div>
<div>&nbsp;</div>
<div>If I skip this segment completely AROS64 fails to jump into its 64bit environment using ljmp (presumably since the bss section contains random data causing it to jump somewhere outside of the valid memory range).&nbsp; If I change the elf loader so it only attempts the grub_read_file when phdr-&gt;p_filesz&nbsp;&gt; 0, AROS64 continues to boot as it is expected to. From this I suspect only attempting to load the file data when filesz &gt; 0&nbsp;is the correct behaviour (and if it is 0 but memsz &gt; 0, it should still clear the&nbsp;segments memory range)&nbsp;- but could do with some verification from someone who understands the elf spec&#39;s.</div>

<div>&nbsp;</div>
<div>Secondly, After addressing the first issue, AROS64 bails out further on.&nbsp; Studying its code it appears to &quot;require&quot; the mmap data that grub legacy provided - however I cant seem to find mention of it in grub2.&nbsp; Am i correct in assuming grub2 only currently passes a flat memory region to multiboot os&#39;es via mem_upper/mem_lower? If yes, I can atleast look at fixing AROS to use this single region if the mmap data is unavailable.</div>

<div>&nbsp;</div>
<div>Any help regarding these two issues would be greatly appreciated</div>

------=_Part_6070_32070315.1206060822901--


