Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jSZIp-0005Mc-W6
	for mharc-grub-devel@gnu.org; Sun, 26 Apr 2020 00:54:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:47418)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <floppym@gentoo.org>) id 1jSZIn-0005MT-0M
 for grub-devel@gnu.org; Sun, 26 Apr 2020 00:54:01 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.90_1)
 (envelope-from <floppym@gentoo.org>) id 1jSZIk-00013u-HS
 for grub-devel@gnu.org; Sun, 26 Apr 2020 00:53:59 -0400
Received: from smtp.gentoo.org ([140.211.166.183]:57888)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <floppym@gentoo.org>)
 id 1jSZIj-0000NC-RW
 for grub-devel@gnu.org; Sun, 26 Apr 2020 00:53:58 -0400
Received: by mail-il1-f169.google.com with SMTP id i16so13594308ils.12
 for <grub-devel@gnu.org>; Sat, 25 Apr 2020 21:53:48 -0700 (PDT)
X-Gm-Message-State: AGi0PuaY/w+9uy/MmsjUw9GCgzvQmfOdnvnTMuyuCawlXPWccVlx/EOj
 idldWfPoXdSW7tM8o/4vK5MNEW8W8ZqBrmxMYgs=
X-Google-Smtp-Source: APiQypIZSL7oJOJdbpqMyM3LbQ8rAjrAZDx7p8j1GUCk/HA56iyolI2MT4XVaZ7VXNEVOZGjD/vLjEB59jc08CpA0is=
X-Received: by 2002:a92:d94b:: with SMTP id l11mr16609425ilq.114.1587876826192; 
 Sat, 25 Apr 2020 21:53:46 -0700 (PDT)
MIME-Version: 1.0
References: <20190730081105.GA19472@yogzotot>
 <c428d464-416c-4d2e-4d57-e7a26f8c69dd@physik.fu-berlin.de>
 <CADxRZqxsMWxdJDecGavZr4p0rNdhDEQ-shW=s0R1SNUUQcODEw@mail.gmail.com>
 <CADxRZqyJms92WAFVdSWR-zBxFy4uC_xFZv0hbASLaZnASrv6RA@mail.gmail.com>
In-Reply-To: <CADxRZqyJms92WAFVdSWR-zBxFy4uC_xFZv0hbASLaZnASrv6RA@mail.gmail.com>
From: Mike Gilbert <floppym@gentoo.org>
Date: Sun, 26 Apr 2020 00:53:35 -0400
X-Gmail-Original-Message-ID: <CAJ0EP43jYrQMS3pnmOr8XbSZQ26S4Nb7g9QhkDXs4dYAPRSF5Q@mail.gmail.com>
Message-ID: <CAJ0EP43jYrQMS3pnmOr8XbSZQ26S4Nb7g9QhkDXs4dYAPRSF5Q@mail.gmail.com>
Subject: Re: [PATCH] Don't run f2fs test on systems with PAGE_SIZE > 4KB
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=140.211.166.183; envelope-from=floppym@gentoo.org;
 helo=smtp.gentoo.org
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/04/26 00:53:48
X-ACL-Warn: Detected OS   = ???
X-Received-From: 140.211.166.183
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
X-List-Received-Date: Sun, 26 Apr 2020 04:54:02 -0000

On Thu, Apr 23, 2020 at 5:10 AM Anatoly Pugachev <matorola@gmail.com> wrote:
>
> On Tue, Jul 30, 2019 at 3:10 PM Anatoly Pugachev <matorola@gmail.com> wrote:
> >
> > On Tue, Jul 30, 2019 at 1:00 PM John Paul Adrian Glaubitz
> > <glaubitz@physik.fu-berlin.de> wrote:
> > > On 7/30/19 10:11 AM, Anatoly Pugachev wrote:
> > > > don't run f2fs test on systems with PAGE_SIZE > 4096 bytes.
> > > > Since f2fs is not supported on this systems (can't mount f2fs filesystem).
> > >
> > > Some spelling fixes and re-phrasing suggestion:
> > >
> > > > Don't run f2fs tests on systems with PAGE_SIZE > 4096 bytes since f2fs
> > > > is not supported on these systems and mounting a f2fs filesystems fails.
> > >
> > > And:
> > >
> > > +PAGE_SIZE=$(getconf PAGE_SIZE)
> > > +F2FS_BLKSIZE=4096
> > > +if [ $PAGE_SIZE > $F2FS_BLKSIZE ]; then

This code does not do what you think it does. It runs the command "[
$PAGE_SIZE" and pipes the output to a file called "4096". The
resulting status will always be 0 (success).

You probably want to use "-gt" in place of ">".

if [ $PAGE_SIZE -gt $F2FS_BLKSIZE ]; then
...

