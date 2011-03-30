Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q4k33-0001WB-US
	for mharc-grub-devel@gnu.org; Tue, 29 Mar 2011 21:18:13 -0400
Received: from [140.186.70.92] (port=50652 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q4k31-0001KO-GQ
	for grub-devel@gnu.org; Tue, 29 Mar 2011 21:18:12 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lrhorer@satx.rr.com>) id 1Q4k30-0003qr-5X
	for grub-devel@gnu.org; Tue, 29 Mar 2011 21:18:11 -0400
Received: from cdptpa-omtalb.mail.rr.com ([75.180.132.121]:38506)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lrhorer@satx.rr.com>)
	id 1Q4k2z-0003pj-Sj; Tue, 29 Mar 2011 21:18:10 -0400
X-Authority-Analysis: v=1.1 cv=r4yJ8ACLDmU9N8MfnU6qGSvboKzSN9UnPAeXToqJDNE=
	c=1 sm=0 a=Fv9aIdlHySgA:10 a=kj9zAlcOel0A:10
	a=X7ye13zWySzCzet2FcfFOA==:17 a=mDV3o1hIAAAA:8
	a=ek4q9khvQZpiyic1rhgA:9 a=brKar7_sJHcHhNMLOFwA:7
	a=Mg0Ce8JjbuOOp6DVYiJ5gP8YvNwA:4 a=CjuIK1q_8ugA:10
	a=EbrRVksXrJkA:10 a=ULJO6uTrdowA:10 a=ii61gXl28gQA:10
	a=Dl4QZrxv9LWwp37D:21 a=L52xbj_2KmYTxsCy:21
	a=X7ye13zWySzCzet2FcfFOA==:117
X-Cloudmark-Score: 0
X-Originating-IP: 67.11.19.43
Received: from [67.11.19.43] ([67.11.19.43:3230] helo=tiffany)
	by cdptpa-oedge01.mail.rr.com (envelope-from <lrhorer@satx.rr.com>)
	(ecelerity 2.2.3.46 r()) with ESMTP
	id B6/07-09483-EC4829D4; Wed, 30 Mar 2011 01:18:06 +0000
Message-ID: <B6.07.09483.EC4829D4@cdptpa-omtalb.mail.rr.com>
From: "Leslie Rhorer" <lrhorer@satx.rr.com>
To: "'Colin Watson'" <cjwatson@ubuntu.com>,
	<grub-devel@gnu.org>
Date: Tue, 29 Mar 2011 19:18:02 -0600
MIME-Version: 1.0
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailer: Microsoft Office Outlook, Build 11.0.5510
In-Reply-To: <20110329170935.GP9163@riva.ucam.org>
Thread-Index: AcvuUB9L1CVibFqoQLSpBybscJluuQAIhc6w
X-MimeOLE: Produced By Microsoft MimeOLE V6.00.3790.3959
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 75.180.132.121
Cc: help-grub@gnu.org
Subject: RE: Full documentation for GRUB2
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
X-List-Received-Date: Wed, 30 Mar 2011 01:18:12 -0000

> -----Original Message-----
> From: help-grub-bounces+lrhorer=satx.rr.com@gnu.org [mailto:help-grub-
> bounces+lrhorer=satx.rr.com@gnu.org] On Behalf Of Colin Watson
> Sent: Tuesday, March 29, 2011 11:10 AM
> To: grub-devel@gnu.org
> Cc: help-grub@gnu.org
> Subject: Re: Full documentation for GRUB2
 
> > >From my experience it's not working to get some newbies or helpers to
> > write docs. It's the developers task and skill to document features.
> 
> Task, perhaps; skill, not necessarily.
> 
> Developers often do not make the best documenters.  We understand the
> software sufficiently well that it's often difficult to remember what
> others don't understand, and thus it's hard to remember to make it a
> priority over other things.

	'Not only that, but having the ability to speak to a machine does
not necessarily imply the ability to speak to another human being.  In the
simplest case, the user and the developer may not have any human language in
common.  While the United States holds the greatest share of both developers
and users, and while the USA is populated mostly by English speaking
individuals, there are many people from both groups whose contribution to
either is significant yet do not speak English.  It is certainly no disgrace
to come from a non-English speaking country.  Even some people who do speak
English well enough, however, are not capable of writing good documentation,
regardless of how close or distant they may be to the subject at hand.  Not
to put too fine a point on it, some excellent code writers are just plain
lousy at technical writing.

	It doesn't help any at all that writing documentation is far less
satisfying and far more tedious than writing code.

> I agree that developers have the *responsibility* to document features
> they add, and I've been trying to encourage this in GRUB where I can.
> However, most of the problem is not new features, but the backlog.
> Occasionally I attack it a bit, but there's a lot to do.

	I sympathize, but only to a point.  No matter how dreary or how
daunting the volume of work, it is essential it be done.

> What I would find really valuable, in addition to documentation patches,
> is *constructive* criticism.  "GRUB's manual sucks" just makes me feel
> demotivated; I might as well do something else rather than bother.
> Pointing out specific things that are unclear or need to be written is
> much better.

	Point well taken.  OK, here is what I might hope is a start:

	The first thing I want to know about any application is what it can
and cannot do.  It's very frustrating to search diligently for a means to
accomplish something only to find in the end it can't be done at all.
Conversely, failing to know something can be done potentially produces
essentially the same result as if the developer had never bothered to
implement the feature in the first place.  In short, simply knowing whether
something is supported by an application or not is half the battle.

	I think a good example of this is the sort order of the items in the
boot list.  Under GRUB legacy, editing the menu list order was quite simple.
I did some significant searching to try to find a way to do this with GRUB
2, but as far as I was able to determine, there is no way to do it.
Eventually I just gave up.  If there is in fact a way, it would have been
really nice for it to be fully documented, but if there were at least a
reference to it being possible, I would not have given up.  OTOH, a
reference to it being not possible would have saved me a fair bit of
trouble, or at least have induced me to request a feature, rather than
fruitlessly searching for one which does not exist.
 
	On a related note, there does not seem to be any way to associate
the default boot selection with a particular target.  To the best of my
ability to tell, one may only specify a specific entry number within the
boot target list, not a specific target.  Thus, if one, for example, has the
third kernel target set as the default and then removes the second kernel
from the drive, GRUB will now point to what was originally was the fourth
kernel.

	Neither of these would have been an insurmountable issue in GRUB
Legacy, but as far as I can tell, they are in GRUB 2.  A simple, relatively
brief list of the features in GRUB2 would be quite helpful, along with
notations of which features are new, which are not, and which are no longer
available would be extremely helpful.

> > I'd like to contribute examples that I found to the grub docs, but the
> > manual gives no hint how to do so... ;-)
> 
> Send patches against docs/grub.texi in GRUB trunk.  If that's too hard,
> send plain-text suggestions and somebody can deal with marking them up.
> 
> Note, though, that GRUB is a GNU project and thus contributions to it
> need to be copyright-assigned to the FSF:
> 
>   http://www.gnu.org/prep/maintain/html_node/Copyright-Papers.html
>   http://www.gnu.org/licenses/why-assign.html
> 
> If you aren't willing or able to do this, it would be better to describe
> your suggestion in general terms so that somebody who's done the
> assignment thing can write something up.  But if you are, we can
> incorporate specific text from you.

	Well, I might also like to contribute in some way, but speaking for
myself, I don't even know where to start.  Knowing where and how to submit
documentation is not really the starting point.  First one must know what
GRUB can do and how one can make it do it.  For those of us who did not
develop GRUB 2, it's rather a chicken and egg problem.


