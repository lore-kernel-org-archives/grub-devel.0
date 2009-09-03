Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MjDbJ-000123-DV
	for mharc-grub-devel@gnu.org; Thu, 03 Sep 2009 10:47:49 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MjDbI-0000zx-1Z
	for grub-devel@gnu.org; Thu, 03 Sep 2009 10:47:48 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MjDbD-0000sC-Gw
	for grub-devel@gnu.org; Thu, 03 Sep 2009 10:47:47 -0400
Received: from [199.232.76.173] (port=47611 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MjDbC-0000rl-Qp
	for grub-devel@gnu.org; Thu, 03 Sep 2009 10:47:42 -0400
Received: from mx20.gnu.org ([199.232.41.8]:38608)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MjDbC-0001t5-Fj
	for grub-devel@gnu.org; Thu, 03 Sep 2009 10:47:42 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8] helo=aybabtu.com)
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <rmh@aybabtu.com>) id 1MjDbB-0000Xc-TZ
	for grub-devel@gnu.org; Thu, 03 Sep 2009 10:47:42 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MjDbB-0005AT-7X
	for grub-devel@gnu.org; Thu, 03 Sep 2009 16:47:41 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MjDbA-0004f2-LP
	for grub-devel@gnu.org; Thu, 03 Sep 2009 16:47:40 +0200
Date: Thu, 3 Sep 2009 16:47:40 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090903144740.GJ6656@thorin>
References: <20090903102204.GU13423@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20090903102204.GU13423@riva.ucam.org>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Detected-Operating-System: by mx20.gnu.org: GNU/Linux 2.6 (newer, 3)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: [PATCH] Build with -fno-dwarf2-cfi-asm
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
X-List-Received-Date: Thu, 03 Sep 2009 14:47:48 -0000

On Thu, Sep 03, 2009 at 11:22:04AM +0100, Colin Watson wrote:
> I'd like to commit this for 1.97; it's important for users of recent
> distributions that use GCC 4.4 by default (which is the current release
> series of GCC). Otherwise, the core is too big to embed when using LVM
> and RAID (https://bugs.launchpad.net/ubuntu/+source/grub2/+bug/423412).
> Any objections?

Very nice that you found this.  I consider it a bug, and I agree it should
be fixed in 1.97.

But shouldn't this be handled by `strip' instead?  IIRC we already do it
this way for other unwanted sections.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


