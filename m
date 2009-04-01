Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lp08v-0007Yx-Ir
	for mharc-grub-devel@gnu.org; Wed, 01 Apr 2009 09:06:10 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lp08s-0007WD-Fj
	for grub-devel@gnu.org; Wed, 01 Apr 2009 09:06:06 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lp08n-0007UI-RZ
	for grub-devel@gnu.org; Wed, 01 Apr 2009 09:06:05 -0400
Received: from [199.232.76.173] (port=42996 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lp08n-0007U7-4G
	for grub-devel@gnu.org; Wed, 01 Apr 2009 09:06:01 -0400
Received: from aybabtu.com ([69.60.117.155]:49385)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Lp08m-0001On-NB
	for grub-devel@gnu.org; Wed, 01 Apr 2009 09:06:00 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1LozyV-0006nB-Oh
	for grub-devel@gnu.org; Wed, 01 Apr 2009 14:55:24 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1Lp08j-0007K0-Nh
	for grub-devel@gnu.org; Wed, 01 Apr 2009 15:05:57 +0200
Date: Wed, 1 Apr 2009 15:05:57 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090401130557.GC27958@thorin>
References: <20090329023129.GA17926@thorin>
	<200903291739.36753.okuji@enbug.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <200903291739.36753.okuji@enbug.org>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] GRUB_GFXMODE_LINUX user variable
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
X-List-Received-Date: Wed, 01 Apr 2009 13:06:06 -0000

On Sun, Mar 29, 2009 at 05:39:36PM +0900, Yoshinori K. Okuji wrote:
> On Sunday 29 March 2009 11:31:29 Robert Millan wrote:
> > This patch adds GRUB_GFXMODE_LINUX user variable to make it easy for
> > users to set graphical mode before booting Linux.
> 
> Is this really Linux-specific? It look somehow coincidental to me that this is 
> used only for Linux. If other operating systems, such as FreeBSD, support 
> that way of switching a video mode, I think you would want to reuse the same 
> variable.

Agreed.  Also, perhaps we should define an env variable like gfxmode, so that
loaders can switch mode themselves and "terminal_output gfxterm" doesn't have
to be used.

I like the terms "payload" and "loadee" because they don't imply what we're
loading is a kernel (Linux) or a standalone OS (invaders/memtest86).  How
about using "gfxmode_payload=WIDTHxHEIGHT[xDEPTH]" ?

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


