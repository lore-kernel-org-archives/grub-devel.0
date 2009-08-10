Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MabIn-0003Vi-KA
	for mharc-grub-devel@gnu.org; Mon, 10 Aug 2009 16:17:05 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MabIl-0003U6-79
	for grub-devel@gnu.org; Mon, 10 Aug 2009 16:17:03 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MabIg-0003T6-GI
	for grub-devel@gnu.org; Mon, 10 Aug 2009 16:17:02 -0400
Received: from [199.232.76.173] (port=54116 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MabIg-0003T3-8m
	for grub-devel@gnu.org; Mon, 10 Aug 2009 16:16:58 -0400
Received: from smarthost01.mail.zen.net.uk ([212.23.3.140]:39571)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <cjwatson@ubuntu.com>) id 1MabIf-0004QY-T1
	for grub-devel@gnu.org; Mon, 10 Aug 2009 16:16:58 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost01.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1MabIe-00082Y-OJ
	for grub-devel@gnu.org; Mon, 10 Aug 2009 20:16:56 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1MabIe-0006Gc-00; Mon, 10 Aug 2009 21:16:56 +0100
Date: Mon, 10 Aug 2009 21:16:55 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090810201655.GG11691@riva.ucam.org>
References: <20090810110102.GP11691@riva.ucam.org>
	<d7ead6de0908100505w2e3f38b9o151db8fbc0c5870d@mail.gmail.com>
	<20090810152725.GC11134@thorin>
	<20090810161841.GB11691@riva.ucam.org>
	<d7ead6de0908101301y67a36190r9f826f6abfe6d40f@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d7ead6de0908101301y67a36190r9f826f6abfe6d40f@mail.gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost01-IP: [82.69.40.219]
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Improve handling of "keep" in gfxpayload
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
X-List-Received-Date: Mon, 10 Aug 2009 20:17:03 -0000

On Mon, Aug 10, 2009 at 10:01:06PM +0200, Vladimir 'phcoder' Serbinenko wrote:
> If these numbers are still needed it needs to be uniform between
> gfxpayload=1024x768 or gfxpayload=keep + gfxmode=1024x768. Derive the
> number from video mode information if you really need it

I couldn't find terribly clear documentation of "keep". Isn't the point
that if you say "keep" then the mode is carried over to the booted
kernel, and if you don't then it isn't? If my understanding is correct
then that would mean that there's no point setting up vid_mode to match
gfxpayload unless "keep" is given.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]


