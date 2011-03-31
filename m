Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q5FxU-0000nR-Cf
	for mharc-grub-devel@gnu.org; Thu, 31 Mar 2011 07:22:36 -0400
Received: from [140.186.70.92] (port=46728 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q5FxN-0000mk-Ev
	for grub-devel@gnu.org; Thu, 31 Mar 2011 07:22:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <gcbgd-grub-devel@m.gmane.org>) id 1Q5FxH-0003zR-Pm
	for grub-devel@gnu.org; Thu, 31 Mar 2011 07:22:25 -0400
Received: from lo.gmane.org ([80.91.229.12]:42898)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gcbgd-grub-devel@m.gmane.org>) id 1Q5FxH-0003yp-3c
	for grub-devel@gnu.org; Thu, 31 Mar 2011 07:22:23 -0400
Received: from list by lo.gmane.org with local (Exim 4.69)
	(envelope-from <gcbgd-grub-devel@m.gmane.org>) id 1Q5FxE-00017J-Nm
	for grub-devel@gnu.org; Thu, 31 Mar 2011 13:22:20 +0200
Received: from pc216045.con.tu-graz.ac.at ([129.27.216.45])
	by main.gmane.org with esmtp (Gmexim 0.1 (Debian))
	id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Thu, 31 Mar 2011 13:22:20 +0200
Received: from patrick.strasser by pc216045.con.tu-graz.ac.at with local
	(Gmexim 0.1 (Debian)) id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Thu, 31 Mar 2011 13:22:20 +0200
X-Injected-Via-Gmane: http://gmane.org/
To: grub-devel@gnu.org
From: Patrick Strasser <patrick.strasser@tugraz.at>
Date: Thu, 31 Mar 2011 13:22:08 +0200
Message-ID: <in1o4u$o5u$1@dough.gmane.org>
References: <239CEBDEE83EB949A48B6DB812AA19F602C47A30@ex2.zuv.uni-muenchen.de>	<imst9c$qmh$1@dough.gmane.org>
	<20110329170935.GP9163@riva.ucam.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-Complaints-To: usenet@dough.gmane.org
X-Gmane-NNTP-Posting-Host: pc216045.con.tu-graz.ac.at
User-Agent: Mozilla/5.0 (Windows; U; Windows NT 5.1; de;
	rv:1.9.2.15) Gecko/20110303 Lightning/1.0b3pre Mnenhy/0.8.3
	Thunderbird/3.1.9
In-Reply-To: <20110329170935.GP9163@riva.ucam.org>
X-Enigmail-Version: 1.1.1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 80.91.229.12
Cc: help-grub@gnu.org
Subject: Re: Full documentation for GRUB2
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
X-List-Received-Date: Thu, 31 Mar 2011 11:22:35 -0000

schrieb Colin Watson am 2011-03-29 19:09:
> On Tue, Mar 29, 2011 at 05:19:09PM +0200, Patrick Strasser wrote:
>> I had a simmilar experience regarding the loopback system
>
> I've committed documentation of this command to trunk.

Thanks! Now that was fast.

>> >From my experience it's not working to get some newbies or helpers to
>> write docs. It's the developers task and skill to document features.
> 
> Task, perhaps; skill, not necessarily.
> 
> Developers often do not make the best documenters.  We understand the
> software sufficiently well that it's often difficult to remember what
> others don't understand, and thus it's hard to remember to make it a
> priority over other things.
> 
> I agree that developers have the *responsibility* to document features
> they add, and I've been trying to encourage this in GRUB where I can.
> However, most of the problem is not new features, but the backlog.
> Occasionally I attack it a bit, but there's a lot to do.

Sorry, mixed that up. I meant that it is the developers that know about
the features. They know the code from inside out, with all subtleties
and with all the intentions that where the reason to add or change features.

Of course just writing down knowledge does not make a good manual. This
needs skilled writers, which also see the user side and incorporate
issues and use cases that became evident by means of bug trackers or
mailing list request etc.

I regularly read in mailinglists of projects invitations for
documentation writers. Often this reads like "We coders are too
{lazy,busy,uninterested} to write docs, just dig up the source and write
a manual from it".
I'd see it as a two step process: developers document the features, with
intended use cases and reasons; docs writers make a fine manual out of it.

> What I would find really valuable, in addition to documentation patches,
> is *constructive* criticism.  "GRUB's manual sucks" just makes me feel
> demotivated; I might as well do something else rather than bother.
> Pointing out specific things that are unclear or need to be written is
> much better.

GRUB 1 is really great, GRUB 2 is even better. I see that people put
effort in it, and it can do great things. Thanks for the work, and keep up.

I have the impression that GRUB 2 is a very powerful tool. Unfortunately
my impression is that I'm not adept enough to unleash all its powers.

Regards!

Patrick
-- 
Engineers motto: cheap, good, fast: choose any two
Patrick Strasser <patrick dot strasser at student dot tugraz dot at>
Student of Telemati_cs_, Techn. University Graz, Austria


