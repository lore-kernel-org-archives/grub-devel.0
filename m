Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Um9Hi-0002o0-3y
	for mharc-grub-devel@gnu.org; Mon, 10 Jun 2013 17:05:50 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50010)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fedora.dm0@gmail.com>) id 1Um9He-0002nk-2D
	for grub-devel@gnu.org; Mon, 10 Jun 2013 17:05:48 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fedora.dm0@gmail.com>) id 1Um9HZ-0005Lm-4a
	for grub-devel@gnu.org; Mon, 10 Jun 2013 17:05:45 -0400
Received: from mail-pd0-f174.google.com ([209.85.192.174]:38553)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fedora.dm0@gmail.com>) id 1Um9HY-0005LR-TU
	for grub-devel@gnu.org; Mon, 10 Jun 2013 17:05:41 -0400
Received: by mail-pd0-f174.google.com with SMTP id 10so6840021pdc.33
	for <grub-devel@gnu.org>; Mon, 10 Jun 2013 14:05:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=Q7UKlN9BptCtMBSVDInUcZ7DU3aVK2x7FtR12QZCfJA=;
	b=gOdzPmWXLToa2/HtMrGvh3522aGw78Hq+Cn/htUhriDww7Oc4tWo8g3ClCcnzTfLqX
	twqcAQ9/PcLobOGzrqeEQoI9DLTy7X5XVLv9hhcYVklwyPBhBuKn0mqIHrWd07VidREy
	+WsLvkeZ66M/6H9EpNyA2Mfgs0yD01o+00hUlD4xhkqNJa/HG5UfqFjkLli9kZVS5fYb
	J/aX2C76PAuGqKpbRiDLp7I6i/KIWekTGGEHGWITulX0Opx83+tTAUabEHwZ6iZPsTi9
	TdrIxzyqx1ZbvzOFa9QbsXQBtEmiXSJ3obRMvFDF15BZLKDmVzRR1AWr9RSZE4kMh9sh
	cRtA==
MIME-Version: 1.0
X-Received: by 10.68.231.37 with SMTP id td5mr11683470pbc.52.1370898339505;
	Mon, 10 Jun 2013 14:05:39 -0700 (PDT)
Received: by 10.70.102.235 with HTTP; Mon, 10 Jun 2013 14:05:39 -0700 (PDT)
In-Reply-To: <20130608080051.26e42526@opensuse.site>
References: <CAEvUa7ki25JDVF_QQnNsVDwWvkpzvd0xBZpTF1EzVqoLvaFx0w@mail.gmail.com>
	<20130607222002.6d37ec61@opensuse.site>
	<CAEvUa7knKT=PJoHQMs8SrBDCW9Hi0+fXNTdL1NJ__0+s0tQcOQ@mail.gmail.com>
	<20130608080051.26e42526@opensuse.site>
Date: Mon, 10 Jun 2013 17:05:39 -0400
Message-ID: <CAEvUa7=pycMfFiAw8oUVkQ9LDF2R_X4n_NiEck8PX=0itZ01Hg@mail.gmail.com>
Subject: Re: [BUG][PATCH] configure.ac: Respect the configured freetype-config
From: David Michael <fedora.dm0@gmail.com>
To: Andrey Borzenkov <arvidjaar@gmail.com>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.192.174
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
X-List-Received-Date: Mon, 10 Jun 2013 21:05:48 -0000

Hi,

On Sat, Jun 8, 2013 at 12:00 AM, Andrey Borzenkov <arvidjaar@gmail.com> wrote:
>> In my case, I noticed this issue while attempting to cross-compile
>> GRUB for another system. It needs to use the cross-compiled freetype
>> configuration, but the build system has its native freetype-config
>> installed as well.  Using a variable here allowed me to specify the
>> correct freetype-config as per the usual AC_CHECK_PROGS behavior.
>
> I still do not understand it. AC_CHECK_PROG does not change behavior in
> case of cross-compilation, it simply finds first program in PATH.
>
> Could you explain you setup in more details and show config.log both
> with and without your patch?

Sorry, I meant to say that it allows me to manually specify the path
to the proper freetype-config script.  You are correct that configure
detects the system's native script by default, since it appears first
in $PATH.

I was referring to the behavior of overriding the AC_CHECK_PROGS
variable with configure arguments or environment variables.  The patch
allows:

        FREETYPE=/cross-stuff/bin/freetype-config ./configure ...

or

        ./configure FREETYPE=/cross-stuff/bin/freetype-config ...

which will then build the grub-mkfont utility with the proper system's
libraries.

Thanks.

David

