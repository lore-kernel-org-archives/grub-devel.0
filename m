Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PE1Co-0003Vj-GP
	for mharc-grub-devel@gnu.org; Thu, 04 Nov 2010 10:54:22 -0400
Received: from [140.186.70.92] (port=56190 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PDyft-0004At-3s
	for grub-devel@gnu.org; Thu, 04 Nov 2010 08:12:13 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@mail.ru>) id 1PDyfr-00028A-S9
	for grub-devel@gnu.org; Thu, 04 Nov 2010 08:12:12 -0400
Received: from smtp7.mail.ru ([94.100.176.52]:60164)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@mail.ru>) id 1PDyfr-00027b-9c
	for grub-devel@gnu.org; Thu, 04 Nov 2010 08:12:11 -0400
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mail.ru;
	s=mail; 
	h=Content-Type:To:From:Subject:Message-ID:Date:References:In-Reply-To:MIME-Version;
	bh=nrmCfrok+H+9tgF53sK+P9Jn+EFMw72YsC75qcxC81I=; 
	b=VehsXOXkQg0pA66A5rUM4HLVPjijDxdUerlwyysYio7z77lORRtvdI2gXm3I5ysBmkwAP4l+xJLtsuwPojoBVmwG5ZViXPRDs/HOhVvL3//9uKtP+rCyi/CiSiYtbmgH;
Received: from [209.85.161.41] (port=37194 helo=mail-fx0-f41.google.com)
	by smtp7.mail.ru with asmtp (TLSv1:RC4-MD5:128) id 1PDyfp-0003f1-00
	for grub-devel@gnu.org; Thu, 04 Nov 2010 15:12:09 +0300
Received: by fxm2 with SMTP id 2so1332145fxm.0
	for <grub-devel@gnu.org>; Thu, 04 Nov 2010 05:12:08 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.223.107.70 with SMTP id a6mr590289fap.113.1288872728465; Thu,
	04 Nov 2010 05:12:08 -0700 (PDT)
Received: by 10.223.146.11 with HTTP; Thu, 4 Nov 2010 05:12:08 -0700 (PDT)
In-Reply-To: <4CD0A554.5060404@zen.co.uk>
References: <4CD0A554.5060404@zen.co.uk>
Date: Thu, 4 Nov 2010 15:12:08 +0300
Message-ID: <AANLkTikuzD6=+y0rcidW+E93Gk-rMRhEvkWGiFc1fH9f@mail.gmail.com>
From: Andrey Borzenkov <arvidjaar@mail.ru>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-Mras: Ok
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Mailman-Approved-At: Thu, 04 Nov 2010 10:54:20 -0400
Subject: Re: Labels in grub2
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 04 Nov 2010 12:12:14 -0000

On Wed, Nov 3, 2010 at 2:57 AM, Barry Jackson <zen25000@zen.co.uk> wrote:
>
> In the meantime I have made some patches to demonstrate this idea in grub
> 1.98 which I have attached.
>

gmail does not make it easy to quote patches :(

> --- /usr/sbin/grub2-mkconfig	2010-11-02 22:38:20.610505816 +0000
> +++ grub2-mkconfig	2010-11-02 22:35:32.000000000 +0000
> +GRUB_DEVICE_LABEL=$(blkid ${GRUB_DEVICE}| grep "LABEL=" |tr -s 'LABEL=' '*' | cut -d* -f2 | cut -d'"' -f2)

This is very elaborate way to implement

GRUB_DEVICE_LABEL="$(blkid -s LABEL -o value ${GRUB_DEVICE})"

:)

And you have to check whether blkid exists ...

> @@ -226,6 +233,8 @@
>   GRUB_INIT_TUNE \
>   GRUB_SAVEDEFAULT
>
> +
> +
>  if test "x${grub_cfg}" != "x"; then

You probably should not introduce unrelated formatting changes.

> --- /etc/grub.d/10_linux	2010-11-02 22:25:19.849508548 +0000
> +++ 10_linux	2010-11-02 22:05:31.000000000 +0000
> @@ -42,11 +42,17 @@
> +# If A label exists and GRUB_USE_LABEL=true is in /etc/default/grub  (bcj)
> +   if [ "x${GRUB_DEVICE_LABEL}" != "x" ] && [ "x${GRUB_USE_LABEL}" = "xtrue" ]; then
> +      LINUX_ROOT_DEVICE=LABEL=${GRUB_DEVICE_LABEL}

Label may contain spaces as opposed to UUID, I think. Although I guess
in real life label with spaces will cause much more problem elsewhere.
 Same in grub-mkconfig_lib patch BTW

> They work fine for me, with GRUB_USE_LABEL="true" set in /etc/default/grub
> in my Mandriva-Linux systems.
>
> A grub.cfg produced with a patched grub2 is attached also.
>
> I am not a professional programmer, so I would appreciate any constructive
> criticism, and your comments in general on this idea.

I think it is fine as option as long as it is not default. Labels have
much more chances to duplicate than UUIDs.

