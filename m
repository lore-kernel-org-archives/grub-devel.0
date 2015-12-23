Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aBhrA-0002m0-Iw
	for mharc-grub-devel@gnu.org; Wed, 23 Dec 2015 06:45:24 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48904)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aBhr7-0002li-Tw
	for grub-devel@gnu.org; Wed, 23 Dec 2015 06:45:22 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aBhr7-0006iZ-2l
	for grub-devel@gnu.org; Wed, 23 Dec 2015 06:45:21 -0500
Received: from mail-oi0-x22c.google.com ([2607:f8b0:4003:c06::22c]:36232)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aBhr6-0006i7-Ty
	for grub-devel@gnu.org; Wed, 23 Dec 2015 06:45:20 -0500
Received: by mail-oi0-x22c.google.com with SMTP id o62so117118465oif.3
	for <grub-devel@gnu.org>; Wed, 23 Dec 2015 03:45:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=NFVeJWi8n8eoszuQ9XLaRYJ0qzC1rZT7gObDGm9Fxe8=;
	b=tGSfz0wow/AgUsnir04Qqpgruz+W55cqs9uW0w2qZi1VStmxGGKOgL9xIGOxjf6mPc
	PGDzyCrq7s1KIjeH/zXlKS6iOOWx9vqnhq/B2z5XUyDKAj93od3c4/VdjASN8fiOwskf
	DrQ4sX9FVlVI0LgaKEQRNCjyGEfLCvuP7dIcas94/MuUOoshH7SJIMw5I2L0rxGrM8co
	lBbiOC9uSdIwi4flJ9rYt7rxi7iQMvMbS9VeDQ7I8d9TJb1sgfldp+W1MVLYi6QAJHsM
	LfIHCIjVlYPCtbpx2mmZBf3Qo5ssYhjpphrFEAWE42fCUh3d0byPCiHx/ZQ8WwS7dwkt
	aXbg==
MIME-Version: 1.0
X-Received: by 10.202.87.194 with SMTP id l185mr13110839oib.52.1450871120431; 
	Wed, 23 Dec 2015 03:45:20 -0800 (PST)
Received: by 10.202.45.20 with HTTP; Wed, 23 Dec 2015 03:45:20 -0800 (PST)
In-Reply-To: <20151223094945.GA17566@linux-dsax.tai.apac.novell.com>
References: <20151223094945.GA17566@linux-dsax.tai.apac.novell.com>
Date: Wed, 23 Dec 2015 14:45:20 +0300
Message-ID: <CAA91j0WEQm06DYPjfYLM=0fBEws=C3o6K6kHQ+gTOMzHp6GA+Q@mail.gmail.com>
Subject: Re: [PATCH] emu: fix unusable terminal after exit
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>,
	=?UTF-8?B?5by15paH6I+v?= <mchang@suse.com>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4003:c06::22c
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
X-List-Received-Date: Wed, 23 Dec 2015 11:45:23 -0000

On Wed, Dec 23, 2015 at 12:49 PM, Michael Chang <mchang@suse.com> wrote:
> The grub-emu's grub_exit function will exit immediately without any
> housekeeping work for restoring terminal settings and leaves unusable
> terminal in the end. Fix the problem by calling grub_reboot to allow
> doing the housekeeping work and restoring the terminal settings.
>
> ---
>  grub-core/commands/minicmd.c | 4 ++++
>  1 file changed, 4 insertions(+)
>
> diff --git a/grub-core/commands/minicmd.c b/grub-core/commands/minicmd.c
> index a3a1182..63ffeb5 100644
> --- a/grub-core/commands/minicmd.c
> +++ b/grub-core/commands/minicmd.c
> @@ -181,7 +181,11 @@ grub_mini_cmd_exit (struct grub_command *cmd __attribute__ ((unused)),
>                     int argc __attribute__ ((unused)),
>                     char *argv[] __attribute__ ((unused)))
>  {
> +#if defined (GRUB_MACHINE_EMU)
> +  grub_reboot ();
> +#else
>    grub_exit ();
> +#endif
>    /* Not reached.  */
>  }
>

No, please. Just make EMU grub_exit do the right thing (assuming it is
the right thing :)

