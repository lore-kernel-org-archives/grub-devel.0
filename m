Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KnxZT-0008OM-7k
	for mharc-grub-devel@gnu.org; Thu, 09 Oct 2008 11:36:59 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KnxZQ-0008NF-3v
	for grub-devel@gnu.org; Thu, 09 Oct 2008 11:36:56 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KnxZP-0008Ms-50
	for grub-devel@gnu.org; Thu, 09 Oct 2008 11:36:55 -0400
Received: from [199.232.76.173] (port=41089 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KnxZP-0008Mj-2V
	for grub-devel@gnu.org; Thu, 09 Oct 2008 11:36:55 -0400
Received: from c60.cesmail.net ([216.154.195.49]:44174)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1KnxZO-0002De-OU
	for grub-devel@gnu.org; Thu, 09 Oct 2008 11:36:54 -0400
Received: from unknown (HELO relay.cesmail.net) ([192.168.1.81])
	by c60.cesmail.net with ESMTP; 09 Oct 2008 11:36:52 -0400
Received: from [192.168.0.21] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by relay.cesmail.net (Postfix) with ESMTP id CA2F0618FDE
	for <grub-devel@gnu.org>; Thu,  9 Oct 2008 11:36:52 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1223546020.4143.1.camel@fz.local>
References: <20080801144818.GA17609@thorin> <20080801153934.GA20000@thorin>
	<CA8D6422F1E0436399F3A76CD929DE91@fz>
	<200810072124.47987.okuji@enbug.org>
	<1223546020.4143.1.camel@fz.local>
Content-Type: text/plain
Date: Thu, 09 Oct 2008 11:36:51 -0400
Message-Id: <1223566611.28088.30.camel@dv>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 (2.22.3.1-1.fc9) 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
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
X-List-Received-Date: Thu, 09 Oct 2008 15:36:56 -0000

On Thu, 2008-10-09 at 11:53 +0200, Felix Zielcke wrote:
> Am Dienstag, den 07.10.2008, 21:24 +0200 schrieb Yoshinori K. Okuji:
> > 
> > I have no objection. Sorry for a slow response.
> 
> So if I understand it right then
> `svn mv svn+ssh://svn.sv.gnu.org/grub/trunk/grub svn+ssh://svn.sv.gnu.org/grub/trunk/grub-legacy'
> should do it, inclusive saving the history?
> I just better ask before trying it out :)

Preserving history is not perfect.  I believe it's impossible to refer
to the old revisions by the new names in diff, so one would need to use
old paths for the pre-move revisions.  Anyway, "svn mv" is the
Subversion way of doing things.  If we are certain that we want to move
the repository, it's better to do it early.  It's also better to do it
when there are no unmerged branches.

I believe Okuji wanted to use a different naming scheme, that would put
"grub2" or "grub-legacy" above trunk.  You may want to check it to avoid
moving things twice.

All the above notwithstanding, I'm still skeptical about the whole
moving idea based on my experience with other projects.  Repositories
are for developers and should be used in the way that minimizes troubles
for developers rather than reduces the entry barrier for newbies.

If GRUB2 is moved in any way, I'm not sure I'll be able to keep the git
mirror at repo.or.cz up to date.  It doesn't seem that git-svn can deal
with it.  I'm going to try to keep is running, but I cannot promise it.

-- 
Regards,
Pavel Roskin


