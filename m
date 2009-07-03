Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MMmbw-0000xf-6R
	for mharc-grub-devel@gnu.org; Fri, 03 Jul 2009 13:31:44 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MMmbu-0000uX-A7
	for grub-devel@gnu.org; Fri, 03 Jul 2009 13:31:42 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MMmbp-0000ma-O8
	for grub-devel@gnu.org; Fri, 03 Jul 2009 13:31:41 -0400
Received: from [199.232.76.173] (port=48782 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MMmbp-0000mV-KE
	for grub-devel@gnu.org; Fri, 03 Jul 2009 13:31:37 -0400
Received: from c60.cesmail.net ([216.154.195.49]:51295)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1MMmbp-0000rm-2o
	for grub-devel@gnu.org; Fri, 03 Jul 2009 13:31:37 -0400
Received: from unknown (HELO smtprelay2.cesmail.net) ([192.168.1.112])
	by c60.cesmail.net with ESMTP; 03 Jul 2009 13:31:27 -0400
Received: from [192.168.0.22] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by smtprelay2.cesmail.net (Postfix) with ESMTPSA id 34C5334C6A
	for <grub-devel@gnu.org>; Fri,  3 Jul 2009 13:39:13 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <4A4D6409.3000905@earthlink.net>
References: <4A4D1670.3040709@t-online.de> <1246567148.20370.5.camel@mj>
	<4A4D6409.3000905@earthlink.net>
Content-Type: text/plain
Date: Fri, 03 Jul 2009 13:31:26 -0400
Message-Id: <1246642286.29642.29.camel@mj>
Mime-Version: 1.0
X-Mailer: Evolution 2.26.2 (2.26.2-1.fc11) 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] add a snapshot version string to GRUB title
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
X-List-Received-Date: Fri, 03 Jul 2009 17:31:42 -0000

On Thu, 2009-07-02 at 21:51 -0400, BandiPat wrote:

> But again, why not put a freeze on adding things, just fix the bugs so 
> you can release a stable version number for those squeamish about using svn?

Fine with me.  I think GRUB is in a pretty good state now for a release.

Perhaps I would still add the file access patch in LUA (without the
ad-hoc multi-file operations), as LUA is not the core functionality and
it's quite useless without file operations.  Having that functionality
in GRUB 1.97 would help start developing LUA programs for GRUB that
don't require a subversion snapshot.

The already posted USB patches should be reviewed and applied too, but
we should not promise full USB support in 1.97.

-- 
Regards,
Pavel Roskin


