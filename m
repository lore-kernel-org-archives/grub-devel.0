Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1P0NDR-0000Bu-7I
	for mharc-grub-devel@gnu.org; Mon, 27 Sep 2010 19:34:37 -0400
Received: from [140.186.70.92] (port=51133 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1P0NDO-0000Bo-HP
	for grub-devel@gnu.org; Mon, 27 Sep 2010 19:34:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1P0NDN-0000aF-Q1
	for grub-devel@gnu.org; Mon, 27 Sep 2010 19:34:34 -0400
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:58665)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1P0NDN-0000aA-N9
	for grub-devel@gnu.org; Mon, 27 Sep 2010 19:34:33 -0400
Received: from caffeine.csclub.uwaterloo.ca (localhost [127.0.0.1])
	by caffeine.csclub.uwaterloo.ca (Postfix) with ESMTP id 2C73D122F0;
	Mon, 27 Sep 2010 19:34:31 -0400 (EDT)
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 1FC3C1237C; Mon, 27 Sep 2010 19:34:31 -0400 (EDT)
Date: Mon, 27 Sep 2010 19:34:31 -0400
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100927233431.GO8579@caffeine.csclub.uwaterloo.ca>
References: <4C9E5AA3.4030109@gmail.com> <4CA0B3F4.9090607@cfl.rr.com>
	<20100927161222.GM21862@riva.ucam.org>
	<4CA1083F.4020301@cfl.rr.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4CA1083F.4020301@cfl.rr.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
X-Virus-Scanned: ClamAV using ClamSMTP
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: Colin Watson <cjwatson@ubuntu.com>
Subject: Re: [RFT] Reed-Solomon
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 27 Sep 2010 23:34:36 -0000

On Mon, Sep 27, 2010 at 05:10:23PM -0400, Phillip Susi wrote:
> On 9/27/2010 12:12 PM, Colin Watson wrote:
> >> So you are adding bit error detection and correction to the boot loader?
> >>  You realize that the hard disk already does reed-solomon right?  So a
> >> second layer of it doesn't seem to have much point.
> > 
> > You're missing context.
> 
> Apparently.  Fill me in?

FlexNet and similar like to write to track 0 sectors (outside partitioned
space) to store license info.  This clobbers part of grub potentially.
So to make grub more tolerant of such misbehaviour, the idea suggested
was to add error correction to grub so it can survive attacks on its code
(and even potential disk errors).

-- 
Len Sorensen

