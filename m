Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q4l6d-0005jm-FN
	for mharc-grub-devel@gnu.org; Tue, 29 Mar 2011 22:25:59 -0400
Received: from [140.186.70.92] (port=44702 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q4l6Y-0005if-7u
	for grub-devel@gnu.org; Tue, 29 Mar 2011 22:25:55 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1Q4l6W-0005EA-Qe
	for grub-devel@gnu.org; Tue, 29 Mar 2011 22:25:54 -0400
Received: from smarthost02.mail.zen.net.uk ([212.23.3.141]:37504)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>)
	id 1Q4l6W-0005E2-GO; Tue, 29 Mar 2011 22:25:52 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost02.mail.zen.net.uk with esmtps
	(TLS-1.0:RSA_AES_256_CBC_SHA1:32) (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>)
	id 1Q4l6U-0005Wn-Ay; Wed, 30 Mar 2011 02:25:50 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 4.72)
	(envelope-from <cjwatson@ubuntu.com>)
	id 1Q4l6J-000293-KF; Wed, 30 Mar 2011 03:25:39 +0100
Date: Wed, 30 Mar 2011 03:25:37 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: Leslie Rhorer <lrhorer@satx.rr.com>
Message-ID: <20110330022536.GQ9163@riva.ucam.org>
References: <20110329170935.GP9163@riva.ucam.org>
	<B6.07.09483.EC4829D4@cdptpa-omtalb.mail.rr.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <B6.07.09483.EC4829D4@cdptpa-omtalb.mail.rr.com>
User-Agent: Mutt/1.5.20 (2009-06-14)
X-Originating-Smarthost02-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 212.23.3.141
Cc: grub-devel@gnu.org, help-grub@gnu.org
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
X-List-Received-Date: Wed, 30 Mar 2011 02:25:55 -0000

On Tue, Mar 29, 2011 at 07:18:02PM -0600, Leslie Rhorer wrote:
> Colin Watson wrote:
> > I agree that developers have the *responsibility* to document features
> > they add, and I've been trying to encourage this in GRUB where I can.
> > However, most of the problem is not new features, but the backlog.
> > Occasionally I attack it a bit, but there's a lot to do.
> 
> 	I sympathize, but only to a point.  No matter how dreary or how
> daunting the volume of work, it is essential it be done.

Oh, I wan't trying to make excuses.  It clearly needs to happen, and as
I say I've made a reasonable dent in the backlog - just not as much as
is needed.

> > What I would find really valuable, in addition to documentation patches,
> > is *constructive* criticism.  "GRUB's manual sucks" just makes me feel
> > demotivated; I might as well do something else rather than bother.
> > Pointing out specific things that are unclear or need to be written is
> > much better.
> 
> 	Point well taken.  OK, here is what I might hope is a start:
> 
> 	The first thing I want to know about any application is what it can
> and cannot do.  It's very frustrating to search diligently for a means to
> accomplish something only to find in the end it can't be done at all.
> Conversely, failing to know something can be done potentially produces
> essentially the same result as if the developer had never bothered to
> implement the feature in the first place.  In short, simply knowing whether
> something is supported by an application or not is half the battle.
> 
> 	I think a good example of this is the sort order of the items in the
> boot list.  Under GRUB legacy, editing the menu list order was quite simple.
> I did some significant searching to try to find a way to do this with GRUB
> 2, but as far as I was able to determine, there is no way to do it.
> Eventually I just gave up.  If there is in fact a way, it would have been
> really nice for it to be fully documented, but if there were at least a
> reference to it being possible, I would not have given up.  OTOH, a
> reference to it being not possible would have saved me a fair bit of
> trouble, or at least have induced me to request a feature, rather than
> fruitlessly searching for one which does not exist.

That's a reasonable point, thanks.  I've added this text to the "Simple
configuration" node:

     `grub-mkconfig' does have some limitations.  While adding extra
  custom menu entries to the end of the list can be done by editing
  `/etc/grub.d/40_custom' or creating `/boot/grub/custom.cfg', changing
  the order of menu entries or changing their titles may require making
  complex changes to shell scripts stored in `/etc/grub.d/'.  This may be
  improved in the future.  In the meantime, those who feel that it would
  be easier to write `grub.cfg' directly are encouraged to do so (*note
  Booting::, and *note Shell-like scripting::), and to disable any system
  provided by their distribution to automatically run `grub-mkconfig'.

(Remember that the biggest thing that often isn't obvious to developers
is what their users find non-obvious!)

> 	On a related note, there does not seem to be any way to associate
> the default boot selection with a particular target.  To the best of my
> ability to tell, one may only specify a specific entry number within the
> boot target list, not a specific target.  Thus, if one, for example, has the
> third kernel target set as the default and then removes the second kernel
> from the drive, GRUB will now point to what was originally was the fourth
> kernel.

As Vladimir notes, the documentation does actually already say that you
can set the default by menu entry title as well as by number (which
wasn't possible in GRUB Legacy, incidentally, at least in any of the
savedefault patches I ever saw).

> 	Neither of these would have been an insurmountable issue in GRUB
> Legacy, but as far as I can tell, they are in GRUB 2.  A simple, relatively
> brief list of the features in GRUB2 would be quite helpful, along with
> notations of which features are new, which are not, and which are no longer
> available would be extremely helpful.

I added such a list to the manual a while ago:

  http://www.gnu.org/software/grub/manual/grub.html#Changes-from-GRUB-Legacy

There's also http://www.gnu.org/software/grub/manual/grub.html#Features,
which has been around a bit longer.

> 	Well, I might also like to contribute in some way, but speaking for
> myself, I don't even know where to start.  Knowing where and how to submit
> documentation is not really the starting point.  First one must know what
> GRUB can do and how one can make it do it.  For those of us who did not
> develop GRUB 2, it's rather a chicken and egg problem.

I think that in many cases examples could be written by non-developers.

Also, one set of necessary tasks is to complete the GRUB command
reference in the manual.  Doing so does normally involve code
inspection, but you don't have to be a GRUB expert; I'd expect most
programmers to be able to figure it out.  Most commands are implemented
as files under grub-core/commands/ in the source tree, and those files
are not usually very long; you just need to refer to the help text and
option parsing code to find what options are supported, either scan
through the code or experiment to see what they do, and write it up in
reasonably comprehensible language.  I would not normally expect
documenting any command to take longer than about half an hour, and most
can be done much more quickly.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

