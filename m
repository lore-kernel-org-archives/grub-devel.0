Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gjS0Y-0002Pu-CN
	for mharc-grub-devel@gnu.org; Tue, 15 Jan 2019 11:56:10 -0500
Received: from eggs.gnu.org ([209.51.188.92]:48547)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gjS0W-0002Pm-Sk
	for grub-devel@gnu.org; Tue, 15 Jan 2019 11:56:09 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gjS0V-0006Is-Pq
	for grub-devel@gnu.org; Tue, 15 Jan 2019 11:56:08 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:36232)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1gjS0V-0006Hm-6B
	for grub-devel@gnu.org; Tue, 15 Jan 2019 11:56:07 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:37524 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1271661AbfAOQ4E (ORCPT <rfc822;grub-devel@gnu.org>);
	Tue, 15 Jan 2019 17:56:04 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Tue, 15 Jan 2019 17:56:01 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Bruce Dubbs <bruce.dubbs@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	cjwatson@ubuntu.com
Subject: Re: bash completions in GRUB
Message-ID: <20190115165601.dohyu7ui3uh2r3yu@tomti.i.net-space.pl>
References: <f402b84d-9d29-5170-e82d-661acc3d1017@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <f402b84d-9d29-5170-e82d-661acc3d1017@gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 84.10.22.86
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 15 Jan 2019 16:56:09 -0000

On Thu, Jan 10, 2019 at 11:37:48AM -0600, Bruce Dubbs wrote:
> It appears that GRUB is not consistent with other applications when
> installing the bash completions script.  I suggest the following patch:
>
> diff --git a/util/bash-completion.d/Makefile.am
> b/util/bash-completion.d/Makefile.am
> index 136287cf1..a15bef9c9 100644
> --- a/util/bash-completion.d/Makefile.am
> +++ b/util/bash-completion.d/Makefile.am
> @@ -6,7 +6,7 @@ EXTRA_DIST = $(bash_completion_source)
>
>  CLEANFILES = $(bash_completion_script) config.log
>
> -bashcompletiondir = $(sysconfdir)/bash_completion.d
> +bashcompletiondir = /usr/share/bash-completion/completions
>  bashcompletion_DATA = $(bash_completion_script)
>
>  $(bash_completion_script): $(bash_completion_source)
> $(top_builddir)/config.status
>
> ------
>
> We do have a simple workaround by just moving the file after installation,
> but that shouldn't be needed.

I think that solution proposed by Colin is better. If you want to work on
that then you can start with the patches sent by him.

> Also, is there a new stable release being planned?  If so is there a target
> date?  The last release was April 2017.

Yeah, we have to think about that. I hope that we announce something
about it at the beginning of February.

Daniel

