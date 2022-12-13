Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p57p2-0005Pg-ML
	for mharc-grub-devel@gnu.org; Tue, 13 Dec 2022 11:08:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1p57p0-0005MO-VS
 for grub-devel@gnu.org; Tue, 13 Dec 2022 11:07:58 -0500
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1p57oz-0006EZ-8w
 for grub-devel@gnu.org; Tue, 13 Dec 2022 11:07:58 -0500
Received: by mail-wm1-x332.google.com with SMTP id
 r127-20020a1c4485000000b003d1e906ca23so899990wma.3
 for <grub-devel@gnu.org>; Tue, 13 Dec 2022 08:07:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=DcnzfYBLFuupe/xY6t8McKcWSgmjIItLARaWOHVMepA=;
 b=IsV0Ruhk5veP11T3rigeGPb3bA+a6xcYr3FOrskh38rThqieZwUv3jKKsGCcAtfoKA
 PMu5a1CUtT9MX6NFJJk+b/enX+uUZ9iDAeNk957FRTBGT6Yq6WnbTm2wI7nQdhkEtOWa
 qQ9bV7V+z9/j67oCRxWgJZlWlyKFJqPB+w13J37u2nwSP/a5TtgBrltZyj89dM1s5ahA
 4SJdJ7Fab+UjlJ0dEcD/seNGxtxAiH9Y6jFc+/KjToGowsH29ELguJjctBLjDZ+gmxz5
 gDCAvnNNf62MarXYa1u7cU+cjed7IsFj01clb1c/MIgqGDFA3t0I5pMSo0u1PJEwoFym
 3NTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=DcnzfYBLFuupe/xY6t8McKcWSgmjIItLARaWOHVMepA=;
 b=y+c4tPftV9TcJr+aAUPeYNVwPYoUrIUdIVqer44iNsLCR03+QNWBW4o0hdAzlvbzgz
 BY1rhglNaOdu/BAfAnAAP5o9Aiz00elgik3B2XjGY6BSSAWnezplX2ifd+Ome9Yp/ghG
 pm9LGaU5mBJewTuzerxIcEYCVt9nT19vzm298BwypiUJ0x7RwQIquM5vPxEo1hPAKkfO
 1GUpFhnTkwVIsVyio5kO50FiMp7kZVWexTMHjiTsadrkh4/Bon1b2snqE+1VgGqiFAu6
 yC12v0sWQrAfqtIW1TryL9t22dkzKbCppEspuOzO0TlBZWSDlTIbTeRFGqErMjmM7qb/
 JYyg==
X-Gm-Message-State: ANoB5plZqrTyWutwLHSMuVon+mC/f/86XC5HU7Vk3A5WmfYK87zqUIxb
 05LUEyakq2DtzlcEEC4LZdpleLo9GY3r6mPFpYhjvKNvYgk=
X-Google-Smtp-Source: AA0mqf5Ohfp4m30mAlBxdTkPQxzwS72DS7RSfKd/nmyAXhhs0cmZ0lQEbEXC2VCO1Wh6JQSqV9gpTKCxpreeWbPagUQ=
X-Received: by 2002:a05:600c:3650:b0:3d2:2065:a4ae with SMTP id
 y16-20020a05600c365000b003d22065a4aemr225442wmq.172.1670947674090; Tue, 13
 Dec 2022 08:07:54 -0800 (PST)
MIME-Version: 1.0
References: <20221201211201.2915206-1-stefanb@linux.ibm.com>
 <20221201211201.2915206-3-stefanb@linux.ibm.com>
In-Reply-To: <20221201211201.2915206-3-stefanb@linux.ibm.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 13 Dec 2022 17:07:42 +0100
Message-ID: <CAEaD8JMFfqGDgP_jkmE97SSD6PHcfobtw8m9zAXdSr6y8s6DgA@mail.gmail.com>
Subject: Re: [PATCH v2 2/6] ieee1275: drop len -= 1 quirk in heap_init
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2a00:1450:4864:20::332;
 envelope-from=phcoder@gmail.com; helo=mail-wm1-x332.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-List-Received-Date: Tue, 13 Dec 2022 16:07:59 -0000

What problem are you trying to solve? Is losing 32 bytes a problem?

On Thu, Dec 1, 2022 at 10:13 PM Stefan Berger <stefanb@linux.ibm.com> wrote:
>
> From: Daniel Axtens <dja@axtens.net>
>
> This was apparently 'required by some firmware': commit dc9468500919
> ("2007-02-12  Hollis Blanchard  <hollis@penguinppc.org>").
>
> It's not clear what firmware that was, and what platform from 14 years ago
> which exhibited the bug then is still both in use and buggy now.
>
> It doesn't cause issues on qemu (mac99 or pseries) or under PFW for Power8.
>
> I don't have access to old Mac hardware, but if anyone feels especially
> strongly we can put it under some feature flag. I really want to disable
> it under pseries because it will mess with region merging.
>
> Signed-off-by: Daniel Axtens <dja@axtens.net>
> ---
>  grub-core/kern/ieee1275/init.c | 1 -
>  1 file changed, 1 deletion(-)
>
> diff --git a/grub-core/kern/ieee1275/init.c b/grub-core/kern/ieee1275/init.c
> index 0bc571e3e..bb234b268 100644
> --- a/grub-core/kern/ieee1275/init.c
> +++ b/grub-core/kern/ieee1275/init.c
> @@ -166,7 +166,6 @@ heap_init (grub_uint64_t addr, grub_uint64_t len, grub_memory_type_t type,
>           addr = 0x180000;
>         }
>      }
> -  len -= 1; /* Required for some firmware.  */
>
>    /* Never exceed HEAP_MAX_SIZE  */
>    if (*total + len > HEAP_MAX_SIZE)
> --
> 2.25.1
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel



-- 
Regards
Vladimir 'phcoder' Serbinenko

