Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JKV45-0005Jb-4j
	for mharc-grub-devel@gnu.org; Thu, 31 Jan 2008 03:46:33 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JKV43-0005JI-Lc
	for grub-devel@gnu.org; Thu, 31 Jan 2008 03:46:31 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JKV42-0005Is-5Y
	for grub-devel@gnu.org; Thu, 31 Jan 2008 03:46:31 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JKV42-0005Ip-0X
	for grub-devel@gnu.org; Thu, 31 Jan 2008 03:46:30 -0500
Received: from smtp8-g19.free.fr ([212.27.42.65])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fpiat@bigfoot.com>) id 1JKV41-0004hV-PR
	for grub-devel@gnu.org; Thu, 31 Jan 2008 03:46:29 -0500
Received: from smtp8-g19.free.fr (localhost [127.0.0.1])
	by smtp8-g19.free.fr (Postfix) with ESMTP id D7D7C17F532
	for <grub-devel@gnu.org>; Thu, 31 Jan 2008 09:46:28 +0100 (CET)
Received: from [192.168.0.20] (klabs.be [82.224.65.140])
	by smtp8-g19.free.fr (Postfix) with ESMTP id 7275417F58C
	for <grub-devel@gnu.org>; Thu, 31 Jan 2008 09:46:28 +0100 (CET)
From: Franklin PIAT <fpiat@bigfoot.com>
To: GRUB Dev Mailing List <grub-devel@gnu.org>
Content-Type: text/plain
Date: Thu, 31 Jan 2008 09:46:28 +0100
Message-Id: <1201769188.10303.21.camel@solid.paris.klabs.be>
Mime-Version: 1.0
X-Mailer: Evolution 2.12.3 
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Docs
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
X-List-Received-Date: Thu, 31 Jan 2008 08:46:32 -0000

Hello,

After some thoughts, I'll release the documentation[1] I wrote, with
copyright assignments to FSF, Dual licensed under GPL+GFDL.

I wish I could have left it on a Wiki, then do docbook/xml export, then
converting it to info+manpages...

* But I guess it won't be possible if we need copyright assignments 
  from contributors (although I think it might be possible to make some 
  group based ACLs in Moinmoin wiki).

* What do you think about maintaining the documentation in docbook 
  then converting it to texinfo ? Would it fit FSF Coding style ?

  I've had a deeper look at Texinfo : The specification are larger
  that html (i don't have the time to learn it)... And I haven't 
  fount authoring tool, etc...

Could you have a look at my work in the "manpages" section of :
 http://wiki.debian.org/Grub/Grub2
The grub.cfg page still needs quite some work, the other one are
almost ok (one final review from me, one from you, and one from
debian-i18n team to remove Franglish and other errors ).
Your comments are welcome !

Franklin





