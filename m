Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JP3lB-0007fw-NW
	for mharc-grub-devel@gnu.org; Tue, 12 Feb 2008 17:37:53 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JP3lA-0007fQ-Np
	for grub-devel@gnu.org; Tue, 12 Feb 2008 17:37:52 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JP3l8-0007eU-TL
	for grub-devel@gnu.org; Tue, 12 Feb 2008 17:37:52 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JP3l8-0007eP-LD
	for grub-devel@gnu.org; Tue, 12 Feb 2008 17:37:50 -0500
Received: from c60.cesmail.net ([216.154.195.49])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1JP3l8-00009k-7r
	for grub-devel@gnu.org; Tue, 12 Feb 2008 17:37:50 -0500
Received: from unknown (HELO relay.cesmail.net) ([192.168.1.81])
	by c60.cesmail.net with ESMTP; 12 Feb 2008 17:37:49 -0500
Received: from [192.168.1.21] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by relay.cesmail.net (Postfix) with ESMTP id 4AE4C619058
	for <grub-devel@gnu.org>; Tue, 12 Feb 2008 17:37:49 -0500 (EST)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <200802120823.47250.okuji@enbug.org>
References: <20080212005113.nlirwi2ko4gkg80s@webmail.spamcop.net>
	<200802120823.47250.okuji@enbug.org>
Content-Type: text/plain
Date: Tue, 12 Feb 2008 17:37:48 -0500
Message-Id: <1202855868.20992.13.camel@dv>
Mime-Version: 1.0
X-Mailer: Evolution 2.12.3 (2.12.3-1.fc8) 
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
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
X-List-Received-Date: Tue, 12 Feb 2008 22:37:52 -0000

On Tue, 2008-02-12 at 08:23 +0100, Yoshinori K. Okuji wrote:
> On Tuesday 12 February 2008 06:51, Pavel Roskin wrote:
> > Hello!
> >
> > All grub binaries installed in $prefix/bin and $prefix/sbin start with
> > "grub-" except mbchk and update-grub.  mbchk is probably not meant to
> > be grub specific, but update-grub is.
> >
> > I think it would be logical to rename update-grub to grub-update. 
> > Objections?
> 
> If you rename it, I want to select a more appropriate name, such as 
> grub-update-config. The current name doesn't tell me what it will update.

Fine with me.

-- 
Regards,
Pavel Roskin


