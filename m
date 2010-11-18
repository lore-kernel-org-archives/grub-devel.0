Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PIwa7-00015G-PB
	for mharc-grub-devel@gnu.org; Wed, 17 Nov 2010 23:58:47 -0500
Received: from [140.186.70.92] (port=50562 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PIwa5-00015A-Rc
	for grub-devel@gnu.org; Wed, 17 Nov 2010 23:58:46 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <evan@ebroder.net>) id 1PIwa4-0002My-Hb
	for grub-devel@gnu.org; Wed, 17 Nov 2010 23:58:45 -0500
Received: from mail-qw0-f41.google.com ([209.85.216.41]:57494)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <evan@ebroder.net>) id 1PIwa4-0002Mr-FY
	for grub-devel@gnu.org; Wed, 17 Nov 2010 23:58:44 -0500
Received: by qwd6 with SMTP id 6so40758qwd.0
	for <grub-devel@gnu.org>; Wed, 17 Nov 2010 20:58:43 -0800 (PST)
MIME-Version: 1.0
Received: by 10.229.73.142 with SMTP id q14mr135282qcj.26.1290056323445; Wed,
	17 Nov 2010 20:58:43 -0800 (PST)
Received: by 10.229.245.196 with HTTP; Wed, 17 Nov 2010 20:58:43 -0800 (PST)
X-Originating-IP: [38.104.195.22]
Date: Wed, 17 Nov 2010 20:58:43 -0800
Message-ID: <AANLkTimsooARHd16qnKM_J-WX6f-ZSBf5OjZoWiUZiAx@mail.gmail.com>
From: Evan Broder <evan@ebroder.net>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: RFC: Plan for new "hwmatch" command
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
X-List-Received-Date: Thu, 18 Nov 2010 04:58:46 -0000

Hi -
   Based on some off-list discussion, I'd like to try a different
angle for the Lua patches I submitted a week or two ago. For context,
Ubuntu is interested in setting gfxpayload=keep as often as we can in
the next release [1]. Since gfxpayload=keep doesn't work with all
hardware/driver combinations, we need a way to selectively turn it on,
based on a whitelist or blacklist.

For my first crack at this [2], I used Lua scripting for comparing
current hardware against the whitelist/blacklist. However, I've gotten
feedback that a solution without Lua would be better. Whatever I do,
I'd like it to be with upstream's approval, and ideally adoption, so I
want to have a discussion about interfaces before I start coding.

I'm intentionally opening myself up to bikeshedding, but I'm
interested in people's opinions on the format of the
blacklist/whitelist file. I'm also interested in if this is generic
enough to be a reasonable addition to the GRUB core. And of course I'm
interested to know if people think I'm going about this all wrong.

As a strawman, I propose adding the "hwmatch" command:

  Usage: hwmatch MATCHLIST [BASECLASS]

MATCHLIST is a file containing a list of hardware identifiers.
BASECLASS is a PCI base class code. If specified, only PCI devices
with that base class will be checked. hwmatch returns 0 if any PCI
device in the system is listed in MATCHLIST, and 1 otherwise.

MATCHLIST has one device per line with the following space-separated
fields: base class, subclass, vendor ID, device ID, subsystem vendor
ID, subsystem device ID. The first two fields are 2 hex digits; the
other fields are 4 hex digits. Any field can be replaced by a single
'*' to indicate a wildcard.

Thanks in advance,
 - Evan

[1] https://blueprints.launchpad.net/ubuntu/+spec/packageselection-foundations-n-grub2-boot-framebuffer
[2] https://code.launchpad.net/~broder/+junk/grub2-extras-lua-enum-pci

