Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aP5C9-0000qk-FK
	for mharc-grub-devel@gnu.org; Fri, 29 Jan 2016 04:18:21 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59875)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aP5C6-0000qd-TN
	for grub-devel@gnu.org; Fri, 29 Jan 2016 04:18:20 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aP5C5-0004z1-HS
	for grub-devel@gnu.org; Fri, 29 Jan 2016 04:18:18 -0500
Received: from mail-io0-x243.google.com ([2607:f8b0:4001:c06::243]:34122)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aP5C5-0004yx-8j
	for grub-devel@gnu.org; Fri, 29 Jan 2016 04:18:17 -0500
Received: by mail-io0-x243.google.com with SMTP id k127so6114232iok.1
	for <grub-devel@gnu.org>; Fri, 29 Jan 2016 01:18:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=QjyHhVQsxQcVNNRMewGA2Ci3Uwe//BGV7GJZIzutKZA=;
	b=OlzMZoniOMjEmifPbdLashv7GM9MEN5tZvmUN3ft3+G7yrgqUyMHuOuaG2UVshbyLm
	NTYyBACRdHeKnDvTjNaVEMyNP4z/ylLxtVFM135cd8ohbOnvvFzhcvE0SOb+PMvxozH/
	pnBqvQSYDdphGkteANEcrgQIdbWDBBXNMpIGsSAlFai1+ew0ES00Juy1f1lDX/O+gZtm
	03dNS8um3ZNpWNCKB/sNs3y2tehzHPEEckiVMEDVe6AYG6TVPXJFAIsiJcNKKf5EN+GV
	lb+IPomvvlu1WHbb4OKdd/O1xVfBGl9Ch5n5vePLBE6WZPGNfvE8ag5EZLYgAlJzfErv
	4JaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc:content-type;
	bh=QjyHhVQsxQcVNNRMewGA2Ci3Uwe//BGV7GJZIzutKZA=;
	b=YOb0Ay9bH0LeLp2R89bf2zghp/bBao89Y70xb7m1zny5XEzCBnQ1ojksqvOAjGBR5P
	KNtVBD2L4vSIO+/GLGj/vthDBc0MOyog0aJBFdYNAknGnkBWiBE+hzl5KAu9RqWIWX0g
	AcPEqOfdnmjjYA3TM8r/EwaMsGeEjBxgpt5UVVw+vSASxlkTban3GX43XlmFHsKSjJUv
	Dm1pqw2bPXY/YWCCcKTfM6t5+G9H7JWT0Bfw5Ih1UU0Uq5hRnfLijeucRjjz4Q/xPBbM
	Ly7/h82KscUqcpOaFCyZNvpel+3vPx7fmFay5sM8Gs84+RaXVcMoLMwEcTbjTinbig1a
	f+3Q==
X-Gm-Message-State: AG10YOScPGkPWPdf1oYapBwqNRFt22nXW0/tTjFMB7q/PefyWBfgEEDOYP4tHhNmm/84ELi8+ax7YywZ0JPfLQ==
MIME-Version: 1.0
X-Received: by 10.107.159.7 with SMTP id i7mr8396483ioe.29.1454059096479; Fri,
	29 Jan 2016 01:18:16 -0800 (PST)
Received: by 10.107.154.73 with HTTP; Fri, 29 Jan 2016 01:18:16 -0800 (PST)
In-Reply-To: <39de9fe252169e0cb83b1216667ea879e555a70c@atmail.dreamhost.com>
References: <1cf383303135546a37c29c688f85327142ac55fc@atmail.dreamhost.com>
	<39de9fe252169e0cb83b1216667ea879e555a70c@atmail.dreamhost.com>
Date: Fri, 29 Jan 2016 12:18:16 +0300
Message-ID: <CAA91j0UzAEvBSdvThzX3PZmCTQjsH98udw3=4hLDr5weN-szfw@mail.gmail.com>
Subject: Re: [PATCH v2] Initial support for the android bootimg filesystem.
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: Shea Levy <shea@shealevy.com>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4001:c06::243
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Fri, 29 Jan 2016 09:18:20 -0000

On Fri, Jan 29, 2016 at 2:48 AM,  <shea@shealevy.com> wrote:
> Is it important that this go the "dedicated loader" route? It looks like
> quite a bit of work to abstract out the functionality of the "linux" and
> "initrd" commands in a way that enables reuse from other commands.
>

"It needs work" is rather weak argument against doing something.

Actually it is not that much work, at least for initial
implementation. You could use "anonymous" files that are instantiated
on the fly (see verify command for example how to do it); that needs
minimal changes to linux/initrd to split out front end part that opens
files. All further processing would then be shared.

>
> The main reason was that it wasn't clear how to easily reuse the code in the
> linux module to load the kernel and initrd; a secondary reason is to allow
> overriding the kernel command line or whatever provided in the bootimg. If

Dealing with stored command line on grub shell level is not simpler
due to fun with word splitting and quoting. Working with it in C would
be easier. But here again is the question if we can treat Android as
Linux. E.g. does Android support (or required to support) vga and mem
parameters? If not, this part is obviously redundant.

Nothing prevents Android command from supporting extra kernel
arguments that override stored command line.

> there is a relatively straightforward path to fix the first one, though, I'm
> happy to do that and figure out ways to override later once the need
> actually arises, if ever.
>
> ~Shea
>
>
>
> ----- Original Message -----
> From:
> "The development of GNU GRUB" <grub-devel@gnu.org>
>
> To:
> "The development of GNU GRUB" <grub-devel@gnu.org>
> Cc:
> "Shea Levy" <shea@shealevy.com>
> Sent:
> Wed, 27 Jan 2016 10:22:34 +0300
> Subject:
> Re: [PATCH v2] Initial support for the android bootimg filesystem.
>
>
> On Tue, Jan 26, 2016 at 10:42 PM, Shea Levy <shea@shealevy.com> wrote:
>> Currently, the kernel and, if present, the ramdisk are made available as
>> regular files.
>
> ...
>> +
>> +struct boot_img_hdr
>> +{
>> + uint8_t magic[BOOT_MAGIC_SIZE];
>> +
>> + uint32_t kernel_size;
>> + uint32_t kernel_addr;
>> +
>> + uint32_t ramdisk_size;
>> + uint32_t ramdisk_addr;
>> +
>> + uint32_t second_size;
>> + uint32_t second_addr;
>> +
>> + uint32_t tags_addr;
>> + uint32_t page_size;
>> + uint32_t unused[2];
>> +
>> + uint8_t name[BOOT_NAME_SIZE];
>> +
>> + uint8_t cmdline[BOOT_ARGS_SIZE];
>> +
>> + uint32_t id[8];
>> +
>> + uint8_t extra_cmdline[BOOT_EXTRA_ARGS_SIZE];
>> +} GRUB_PACKED;
>> +
>
> What is the use case for exposing it as filesystem in the first place?
> Dedicated android loader that reads them looks more logical.
>
> Should this layout/content ever change in the future it will be near
> to impossible to modify without breaking unknown number of users
> relying on it; while simple
>
> android hd1,msdos4
>
> can transparently handle any forward and backward compatibility
> without impacting existing grub.cfg.
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

