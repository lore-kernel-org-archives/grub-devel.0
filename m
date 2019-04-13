Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hFGJM-0001Bn-2z
	for mharc-grub-devel@gnu.org; Sat, 13 Apr 2019 06:55:04 -0400
Received: from eggs.gnu.org ([209.51.188.92]:33240)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <adrian15sgd@gmail.com>) id 1hFGJJ-0001AZ-W8
	for grub-devel@gnu.org; Sat, 13 Apr 2019 06:55:03 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <adrian15sgd@gmail.com>) id 1hFGJI-0002NW-TD
	for grub-devel@gnu.org; Sat, 13 Apr 2019 06:55:01 -0400
Received: from mail-wm1-x344.google.com ([2a00:1450:4864:20::344]:35776)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <adrian15sgd@gmail.com>)
	id 1hFGJI-0002N7-Go
	for grub-devel@gnu.org; Sat, 13 Apr 2019 06:55:00 -0400
Received: by mail-wm1-x344.google.com with SMTP id y197so2109054wmd.0
	for <grub-devel@gnu.org>; Sat, 13 Apr 2019 03:54:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=subject:to:cc:references:from:message-id:date:user-agent
	:mime-version:in-reply-to:content-language:content-transfer-encoding;
	bh=bnZnfid6gppnvQbOCe5/YFOqZYe6y9ar69J5DWA3OXI=;
	b=ajoSDVdn/z7VXRq4PQ2RLJY/iqrlu/bgobFRqy8yOBHI4Y5xAeLDipG78wDSeC0arY
	BDBFqz0onU0BYFYd8IG5/KA0EBumIIL19x8olNsk4zMuGvp18VhtiOStmKQtHExAWgAH
	sXCMEVmOVnWiiP4iFFjVcemSKpBHu8gTVTiDc25Ng/bmtjcYrifHlvEjkrGzz1bwViqZ
	RbmYPcCzYdAlZluKxkda3h9xwuoNcU6PaDcDtuuFEYumxrNHovGYIYfa5MXQsTZ2bfVH
	+YX8lkjL1h4pZqL06RKUnFFJuNzY9YbFrlRxua/R57ZIUDu1a4qMpxi24jJNX5JsKKox
	m4pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:subject:to:cc:references:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-language
	:content-transfer-encoding;
	bh=bnZnfid6gppnvQbOCe5/YFOqZYe6y9ar69J5DWA3OXI=;
	b=VsqQhP1D+q0ilbK0JlbcoOm8pQyHx3KaziuRb3ylERjYba9Y3py5bjN6LPVX2KJRXp
	9ZpERxG7CYjfiHp2RYcGLyIuxtFXQkqAxg7XvYJweX9GzWaQIgUkKaIfrfKpi1DYkIA7
	B0Fl7VlnsXlE51EGOX+WUc80FuD4pq6d/8PvU+HWB1df65N2f0t/l/zKECFeeo4qYs/J
	3BCj+p2ALVJd6GPqAyHjp7/fQ3j9lV0xw0jrrOEZWxOT70l5gPsDBw8WgXXNPw/XQ+54
	2sQJd4IAzjKLxAZx1wq3vaUppCOn7FafPZrmr7jZaMcjJNjJgYwFWZ+uTNUa9W7G80L0
	G7zw==
X-Gm-Message-State: APjAAAUrOY95/ueILPigsgFy+Gq6XHCpviSRWi8kcJWfuaFtzp5HcXML
	Zlu+CNWU1D+fuLu+L5M7TkI=
X-Google-Smtp-Source: APXvYqx/NAZsraLHEIZ+2O15BmqFYXZDEMZZbsLPBiguTMu9Gz/BVctAK4tRLaMfF6gpIHSkCNJz3w==
X-Received: by 2002:a1c:f20e:: with SMTP id s14mr14116732wmc.93.1555152898749; 
	Sat, 13 Apr 2019 03:54:58 -0700 (PDT)
Received: from [192.168.1.131] (static.79.221.213.82.ibercom.com.
	[82.213.221.79]) by smtp.gmail.com with ESMTPSA id
	v1sm59456392wrd.47.2019.04.13.03.54.54
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sat, 13 Apr 2019 03:54:57 -0700 (PDT)
Subject: Re: [PATCH] x86/msr: Fix build with older GCC versions
To: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org
Cc: eric.snowberg@oracle.com, glaubitz@physik.fu-berlin.de,
	jesusdf@gmail.com, list@eworm.de, phcoder@gmail.com
References: <20190412115959.18097-1-daniel.kiper@oracle.com>
From: adrian15 <adrian15sgd@gmail.com>
Message-ID: <8e4ccbe7-4316-914f-a619-c1b0fa1e2957@gmail.com>
Date: Sat, 13 Apr 2019 12:54:53 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.4.0
MIME-Version: 1.0
In-Reply-To: <20190412115959.18097-1-daniel.kiper@oracle.com>
Content-Type: text/plain; charset=utf-8
Content-Language: es
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::344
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
X-List-Received-Date: Sat, 13 Apr 2019 10:55:03 -0000

I confirm this patch applied over 2.04rc1 tag enables me to build grub
on my system.
Thank you very much!

adrian15

El 12/04/19 a las 13:59, Daniel Kiper escribió:
> Some older GCC versions produce following error when x86 MSR modules are build:
> 
>   In file included from commands/i386/rdmsr.c:29:0:
>   ../include/grub/i386/rdmsr.h:27:29: error: no previous prototype for ‘grub_msr_read’ [-Werror=missing-prototypes]
>    extern inline grub_uint64_t grub_msr_read (grub_uint32_t msr_id)
>                                ^
>   cc1: all warnings being treated as errors
> 
> This is due to incorrect use of extern keyword. So, replace it with
> static keyword.
> 
> Additionally, fix incorrect coding style.
> 
> Reported-by: Eric Snowberg <eric.snowberg@oracle.com>
> Reported-by: adrian15 <adrian15sgd@gmail.com>
> Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
> ---
>  include/grub/i386/rdmsr.h | 3 ++-
>  include/grub/i386/wrmsr.h | 3 ++-
>  2 files changed, 4 insertions(+), 2 deletions(-)
> 
> diff --git a/include/grub/i386/rdmsr.h b/include/grub/i386/rdmsr.h
> index bddb7bbbb..c0a0c717a 100644
> --- a/include/grub/i386/rdmsr.h
> +++ b/include/grub/i386/rdmsr.h
> @@ -24,7 +24,8 @@
>   *       Accessing a reserved or unimplemented MSR address results in a GP#.
>   */
>  
> -extern inline grub_uint64_t grub_msr_read (grub_uint32_t msr_id)
> +static inline grub_uint64_t
> +grub_msr_read (grub_uint32_t msr_id)
>  {
>    grub_uint32_t low, high;
>  
> diff --git a/include/grub/i386/wrmsr.h b/include/grub/i386/wrmsr.h
> index e14d7807f..dea60aed1 100644
> --- a/include/grub/i386/wrmsr.h
> +++ b/include/grub/i386/wrmsr.h
> @@ -24,7 +24,8 @@
>   *       Accessing a reserved or unimplemented MSR address results in a GP#.
>   */
>  
> -extern inline void grub_msr_write(grub_uint32_t msr_id, grub_uint64_t msr_value)
> +static inline void
> +grub_msr_write(grub_uint32_t msr_id, grub_uint64_t msr_value)
>  {
>    grub_uint32_t low = msr_value, high = msr_value >> 32;
>  
> 

-- 
Support free software. Donate to Super Grub Disk. Apoya el software
libre. Dona a Super Grub Disk. http://www.supergrubdisk.org/donate/

