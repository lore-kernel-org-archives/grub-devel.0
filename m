Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MtXwD-0002EO-Jm
	for mharc-grub-devel@gnu.org; Thu, 01 Oct 2009 22:32:05 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MtXwB-0002E4-JJ
	for grub-devel@gnu.org; Thu, 01 Oct 2009 22:32:03 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MtXw6-0002Dg-4K
	for grub-devel@gnu.org; Thu, 01 Oct 2009 22:32:02 -0400
Received: from [199.232.76.173] (port=33720 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MtXw5-0002Dd-Um
	for grub-devel@gnu.org; Thu, 01 Oct 2009 22:31:57 -0400
Received: from mail-fx0-f205.google.com ([209.85.220.205]:39143)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <richardvoigt@gmail.com>) id 1MtXw5-0003Zn-Iq
	for grub-devel@gnu.org; Thu, 01 Oct 2009 22:31:57 -0400
Received: by fxm1 with SMTP id 1so615544fxm.31
	for <grub-devel@gnu.org>; Thu, 01 Oct 2009 19:31:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=b8p+FokN1EGMsf1lvfo26pdNpOiDH2BhYgk/ZaVoLVU=;
	b=OqXn5l3OOod4he+o9GnZBBTe77VauBMkZ7TPaptkwfAjTffy8WvsU8UCQ9IHZ85m9Z
	5Rr4qEPr4xTA25tlYxR2mHecyrWGIRnZEZEcUBEo/Y9w1CTSwrBI4nJ+hDDkaOkZsyds
	xPC9ZXJD48s8vhmJ7YNYmsmB0QmLZwaOQSL4c=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=xR4ZIYuMjhFqbedZRiVqg553eBZQ13rJA6HlPRCOkXhaq03vkZ7E5tix7pmLKnaJc3
	YiDvhE61pLwm+HdyUp97c+5/syfGlUsypc7gR9OTYToV0DQ8Cl459uqOuTEFqwkEEUQ0
	XbZQGTKI/pvyT+88Y+M7h8UMKFkaARPLfN73E=
MIME-Version: 1.0
Received: by 10.239.145.18 with SMTP id q18mr192106hba.120.1254450715398; Thu, 
	01 Oct 2009 19:31:55 -0700 (PDT)
In-Reply-To: <20090930225430.GX13423@riva.ucam.org>
References: <20090930225430.GX13423@riva.ucam.org>
Date: Thu, 1 Oct 2009 21:31:55 -0500
Message-ID: <2e59e6970910011931r6e8051a3qd74a316111603e8e@mail.gmail.com>
From: "richardvoigt@gmail.com" <richardvoigt@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Create environment block safely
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
X-List-Received-Date: Fri, 02 Oct 2009 02:32:03 -0000

On Wed, Sep 30, 2009 at 5:54 PM, Colin Watson <cjwatson@ubuntu.com> wrote:
> If grub-editenv create is interrupted, it's theoretically possible for
> it to create an incomplete block that future grub-editenv calls won't
> recognise. It would be better for it to atomically create either a
> complete block or nothing. Any objections?

Be aware that this may lose security settings.  Write-in-place is also
different wrt hard links, but it would be pretty odd for that file to
have additional hard links.

You might also need to check for the alternate name, in case the
operation failed after writing the new content and unlinking the old
file, but before renaming the new file.


