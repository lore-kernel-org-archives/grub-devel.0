Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cZUaX-0004Zi-MT
	for mharc-grub-devel@gnu.org; Thu, 02 Feb 2017 22:31:05 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48476)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cZUaV-0004Yi-Fl
	for grub-devel@gnu.org; Thu, 02 Feb 2017 22:31:04 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cZUaR-0003Fd-W2
	for grub-devel@gnu.org; Thu, 02 Feb 2017 22:31:03 -0500
Received: from mail-lf0-x241.google.com ([2a00:1450:4010:c07::241]:33686)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <arvidjaar@gmail.com>) id 1cZUaR-0003FP-OP
	for grub-devel@gnu.org; Thu, 02 Feb 2017 22:30:59 -0500
Received: by mail-lf0-x241.google.com with SMTP id x1so491831lff.0
	for <grub-devel@gnu.org>; Thu, 02 Feb 2017 19:30:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to:content-transfer-encoding;
	bh=czy+Anr9gnPPEkqYQIZ1NpeByDBkdEoOTrFQowMXyZk=;
	b=QEDAqZEUXzyLDf/CkdHBtqljMjilO2OtvM60PvheXFe7P2vrD1DXc0xaIT4KIfZL23
	YrYpS5Ke3DAo6gvHQjj3yMQxq43MA5fMe6ysSxj1Ymf220qs0LAFhY7MZCVV9lFWZ824
	GwxlD9rBpjysVdoFPEzLay1iLDxqNpeJ7k52Dd8TEUgdZ1cNygsPVTTiPVcIsIJqsqvh
	1VWedGQqTbC2ai7LpALAdZmn57wNGdYLCeIrOpOD4g8wA51G5QLcPNTeoJ8Gaeh54GLD
	CX5kK6WeZffQIo56idhldR0NHihfXNW//73ck6VOAB60PDnruZ3YRXM6w1sNOcsja4ER
	X4oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:subject:to:references:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-transfer-encoding;
	bh=czy+Anr9gnPPEkqYQIZ1NpeByDBkdEoOTrFQowMXyZk=;
	b=YpvUL8jlNUH04J11jP/YbCoEW5W7iYwmPvzX6KBoQ7yHGL/P+1P010ghvyeu8vsOn/
	bwCaEy/MBylLU+rmblPbpiGljYsfzdAChnDZbHzGiBbCzY583Y+TPLQLTAWIC6K7p7+c
	T7uczsYbTJ67lwBlfHS0FjdvZAVZPnjoEoIYyg/L9IYdX9i1bAL0SCp8ZgDk6ZMSTep2
	Cy4LRFjJwWssLPvx+2G9pgO+hpHfI0gs8xrh5pslN+sBbiCJwaSxwd+L9LJIfC/S/QoI
	O7akbvvHAM+3rheKQzGxywiIbzsN75Cfqg46ozqvPf7WR/ZMsmv6s0oP1ZGLSGLvhFcM
	7jgw==
X-Gm-Message-State: AIkVDXKVShkBTlK55Cjg+9u2ELntgU+t7hgRaxxttYb7mYRt9v7a7rALzmiYZPpe2O1K7Q==
X-Received: by 10.25.193.70 with SMTP id r67mr17289lff.148.1486092657762;
	Thu, 02 Feb 2017 19:30:57 -0800 (PST)
Received: from [192.168.1.3] (ppp109-252-90-129.pppoe.spdop.ru.
	[109.252.90.129]) by smtp.gmail.com with ESMTPSA id
	x75sm7225773lfi.16.2017.02.02.19.30.56 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Thu, 02 Feb 2017 19:30:57 -0800 (PST)
Subject: Re: [PATCH] Clarify documentation for special environment variable
	"default"
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <20170203001940.21274-1-dkg@fifthhorseman.net>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Message-ID: <1e07fb6b-7864-f6ba-cfdc-0559bea8e78e@gmail.com>
Date: Fri, 3 Feb 2017 06:30:56 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.7.0
MIME-Version: 1.0
In-Reply-To: <20170203001940.21274-1-dkg@fifthhorseman.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c07::241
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
X-List-Received-Date: Fri, 03 Feb 2017 03:31:04 -0000

03.02.2017 03:19, Daniel Kahn Gillmor пишет:
> The current documentation for the special environment variable
> "default" is confusing and unclear.  This patch attempts to clean it
> up.
> 
> In particular, the current documentation refers to the "number or
> title", but then in the example it gives, the menu entries and
> submenus all have numbers *in* their title; furthermore, there is no
> example given about how to choose the number (e.g. does it start at 1
> or at 0?).
> 
> Having a cleaner example and presenting both the numeric version and
> the title version will make it clearer.
> 
> In my patch here i've tried to make it clear and understandable.  I've
> also assumed that the number counting starts at 1, but haven't
> verified that.  If that's wrong, please commit the corrected version
> :)

Menu items count start with 0 in every submenu. We really need some
place with overall description of what happens when grub starts (akin to
bootup(7) in systemd). But at least example needs to be correct in this
case.

> 
> Signed-off-by: Daniel Kahn Gillmor <dkg@fifthhorseman.net>
> ---
>  docs/grub.texi | 20 ++++++++++----------
>  1 file changed, 10 insertions(+), 10 deletions(-)
> 
> diff --git a/docs/grub.texi b/docs/grub.texi
> index b9ddb9b8a..e868f045d 100644
> --- a/docs/grub.texi
> +++ b/docs/grub.texi
> @@ -3242,18 +3242,18 @@ title of the menu entry itself, separated by @samp{>}.  For example, take
>  the following menu structure:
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
> +GNU/Hurd
> +  Standard Boot
> +  Rescue shell
> +Other platforms
> +  Minix
> +    Version 3.4.0
> +    Version 3.3.0
> +  GRUB Invaders
>  @end example
>  
> -``Menu Entry 3'' would then be identified as
> -@samp{Submenu 2>Submenu 3>Menu Entry 3}.
> +The more recent release of Minix would then be identified as
> +@samp{Other platforms>Minix>Version 3.4.0}, or as @samp{2>1>1}.
>  

Note that preceding paragraph says "using the titles of each of the
submenus" which is already not complete and does not agree with your
second example. Could you extend it?

>  This variable is often set by @samp{GRUB_DEFAULT} (@pxref{Simple
>  configuration}), @command{grub-set-default}, or @command{grub-reboot}.
> 

Preferred way to identify menu entry is to use menu ID (--id option).
This is mentioned in preceding paragraph, but not for submenus. Could
you modify your patch to mention this and give example as well. Also at
the very beginning it says "entry may be identified by number or by id"
missing "by title"; would be good to fix as long as you are on it.

