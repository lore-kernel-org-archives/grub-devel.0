Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EVvDs-0004hD-Mr
	for mharc-grub-devel@gnu.org; Sat, 29 Oct 2005 14:14:32 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EVvDr-0004h3-Ih
	for grub-devel@gnu.org; Sat, 29 Oct 2005 14:14:31 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EVvDm-0004gZ-TT
	for Grub-devel@gnu.org; Sat, 29 Oct 2005 14:14:30 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EVvDm-0004gW-R9
	for Grub-devel@gnu.org; Sat, 29 Oct 2005 14:14:26 -0400
Received: from [206.190.49.39] (helo=web53009.mail.yahoo.com)
	by monty-python.gnu.org with smtp (Exim 4.34) id 1EVvDm-0005Da-Mr
	for Grub-devel@gnu.org; Sat, 29 Oct 2005 14:14:26 -0400
Received: (qmail 49191 invoked by uid 60001); 29 Oct 2005 18:14:25 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=Message-ID:Received:Date:From:Reply-To:Subject:To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	b=sryhPtKtrroXfJoWxaRqJ6FVxmcS86tEWqMpY21iqHHHC+0IbpgPuZ1SpmyiYDx8UD+WXNIdpDm4m6Hn15rKaY8IPJqBMlgAC3fpbCibwsx65nUHBFKCE4jm4pEcqXkUziNjYPGwNi8EFYIFjS/XAkaRrUY6FQv2cHBUxdRBGgI=
	; 
Message-ID: <20051029181425.49189.qmail@web53009.mail.yahoo.com>
Received: from [217.132.230.135] by web53009.mail.yahoo.com via HTTP;
	Sat, 29 Oct 2005 11:14:25 PDT
Date: Sat, 29 Oct 2005 11:14:25 -0700 (PDT)
From: E Leibovich <leiboviche@yahoo.com>
To: Grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: 8bit
Cc: 
Subject: grub's "Hacker's guide"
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
X-List-Received-Date: Sat, 29 Oct 2005 18:14:32 -0000

I downloaded grub's source and tried to begin
"hacking" around. I couldn't find my hands and legs.
Is there some  guide for the beginner helping a
beginner "hacker" to alter grub a bit. If there isn't
can you please answer my few small questions?
(1) Is grub written in C or Asm? If so what's the
procedure of booting - stuck some Asm code in the MBR
to load a C bootstrap and run the real grub code?
(2) What's the general flow of action (system starts
with file1.c which uses file2.c, and finally moves to
end.c)
(3) Which version should I look at, is grub2 usable by
now? Is it simpler, or more documented?

Except is booting a system X times and then booting
the other system possible in grub2?

Thanks


		
__________________________________ 
Yahoo! FareChase: Search multiple travel sites in one click.
http://farechase.yahoo.com


