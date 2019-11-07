Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iSkpw-0007ex-VN
	for mharc-grub-devel@gnu.org; Thu, 07 Nov 2019 11:40:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:43309)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <leif.lindholm@linaro.org>) id 1iSkpt-0007Wl-0c
 for grub-devel@gnu.org; Thu, 07 Nov 2019 11:40:42 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <leif.lindholm@linaro.org>) id 1iSkpr-0006vT-Oo
 for grub-devel@gnu.org; Thu, 07 Nov 2019 11:40:40 -0500
Received: from mail-wr1-x442.google.com ([2a00:1450:4864:20::442]:46001)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
 id 1iSkpr-0006vD-Ga
 for grub-devel@gnu.org; Thu, 07 Nov 2019 11:40:39 -0500
Received: by mail-wr1-x442.google.com with SMTP id h3so3731940wrx.12
 for <grub-devel@gnu.org>; Thu, 07 Nov 2019 08:40:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
 h=date:from:to:cc:subject:message-id:references:mime-version
 :content-disposition:in-reply-to:user-agent;
 bh=XVHBn8KtUd7D+w8vUhe+Vyloj/Q7aSd3s3sBeQMW3xw=;
 b=ti/J/dXsHVESKsa9lZz6uUfakEuFM2FumFJFQOx3ioCoHyTyF74LnmFLzPVehB08/W
 eOfSEKYkWevjTnpRtRNU0ccaU2/VJBcMzEm0Ngm6sDGeLOk8H0lFXIsEkzrPt3xwUtQ1
 4ol+IYKKAIUUq+5HYkMS3XGDvCCI3ApzYPY+EDmoUnAPbIwGFKIOJJooY8lUOrQUYIs4
 8iYE5vs8uqyEFfAZezRqHF0tZuovc7j070JeWO+Bu2M2LeYigLhUN5N97fBS5saeyr/w
 /MZszQCiQS+RurNRYjXAlQoRotJynFTUWsJXxyXnBTJD9WbH1M7Ldz4TdNbKan2TsyMT
 qaMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:references
 :mime-version:content-disposition:in-reply-to:user-agent;
 bh=XVHBn8KtUd7D+w8vUhe+Vyloj/Q7aSd3s3sBeQMW3xw=;
 b=ExgFih2Upg25Wn5D/z9aSlfqHfcnLoc3Nav7yMEtshqRbf5ZCDc4nAh8BzNkQ0LQyx
 XJ9REs3qjMPPxuMqQQRYNiytArBF9MxGZqJD3EFMcXaRrvUcoc70AhPyRxo/RDN/oD8P
 ZWYeKBXI04hdvgmyIZDSFz6i6RUw/BT0WVGJN1+BXHSa2hpEGgWX/AwS4nucJpwxGJTr
 SykTRIuVaH7/a/aLSMpQTns+iUQM34MK1Zavv68Xj5TobuhoDYIaPT+TjGTWbcn+gsRm
 d3JjdeF/GVTUgSgxfB6Gp/Qyo6a9EwfDsDunpFb3gO9uiDxTNdV5pJlQSlOSjVwhIZ43
 DfTQ==
X-Gm-Message-State: APjAAAX4/IiuJ0OlaUnhpyhFg67vXmKttHgZReuPOSZbLiT+wRtRazg+
 t247Ptpi996+RMK7trxMdJ4ijCqn/sI=
X-Google-Smtp-Source: APXvYqy0F3rmJkcG5G+yrtDnk4PzH6gnvOusuy1p9CGr9mROvHJCGDlv7nZ5I2SkMuINkXBHtO7maA==
X-Received: by 2002:adf:f80c:: with SMTP id s12mr3697413wrp.37.1573144837448; 
 Thu, 07 Nov 2019 08:40:37 -0800 (PST)
Received: from bivouac.eciton.net (bivouac.eciton.net.
 [2a00:1098:0:86:1000:23:0:2])
 by smtp.gmail.com with ESMTPSA id y189sm2196440wmb.13.2019.11.07.08.40.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 07 Nov 2019 08:40:36 -0800 (PST)
Date: Thu, 7 Nov 2019 16:40:35 +0000
From: Leif Lindholm <leif.lindholm@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Mark Salter <msalter@redhat.com>,
 Javier Martinez Canillas <javierm@redhat.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: [PATCH] arm64: make sure fdt has #address-cells and #size-cells
 properties
Message-ID: <20191107164035.GR16820@bivouac.eciton.net>
References: <20191031103740.5400-1-javierm@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20191031103740.5400-1-javierm@redhat.com>
User-Agent: Mutt/1.10.1 (2018-07-13)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2a00:1450:4864:20::442
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 07 Nov 2019 16:40:43 -0000

On Thu, Oct 31, 2019 at 11:37:40AM +0100, Javier Martinez Canillas wrote:
> From: Mark Salter <msalter@redhat.com>
> 
> Recent upstream changes to kexec-tools relies on #address-cells
> and #size-cells properties in the FDT. If grub2 needs to create
> a chosen node, it is likely because firmware did not provide one.
> In that case, set #address-cells and #size-cells properties to
> make sure they exist.

I assumed we fixed that in 347210a5d5ce
("efi/fdt: Set address/size cells to 2 for empty tree")?

If we didn't, I still think the fix should be in
grub-core/loader/efi/fdt.c rather than here.

/
    Leif

> Signed-off-by: Mark Salter <msalter@redhat.com>
> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
> ---
> 
>  grub-core/loader/arm64/linux.c | 16 +++++++++++++++-
>  1 file changed, 15 insertions(+), 1 deletion(-)
> 
> diff --git grub-core/loader/arm64/linux.c grub-core/loader/arm64/linux.c
> index ef3e9f9444c..24d73732d89 100644
> --- grub-core/loader/arm64/linux.c
> +++ grub-core/loader/arm64/linux.c
> @@ -78,7 +78,21 @@ finalize_params_linux (void)
>  
>    node = grub_fdt_find_subnode (fdt, 0, "chosen");
>    if (node < 0)
> -    node = grub_fdt_add_subnode (fdt, 0, "chosen");
> +    {
> +      /*
> +       * If we have to create a chosen node, Make sure we
> +       * have #address-cells and #size-cells properties.
> +       */
> +      retval = grub_fdt_set_prop32(fdt, 0, "#address-cells", 2);
> +      if (retval)
> +        goto failure;
> +
> +      retval = grub_fdt_set_prop32(fdt, 0, "#size-cells", 2);
> +      if (retval)
> +        goto failure;
> +
> +      node = grub_fdt_add_subnode (fdt, 0, "chosen");
> +    }
>  
>    if (node < 1)
>      goto failure;
> -- 
> 2.21.0
> 
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

