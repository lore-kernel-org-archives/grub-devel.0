Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KJmOI-0002Kh-Aj
	for mharc-grub-devel@gnu.org; Fri, 18 Jul 2008 05:36:42 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KJmOF-0002KE-69
	for grub-devel@gnu.org; Fri, 18 Jul 2008 05:36:39 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KJmOD-0002K2-II
	for grub-devel@gnu.org; Fri, 18 Jul 2008 05:36:38 -0400
Received: from [199.232.76.173] (port=56210 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KJmOD-0002Jx-82
	for grub-devel@gnu.org; Fri, 18 Jul 2008 05:36:37 -0400
Received: from ti-out-0910.google.com ([209.85.142.190]:14201)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KJmOC-0006E4-Ow
	for grub-devel@gnu.org; Fri, 18 Jul 2008 05:36:37 -0400
Received: by ti-out-0910.google.com with SMTP id u5so223156tia.10
	for <grub-devel@gnu.org>; Fri, 18 Jul 2008 02:36:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=oFKuWD+8so8Q91zlvKaNm2Isg3ILO8av8xQxHkJCYT4=;
	b=XxJwKF+vwjtPwmDLc0ReQC+0e4dSzzjdWDPrpPqL6X8jGJIHjFdt0v10YfOeniikvo
	bsXtUBKtYhGv7aXaToxdZydnt8C/090rBrVn0YhS4vaJ/iONSjVnCXUJSvgn8qg28F+i
	dLf9A69od+QpBPSmA0yyBwj921oSCEuxklrIA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=EZu4vUnU02pLgnDpOOZWpbxxPqLNQjRfVmW3WO1NLFjAI3w0bJu/i2uAtjpxQ4m39g
	5qpid2UI7CmCpLbE3KPFXgxOdyH8URi7qhNHzwJ6ct2A1AwiSpCYgKP1dux/S1MPfcFT
	bB/3WDij3KmnjYQeBWQ9SDF82DWJQHnggmdic=
Received: by 10.110.70.5 with SMTP id s5mr2491557tia.27.1216373794799;
	Fri, 18 Jul 2008 02:36:34 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Fri, 18 Jul 2008 02:36:34 -0700 (PDT)
Message-ID: <ca0f59980807180236o7d4a3b21t7756e325ae27bef7@mail.gmail.com>
Date: Fri, 18 Jul 2008 17:36:34 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <ca0f59980807172322t4eeac29fne9c65aaecfbe6aae@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <20080718013855.f0poewmohkwckcog-cebfxv@webmail.spamcop.net>
	<ca0f59980807172318w11441436md1d23c394a29de0c@mail.gmail.com>
	<ca0f59980807172322t4eeac29fne9c65aaecfbe6aae@mail.gmail.com>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Warnings in kern/dl.c
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 18 Jul 2008 09:36:39 -0000

Hi,

I have another thought about this issue, it's actually caused by
different working environment for the same file. For kern/dl.c, there
are three modes:

1. Target mode
When it's used in boot environment, it's in target mode, for example, i386.

2. Host mode
When it's used in tools like grub-emu, it's in host mode, for example, x86_64.

3. Cross mode
When it's used in grub-mkimage, it's in cross mode. It runs in x86_64,
but produce image that will be used in i386.

For these three modes, we have only one controlling macro, GRUB_UTIL,
so it can't cover all cases. To solve this, we can either:

a. Add new macro, for example GRUB_CROSS or GRUB_MKIMAGE.

or

b. Drop one of the usage.

But actually, host mode is not useful, we can't load external modules
in grub-emu, so support 1 and 3 is enough.

BTW, kern/dl.c has issue as well. For example, grub_dl_resolve_symbol
returns void*. It should be Elf_Addr, so that it can expand to the
correct type according to GRUB_TARGET_SIZEOF_VOID_P.

-- 
Bean


