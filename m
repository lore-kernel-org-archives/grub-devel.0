Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1o1B85-0002bT-5Q
	for mharc-grub-devel@gnu.org; Tue, 14 Jun 2022 14:19:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:40038)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1o1B82-0002aN-Em
 for grub-devel@gnu.org; Tue, 14 Jun 2022 14:19:02 -0400
Received: from mail-qv1-xf2f.google.com ([2607:f8b0:4864:20::f2f]:42738)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1o1B80-0007Zv-Ou
 for grub-devel@gnu.org; Tue, 14 Jun 2022 14:19:02 -0400
Received: by mail-qv1-xf2f.google.com with SMTP id v12so440067qvh.9
 for <grub-devel@gnu.org>; Tue, 14 Jun 2022 11:18:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=VmB1UMj2xf9+mI0JA2H8XJ3IPvLXobG2ZR4NnW4s1Do=;
 b=4OYyca6PEB/TOh+KD0bmYBZHcrYau+cluB/4BddACfCK58dPyaJqzupP20D71VTFN8
 1iBJK0jgAV/R9BmI8+qJ2wdDHufrDDeJeo1JRf+g0V9bfqSyiV69Gwsr3cmAHqzqXb7L
 M+dALx8h7KHFuN3/zzFgrtyRNzCarGZVYBxWx5K8D2p0v3WRAtlBSxwms2AUJif5HCxg
 x6hRpxlxdlcV2ItCB5W4lqY4Lnc6OqB6cygOTnugsniMYxgrD3fsqOCnKbex5PthyNHI
 WeBTAEfkmeey4+0EP78/PXv7EpbzX8QhS5R0JCY9pOfbsiibNnXjYKbyKWJ60qJpZXok
 C2CQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=VmB1UMj2xf9+mI0JA2H8XJ3IPvLXobG2ZR4NnW4s1Do=;
 b=GaOMFovAOoDygsOzQ6+glnatzoGqr3ZHBCjjhpJDxf5NJ6u/yF2YgeumN9CIdks3MR
 zIMWbNda0r6d5tJ7DZ/NW8DlBGTA1QOoRB0+gQi4/jcXlVvbXarBSnBvK0lGkX/0ipiu
 02KCI4QDHvzNN6KcUtg2k7wkthhbr85g2SsnAr3Bw52EL/c9LthmFaYInrkP5TBmEll4
 tNlrfai8xUsj04wUJMJMMcksX6nRv/aDjCxKFMOuL6tBUPU576AeeuuOzJ6+m6lvFUwc
 DSKP7r79UmB50dM25jcCK09UTtHuZfLw3TQSJ9Dt62UcA6QzWLu75lzQK2ALFYYoE3Ts
 b5/g==
X-Gm-Message-State: AJIora9tuwqfx6bJVplANWmpJRjUr14LG1B3eIqWO/HCk3fyc7+D2MOB
 0jSSK0eGrehNGhCGVU0vrevLnQ==
X-Google-Smtp-Source: AGRyM1sxbd4BvAy6G1QewXcbVQaJl6WNha51Tf5FdUbnh1Gm/Ypn47OshmqBlyi12QHRsGzk6hcsGw==
X-Received: by 2002:a05:6214:19ed:b0:464:486a:3655 with SMTP id
 q13-20020a05621419ed00b00464486a3655mr4587351qvc.111.1655230730502; 
 Tue, 14 Jun 2022 11:18:50 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 hg18-20020a05622a611200b002f93ece0df3sm7174308qtb.71.2022.06.14.11.18.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 14 Jun 2022 11:18:50 -0700 (PDT)
Date: Tue, 14 Jun 2022 13:18:43 -0500
From: Glenn Washburn <development@efficientek.com>
To: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, Daniel Kiper
 <dkiper@net-space.pl>
Subject: Re: [PATCH 1/1] gensymlist: fix clang build with exporting of
 __builtin_trap
Message-ID: <20220614131643.2651e9a0@crass-HP-ZBook-15-G2>
In-Reply-To: <CAEaD8JNVbZpjdk7ize2JYuUVNY58yP7E5GuheMdYVG2okekmFw@mail.gmail.com>
References: <cover.1655213266.git.darren.kenny@oracle.com>
 <27577c50039bf5debf47faefa9f03d8bc9d128e8.1655213266.git.darren.kenny@oracle.com>
 <CAEaD8JNVbZpjdk7ize2JYuUVNY58yP7E5GuheMdYVG2okekmFw@mail.gmail.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::f2f;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf2f.google.com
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
X-List-Received-Date: Tue, 14 Jun 2022 18:19:03 -0000

On Tue, 14 Jun 2022 18:55:18 +0200
"Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com> wrote:

> Correct solution is to provide __builtin_trap ourselves. Likely it would =
be
> a wrapper around grub_abort

This seems like tacit support for at least the direction of my patch
removing the use of __builtin_trap[1] which was introduced recently in
cd37d3d39 (gnulib: Drop no-abort.patch) and which uses grub_abort()
instead of __builtin_trap. The only other place that could potentially
use __builtin_trap is in grub-core/lib/gnulib/verify.h in the "assume"
macro. However, I don't see anywhere that macro is being used. Though
Daniel was wondering what was wrong with defining abort in
grub-core/lib/posix_wrap/stdlib.h as had been done in db7337a3d
(grub-core/lib/posix_wrap/stdlib.h (abort): Removed).

Glenn

[1] https://lists.gnu.org/archive/html/grub-devel/2022-03/msg00220.html

>=20
> Le mar. 14 juin 2022, 15:37, Darren Kenny <darren.kenny@oracle.com> a
> =C3=A9crit :
>=20
> > clang expands the abort function to __builtin_trap, but that cannot be
> > exported.
> >
> > The script that generates the symlist.c file should also exclude any
> > symbols that start with __builtin_.
> >
> > Signed-off-by: Darren Kenny <darren.kenny@oracle.com>
> > ---
> >  grub-core/gensymlist.sh | 1 +
> >  1 file changed, 1 insertion(+)
> >
> > diff --git a/grub-core/gensymlist.sh b/grub-core/gensymlist.sh
> > index 5074ef6aad58..a2e5b85d0a71 100644
> > --- a/grub-core/gensymlist.sh
> > +++ b/grub-core/gensymlist.sh
> > @@ -58,6 +58,7 @@ EOF
> >
> >  (while read LINE; do echo $LINE; done) \
> >    | grep -v '^#' \
> > +  | grep -v 'EXPORT_FUNC *(__builtin_[a-zA-Z0-9_]*)' \
> >    | sed -n \
> >          -e '/EXPORT_FUNC *([a-zA-Z0-9_]*)/{s/.*EXPORT_FUNC
> > *(\([a-zA-Z0-9_]*\)).*/      {"\1", \1, 1},/;p;}' \
> >          -e '/EXPORT_VAR *([a-zA-Z0-9_]*)/{s/.*EXPORT_VAR
> > *(\([a-zA-Z0-9_]*\)).*/      {"\1", (void *) \&\1, 0},/;p;}' \
> > --
> > 2.31.1
> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
> >

