Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S5Zja-0007Rr-8C
	for mharc-grub-devel@gnu.org; Thu, 08 Mar 2012 04:34:06 -0500
Received: from eggs.gnu.org ([208.118.235.92]:46206)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jordan.uggla@gmail.com>) id 1S5ZjS-0007RX-TD
	for grub-devel@gnu.org; Thu, 08 Mar 2012 04:34:04 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jordan.uggla@gmail.com>) id 1S5ZjQ-00075L-V5
	for grub-devel@gnu.org; Thu, 08 Mar 2012 04:33:58 -0500
Received: from mail-tul01m020-f169.google.com ([209.85.214.169]:39586)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jordan.uggla@gmail.com>) id 1S5ZjQ-00073o-NY
	for grub-devel@gnu.org; Thu, 08 Mar 2012 04:33:56 -0500
Received: by obbta14 with SMTP id ta14so487384obb.0
	for <grub-devel@gnu.org>; Thu, 08 Mar 2012 01:33:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type; bh=oRkWriK+jVSrm0nV2ODzKBiFHDIhJguwqJMdrN2iCTs=;
	b=VT0rOg8H9FgdyirFAOqYfsG5Avq+XKw8i2aqCjAePe8GDMRw72NqhAJb3UBKXMa6Ez
	rnG02f/qOJTRNXIHj6MZ+H/Q8j7n6sxgAs1DlqEWETldEHMIHvQRnk1NmJ8OYj7Atmsx
	RUdv3va4puA+SuPeGBdeL3bNuv883l2hUF1OONLRoDt01pdWkS0TMRnAyMSec0w2wV5u
	h9kD5gkX9sPDRnxHuyyWuExp6micsloEbd6hRcGU9lZm8e+g3FvP+u7HWuVQ6ZCPCDdp
	GAVJK1U7VsshOF7A5+CCCGEwpas6u92Ps9EooDcyKvxC5gkjPuEFZ7ii+HoNWADiPIkf
	oJbw==
Received: by 10.182.119.101 with SMTP id kt5mr2040960obb.70.1331199234683;
	Thu, 08 Mar 2012 01:33:54 -0800 (PST)
MIME-Version: 1.0
Received: by 10.182.49.233 with HTTP; Thu, 8 Mar 2012 01:33:12 -0800 (PST)
In-Reply-To: <4F57E9A4.5030006@gmail.com>
References: <4F57E9A4.5030006@gmail.com>
From: Jordan Uggla <jordan.uggla@gmail.com>
Date: Thu, 8 Mar 2012 01:33:12 -0800
Message-ID: <CAHh2SORBZzeer9igzxezit7i4Mym0mt-AW+aBCxnpNsiEmRB+g@mail.gmail.com>
Subject: Re: Source, configfile and normal
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.214.169
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 08 Mar 2012 09:34:04 -0000

On Wed, Mar 7, 2012 at 3:05 PM, Arbiel Perlacremaz
<arbiel.perlacremaz@gmail.com> wrote:
> What are the differences between
> normal file.cfg

The command "normal" does not take any arguments. It changes from
rescue mode to normal mode. Normal mode then loads $prefix/grub.cfg
automatically. I'm pretty sure that the only time that a user should
ever run "normal" is documented here:
http://www.gnu.org/software/grub/manual/grub.html#GRUB-only-offers-a-rescue-shell

> configfile file.cfg

All paths in grub are absolute, so it would need to be "configfile
/file.cfg", which would execute file.cfg in a new context *and* create
a new menu. It follows basically the same environment variable
semantics as "bash file.sh" in that only exported variables will be
available to file.cfg, and file.cfg cannot modify the environment
variables of its parent.

>
> I understand
> source file.cfg
> to be equivalent to the inclusion into the current file of the file.cfg. In
> particular, variables are not to be exported to be available to file.cfg
> commands.

Correct, much like "source file.sh" in bash.

>
> Am I right ?
>
> Arbiel
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

-- 
Jordan Uggla (Jordan_U on irc.freenode.net)

