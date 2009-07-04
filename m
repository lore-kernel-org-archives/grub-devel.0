Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MNBa1-00074E-MR
	for mharc-grub-devel@gnu.org; Sat, 04 Jul 2009 16:11:25 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MNBZz-00070P-Mi
	for grub-devel@gnu.org; Sat, 04 Jul 2009 16:11:23 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MNBZv-0006xp-0Q
	for grub-devel@gnu.org; Sat, 04 Jul 2009 16:11:23 -0400
Received: from [199.232.76.173] (port=56152 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MNBZu-0006xm-U5
	for grub-devel@gnu.org; Sat, 04 Jul 2009 16:11:18 -0400
Received: from mx20.gnu.org ([199.232.41.8]:16250)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MNBZu-0006W3-Fz
	for grub-devel@gnu.org; Sat, 04 Jul 2009 16:11:18 -0400
Received: from aybabtu.com ([69.60.117.155])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <rmh@aybabtu.com>) id 1MNBZu-0002AA-1W
	for grub-devel@gnu.org; Sat, 04 Jul 2009 16:11:18 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MNAVg-00068T-Pt
	for grub-devel@gnu.org; Sat, 04 Jul 2009 21:02:53 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MNBZl-0006id-QU
	for grub-devel@gnu.org; Sat, 04 Jul 2009 22:11:09 +0200
Date: Sat, 4 Jul 2009 22:11:09 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090704201109.GC27480@thorin>
References: <20090629131902.GA11839@thorin> <1246461295.15757.4.camel@mj>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1246461295.15757.4.camel@mj>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Detected-Operating-System: by mx20.gnu.org: GNU/Linux 2.6 (newer, 1)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: [PATCH] get rid of util/$(target_cpu)/$(platform)/misc.c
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
X-List-Received-Date: Sat, 04 Jul 2009 20:11:23 -0000

On Wed, Jul 01, 2009 at 11:14:55AM -0400, Pavel Roskin wrote:
> On Mon, 2009-06-29 at 15:19 +0200, Robert Millan wrote:
> > This patch gets rid of util/$(target_cpu)/$(platform)/misc.c by integrating
> > them into util/misc.c.
> > 
> > It paves the way for unification of grub-emu.
> 
> The patch breaks compilation of any utilities other than grub-emu due to
> undefined main_env :-(

I can't reproduce this.  In which port did you find it?

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


