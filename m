Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XYT8u-0000oC-1o
	for mharc-grub-devel@gnu.org; Mon, 29 Sep 2014 01:05:00 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35271)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1XYT8r-0000nu-SN
	for grub-devel@gnu.org; Mon, 29 Sep 2014 01:04:58 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1XYT8q-0005ig-MG
	for grub-devel@gnu.org; Mon, 29 Sep 2014 01:04:57 -0400
Received: from mail-qa0-x22b.google.com ([2607:f8b0:400d:c00::22b]:54293)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1XYT8q-0005iF-Gw
	for grub-devel@gnu.org; Mon, 29 Sep 2014 01:04:56 -0400
Received: by mail-qa0-f43.google.com with SMTP id i13so8257271qae.30
	for <grub-devel@gnu.org>; Sun, 28 Sep 2014 22:04:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=jXG/SKH5QZKDyVqBGxDH6/mmw6VWsqVRXjImLNN/y18=;
	b=dcoHH1jVSNiJr6lQV+iq7Ih+4ZRXuUrG/hqHsYzmEyJQ/oOc8ranjHsBGxSYmB7fvS
	CfQympsNbF5+hCdBScyAOAtg+GhG9TpYvBGXtqhnx3sHmr9tAJzRUMZGrwVFgvUA3+7r
	Tz2XU/KG05EvuD4Eb2/syt9SOTM4A+fWklcLW97eA1har2bZ/Y57SqrxnjAjQYZpUQmI
	sebRv8rYQtLqoqO3dRPRXz3JqqCjQHo37lAljwtgrTuu82gvwDmgfqDIA4fO5wEuOt48
	4zgRdYzuWJUcMzq7827UvGH8quzLXMWlU3qdikheXZeSogGWhx22MvxulqHfqT23iJgz
	2c1A==
MIME-Version: 1.0
X-Received: by 10.140.43.68 with SMTP id d62mr27241763qga.30.1411967091023;
	Sun, 28 Sep 2014 22:04:51 -0700 (PDT)
Received: by 10.140.225.16 with HTTP; Sun, 28 Sep 2014 22:04:50 -0700 (PDT)
In-Reply-To: <12011546142310303634@scdbackup.webframe.org>
References: <18490546117595467817@scdbackup.webframe.org>
	<12011546142310303634@scdbackup.webframe.org>
Date: Mon, 29 Sep 2014 09:04:50 +0400
Message-ID: <CAA91j0X=x8D-nA83E=qTNh16fGxJFAjbG-EBU=u=eynpxXU5yA@mail.gmail.com>
Subject: Re: About the CLI of both grub-mkrescue versions
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c00::22b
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
X-List-Received-Date: Mon, 29 Sep 2014 05:04:59 -0000

On Sun, Sep 28, 2014 at 10:28 PM, Thomas Schmitt <scdbackup@gmx.net> wrote:
> Hi,
>
> how about this:
>
> -----------------------------------------------------------------
>
> The C program gets renamed to grub-mkiso.c. The binary gets
> installed under two names: grub-mkiso and grub-mkrescue.
>
> If started as "grub-mkiso" the program implements the change in
> the CLI. I.e. "--" marks the start of xorriso -as mkisofs options.
>
> If started as "grub-mkrescue", an own argument parser implements
> the old behavior of the grub-mkrescue(.in) script.

What's the point of having to maintain two versions instead of one?

>                                                                       I.e. unknown
> arguments are used as xorriso -as mkisofs options. The unknown
> argument "--" then causes xorriso -as mkisofs emulation to end.
>
> -----------------------------------------------------------------
>
> This would avoid to bother scripting users of grub-mkrescue
> or maintainers of things like
>   http://www.unix.com/man-page/linux/1/GRUB-MKRESCUE/
>
> The name grub-mkiso would be well appropriate because the program
> produces GRUB2 bootable ISO images not only for rescue systems,
> but also for system distributions and live CDs.
>
> Needed would be:
> - Legacy parser in the C program compatible to old grub-mkrescue.in
> - New help text in C program to reflect grub-mkiso CLI.
> - Old help text in C program gets triggered by the legacy parser.
>   It should mention that there is also the more modern grub-mkiso.
> - Update docs/grub.texi, describing grub-mkiso and mentioning that
>   grub-mkrescue is outdated.
>
> Except the legacy parser, all these tasks have to be addressed
> anyway, in order to reflect the current change from grub-mkrescue.in
> to grub-mkrescue.c.
>
>
> Have a nice day :)
>
> Thomas
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

