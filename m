Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KMXJW-0000Vc-IX
	for mharc-grub-devel@gnu.org; Fri, 25 Jul 2008 20:07:10 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KMXJU-0000UK-G3
	for grub-devel@gnu.org; Fri, 25 Jul 2008 20:07:08 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KMXJS-0000SQ-AH
	for grub-devel@gnu.org; Fri, 25 Jul 2008 20:07:08 -0400
Received: from [199.232.76.173] (port=33237 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KMXJS-0000SF-1B
	for grub-devel@gnu.org; Fri, 25 Jul 2008 20:07:06 -0400
Received: from aybabtu.com ([69.60.117.155]:54713)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KMXJR-0002Lc-Nc
	for grub-devel@gnu.org; Fri, 25 Jul 2008 20:07:05 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>)
	id 1KMXDE-0005vt-FF; Sat, 26 Jul 2008 02:00:40 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>)
	id 1KMXIY-0007c8-63; Sat, 26 Jul 2008 02:06:10 +0200
Date: Sat, 26 Jul 2008 02:06:10 +0200
From: Robert Millan <rmh@aybabtu.com>
To: Chris Knadle <Chris.Knadle@coredump.us>
Message-ID: <20080726000610.GA29219@thorin>
References: <0DFB020F860A4320BA3DE2814B0CE305@fz>
	<200807220210.20507.Chris.Knadle@coredump.us>
	<20080725201516.GA17686@thorin>
	<200807251936.25684.Chris.Knadle@coredump.us>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <200807251936.25684.Chris.Knadle@coredump.us>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: 475718@bugs.debian.org, grub-devel@gnu.org,
	Felix Zielcke <fzielcke@z-51.de>
Subject: Re: Bug#475718: Bug #475718 grub gets confused by hybrid apple/pc
	partmap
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
X-List-Received-Date: Sat, 26 Jul 2008 00:07:08 -0000

On Fri, Jul 25, 2008 at 07:36:25PM -0400, Chris Knadle wrote:
> 
>    If you ask me, I think this unfortunately looks like a complex detection 
> problem -- which I think is eventually going to start with a *successful* 
> detection of the Apple partition (because Apple + PC partitions can 
> co-exist), followed by somehow *rejecting* that based on not finding any 
> Apple HFS+ partitions (avoiding scanning partition 0), re-detecting partmaps 
> (avoiding the failed Apple detection), and then going from there.  :-/  I've 
> been thinking about that problem.  No matter how I look at this issue, it's 
> messy.

It can't be so complicated;  your layout is properly detected on Linux, isn't
it?

Maybe we just need to give preference to MSDOS partitions.

Btw, adding grub-devel to CC.  Let's try to have discussions in upstream list..

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What good is a phone call… if you are unable to speak?
(as seen on /.)


