Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FbylG-0002Cr-8p
	for mharc-grub-devel@gnu.org; Fri, 05 May 2006 07:46:18 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FbylD-0002CF-IH
	for grub-devel@gnu.org; Fri, 05 May 2006 07:46:15 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FbylB-0002C3-9V
	for grub-devel@gnu.org; Fri, 05 May 2006 07:46:14 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FbylB-0002C0-5i
	for grub-devel@gnu.org; Fri, 05 May 2006 07:46:13 -0400
Received: from [194.109.24.22] (helo=smtp-vbr2.xs4all.nl)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FbylK-0004Vg-3J
	for grub-devel@gnu.org; Fri, 05 May 2006 07:46:22 -0400
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr2.xs4all.nl (8.13.6/8.13.6) with ESMTP id k45BkBiu073041
	for <grub-devel@gnu.org>; Fri, 5 May 2006 13:46:11 +0200 (CEST)
	(envelope-from mgerards@xs4all.nl)
Mail-Copies-To: mgerards@xs4all.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <200605042234.53201.okuji@enbug.org>
From: Marco Gerards <mgerards@xs4all.nl>
Date: Fri, 05 May 2006 13:48:15 +0200
In-Reply-To: <200605042234.53201.okuji@enbug.org> (Yoshinori K. Okuji's
	message of "Thu, 4 May 2006 22:34:53 +0200")
Message-ID: <87ejz8n14w.fsf@xs4all.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
Subject: Re: update on the planning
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
X-List-Received-Date: Fri, 05 May 2006 11:46:16 -0000

"Yoshinori K. Okuji" <okuji@enbug.org> writes:

> As in the plan, I would like to stabilize GRUB 2 at 1.96. This means that we 
> will not introduce any incompatibility after November (from the users' point 
> of view). Currently, I'm going to apply the same policy as GRUB 1.90-1.96, 
> that is, we still accept new features but not incompatible changes. So, if 
> you want to change anything, you must propose (and implement) it before 
> November.

Eventually this has to happen if we want people to use GRUB 2.  So I
agree with that.  It's to soon for me to determine if November is
reasonable or not.  But if we want to pick a date, this date is as
good as any.  At least it is not too soon or late for my feeling.

> Do you agree with this policy? This is just a plan, so I can change it, if you 
> don't like.

Sure.

> After 1.96, my plan is not clear yet. Now is too early to discuss this.

For me it will mean that scripting should be finished soon.  At least
the rough work and functionality.  Same for networking interfaces, the
GUI layering splitup and we have to determine before that what should
be a command and what should go into a variable.  But let's not
discuss this right here, right now.

I am just telling you I would focus on this so GRUB for the users its
perspective will stabilize.  So after the networking work, I will focus
less on actual feature and more on frameworking and general design
issues we talked about earlier.

--
Marco



