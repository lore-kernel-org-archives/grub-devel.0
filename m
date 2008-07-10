Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KGzxk-0007ph-GG
	for mharc-grub-devel@gnu.org; Thu, 10 Jul 2008 13:29:48 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KGzxi-0007pT-CM
	for grub-devel@gnu.org; Thu, 10 Jul 2008 13:29:46 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KGzxg-0007pF-1W
	for grub-devel@gnu.org; Thu, 10 Jul 2008 13:29:45 -0400
Received: from [199.232.76.173] (port=40845 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KGzxf-0007pC-Rm
	for grub-devel@gnu.org; Thu, 10 Jul 2008 13:29:43 -0400
Received: from c60.cesmail.net ([216.154.195.49]:43350)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1KGzxf-0001VW-9K
	for grub-devel@gnu.org; Thu, 10 Jul 2008 13:29:43 -0400
Received: from unknown (HELO relay.cesmail.net) ([192.168.1.81])
	by c60.cesmail.net with ESMTP; 10 Jul 2008 13:29:41 -0400
Received: from [192.168.10.158] (72-165-98-67.dia.static.qwest.net
	[72.165.98.67])
	by relay.cesmail.net (Postfix) with ESMTP id 2D92B4F1869
	for <grub-devel@gnu.org>; Thu, 10 Jul 2008 13:29:41 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <ca0f59980807100931k683d60edpccc8ba80d231a7f4@mail.gmail.com>
References: <48762C0A.9060201@isaac.cedarswampstudios.org>
	<20080710114900.jom7clri80oswosk-cebfxv@webmail.spamcop.net>
	<4876323D.6020703@isaac.cedarswampstudios.org>
	<ca0f59980807100931k683d60edpccc8ba80d231a7f4@mail.gmail.com>
Content-Type: text/plain
Date: Thu, 10 Jul 2008 13:29:40 -0400
Message-Id: <1215710980.5054.14.camel@rd>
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
X-List-Received-Date: Thu, 10 Jul 2008 17:29:46 -0000

On Fri, 2008-07-11 at 00:31 +0800, Bean wrote:

> It have switched to svn now, cvs is not updated anymore.

Can we turn CVS off?  We could remove all files as the first step.

> But there is
> a small issue, email notification is not working at the moment, you
> need to run svn update once in a while to discover new commits.

If the admins (Marco and Okuji) cannot turn it on, somebody should talk
to the Savannah operators.

>  Is
> there similar function in the git mirror ? Perhaps we can use that
> until  svn notification works.

There is no such function.  Somebody could write a cron script that
would check the Subversion repository and send messages for new commits.
But such things is not my strong side.  I'll appreciate if somebody else
does it.

-- 
Regards,
Pavel Roskin


