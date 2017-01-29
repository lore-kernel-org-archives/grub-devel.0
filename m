Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cXmM7-0001yd-50
	for mharc-grub-devel@gnu.org; Sun, 29 Jan 2017 05:05:07 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54763)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cXmM4-0001yM-O7
	for grub-devel@gnu.org; Sun, 29 Jan 2017 05:05:05 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cXmLz-000262-QO
	for grub-devel@gnu.org; Sun, 29 Jan 2017 05:05:04 -0500
Received: from mail-lf0-x243.google.com ([2a00:1450:4010:c07::243]:34356)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <arvidjaar@gmail.com>) id 1cXmLz-00025s-I9
	for grub-devel@gnu.org; Sun, 29 Jan 2017 05:04:59 -0500
Received: by mail-lf0-x243.google.com with SMTP id q89so29172650lfi.1
	for <grub-devel@gnu.org>; Sun, 29 Jan 2017 02:04:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to:content-transfer-encoding;
	bh=7kavuKQfwj5NozEZCfAypYUup1p/hqIuZ8yW4vKx+Bo=;
	b=dK0+UNplLnmAxFybUvpfzZYWEE0Reu8XodchnF5s+VjREB0PoUOfuifz5igxRliHpc
	ETLRbmBEo7u7GkMWgmJCpiiuMhdQUUNmZtdLe6igKSsgNX3pmuo6k9gayTCjqGjAjUun
	vkpMq/OIviGMR4T7OPyKpnivcozYITdxZmaaXyNTR3pd4xFokua/vf5/jke6J/+nxAc3
	S2yc0uE7JrgJBQ05bGFicIYuBc8SN6liFb2/rDofvnUJVAE9lRnKk/paIFc1BsfY1QIB
	srPuR+LtJRq3j7IsKacYgMCpXSyaziS7ekXtQR/uRnBh00LteD6CrOtLRemeKNgvdkX9
	4Q9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:subject:to:references:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-transfer-encoding;
	bh=7kavuKQfwj5NozEZCfAypYUup1p/hqIuZ8yW4vKx+Bo=;
	b=ZI5XPZowWT1VU2qyvYn/WtDFhUhiNpu2zpXui4V4azYHPjhsy8u5u/REx5xrNRFKDR
	+ypUPe7QgYEDikSFsp+RzZ6zcy6vJIYfqTaZvP9olwAq0ipgTqvHduKOKgmqGMnlMVak
	27Ul9tUgSTykgox0bjpXhe6nrd2lgGP7MCyYpIrXdh2OOiGQZYvd6VAXbuNCBDAAmUM9
	GRxn7bVuK5B0ypIzn3LajU3LMywisGfXepG19oeW8gAJgjuy1sbzXAph6gMwolh5AZFO
	BD/mrTsUJUvAVSec4Vwhn8jZmkHDSaISpwBhhCZy4d72YdaUlsWMU6sxA2pOheleygyF
	g7Dw==
X-Gm-Message-State: AIkVDXI7ymc27cyxlf9nHBOADxC4eecFVZGOzh2p+zqGeZlrlQHaIBKLjYGzYJYnsRc3aA==
X-Received: by 10.46.5.130 with SMTP id 124mr6036181ljf.17.1485684297846;
	Sun, 29 Jan 2017 02:04:57 -0800 (PST)
Received: from [192.168.1.3] (ppp109-252-90-129.pppoe.spdop.ru.
	[109.252.90.129])
	by smtp.gmail.com with ESMTPSA id p19sm2723152lfe.1.2017.01.29.02.04.56
	for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sun, 29 Jan 2017 02:04:57 -0800 (PST)
Subject: Re: [PATCH] Ignore xen all_video module emptiness
To: grub-devel@gnu.org
References: <CAEaD8JNQd7vdfcq=v4PZWv=x9ZPBm4zOs63K6P3sDLn09L7pUQ@mail.gmail.com>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Message-ID: <6a13c5d5-362b-718f-51e7-a1ff7451afc5@gmail.com>
Date: Sun, 29 Jan 2017 13:04:56 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.7.0
MIME-Version: 1.0
In-Reply-To: <CAEaD8JNQd7vdfcq=v4PZWv=x9ZPBm4zOs63K6P3sDLn09L7pUQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c07::243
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
X-List-Received-Date: Sun, 29 Jan 2017 10:05:05 -0000

29.01.2017 12:37, Vladimir 'phcoder' Serbinenko пишет:
> Not tested yet. If there are no opposition I'll test and commit it.
> 
> 
...
> diff --git a/util/grub-module-verifierXX.c b/util/grub-module-verifierXX.c
> index 9c04caa..c79c1cb 100644
> --- a/util/grub-module-verifierXX.c
> +++ b/util/grub-module-verifierXX.c
...
> -check_symbols (const struct grub_module_verifier_arch *arch, Elf_Ehdr *e)
> +check_symbols (const struct grub_module_verifier_arch *arch,
> +	       Elf_Ehdr *e, const char *modname,
> +	       const char **whitelist_empty)
>  {
>    Elf_Sym *sym;
>    Elf_Word size, entsize;
> @@ -196,7 +212,12 @@ check_symbols (const struct grub_module_verifier_arch *arch, Elf_Ehdr *e)

I guess it needs some explanation in comments just before this line,
otherwise OK from me.

>    sym = get_symtab (arch, e, &size, &entsize);
>    if (!sym)
>      {
> -      Elf_Shdr *s = find_section (arch, e, ".moddeps");
> +      Elf_Shdr *s;
> +
> +      if (is_whitelisted (modname, whitelist_empty))
> +	return;
> +
> +      s = find_section (arch, e, ".moddeps");
>  
>        if (!s)
>  	grub_util_error ("no symbol table and no .moddeps section");


