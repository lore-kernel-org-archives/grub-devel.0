Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1J3qgD-0005Js-1X
	for mharc-grub-devel@gnu.org; Sun, 16 Dec 2007 05:25:05 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1J3qgB-0005I2-Ev
	for grub-devel@gnu.org; Sun, 16 Dec 2007 05:25:03 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1J3qgA-0005G8-5o
	for grub-devel@gnu.org; Sun, 16 Dec 2007 05:25:02 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1J3qgA-0005Fu-0c
	for grub-devel@gnu.org; Sun, 16 Dec 2007 05:25:02 -0500
Received: from pne-smtpout4-sn1.fre.skanova.net ([81.228.11.168])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <chaac@nic.fi>) id 1J3qg9-0004Ip-Ir
	for grub-devel@gnu.org; Sun, 16 Dec 2007 05:25:01 -0500
Received: from [127.0.0.1] (88.193.32.97) by pne-smtpout4-sn1.fre.skanova.net
	(7.3.129) id 474FD021000C802B for grub-devel@gnu.org;
	Sun, 16 Dec 2007 11:24:42 +0100
Message-ID: <4764FD77.2090609@nic.fi>
Date: Sun, 16 Dec 2007 12:27:03 +0200
From: =?ISO-8859-1?Q?Vesa_J=E4=E4skel=E4inen?= <chaac@nic.fi>
User-Agent: Thunderbird 2.0.0.9 (Windows/20071031)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20071206120123.GC13758@thorin> <20071215224317.GA5321@thorin>
In-Reply-To: <20071215224317.GA5321@thorin>
X-Enigmail-Version: 0.95.5
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Solaris 10 (beta)
Subject: Re: BTS for GRUB 2 (Re: BTS overhaul)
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
X-List-Received-Date: Sun, 16 Dec 2007 10:25:03 -0000

Robert Millan wrote:
> The creature has been seized:
> 
>   http://savannah.gnu.org/bugs/?group=grub
> 
> I've left the bugs that apply to documentation since we'll probably reuse
> much of GRUB Legacy's and they will still apply.
> 
> Finally the BTS is usable for keeping track of GRUB 2 stuff.
> 
> Two thoughts:
> 
>   - The website still prompts to send GRUB 2 queries to grub-devel,
>   should we adjust that to make them use the BTS?

Yes. And for grub legacy users (and version info what is grub legacy)
there should be note that these are no longer being processed or
something like that.

>   - The BTS sends bug notifications to bug-grub.  Rather than moving those
>   to this list, perhaps it'd be a good idea to claim bug-grub for GRUB 2
>   (and move GRUB Legacy queries to /dev/full), so that bug tracking (which
>   tends to be quite verbose) is separate and this list can be used for
>   general discussion more confortably.
> 
> What do you think?

I think now would be good spot to re-configure mailing lists :)

bug-grub@ sounds like a bug list.
grub-devel@ sound link a development list.

grub-help@ or grub-users@ would be more fit for user discussions. Are
there any GNU "standards" for these? And perhaps require to switch to
subscribe only lists.

I think it is important to get notification about new bugs, so some
feedback is needed, but this does not necessary need to be discussion
list. I think that this is like commit-grub list is for information
about changes in reposity.



