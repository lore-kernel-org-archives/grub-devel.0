Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Iqvqm-0006Tm-JV
	for mharc-grub-devel@gnu.org; Sat, 10 Nov 2007 14:18:36 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Iqvqk-0006QH-Ds
	for grub-devel@gnu.org; Sat, 10 Nov 2007 14:18:34 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Iqvqi-0006Oa-TM
	for grub-devel@gnu.org; Sat, 10 Nov 2007 14:18:34 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Iqvqi-0006OT-Jc
	for grub-devel@gnu.org; Sat, 10 Nov 2007 14:18:32 -0500
Received: from pne-smtpout3-sn1.fre.skanova.net ([81.228.11.120])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <chaac@nic.fi>) id 1Iqvqi-0003jP-A1
	for grub-devel@gnu.org; Sat, 10 Nov 2007 14:18:32 -0500
Received: from [127.0.0.1] (88.193.32.97) by pne-smtpout3-sn1.fre.skanova.net
	(7.3.129) id 4717E5DD00138A9C for grub-devel@gnu.org;
	Sat, 10 Nov 2007 20:18:13 +0100
Message-ID: <47360393.3050100@nic.fi>
Date: Sat, 10 Nov 2007 21:16:35 +0200
From: =?ISO-8859-1?Q?Vesa_J=E4=E4skel=E4inen?= <chaac@nic.fi>
User-Agent: Thunderbird 2.0.0.6 (Windows/20070728)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <87hcjuc7gw.fsf@xs4all.nl>
In-Reply-To: <87hcjuc7gw.fsf@xs4all.nl>
X-Enigmail-Version: 0.95.5
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Solaris 10 (beta)
Subject: Re: GRUB 2 development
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
X-List-Received-Date: Sat, 10 Nov 2007 19:18:35 -0000

Marco Gerards wrote:
> Hi,
> 
> As you all might have noticed, I have been spamming this list like
> crazy the last two days :-)
> 
> The problem currently is that, accidently, we lose track of
> outstanding bugs and patches.  It is frustrating to both developers
> and people sending in patches/bugreports.
> 
> Hopefully we can start using a bug tracker soon.  There are many that
> are good.  In my opinion the mailinglist and wiki doesn't work for us
> anymore.
> 
> If we have a bug tracker, bugs and patches won't be forgotted until we
> actively close them.  This will fix a serious problem in GRUB
> development.  At the moment I am a bit more active.  But I can not
> promise if I can keep being this active...
> 
> Many projects use bugzilla.  Perhaps it isn't perfect, but it does
> what I want.  I just do not have the resources to set that up.
> Perhaps someone else knows something better.
> 
> I would even prefer using savannah than the current situation.  I hope
> we can figure out a solution real soon.  How about just using savannah
> and add a GRUB2 option there, unless someone comes up with something
> better in a few days/weeks?

I agree on this one. This has been a problem for a long time. And I
think we have had several discussions about this, so far no solution
however.

Problem with savannah is that it really doesn't handle different
releases nicely. And it does not handle patches nicely at all. Bugzilla
is much better on this approach. Though it is huge software to maintain
and needs a server. If we can find maintainer and the server with
necessary bandwidth (which should be small-to-moderate).

Oh... did I mention that bugzilla can be nicely combined with Mylyn :) ?
http://www.eclipse.org/mylyn/



