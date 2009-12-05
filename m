Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NGmH3-0001yl-IO
	for mharc-grub-devel@gnu.org; Fri, 04 Dec 2009 23:29:37 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NGmH1-0001xu-Ae
	for grub-devel@gnu.org; Fri, 04 Dec 2009 23:29:35 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NGmGw-0001x5-QI
	for grub-devel@gnu.org; Fri, 04 Dec 2009 23:29:34 -0500
Received: from [199.232.76.173] (port=41087 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NGmGw-0001x1-IP
	for grub-devel@gnu.org; Fri, 04 Dec 2009 23:29:30 -0500
Received: from mta3.srv.hcvlny.cv.net ([167.206.4.198]:50852)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <cjns1989@gmail.com>) id 1NGmGw-0003ny-NS
	for grub-devel@gnu.org; Fri, 04 Dec 2009 23:29:30 -0500
Received: from turki.gavron.org
	(ool-45704694.dyn.optonline.net [69.112.70.148]) by
	mta3.srv.hcvlny.cv.net
	(Sun Java System Messaging Server 6.2-8.04 (built Feb 28 2007))
	with ESMTP id <0KU5008FZWH5Y2Q0@mta3.srv.hcvlny.cv.net> for
	grub-devel@gnu.org; Fri, 04 Dec 2009 23:29:30 -0500 (EST)
Received: from gavron by turki.gavron.org with local (Exim 4.69)
	(envelope-from <cjns1989@gmail.com>)
	id 1NGmGv-0001ot-KJ	for grub-devel@gnu.org;
	Fri, 04 Dec 2009 23:29:29 -0500
Date: Fri, 04 Dec 2009 23:29:29 -0500
From: Chris Jones <cjns1989@gmail.com>
In-reply-to: <2e59e6970912041858i118818eyb3bc1e1e7a06c2f2@mail.gmail.com>
To: grub-devel@gnu.org
Mail-followup-to: grub-devel@gnu.org
Message-id: <20091205042929.GE2958@turki.gavron.org>
MIME-version: 1.0
Content-type: text/plain; charset=us-ascii
Content-transfer-encoding: 7BIT
Content-disposition: inline
References: <20091202202646.GD23641@turki.gavron.org>
	<4B17D641.4070000@gmail.com> <20091203180151.GH23641@turki.gavron.org>
	<4B181E7F.7030809@gmail.com> <20091203222523.GA2969@turki.gavron.org>
	<4B184135.2090402@gmail.com> <20091205022656.GC2958@turki.gavron.org>
	<2e59e6970912041858i118818eyb3bc1e1e7a06c2f2@mail.gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: Solaris 10 (beta)
Subject: Re: [solved] Re: USB device not seen by grub
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 05 Dec 2009 04:29:35 -0000

On Fri, Dec 04, 2009 at 09:58:23PM EST, richardvoigt@gmail.com wrote:
> On Fri, Dec 4, 2009 at 8:26 PM, Chris Jones <cjns1989@gmail.com> wrote:

[..]

> > Why do I have to enable tracing to make it work?
> 
> Yesterday Vladimir wrote:
> 
> (quote)
> There is an issue that somewhere grub misses a delay between uhci
> commands. When enabling debug=all this hang goes away. My laptop has
> this issue too. I hope to have time soon to fix it
> (/quote)

> This makes a lot of sense, the UHCI controller may require some time
> for processing certain commands before it can accept the next one, and
> tracing slows things down enough to let the controller catch up.  It's
> a very good sign (for having a fix soon) that one of the major
> programmers has not only reproduced the problem but is affected by it.

Thanks for reminding me.

CJ


