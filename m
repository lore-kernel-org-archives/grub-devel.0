Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NGfkx-0002PP-Hd
	for mharc-grub-devel@gnu.org; Fri, 04 Dec 2009 16:32:03 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NGfkv-0002Mj-Ut
	for grub-devel@gnu.org; Fri, 04 Dec 2009 16:32:01 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NGfkr-0002DJ-34
	for grub-devel@gnu.org; Fri, 04 Dec 2009 16:32:01 -0500
Received: from [199.232.76.173] (port=57571 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NGfkq-0002Ch-Rz
	for grub-devel@gnu.org; Fri, 04 Dec 2009 16:31:56 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:51515 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh-ml@aybabtu.com>) id 1NGfkq-0006PR-F8
	for grub-devel@gnu.org; Fri, 04 Dec 2009 16:31:56 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NGfkp-0003jX-0n
	for grub-devel@gnu.org; Fri, 04 Dec 2009 22:31:55 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NGfko-0000e1-CS
	for grub-devel@gnu.org; Fri, 04 Dec 2009 22:31:54 +0100
Date: Fri, 4 Dec 2009 22:31:54 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20091204213154.GO1528@thorin>
References: <2d460de70912011836maee8ab8m58b4c626e6240eb5@mail.gmail.com>
	<20091202084721.GJ6439@riva.ucam.org>
	<2d460de70912020101l26498693k2e7b8a8e94821cd1@mail.gmail.com>
	<20091202101429.GL6439@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20091202101429.GL6439@riva.ucam.org>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Fixed some typos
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
X-List-Received-Date: Fri, 04 Dec 2009 21:32:02 -0000

On Wed, Dec 02, 2009 at 10:14:29AM +0000, Colin Watson wrote:
> On Wed, Dec 02, 2009 at 10:01:44AM +0100, Richard Hartmann wrote:
> > On Wed, Dec 2, 2009 at 09:47, Colin Watson <cjwatson@ubuntu.com> wrote:
> > > Thanks for your patch. However, it appears to be against GRUB Legacy,
> > > which no longer has an upstream maintainer. The same typos aren't
> > > present in GRUB 2.
> > 
> > Correct, GRUB 2 is fine.
> > 
> > Personally, I think it's worth committing to legacy because _if_, for
> > whatever reason, there is another release, it will help a tiny bit. If not,
> > no harm is done and no one needs to care.
> 
> I'm not even sure how to go about committing to GRUB Legacy. :-) Is
> sftp://bzr.sv.gnu.org/srv/bzr/grub/trunk/grub-legacy/ likely to work, or
> is it meant to be a read-only mirror of something?

It's not clear there'll be another release of GRUB Legacy, but if there is,
I'd use that URI.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


