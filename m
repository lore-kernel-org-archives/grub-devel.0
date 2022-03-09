Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nS2V2-0000xD-3N
	for mharc-grub-devel@gnu.org; Wed, 09 Mar 2022 15:01:32 -0500
Received: from eggs.gnu.org ([209.51.188.92]:56808)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nS2Uz-0000u5-UX
 for grub-devel@gnu.org; Wed, 09 Mar 2022 15:01:30 -0500
Received: from [2607:f8b0:4864:20::72b] (port=39629
 helo=mail-qk1-x72b.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nS2Ux-00045t-Qr
 for grub-devel@gnu.org; Wed, 09 Mar 2022 15:01:29 -0500
Received: by mail-qk1-x72b.google.com with SMTP id b67so2707169qkc.6
 for <grub-devel@gnu.org>; Wed, 09 Mar 2022 12:01:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=+6yCFltH1qNAFqb47DYyoadbcahllUbreR2/S3CyZQY=;
 b=nLodkG46lFUnvI9sAqanGpiS5fDUCO2XI5DQNQbUoF7Btw7ycRkRlfwaQKq42kHWpr
 ETjp+dHzagMqSJd8a0X/2SKhep6gLcEePnuADYFh9yEX9gTl0wXBAogKJALuCg/YsXll
 ezAZT/vt+gDijfqzf3MwHXHDpc3sEH3f/owk4WDzKL+uiXk9nT5TnHtt9l0p42ejeKwV
 fVurNebFuSlWmLT1tlr3fmyDzXEPsEi63C3cqwddXc5pWmFwvNHJQ23vSem0bXelnpTY
 a2wRFvb0KbIqbmnE9AbpGB5SAKmGfBY4+jyqeDta0K7hOdlRpha+r8ExD1ieHnS6q3hE
 RgLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=+6yCFltH1qNAFqb47DYyoadbcahllUbreR2/S3CyZQY=;
 b=2Srsh3YhLd6EPDAbWBwJdVqPK8H97DXFH1XM1RkMz94Ku8xUoX+LbpvGi7hK2nVTQJ
 8rNqA0LrHJOSplOimALCkLPlDkweh7tGd5w+GxmQnn/f5veH+VIJarqkAPO91NxmLQt8
 oFA2ugw/PzStRW4OKY8YnZWUAeNUGuldMRog68sMce1lBxyrJ73Cduq1rh4nHufEmGEk
 J2EDZgZIgfLzkNuj6ChO0wYWZuhrm10Y0eQU464frAUD/1HIRFeveF28VGIEwCaGQzFJ
 XTGPqesRprUG97HYYqomTyqH4ruyeaa3a71yXqnnC0/42KRcf6eMXWgofMMtlDGNiRYd
 TWjQ==
X-Gm-Message-State: AOAM533VXZKKd1/nDSGveUsxtKsI+6WVdxTY/9fzX85ly1rhhetMM6Ku
 9gZM7iCh2pTfIOE7IdnavOlu/g==
X-Google-Smtp-Source: ABdhPJwAjXg55rxY5kX+djkm/rl8PbmtM2kyWclUkYSAVlKE61qIC/rfLzDqwzfEf/TANeWH3qruhA==
X-Received: by 2002:ae9:e607:0:b0:67b:1209:afbb with SMTP id
 z7-20020ae9e607000000b0067b1209afbbmr922671qkf.584.1646856086660; 
 Wed, 09 Mar 2022 12:01:26 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 (garza.riseup.net. [198.252.153.109])
 by smtp.gmail.com with ESMTPSA id
 n131-20020a372789000000b0067bce1ac001sm1401875qkn.71.2022.03.09.12.01.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Mar 2022 12:01:26 -0800 (PST)
Date: Wed, 9 Mar 2022 14:01:16 -0600
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Robbie Harwood <rharwood@redhat.com>, The development of GNU GRUB
 <grub-devel@gnu.org>
Subject: Re: [PATCH v8 0/6] Update gnulib version and drop most gnulib patches
Message-ID: <20220309140116.038fdc25@crass-HP-ZBook-15-G2>
In-Reply-To: <20220309154243.kturh2kjtadds3p3@tomti.i.net-space.pl>
References: <20220302190829.195337-1-rharwood@redhat.com>
 <20220304180110.3b29b70d@crass-HP-ZBook-15-G2>
 <20220307021549.5ee6fa68@crass-HP-ZBook-15-G2>
 <20220309154243.kturh2kjtadds3p3@tomti.i.net-space.pl>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::72b
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::72b;
 envelope-from=development@efficientek.com; helo=mail-qk1-x72b.google.com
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
X-List-Received-Date: Wed, 09 Mar 2022 20:01:30 -0000

On Wed, 9 Mar 2022 16:42:43 +0100
Daniel Kiper <dkiper@net-space.pl> wrote:

> On Mon, Mar 07, 2022 at 02:15:49AM -0600, Glenn Washburn wrote:
> > On Fri, 4 Mar 2022 18:01:10 -0600
> > Glenn Washburn <development@efficientek.com> wrote:
> >
> > > On Wed,  2 Mar 2022 14:08:23 -0500
> > > Robbie Harwood <rharwood@redhat.com> wrote:
> > >
> > > > Changes this version:
> > > >
> > > > - Reorder last two commits so that warning fixes come after the cha=
nge that
> > > >   introduces them.
> > > > - Fix comment formatting to comply with grub2 style.
> > >
> > > Either I missed it before or something changed. But I'm getting this
> > > build error now for x86_64-efi, and I'm not getting it without this p=
atch
> > > series.
> > >
> > > In file included from /root/grub-tests.update-gnulib/grub/include/gru=
b/disk.h:31
> > > ,
> > >                  from /root/grub-tests.update-gnulib/grub/include/gru=
b/file.h:26
> > > ,
> > >                  from /root/grub-tests.update-gnulib/grub/include/gru=
b/loader.h:
> > > 23,
> > >                  from /root/grub-tests.update-gnulib/grub/grub-core/l=
oader/i386/
> > > bsd.c:19:
> > > /root/grub-tests.update-gnulib/grub/grub-core/loader/i386/bsd.c: In f=
unction =E2=80=98gr
> > > ub_freebsd_add_meta_module=E2=80=99:
> > > /root/grub-tests.update-gnulib/grub/include/grub/misc.h:71:10: error:=
 =E2=80=98ptr=E2=80=99 may be used uninitialized in this function [-Werror=
=3Dmaybe-uninitialized]
> > >    71 |   return grub_memmove (dest, src, n);
> > >       |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~
> > > /root/grub-tests.update-gnulib/grub/grub-core/loader/i386/bsd.c:266:9=
: note: =E2=80=98ptr=E2=80=99 was declared here
> > >   266 |   void *ptr;
> > >       |         ^~~
> > >
> > > Reviewing the code it doesn't look like ptr can actually be used
> > > uninitialized, so it seems like GCC 10.1.0 isn't smart enough to figu=
re
> > > that out. Initializing to NULL fixes the build issue.
> >
> > For completeness, I just realized that I wasn't using the compiler I
> > thought I was using. Turns out this issue is with x86_64 Debian 11's
> > GCC, which is 10.2.1. I don't think this is relevant to the issue, but
> > may help in reproducing if needed.
> >
> > After some more testing, I've narrowed it down to passing -O2 to gcc,
> > without which the series builds fine.
>=20
> Thanks for the report. I am just running build tests for all architectures
> and platforms with GCC 10/11. I have spotted and fixed 2 additional probl=
ems.
> I hope I will post fixes for all of them tomorrow.

They are not, build errors, are they? If so, I'm curious what targets
they are for and why I'm not seeing them either.

Glenn

>=20
> Robbie and I discovered another gnulib build issue for Windows platforms.
> I prepared a patch and will share it with Robbie to send it in updated
> gnulib v9 patchset.
>=20
> Daniel

