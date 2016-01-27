Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aOKR3-0008K5-To
	for mharc-grub-devel@gnu.org; Wed, 27 Jan 2016 02:22:37 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47728)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aOKR1-0008Jz-Ux
	for grub-devel@gnu.org; Wed, 27 Jan 2016 02:22:36 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aOKR1-0001Gz-0c
	for grub-devel@gnu.org; Wed, 27 Jan 2016 02:22:35 -0500
Received: from mail-io0-x232.google.com ([2607:f8b0:4001:c06::232]:34968)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aOKR0-0001Gr-SU
	for grub-devel@gnu.org; Wed, 27 Jan 2016 02:22:34 -0500
Received: by mail-io0-x232.google.com with SMTP id 77so10040337ioc.2
	for <grub-devel@gnu.org>; Tue, 26 Jan 2016 23:22:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=cunLFcy4VcRh/dMQtaNTwKjY9zQv0NI2HpiibjgwXu4=;
	b=qxIG6qeRNt26xKlujhrIZzp0q9tx6Qbawrh2Qr9bj6TnOTa2jEJjf54c6ZUjmdYrM7
	GVvw7Q/0XDqBMJrzh2LBAg54fX5pi1BKay8mH07MHe0LNnm1Zzotbbcg4zFs6QiYRNB5
	u+3FfDlEhkkUz9uTN+6QhZqNGL+3j/6KsOi9AcNdAF67KCN8GkG6Vhqhq8LEekQlE8IV
	zhjWJCv8U7116ZXB4ouVL39xqAwfkRxVAsoQeS5KQoE3uW98D/FxeiuCEWynUER/R4tz
	3YtlHRhUPlYt+XnNBFvwd/uO9oca9KR34SAZzmpXqYJWc702B2jt0AlJCMPrP4MFEZjI
	NYqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc:content-type;
	bh=cunLFcy4VcRh/dMQtaNTwKjY9zQv0NI2HpiibjgwXu4=;
	b=mLcGarsQyMFBK+BcnF3yGhFsvpFxvcqUFrz3VutvNG4lKXnmNF6LoTUuWv8de5VliR
	hGJ3MP8eHAj2Rh8nM8wKozReVblK1mIg9hvuvF1N81xKFnMLz2R3tjI0rLkE+4h7tQh2
	JdWZ6FJl7MflECC8z7fIgSOgM0FKJbMGCM4j7cYsxffxlEHxGRG2UukNSNNk2h1WM+1O
	MB8+pV+OnLfkfdSUeZdEuqc8eOsty3q0X6E/Hxxk2V7lcr1WIvzi9HsVM9wefclaKf2w
	CsnoMWm5V9bOHTWQBPJ6ll9s6QgUuJOK9Z1Bagow4JOgri+GXJ2h+a0Omq8eDiV9w68v
	mDjw==
X-Gm-Message-State: AG10YOQ3aTv3HeODEDcMyHV/C2EixV6vzF+4nd5xybQnEsHv1xwcem1DEGEAlHgET4LSF18QBapZUBzphsVWbQ==
MIME-Version: 1.0
X-Received: by 10.107.159.7 with SMTP id i7mr24908338ioe.29.1453879354413;
	Tue, 26 Jan 2016 23:22:34 -0800 (PST)
Received: by 10.107.154.73 with HTTP; Tue, 26 Jan 2016 23:22:34 -0800 (PST)
In-Reply-To: <1453837349-30403-1-git-send-email-shea@shealevy.com>
References: <1453837349-30403-1-git-send-email-shea@shealevy.com>
Date: Wed, 27 Jan 2016 10:22:34 +0300
Message-ID: <CAA91j0VAgxywMDcMt7xSe7=YLTNaigoraBtXaXm_xp9CVgZfoA@mail.gmail.com>
Subject: Re: [PATCH v2] Initial support for the android bootimg filesystem.
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4001:c06::232
Cc: Shea Levy <shea@shealevy.com>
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
X-List-Received-Date: Wed, 27 Jan 2016 07:22:36 -0000

On Tue, Jan 26, 2016 at 10:42 PM, Shea Levy <shea@shealevy.com> wrote:
> Currently, the kernel and, if present, the ramdisk are made available as
> regular files.

...
> +
> +struct boot_img_hdr
> +{
> +  uint8_t magic[BOOT_MAGIC_SIZE];
> +
> +  uint32_t kernel_size;
> +  uint32_t kernel_addr;
> +
> +  uint32_t ramdisk_size;
> +  uint32_t ramdisk_addr;
> +
> +  uint32_t second_size;
> +  uint32_t second_addr;
> +
> +  uint32_t tags_addr;
> +  uint32_t page_size;
> +  uint32_t unused[2];
> +
> +  uint8_t name[BOOT_NAME_SIZE];
> +
> +  uint8_t cmdline[BOOT_ARGS_SIZE];
> +
> +  uint32_t id[8];
> +
> +  uint8_t extra_cmdline[BOOT_EXTRA_ARGS_SIZE];
> +} GRUB_PACKED;
> +

What is the use case for exposing it as filesystem in the first place?
Dedicated android loader that reads them looks more logical.

Should this layout/content ever change in the future it will be near
to impossible to modify without breaking unknown number of users
relying on it; while simple

android hd1,msdos4

can transparently handle any forward and backward compatibility
without impacting existing grub.cfg.

