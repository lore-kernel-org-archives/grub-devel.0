Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S5ZWJ-0005e2-2O
	for mharc-grub-devel@gnu.org; Thu, 08 Mar 2012 04:20:23 -0500
Received: from eggs.gnu.org ([208.118.235.92]:59330)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jordan.uggla@gmail.com>) id 1S5ZWG-0005dw-Q7
	for grub-devel@gnu.org; Thu, 08 Mar 2012 04:20:22 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jordan.uggla@gmail.com>) id 1S5ZVt-0004fp-9M
	for grub-devel@gnu.org; Thu, 08 Mar 2012 04:20:20 -0500
Received: from mail-tul01m020-f169.google.com ([209.85.214.169]:48336)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jordan.uggla@gmail.com>) id 1S5ZVt-0004fU-1h
	for grub-devel@gnu.org; Thu, 08 Mar 2012 04:19:57 -0500
Received: by obbta14 with SMTP id ta14so467831obb.0
	for <grub-devel@gnu.org>; Thu, 08 Mar 2012 01:19:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type; bh=0Ho5NBHfKJqy7hUmm5aszQlNsmafTrlZpMD6zlz39CM=;
	b=wFrLPRFIdXtdxlg0juZbI5hSr8+Rrivo5UpG/xQ2b47M9UfJSg+DHIEu8Nnny9a9Us
	/BsEjP6B2WHr4MSmHdPMPiOwN1EeMt2DHX8YPGHHun/qW4j9cJBGh1PGBGJ/wYnO0MMa
	W6PEVytCoEXx+44RA6f6AWLo21yF//zl4/8F2SXftnR0kJbSAk8r4Q1Np1MyMMQpNQfL
	Gb9ic0ezBJiWBWGGkAqhxwIa6RSBgYHnRvOxO4K9PrVg6oBRv3UPUbVov38i4X8YBVuI
	0aEtW3wKTfQnOEakvFppt2ayBEfbH8WR3+m3WvbWBAfgFnmn4htSII/CGOi6O7s/IqgN
	s8Iw==
Received: by 10.182.119.101 with SMTP id kt5mr2029048obb.70.1331198394335;
	Thu, 08 Mar 2012 01:19:54 -0800 (PST)
MIME-Version: 1.0
Received: by 10.182.49.233 with HTTP; Thu, 8 Mar 2012 01:19:14 -0800 (PST)
In-Reply-To: <4F57E833.1060501@gmail.com>
References: <4F57E833.1060501@gmail.com>
From: Jordan Uggla <jordan.uggla@gmail.com>
Date: Thu, 8 Mar 2012 01:19:14 -0800
Message-ID: <CAHh2SOQh1Tqb1P4tGddKfuuFQjo7svr11QU56yDSSk5ztGTwTA@mail.gmail.com>
Subject: Re: Helping upgrading Grub2's documentation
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
X-List-Received-Date: Thu, 08 Mar 2012 09:20:22 -0000

On Wed, Mar 7, 2012 at 2:58 PM, Arbiel Perlacremaz
<arbiel.perlacremaz@gmail.com> wrote:
> I would be glad to help upgrade Grub2's documentation.

Firstly, thank you. Documentation is very important and any help you
can give will be greatly appreciated.

>
> 1) Where is the latest Grub manual ?

http://www.gnu.org/software/grub/manual/grub.html is an html version
of the manual and is generally kept fairly up to date. But the source
is a texinfo manual, http://www.gnu.org/software/texinfo/ , kept in
docs/grub.texi in the source tree. You can check out latest grub
source with "bzr branch
http://bzr.savannah.gnu.org/r/grub/trunk/grub/". You can also view the
file at http://bazaar.launchpad.net/~vcs-imports/grub/grub2-bzr/view/head:/docs/grub.texi
but since you plan to contribute you'll want to become familiar with
bazaar.

> 2) What procedure is to be used to update it ?

You edit docs/grub.texi and submit a patch to this mailing list (with
your changes to docs/grub.texi and a new entry in Changelog). If
you're not familiar with the process of writing/submitting patches
feel free to ask more. There is also a developers manual at
docs/grub-dev.texi; It's aimed more at those wishing to contribute
code, but some of it applies to contributing documentation as well.

> 3) Is a complete list of commands available ?

Are you asking about userland utilities like grub-install or
grub-script commands like configfile?

For grub-script commands there is a partial list in the current
manual: http://www.gnu.org/software/grub/manual/grub.html#Commands

You can get a "full" list by running "pager=1; help" from the grub
shell. This is obviously not ideal, and will only include commands
available for the platform you're using, for instance grub-pc won't
include the "appleloader" command. Hopefully someone else can give you
a better list.

> 4) Is there a tool to test the commands ?

I'm not sure exactly what you mean. "make check" does do automated
testing, but not all commands are tested in "make check".

>
> Arbiel
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

It might also be useful to pop into the #grub IRC channel on freenode,
http://webchat.freenode.net/?channels=grub&uio=d4

-- 
Jordan Uggla (Jordan_U on irc.freenode.net)

