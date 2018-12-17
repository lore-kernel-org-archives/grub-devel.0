Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gZ0Dh-0004X8-LS
	for mharc-grub-devel@gnu.org; Mon, 17 Dec 2018 16:14:33 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37762)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1gZ0Df-0004Wi-M7
	for grub-devel@gnu.org; Mon, 17 Dec 2018 16:14:32 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1gZ0Df-0004H1-1Z
	for grub-devel@gnu.org; Mon, 17 Dec 2018 16:14:31 -0500
Received: from mail-wr1-x442.google.com ([2a00:1450:4864:20::442]:45652)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1gZ0De-0004G0-QV
	for grub-devel@gnu.org; Mon, 17 Dec 2018 16:14:30 -0500
Received: by mail-wr1-x442.google.com with SMTP id t6so13588405wrr.12
	for <grub-devel@gnu.org>; Mon, 17 Dec 2018 13:14:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:in-reply-to:user-agent;
	bh=TNsM/0g/skPFkQV8YAjmlQ+oxkQhxClJzEvEzbQfe9o=;
	b=OTkSI/NlpxYl7HoxLAZ6zrD8jYbzkYktFM/es5baWt2FDR/F9RLVLtYTFfaNwHeEqn
	3brSsV3M3FKpVb3l727f5YO4tmZ8Q3smSpWUYw7VTcUKr7MItC/h/WM5h8lpXuN8JTG0
	yxuluL8ZEhLxIW85ijfkUNXlcPNWHePPap2J8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:in-reply-to:user-agent;
	bh=TNsM/0g/skPFkQV8YAjmlQ+oxkQhxClJzEvEzbQfe9o=;
	b=KfiK48GluWbEXgJm7J8Rf7HUskMlIj0v4OVW0HbEUmUdIPumrYmAWO7Evtn5RFzjSF
	tAGDpVTz5ZS02sbhiOKmzJ+obIJlPBOoaiCEVfaZjHC9KesZy7iQ79XEQQoKwCjRF1LS
	RZ6VTiWKuNNwjmMIdeqP5OykwLbTaZvDKz5/m2k1zDjKPDlJgMRux+Cco0BfW7DqyBO9
	FicjoNw9MY3VqTX6ATIbN5HzNmAQHRhWt+1ufbEK6/43QNPY4rvI4BFyWI/iCoJY3Rak
	GZztJ+leONT2VKWQtq33b+sV2gG1hNcPGUCl3Mb4UYP6g3X+sk+2Jx4yZBBsZULiApcR
	I0dA==
X-Gm-Message-State: AA+aEWbbLl+B1a7K2RSI+4XHxq+GS7ngivCZ1EGkRgS/2KH7cqd72BMZ
	SUzNNPStniD8NIpLzlJKZTJVEA==
X-Google-Smtp-Source: AFSGD/Vu5s7qtAjsIuZb6wz3qWRi7l/Zs8mYBlRbrfH9kqBGu46pfZDtGdf6ahIKBb4jqkJdI2aGUw==
X-Received: by 2002:adf:93e2:: with SMTP id 89mr12591067wrp.129.1545081268995; 
	Mon, 17 Dec 2018 13:14:28 -0800 (PST)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2])
	by smtp.gmail.com with ESMTPSA id t76sm487667wme.33.2018.12.17.13.14.28
	(version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
	Mon, 17 Dec 2018 13:14:28 -0800 (PST)
Date: Mon, 17 Dec 2018 21:14:26 +0000
From: Leif Lindholm <leif.lindholm@linaro.org>
To: Heinrich Schuchardt <xypron.glpk@gmx.de>
Cc: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org
Subject: Re: [PATCH 1/1] grub-core/loader/efi/fdt.c: do not copy random memory
Message-ID: <20181217211426.awmzxvgfxr2dlx23@bivouac.eciton.net>
References: <20181217210024.1389-1-xypron.glpk@gmx.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20181217210024.1389-1-xypron.glpk@gmx.de>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::442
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
X-List-Received-Date: Mon, 17 Dec 2018 21:14:32 -0000

On Mon, Dec 17, 2018 at 10:00:24PM +0100, Heinrich Schuchardt wrote:
> We should not try to copy any memory area which is outside of the original
> fdt. If this extra memory is controlled by a hypervisor this might end
> with a crash.
> 
> Signed-off-by: Heinrich Schuchardt <xypron.glpk@gmx.de>

Whoops, yes.
Reviewed-by: Leif Lindholm <leif.lindholm@linaro.org>

> ---
>  grub-core/loader/efi/fdt.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/grub-core/loader/efi/fdt.c b/grub-core/loader/efi/fdt.c
> index a18ca8ccb..ee9c5592c 100644
> --- a/grub-core/loader/efi/fdt.c
> +++ b/grub-core/loader/efi/fdt.c
> @@ -66,7 +66,7 @@ grub_fdt_load (grub_size_t additional_size)
>  
>    if (raw_fdt)
>      {
> -      grub_memmove (fdt, raw_fdt, size);
> +      grub_memmove (fdt, raw_fdt, size - additional_size);
>        grub_fdt_set_totalsize (fdt, size);
>      }
>    else
> -- 
> 2.19.2
> 

