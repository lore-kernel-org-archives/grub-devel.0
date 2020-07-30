Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1k1FtD-0007Zb-0d
	for mharc-grub-devel@gnu.org; Thu, 30 Jul 2020 17:14:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:55010)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <floppym@gentoo.org>)
 id 1k1FtC-0007YW-0F
 for grub-devel@gnu.org; Thu, 30 Jul 2020 17:14:58 -0400
Received: from smtp.gentoo.org ([2001:470:ea4a:1:5054:ff:fec7:86e4]:57957)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <floppym@gentoo.org>)
 id 1k1Ft8-0002Lu-0r
 for grub-devel@gnu.org; Thu, 30 Jul 2020 17:14:57 -0400
Received: by mail-io1-f45.google.com with SMTP id l17so29709249iok.7
 for <grub-devel@gnu.org>; Thu, 30 Jul 2020 14:14:42 -0700 (PDT)
X-Gm-Message-State: AOAM533Qhp6tI/aTjtYx8of2QhP8O+lrE9gg6BkSn4WRJwlNPz/EESRZ
 dkBE70HUvcW1/lxChDMEIj3pYKSiWeI8I6AFwwc=
X-Google-Smtp-Source: ABdhPJztNF7Ej+jNwlgkO2AqfnWfpeBBeoHcYfz/ySiD8I+IVD77Q9kMMKaGQNtCCnu3T0ftZbEdQxmIFQ+R2d/2zzs=
X-Received: by 2002:a02:3843:: with SMTP id v3mr1160855jae.23.1596143681003;
 Thu, 30 Jul 2020 14:14:41 -0700 (PDT)
MIME-Version: 1.0
References: <cover.1596056714.git.development@efficientek.com>
 <f38d3f6d3d8f0f826296898f50bb1533a7f397b2.1596056714.git.development@efficientek.com>
 <CAEvUa7ka4dpfL7ALVf8wS3=czZ+1y+3HUScn5KoLXiYFWujhRQ@mail.gmail.com>
In-Reply-To: <CAEvUa7ka4dpfL7ALVf8wS3=czZ+1y+3HUScn5KoLXiYFWujhRQ@mail.gmail.com>
From: Mike Gilbert <floppym@gentoo.org>
Date: Thu, 30 Jul 2020 17:14:29 -0400
X-Gmail-Original-Message-ID: <CAJ0EP42ZvNJndCSKhoq5enDjmgX3oWQaRHgXOWPX+df=akTWKQ@mail.gmail.com>
Message-ID: <CAJ0EP42ZvNJndCSKhoq5enDjmgX3oWQaRHgXOWPX+df=akTWKQ@mail.gmail.com>
Subject: Re: [PATCH 01/17] configure: Add Ubuntu dejavu font path.
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Glenn Washburn <development@efficientek.com>,
 Daniel Kiper <daniel.kiper@oracle.com>, Patrick Steinhardt <ps@pks.im>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2001:470:ea4a:1:5054:ff:fec7:86e4;
 envelope-from=floppym@gentoo.org; helo=smtp.gentoo.org
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/07/30 17:14:43
X-ACL-Warn: Detected OS   = ???
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001,
 URIBL_BLOCKED=0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Thu, 30 Jul 2020 21:14:58 -0000

On Wed, Jul 29, 2020 at 6:08 PM David Michael <fedora.dm0@gmail.com> wrote:
>
> On Wed, Jul 29, 2020 at 5:52 PM <development@efficientek.com> wrote:
> > From: Glenn Washburn <development@efficientek.com>
> >
> > Signed-off-by: Glenn Washburn <development@efficientek.com>
> > ---
> >  configure.ac | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/configure.ac b/configure.ac
> > index 7c10a4db7..c6b0ef499 100644
> > --- a/configure.ac
> > +++ b/configure.ac
> > @@ -1678,7 +1678,7 @@ fi
> >
> >  if test x"$starfield_excuse" = x; then
> >     for ext in pcf pcf.gz bdf bdf.gz ttf ttf.gz; do
> > -     for dir in . /usr/src /usr/share/fonts/X11/misc /usr/share/fonts/truetype/ttf-dejavu /usr/share/fonts/dejavu /usr/share/fonts/truetype; do
> > +     for dir in . /usr/src /usr/share/fonts/X11/misc /usr/share/fonts/truetype/ttf-dejavu /usr/share/fonts/dejavu /usr/share/fonts/truetype /usr/share/fonts/truetype/dejavu; do
>
> I noticed that the font file isn't found on Fedora 32 anymore either.
> This path needs to be added for that to work:
> /usr/share/fonts/dejavu-sans-fonts
>
> Maybe it could take a configure argument or environment variable to
> handle all the different installation locations so the list doesn't
> need to keep growing?

A workaround is to copy/symlink the font file into the build
directory, where it will get picked up by the first item in the list
(".").

Also, Gentoo ebuild fetches a private copy of the fonts to avoid
adding a build dependency.

