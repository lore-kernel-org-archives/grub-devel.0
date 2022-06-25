Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1o4uLB-0006P7-7i
	for mharc-grub-devel@gnu.org; Fri, 24 Jun 2022 21:12:01 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:35434)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1o4uLA-0006Oy-I3
 for grub-devel@gnu.org; Fri, 24 Jun 2022 21:12:00 -0400
Received: from mail-qk1-x734.google.com ([2607:f8b0:4864:20::734]:46922)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1o4uL8-0002e9-KV
 for grub-devel@gnu.org; Fri, 24 Jun 2022 21:12:00 -0400
Received: by mail-qk1-x734.google.com with SMTP id r138so3032587qke.13
 for <grub-devel@gnu.org>; Fri, 24 Jun 2022 18:11:57 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=5IxoVeXVoolXwPssrAznYumKsJzEH5NZBr1qeNwj0Iw=;
 b=fELtrBM7jKajrhZ125o7SnZMmyLxnPLTrmy3JxRH8hjfnuOnXic0IJJkSUeu433XCc
 XvyNS6xcR3hnAz+WBELyEmrcZPHAC4MebXn3VDpUYPCmicIERk6QowwZ64heGeAgBS/9
 zYF/mDLVK5J6MDyPx7NiF/hgis35lV/J8qu63mOE6NYla//aJgVU+KBGLmgeChguIWdX
 EVErxMapFUq0SPJx7E3EkCgm2MdAVkIjudsY2rXAlCcaSpmCaaMe1Ta3+4IE2bNQaCYb
 un6ieVa0NgL80NIF3mbrUjd0tnhsZXwi/VJTxt1nD4wH7KoHOsDb3uf7e94oWMvmLigN
 gj3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=5IxoVeXVoolXwPssrAznYumKsJzEH5NZBr1qeNwj0Iw=;
 b=bxoDIzhazD3HwhAxUT89E3B45W4A18R38SnRmg7nl98+YpDIcICdTt6bo+2PJauQbB
 YjYVYwyq3O26zPkrT+uhqvOHrd9QW3YavwjVzeyICEqoKK/wflkXK3Msq0DW1oToxt/W
 GJgV7Rpt1cEJIOJT3FUeD5e7+nXWsPHdbzEFKUt0C8QvANsA/eOAgiipvrF28GQ0x/ze
 TOpbmUI2qNYXTo3umhJeXONMzKIoaYqUQFmTTVszsdJ3uE8+G+lqNMgHoVpzCNs65Jtd
 MEWYmN7RPmGgOFgvexecDh0nPjqu7GUQhWf+gogmNdDyiuOZYT8edpi2WrAN51HodTRw
 go8w==
X-Gm-Message-State: AJIora8F2sNckvwuZG0ia4UBkqezUWR4jL0X/SOrFxuTI1PNYESbjHSb
 Cxy/MsDlbJPjGnVBFTYYzU4f8HynFzQeUg==
X-Google-Smtp-Source: AGRyM1sedH8TpN3E9oleiy0Hz1kMysNYUEm5HX8Q9n9GdH1DWwHWRIyfj3XFXrvhVhG2vqLdVW2kkA==
X-Received: by 2002:a05:620a:2849:b0:6a6:5998:f743 with SMTP id
 h9-20020a05620a284900b006a65998f743mr1529223qkp.757.1656119516997; 
 Fri, 24 Jun 2022 18:11:56 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id
 l142-20020a37a294000000b006a780aa9fc4sm2891613qke.96.2022.06.24.18.11.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 24 Jun 2022 18:11:56 -0700 (PDT)
Date: Fri, 24 Jun 2022 20:11:52 -0500
From: Glenn Washburn <development@efficientek.com>
To: Nicholas Vinson <nvinson234@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, Daniel Kiper
 <dkiper@net-space.pl>, chris.coulson@canonical.com
Subject: Re: [PATCH] configure.ac: warn if stack-protector not allowed
Message-ID: <20220624201152.06c72a52@crass-HP-ZBook-15-G2>
In-Reply-To: <8ccbc9dc-3327-f2ea-8309-17d88dce67c7@gmail.com>
References: <d700463b3350785961f55a4b4314e0e02549427e.1655244900.git.nvinson234@gmail.com>
 <20220624162850.ahxddr3hld6khxgx@tomti.i.net-space.pl>
 <8ccbc9dc-3327-f2ea-8309-17d88dce67c7@gmail.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::734;
 envelope-from=development@efficientek.com; helo=mail-qk1-x734.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Sat, 25 Jun 2022 01:12:00 -0000

On Fri, 24 Jun 2022 14:12:44 -0400
Nicholas Vinson <nvinson234@gmail.com> wrote:

> On 6/24/22 12:28, Daniel Kiper wrote:
> > Adding Chris...
> > 
> > On Tue, Jun 14, 2022 at 06:19:00PM -0400, Nicholas Vinson wrote:
> >> Previous version of configure.ac would error out when
> >> --enable-stack-protector was given and a selected GRUB platform did not
> >> support the flag.  The new behavior is to warn that the flag is not
> >> supported and force disable it for that platform.
> > 
> > Could you explain why do we need this change? I think it is safer to
> > fail in this case than warn.
> 
> What happened is I tried to modify Gentoo's GRUB ebuild so it would 
> unconditionally pass --enable-stack-protector to configure. However, the 
> ebuild also has a GRUB_PLATFORMS variable which allows it to build for 
> multiple GRUB platforms simultaneously for. For me the value of that 
> variable is set to "pc efi-64". Therefore, when I tried to install GRUB 
> the build would fail because the GRUB "pc" platform does not support 
> --enable-stack-protector.
> 
> This essentially means that for any wrapper script that has some 
> variation of:
> 
>      for p in SELECTED_GRUB_PLATFORMS; \
> 	do configure --enable-stack-protector \
> 	--with-platform${P} ... || die; \
>      done
>      make
> 
> will fail to build if SELECTED_GRUB_PLATFORMS contains a platform that 
> does not support SSP.
> 
> Therefore, the only way to work-around this issue is to modify the above 
> for-loop, so it conditionally passes '--enable-stack-protector' to 
> configure.
> 
> If I modify the above example to have the conditional list, its behavior 
> is effectively the same as the change I'm proposing (sans warning 
> message). However, it does mean that the list of SSP supported platforms 
> is now in 2 places. One in the configure script and one in my 
> hypothetical for-loop. Furthermore, if the second list is not properly 
> maintained it could mistakenly disable SSP for a platform that later 
> gained support for it.
> 
> In this particular case, the safety of warn vs error is about the same 
> and switching the statement to warn makes it easier to automate building 
> multiple GRUB platforms while passing '--enable-stack-protector' to 
> configure.

I've run across this issue too and support doing something about it for
the reasons listed here. I'm fine with the current implementation.
However, I think a better solution would be to have
'--enable-stack-protector=warn' issue a warning when it can not be
enabled and '--enable-stack-protector' or
'--enable-stack-protector=yes' be the current behavior.

Glenn

> 
> Thanks,
> Nicholas Vinson
> 
> > 
> >> Signed-off-by: Nicholas Vinson <nvinson234@gmail.com>
> >> ---
> >>   configure.ac | 3 ++-
> >>   1 file changed, 2 insertions(+), 1 deletion(-)
> >>
> >> diff --git a/configure.ac b/configure.ac
> >> index 57fb70945..9bdc102b2 100644
> >> --- a/configure.ac
> >> +++ b/configure.ac
> >> @@ -1349,7 +1349,8 @@ if test "x$enable_stack_protector" = xno; then
> >>       TARGET_CFLAGS="$TARGET_CFLAGS -fno-stack-protector"
> >>     fi
> >>   elif test "x$platform" != xefi; then
> >> -  AC_MSG_ERROR([--enable-stack-protector is only supported on EFI platforms])
> >> +  AC_MSG_WARN([--enable-stack-protector is only supported on EFI platforms])
> >> +  enable_stack_protector=no
> >>   elif test "x$ssp_global_possible" != xyes; then
> >>     AC_MSG_ERROR([--enable-stack-protector is not supported (compiler doesn't support -mstack-protector-guard=global)])
> >>   else
> >> --
> >> 2.35.1
> > 
> > Daniel
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

