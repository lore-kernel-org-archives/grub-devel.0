Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NiV9j-0004ft-0K
	for mharc-grub-devel@gnu.org; Fri, 19 Feb 2010 10:52:39 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NiV9d-0004f5-Ju
	for grub-devel@gnu.org; Fri, 19 Feb 2010 10:52:33 -0500
Received: from [140.186.70.92] (port=50965 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NiV9b-0004eM-MR
	for grub-devel@gnu.org; Fri, 19 Feb 2010 10:52:32 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <richardvoigt@gmail.com>) id 1NiV9b-0008QF-6y
	for grub-devel@gnu.org; Fri, 19 Feb 2010 10:52:31 -0500
Received: from fg-out-1718.google.com ([72.14.220.156]:52058)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <richardvoigt@gmail.com>) id 1NiV9a-0008PL-W2
	for grub-devel@gnu.org; Fri, 19 Feb 2010 10:52:31 -0500
Received: by fg-out-1718.google.com with SMTP id 19so294959fgg.12
	for <grub-devel@gnu.org>; Fri, 19 Feb 2010 07:52:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=Ajh5RxoIhq/GKbY5QUz7cryMrOLMvmafXGnY60PB9/M=;
	b=FqYhiz07OU1w20xfKfOT2/ZKZLdH9y6/j0MGgPSQ0rChOfkFBm6p1pjuNqiyNAp7yI
	Xu6NxzR7LyU6QQfQ0trknpIOne+CNBBDPeQ8p25ml8P0S4zNDEpI0PdGPrl94sHr8kul
	lGwnzI89vUSkUZE61MuBcEFWZ9uZv076qXAxs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=c717/WvNATFJ3CqnsXM9PY03FCjV7sX6axkqzyen8oxFCpmIwOq2QOAWv4TffNfNxQ
	v2bTn4kK2LkWWhhk/79Qb993QbThbbuAVN6HsETpHjbrd4kFgz32gyv1SI9wx0QvnzzQ
	5lG70RjzuP7K/Qw/EFCdLZCyQvbdC30IFHBAs=
MIME-Version: 1.0
Received: by 10.239.187.82 with SMTP id k18mr1290998hbh.5.1266594744821; Fri, 
	19 Feb 2010 07:52:24 -0800 (PST)
In-Reply-To: <fecbf8581002180224id69f632h25de19c656c4f8e0@mail.gmail.com>
References: <fecbf8581002180224id69f632h25de19c656c4f8e0@mail.gmail.com>
Date: Fri, 19 Feb 2010 09:52:24 -0600
Message-ID: <2e59e6971002190752x2ade2d1dp565f4de33785779c@mail.gmail.com>
From: "richardvoigt@gmail.com" <richardvoigt@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Lead-up message 'Welcome to GRUB!' inverted text printed
	lowlevel via BIOS ?!?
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
X-List-Received-Date: Fri, 19 Feb 2010 15:52:34 -0000

On Thu, Feb 18, 2010 at 4:24 AM, Robo L <robo.om1ld@gmail.com> wrote:
> Hi All
> I have a problem with remove the message "Welcome to GRUB!" in text Mode.
> In source 1.96 I remove Welcome text message, when call function
> grub_printf().
> In gfx mod is all OK, but If I not initialize gfx mode grub steel show
> "Welcome to GRUB!" inverted (black on white)
> I mean, that Grub print via lowlevel printig (int 0x10) with proprietary
> string data.
> Please can You tell me what is a reason? How is a solution? Is it a correct
> by the licence?

The license does not allow you to install or run GRUB on a computer
without telling the user, if that's what you're after.

The license lets you remove the welcome message, but you still MUST
inform the user of their GPL rights to the copy of GRUB you've given
them (and if you are using a copy of GRUB modified to remove the
welcome message, then you are responsible for meeting the GPL source
code copy requirements yourself, and can't simply direct users to an
official download page).


>
> Many thanks
> Robo
> --
> -----------------------------------------
> E=mc2
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>


