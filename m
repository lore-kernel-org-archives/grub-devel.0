Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mh1O5-0007O4-0D
	for mharc-grub-devel@gnu.org; Fri, 28 Aug 2009 09:21:05 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mh1O2-0007Im-20
	for grub-devel@gnu.org; Fri, 28 Aug 2009 09:21:02 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mh1Nx-0007Cw-Ad
	for grub-devel@gnu.org; Fri, 28 Aug 2009 09:21:01 -0400
Received: from [199.232.76.173] (port=36202 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mh1Nw-0007Cm-9P
	for grub-devel@gnu.org; Fri, 28 Aug 2009 09:20:56 -0400
Received: from smarthost02.mail.zen.net.uk ([212.23.3.141]:45111)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <cjwatson@ubuntu.com>) id 1Mh1Nv-0001Ug-Ki
	for grub-devel@gnu.org; Fri, 28 Aug 2009 09:20:56 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost02.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1Mh1Nt-0000MC-F8
	for grub-devel@gnu.org; Fri, 28 Aug 2009 13:20:53 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1Mh1Nr-0000HN-00; Fri, 28 Aug 2009 14:20:51 +0100
Date: Fri, 28 Aug 2009 14:20:50 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090828132047.GF13423@riva.ucam.org>
References: <d7ead6de0908231546t75088e82v7d15df0feabf8705@mail.gmail.com>
	<20090824092406.GE11691@riva.ucam.org>
	<20090824122352.GB18956@thorin>
	<20090824220419.GA31998@riva.ucam.org>
	<20090824224120.GC25093@thorin>
	<20090824230217.GM11691@riva.ucam.org>
	<20090826153356.GA6830@riva.ucam.org>
	<20090826183900.GA21030@thorin>
	<20090826202606.GR11691@riva.ucam.org>
	<20090828124415.GB15030@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20090828124415.GB15030@thorin>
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
X-List-Received-Date: Fri, 28 Aug 2009 13:21:02 -0000

On Fri, Aug 28, 2009 at 02:44:15PM +0200, Robert Millan wrote:
> On Wed, Aug 26, 2009 at 09:26:06PM +0100, Colin Watson wrote:
> > If GRUB_HIDDEN_TIMEOUT is set to a non-zero value, I would use sleep
> > rather than keystatus, I think. (At least, if I decided I wanted to
> > support that configuration; I'm not quite sure yet.) In that case I'd
> > want the sleep to be interruptible by pressing Shift for consistency
> > with the zero-delay case.
> > 
> > However, since this is essentially an artifact of our configuration and
> > doesn't introduce any new configuration file words, I could keep this
> > part as an Ubuntu-specific patch with relatively little trouble.
> 
> Please do for now.  I'd rather not rush when discussing this part.

Consider it done.

> > OK, and doing so helped me notice that I'd left a Get_Idle request in
> > there by mistake from debugging. Updated patch follows. There are a few
> > changes unrelated to the main body of the patch as a result; do you want
> > these split out?
> 
> No need, this looks good.  Please commit.

Committed, thanks.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]


