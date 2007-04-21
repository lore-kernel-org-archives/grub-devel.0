Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HfGU1-0006rz-Jy
	for mharc-grub-devel@gnu.org; Sat, 21 Apr 2007 10:22:37 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HfGTz-0006ru-RB
	for grub-devel@gnu.org; Sat, 21 Apr 2007 10:22:35 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HfGTy-0006rM-8L
	for grub-devel@gnu.org; Sat, 21 Apr 2007 10:22:35 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HfGTy-0006rJ-0o
	for grub-devel@gnu.org; Sat, 21 Apr 2007 10:22:34 -0400
Received: from ug-out-1314.google.com ([66.249.92.168])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <alex.roman@gmail.com>) id 1HfGOm-0001ec-AR
	for grub-devel@gnu.org; Sat, 21 Apr 2007 10:17:12 -0400
Received: by ug-out-1314.google.com with SMTP id j3so1087256ugf
	for <grub-devel@gnu.org>; Sat, 21 Apr 2007 07:17:10 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	b=F/b7NmqE6WgMesbN4RIRz2tIqKkP86DnwBl+BdNLs2UrsAqf+m2alzJk7B3wjlNjCg21QJvA3TLzNgJYLHN6GFpA/AoQtKsOM4+WHjfoMwwfJt80/J19H0LZcHNP2bAb0rKa9mnvhq0SwrrdI4lSf8WX4QNPXoO1ffjYpjnEFB0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	b=T537xlyZknNOrthvzVdw+4JQx6ig0fs1xk5HfHJjg02y/R3FrG3Ewi3JmE1K/kd0h24zQCpsQOld93uFrRAndiHZFbWziMzKnpjx437Us9KPVsU5kFB2ZBE4oo3uCzqC66EkdM5aZ6GcUmeuogVuPL0fJQKvmyDHsOBKYfVWRwE=
Received: by 10.78.175.14 with SMTP id x14mr41526hue.1177165030494;
	Sat, 21 Apr 2007 07:17:10 -0700 (PDT)
Received: by 10.78.198.10 with HTTP; Sat, 21 Apr 2007 07:17:10 -0700 (PDT)
Message-ID: <8c0c43de0704210717q3e2cc21wfb2e4c4a23d049be@mail.gmail.com>
Date: Sat, 21 Apr 2007 10:17:10 -0400
From: "Alex Roman" <alex.roman@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
X-detected-kernel: Linux 2.4-2.6 (Google crawlbot)
Subject: My Summer of Code Project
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
X-List-Received-Date: Sat, 21 Apr 2007 14:22:36 -0000

Hello list,

My name is Alex Roman and I have been selected as a Summer of Code
student for the GRUB2 project. I thought I'd introduce myself and my
project. I am a second year student at the University of Waterloo
(just finished 2A, first term of second year). I have experience
developing in low-level environments in C and assembly.

Now about my project. I will be adding CD-ROM booting functionality to
GRUB2. The first stage of the project will attempt to use BIOS calls
to achieve this functionality (which is, of course, dependent on the
BIOS's capabilities, standards compliance, etc.). The second stage
will involve writing a complete ATA/ATAPI driver which would bypass
the BIOS completely, thus allowing it to work on virtually any system
out there.

Unfortunately I only have access to ATAPI CD-ROM drives, so I won't be
able to work on SCSI and/or USB, however I will try to separate the
system to load the boot image from the driver itself as much as
possible so that future driver developments for SCSI and USB will just
be sort of drop-in replacements.

So, just thought I'd talk a bit about what I'll be doing...

Thank you for your attention and time. I'm sure I'll have lots of
questions in the months to come. :)

-- 
Alex Roman <alex.roman@gmail.com>


