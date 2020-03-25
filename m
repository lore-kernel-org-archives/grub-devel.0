Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jHBUI-0005zv-Sz
	for mharc-grub-devel@gnu.org; Wed, 25 Mar 2020 15:14:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:52593)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <paul.dagnelie@delphix.com>) id 1jHBUE-0005vZ-A1
 for grub-devel@gnu.org; Wed, 25 Mar 2020 15:14:48 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <paul.dagnelie@delphix.com>) id 1jHBUC-0006P0-GB
 for grub-devel@gnu.org; Wed, 25 Mar 2020 15:14:45 -0400
Received: from mail-qt1-x843.google.com ([2607:f8b0:4864:20::843]:46656)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <paul.dagnelie@delphix.com>)
 id 1jHBUC-0006OF-6s
 for grub-devel@gnu.org; Wed, 25 Mar 2020 15:14:44 -0400
Received: by mail-qt1-x843.google.com with SMTP id g7so3165098qtj.13
 for <grub-devel@gnu.org>; Wed, 25 Mar 2020 12:14:43 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=delphix.com; s=google;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc; bh=oGTAXFsOvrpNlH8ILDmz//KDfA2LjJ5rD+AGLEsHBcM=;
 b=cFB3+cG+9xYpeQIXK41mR0RgrQ9xYRghSpQrBE6L/PpK1Hk4NCjQlIBTpngf717vVy
 iPUGVs6AS/wHGoY4vJ7RogUeczrlhspvZPCAU5MUvLI2QqqtlAY4EStsN/MOXDbUpajE
 EdmXTzoWc51mTbRuDRJpjEdJtQOllbWA2wsn8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=oGTAXFsOvrpNlH8ILDmz//KDfA2LjJ5rD+AGLEsHBcM=;
 b=ZlNK6DEdCT9xqoj8p0sHczhpAkXz1wUUtLq7prvc7LsPWiq5tct65pFCedIbrZZMoh
 t4BCw+h15RSCzgPjLVAQ6mVzlrfcEiXaAFQyPS0Adrp4/dCvvyQWt9FTy5sxffZtazgW
 cC1u+bdctytsQZ7JtMlNgNV6MMCE5a24OBAqetgJ15AjGvbMKCoLyFv2qxi4gkXuQNE+
 nJcYqHJB7huGxg29SMOJSUgiRCBu5sM2l33W1ghx0UDGrAslgRF9vnn282YF4xdg5ztq
 5LL2FRnxFhGgHWwRmL5JBk3RexX+NVQPZEdUQ5dNOSIeejK2v6hpauVwBDXQlS8nM4hc
 4PWg==
X-Gm-Message-State: ANhLgQ0ltLxmkA+RTKzOmJiZUfOQZ3AhMXQ6PFct8W/El7V03KVPtMKN
 oEwff/bOvNNZIJZ2OOHu7QTwTyYAmblwt2Wns4k2Qg==
X-Google-Smtp-Source: ADFU+vshIcy0uQWhDWvIwxqvlJVIvUYEdW4sHLZNU3uVdVrw+UT1+mYu2HZUC4BK8XAmc3d/a6SPxupWrVY8Dv+swM8=
X-Received: by 2002:aed:3ecd:: with SMTP id o13mr4608017qtf.88.1585163683103; 
 Wed, 25 Mar 2020 12:14:43 -0700 (PDT)
MIME-Version: 1.0
References: <20200311173715.22274-1-pcd@delphix.com>
 <20200325170632.lkj3p6t4sv7kabuw@tomti.i.net-space.pl>
In-Reply-To: <20200325170632.lkj3p6t4sv7kabuw@tomti.i.net-space.pl>
From: Paul Dagnelie <pcd@delphix.com>
Date: Wed, 25 Mar 2020 12:14:16 -0700
Message-ID: <CAJ-UWOdwzmPSM1wA4tV3mC0zX=htYWcMxhecV8qn3PXenYfZDg@mail.gmail.com>
Subject: Re: [PATCH 0/7] ZFS/other CoW FS save_env support
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, Matthew Ahrens <mahrens@delphix.com>, 
 Brian Behlendorf <behlendorf1@llnl.gov>,
 George Wilson <george.wilson@delphix.com>, 
 Sebastien Roy <sebastien.roy@delphix.com>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2607:f8b0:4864:20::843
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
X-List-Received-Date: Wed, 25 Mar 2020 19:14:48 -0000

Not a problem, I suspected as much. We don't have any strong need to
get this work integrated ASAP, since we are going to have to build a
custom version of GRUB for internal use until this makes its way into
a release that lands in an Ubuntu LTS. We just want to make sure that
we get some good reviews on the changes from people with experience in
the codebase, and that one day we will be able to stop maintaining our
fork.

On Wed, Mar 25, 2020 at 10:06 AM Daniel Kiper <dkiper@net-space.pl> wrote:
>
> Hi Paul,
>
> On Wed, Mar 11, 2020 at 10:37:08AM -0700, Paul Dagnelie wrote:
> > Hey all, I previously discussed my concept for this patch in my email
> > https://lists.gnu.org/archive/html/grub-devel/2020-01/msg00004.html .
> > I'm pleased to announce that I've gotten it into a working state and
> > it is ready to review.  There are a number of changes here, which I
> > will break down below.
> >
> > First, the concept of "special files" is introduced into grub. These
> > are files that are manipulated using different functions from the
> > remainder of the filesystem. A filesystem advertises its support for
> > these files by filling in new entries in the grub_fs struct.
> >
> > Second, the loadenv command was modified to use the special file
> > functions of the root filesystem if they are detected. If that
> > happens, these functions are used to open, read, and write to the
> > loadenv file instead of the normal grub file functions.  A variable
> > was also added that allows the user to force a file to be used instead
> > of the special files, or vice versa.
> >
> > Third, the grub-editenv command was modified to teach it to probe the
> > root filesystem and then check in an array of structures that contain
> > functions that will read and modify the filesystem's special file in
> > userland. These functions are very similar to normal read and write
> > functions, and so don't result in a very different code flow.
> >
> > Finally, the GRUB ZFS logic was modified to have new special_file
> > functions. These functions manipulate the pad2 area of the ZFS label,
> > which was previously unused. It now stores a version number, the raw
> > contents of the grubenv file, and an embedded checksum for integrity
> > purposes. GRUB was taught to read and verify these areas, and also to
> > modify them, computing the embeddded checksum appropriately.  In
> > addition, if GRUB is build with libzfs support, an entry is added to
> > the grub-editenv table that points GRUB to the appropriate libzfs
> > functions, and init and fini functions are built into grub-editenv
> > itself.
> >
> > Future work:
> > * In the ZFS code could store a packed nvlist instead of a raw file,
> > but this would involve further changes to the grub environment file
> > code and was deferred for when it would be more useful and important.
> > * For the special files code, there is only one special file allowed
> > per filesystem, but a specification interface (using either an enum or
> > a set of names) could be added in the future.
> > * Other filesystem support was not built into this change, but
> > extensibility was a primary goal, so adding support for btrfs or other
> > filesystems should be relatively straightforward.
> > * I did not implement the proposed UEFI variable support, but I did
> > develop this with that future in mind, so adding it should be a
> > relatively simple extension of these changes.
> >
> > This patchset has been tested on systems with and without ZFS as the boot
> > filesystem, and built with and without ZFS libraries installed. It
> > worked in each case I tried, including with manual corruption applied
> > to the ZFS labels to force GRUB to read from the other label.  This
> > was tested in conjunction with
> > https://github.com/zfsonlinux/zfs/pull/10009 , the ZoL patch that
> > enables ZFS to read from and write to the padding areas we reserved
> > for the data.
>
> First of all I would like to thank you for doing this work. This is very
> interesting feature. I went quickly through the code and it looks quite
> nice. However, I realized that it touches a lot of critical places in the
> GRUB code. ...and we are in freeze right now. So, at this point I think
> it is dangerous to merge that code. Simply we can make a lot of fallout
> which we may not be able to catch and clear before the release. Hence,
> I would like to suggest to defer this work until the release. Sorry about
> that but I do not want to risk GRUB code breakage at this point. I hope
> this is not a problem for you.
>
> Daniel



-- 
Paul Dagnelie

