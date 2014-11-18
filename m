Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XqqXA-0000UR-3i
	for mharc-grub-devel@gnu.org; Tue, 18 Nov 2014 16:42:00 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44342)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1XqqX0-0000Jg-D0
	for grub-devel@gnu.org; Tue, 18 Nov 2014 16:41:58 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1XqqWs-0001pr-R3
	for grub-devel@gnu.org; Tue, 18 Nov 2014 16:41:50 -0500
Received: from mail.csclub.uwaterloo.ca ([129.97.134.52]:47778)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1XqqWs-0001pk-Nn
	for grub-devel@gnu.org; Tue, 18 Nov 2014 16:41:42 -0500
Received: from caffeine.csclub.uwaterloo.ca (caffeine.csclub.uwaterloo.ca
	[129.97.134.17])
	by mail.csclub.uwaterloo.ca (Postfix) with SMTP id EC661205FA
	for <grub-devel@gnu.org>; Tue, 18 Nov 2014 16:41:39 -0500 (EST)
Received: by caffeine.csclub.uwaterloo.ca (sSMTP sendmail emulation);
	Tue, 18 Nov 2014 16:41:39 -0500
From: "Lennart Sorensen" <lsorense@csclub.uwaterloo.ca>
Date: Tue, 18 Nov 2014 16:41:39 -0500
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: IDE compilation
Message-ID: <20141118214139.GF24110@csclub.uwaterloo.ca>
References: <trinity-3f3a394e-7d3c-40e5-8786-06629e926450-1416323164165@3capp-gmx-bs69>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <trinity-3f3a394e-7d3c-40e5-8786-06629e926450-1416323164165@3capp-gmx-bs69>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
X-Received-From: 129.97.134.52
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 18 Nov 2014 21:41:58 -0000

On Tue, Nov 18, 2014 at 04:06:04PM +0100, Michael Heng wrote:
> <html><head></head><body><div style="font-family: Verdana;font-size: 12.0px;"><div>
> <div style="font-family: Verdana;font-size: 12.0px;">
> <div>Hello,</div>
> 
> <div>&nbsp;</div>
> 
> <div>I want to know what a IDE do you all use? I just have download the grub 2 project. Can you advise me how to setting up eclipse to import as a project, how can I debug it?</div>
> 
> <div>&nbsp;</div>
> 
> <div>Kindly regards</div>
> 
> <div>&nbsp;</div>
> 
> <div>&nbsp;</div>
> 
> <div>Michael</div>
> </div>
> </div></div></body></html>

HTML mail to mailing lists is rude.

And personally I hate all IDEs.  They are all awful and get in the way
of getting work done.

And debuging a boot loader is hard, and if you did want to use a debugger
with it, would probably require a hardware debugger (using jtag or
similar).  Or you just add print statements to find out what the code
is doing and where it is.  Surprisingly effective.

-- 
Len Sorensen

