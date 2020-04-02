Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jK7wV-0005mv-6I
	for mharc-grub-devel@gnu.org; Thu, 02 Apr 2020 18:04:07 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:60390)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <floppym@gentoo.org>) id 1jK7wS-0005jp-Vc
 for grub-devel@gnu.org; Thu, 02 Apr 2020 18:04:05 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <floppym@gentoo.org>) id 1jK7wQ-0005b8-A8
 for grub-devel@gnu.org; Thu, 02 Apr 2020 18:04:03 -0400
Received: from dev.gentoo.org ([2001:470:ea4a:1:5054:ff:fec7:86e4]:33869
 helo=smtp.gentoo.org)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <floppym@gentoo.org>) id 1jK7wQ-0005XP-51
 for grub-devel@gnu.org; Thu, 02 Apr 2020 18:04:02 -0400
Received: from mail-il1-f173.google.com (mail-il1-f173.google.com
 [209.85.166.173])
 (using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
 (No client certificate requested) (Authenticated sender: floppym)
 by smtp.gentoo.org (Postfix) with ESMTPSA id 4D52434EF43
 for <grub-devel@gnu.org>; Thu,  2 Apr 2020 22:03:59 +0000 (UTC)
Received: by mail-il1-f173.google.com with SMTP id n13so5276858ilm.5
 for <grub-devel@gnu.org>; Thu, 02 Apr 2020 15:03:59 -0700 (PDT)
X-Gm-Message-State: AGi0PuYPzZ4IED2WhZrSsN/HLu2K8s/MZmHN5iA0XxhQqDJYkho4/DTE
 7MwkpBMIlTaRG9AwEkVA1OmNr0lMySuc13kqPVI=
X-Google-Smtp-Source: APiQypIEPs96ozxotnd/rxsaUdQQGbwurdnay7hxZhatKjyvxhkibTViwSH0aslTNcf9YIk+cOKfsK+lDNumEKGe+MM=
X-Received: by 2002:a92:9149:: with SMTP id t70mr5922377ild.114.1585865037377; 
 Thu, 02 Apr 2020 15:03:57 -0700 (PDT)
MIME-Version: 1.0
References: <20200402150750.6665-1-daniel.kiper@oracle.com>
 <20200402150750.6665-2-daniel.kiper@oracle.com> <20200402162833.GQ7468@vanye>
 <20200402170821.zxs3cl43g6tsxcy2@tomti.i.net-space.pl>
 <20200402173835.GR7468@vanye>
In-Reply-To: <20200402173835.GR7468@vanye>
From: Mike Gilbert <floppym@gentoo.org>
Date: Thu, 2 Apr 2020 18:03:46 -0400
X-Gmail-Original-Message-ID: <CAJ0EP415b8+5T-_zYKraqiihbZD5mfMdgBPdZjzr2VrXGorQVQ@mail.gmail.com>
Message-ID: <CAJ0EP415b8+5T-_zYKraqiihbZD5mfMdgBPdZjzr2VrXGorQVQ@mail.gmail.com>
Subject: Re: [PATCH 1/3] configure: Enforce gnu99 C language standard
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>, javierm@redhat.com, olaf@aepfle.de,
 phcoder@gmail.com, pjones@redhat.com
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2001:470:ea4a:1:5054:ff:fec7:86e4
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
X-List-Received-Date: Thu, 02 Apr 2020 22:04:06 -0000

On Thu, Apr 2, 2020 at 1:38 PM Leif Lindholm <leif@nuviainc.com> wrote:
>
> On Thu, Apr 02, 2020 at 19:08:21 +0200, Daniel Kiper wrote:
> > > > -# Optimization flag.  Allow user to override.
> > > > +if test "x$BUILD_CFLAGS" = x; then
> > > > +  BUILD_CFLAGS='-std=gnu99'
> > > > +fi
> > > > +
> > > > +if test "x$HOST_CFLAGS" = x; then
> > > > +  HOST_CFLAGS='-std=gnu99'
> > > > +fi
> > > > +
> > > >  if test "x$TARGET_CFLAGS" = x; then
> > > > -  TARGET_CFLAGS="$TARGET_CFLAGS -Os"
> > > > +  TARGET_CFLAGS='-Os -std=gnu99'
> > > >  fi
> > >
> > > Do these not add -std=gnu99 only if *_CFLAGS are not specified?
> >
> > Exactly...
> >
> > > Would we not want to override these always?
> > >
> > > For example, Debian/Ubuntu override HOST_CFLAGS when building grub.
> >
> > I was not sure about it. So, after some thinking I decided to give
> > a user a chance to override C language type using *_CFLAGS. However,
> > I am not so strongly tied to that. If you think we should add
> > "-std=gnu99" unconditionally I am OK with that.
>
> I think we should. As long as we permit overriding *_CFLAGS, and put
> the user-provided flags last, that would still permit someone to
> override the --std option witn an alternative one. (Works just like
> the -O flags.)

Agreed.

