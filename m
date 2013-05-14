Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UcIAx-0006if-8r
	for mharc-grub-devel@gnu.org; Tue, 14 May 2013 12:34:07 -0400
Received: from eggs.gnu.org ([208.118.235.92]:43197)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bruce.korb@gmail.com>) id 1UcIAt-0006gT-Q7
	for grub-devel@gnu.org; Tue, 14 May 2013 12:34:05 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bruce.korb@gmail.com>) id 1UcIAs-0000xh-1v
	for grub-devel@gnu.org; Tue, 14 May 2013 12:34:03 -0400
Received: from mail-wi0-x22b.google.com ([2a00:1450:400c:c05::22b]:41552)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bruce.korb@gmail.com>) id 1UcIAr-0000xR-QV
	for grub-devel@gnu.org; Tue, 14 May 2013 12:34:01 -0400
Received: by mail-wi0-f171.google.com with SMTP id hq7so2481369wib.16
	for <grub-devel@gnu.org>; Tue, 14 May 2013 09:34:00 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:mime-version:in-reply-to:references:from:date:message-id
	:subject:to:cc:content-type;
	bh=tZyAZuYh38JXh+sfm9+edUEJcx5cW6okicrC79h/E/8=;
	b=obyhtyVs6wzCU4WNZSCseCiqkq8U5c5qH3UO2Uh2PucombpRuXWcHXOG5M4+AOVXD7
	pn7hV4MToVueroUk7AxzSFPDY5ZYEn3UvPs/Skf92woMLne5aQo0/FGFp5gY9Aq1a+5R
	WqQ93u/WwS2u44Pff7ayhTSInKMM7sOpWh2YwdE3P5S895sjTZ87+XWJ0C2Mh8W3PKAR
	RqVWuGC6Se1/LVR6gizj9S0eM8o98oDScsNeaySFSslhlIPdaUTnBiql+Mxf5G9BuUFB
	7fXO92+INBhlrhaVG3kDCu56tpsweRoVy5ra7SUyLw9kM4nvGn15pHhvgz7vHq9qE+C1
	9ydw==
X-Received: by 10.181.13.42 with SMTP id ev10mr1163850wid.1.1368549240671;
	Tue, 14 May 2013 09:34:00 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.194.79.34 with HTTP; Tue, 14 May 2013 09:33:40 -0700 (PDT)
In-Reply-To: <20130513195446.GE14305@csclub.uwaterloo.ca>
References: <CAKRnqN+x-DHm69TyKM-XCPQ6MeJWpa29ALe77o5aLGh+sFTd8w@mail.gmail.com>
	<20130513170714.GC14305@csclub.uwaterloo.ca>
	<20130513220941.391f464d@opensuse.site>
	<20130513181650.GD14305@csclub.uwaterloo.ca>
	<CAKRnqNLmybeNepT93g3aHJnzOveseyPRywYRy+jr2OZB0VL3zg@mail.gmail.com>
	<20130513195446.GE14305@csclub.uwaterloo.ca>
From: Bruce Korb <bruce.korb@gmail.com>
Date: Tue, 14 May 2013 09:33:40 -0700
Message-ID: <CAKRnqNL4pvdOvnQ5Nvvf1D2AW3du0+XPW1pdazuUTZez9FrxPA@mail.gmail.com>
Subject: Re: Where is GRUB development?
To: Lennart Sorensen <lsorense@csclub.uwaterloo.ca>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::22b
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Tue, 14 May 2013 16:34:05 -0000

Hi,

On Mon, May 13, 2013 at 12:54 PM, Lennart Sorensen
<lsorense@csclub.uwaterloo.ca> wrote:
> Well runlevels and their meanings are a user space issue.  1 is only
> single user by tradition, it doesn't have to be.

"single user" is meaningful only by tradition in the UNIX environment
and GRUB is OS agnostic.
Still and all, most often if you're booting with GRUB, you are also
booting an OS from the UNIX
tradition, meaning appending a "1" is going to put the thing into some
administrative mode.

> Really not something a boot loader can know or care about.

It does not seem reasonable to be helpful for the users of the OS most
commonly booted?

> Hmm, I thought it was right on the screen that e was edit.  I guess if
> you use a graphical menu it might not be there.

Looks like text to me.  Maybe it is text on a graphical interface.
Whatever.  No indicator
that pressing "e" does anything, but pressing "e" gets you to an
edit-the-menu-entry screen.
Unfortunately, the menu entry now is not a comprehensible one liner
like it used to be.
To someone unfamiliar with the menu contents, it is a dozen very long
lines full of
strange abbrevs.  The hint about "put a '1' on the end of the line
that starts with 'linux' "
is necessary for the uninitiated.  For folks who just want to get their Linux
up and running, requiring them to learn and understand the mysterious ways of
the grub boot menu is just too much.  Just a tiny hint alongside the "control-x"
hint would be very helpful:

> And of course you have to hit control-x to boot your custom[ized] entry

There are several options.  Fortunately, those options _are_ enumerated on that
editing page.  Please consider adding a hint about the "linux" (os image) line.

Regards, Bruce

