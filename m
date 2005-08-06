Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1E1RA5-0003Et-Q0
	for mharc-grub-devel@gnu.org; Sat, 06 Aug 2005 12:04:37 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1E1RA4-0003Dl-0K
	for grub-devel@gnu.org; Sat, 06 Aug 2005 12:04:36 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1E1RA2-0003Ci-B7
	for grub-devel@gnu.org; Sat, 06 Aug 2005 12:04:35 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1E1RA2-0003Cd-8O
	for grub-devel@gnu.org; Sat, 06 Aug 2005 12:04:34 -0400
Received: from [212.43.237.68] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1E1RJv-0006Py-Eu
	for grub-devel@gnu.org; Sat, 06 Aug 2005 12:14:47 -0400
Received: from ASSP-nospam (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id AE1FCFF96FCB
	for <grub-devel@gnu.org>; Sat,  6 Aug 2005 18:01:04 +0200 (CEST)
Received: from 127.0.0.1 ([127.0.0.1] helo=ip6-localhost) by ASSP-nospam ;
	6 Aug 05 16:01:04 -0000
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sat, 6 Aug 2005 18:00:16 +0200
User-Agent: KMail/1.7.2
MIME-Version: 1.0
Content-Type: text/plain;
  charset="us-ascii"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200508061800.16492.okuji@enbug.org>
Subject: console.h is not generic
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
X-List-Received-Date: Sat, 06 Aug 2005 16:04:36 -0000

I reverted some changes made by Hollis a few days ago. His changes broke the 
build process of GRUB on i386-pc, and some of them were not good.

You may not put console.h in include/grub, because this file is arch-specific. 
Basically, this file is used to share some information in i386-pc-specific 
terminals, including assembly source code. This file also includes key codes, 
and they may not always be the same on all architectures.

Probably my changes break compilation on powerpc. Feel free to fix it. All you 
need to do is to make a console.h specific to powerpc. From now on, please do 
not remove headers from i386-pc blindly. If you want to do it, first ask me.

This is quoted from the ChangeLog:

	* include/grub/i386/pc/console.h: Move to include/grub/console.h.
	Remove unused prototypes.  All users updated.

Please describe what prototypes you removed. You cannot just say "unused 
prototypes", because it is not specific. And, in reality, they are used. You 
must check all the source code before judging that something is unused.

Okuji


