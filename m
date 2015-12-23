Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aBcsq-00070B-1h
	for mharc-grub-devel@gnu.org; Wed, 23 Dec 2015 01:26:48 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53512)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aBcsn-0006wo-D9
	for grub-devel@gnu.org; Wed, 23 Dec 2015 01:26:46 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aBcsm-0003yL-Ev
	for grub-devel@gnu.org; Wed, 23 Dec 2015 01:26:45 -0500
Received: from mail-ob0-x229.google.com ([2607:f8b0:4003:c01::229]:33864)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aBcsm-0003yG-9k
	for grub-devel@gnu.org; Wed, 23 Dec 2015 01:26:44 -0500
Received: by mail-ob0-x229.google.com with SMTP id iw8so158716887obc.1
	for <grub-devel@gnu.org>; Tue, 22 Dec 2015 22:26:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=Cy4k1RAlrWre9vMeoebGvDu/gF5qYRE/3XWsK3a21wU=;
	b=k3nlFsLZeX0/6n+ROrD4Q+R8eTNBmQHVQerfUy6MJ5hZbqkMvmun5l2OJdm+vIhZy5
	ZuNMH2bUEVNdSX38Qnlqmv9lF3WbTuaPBAlR7J9cimLDjEVUDSL0MTxLNuOx3WUrkbTR
	hz5MWGwMYAJ7DHKpAeDY3gaTdppAKo14Cbak7fpxQvIPj1KuFO0VfP+/3Pc4lOyCS5Sg
	L6RT6IZ1ndEB0BJpQVoft82vjVDTnFnX2T4FDlscaawGkWqeC8gZkXid4atEl0ZEnq7N
	L/vhbn2dHzyTYP3+Gtj0bq+/kZKlBNNdfkqRX6ySPgd7gN7SK3mPWlyJXaFAfVrsOvJJ
	k8yw==
MIME-Version: 1.0
X-Received: by 10.60.35.130 with SMTP id h2mr12928873oej.6.1450852003828; Tue,
	22 Dec 2015 22:26:43 -0800 (PST)
Received: by 10.202.45.20 with HTTP; Tue, 22 Dec 2015 22:26:43 -0800 (PST)
In-Reply-To: <20151223044505.GA28369@linux-dsax.tai.apac.novell.com>
References: <20151223044505.GA28369@linux-dsax.tai.apac.novell.com>
Date: Wed, 23 Dec 2015 09:26:43 +0300
Message-ID: <CAA91j0Wu4Z4ttm8rThGp8jKZPv29nWRQAyEGbrnNz9+01s+0gA@mail.gmail.com>
Subject: Re: [PATCH] normal: fix get_logical_num_lines
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>,
	=?UTF-8?B?5by15paH6I+v?= <mchang@suse.com>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4003:c01::229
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
X-List-Received-Date: Wed, 23 Dec 2015 06:26:46 -0000

On Wed, Dec 23, 2015 at 7:45 AM, Michael Chang <mchang@suse.com> wrote:
> In menu editing mode, grub2 shows bogus line if the character being
> edited is at last column of entry. This patch fixes the problem by
> having the get_logical_num_lines function to calculate correct number of
> lines.
>

There is one more occurrence in update_screen (); could you check if
this needs fix too?

  grub_size_t t = grub_getstringwidth (linep->buf, linep->buf + screen->column,
      term_screen->term);
  y += t / (unsigned) term_screen->geo.entry_width;


> ---
>  grub-core/normal/menu_entry.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/grub-core/normal/menu_entry.c b/grub-core/normal/menu_entry.c
> index 62c7e16..1d4b0c6 100644
> --- a/grub-core/normal/menu_entry.c
> +++ b/grub-core/normal/menu_entry.c
> @@ -128,7 +128,7 @@ get_logical_num_lines (struct line *linep, struct per_term_screen *term_screen)
>  {
>    return (grub_getstringwidth (linep->buf, linep->buf + linep->len,
>                                term_screen->term)
> -         / (unsigned) term_screen->geo.entry_width) + 1;
> +         / ((unsigned) term_screen->geo.entry_width + 1)) + 1;
>  }
>
>  static void
> --
> 2.6.3
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

