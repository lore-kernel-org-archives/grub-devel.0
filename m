Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UbxoB-0004KH-Pg
	for mharc-grub-devel@gnu.org; Mon, 13 May 2013 14:49:15 -0400
Received: from eggs.gnu.org ([208.118.235.92]:41219)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bruce.korb@gmail.com>) id 1Ubxo9-0004K7-4e
	for grub-devel@gnu.org; Mon, 13 May 2013 14:49:14 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bruce.korb@gmail.com>) id 1Ubxo7-0000Mr-DD
	for grub-devel@gnu.org; Mon, 13 May 2013 14:49:13 -0400
Received: from mail-wg0-x234.google.com ([2a00:1450:400c:c00::234]:48243)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bruce.korb@gmail.com>) id 1UbxjI-0006rz-1a
	for grub-devel@gnu.org; Mon, 13 May 2013 14:44:12 -0400
Received: by mail-wg0-f52.google.com with SMTP id k13so6687709wgh.19
	for <grub-devel@gnu.org>; Mon, 13 May 2013 11:44:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:mime-version:in-reply-to:references:from:date:message-id
	:subject:to:cc:content-type:content-transfer-encoding;
	bh=Fw9sLYr9QXCGnCY77AMkTb1AIJJcwgQWPHhapeo81TU=;
	b=FJHA+GhMVVFLQfMSrhKOofXEs0i1QfdTT+dt22w7OvqiQG1vrAGtj7Dn+xIt6MuMZY
	orNJ4HUhZoyrwx1ygt5aZeqXAPqhw0KrcrTupSaGWLt1sCvUgfFeGOzj1m0j+CetN94y
	vj2mu593CjQdJ9eJ2FWD0HMwo7VzJe2Bc2o5ATdUWJhkmKpvCoFcjaD5dMu/Y5TRGzJK
	bmpfC/VCwTIgXmd+iAtfJbQVn96tGk26jIZzJ4IDDBgOhufJMMhckov+gCkkaeyBLvY4
	i4LBiG9MAKnR0ggXQc8veSO49m5YJWHgPhJEM8LmYvMJOx09LC6JkJDdR3Jt0SlEKD9O
	3cfw==
X-Received: by 10.180.183.139 with SMTP id em11mr21517355wic.16.1368470650354; 
	Mon, 13 May 2013 11:44:10 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.194.79.34 with HTTP; Mon, 13 May 2013 11:43:50 -0700 (PDT)
In-Reply-To: <20130513181650.GD14305@csclub.uwaterloo.ca>
References: <CAKRnqN+x-DHm69TyKM-XCPQ6MeJWpa29ALe77o5aLGh+sFTd8w@mail.gmail.com>
	<20130513170714.GC14305@csclub.uwaterloo.ca>
	<20130513220941.391f464d@opensuse.site>
	<20130513181650.GD14305@csclub.uwaterloo.ca>
From: Bruce Korb <bruce.korb@gmail.com>
Date: Mon, 13 May 2013 11:43:50 -0700
Message-ID: <CAKRnqNLmybeNepT93g3aHJnzOveseyPRywYRy+jr2OZB0VL3zg@mail.gmail.com>
Subject: Re: Where is GRUB development?
To: Lennart Sorensen <lsorense@csclub.uwaterloo.ca>
Content-Type: text/plain; charset=windows-1252
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c00::234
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
X-List-Received-Date: Mon, 13 May 2013 18:49:14 -0000

Hi,

On Mon, May 13, 2013 at 11:16 AM, Lennart Sorensen
<lsorense@csclub.uwaterloo.ca> wrote:
> Debian auto generates a grub.cfg just fine with a rescue option for each
> kernel detected which does single user mode.  It does other options too
> if you ask it to.  Pretty darn simple to use.

Well, my distro (openSuSE) generates a special entry for "rescue"
mode, too.  But it rescues me into run level 5.  "init 3" will,
indeed, drop me back to multi-user and "init 1" back to single user,
but without a reboot, various dinkleberries were an interference. (I
forget why -- perhaps a misperception.  I'm not at home right now.)

I have learned that in the grub2 menu mode, you can press "e" and all
of a sudden you can edit the command line.  It seems my request boils
down to some documentation.  In the menu code so when I'm looking at
the menu, there should be something to indicate that I can press "e"
and edit the line to include a "1" at the end of the line.  I know
that theoretically every operating system can have command line
operands that are completely different.  In practicality, however,
they are 99.99% UNIX derivatives so pressing five keys to get to
single user mode ought not be a big issue:   e<enter><space>1<enter>
-- right?  Not at home to try=85.

