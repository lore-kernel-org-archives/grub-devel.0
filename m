Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1D4RWz-0001hG-5k
	for mharc-grub-devel@gnu.org; Thu, 24 Feb 2005 17:32:25 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1D4RWw-0001gY-Rn
	for grub-devel@gnu.org; Thu, 24 Feb 2005 17:32:22 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1D4RWu-0001fp-Tq
	for grub-devel@gnu.org; Thu, 24 Feb 2005 17:32:22 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1D4RSe-00008z-In
	for grub-devel@gnu.org; Thu, 24 Feb 2005 17:27:56 -0500
Received: from [212.43.237.68] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1D4Qq7-0006vC-SL
	for grub-devel@gnu.org; Thu, 24 Feb 2005 16:48:08 -0500
Received: from ASSP-nospam (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 5A8FBFEBD83E
	for <grub-devel@gnu.org>; Thu, 24 Feb 2005 22:48:07 +0100 (CET)
Received: from 127.0.0.1 ([127.0.0.1] helo=localhost) by ASSP-nospam ;
	24 Feb 05 21:48:07 -0000
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Thu, 24 Feb 2005 22:49:35 +0100
User-Agent: KMail/1.7.1
References: <1109277485.1907.2.camel@localhost.localdomain>
In-Reply-To: <1109277485.1907.2.camel@localhost.localdomain>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-2022-jp"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200502242249.35360.okuji@enbug.org>
Subject: Re: [PATCH] Check for ncurses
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
X-List-Received-Date: Thu, 24 Feb 2005 22:32:23 -0000

Hi Pavel! I'm very happy to hear from you again.

On Thursday 24 February 2005 21:38, Pavel Roskin wrote:
> The CVS version of GRUB 2 doesn't compile without ncurses, but it
> doesn't check for ncurses in configure.  The patch adds checks for
> headers and library.

Thank you. Can you commit it?

Okuji


