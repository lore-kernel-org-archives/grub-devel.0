Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1I3MSe-0005hm-Ib
	for mharc-grub-devel@gnu.org; Tue, 26 Jun 2007 21:36:48 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1I3MSb-0005hC-WE
	for grub-devel@gnu.org; Tue, 26 Jun 2007 21:36:46 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1I3MSa-0005gs-Ft
	for grub-devel@gnu.org; Tue, 26 Jun 2007 21:36:44 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1I3MSa-0005gp-BM
	for grub-devel@gnu.org; Tue, 26 Jun 2007 21:36:44 -0400
Received: from ug-out-1314.google.com ([66.249.92.168])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <alex.roman@gmail.com>) id 1I3MSZ-0001dt-U6
	for grub-devel@gnu.org; Tue, 26 Jun 2007 21:36:44 -0400
Received: by ug-out-1314.google.com with SMTP id 34so258890ugf
	for <grub-devel@gnu.org>; Tue, 26 Jun 2007 18:36:42 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	b=CbMQ8OCvdAlJqnqBPcsvOtgHdREl9T3HZWZHPRkpJeF3bdUq/8aXJgD9mRIdLejFD25ajzTG1qNVqv0C0BMZxu3DzhT9Qe8ffAn9Lrd8mm+s85IJCc275X3EZXlQaBN2NSCaJ1O6iSeSX4n7Qe5IU+KwcXIbzkvcra48hqgiqG8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	b=dl1tp+Txa7jx7g/PRqcWx27+BTnPdeQDvIfYDO+Z6jOf7t7ATFKtzTeJEkF3Ou5/sXhVGGJWjEilwi5QRwA9PxZ4leqqAj30v5HvwqlTQwtInL3ZLUbQAEkngDyE+mqugGYlxuFOZc5ayxSm8cznPCCl3CF0hKRdPb9xzPC8IpE=
Received: by 10.78.193.5 with SMTP id q5mr12621huf.1182908202140;
	Tue, 26 Jun 2007 18:36:42 -0700 (PDT)
Received: by 10.78.197.16 with HTTP; Tue, 26 Jun 2007 18:36:42 -0700 (PDT)
Message-ID: <8c0c43de0706261836j84bdc88q59d166036741e3f5@mail.gmail.com>
Date: Tue, 26 Jun 2007 21:36:42 -0400
From: "Alex Roman" <alex.roman@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
X-detected-kernel: Linux 2.4-2.6 (Google crawlbot)
Subject: CD-ROM booting staus update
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
X-List-Received-Date: Wed, 27 Jun 2007 01:36:46 -0000

Thought I'd write a little status update on this project.

So far I can:
 * identify CD-ROM drives
 * read Eltorito descriptors off the CD
 * parse Eltorito descriptors, and interpret them
 * load bootable images from the CD in memory

Currently, the nag is that ISOLINUX at least uses Eltorito Int 13h
extensions which are not present on the QEMU/Bochs BIOS. And it seems
they may not be available unless booted from the CD on any system.

So, the only option I see at this point is to write a hook to Int 13h
which provides the Eltorito Int 13h extensions. I've looked at the
Smart Boot Manager (http://btmgr.sourceforge.net/) and I saw how they
do this. They actually use the direct ATAPI interface to talk to the
CD-ROM drive.

Their code is GPL licensed, but it is written for NASM, not GAS, and
also it is ~2000 lines of real-mode assembly programming. So, I don't
neccessarily know if it is desirable to port some of their code to GAS
so that we may use it...

Would there be any way to write 16 bit code, for real mode, in C, with
GCC, so that at least part of the Int 13h hook would be a bit more
maintainable? If not, is it acceptable to write that much code in asm?


Thank you!
.. regards!

PS: I know this has been a little slow going, but I have been doing a
lot of learning in the process...

-- 
Alex Roman <alex.roman@gmail.com>


