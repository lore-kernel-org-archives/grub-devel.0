Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mfcxi-0007L9-Dv
	for mharc-grub-devel@gnu.org; Mon, 24 Aug 2009 13:04:06 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mfcxh-0007L0-0T
	for grub-devel@gnu.org; Mon, 24 Aug 2009 13:04:05 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mfcxb-0007KV-Ot
	for grub-devel@gnu.org; Mon, 24 Aug 2009 13:04:03 -0400
Received: from [199.232.76.173] (port=54997 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mfcxb-0007KO-Ka
	for grub-devel@gnu.org; Mon, 24 Aug 2009 13:03:59 -0400
Received: from smarthost02.mail.zen.net.uk ([212.23.3.141]:44776)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <cjwatson@ubuntu.com>) id 1Mfcxb-0006ae-1p
	for grub-devel@gnu.org; Mon, 24 Aug 2009 13:03:59 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost02.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1Mfcxa-0006Qg-3y
	for grub-devel@gnu.org; Mon, 24 Aug 2009 17:03:58 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1MfcxZ-00086Q-00; Mon, 24 Aug 2009 18:03:57 +0100
Date: Mon, 24 Aug 2009 18:03:57 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Message-ID: <20090824170356.GA31135@riva.ucam.org>
References: <20090812153520.GA11691@riva.ucam.org>
	<d7ead6de0908120910u3b68dd76l39bf17a973b71d79@mail.gmail.com>
	<20090812221431.GD11691@riva.ucam.org>
	<d7ead6de0908231546t75088e82v7d15df0feabf8705@mail.gmail.com>
	<20090824092406.GE11691@riva.ucam.org>
	<20090824122352.GB18956@thorin>
	<20090824132705.GG11691@riva.ucam.org>
	<20090824142800.GA21147@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20090824142800.GA21147@thorin>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost02-IP: [82.69.40.219]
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
X-List-Received-Date: Mon, 24 Aug 2009 17:04:05 -0000

On Mon, Aug 24, 2009 at 04:28:00PM +0200, Robert Millan wrote:
> On Mon, Aug 24, 2009 at 02:27:07PM +0100, Colin Watson wrote:
> > Perhaps we can apply the following patch first, then? I was following
> > existing style, so the other code should be updated too.
> 
> Ah, sorry I didn't know that.  But thanks for fixing anyway :-)
> 
> Please go ahead (I assume you've tested it, at least with QEMU's USB
> keyboard).

Committed this cleanup patch.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]


