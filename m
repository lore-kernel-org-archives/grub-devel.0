Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Onmbh-0002mD-QL
	for mharc-grub-devel@gnu.org; Tue, 24 Aug 2010 02:03:37 -0400
Received: from [140.186.70.92] (port=47550 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Onmbe-0002lV-6H
	for grub-devel@gnu.org; Tue, 24 Aug 2010 02:03:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <jordan.uggla@gmail.com>) id 1Onmbc-0007O7-Aw
	for grub-devel@gnu.org; Tue, 24 Aug 2010 02:03:33 -0400
Received: from mail-vw0-f41.google.com ([209.85.212.41]:64345)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <jordan.uggla@gmail.com>) id 1Onmbc-0007O2-7r
	for grub-devel@gnu.org; Tue, 24 Aug 2010 02:03:32 -0400
Received: by vws16 with SMTP id 16so175175vws.0
	for <grub-devel@gnu.org>; Mon, 23 Aug 2010 23:03:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:mime-version:received:from:date
	:message-id:subject:to:content-type;
	bh=7UddUL2eaVhOMkssaNVBE3QNmWOVymMRtFhSxymOPNA=;
	b=CtV9YHs9DUXt5QtH8qQcCVBINtaadL6NadTByVK7fn0yJcbI2vMgVFE6rKgIL9BS1o
	14rBxxBnsldOPNeLBJewfhoPIroPYVRJ+Ceyp+FFm8yGKPqEEn2LJG852nBbw8nNxY0w
	GnE5wq720yVcbkd8l3ntST/lcAlWWYsP03Hes=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:from:date:message-id:subject:to:content-type;
	b=or9mmhd0M5ua0O20r2o7ANY3s7a6UAmpT+CcfBGHiYdeyzYEE0moqO5xv3urPMxFiY
	Lx1WdkzmsRncZTgZYc5v0H+lXg2O09rd3FA5hfF1cpEur03BJx8uPTQUyXh9mCrLSs4Z
	2e5AH+3bOkTCs0V6m4aoL3a6XyavK76n9BMaY=
Received: by 10.220.62.197 with SMTP id y5mr3846452vch.143.1282629811159; Mon,
	23 Aug 2010 23:03:31 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.220.121.148 with HTTP; Mon, 23 Aug 2010 23:03:11 -0700 (PDT)
From: Jordan Uggla <jordan.uggla@gmail.com>
Date: Mon, 23 Aug 2010 23:03:11 -0700
Message-ID: <AANLkTimoAULKAuVC82H8QwfYcYW3-_at=zGFKMnh_0Hk@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Syntax options for dynamic menu generation in grub-script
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
X-List-Received-Date: Tue, 24 Aug 2010 06:03:36 -0000

There has been some discussion recently on IRC about how to implement
dynamic menu generation in grub-script, and I think the discussion is
worth moving to the mailing list as whatever option we choose we will
be stuck supporting for a long time to come.

Dynamic menu generation basically means that "menuentry" will become a
true command that can be executed from loops / conditional statements
and that the resulting menu entry can be different depending on
different circumstances. For instance, you could detect all GNU/Linux
installations on a computer at boot and generate menu entries for
every kernel image found, passing the detected UUID for the root=
statement in the kernel parameters (see osdetect.cfg from bvk's
osdetect bzr branch which does this as well as detecting other OSs).

Two main options for the syntax of the menuentry command have been
fleshed out so far:

1. In the first, menu entries act very similar to functions, passing
variables like the kernel image path via positional parameters ( $1
being the title of the menu entry ). As an example, here is how you
could generate a menu for choosing among detected grub2 installations
with this syntax:

for core in (*)/boot/grub/core.img; do
  # Extract just the device portion from the path to the core.img
  regexp -s device '^(\(.-\))' $core

  menuentry "Load $core" $device $core {
    device=$2
    core=$3

    root=$device
    multiboot $core
  }
done

An example menu entry created by this code would be titled "Load
(hd0,1)/boot/grub/core.img" and if you pressed 'e' to view the source
you would see:

 +--------------------------------------------------------------------------+
 | setparams "Load (hd0,1)/boot/grub/core.img" (hd0,1) (hd0,1)/boot/grub c\ |
 | ore.img                                                                  |
 |                                                                          |
 | device=$2                                                                |
 | core=$3                                                                  |
 |                                                                          |
 | root=$device                                                             |
 | multiboot $core                                                          |
 |                                                                          |
 |                                                                          |
 |                                                                          |
 +--------------------------------------------------------------------------+


This is basically implemented right now.

2. The other option would be to pass the source of the menu entry as a
regular string, using normal shell syntax to construct this string. An
implementation of the same example would be:

for core in (*)/boot/grub/core.img; do
  # Extract just the device portion from the path to the core.img
  regexp -s device '^(\(.-\))' $core

  menuentry "Load $core" --source "
    root=$device
    multiboot $core
  "
done

And the resulting menu entry would show up in grub's menu entry editor as:

 +--------------------------------------------------------------------------+
 | root=(hd0,1)                                                             |
 | multiboot (hd0,1)/boot/grub/core.img                                     |
 |                                                                          |
 |                                                                          |
 |                                                                          |
 |                                                                          |
 |                                                                          |
 |                                                                          |
 |                                                                          |
 |                                                                          |
 |                                                                          |
 +--------------------------------------------------------------------------+


Points in favor of option one:

 * With option one syntax can be checked ahead of time. If
grub-script-check finds no syntax errors in the grub.cfg then there
will be no syntax errors in the generated menu entries. As any string
can be generated at runtime and passed via option two, this type of
checking is not possible.

 * Option one follows common pattern of passing variables via
positional parameters, familiar to anyone who has used functions in
*NIX shells.

 * Option one requires no additional escaping. With option two we open
ourselves to the escaping problems seen with grub-mkconfig, for
instance http://lists.gnu.org/archive/html/grub-devel/2010-04/msg00090.html

 * Option one doesn't treat dynamic menu entry generation as a special
case (with no extra parameters after the title, you are back to
exactly the same syntax currently used for static entries).

Points in favor of option two:

 * This is subjective, but I find the syntax of option one hard to
read, both in the grub.cfg and in the menu entries that it creates
when viewed in grub's menu entry editor.

 * Option one only allows for "templates" of menu entries, where the
source is basically always the same, but acts differently depending on
positional parameters. I have created a script with grub's lua support
which parses a grub legacy menu.lst file by building the source of
each menu entry line by line, replacing grub legacy commands with
their grub2 equivalents. I don't think that such a script would be
possible to create with this grub-script syntax (but would with option
two).


While I only mentioned the two options that were discussed on IRC, I
am sure there are other solutions to be brought to this discussion.

-- 
Jordan Uggla (Jordan_U on irc.freenode.net)

