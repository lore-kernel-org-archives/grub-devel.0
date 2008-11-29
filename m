Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1L6TDf-0003a5-8s
	for mharc-grub-devel@gnu.org; Sat, 29 Nov 2008 12:02:59 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1L6TDd-0003Z9-DK
	for grub-devel@gnu.org; Sat, 29 Nov 2008 12:02:57 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1L6TDb-0003YD-5w
	for grub-devel@gnu.org; Sat, 29 Nov 2008 12:02:56 -0500
Received: from [199.232.76.173] (port=48778 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1L6TDa-0003Y6-VB
	for grub-devel@gnu.org; Sat, 29 Nov 2008 12:02:54 -0500
Received: from aybabtu.com ([69.60.117.155]:39789)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1L6TDa-0002cV-2O
	for grub-devel@gnu.org; Sat, 29 Nov 2008 12:02:54 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>)
	id 1L6TAV-0005Sg-5F; Sat, 29 Nov 2008 17:59:43 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>)
	id 1L6TCw-0003NA-UL; Sat, 29 Nov 2008 18:02:14 +0100
Date: Sat, 29 Nov 2008 18:02:14 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20081129170214.GA12870@thorin>
References: <20080801144818.GA17609@thorin> <20080801153934.GA20000@thorin>
	<CA8D6422F1E0436399F3A76CD929DE91@fz>
	<200810072124.47987.okuji@enbug.org>
	<1223546020.4143.1.camel@fz.local> <1223566611.28088.30.camel@dv>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1223566611.28088.30.camel@dv>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: "Yoshinori K. Okuji" <okuji@enbug.org>
Subject: Re: rename grub to grub-legacy ?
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
X-List-Received-Date: Sat, 29 Nov 2008 17:02:57 -0000

On Thu, Oct 09, 2008 at 11:36:51AM -0400, Pavel Roskin wrote:
> On Thu, 2008-10-09 at 11:53 +0200, Felix Zielcke wrote:
> > Am Dienstag, den 07.10.2008, 21:24 +0200 schrieb Yoshinori K. Okuji:
> > > 
> > > I have no objection. Sorry for a slow response.
> > 
> > So if I understand it right then
> > `svn mv svn+ssh://svn.sv.gnu.org/grub/trunk/grub svn+ssh://svn.sv.gnu.org/grub/trunk/grub-legacy'
> > should do it, inclusive saving the history?
> > I just better ask before trying it out :)
> 
> Preserving history is not perfect.  I believe it's impossible to refer
> to the old revisions by the new names in diff, so one would need to use
> old paths for the pre-move revisions.  Anyway, "svn mv" is the
> Subversion way of doing things.  If we are certain that we want to move
> the repository, it's better to do it early.  It's also better to do it
> when there are no unmerged branches.
> 
> I believe Okuji wanted to use a different naming scheme, that would put
> "grub2" or "grub-legacy" above trunk.  You may want to check it to avoid
> moving things twice.
> 
> All the above notwithstanding, I'm still skeptical about the whole
> moving idea based on my experience with other projects.  Repositories
> are for developers and should be used in the way that minimizes troubles
> for developers rather than reduces the entry barrier for newbies.
> 
> If GRUB2 is moved in any way, I'm not sure I'll be able to keep the git
> mirror at repo.or.cz up to date.  It doesn't seem that git-svn can deal
> with it.  I'm going to try to keep is running, but I cannot promise it.

Perhaps we should just rename the tarball in next release.  The point was to
send a message down to distributors, not to create an inconvenience for us.

Okuji, what do you think?

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


