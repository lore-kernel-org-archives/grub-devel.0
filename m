Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KINhu-0004Ri-OH
	for mharc-grub-devel@gnu.org; Mon, 14 Jul 2008 09:03:10 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KINhs-0004Pk-Ov
	for grub-devel@gnu.org; Mon, 14 Jul 2008 09:03:08 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KINhr-0004Ol-5D
	for grub-devel@gnu.org; Mon, 14 Jul 2008 09:03:07 -0400
Received: from [199.232.76.173] (port=47936 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KINhq-0004Oi-On
	for grub-devel@gnu.org; Mon, 14 Jul 2008 09:03:06 -0400
Received: from c60.cesmail.net ([216.154.195.49]:25858)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1KINhq-0007xC-CQ
	for grub-devel@gnu.org; Mon, 14 Jul 2008 09:03:06 -0400
Received: from unknown (HELO relay.cesmail.net) ([192.168.1.81])
	by c60.cesmail.net with ESMTP; 14 Jul 2008 09:03:05 -0400
Received: from [192.168.0.21] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by relay.cesmail.net (Postfix) with ESMTP id DE3EE4F1869
	for <grub-devel@gnu.org>; Mon, 14 Jul 2008 09:03:04 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain
Date: Mon, 14 Jul 2008 09:03:04 -0400
Message-Id: <1216040584.9995.52.camel@dv>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 (2.22.3.1-1.fc9) 
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Next release?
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
X-List-Received-Date: Mon, 14 Jul 2008 13:03:08 -0000

Hello!

Now that we have lzma compression, we should probably consider making
another release in a week or two.

Before it happens, I'd like to add a configure test for working target
compiler, so that users of pure x86_64 machines are not surprised by a
message that "start" and "_start" are not found.

By the way, that check could be generalized to allow more symbols, such
as "Ltext0" on Cygwin.  It would be great if GRUB 1.97 compiled on
Cygwin out-of-box.  Cygwin lacked some lzo development files, but we
don't need them anymore.

All warnings for i386-pc have been fixed, but perhaps I'll look at other
targets if I have time.  Also, Valgrind finds some memory leaks, that we
may want to fix now.

I hope that once GRUB 1.97 is released, we'll eliminate device.map and
reorganize the build system to make it more flexible.

-- 
Regards,
Pavel Roskin


