Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jZPHZ-0006fD-HM
	for mharc-grub-devel@gnu.org; Thu, 14 May 2020 21:37:01 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:42620)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1jZPHX-0006dJ-M3
 for grub-devel@gnu.org; Thu, 14 May 2020 21:36:59 -0400
Received: from mail-pg1-x543.google.com ([2607:f8b0:4864:20::543]:40496)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1jZPHU-0006Qx-Qw
 for grub-devel@gnu.org; Thu, 14 May 2020 21:36:59 -0400
Received: by mail-pg1-x543.google.com with SMTP id j21so225826pgb.7
 for <grub-devel@gnu.org>; Thu, 14 May 2020 18:36:56 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axtens.net; s=google;
 h=from:to:cc:subject:in-reply-to:references:date:message-id
 :mime-version; bh=pwdyvusP3G5Bv1hdFWEmPlQOmMNT5WjyH0JffGO615k=;
 b=kda/mDYq118z0fJ5tapIhsg4iF9Peg8vj6eeJwxK/ZOIFWcpqA0TNbMsqEnhDuU9rH
 nvv1svaOq/538kVlqbbt46O+QUI3+T6H9E53iItu3V/roZ9cgITDnkO7vm1V/VONGD4L
 oUbXEFap4+WGVxxPi+jTYzP6K6cAerNE5xiBY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:in-reply-to:references:date
 :message-id:mime-version;
 bh=pwdyvusP3G5Bv1hdFWEmPlQOmMNT5WjyH0JffGO615k=;
 b=SCeIIgOUV1DfNsntSA8W8DqqaYt2UxtcvaBLpzo9czeaMSknvnY0A3CwAy7OHe3Rpq
 ZlJmr8J7Y/gP1SJ3WbkNCkwUtmOq0o154/xBx18UUP9/gBvy1lkOzzsliOw8h6dKgSh7
 hN9/DXOhBSIZ6Ggciui3iUzWfpX4G1fPXBw6WS6GqfD490Wj/dF+t0th8ZcOGtOkKTUB
 C4iyY2oR031N3dy4mUXpfU44av2ESuNcZ2Nj9sKMfK7AIJAIW1kKO1HN+9rfLe6xXorM
 mg2rsj33/Kto3DCewkYBw9+94/EagfsmuAs3e7z4tYx91q46kJPWHIpPCEZZsbl2ywSC
 p5ig==
X-Gm-Message-State: AOAM531ijCrRe21xCuYEdm3UMbRenZ4gyjqRAz00zZ+hX9HUzoDzMHbG
 DIRNOiyY3IoHNuAC3XpL/xbpwQ==
X-Google-Smtp-Source: ABdhPJxHdHFRG9QCOoMvhCCEmFb+XZscF6WQzWJV3lOgNEM65nSgNgbAtqS0FTngQmBzY32xiMpXeQ==
X-Received: by 2002:a62:1cc9:: with SMTP id c192mr1314076pfc.197.1589506615032; 
 Thu, 14 May 2020 18:36:55 -0700 (PDT)
Received: from localhost
 (2001-44b8-111e-5c00-44b9-3a8c-24cb-2345.static.ipv6.internode.on.net.
 [2001:44b8:111e:5c00:44b9:3a8c:24cb:2345])
 by smtp.gmail.com with ESMTPSA id nm6sm223022pjb.34.2020.05.14.18.36.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 14 May 2020 18:36:54 -0700 (PDT)
From: Daniel Axtens <dja@axtens.net>
To: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org
Cc: eschwartz@archlinux.org, floppym@gentoo.org, glaubitz@physik.fu-berlin.de,
 javierm@redhat.com, leif@nuviainc.com, olaf@aepfle.de, phcoder@gmail.com,
 pjones@redhat.com
Subject: Re: [PATCH v3 5/5] autogen: Replace -iname with -ipath in find command
In-Reply-To: <20200513120251.9861-6-daniel.kiper@oracle.com>
References: <20200513120251.9861-1-daniel.kiper@oracle.com>
 <20200513120251.9861-6-daniel.kiper@oracle.com>
Date: Fri, 15 May 2020 11:36:50 +1000
Message-ID: <87wo5eq8r1.fsf@dja-thinkpad.axtens.net>
MIME-Version: 1.0
Content-Type: text/plain
Received-SPF: pass client-ip=2607:f8b0:4864:20::543;
 envelope-from=dja@axtens.net; helo=mail-pg1-x543.google.com
X-detected-operating-system: by eggs.gnu.org: No matching host in p0f cache.
 That's all we know.
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_PASS=-0.001,
 URIBL_BLOCKED=0.001 autolearn=_AUTOLEARN
X-Spam_action: no action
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
X-List-Received-Date: Fri, 15 May 2020 01:36:59 -0000

Daniel Kiper <daniel.kiper@oracle.com> writes:

> ..because -iname cannot be used to match paths.
>
> Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
> Reviewed-by: Javier Martinez Canillas <javierm@redhat.com>
> ---
>  autogen.sh | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/autogen.sh b/autogen.sh
> index ef43270fc..31b0ced7e 100755
> --- a/autogen.sh
> +++ b/autogen.sh
> @@ -13,7 +13,7 @@ fi
>  export LC_COLLATE=C
>  unset LC_ALL
>  
> -find . -iname '*.[ch]' ! -ipath './grub-core/lib/libgcrypt-grub/*' ! -ipath './build-aux/*' ! -ipath './grub-core/lib/libgcrypt/src/misc.c' ! -ipath './grub-core/lib/libgcrypt/src/global.c' ! -ipath './grub-core/lib/libgcrypt/src/secmem.c'  ! -ipath './util/grub-gen-widthspec.c' ! -ipath './util/grub-gen-asciih.c' ! -ipath './gnulib/*' ! -iname './grub-core/lib/gnulib/*' |sort > po/POTFILES.in
> +find . -iname '*.[ch]' ! -ipath './grub-core/lib/libgcrypt-grub/*' ! -ipath './build-aux/*' ! -ipath './grub-core/lib/libgcrypt/src/misc.c' ! -ipath './grub-core/lib/libgcrypt/src/global.c' ! -ipath './grub-core/lib/libgcrypt/src/secmem.c'  ! -ipath './util/grub-gen-widthspec.c' ! -ipath './util/grub-gen-asciih.c' ! -ipath './gnulib/*' ! -ipath './grub-core/lib/gnulib/*' |sort > po/POTFILES.in
>  find util -iname '*.in' ! -name Makefile.in  |sort > po/POTFILES-shell.in

Fantastic, that had been bugging me every time I saw it.

Reviewed-by: Daniel Axtens <dja@axtens.net>

Regards,
Daniel

>  
>  echo "Importing unicode..."
> -- 
> 2.11.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

