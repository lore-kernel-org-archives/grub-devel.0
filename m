Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KHNKM-0000m2-F8
	for mharc-grub-devel@gnu.org; Fri, 11 Jul 2008 14:26:42 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KHNKK-0000kZ-EC
	for grub-devel@gnu.org; Fri, 11 Jul 2008 14:26:40 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KHNKJ-0000kI-Pc
	for grub-devel@gnu.org; Fri, 11 Jul 2008 14:26:40 -0400
Received: from [199.232.76.173] (port=37030 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KHNKJ-0000kF-LP
	for grub-devel@gnu.org; Fri, 11 Jul 2008 14:26:39 -0400
Received: from c60.cesmail.net ([216.154.195.49]:61152)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1KHNKJ-0002cX-97
	for grub-devel@gnu.org; Fri, 11 Jul 2008 14:26:39 -0400
Received: from unknown (HELO relay.cesmail.net) ([192.168.1.81])
	by c60.cesmail.net with ESMTP; 11 Jul 2008 14:26:38 -0400
Received: from [192.168.0.21] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by relay.cesmail.net (Postfix) with ESMTP id E4B5B4F1869
	for <grub-devel@gnu.org>; Fri, 11 Jul 2008 14:26:37 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <ca0f59980807101220oa22ff4t3ef70b234f341e65@mail.gmail.com>
References: <48762C0A.9060201@isaac.cedarswampstudios.org>
	<20080710114900.jom7clri80oswosk-cebfxv@webmail.spamcop.net>
	<4876323D.6020703@isaac.cedarswampstudios.org>
	<ca0f59980807100931k683d60edpccc8ba80d231a7f4@mail.gmail.com>
	<1215710980.5054.14.camel@rd>
	<ca0f59980807101220oa22ff4t3ef70b234f341e65@mail.gmail.com>
Content-Type: text/plain
Date: Fri, 11 Jul 2008 14:26:37 -0400
Message-Id: <1215800797.29731.16.camel@dv>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 (2.22.3.1-1.fc9) 
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] GRUB Loading message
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
X-List-Received-Date: Fri, 11 Jul 2008 18:26:40 -0000

On Fri, 2008-07-11 at 03:20 +0800, Bean wrote:
> On Fri, Jul 11, 2008 at 1:29 AM, Pavel Roskin <proski@gnu.org> wrote:
> > There is no such function.  Somebody could write a cron script that
> > would check the Subversion repository and send messages for new commits.
> > But such things is not my strong side.  I'll appreciate if somebody else
> > does it.

> I google it a bit, it seems git can send email notification. There is
> a script /usr/share/doc/git-core/contrib/hooks/post-receive-email, you
> can copy it to the .git/hooks/post-receive. You also need to setup a
> few variables using git-config.

git can send notifications, but I would prefer that we use standard
mechanisms and don't rely on the git mirror.  I don't have a server I
can keep online at all times.  It may be OK for the git mirror, but I
would hate to see notifications delayed because of that.

-- 
Regards,
Pavel Roskin


