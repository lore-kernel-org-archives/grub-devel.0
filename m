Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nIaqK-0001yl-Hr
	for mharc-grub-devel@gnu.org; Fri, 11 Feb 2022 13:40:28 -0500
Received: from eggs.gnu.org ([209.51.188.92]:57850)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maskray@google.com>)
 id 1nIaqI-0001wn-7K
 for grub-devel@gnu.org; Fri, 11 Feb 2022 13:40:26 -0500
Received: from [2607:f8b0:4864:20::b2c] (port=42934
 helo=mail-yb1-xb2c.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <maskray@google.com>)
 id 1nIaqC-0004t0-Te
 for grub-devel@gnu.org; Fri, 11 Feb 2022 13:40:24 -0500
Received: by mail-yb1-xb2c.google.com with SMTP id e140so8318800ybh.9
 for <grub-devel@gnu.org>; Fri, 11 Feb 2022 10:39:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=20210112;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc:content-transfer-encoding;
 bh=i+RCvBY3rbOYtTEm9zrJQJyG/l7O6V/FjiNWpezQy3s=;
 b=i1xTkLYWRqb/24uISqjZKxXf65xTC1GeP8p8BUTg2FfwMPB1z4nNAAz6JHDHXa2pc0
 wRVc6IuQiRWeqhHdOu5gqL6Mb1ICYWM7m4f5Vk5oygFuiiBAjI53UhR8mA+rGNErlDD1
 XgriWwFPN14+JjL8SakHcbjewsNGxVqMt+WJS+IaIr6muMEPUBnAi78FwY4R+NAGCexn
 9RiavqHq43ibxt80j6J1l9NhbQSojEkYkqMWqh7fgkPoOMMhe2C7wbTeaQZwzFPj5WcL
 cyBFxjB6KxwgEgJ/CFkkN4Ebh89ldj9bMrUy8/tDbMTw0ripoxeiiOI1Zx3ruW1dPQCS
 +QEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc:content-transfer-encoding;
 bh=i+RCvBY3rbOYtTEm9zrJQJyG/l7O6V/FjiNWpezQy3s=;
 b=z5+57Nat/uy+HeeKioiGPQAeUqGoIswHs9A8zF7OlKl1DSUf3Q/EgGVMvm9qKX6E5P
 jqdSxMoZFJUzuC6NxebrxLoE4ihEmaIG6V8AjKjR63k8WMnBUSdbROuFW05Hp7e+XQFm
 Je6YRv/HSXTgNMhxKBxOZQT66tWw0loBrqxivo2+2OD9sdGi/bKn4HEhILgrhM96qNfs
 0brQjOx7pY/rkFnjIfKdXQycuzc09naiiSZxtpQ6TYWtSjD09utzGAIuCZoaoTQUBBMS
 7Mcu15PDy5bebtqVDvboYTVdhiRTUfmm8mXJ/GYkMaU6Znf2pu/5b9AK4+jueQM0bVcW
 LO5g==
X-Gm-Message-State: AOAM532UX0yvcZfM6GhJ6ZQpgar+lSQT+A+utb2kFAj7BhjC+oEYQRec
 TUb0e/T9EYFnULQUIDZNJknEFwqgZtm5vVMSDOJR4A==
X-Google-Smtp-Source: ABdhPJxVtfC35Rv6JHuGIFLDB7yAEF9aQs0uSE9AdlROoyBFGV3Rnv/FXEmg3rGtL1ElnNoe3oR+obkycJiMZVCXLjQ=
X-Received: by 2002:a5b:b52:: with SMTP id b18mr2806288ybr.208.1644604791679; 
 Fri, 11 Feb 2022 10:39:51 -0800 (PST)
MIME-Version: 1.0
References: <20220211181323.3234413-1-maskray@google.com>
 <20220211183654.sxr7yshrpc2rpmna@tomti.i.net-space.pl>
In-Reply-To: <20220211183654.sxr7yshrpc2rpmna@tomti.i.net-space.pl>
From: =?UTF-8?B?RsSBbmctcnXDrCBTw7JuZw==?= <maskray@google.com>
Date: Fri, 11 Feb 2022 10:39:40 -0800
Message-ID: <CAFP8O3J3KfNxzqi0BZ6cx7+X+zDTAbCRxOwG0iue3xxChv7A4A@mail.gmail.com>
Subject: Re: [PATCH] configure: Replace -Wl, -r, -d with -Wl,
 -r and add -fno-common
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::b2c
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::b2c;
 envelope-from=maskray@google.com; helo=mail-yb1-xb2c.google.com
X-Spam_score_int: -167
X-Spam_score: -16.8
X-Spam_bar: ----------------
X-Spam_report: (-16.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 ENV_AND_HDR_SPF_MATCH=-0.5, PDS_HP_HELO_NORDNS=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, RDNS_NONE=0.793, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01, USER_IN_DEF_DKIM_WL=-7.5,
 USER_IN_DEF_SPF_WL=-7.5 autolearn=no autolearn_force=no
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
X-List-Received-Date: Fri, 11 Feb 2022 18:40:26 -0000

Yes, please do.

Sorry for missing the tag.

On Fri, Feb 11, 2022 at 10:37 AM Daniel Kiper <dkiper@net-space.pl> wrote:
>
> On Fri, Feb 11, 2022 at 10:13:23AM -0800, Fangrui Song via Grub-devel wro=
te:
> > In GNU ld and ld.lld, -d is used with -r to allocate space to COMMON sy=
mbols.
> > This behavior is presumably to work around legacy projects which inspec=
t
> > relocatable output by themselves and do not handle COMMON symbols. grub=
 does
> > not do this.
> >
> > See https://github.com/llvm/llvm-project/issues/53660
> > -d is quite useless and ld.lld 15.0.0 will make -d no-op.
> >
> > COMMON symbols have special symbol resolution semantics which can cause=
 surprise
> > (see https://maskray.me/blog/2022-02-06-all-about-common-symbols). GCC<=
10 and
> > Clang<11 defaulted to -fcommon. Just use -fno-common to avoid COMMON sy=
mbols.
>
> Thank you for updating the patch.
>
> Nit, missing Signed-off-by. May I add it on your behalf?
>
> Otherwise Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>...
>
> Daniel



--=20
=E5=AE=8B=E6=96=B9=E7=9D=BF

