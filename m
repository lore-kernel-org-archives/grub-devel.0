Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HvDOD-00050V-Uf
	for mharc-grub-devel@gnu.org; Mon, 04 Jun 2007 10:18:33 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HvDOC-000508-Uo
	for grub-devel@gnu.org; Mon, 04 Jun 2007 10:18:32 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HvDOB-0004zH-BF
	for grub-devel@gnu.org; Mon, 04 Jun 2007 10:18:32 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HvDOA-0004z9-W4
	for grub-devel@gnu.org; Mon, 04 Jun 2007 10:18:31 -0400
Received: from ug-out-1314.google.com ([66.249.92.168])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <alex.roman@gmail.com>) id 1HvDOA-0007Y3-G6
	for grub-devel@gnu.org; Mon, 04 Jun 2007 10:18:30 -0400
Received: by ug-out-1314.google.com with SMTP id 34so873543ugf
	for <grub-devel@gnu.org>; Mon, 04 Jun 2007 07:18:29 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	b=V+s/9kXVT5bTswsfYVOCtyE9wQ7BX8nHYo3VYxGFz2YX+MJWwNOwO7E3XBNy1lVUCmhjudMLpLKzvhq86yMFXqx4qXB+f1+b0iR+Msx7AWmyVFIX7OJ0P4v8alTSSCY5NevtK/W6WANA6aNJ8dLvWQ0vTDMzDumsy5EvIarbu54=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	b=oWqKigtQ08Isk55rOQA5mBEqS9BX0Fvmw4UX4UlehkUc12ZzFydKsFg9gMUm6QnKseNnGepvn+bdBNayCgpVh/vshLSJADoY71LM7iDPmcJzfICpRLlz96qSWiY43x3P3t9jBA8ltoqla3/4febV9whh4e1rLrEUVdUC1T+IkUs=
Received: by 10.78.131.8 with SMTP id e8mr2014845hud.1180966708738;
	Mon, 04 Jun 2007 07:18:28 -0700 (PDT)
Received: by 10.78.197.16 with HTTP; Mon, 4 Jun 2007 07:18:28 -0700 (PDT)
Message-ID: <8c0c43de0706040718t7460865am1d0cdf44fe001ae@mail.gmail.com>
Date: Mon, 4 Jun 2007 10:18:28 -0400
From: "Alex Roman" <alex.roman@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
X-detected-kernel: Linux 2.4-2.6 (Google crawlbot)
Subject: GSoC: CD-ROM booting options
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
X-List-Received-Date: Mon, 04 Jun 2007 14:18:33 -0000

Hello,

Last week I started working on my GSoC project for GRUB2: CD-ROM boot
support. I wanted to make sure I understand what we want to support in
GRUB2.

Do we want to be able to boot the computer from GRUB2 installed on a
medium (whatever it may be), then be able to boot from a CD  (in
whatever mode - emulation or no emulation)?

Do we also want to be able to boot the computer through the BIOS from
a CD on which GRUB2 was installed and continue booting from the CD
(like GRUB legacy does)?

Do we want to support both?

Personally, I think both are important to support, but I want to see
what the majority of developers and users think we should support.


Thanks in advance!

-- 
Alex Roman <alex.roman@gmail.com>


