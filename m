Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dmahu-0003H8-8K
	for mharc-grub-devel@gnu.org; Tue, 29 Aug 2017 03:13:06 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46090)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1dmahr-0003FL-Aq
	for grub-devel@gnu.org; Tue, 29 Aug 2017 03:13:04 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1dmahq-00016S-5P
	for grub-devel@gnu.org; Tue, 29 Aug 2017 03:13:03 -0400
Received: from mail-oi0-x234.google.com ([2607:f8b0:4003:c06::234]:34061)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <fu.wei@linaro.org>) id 1dmahq-00015v-0f
	for grub-devel@gnu.org; Tue, 29 Aug 2017 03:13:02 -0400
Received: by mail-oi0-x234.google.com with SMTP id w10so21112137oie.1
	for <grub-devel@gnu.org>; Tue, 29 Aug 2017 00:13:00 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc; bh=6IRmMMhjVp4FhyGn0wVlnkU6eV9YmH7llmNT4kOONFw=;
	b=eLHx04oUpXUmCw7lk6YQTV93+HTUm1pauxu8CT7Brsx0HcP6zBxKOSdO6vxQHi2LIW
	zKxpq+a+6fAV+2SErJFur5W+g8xOhqNdCawfNQNQ2K4cw2allu0fz5Vz4CQEofINumEG
	39eDajQbV5H6XWzg++xsBvVgPYuxJv805R62E=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc;
	bh=6IRmMMhjVp4FhyGn0wVlnkU6eV9YmH7llmNT4kOONFw=;
	b=AAkpZhZa7AkoUBvbUDVesTmSQbu+mQRiMq3Gv5tAG7T3W+eSgGXpT41ox9TL0DDyMv
	MaBe4s/N2lRxCw/NJ1oCiYOjjNmnZhwEJniQA8D/yiAiohZ7zMmJhsfKMNCBrll2HfL6
	OAuIogaycuUtVFyo+bdnyi65Q2rmNZaTk6ywek3QwsGXQFowAne0iVPWZplPQYos1BMq
	JSNY9KXHkDWf4bx7lygmIhCBCB8tj8vDK5mIYcTVTTNVRZpzPIlHKy2BfmAa7qIo+cng
	KeVvUE6NOeDJgpm2rLuub964A67lHIgjGYIhIybXfbmNYzgi9DTfJOVWdIDygCf1IY44
	aO+w==
X-Gm-Message-State: AHYfb5jR0JBqjzbwNCuK125lW+8h+udfbCNuyPUGBJBSDbkGCIMjxyR+
	YY+1+zljtdMTdDKH6B33lUny99+Roa4q
X-Received: by 10.202.85.19 with SMTP id j19mr3191512oib.193.1503990779912;
	Tue, 29 Aug 2017 00:12:59 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.74.5.129 with HTTP; Tue, 29 Aug 2017 00:12:59 -0700 (PDT)
In-Reply-To: <1503945615-1720-2-git-send-email-konrad.wilk@oracle.com>
References: <1503945615-1720-1-git-send-email-konrad.wilk@oracle.com>
	<1503945615-1720-2-git-send-email-konrad.wilk@oracle.com>
From: Fu Wei Fu <fu.wei@linaro.org>
Date: Tue, 29 Aug 2017 15:12:59 +0800
Message-ID: <CADyBb7sm7mEYSTodFoJxHgaYkR0uz0BkqAdg7kwnOiYVvFp9xg@mail.gmail.com>
Subject: Re: [PATCH 1/2] Fix util/grub.d/20_linux_xen.in: Add xen_boot command
	support for aarch64
To: Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>
Cc: daniel.kiper@oracle.com, xen-devel@lists.xenproject.org, 
	The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4003:c06::234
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
X-List-Received-Date: Tue, 29 Aug 2017 07:13:04 -0000

Hi  Konrad,

Thanks for your feedback.

On 29 August 2017 at 02:40, Konrad Rzeszutek Wilk
<konrad.wilk@oracle.com> wrote:
> Commit d33045ce7ffcb7c1e4a60c14d5ca64b36e3c5abe introduced
> the support for this, but it does not work under x86 (as it stops
> 20_linux_xen from running).
>
> The 20_linux_xen is run under a shell and any exits from within it:
>

For your example

> (For example on x86):
> + /usr/bin/grub2-file --is-arm64-efi /boot/xen-4.9.0.gz
> [root@tst063 grub]# echo $?
> 1

I guess that is right behavior, then
      xen_loader="multiboot"
       module_loader="module"

 /boot/xen-4.9.0.gz is a xen binary for x86, right?

>
> will result in 20_linux_xen exciting without continuing
> and also causing grub2-mkconfig to stop processing.

maybe we are using different shell?  are you using ash?

>
> As in:
>
> [root@tst063 ~]#
>
> And no more.
>
> This patch wraps the invocation of grub-file to be a in subshell
> and to process the return value in a conditional. That fixes
> the issue.
>
> RH-BZ 1486002: grub2-mkconfig does not work if xen.gz is installed.
> CC: Fu Wei <fu.wei@linaro.org>
> Signed-off-by: Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>
> ---
>  util/grub.d/20_linux_xen.in | 9 ++++-----
>  1 file changed, 4 insertions(+), 5 deletions(-)
>
> diff --git a/util/grub.d/20_linux_xen.in b/util/grub.d/20_linux_xen.in
> index c002fc9..083bcef 100644
> --- a/util/grub.d/20_linux_xen.in
> +++ b/util/grub.d/20_linux_xen.in
> @@ -206,13 +206,12 @@ while [ "x${xen_list}" != "x" ] ; do
>      if [ "x$is_top_level" != xtrue ]; then
>         echo "  submenu '$(gettext_printf "Xen hypervisor, version %s" "${xen_version}" | grub_quote)' \$menuentry_id_option 'xen-hypervisor-$xen_version-$boot_device_id' {"
>      fi
> -    $grub_file --is-arm64-efi $current_xen
> -    if [ $? -ne 0 ]; then
> -       xen_loader="multiboot"
> -       module_loader="module"
> -    else
> +    if ($grub_file --is-arm64-efi $current_xen); then
>         xen_loader="xen_hypervisor"
>         module_loader="xen_module"
> +    else
> +       xen_loader="multiboot"
> +       module_loader="module"
>      fi
>      while [ "x$list" != "x" ] ; do
>         linux=`version_find_latest $list`
> --
> 2.1.4
>



-- 
Best regards,

Fu Wei
Software Engineer
Red Hat

