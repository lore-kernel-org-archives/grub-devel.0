Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1I6vnb-0003Xa-Mm
	for mharc-grub-devel@gnu.org; Fri, 06 Jul 2007 17:57:11 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1I6vnZ-0003XN-J2
	for grub-devel@gnu.org; Fri, 06 Jul 2007 17:57:09 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1I6vnY-0003Wq-0y
	for grub-devel@gnu.org; Fri, 06 Jul 2007 17:57:08 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1I6vnX-0003Wh-Oy
	for grub-devel@gnu.org; Fri, 06 Jul 2007 17:57:07 -0400
Received: from ik-out-1112.google.com ([66.249.90.178])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <alex.roman@gmail.com>) id 1I6vnX-0005t7-3d
	for grub-devel@gnu.org; Fri, 06 Jul 2007 17:57:07 -0400
Received: by ik-out-1112.google.com with SMTP id c29so452781ika
	for <grub-devel@gnu.org>; Fri, 06 Jul 2007 14:57:05 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	b=qKtIPPrAcOWi9sthl/4w2QoG9MvDb7GB5AKxGREgeij0Zwfp6OaS8rzuElBzo/P5/DygnZuI2eWGfR63bx5GOAUmy5KX3N8oKVHhF455r0A4RRKCMY/D7bhXX7pVM4GqKZHXh2mNdvm3H3iabkaSH8YMgpf7YqDA5S3n2bjzLLE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	b=ZElFAr1CYhy+xsjqPl+rZHNF150Wk6KdfNWOozK1szgZ3h6rTnu+sgqLIqS46ovZcgfHvXlWOEaeZX0KNm557N/ungdbr6H8qnd4z3FAiaQfT20K++tgGDg3jYNVlK8iy65Z8egfmoRWaKMYyqe1LyJEohHDeQpglkVfUhjh9rE=
Received: by 10.78.159.7 with SMTP id h7mr572709hue.1183759025686;
	Fri, 06 Jul 2007 14:57:05 -0700 (PDT)
Received: by 10.78.197.16 with HTTP; Fri, 6 Jul 2007 14:57:05 -0700 (PDT)
Message-ID: <8c0c43de0707061457g5da7175cjf7720722f0547cd0@mail.gmail.com>
Date: Fri, 6 Jul 2007 17:57:05 -0400
From: "Alex Roman" <alex.roman@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
X-detected-kernel: Linux 2.6 (newer, 2)
Subject: Timed wait/sleep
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
X-List-Received-Date: Fri, 06 Jul 2007 21:57:10 -0000

Hello,

Is there any mechanism to wait/sleep for a specified time in GRUB?

The reason I need something like this is that, for the ATA driver I am
working on, I need to be able to wait for a memory mapped register to
change, but I don't want to wait indefinitely. I'd like to be able to
have some sort of loop that will read the register, say, 10 times,
with 10 ms pause in between the reads...

I've searched for this and wasn't able to find anything in the source code...

If there isn't one, what would be the best way to implement something
like this? Perhaps using the RTC, or straight loops? Would there be
any use, besides my driver, in developing an RTC interface?


Thanks!

-- 
Alex Roman <alex.roman@gmail.com>


