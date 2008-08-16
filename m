Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KULkW-0004kZ-Tn
	for mharc-grub-devel@gnu.org; Sat, 16 Aug 2008 09:23:21 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KULkV-0004kM-WC
	for grub-devel@gnu.org; Sat, 16 Aug 2008 09:23:20 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KULkU-0004kA-B8
	for grub-devel@gnu.org; Sat, 16 Aug 2008 09:23:18 -0400
Received: from [199.232.76.173] (port=58966 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KULkU-0004k7-5s
	for grub-devel@gnu.org; Sat, 16 Aug 2008 09:23:18 -0400
Received: from gateway04.websitewelcome.com ([67.18.21.5]:55221)
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <colin@gibibit.com>) id 1KULkT-0003Qd-Av
	for grub-devel@gnu.org; Sat, 16 Aug 2008 09:23:18 -0400
Received: (qmail 12698 invoked from network); 16 Aug 2008 13:31:41 -0000
Received: from gator297.hostgator.com (74.53.228.114)
	by gateway04.websitewelcome.com with SMTP; 16 Aug 2008 13:31:41 -0000
Received: from c-67-185-142-228.hsd1.wa.comcast.net ([67.185.142.228]:39064
	helo=localhost)
	by gator297.hostgator.com with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.68) (envelope-from <colin@gibibit.com>)
	id 1KULkM-0001VU-GT; Sat, 16 Aug 2008 08:23:10 -0500
Date: Sat, 16 Aug 2008 06:22:57 -0700
From: Colin D Bennett <colin@gibibit.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080816062257.21c4514c@gibibit.com>
In-Reply-To: <20080815032706.GC16592@spacedout.fries.net>
References: <20080815032706.GC16592@spacedout.fries.net>
X-Mailer: Claws Mail 3.5.0 (GTK+ 2.12.11; i686-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - gator297.hostgator.com
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - gibibit.com
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Cc: david@fries.net
Subject: Re: [PATCH] try2, Enable grub_cpu_idle for i386/pc to halt the CPU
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
X-List-Received-Date: Sat, 16 Aug 2008 13:23:20 -0000

On Thu, 14 Aug 2008 22:27:07 -0500
David Fries <david@fries.net> wrote:

> On Wed, Aug 13, 2008 at 11:34:22AM +0200, Marco Gerards wrote:
> > Please do not add .mk changes in a patch, it is a generated file :-)
> 
> What's a generated file doing in the repository if people aren't
> supposed to send in diffs against it?

I've brought up this issue a couple of times.  I think this particular
generated file is the worst because it is modified very often, unlike,
for instance, the 'configure' script which is more rarely modified.
Therefore since the *.rmk files are often modified (and thus the *.mk
files also), we have to deal with this a lot.

I guess it may seem like a minor issue to many, but all those minor
issues add up to occasional headaches.  My solution is to base my
personal bzr branches (I use the Bazaar distributed VCS for my work,
so I can have my own branches locally) off of a cleaned up version of
svn trunk where the *.mk files are deleted.

Anyway, if you want to read what Okuji and others have said about
removing the conf/*.mk files in the past, check out this in the
archives:
<http://thread.gmane.org/gmane.comp.boot-loaders.grub.devel/7312/focus=7324>

Regards,
Colin


