Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hRfXU-0007Nw-Nn
	for mharc-grub-devel@gnu.org; Fri, 17 May 2019 12:16:56 -0400
Received: from eggs.gnu.org ([209.51.188.92]:33657)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <neil@nmacleod.com>) id 1hRfXN-0007Mb-Oo
	for grub-devel@gnu.org; Fri, 17 May 2019 12:16:55 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <neil@nmacleod.com>) id 1hRfXM-0004M4-Js
	for grub-devel@gnu.org; Fri, 17 May 2019 12:16:49 -0400
Received: from mail-io1-xd43.google.com ([2607:f8b0:4864:20::d43]:40666)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <neil@nmacleod.com>) id 1hRfXM-0004JZ-3g
	for grub-devel@gnu.org; Fri, 17 May 2019 12:16:48 -0400
Received: by mail-io1-xd43.google.com with SMTP id s20so5927557ioj.7
	for <grub-devel@gnu.org>; Fri, 17 May 2019 09:16:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=nmacleod-com.20150623.gappssmtp.com; s=20150623;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=IsnTYJ3E2eo9kJpt9MhSX/JrS4toPWNzZtrJ2g7g+KE=;
	b=AyxKZZ2l5y9mA2AgdIXmmUwsUQJNqapBZLVL+UGPH86a5617RHR4x9xugVf5N1J0m3
	qhXExyc3SkqmQTBlbHwQpxm8V8lbZ0EQDrKWHekEiq1jLTxspq4UN5/VjnxSilhQX9/L
	eXb/ESXJFxNgr1FT7A5k7DfizBH4W8dU+bUSiffzrahRbuoehaJuGdOYEob9Z8KzxGHg
	MuCN17K+J7/6kVmUMikSXD7SJu0EhIAhQ6GSxaFpD+iaHkaAgWB3vo5eF0y79DW7PrUJ
	PRzLTgo3sFRU05q2ymzu+gBl8bgEcX3JJzMjblj5Shw4py9FbkNZJYUE3ZZ2I+PK4vjc
	5ICQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=IsnTYJ3E2eo9kJpt9MhSX/JrS4toPWNzZtrJ2g7g+KE=;
	b=Oo06Ddn+CeHqJ2sQ5gV+XNTaE1X2SDAhSy9vPDh3SMLn/6u980jgXtWVNUflqI7Tzz
	ZrAG7dapsx89VWp1SX+i46lclBXWfEx5835e9T3lZfewqWMXYbR4jjcZkqtudszurfKq
	hkdG2gKXxqZRrGGIxNsTVfzsxYmKRidUPS9oMSMmw+Lj5XE6a7CxV/VLz+u0CZTrVwcs
	3+woUfKvgIqzaorwcmyGdNHZA1gpErnBOA82SO41SyD6Tw/IXfgeWwYq3CtxoLIdX9Ub
	jOpqwHTanyJm4eButfjm+2vHUtF91ySbyZk5o7XNAvGqeU7Q1UfXClA92WeHOhWQZjfb
	xDAg==
X-Gm-Message-State: APjAAAUWgQPst8gr+dRBTt6BgKY2ZImmzE3gqiqEVRDwxm6uvl9otCVo
	T2NNy87bascznQnE+lg/B8RwMQOiDYF0OQqvnYL5pwT1n28=
X-Google-Smtp-Source: APXvYqxmVLqvnJ8A86jeRMmLrERyv6QF1RW6fT5ULvSEGy1s26VjfrMPdEpGs6zBw3Bzq8OZMzs1SKowPCYq7x69V/Q=
X-Received: by 2002:a6b:b408:: with SMTP id d8mr9163030iof.12.1558109806485;
	Fri, 17 May 2019 09:16:46 -0700 (PDT)
MIME-Version: 1.0
References: <20190517090019.8357-1-mchang@suse.com>
	<20190517122632.7u5ee25qlcycdxoz@tomti.i.net-space.pl>
In-Reply-To: <20190517122632.7u5ee25qlcycdxoz@tomti.i.net-space.pl>
From: Neil MacLeod <neil@nmacleod.com>
Date: Fri, 17 May 2019 17:16:34 +0100
Message-ID: <CAFbqK8nsPKn9M6dRND8JDnPGj3WXwx+NdZDzWAf0HRFuyzzmKw@mail.gmail.com>
Subject: Re: [PATCH] f2fs: Fix gcc9 error -Werror=maybe-uninitialized
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Michael Chang <mchang@suse.com>,
	The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4864:20::d43
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 17 May 2019 16:16:55 -0000

Hi Daniel & Michael

I've tested the new patch (in place of my attempt) and grub is
building successfully so it looks good here!

Many thanks!
Neil

On Fri, 17 May 2019 at 13:26, Daniel Kiper <dkiper@net-space.pl> wrote:
>
> CC-ing neil@nmacleod.com
>
> Michael, thank you for posting the patch.
>
> Neil, does it solve your problem?
>
> Daniel
>
> On Fri, May 17, 2019 at 05:00:19PM +0800, Michael Chang wrote:
> > The function grub_get_node_path could return uninitialized offset with
> > level == 0 if the block is greater than direct_index + 2*direct_blks +
> > 2*indirect_blks + dindirect_blks. The uninitialized offset is then used
> > by function grub_f2fs_get_block because level == 0 is valid and
> > meaningful return to be processed.
> >
> > The fix is to set level = -1 as return value by grub_get_node_path to
> > signify an error that the input block cannot be handled. Any caller
> > should therefore check level is negative or not before processing the
> > output.
> >
> > Reported-by: Neil MacLeod <neil@nmacleod.com>
> > Signed-off-by: Michael Chang <mchang@suse.com>
> > ---
> >  grub-core/fs/f2fs.c | 7 ++++++-
> >  1 file changed, 6 insertions(+), 1 deletion(-)
> >
> > diff --git a/grub-core/fs/f2fs.c b/grub-core/fs/f2fs.c
> > index 644653dbe..bb28b291b 100644
> > --- a/grub-core/fs/f2fs.c
> > +++ b/grub-core/fs/f2fs.c
> > @@ -702,7 +702,7 @@ grub_get_node_path (struct grub_f2fs_inode *inode, grub_uint32_t block,
> >    grub_uint32_t dindirect_blks = indirect_blks * NIDS_PER_BLOCK;
> >    grub_uint32_t direct_index = DEF_ADDRS_PER_INODE;
> >    int n = 0;
> > -  int level = 0;
> > +  int level = -1;
> >
> >    if (inode->i_inline & F2FS_INLINE_XATTR)
> >      direct_index -= F2FS_INLINE_XATTR_ADDRS;
> > @@ -712,6 +712,7 @@ grub_get_node_path (struct grub_f2fs_inode *inode, grub_uint32_t block,
> >    if (block < direct_index)
> >      {
> >        offset[n] = block;
> > +      level = 0;
> >        goto got;
> >      }
> >
> > @@ -860,6 +861,10 @@ grub_f2fs_get_block (grub_fshelp_node_t node, grub_disk_addr_t block_ofs)
> >    int level, i;
> >
> >    level = grub_get_node_path (inode, block_ofs, offset, noffset);
> > +
> > +  if (level < 0)
> > +    return -1;
> > +
> >    if (level == 0)
> >      return grub_le_to_cpu32 (inode->i_addr[offset[0]]);
> >
> > --
> > 2.16.4

