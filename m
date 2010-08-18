Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Olcp6-0001Ez-Nv
	for mharc-grub-devel@gnu.org; Wed, 18 Aug 2010 03:12:32 -0400
Received: from [140.186.70.92] (port=48457 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Olcp2-0001Ea-Gv
	for grub-devel@gnu.org; Wed, 18 Aug 2010 03:12:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <btrotter@gmail.com>) id 1Olcp1-00038S-3y
	for grub-devel@gnu.org; Wed, 18 Aug 2010 03:12:28 -0400
Received: from mail-ey0-f169.google.com ([209.85.215.169]:35950)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <btrotter@gmail.com>) id 1Olcp0-00038F-Sr
	for grub-devel@gnu.org; Wed, 18 Aug 2010 03:12:27 -0400
Received: by eyg7 with SMTP id 7so98804eyg.0
	for <grub-devel@gnu.org>; Wed, 18 Aug 2010 00:12:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:in-reply-to
	:references:date:message-id:subject:from:to:content-type;
	bh=UlN/nsQQDhC8GGLjBjLC+qBaHsRYQqdLstjwinyUtMU=;
	b=O1z1w1hoDhF1X+Y3VmT9QQtfgUkxTAXofCoHgUtrBhDzv4I9qde9yYbmp4o6wQQ4Fm
	vtJQ8zItdS2BS5bRBKI1HOIYF1SM0BimlO7Do5xe7B1Uhr0C22oFoTc3mBBoza0fkWlD
	Q0zFqhjyJQWYPCPhmZX6ftsB8CWj9hSYeod4k=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=SU4L8TbM1f+TVXx23f0A+vn3evnwJ2lPzIXd/tyCm0s5GdoLHnTTkYvYqfBI9GldkT
	E6xIGMWqEhGYhzhRXv1ClAel5k8MHw2HQH9OQ39msjlCCDOAmjNkYAAlKuzOvtwQGj0S
	Ff1ukgIftTk38sxnCNzItetb0xoVD5lqh2Jvc=
MIME-Version: 1.0
Received: by 10.213.33.1 with SMTP id f1mr1556927ebd.62.1282115540829; Wed, 18
	Aug 2010 00:12:20 -0700 (PDT)
Received: by 10.213.34.9 with HTTP; Wed, 18 Aug 2010 00:12:20 -0700 (PDT)
In-Reply-To: <AANLkTin8fYqFLm7A4J_jSYxa5tsFhGKR99wE8LjVNZ9r@mail.gmail.com>
References: <4C698F9F.1080609@post.cz>
	<AANLkTin8fYqFLm7A4J_jSYxa5tsFhGKR99wE8LjVNZ9r@mail.gmail.com>
Date: Wed, 18 Aug 2010 16:42:20 +0930
Message-ID: <AANLkTikQNgE+ARrja6npqrRVO_DY9m2nquxF+Q92G5YE@mail.gmail.com>
From: Brendan Trotter <btrotter@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: my thoughts about grub 2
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
X-List-Received-Date: Wed, 18 Aug 2010 07:12:30 -0000

Hi,

On Wed, Aug 18, 2010 at 12:35 PM, BVK Chaitanya <bvk.groups@gmail.com> wrote:
> If you could list out specific instances of what you felt is
> difficult, then it would be a lot helpful.  A general comment like,
> "its not good or difficult" does not give any chance for improvements.

If the English language was radically changed, almost everyone that
became accustomed to the current/old version of English would become
confused and frustrated when they're confronted with the new English.
This is relatively easy to understand - radical change means
confusion, relearning/retraining and lost productivity.

The syntax used for GRUB's configuration (and the structure and
location of GRUB's configuration files) isn't really any different -
it's like a special language people use to tell GRUB what they want.
Not only was it radically changed, it became a lot more complex too.

Here's some selected excerpts from the "Configuration" section of the
(draft?) GRUB2 documentation (from
http://grub.enbug.org/Manual#head-8bd9ce00a71835c5e4a44b1ae459a8de023e55cd
):

- "Before you edit some file/entry in /boot/grub that mysteriously disappears"
- "Configuration for GRUB 2 is much different than the original GRUB."
- "A multistep configuration creation process (i.e. a configuration
for creating the configuration) might seem convoluted."
- "Certain items embed configuration information in a non-obvious way"
- "Users must depend on the configurations fed to the utilities that
generate these images to infer what they will try to do on reboot."

Of course this is an intentionally biased and misleading selection of
excerpts intended to illustrate a point of view; but can you imagine
what normal users are thinking when they try to understand GRUB2
configuration for the first time?

To make thing even worse, (if Ubuntu is a reasonable indication)
different OS distributions will add their own non-standard extras to
GRUB2 configuration (and probably add their own non-standard patches
to GRUB2's code too). This will mean that if someone learn to
configure GRUB2 on one OS distribution (with one set of extra
features) then they'll be confused if/when they shift to a different
OS distribution (with a different set of extra features); and if
anyone is silly enough to attempt to install 2 different OS
distributions on the same computer (e.g. dual boot) they'll need to be
extremely careful that the distributions don't fight over the GRUB
configuration (and screw each other up).

In my honest opinion, the design of GRUB2 should have began with the
question "What do normal users expect?". As far as I can tell, most
users expect a boot manager to be self contained (e.g. doesn't depend
on any OS for installation or configuration) and includes built-in
configuration tools that are easy to use (e.g. menu driven).

To confirm my suspicions I spent an hour or 2 doing a survey. I
started with a Google search for "boot manager", and selected each
entry in the search results for the first page and a half (before
deciding I'd spent enough time) and tried to find out about the
installation and configuration of each different boot manager.

For the following list of boot managers they all have 2 things in
common - they don't require any OS for installation, and all
configuration is done inside the boot manager itself (typically with a
simple menu driven interface):
- SyMon (http://symon.da.ru/)
- GAG (http://gag.sourceforge.net/index.html),
- Plop (http://www.plop.at/en/home.html)
- Master Booter (http://www.masterbooter.com)
- Smart Boot Manager (http://btmgr.sourceforge.net/about.htm)
- System Selector/BootManager
(http://www.bootmanager.com/uebersicht.html.en.html)
- BootIt (http://www.terabyteunlimited.com/bootit-next-generation.htm)
- Multiple Boot Manager (http://elm-chan.org/fsw/mbm/mbm_e.html)
- MATTsoft Boot Manager (http://martin.hinner.info/mbtmgr/)

I only found 3 exceptions. The first is Acronis OS Selector
(http://www.acronis.com/homecomputing/products/diskdirector/os-selector.html)
which is part of a much larger toolkit (backup/recovery, partition
management, etc). It requires a version of Windows for Installation
and configuration. OSL2000 (http://www.osloader.com/) and boot-us
(http://www.boot-us.com/) also require an OS (windows) for
installation and configuration.

The other thing I noticed is that when you it comes to
"user-friendliness" all of the boot managers (even the ones that
require an OS for installation/configuration) make GRUB2 look like an
extremely overcomplicated mess.


Cheers,

Brendan

