Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZPnJM-0000IR-2L
	for mharc-grub-devel@gnu.org; Thu, 13 Aug 2015 03:52:28 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53438)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZPnJF-0000GA-Tn
	for grub-devel@gnu.org; Thu, 13 Aug 2015 03:52:26 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZPnJE-0000eL-QV
	for grub-devel@gnu.org; Thu, 13 Aug 2015 03:52:21 -0400
Received: from mail-ob0-x235.google.com ([2607:f8b0:4003:c01::235]:33022)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZPnJE-0000eD-Lz
	for grub-devel@gnu.org; Thu, 13 Aug 2015 03:52:20 -0400
Received: by obbhe7 with SMTP id he7so31330090obb.0
	for <grub-devel@gnu.org>; Thu, 13 Aug 2015 00:52:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=Wul2bxZeaoJHg4z6pCn3e48EqgMHZ0aEcRHxWM8X9no=;
	b=z7PfrSPU1wue36KLpI3HgxqKc/GL6V5elnwcVDkXUFWOZji1OL/Qwf8Z/bXVUSWiGS
	zZbJEnvMasWQMRLO0V7nLwmnTS4GjDk9WlyBgw3l6dtoZGweznZJ4AGApIAByu3bICBU
	zNQ8R9i4cGgbYPeAUQbJAq5OOYA9+0JQzSuLaQ5OQdGO02QJOMT812Y7T8uc7C5pEfJq
	QAoQcHsKoJXVrxkAOnVAQ/WV9iR9iQ9t9wo098w1nUAwjQ7ba7M0dc7fGb6qqxnxB971
	1M7s5wrkOknfrJ1OMmaDy+6rcZkWh+ft6u/M+CVwXEYw46ORrHaCqoCxThE6EBDRLGDs
	/MKg==
MIME-Version: 1.0
X-Received: by 10.182.252.66 with SMTP id zq2mr33465964obc.84.1439452339828;
	Thu, 13 Aug 2015 00:52:19 -0700 (PDT)
Received: by 10.202.214.12 with HTTP; Thu, 13 Aug 2015 00:52:19 -0700 (PDT)
In-Reply-To: <1439394805-8573-1-git-send-email-dann.frazier@canonical.com>
References: <1439394805-8573-1-git-send-email-dann.frazier@canonical.com>
Date: Thu, 13 Aug 2015 10:52:19 +0300
Message-ID: <CAA91j0VrUSw_hE_LA5KOfv80dELMrqbX9iTyDDAx_OzjFtMcew@mail.gmail.com>
Subject: Re: [PATCH] progress: Check for NULL filename
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c01::235
Cc: Dann Frazier <dann.frazier@canonical.com>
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
X-List-Received-Date: Thu, 13 Aug 2015 07:52:26 -0000

On Wed, Aug 12, 2015 at 6:53 PM, dann frazier
<dann.frazier@canonical.com> wrote:
> Avoid a NULL pointer dereference if the upper fs layer hasn't set the
> file->name field. Files opened through the grub_net_fs interface currently do
> not have this field set (though perhaps they should?).
>

file->name is set in grub_file_open independently of any filesystem
used. How comes it becomes empty? Do you see it in current GIT master?

> Signed-off-by: dann frazier <dann.frazier@canonical.com>
> ---
>  grub-core/lib/progress.c | 3 +--
>  1 file changed, 1 insertion(+), 2 deletions(-)
>
> diff --git a/grub-core/lib/progress.c b/grub-core/lib/progress.c
> index 63a0767..2775554 100644
> --- a/grub-core/lib/progress.c
> +++ b/grub-core/lib/progress.c
> @@ -70,8 +70,7 @@ grub_file_progress_hook_real (grub_disk_addr_t sector __attribute__ ((unused)),
>         percent = grub_divmod64 (100 * file->progress_offset,
>                                  file->size, 0);
>
> -      partial_file_name = grub_strrchr (file->name, '/');
> -      if (partial_file_name)
> +      if (file->name && (partial_file_name = grub_strrchr (file->name, '/')))
>         partial_file_name++;
>        else
>         partial_file_name = "";
> --
> 2.5.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

