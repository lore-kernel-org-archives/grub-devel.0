Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1L4mPo-0004OB-Px
	for mharc-grub-devel@gnu.org; Mon, 24 Nov 2008 20:08:32 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1L4mPm-0004O4-Q4
	for grub-devel@gnu.org; Mon, 24 Nov 2008 20:08:30 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1L4mPl-0004Ns-Vr
	for grub-devel@gnu.org; Mon, 24 Nov 2008 20:08:30 -0500
Received: from [199.232.76.173] (port=53241 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1L4mPl-0004Np-T6
	for grub-devel@gnu.org; Mon, 24 Nov 2008 20:08:29 -0500
Received: from ey-out-1920.google.com ([74.125.78.149]:35806)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <nissarin@gmail.com>) id 1L4mPl-00076X-Dw
	for grub-devel@gnu.org; Mon, 24 Nov 2008 20:08:29 -0500
Received: by ey-out-1920.google.com with SMTP id 4so1103916eyg.24
	for <grub-devel@gnu.org>; Mon, 24 Nov 2008 17:08:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:content-type
	:content-transfer-encoding;
	bh=Dubnvy4OcBUXN65IvqcaS4Rcy1DC8nP6H+DJ22DNwX0=;
	b=bfB4pBL9K4gOH1BbW7ztwTWKFJ9nlou3z8ifvwmYkd2JzFlwh+ePabMtpfdPiYR37Z
	98MEqiIvUZtujCtdFsZ4E4l/5hpKD66uOirmAIhBR7MAKaIYIRgLfLg5QHlVBh4v1mQQ
	b59Ol1638Omlf3f8OH4i4ncmzoo42JNMFIbZs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject
	:content-type:content-transfer-encoding;
	b=cge/VLGdiq8nDrZ/WY5ZZkjEFGsUpE+gDmgQv26UoI9ynzpaALGmSmpHm76CaIoPnc
	AjNQ56nXvol6yJ0i0KHxZJsjGNIHVhaG8Mlk67vxiatfUDvp0dyt1wkIuU4rM4ye8xa8
	Ol5cNJXnk9UB95Oa+9hMzNq4V1c4cGmrENdZs=
Received: by 10.210.75.6 with SMTP id x6mr4223580eba.58.1227575307328;
	Mon, 24 Nov 2008 17:08:27 -0800 (PST)
Received: from ?91.189.141.21? (host-141-21.jkns.pl [91.189.141.21])
	by mx.google.com with ESMTPS id z37sm5968860ikz.17.2008.11.24.17.08.25
	(version=SSLv3 cipher=RC4-MD5); Mon, 24 Nov 2008 17:08:26 -0800 (PST)
Message-ID: <492B500A.8050506@gmail.com>
Date: Tue, 25 Nov 2008 02:08:26 +0100
From: Wojciech Pyczak <nissarin@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux i686 (x86_64); pl;
	rv:1.9.1b1pre) Gecko/20081006 Shredder/3.0a3
MIME-Version: 1.0
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-2; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: LVM & RAID10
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
X-List-Received-Date: Tue, 25 Nov 2008 01:08:31 -0000

Hello!

I have some troubles setting up grub2 on my configuration. After I 
bought a new computer I decided to "go wild" and setup everything on top 
of LVM, with LVM itself on RAID array. I expected there will be some 
problems and here I am :)

Few words about configuration - I have 2x WD 640GB HDDs, there is single 
partition on each drive, those partitions are used to build RAID10 
array. Aray itself consists of 3 drives (third one is "missing" since I 
use it in my "old" computer), like I mentioned before it's level 10, 
with 256kB chunks and far2 layuout. On top of that there is LVM2, 
consisting of single "storage" group (32MB extents), divided into few 
logical volumes, including volumes named "root" (/) and "boot" (/boot).

I used latest RescueCD to made this up and installed fresh gentoo. I 
managed to build entire system, I only needed to boot it. So, I emerged 
(using my own custom ebuild) Grub2 SVN version (successfully) and tried 
to make everythig work but it appers life is not so easy :P. The only 
clue I have is (completly mysterius to me) error message: "We don't 
support multiple metadata areas".

AFAIK both LVM and RAID10 are supported and it's possible to boot grub 
from LVM volume, am I wrong ?
Or perhaps I'm missing something ?
Is there any example of LVM/RAID config files ?
What happens if array (RAID 5, 6, 10) is incomplete (disk 
failure/missing) - maybe that's the problem ? And in that case, how I'm 
supposed to boot system in such situations ?


