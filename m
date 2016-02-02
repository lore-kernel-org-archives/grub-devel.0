Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aQb0m-0005UQ-1u
	for mharc-grub-devel@gnu.org; Tue, 02 Feb 2016 08:28:52 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40561)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aQb0i-0005TT-Ol
	for grub-devel@gnu.org; Tue, 02 Feb 2016 08:28:49 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aQb0h-00045A-R2
	for grub-devel@gnu.org; Tue, 02 Feb 2016 08:28:48 -0500
Received: from mail-ig0-x233.google.com ([2607:f8b0:4001:c05::233]:33432)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aQb0h-000454-Lh
	for grub-devel@gnu.org; Tue, 02 Feb 2016 08:28:47 -0500
Received: by mail-ig0-x233.google.com with SMTP id z14so60445325igp.0
	for <grub-devel@gnu.org>; Tue, 02 Feb 2016 05:28:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=8dkgXJnxjPyfZ167FTVGfg12qKcW7Nw1hdH5TRgCKWw=;
	b=V95YJ8veyuKEKe56/pwYfx6B3ErMY3npyJ6D/LPvvd38OQSW2tbkzV4OuokGcCTkR/
	gjsdpL8r+UB9k5LTWeQND9VUJnY4iszCYMRXU/j51D4C5UZ/jnjxFbYNBuhuxeCVFodw
	kZWRB3pPy/lyqK3re34Hvkd38HsuVK9C2uBa2QdxyfaOC33n9F4RdVnuR2X+N0YJ0RfA
	F0OWNQBGibpaJ0O6ijyRNrLiFhCmdL+/9O9DHPf6V1kAfUe/dd+urBke3KIuS82+Wd6P
	rP2zfTjyH2FegPTteRWdxZ1kcrzaqTvRtK5yugVtzbn8KyO5F7NBZN0EZfkTREwN1sxh
	UaJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-type;
	bh=8dkgXJnxjPyfZ167FTVGfg12qKcW7Nw1hdH5TRgCKWw=;
	b=lCNAKs98YADGCfQHrmJ6HY0DxByFMRtbCDSotFS0sdWY32KzZkRCVOoi+femilJUVH
	1gE/hbBCUYXSUouAruE4o6V9Bg8nmalJTMK45910PfRdJtaUokvrFJcMZJG61eQGqUNY
	bxYZVz/jJ7JC9779kvYHs+cG1NEZ2R8oUa3r22HxTwTZZW6AllZiNrnir8kAaoBraVmW
	drdJjVs7OQEbNgZIZHn78Uhg+ZNX6TUhDh5XwEGcx2XWhIHcozQzV9gzz5DgxJKsbVNs
	ZeHj2bbWXpHDfvurMhfGJ9n5VP6w7bYmxz+h88EaqCq4ZcZgzkELhmUaEFfi0fKnZXy0
	J6dw==
X-Gm-Message-State: AG10YOQkB+9EwmuLQaSa8Nmg8FSI88xqn5pE1ri1Hynurq3Lg1629MB6VQv5quDbeAQG4iMRc/qpLFhxi/JrPA==
MIME-Version: 1.0
X-Received: by 10.50.61.132 with SMTP id p4mr17483751igr.55.1454419727203;
	Tue, 02 Feb 2016 05:28:47 -0800 (PST)
Received: by 10.107.154.73 with HTTP; Tue, 2 Feb 2016 05:28:47 -0800 (PST)
In-Reply-To: <CAOxTRzqwQ8Eam54AXVMNqZB_X4CbinJvupekKjk3iK1DacBGFQ@mail.gmail.com>
References: <CAOxTRzqwQ8Eam54AXVMNqZB_X4CbinJvupekKjk3iK1DacBGFQ@mail.gmail.com>
Date: Tue, 2 Feb 2016 16:28:47 +0300
Message-ID: <CAA91j0UZ6CyL5eMRDe3T4wY4C0-Oip9UdhRWC_b4BrD46euGaQ@mail.gmail.com>
Subject: Re: [PATCH] usb: Remove a meaningless blank line
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4001:c05::233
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
X-List-Received-Date: Tue, 02 Feb 2016 13:28:50 -0000

This is not meaningless, it is page break.

On Tue, Feb 2, 2016 at 4:16 PM, ByeoungWook Kim <quddnr145@gmail.com> wrote:
> The `126 line` was a meaningless blank.
> 126 line was '^L'.
>
> Signed-off-by: Byeoungwook Kim <quddnr145@gmail.com>
> ---
>  grub-core/bus/usb/usbhub.c | 1 -
>  1 file changed, 1 deletion(-)
>
> diff --git a/grub-core/bus/usb/usbhub.c b/grub-core/bus/usb/usbhub.c
> index 34a7ff1..98246b7 100644
> --- a/grub-core/bus/usb/usbhub.c
> +++ b/grub-core/bus/usb/usbhub.c
> @@ -123,7 +123,6 @@ grub_usb_hub_add_dev (grub_usb_controller_t controller,
>    return dev;
>  }
>
> -^L
>  static grub_usb_err_t
>  grub_usb_add_hub (grub_usb_device_t dev)
>  {
> --
> 2.5.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

