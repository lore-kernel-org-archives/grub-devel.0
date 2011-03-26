Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q3NXc-00061x-Pg
	for mharc-grub-devel@gnu.org; Sat, 26 Mar 2011 03:04:08 -0400
Received: from [140.186.70.92] (port=41743 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q3NXX-0005xF-TW
	for grub-devel@gnu.org; Sat, 26 Mar 2011 03:04:05 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jordan.uggla@gmail.com>) id 1Q3NXQ-0003OL-0f
	for grub-devel@gnu.org; Sat, 26 Mar 2011 03:03:57 -0400
Received: from mail-vx0-f169.google.com ([209.85.220.169]:58102)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jordan.uggla@gmail.com>) id 1Q3NXP-0003OH-UA
	for grub-devel@gnu.org; Sat, 26 Mar 2011 03:03:55 -0400
Received: by vxk20 with SMTP id 20so1065675vxk.0
	for <grub-devel@gnu.org>; Sat, 26 Mar 2011 00:03:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc:content-type;
	bh=K41Tvh8Joo5sVms+e9atPNIF9OVmWxBVYpShwiPOkOA=;
	b=Mrp5Ml4opnQqFSq70tuuDwirPUoEPytbPE6NZZGyA6DotgnRHSMp6wQmZA2gGsbWW9
	D5kZ5rkAvB+BAAh4d8cnwaA7lfN1+KzJasHYreMC9QblJ/JJRUg+ysKc7bQFL5VQhZhs
	Ex7Wc8tNvISbj59INNtDI3kLj0F7L/RXPfZuk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc:content-type;
	b=CAudvHDe80sc26npr97IUCunVF+S5UPq6BBdRf4gOvjGeqMvvZWUhcgqYZJ8bTpBVx
	6yhCcdZjzJc+m7XEpcFzn7IWeoLty07DTVHk3mJ4jMwpX1sttFlcwfwHTbaFcZM1PZ0i
	7CzbGjkO96qV5KOdhBD+kon6EhJCRISM0rcsg=
Received: by 10.52.89.142 with SMTP id bo14mr2188894vdb.299.1301123035151;
	Sat, 26 Mar 2011 00:03:55 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.52.166.164 with HTTP; Sat, 26 Mar 2011 00:03:34 -0700 (PDT)
In-Reply-To: <239CEBDEE83EB949A48B6DB812AA19F602C47A30@ex2.zuv.uni-muenchen.de>
References: <239CEBDEE83EB949A48B6DB812AA19F602C47A30@ex2.zuv.uni-muenchen.de>
From: Jordan Uggla <jordan.uggla@gmail.com>
Date: Sat, 26 Mar 2011 00:03:34 -0700
Message-ID: <AANLkTik7AjtVWjFL=XnabJGR73cr39ZZfPet9bCaXRfo@mail.gmail.com>
To: Treutwein Bernhard <Bernhard.Treutwein@verwaltung.uni-muenchen.de>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.220.169
Cc: grub-devel@gnu.org
Subject: Re: Full documentation for GRUB2
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 26 Mar 2011 07:04:05 -0000

On Thu, Mar 24, 2011 at 8:06 AM, Treutwein Bernhard
<Bernhard.Treutwein@verwaltung.uni-muenchen.de> wrote:
> Hi Bill & Robert,
>
> [...]
>> > Is there some complete official documentation of GRUB2, or is GRUB2 full
>> > documentation only in source code?;-)
>>
>> I think the Grub2 developers would welcome volunteers to help write
>> documentation.
>
> this is kind of a hen & egg problem.
>
> I would love to help improving the documentation (as I did already for
> Grub Legacy), but I have no idea where to start. Currently I see that
> the "official" Grub Manual is in a difficult state. It appears to me
> that it is a copy of the Grub Legacy manual, where some parts are
> updated others are plainly wrong (due to being only copied), e.g.
> the remark in the second paragraph of chapter 3 Installation
> http://www.gnu.org/software/grub/manual/grub.html#Installation
> where it is stated that you could install grub by running grub
> itself from a floppy, which isn't possible with Grub 2 anymore.
>
> I have no idea how I can find out how to use modules where I
> have to guess how to use them. There was a nice remark on
> by phcoder on the request list that there are usb mass storage
> and uhci & ehci modules, which I tried and I was able to confirm
> that insmod'ing uhci.mod and usbms.mod on a system, which is not
> able to boot via bios from usb, enabled this system to boot
> from usb by chainloading (usb0)+1. But it is very time consuming
> and frustrating to experiment with different modules just for
> documentation.
>
> How can I find out more information about the modules?

The best way to find out information is probably to ask in #grub on
irc.freenode.net. If nobody is around (or you prefer email) then ask
specific questions on grub-devel (since this is an effort to develop
better documentation rather than simple end user support which would
be more appropriate for help-grub). Any contribution to the
documentation is extremely welcome and I'd personally love to help so
you may ping me (Jordan_U) in #grub at any time if you have a
question.

>
> Is digging into the source an option, is documentation available
> there in comments? I was not able to browse source in Savannah's
> Bazaar since this option is apparently broken?

You can browse the source online via the launchpad mirror:
http://bazaar.launchpad.net/~vcs-imports/grub/grub2-bzr/files .

-- 
Jordan Uggla (Jordan_U on irc.freenode.net)

