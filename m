Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MfYB9-0002zX-P3
	for mharc-grub-devel@gnu.org; Mon, 24 Aug 2009 07:57:39 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MfYB7-0002wl-PF
	for grub-devel@gnu.org; Mon, 24 Aug 2009 07:57:37 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MfYB4-0002qo-4r
	for grub-devel@gnu.org; Mon, 24 Aug 2009 07:57:37 -0400
Received: from [199.232.76.173] (port=52670 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MfYB3-0002qO-4b
	for grub-devel@gnu.org; Mon, 24 Aug 2009 07:57:33 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:36842 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MfYB2-0007Bl-El
	for grub-devel@gnu.org; Mon, 24 Aug 2009 07:57:32 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MfYAx-0003EE-1C
	for grub-devel@gnu.org; Mon, 24 Aug 2009 13:57:27 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MfYAw-0004vz-FM
	for grub-devel@gnu.org; Mon, 24 Aug 2009 13:57:26 +0200
Date: Mon, 24 Aug 2009 13:57:26 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090824115726.GA18956@thorin>
References: <20090812153520.GA11691@riva.ucam.org>
	<20090823222745.GA25665@thorin>
	<20090824091109.GC11691@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20090824091109.GC11691@riva.ucam.org>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Detect key modifier status in 'sleep --interruptible'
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
X-List-Received-Date: Mon, 24 Aug 2009 11:57:38 -0000

On Mon, Aug 24, 2009 at 10:11:10AM +0100, Colin Watson wrote:
> > But in at_keyboard it's definitely possible (check how we handle e.g. CTRL
> > or SHIFT keys).
> 
> No, that code only spots make scan codes arriving after GRUB's terminal
> starts up. AFAICS it has no way to tell whether e.g. Shift was held down
> already when GRUB started

Ah, you're right on this..

> (except through the vagaries of key repeat),

..but on this too.  Why not check for key repeat?  The controller generates
them for all keys AFAIK.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


