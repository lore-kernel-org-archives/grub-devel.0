Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nVIAg-0008PH-8z
	for mharc-grub-devel@gnu.org; Fri, 18 Mar 2022 15:21:58 -0400
Received: from eggs.gnu.org ([209.51.188.92]:43954)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nVIAf-0008Kz-8A
 for grub-devel@gnu.org; Fri, 18 Mar 2022 15:21:57 -0400
Received: from [2607:f8b0:4864:20::82f] (port=34622
 helo=mail-qt1-x82f.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nVIAd-0002Yx-69
 for grub-devel@gnu.org; Fri, 18 Mar 2022 15:21:56 -0400
Received: by mail-qt1-x82f.google.com with SMTP id c4so7625575qtx.1
 for <grub-devel@gnu.org>; Fri, 18 Mar 2022 12:21:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=Jktobw+K0amBmv7vNkVeuzkI4vq3uDjLEnAqQRBFoPs=;
 b=thyNviJMM99nD2GUP3PY8d1ct6HiGSOYsAkm5qLUWOLsrMJCRp05HsiyTKMhP5UGNY
 FqIU7TFucW+uNRYPrRAsByqyx3nUltcd+DUHXxigfiN8zmKgn0qf8f5PSAspj924Sw3W
 AIADbaOzIQ1Buq+NNy7ukq6KaF4JJFakna3sclMB2JqECu04HP0rjKnIzt7t8LJMMxl1
 fZeCnNsQr9mFs1NfyCv+PsJYRbPzfYwmBKMwePP9sZv25tJm8IxZ3EZDyaed3FJBXn0R
 5wvhSHjiDHEo0NRsgFUkuhsMbndieCmQZ4tRtoQiTzspO2WQP5p7K+xEVEWCRi0qjCik
 FQsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=Jktobw+K0amBmv7vNkVeuzkI4vq3uDjLEnAqQRBFoPs=;
 b=ywVMDxLZ8ZtykC7uU/Q7OXu7UFEdmKc4P9cQBKB54ekmf4LeqXuluJjdIqC4i1gNbg
 nCEmxs4chd6ERK4nmd4afbysJ9vuuZBe4xhohsYIXXWucCaoBtsNAT5DpOSuBv7WWBW6
 eIpHV5LOEvukLWnDsASmkmdKH1daQT6rx0q3bZk01pvnHrIC6Ntsy+ZNspmtPe8bAQna
 jMWmTVNJ5xny5KTsSUk4CeYYu+oS8vTXxSHpH52uvHmvkCdSEQKgc2bRwwGdRoohjiX4
 wVnjnGht55Nr4ODajD81R77H6M08+EA6FMJG/WdpfJWmAgxHI6uJHUT3HH3D8n5277UA
 NoEQ==
X-Gm-Message-State: AOAM5312eL1lXNjkvWRHMGksE5T7jbTk9vcizhoD3tl81j1P4d3XAvTw
 WWu3lo6d1tHcG6QLkj35AVBfGQ==
X-Google-Smtp-Source: ABdhPJxv0dO6z/EKy4KVYXsOPhU+GQvcUu+73NfyOQaQzoSyPKl5PDs56jAdq3kXnBVD8xuOvqjDWg==
X-Received: by 2002:ac8:7f01:0:b0:2e1:e86f:fd59 with SMTP id
 f1-20020ac87f01000000b002e1e86ffd59mr8551487qtk.448.1647631313919; 
 Fri, 18 Mar 2022 12:21:53 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 (51-15-0-88.rev.poneytelecom.eu.
 [51.15.0.88]) by smtp.gmail.com with ESMTPSA id
 y16-20020a37e310000000b00648c706dda1sm4167812qki.6.2022.03.18.12.21.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Mar 2022 12:21:53 -0700 (PDT)
Date: Fri, 18 Mar 2022 14:21:23 -0500
From: Glenn Washburn <development@efficientek.com>
To: Paul Menzel <pmenzel@molgen.mpg.de>
Cc: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org,
 rharwood@redhat.com
Subject: Re: [PATCH 2/6] loader/i386/bsd: Initialize ptr variable in
 grub_bsd_add_meta()
Message-ID: <20220318142123.10b5a370@crass-HP-ZBook-15-G2>
In-Reply-To: <c5c372da-85bf-4401-29ad-a06a36c4a914@molgen.mpg.de>
References: <20220310233600.25910-1-daniel.kiper@oracle.com>
 <20220310233600.25910-3-daniel.kiper@oracle.com>
 <c5c372da-85bf-4401-29ad-a06a36c4a914@molgen.mpg.de>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::82f
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::82f;
 envelope-from=development@efficientek.com; helo=mail-qt1-x82f.google.com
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
X-List-Received-Date: Fri, 18 Mar 2022 19:21:57 -0000

On Fri, 18 Mar 2022 08:57:27 +0100
Paul Menzel <pmenzel@molgen.mpg.de> wrote:

> Dear Daniel,
>=20
>=20
> Am 11.03.22 um 00:35 schrieb Daniel Kiper:
> > Latest GCC may complain in that way:
>=20
> Just for the record, what is the latest GCC for you? 12?

I reported this issue on Debian 11 GCC version 10.2.1[1].

>=20
> >    In file included from ../include/grub/disk.h:31,
> >                     from ../include/grub/file.h:26,
> >                     from ../include/grub/loader.h:23,
> >                     from loader/i386/bsd.c:19:
> >    loader/i386/bsd.c: In function =E2=80=98grub_cmd_openbsd=E2=80=99:
> >    ../include/grub/misc.h:71:10: error: =E2=80=98ptr=E2=80=99 may be us=
ed uninitialized in this function [-Werror=3Dmaybe-uninitialized]
> >       71 |   return grub_memmove (dest, src, n);
> >          |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~
> >    loader/i386/bsd.c:266:9: note: =E2=80=98ptr=E2=80=99 was declared he=
re
> >      266 |   void *ptr;
> >          |         ^~~
> >=20
> > So, let's fix it by assigning NULL to ptr in grub_bsd_add_meta().
> >=20
> > Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
> > ---
> >   grub-core/loader/i386/bsd.c | 2 +-
> >   1 file changed, 1 insertion(+), 1 deletion(-)
> >=20
> > diff --git a/grub-core/loader/i386/bsd.c b/grub-core/loader/i386/bsd.c
> > index 5f3290ce1..346c4f14a 100644
> > --- a/grub-core/loader/i386/bsd.c
> > +++ b/grub-core/loader/i386/bsd.c
> > @@ -263,7 +263,7 @@ grub_err_t
> >   grub_bsd_add_meta (grub_uint32_t type, const void *data, grub_uint32_=
t len)
> >   {
> >     grub_err_t err;
> > -  void *ptr;
> > +  void *ptr =3D NULL;
> >  =20
> >     err =3D grub_bsd_add_meta_ptr (type, &ptr, len);
> >     if (err)
>=20
> It=E2=80=99s a bogus warning though, as `grub_bsd_add_meta_ptr()` return =
an=20
> error when ptr wasn=E2=80=99t initialized yet, right?

Yes, as far as I can tell this is bogus and noted that this seems to be
a GCC issue[1]. I was only able to trigger this when using -O2, which
seems odd to me.

Glenn

[1] https://lists.gnu.org/archive/html/grub-devel/2022-03/msg00073.html

>=20
>=20
> Kind regards,
>=20
> Paul

