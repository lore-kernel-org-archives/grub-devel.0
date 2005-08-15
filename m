Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1E4ikE-0005Gp-Ha
	for mharc-grub-devel@gnu.org; Mon, 15 Aug 2005 13:27:32 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1E4ik9-0005Bt-8T
	for grub-devel@gnu.org; Mon, 15 Aug 2005 13:27:25 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1E4ijx-00056S-RN
	for grub-devel@gnu.org; Mon, 15 Aug 2005 13:27:15 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1E4ijw-00055B-9O
	for grub-devel@gnu.org; Mon, 15 Aug 2005 13:27:12 -0400
Received: from [212.43.237.68] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1E4isT-0000Er-H4
	for grub-devel@gnu.org; Mon, 15 Aug 2005 13:36:01 -0400
Received: from ASSP-nospam (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 0D2D5FF8C102
	for <grub-devel@gnu.org>; Mon, 15 Aug 2005 19:20:10 +0200 (CEST)
Received: from 127.0.0.1 ([127.0.0.1] helo=ip6-localhost) by ASSP-nospam ;
	15 Aug 05 17:20:09 -0000
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Mon, 15 Aug 2005 19:19:01 +0200
User-Agent: KMail/1.7.2
References: <42FF3097.7030904@nic.fi> <4300B36B.2000602@yahoo.fr>
	<4300BD9E.9030708@gmail.com>
In-Reply-To: <4300BD9E.9030708@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-15"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200508151919.01579.okuji@enbug.org>
Subject: Re: vesafb terminal for testing.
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
X-List-Received-Date: Mon, 15 Aug 2005 17:27:28 -0000

On Monday 15 August 2005 18:06, Vladimir Serbinenko wrote:
> We don't need to make the whole thing absolutely skinnable (just the
> basic skins)
> if we make like I proposed (menus like terminals, in modules) because if
> someone wants to
> change completely the look he can just write a new menu module.

A pluggable menu might sound good, but it's not so easy to maintain multiple 
menu interfaces. Ideally, we want to have a single implementation which 
accepts many parameters. I think it would end up with a kind of stylesheet 
like CSS in HTML.

> > -mouse handling (??)
>
> It must not be difficult: we can just port mouse.com from FreeDos or use
> any other
> mouse implementation.

It is actually difficult, because USB mouse support requires interferences 
with other USB devices. Most modern BIOSes support USB legacy interfaces, 
such as USB disks and keyboards. It is not easy not to affect them.

> Now the most important
> questions is how
> to make the *general/basic* things to ensure the maximum flexibility in
> the future as
> Yoshinori K. Okuji said in about 6 months we have to block them: don't
> change them anymore.

Don't take my argument too strictly. It can be in 6 months, in 3 months or in 
12 months. In principle, I do not want to feature-freeze GRUB 2 until we are 
satisfied enough with the design. This opportunity -- redesigning everything 
-- is really hard to obtain. Note that I had to wait for 3 years to start 
GRUB 2. So I wouldn't stop thinking how to improve GRUB very soon.

Also, as long as changes do not affect compatibility, we can add more features 
later. Indeed, I have implemented a number of new features even in GRUB 
Legacy without losing any bit of compatibility (Do you know that 0.97 is 
completely backward-compatible with 0.4?). It was quite hard sometimes but 
feasible.

Anyway, I expect that we will not have to wait too long to see what we want to 
do with a fancy menu, since Vesa is very fast to implement the code. 
Hopefully, we will see the first working version in this month or next month. 
Once it starts working, the discussion will be much easier.

Okuji


