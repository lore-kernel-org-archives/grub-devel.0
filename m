Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nQBuw-00062T-RP
	for mharc-grub-devel@gnu.org; Fri, 04 Mar 2022 12:40:40 -0500
Received: from eggs.gnu.org ([209.51.188.92]:35028)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nQBus-0005zo-Sn
 for grub-devel@gnu.org; Fri, 04 Mar 2022 12:40:34 -0500
Received: from [2607:f8b0:4864:20::72e] (port=41599
 helo=mail-qk1-x72e.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nQBuq-0003Jy-PF
 for grub-devel@gnu.org; Fri, 04 Mar 2022 12:40:34 -0500
Received: by mail-qk1-x72e.google.com with SMTP id d84so6988170qke.8
 for <grub-devel@gnu.org>; Fri, 04 Mar 2022 09:40:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=iV3a7EIOGinwZDuN+9xYoSBylINfXxvLVq7knXHctkE=;
 b=TfwuYp2QTEL9aaOQ+C2dRVpv9SkyvYD0M9DmOpsVxzyoCv5aESsaQ0dYlCYHtz2hPr
 mwVWvlQJyoKLRVEdWyQ9pR3mPKqlXbo4vAF2J3tf5N1D74Z5Kq/H3BUdAFL6HFicf5K0
 cwZqPEa4Z1ZCYb7oubkox1M6R+bUrm0y/LOop/FMQ6NvPBLUAv7Y4HnLX0Pt+L7eryX5
 5L2Y4KSknXAuZ4pRRSjoFppmAekycKj6atwOFL1SdN5CVUGhTYBNAqYeE8Rszq8pzt3A
 /wqosadmI2I3QAQwFAhfhkwOq+NmVsczEj+96B1HwqtPSevSGh7cN0YlMLODizaCSbOA
 txAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=iV3a7EIOGinwZDuN+9xYoSBylINfXxvLVq7knXHctkE=;
 b=hY1u9vWXcKx5Zi5JFpYvcG/gibZ9CKhbbj4SG8xpg+FBwdqXGssy2ZrOdEcicvhaES
 4sHkPAqhZFVf5EciS+veb/u+zYRmOk1clzTsVuveCJ73KWLtDjVQmXajCEmUqO8o2aMB
 ecs0efpiyvNrEeNLX9N+FPCNaPS2oiXIk8/n479pkMLJ1/XOP2u/IZg1c2Pzvs3BXhtI
 6ShAZ38zCUmEAdXPzINmb5dSQsHAMGzSYDoRXAsUy8SP0rccXfS7rdMh5tpzSIwfKrwi
 9QpJ2OhYfd5LvAZYTmPELkh6iJbi15B3Rb5/Clu523Wk7JO4dWmKwNW4Lju6PrLasSqh
 QECA==
X-Gm-Message-State: AOAM531Hu8uoGzgSViW2cpl71ew/8eyWS2f7tDM3XocA3Z2uB+hrI7e8
 OmGshQPVOUZuZ8JT6taxbRSuqw==
X-Google-Smtp-Source: ABdhPJzmtCmuYDSCn1QJfms4KkkujYHH9wcxgOWXUTc2cBoQ9+wh3QLvmR5gaYe00g4uIxPStpA1/g==
X-Received: by 2002:ae9:f30f:0:b0:47e:1554:f5cb with SMTP id
 p15-20020ae9f30f000000b0047e1554f5cbmr3241800qkg.466.1646415631245; 
 Fri, 04 Mar 2022 09:40:31 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 (garza.riseup.net. [198.252.153.109])
 by smtp.gmail.com with ESMTPSA id
 v14-20020a05622a014e00b002cf75f5b11esm3807847qtw.64.2022.03.04.09.40.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Mar 2022 09:40:30 -0800 (PST)
Date: Fri, 4 Mar 2022 11:40:10 -0600
From: Glenn Washburn <development@efficientek.com>
To: Robbie Harwood <rharwood@redhat.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, dkiper@net-space.pl
Subject: Re: [PATCH v8 4/6] Drop gnulib no-abort.patch
Message-ID: <20220304114010.4f58665d@crass-HP-ZBook-15-G2>
In-Reply-To: <jlgh78erhz2.fsf@redhat.com>
References: <20220302190829.195337-1-rharwood@redhat.com>
 <20220302190829.195337-5-rharwood@redhat.com>
 <20220302182209.7244939c@crass-HP-ZBook-15-G2>
 <jlgmti7q8gs.fsf@redhat.com>
 <20220303113531.5843179b@crass-HP-ZBook-15-G2>
 <jlgh78erhz2.fsf@redhat.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::72e
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::72e;
 envelope-from=development@efficientek.com; helo=mail-qk1-x72e.google.com
X-Spam_score_int: -4
X-Spam_score: -0.5
X-Spam_bar: /
X-Spam_report: (-0.5 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, PDS_HP_HELO_NORDNS=0.659, RCVD_IN_DNSWL_NONE=-0.0001,
 RDNS_NONE=0.793, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=no autolearn_force=no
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
X-List-Received-Date: Fri, 04 Mar 2022 17:40:35 -0000

On Thu, 03 Mar 2022 13:47:29 -0500
Robbie Harwood <rharwood@redhat.com> wrote:

> Glenn Washburn <development@efficientek.com> writes:
>=20
> > Robbie Harwood <rharwood@redhat.com> wrote:
> >
> >> If you have a patch that makes this work, I don't have a problem with
> >> it.  However, I was unable to make that work in practice.
> >
> > Can you provide some specifics on what problem you were running in to?
> > Was it a link issue at build time? platform specific? Did it build
> > fine, but blew up in testing? Did you try using the linker options I
> > suggested above?
>=20
> No, nor am I about to.  This is code that I have, that builds, that I'm
> submitting to grub.  If you want a different approach, that's fine -
> you're welcome to write a patch to do that instead.  I have built this
> bike shed and I *really* do not care what color it is, nor do I
> appreciate being asked to test other people's proposals for them: you're
> presumably just as capable of building the code yourself and seeing if
> something works or doesn't.  This is v8 of the series and I'm pretty
> much done caring about it at this point.

Sounds like you're frustrated with the process and needed to let off
some stream. I can speak from experience on that subject (I got up to
v9 on a cryptodisk patch series that was actually fixing bugs). Of
course, its fine that you dont appreciate being asked to "test other
people's proposals" and its fine for anyone to ask you to do that,
which I did not (I asked if you had, there's a difference). You seem
capable of setting boundaries, as evidenced here, so no problem there.

There are many people on this list, including me, that have on occasion
modified a patch series according to someone else's proposal. I don't
think its an unreasonable ask, especially when the patch in question is
not correct. You're a free human being capable of saying no, as is your
perogative. There's no need to take it as a personal affront.

The GRUB project seems to me to have a fairly high code quality bar.
I've been frustrated in the past about what I considered bike shedding
as well and have made my frustrations known on and off this list. And I
think this is less trivial than some of those things.

Also, I think a more accurate metaphor, in this case, rather than
quibbling over color is whether you'll get electrocuted when lightening
strikes. This seems like its introducing a misfeature that someone else
down the line will get bitten by. So, if we can avoid that now when we
know there's an issue, the cost is much lower.

I hear you loud and clear saying you're done pushing on this patch
series. Would you like me to take it over? I've found what I believe to
be an acceptable solution using grub_abort.

>=20
> For completeness, here's what happens if one just defines to grub_abort
> without further modification:
>=20
> $ uname -m
> x86_64
> $ ./bootstrap
> ...
> $ ./configure --enable-grub-mkfont
> ...
> $ make
> ...
> gcc -DHAVE_CONFIG_H -I. -I..  -Wall -W  -DGRUB_MACHINE_PCBIOS=3D1 -DGRUB_=
MACHINE=3DI386_PC -m32 -nostdinc -isystem /usr/lib/gcc/x86_64-linux-gnu/11/=
include -I../include -I../include -DGRUB_FILE=3D\"lib/gnulib/regex.c\" -I. =
-I. -I.. -I.. -I../include -I../include -I../grub-core/lib/libgcrypt-grub/s=
rc/   -I../grub-core/lib/posix_wrap -I../grub-core/lib/gnulib -I../grub-cor=
e/lib/gnulib  -D_FILE_OFFSET_BITS=3D64 -std=3Dgnu99 -Os -m32 -Wall -W -Wsha=
dow -Wpointer-arith -Wundef -Wchar-subscripts -Wcomment -Wdeprecated-declar=
ations -Wdisabled-optimization -Wdiv-by-zero -Wfloat-equal -Wformat-extra-a=
rgs -Wformat-security -Wformat-y2k -Wimplicit -Wimplicit-function-declarati=
on -Wimplicit-int -Wmain -Wmissing-braces -Wmissing-format-attribute -Wmult=
ichar -Wparentheses -Wreturn-type -Wsequence-point -Wshadow -Wsign-compare =
-Wswitch -Wtrigraphs -Wunknown-pragmas -Wunused -Wunused-function -Wunused-=
label -Wunused-parameter -Wunused-value  -Wunused-variable -Wwrite-strings =
-Wnested-externs -Wstrict-prototypes -g -Wredundant-decls -Wmissing-prototy=
pes -Wmissing-declarations  -Wextra -Wattributes -Wendif-labels -Winit-self=
 -Wint-to-pointer-cast -Winvalid-pch -Wmissing-field-initializers -Wnonnull=
 -Woverflow -Wvla -Wpointer-to-int-cast -Wstrict-aliasing -Wvariadic-macros=
 -Wvolatile-register-var -Wpointer-sign -Wmissing-include-dirs -Wmissing-pr=
ototypes -Wmissing-declarations -Wformat=3D2 -march=3Di386 -mrtd -mregparm=
=3D3 -falign-functions=3D1 -falign-loops=3D1 -falign-jumps=3D1 -freg-struct=
-return -mno-mmx -mno-sse -mno-sse2 -mno-sse3 -mno-3dnow -Wa,-mx86-used-not=
e=3Dno -msoft-float -fno-dwarf2-cfi-asm -mno-stack-arg-probe -fno-asynchron=
ous-unwind-tables -fno-unwind-tables -fno-ident -fno-PIE -fno-pie -fno-stac=
k-protector -Wtrampolines -Werror   -ffreestanding -fno-builtin -Wno-undef =
-Wno-sign-compare -Wno-unused -Wno-unused-parameter -Wno-redundant-decls -W=
no-unreachable-code -Wno-conversion   -MT lib/gnulib/regexp_module-regex.o =
-MD -MP -MF lib/gnulib/.deps-core/regexp_module-regex.Tpo -c -o lib/gnulib/=
regexp_module-regex.o `test -f 'lib/gnulib/regex.c' || echo './'`lib/gnulib=
/regex.c
> In file included from ../grub-core/lib/gnulib/libc-config.h:36,
>                  from lib/gnulib/regex.c:23:
> lib/gnulib/regcomp.c: In function =E2=80=98regerror=E2=80=99:
> ../config.h:145:19: error: implicit declaration of function =E2=80=98grub=
_abort=E2=80=99; did you mean =E2=80=98grub_reboot=E2=80=99? [-Werror=3Dimp=
licit-function-declaration]
>   145 | #    define abort grub_abort
>       |                   ^~~~~~~~~~
> lib/gnulib/regcomp.c:509:5: note: in expansion of macro =E2=80=98abort=E2=
=80=99
>   509 |     abort ();
>       |     ^~~~~
> ../config.h:145:19: error: nested extern declaration of =E2=80=98grub_abo=
rt=E2=80=99 [-Werror=3Dnested-externs]
>   145 | #    define abort grub_abort
>       |                   ^~~~~~~~~~
> lib/gnulib/regcomp.c:509:5: note: in expansion of macro =E2=80=98abort=E2=
=80=99
>   509 |     abort ();
>       |     ^~~~~
> cc1: all warnings being treated as errors
> ...
> $ git diff
> diff --git a/config.h.in b/config.h.in
> index 0fca0597d..8ad4aa0ac 100644
> --- a/config.h.in
> +++ b/config.h.in
> @@ -142,7 +142,7 @@ typedef __UINT_FAST32_TYPE__ uint_fast32_t;
>   * a prototype for abort(), so leave this as a macro that doesn't take
>   * arguments.
>   */
> -#    define abort __builtin_trap
> +#    define abort grub_abort

Thank you for letting me know what you tried and what was not working.
It turns out the issue was more complicated and different than I was let
on to believe based on the comment above. And while my link solution
could be part of the solution, its not necessary.

I'll send my changes to this thread shortly, unless you want me to roll
a v9. Thanks for getting this within a hare's breath of the finish line.

Glenn

>  #  endif /* !_GL_INLINE_HEADER_BEGIN */
> =20
>  /* gnulib doesn't build cleanly with older compilers. */
> $=20
>=20
> Be well,
> --Robbie

