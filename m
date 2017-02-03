Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cZgKg-0004Fr-Ip
	for mharc-grub-devel@gnu.org; Fri, 03 Feb 2017 11:03:30 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41049)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cZgKe-0004Dw-FC
	for grub-devel@gnu.org; Fri, 03 Feb 2017 11:03:29 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cZgKa-00064n-ID
	for grub-devel@gnu.org; Fri, 03 Feb 2017 11:03:28 -0500
Received: from mail-lf0-x244.google.com ([2a00:1450:4010:c07::244]:34143)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <arvidjaar@gmail.com>) id 1cZgKa-00064T-Bc
	for grub-devel@gnu.org; Fri, 03 Feb 2017 11:03:24 -0500
Received: by mail-lf0-x244.google.com with SMTP id q89so1871675lfi.1
	for <grub-devel@gnu.org>; Fri, 03 Feb 2017 08:03:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to:content-transfer-encoding;
	bh=n0AB6oGpm1KuL2ZUX+A5T2/8WPs8Rc6c2HEyijl7Q2c=;
	b=E7CKnS29GxhySeXBvLs96H7SoauqiuckJajyjBgxMQcds+AN9za875WM1UaJ/QfQzu
	rgGDDnU7s6JAgZ4PJZNszI06Igg4d3KTZTMQlV+kpw+KkoH95MgCDMddcUFVYuoXrNHk
	z8sq4WZgafdsnA19M2NPJaYLL/n1Jx+bSrk19U+eR/Th+VzQoKJrftdioyNjuAHHO2o5
	aoxQYEz96yR2SeJZtqnGwvSf4Wd0Q6OA34nGCWniYXVJBQ28wU793a8ODEpg8arq7Q/6
	o1CO0e8mFeHrtQ+Lf7NIU8r73n1rVPkr7okD5GJaOQkbYoJMX6j56mnzwVNE80jYDWJT
	/jjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:subject:to:references:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-transfer-encoding;
	bh=n0AB6oGpm1KuL2ZUX+A5T2/8WPs8Rc6c2HEyijl7Q2c=;
	b=jnZNdroWHVkdMS4cc/AArQ/xKiCzDogfPmYAdeLlGQIcN3+KgqFOTXofkJ/6tfHd3G
	epp1NB0SmZgYkbJ7czSij6SLOEJ+WvGzytRR/gGzPiPjsyVk+90RTFMQDlAcZXZaRSQ0
	KD5m5N7jRgGHvaL2/vJKZEgpW1IuJbckbzMBK6h6kBCJ/vrqbJ5FleuITpM0L5/bjCcn
	toGkrD1kh4Mi/fW8pDHv49FG3tFgnwGVpdWmhqC+MaEjMqpR1cox4qTGlVte86S+eie9
	LcO1fM0ffJCyjpSnaXqXHWkulSZ5mRp07E74z1uyZfJytO5f/YU9LZc6d6XI7L4+LpgW
	0+Dg==
X-Gm-Message-State: AIkVDXIeAiTcM/s4O0g1/e4t4zYZ/7TZiIjPkgV+Og4b+fi4ZUgSQSr5nfYvagrgCGAQlg==
X-Received: by 10.25.67.19 with SMTP id q19mr5497792lfa.9.1486137802431;
	Fri, 03 Feb 2017 08:03:22 -0800 (PST)
Received: from [192.168.1.5] (ppp109-252-90-129.pppoe.spdop.ru.
	[109.252.90.129])
	by smtp.gmail.com with ESMTPSA id 70sm7740032lfw.11.2017.02.03.08.03.21
	for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Fri, 03 Feb 2017 08:03:21 -0800 (PST)
Subject: Re: [PATCH v2] Clarify documentation for special environment variable
	"default"
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <20170203052322.27044-1-dkg@fifthhorseman.net>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Message-ID: <186d181a-decb-d870-5468-0e24c7e07ccd@gmail.com>
Date: Fri, 3 Feb 2017 19:03:21 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.7.0
MIME-Version: 1.0
In-Reply-To: <20170203052322.27044-1-dkg@fifthhorseman.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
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
X-List-Received-Date: Fri, 03 Feb 2017 16:03:29 -0000

This landed in rc1. Thanks!


03.02.2017 08:23, Daniel Kahn Gillmor пишет:
> The current documentation for the special environment variable
> "default" is confusing and unclear.  This patch attempts to clean it
> up.
> 
> In particular, the current documentation refers to the "number or
> title", but then in the example it gives, the menu entries and
> submenus all have numbers *in* their title; furthermore, there is no
> example given about how to choose the number, or any indication about
> whether counting is zero-indexed or 1-indexed.
> 
> Having a cleaner example and presenting all variants (numeric, title,
> and id) should make it clearer to the user.
> 
> Signed-off-by: Daniel Kahn Gillmor <dkg@fifthhorseman.net>
> ---
>  docs/grub.texi | 37 ++++++++++++++++++++-----------------
>  1 file changed, 20 insertions(+), 17 deletions(-)
> 
> diff --git a/docs/grub.texi b/docs/grub.texi
> index b9ddb9b8a..e935af33e 100644
> --- a/docs/grub.texi
> +++ b/docs/grub.texi
> @@ -3218,9 +3218,10 @@ source for more details.
>  @node default
>  @subsection default
>  
> -If this variable is set, it identifies a menu entry that should be selected
> -by default, possibly after a timeout (@pxref{timeout}).  The entry may be
> -identified by number or by id.
> +If this variable is set, it identifies a menu entry that should be
> +selected by default, possibly after a timeout (@pxref{timeout}).  The
> +entry may be identified by number (starting from 0 at each level of
> +the hierarchy), by title, or by id.
>  
>  For example, if you have:
>  
> @@ -3236,24 +3237,26 @@ then you can make this the default using:
>  default=example-gnu-linux
>  @end example
>  
> -If the entry is in a submenu, then it must be identified using the titles of
> -each of the submenus starting from the top level followed by the number or
> -title of the menu entry itself, separated by @samp{>}.  For example, take
> -the following menu structure:
> +If the entry is in a submenu, then it must be identified using the
> +number, title, or id of each of the submenus starting from the top
> +level, followed by the number, title, or id of the menu entry itself,
> +with each element separated by @samp{>}.  For example, take the
> +following menu structure:
>  
>  @example
> -Submenu 1
> -  Menu Entry 1
> -  Menu Entry 2
> -Submenu 2
> -  Submenu 3
> -    Menu Entry 3
> -    Menu Entry 4
> -  Menu Entry 5
> +GNU/Hurd --id gnu-hurd
> +  Standard Boot --id=gnu-hurd-std
> +  Rescue shell --id=gnu-hurd-rescue
> +Other platforms --id=other
> +  Minix --id=minix
> +    Version 3.4.0 --id=minix-3.4.0
> +    Version 3.3.0 --id=minix-3.3.0
> +  GRUB Invaders --id=grub-invaders
>  @end example
>  
> -``Menu Entry 3'' would then be identified as
> -@samp{Submenu 2>Submenu 3>Menu Entry 3}.
> +The more recent release of Minix would then be identified as
> +@samp{Other platforms>Minix>Version 3.4.0}, or as @samp{1>0>0}, or as
> +@samp{other>minix>minix-3.4.0}.
>  
>  This variable is often set by @samp{GRUB_DEFAULT} (@pxref{Simple
>  configuration}), @command{grub-set-default}, or @command{grub-reboot}.
> 


