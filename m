Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ccoEe-0000fc-9r
	for mharc-grub-devel@gnu.org; Sun, 12 Feb 2017 02:06:12 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53536)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ccoEb-0000fD-Cl
	for grub-devel@gnu.org; Sun, 12 Feb 2017 02:06:10 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ccoEY-0006r3-9v
	for grub-devel@gnu.org; Sun, 12 Feb 2017 02:06:09 -0500
Received: from mail-lf0-x244.google.com ([2a00:1450:4010:c07::244]:34598)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <arvidjaar@gmail.com>) id 1ccoEY-0006qz-3R
	for grub-devel@gnu.org; Sun, 12 Feb 2017 02:06:06 -0500
Received: by mail-lf0-x244.google.com with SMTP id q89so6020060lfi.1
	for <grub-devel@gnu.org>; Sat, 11 Feb 2017 23:06:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to:content-transfer-encoding;
	bh=cVPRBYHdzLqNnkCSZN7PDLYTLOQ9zr+ff5+uty4WGJo=;
	b=VI1H+sAl/0qukZTL5B6HGa5VGchjM7Qisj34E33lXrWP5YQaU3LUFznxrraOZd5PVc
	cIt0nNlmY5q+UMbRR7LE1dT80Un3VT/s2MWjAWXSiUvOZChW5P113di24eCE239ovL/T
	mzm4ysm4JUNmf7N0/TG3EvHv0GwgNgyN8cdotJgtXENw4KJnGooEhA//FgFQDIhivmnP
	/J5wXZYkFoPtwbzHCEj0tZ4GHZD4nmPUEP+kjZeFlXmcjR4pw+7h2KvgTpMQX+skxvtp
	w9IcujwZyNtt3zDtB17kOlfTm/OyFn42Nev6B2g3C63+VG0NfyiLyHAYqESR1CnB1WWv
	9O0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:subject:to:references:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-transfer-encoding;
	bh=cVPRBYHdzLqNnkCSZN7PDLYTLOQ9zr+ff5+uty4WGJo=;
	b=r20QNWFjnRdL3Q2mdZWDWmKzDDfta3gyBjXoOjDaGojlB03RaA/AwvNKsh0qIz/B3Z
	3v8GVgTy/eXqe0c2qQavmi0WjnxFYtb8n1l+1rKf5cxeG/PyZfQbucOuQ1jhQLSumsoF
	8FtBIrwJ8n+cGKOWD07AwKgobTCMAkBiUm9krNrAK69bL5fpOPNTi2cK99M1+DaiJ+KW
	OQQNEB7esP+HUZJYt2QQ1c+It8mHu1puS3W/yQAM4XXsx2OcJ7XhaffLwzXzHIUwpLfI
	mD8HLZ2H1kh6/5B9tZJlhxQPLEUSeM5rg0ZD29VKfQvpNVjYnkw2/f9rGI6/nOCvy7X3
	pgwg==
X-Gm-Message-State: AMke39lMlGoaX1vO7dYKTQPxRN7DKk/7csJwEn9LsOnLq0EYuEEGP/bjbIRIyfk2kYDsQw==
X-Received: by 10.46.8.18 with SMTP id 18mr600570lji.35.1486883164629;
	Sat, 11 Feb 2017 23:06:04 -0800 (PST)
Received: from [192.168.1.6] (ppp109-252-90-129.pppoe.spdop.ru.
	[109.252.90.129]) by smtp.gmail.com with ESMTPSA id
	y16sm1169986lfg.63.2017.02.11.23.06.03
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sat, 11 Feb 2017 23:06:03 -0800 (PST)
Subject: Re: pvgrub2 legacy_configfile issues: /sbin/init exec error -8
To: The development of GNU GRUB <grub-devel@gnu.org>,
	Andy Smith <andy@strugglers.net>
References: <20170211135314.GY21587@bitfolk.com>
	<ea0a82ac-4879-df9c-8f00-64901dd4dbd6@gmail.com>
	<20170211152643.GH1804@bitfolk.com> <20170211171934.GJ1804@bitfolk.com>
	<c2aac08e-3249-c97f-ea41-be13c8c63991@gmail.com>
	<CAEaD8JPFfFvRk8Vk9vYCqWd_aRYFS_BxwvVVbFi4oWGYGOYB1A@mail.gmail.com>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Message-ID: <b4fbe398-a79c-49f7-4da4-bdb9a32821c5@gmail.com>
Date: Sun, 12 Feb 2017 10:06:02 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.7.0
MIME-Version: 1.0
In-Reply-To: <CAEaD8JPFfFvRk8Vk9vYCqWd_aRYFS_BxwvVVbFi4oWGYGOYB1A@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c07::244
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
X-List-Received-Date: Sun, 12 Feb 2017 07:06:10 -0000

12.02.2017 00:07, Vladimir 'phcoder' Serbinenko пишет:
...
>>
> For multiboot module old grub was passing module file name on module
> command line, so legacy_configfile should replicate this behaviour. But in
> Linux case it shouldn't have ended up loading twice. We need additional
> code in legacy_initrd. Please try the attached patch
> 
...
> 
> 
> diff --git a/grub-core/commands/legacycfg.c b/grub-core/commands/legacycfg.c
> index dd9d9f1..24546bf 100644
> --- a/grub-core/commands/legacycfg.c
> +++ b/grub-core/commands/legacycfg.c
> @@ -517,7 +517,7 @@ grub_cmd_legacy_initrd (struct grub_command *mycmd __attribute__ ((unused)),
>  #endif
>  			   );
>  
> -      return cmd->func (cmd, argc, args);
> +      return cmd->func (cmd, argc ? argc - 1 : 0, args + 1);

If the goal is to be compatible with legacy grub, it is not compatible
(nor was) - legacy grub "initrd" ignored all extra arguments to "initrd"
command while we attempt to load them as additional initrd components.

Nor did legacy grub attempt to quote command line for multiboot kernel
or modules.

>      }
>    if (kernel_type == MULTIBOOT)
>      {
> 
> 
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
> 


