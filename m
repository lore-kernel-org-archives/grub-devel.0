Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XNHRG-0002dn-NK
	for mharc-grub-devel@gnu.org; Fri, 29 Aug 2014 04:21:42 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36596)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1XNHRE-0002dh-9j
	for grub-devel@gnu.org; Fri, 29 Aug 2014 04:21:41 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1XNHRD-0002F9-Cs
	for grub-devel@gnu.org; Fri, 29 Aug 2014 04:21:40 -0400
Received: from mail-qc0-x229.google.com ([2607:f8b0:400d:c01::229]:56078)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1XNHRD-0002F2-85
	for grub-devel@gnu.org; Fri, 29 Aug 2014 04:21:39 -0400
Received: by mail-qc0-f169.google.com with SMTP id l6so2029718qcy.0
	for <grub-devel@gnu.org>; Fri, 29 Aug 2014 01:21:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=KHZ9jDV/PMRgWRKI7FYuznRScVpHRA2xnv9mw4fy1sM=;
	b=MBNmoPxn/NIKU+EhMp3sT9klCpYxKguRkXJmAV8YuOtcoHaygY4Qv/n/ilXcT5B1Wu
	jvG/o5MxecmaYkaj4eq1zXaytZuYy48ZI0EvLvhTBhJDPOuHWYjlf8/XLJ0WtcEUDqpX
	64uLgpRYRG/WKlPAIIavWT/ZH+/W8LVQQ5X52siTZXVpiFWKgpuDoo2tWIioZLhDEAZy
	Tp8OXO1jmXfDSOXmojD2IddCMTTMXTFXCAOSDeDouK2eqkbJ7DfLExNGuVe5A3woLTnf
	oD5Tdzf2OvtNsXx5lYy+4SSs7tUCb82ikqN1Cloaj/t0XGdwbdG3hA6WzN5AlFdbEsYa
	4ZYg==
MIME-Version: 1.0
X-Received: by 10.140.83.17 with SMTP id i17mr14442255qgd.16.1409300498805;
	Fri, 29 Aug 2014 01:21:38 -0700 (PDT)
Received: by 10.140.225.16 with HTTP; Fri, 29 Aug 2014 01:21:38 -0700 (PDT)
In-Reply-To: <1409279688-22834-1-git-send-email-raj.khem@gmail.com>
References: <1409279688-22834-1-git-send-email-raj.khem@gmail.com>
Date: Fri, 29 Aug 2014 12:21:38 +0400
Message-ID: <CAA91j0VJesmNdxFh0hCSE7_oJUXqfozF4TEo8yQwPAEnD5W61g@mail.gmail.com>
Subject: Re: [PATCH] Fix build with glibc 2.20
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c01::229
Cc: Khem Raj <raj.khem@gmail.com>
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
X-List-Received-Date: Fri, 29 Aug 2014 08:21:41 -0000

On Fri, Aug 29, 2014 at 6:34 AM, Khem Raj <raj.khem@gmail.com> wrote:
> * grub-core/kern/emu/hostfs.c: squahes below warning
>   warning: #warning "_BSD_SOURCE and _SVID_SOURCE are deprecated, use _DEFAULT_SOURCE"

We still want it to compile under glibc < 2.20 as well. According to
ocumentation


To allow code that requires
              _BSD_SOURCE in glibc 2.19 and earlier and _DEFAULT_SOURCE in
              glibc 2.20 and later to compile without warnings, define both
              _BSD_SOURCE and _DEFAULT_SOURCE.

Could you test it and update patch accordingly?


>
> Signed-off-by: Khem Raj <raj.khem@gmail.com>
> ---
>  grub-core/kern/emu/hostfs.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/grub-core/kern/emu/hostfs.c b/grub-core/kern/emu/hostfs.c
> index 7e725f6..8dd8e65 100644
> --- a/grub-core/kern/emu/hostfs.c
> +++ b/grub-core/kern/emu/hostfs.c
> @@ -19,7 +19,7 @@
>
>  #include <config-util.h>
>
> -#define _BSD_SOURCE
> +#define _DEFAULT_SOURCE
>  #include <grub/fs.h>
>  #include <grub/file.h>
>  #include <grub/disk.h>
> --
> 2.1.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

