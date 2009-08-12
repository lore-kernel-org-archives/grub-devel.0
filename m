Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mb9P3-0004uC-QW
	for mharc-grub-devel@gnu.org; Wed, 12 Aug 2009 04:41:49 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mb9P1-0004sM-JG
	for grub-devel@gnu.org; Wed, 12 Aug 2009 04:41:47 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mb9Ow-0004pV-F5
	for grub-devel@gnu.org; Wed, 12 Aug 2009 04:41:46 -0400
Received: from [199.232.76.173] (port=59624 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mb9Ow-0004pQ-Bh
	for grub-devel@gnu.org; Wed, 12 Aug 2009 04:41:42 -0400
Received: from smarthost02.mail.zen.net.uk ([212.23.3.141]:59695)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <cjwatson@ubuntu.com>) id 1Mb9Ov-0001jO-Ud
	for grub-devel@gnu.org; Wed, 12 Aug 2009 04:41:42 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost02.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1Mb9Ox-0002dY-3c
	for grub-devel@gnu.org; Wed, 12 Aug 2009 08:41:43 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1Mb9Ou-0002Os-00; Wed, 12 Aug 2009 09:41:40 +0100
Date: Wed, 12 Aug 2009 09:41:39 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090812084139.GU11691@riva.ucam.org>
References: <20090810161040.GA16306@thorin>
	<d7ead6de0908101010s701d4758va3dccca2f7f6bf5f@mail.gmail.com>
	<20090812004334.GD8561@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20090812004334.GD8561@thorin>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost02-IP: [82.69.40.219]
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: RFC: 1.97 roadmap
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
X-List-Received-Date: Wed, 12 Aug 2009 08:41:48 -0000

On Wed, Aug 12, 2009 at 02:43:34AM +0200, Robert Millan wrote:
> On Mon, Aug 10, 2009 at 07:10:12PM +0200, Vladimir 'phcoder' Serbinenko wrote:
> > What about savedefault? Which savedefault way you prefer?
> 
> I think it would be good to have.  But I haven't followed on the savedefault
> discussion, I just know it would build upon the existing envfile support.

I thought Vladimir's general approach in
http://lists.gnu.org/archive/html/grub-devel/2009-06/msg00002.html was
just fine (nice and simple, no fancy event handling, builds on existing
facilities), although I agree with the suggestions from Robert/Pavel
that the save step should be a single command/function.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]


