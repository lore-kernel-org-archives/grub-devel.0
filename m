Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p8Kb2-0005xD-FT
	for mharc-grub-devel@gnu.org; Thu, 22 Dec 2022 07:22:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <leo.yan@linaro.org>)
 id 1p8Kb0-0005x4-SU
 for grub-devel@gnu.org; Thu, 22 Dec 2022 07:22:46 -0500
Received: from mail-pf1-x431.google.com ([2607:f8b0:4864:20::431])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <leo.yan@linaro.org>)
 id 1p8Kay-0007Nh-SR
 for grub-devel@gnu.org; Thu, 22 Dec 2022 07:22:46 -0500
Received: by mail-pf1-x431.google.com with SMTP id 21so1105668pfw.4
 for <grub-devel@gnu.org>; Thu, 22 Dec 2022 04:22:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=xnSSMXOIhQexK/0WJbSZjJZ/7oUfjF0k7u4EZ8nyoVI=;
 b=hWBFnZRuSNWN2Qt7A6leipTQf6Gl8NY+RJ/KFsA9OIHihRQlZI2FUuAZD8s4yISqQ3
 3LBHp2hgwP9C+1V+IWZmoX7ZxSs3dK5uyeDhhnCecPWTtH+2tgJNSGHa8GDDmqTLdI4+
 uBgMfx7iqOgZbMCC4su0SnvZjaMrNfQ1jx1SeBeN+/XKmrw8ktyP1VrZ1BrL/KxFlzOt
 yrRUjIRhuxROVUxtepSzdY1lr2IQY5mhu5+I+XRGfzdpQrhtItlMcuIv4JvQzeDh8654
 sc0uHN+gSxEpCs8tutFGR2YQ6wMuiJ4vxppxsHM9kiK5jdMyAINhej/LTfB8PjTBGCEo
 zM1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=xnSSMXOIhQexK/0WJbSZjJZ/7oUfjF0k7u4EZ8nyoVI=;
 b=MLjH5FxRr1YmIgJ9JNy3B6A7hTWOWMucIyWqArmw0vY6YK9In1KWTslMJu25xOpMUv
 PmysWddOyui8zfA5Ii+34a8Z1NaFEIrpkYp/q4CXn8kL+/qRuAzHMNAdC9jze2z3rw9P
 GIs8vzJeMUMJN2j8ljI+tPOKXPKP3AEwYN2vnAjg3fMzsPOZb7jK/lcH4G2a75atlM5J
 l/UwkElp1x03WO+QKmU0kgBC4kz5+RV6hGJppwHb4oGpZBewhge4Y8VaRuCY+VzpncEI
 gWDaphO25KUhKYQF915YWZNJwjRejYmVYRXIZB1qx0jKJadzGt7CDPLK1lz5EXsjJPCS
 mn9A==
X-Gm-Message-State: AFqh2krQcg+XY8OGOzmWU+jRHzZJ5iZEk3kPl/rigf/+EdhdvetcXLPc
 5FsPJUq0GMBhyCmpuztNe/OAEv3itdEKn/NJLVA=
X-Google-Smtp-Source: AMrXdXvTtM375p5wroNRMCO7C+E9pkrhm6XlxBQK5OreD/EJAOeRtWnoexjWhkbRYynE3jYKaKuS1A==
X-Received: by 2002:a62:1d0e:0:b0:57f:ef11:acf8 with SMTP id
 d14-20020a621d0e000000b0057fef11acf8mr6206052pfd.2.1671711762591; 
 Thu, 22 Dec 2022 04:22:42 -0800 (PST)
Received: from leoy-yangtze.lan (n058152048225.netvigator.com. [58.152.48.225])
 by smtp.gmail.com with ESMTPSA id
 z3-20020a626503000000b005773bd639besm650861pfb.10.2022.12.22.04.22.41
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 22 Dec 2022 04:22:41 -0800 (PST)
Date: Thu, 22 Dec 2022 20:22:39 +0800
From: Leo Yan <leo.yan@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] verifiers: Don't return error for deferred image
Message-ID: <Y6RMDzLQBpB9Elbc@leoy-yangtze.lan>
References: <20221222111439.2653118-1-leo.yan@linaro.org>
 <824a569a-70db-b5ca-dd8b-b6c1cef0dc67@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <824a569a-70db-b5ca-dd8b-b6c1cef0dc67@gmail.com>
Received-SPF: pass client-ip=2607:f8b0:4864:20::431;
 envelope-from=leo.yan@linaro.org; helo=mail-pf1-x431.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 22 Dec 2022 12:22:47 -0000

Hi Boyang,

On Thu, Dec 22, 2022 at 07:25:13PM +0800, Zhang Boyang wrote:
> Hi,
> 
> On 2022/12/22 19:14, Leo Yan wrote:
> > When boot from menu and the flag GRUB_VERIFY_FLAGS_DEFER_AUTH is set,
> > grub returns error:
> > 
> >   Booting a command list
> > 
> >   error: verification requested but nobody cares: (hd0,gpt1)/Image.
> > 
> >   Press any key to continue...
> > 
> > In this case, the image should be deferred for authentication, grub
> > should return the file handle and pass down to later firmware (e.g.
> > U-Boot, etc) for authentication.
> 
> This is probably not what verification framework designed to be. It seems to
> be designed to verify files during GRUB is executing (e.g. check file
> signature if UEFI Secure Boot is enabled).

Good point.  We expect the solution is grub can defer authentication for
an image and invokes EFI LoadImage service, then EFI loader can load
and verify the image.

For more specific, now I am debugging U-boot EFI with grub, since U-boot
EFI provides functionality for loading and authentication image (see
efi_load_image() in [1]), this is my purpose to use U-boot EFI to
authenticate kernel image (and even for initrd image).

> By the way, I didn't understand what does "return the file handle and pass
> down to later firmware" means. If you means you want GRUB call into
> firmware's function, you can write a verifier to do that and register your
> verifier with grub_verifier_register().

To be clear, I am not experienced for EFI and grub, I try my best to
give info :)

As explained above, we don't want to introduce any new verifier in
grub, it's about we want to verify image in U-boot EFT rather than in
grub.  So this is why I wrote this patch to dimiss the failure in grub
and pass image info to U-boot EFI service.  (and sorry my commit log
introduced confusion).

Thanks,
Leo

[1] https://github.com/u-boot/u-boot/blob/master/lib/efi_loader/efi_boottime.c#L2021

