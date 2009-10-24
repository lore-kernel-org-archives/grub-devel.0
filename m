Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N1frv-0000NU-RZ
	for mharc-grub-devel@gnu.org; Sat, 24 Oct 2009 08:37:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N1frq-0000LV-V8
	for grub-devel@gnu.org; Sat, 24 Oct 2009 08:37:11 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N1frl-0000J3-Iu
	for grub-devel@gnu.org; Sat, 24 Oct 2009 08:37:09 -0400
Received: from [199.232.76.173] (port=33443 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N1frk-0000If-I3
	for grub-devel@gnu.org; Sat, 24 Oct 2009 08:37:04 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:43175 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1N1frk-0006Sb-7V
	for grub-devel@gnu.org; Sat, 24 Oct 2009 08:37:04 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1N1frg-0000aq-FL
	for grub-devel@gnu.org; Sat, 24 Oct 2009 14:37:02 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1N1frc-0007fj-Fl
	for grub-devel@gnu.org; Sat, 24 Oct 2009 14:36:56 +0200
Date: Sat, 24 Oct 2009 14:36:56 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20091024123656.GA28987@thorin>
References: <20091022203206.GA6773@thorin> <4AE1C046.8000404@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4AE1C046.8000404@gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: bazaar mirror available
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
X-List-Received-Date: Sat, 24 Oct 2009 12:37:11 -0000

On Fri, Oct 23, 2009 at 04:40:06PM +0200, Vladimir 'phcoder' Serbinenko wrote:
> What's preventing of using it as a main repository? This should allow
> easy resync

Historically, it's been very hard for us to reach consensus on which revision
control system to use.  When we settled on SVN, it happened because we were
all fed up with CVS, not because it completely satisfied everyone.  In fact,
it was Bean who proposed it, even if he used GIT himself at the time!

Other developers were unsatisfied with this decision, but chose not to object
to it just so we could get rid of CVS.

Since a very wide consensus was reached, and it was so hard to archieve it,
I'm very reluctant to push for Bazaar as our trunk repository unless everyone
agrees this is what we want.

Personally, I prefer if we did this switch, but I also think SVN does a good
job at managing a trunk.  I don't mind living with it for the time being.

When I feel something is important, I don't hesitate to use my authority as
maintainer, but in this case I don't consider it necessary.  That said, if
I see consensus that we should switch to Bazaar as main repository, I won't
be the one to stop it.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


