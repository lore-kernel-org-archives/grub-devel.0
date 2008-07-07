Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KFqsG-0004OI-1N
	for mharc-grub-devel@gnu.org; Mon, 07 Jul 2008 09:35:24 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KFqsD-0004Ns-Gm
	for grub-devel@gnu.org; Mon, 07 Jul 2008 09:35:21 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KFqsB-0004Ng-3R
	for grub-devel@gnu.org; Mon, 07 Jul 2008 09:35:20 -0400
Received: from [199.232.76.173] (port=60404 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KFqsA-0004Nd-Uo
	for grub-devel@gnu.org; Mon, 07 Jul 2008 09:35:18 -0400
Received: from c60.cesmail.net ([216.154.195.49]:50153)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1KFqsA-000636-F9
	for grub-devel@gnu.org; Mon, 07 Jul 2008 09:35:18 -0400
Received: from unknown (HELO relay.cesmail.net) ([192.168.1.81])
	by c60.cesmail.net with ESMTP; 07 Jul 2008 09:35:13 -0400
Received: from [192.168.0.21] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by relay.cesmail.net (Postfix) with ESMTP id 9B33C618F22
	for <grub-devel@gnu.org>; Mon,  7 Jul 2008 09:35:13 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <cad70e530807061255l60598bd1q7ff00bcd51603952@mail.gmail.com>
References: <cad70e530807061255l60598bd1q7ff00bcd51603952@mail.gmail.com>
Content-Type: text/plain
Date: Mon, 07 Jul 2008 09:35:11 -0400
Message-Id: <1215437711.13229.46.camel@dv>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.2 (2.22.2-2.fc9) 
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Idea: Single-time setting change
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
X-List-Received-Date: Mon, 07 Jul 2008 13:35:22 -0000

On Sun, 2008-07-06 at 19:55 +0000, Jago Pearce wrote:
> Simply add an option to so that the
> default boot can be changed to something, but then changes back to it\'s
> original setting after that boot.
> 
> This way I can create an option of
> `Reboot into Windows`, walk away for a coffee and find it sitting in Windows or
> other o/s ready for me.
> 
> Unless perhaps there is already a way to do this?

It's a good idea, but there are some corner cases and details to be
worked out.

The most flexible approach would be to allow the user to select both the
default and the entry for the next boot, both at the boot time and from
the host OS.  At the boot time, we should strive to make it possible
entirely from the menu.  Yet we want the manually selected entry to be
remembered as default if no default was designated.  And we should try
to implement the fallback functionality from GRUB1.

It looks like we need 3 variables to be recognized:

nextdefault - default at the next boot.  Must be unset at the next boot.
default - the default entry unless nextdefault is set.
fallback - the entry to use if both nextdefault and default fail.

We need a key in the menu to set the default (and possibly to set
nextdefault and fallback).  The menu should export default and selection
to the GRUB scripts.  I think the "savedefault" command should do the
right thing without any options.  Or it should be coded in the GRUB
script.  Or it should be implicit (less desirable).

-- 
Regards,
Pavel Roskin


