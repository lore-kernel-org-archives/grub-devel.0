Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aC4Nq-0003g5-Gq
	for mharc-grub-devel@gnu.org; Thu, 24 Dec 2015 06:48:38 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51136)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aC4No-0003du-B8
	for grub-devel@gnu.org; Thu, 24 Dec 2015 06:48:37 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aC4Nn-0002ud-BC
	for grub-devel@gnu.org; Thu, 24 Dec 2015 06:48:36 -0500
Received: from mail-ob0-x229.google.com ([2607:f8b0:4003:c01::229]:35095)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aC4Nn-0002uW-61
	for grub-devel@gnu.org; Thu, 24 Dec 2015 06:48:35 -0500
Received: by mail-ob0-x229.google.com with SMTP id 18so184473971obc.2
	for <grub-devel@gnu.org>; Thu, 24 Dec 2015 03:48:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=CMB4QQTD0dg7IYuNG9xplsMiyr3VACEL9CjRY+Ua0mU=;
	b=m5UwRPJPx8MHxwk5bdg5PCj827Mah7xCqMgatwAXiH4Ix1O8Jac7Tu5o+3dbWYsC2B
	MGlcJQUdENY3GdnC5rs22JFY+C3nc///EO/09Uyo8MDGp1yQ9H0IlC5X7uxKp7pX1gR/
	ZsNyQ8pWFNyXYIr7KA3rwGPfvzi9L60/exa3+7dzBfAmDOMgIZqcwpnqQjNf38bMN7o/
	QrZTIrvW+59gGEeU+ShkHUlMj58k6MaUB84ZYJ1ztF1qTf8eZuz9EgxahZEMWHoYghP6
	cEReUDFtFCrBsADhfD4STXuqTUt8GUcECNifBRZ+MVfAu2ntNe9iKFc/hmkoqi8UiN+L
	V3cw==
MIME-Version: 1.0
X-Received: by 10.182.24.197 with SMTP id w5mr17851228obf.31.1450957714615;
	Thu, 24 Dec 2015 03:48:34 -0800 (PST)
Received: by 10.202.45.20 with HTTP; Thu, 24 Dec 2015 03:48:34 -0800 (PST)
In-Reply-To: <20151223044505.GA28369@linux-dsax.tai.apac.novell.com>
References: <20151223044505.GA28369@linux-dsax.tai.apac.novell.com>
Date: Thu, 24 Dec 2015 14:48:34 +0300
Message-ID: <CAA91j0VjsJYEoyto75YufcCrmFENn6RuwFEZT8Hao-qUYxQk4g@mail.gmail.com>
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
X-List-Received-Date: Thu, 24 Dec 2015 11:48:37 -0000

On Wed, Dec 23, 2015 at 7:45 AM, Michael Chang <mchang@suse.com> wrote:
> In menu editing mode, grub2 shows bogus line if the character being
> edited is at last column of entry. This patch fixes the problem by
> having the get_logical_num_lines function to calculate correct number of
> lines.
>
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

No, that's wrong. Consider entry_width = 10 and grub_getstringwidth =
21. It needs 3 lines but your change gives only 2.

It sounds like we need

string_width = grub_getstringwidth (linep->buf, linep->buf +
linep->len, term_screen->term);
if (!string_width)
  return 1;
return (string_width + (unsigned) term_screen->geo.entry_width - 1) /
(unsigned) term_screen->geo.entry_width;

Could you test if it works for you?

