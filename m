Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NSkpX-0002vH-L0
	for mharc-grub-devel@gnu.org; Thu, 07 Jan 2010 00:22:43 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NSkpW-0002so-CB
	for grub-devel@gnu.org; Thu, 07 Jan 2010 00:22:42 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NSkpR-0002mO-CH
	for grub-devel@gnu.org; Thu, 07 Jan 2010 00:22:42 -0500
Received: from [199.232.76.173] (port=48275 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NSkpR-0002m8-6B
	for grub-devel@gnu.org; Thu, 07 Jan 2010 00:22:37 -0500
Received: from mail-vw0-f176.google.com ([209.85.212.176]:61883)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jordan.uggla@gmail.com>) id 1NSkpQ-0003yH-S7
	for grub-devel@gnu.org; Thu, 07 Jan 2010 00:22:37 -0500
Received: by vws6 with SMTP id 6so5859905vws.14
	for <grub-devel@gnu.org>; Wed, 06 Jan 2010 21:22:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:from:date:message-id:subject:to:content-type;
	bh=JgDR8Hgb7u3YhDHdMJbuq67mIHyMjFITYv1CVAMhQeg=;
	b=dQLKCJVqie9WDKKAEL5SvyWWehbWB95Pc9JD+PMu2c7Loa59BeOpTycDd/mDLEnlt8
	Zrom826MemgkmMySkUyCXOAAw7DqEiX0sc+pJhnYbXcusXaBYpFg+Sjxk67PoIIs1QNG
	S+R5WH99TFVsoKIgSFGcSAqCZe3CDTLwvbr6c=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type;
	b=M2wEiGng1FKyb4rY+uNgAtValDbF+la7hqh4LcYKVmvJe+jSWzeTYtDKx1l3hrKY8Q
	OsQJDhwDzu+fMTiifh8/XJ3kpo25Xh8j64aGQlyFzFD0t506nDwQV5aa6EHsSrOTCvFU
	1VkbS9Y0BTLQPM+3iucVIcC9eSsKegdGGSgjg=
MIME-Version: 1.0
Received: by 10.220.121.155 with SMTP id h27mr2791183vcr.80.1262841755270; 
	Wed, 06 Jan 2010 21:22:35 -0800 (PST)
In-Reply-To: <20100105110855.GD5847@riva.ucam.org>
References: <4B295EF3.6050401@gmail.com> <20100105110855.GD5847@riva.ucam.org>
From: Jordan Uggla <jordan.uggla@gmail.com>
Date: Wed, 6 Jan 2010 21:22:15 -0800
Message-ID: <9dd6c8711001062122r7a8ac7d0ne9058e1380763159@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Problems with grub-reboot/savedefault/default=saved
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
X-List-Received-Date: Thu, 07 Jan 2010 05:22:42 -0000

On Tue, Jan 5, 2010 at 3:08 AM, Colin Watson <cjwatson@ubuntu.com> wrote:
>> 2: Setting GRUB_DEFAULT=saved in /etc/default/grub also enables savedefault
>> functionality. There are many people who would want to use grub-reboot and
>> grub-set-default without savedefault. The second patch adds a separate
>> variable, GRUB_SAVEDEFAULT, for enabling savedefault.
>
> How would this interact with setting GRUB_DEFAULT to something other
> than "saved", and doesn't 00_header.in also need to be changed to
> actually use the saved entry (it won't be used unless you have
> GRUB_DEFAULT=saved)?

That's correct. Perhaps GRUB_SAVEDEFAULT=true should imply GRUB_DEFAULT=saved?

( if [ "x${GRUB_DEFAULT}" = "xsaved"  -o x${GRUB_SAVEDEFAULT} =
"xtrue" ] ; then GRUB_DEFAULT='${saved_entry}' ;  )

> In my mind, GRUB_DEFAULT was overloaded for this for a good reason; but
> perhaps I'm simply not understanding what you mean, so would you mind
> explaining further how you'd like to see the whole thing laid out?

I am not set on a single layout ( I'd like input from others on
exactly how this should work ). But I do think that it should be
possible to use utilities like grub-set-default and grub-reboot
without also enabling savedefault. As an example use case:

Jane has a server with two boot options, one is a well tested, known
working, configuration and the other is a system for experimenting.
When she has physical access to the server she can select the
experimental option and if anything goes wrong she can reboot into the
stable configuration if needed. When she is administering the server
remotely though, she needs to be sure that she won't completely lose
access to the server if the experimental system fails to boot ( or
bring up the network connection / ssh properly ).

Because of this problem, Jane always wants the safe configuration to
be the default so that if anything goes wrong she can simply power
cycle the machine and fix things from the working system ( I'm not
sure why it's so common that people have the ability to remotely power
cycle but no remote access the console to be able to use the grub
menu, but every person I have talked to that uses grub-reboot is in
such a situation ). If she is in the safe configuration and wants to
remotely switch to the experimental one she uses grub-reboot to
temporarily change the default. Note that she never wants to change
the default permanently, but that's what savedefault will do if she
selects the experimental boot option from the grub menu ( rather than
grub-reboot ) and safedefault is being used.

I would guess, though I have no data to back it up, that in fact most
grub-reboot users do not want to use savedefault.

>> 5: Since grub2 uses menu entry titles for savedefault instead of numbers,
>> the default kernel booted won't be changed when the user installs a new
>> kernel. Using titles instead of numbers is good, but an unfortunate
>> consequence that users may not realize ( and was not true with savedefault
>> in grub-legacy ) is that if users set GRUB_SAVEDEFAULT=true they will never
>> actually boot any updated kernels unless they select them manually at the
>> grub menu. This could lead to not getting security updates for the kernel,
>> and with major upgrades could cause serious problems when the old kernel
>> doesn't work with newer userland components like Xorg. I can't think of a
>> good way to solve this problem.
>
> IIRC GRUB Legacy (or at least Debian's update-grub, once upon a time)
> handled this by having a special "default" entry at the top of the Linux
> kernel list. Would it be worth introducing this to grub-mkconfig?

Recently Vladimir has talked about having submenus ( one debian menu
with separate kernel versions in a submenu for instance ) which will
probably help solve this problem.
-- 
Jordan Uggla ( Jordan_U on irc.freenode.net )


