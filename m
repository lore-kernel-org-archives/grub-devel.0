Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JOr8U-00023D-UO
	for mharc-grub-devel@gnu.org; Tue, 12 Feb 2008 04:09:06 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JOr8R-0001xv-Fg
	for grub-devel@gnu.org; Tue, 12 Feb 2008 04:09:03 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JOr8P-0001vo-M6
	for grub-devel@gnu.org; Tue, 12 Feb 2008 04:09:02 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JOr8P-0001vW-EU
	for grub-devel@gnu.org; Tue, 12 Feb 2008 04:09:01 -0500
Received: from smtp8-g19.free.fr ([212.27.42.65])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fpiat@bigfoot.com>) id 1JOr8P-0007g5-6c
	for grub-devel@gnu.org; Tue, 12 Feb 2008 04:09:01 -0500
Received: from smtp8-g19.free.fr (localhost [127.0.0.1])
	by smtp8-g19.free.fr (Postfix) with ESMTP id 4E14217F522
	for <grub-devel@gnu.org>; Tue, 12 Feb 2008 10:09:00 +0100 (CET)
Received: from [192.168.0.20] (klabs.be [82.224.65.140])
	by smtp8-g19.free.fr (Postfix) with ESMTP id F3B1E17F540
	for <grub-devel@gnu.org>; Tue, 12 Feb 2008 10:08:59 +0100 (CET)
From: Franklin PIAT <fpiat@bigfoot.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <200802120823.47250.okuji@enbug.org>
References: <20080212005113.nlirwi2ko4gkg80s@webmail.spamcop.net>
	<200802120823.47250.okuji@enbug.org>
Content-Type: text/plain
Date: Tue, 12 Feb 2008 10:09:00 +0100
Message-Id: <1202807340.5459.30.camel@solid.paris.klabs.be>
Mime-Version: 1.0
X-Mailer: Evolution 2.12.3 
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: Rename update-grub to grub-update?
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
X-List-Received-Date: Tue, 12 Feb 2008 09:09:03 -0000

I had't read this thread when I posted my email "comments
about /etc/default/grub"

On Tue, 2008-02-12 at 08:23 +0100, Yoshinori K. Okuji wrote:
> On Tuesday 12 February 2008 06:51, Pavel Roskin wrote:
> > All grub binaries installed in $prefix/bin and $prefix/sbin start with
> > "grub-" except mbchk and update-grub.  mbchk is probably not meant to
> > be grub specific, but update-grub is.
> >
> > I think it would be logical to rename update-grub to grub-update. 
> > Objections?
> 
> If you rename it, I want to select a more appropriate name, such as 
> grub-update-config. The current name doesn't tell me what it will update.

What about renaming /etc/default/grub as /etc/grub-update-config.cfg ?

Franklin




