Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nSmwu-0007kV-Ra
	for mharc-grub-devel@gnu.org; Fri, 11 Mar 2022 16:37:24 -0500
Received: from eggs.gnu.org ([209.51.188.92]:49086)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nSmwt-0007kM-FR
 for grub-devel@gnu.org; Fri, 11 Mar 2022 16:37:23 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:52623)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nSmwq-0001Up-GR
 for grub-devel@gnu.org; Fri, 11 Mar 2022 16:37:23 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:54250 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2125237AbiCKVhO (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 11 Mar 2022 22:37:14 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 11 Mar 2022 22:37:08 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org, rharwood@redhat.com
Subject: Re: [PATCH 3/6] commands/i386/pc/sendkey: Fix "writing 1 byte into a
 region of size 0" build error
Message-ID: <20220311213708.4x7s3fwwjgi6yihg@tomti.i.net-space.pl>
References: <20220310233600.25910-1-daniel.kiper@oracle.com>
 <20220310233600.25910-4-daniel.kiper@oracle.com>
 <20220311110916.7c3e123b@crass-HP-ZBook-15-G2>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20220311110916.7c3e123b@crass-HP-ZBook-15-G2>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Fri, 11 Mar 2022 21:37:23 -0000

On Fri, Mar 11, 2022 at 11:09:16AM -0600, Glenn Washburn wrote:
> On Fri, 11 Mar 2022 00:35:57 +0100
> Daniel Kiper <daniel.kiper@oracle.com> wrote:
>
> > Latest GCC may complain in that way:
> >
> >   commands/i386/pc/sendkey.c: In function ‘grub_sendkey_postboot’:
> >   commands/i386/pc/sendkey.c:223:21: error: writing 1 byte into a region of size 0 [-Werror=stringop-overflow=]
> >     223 |   *((char *) 0x41a) = 0x1e;
> >         |   ~~~~~~~~~~~~~~~~~~^~~~~~
>
> I'm curious why I'm not seeing this. It looks like the target was
> i386-pc, correct? I'm guessing this is on GCC11. What compiler are you

Debian GNU/Linux bookworm/sid
gcc version 11.2.0 (Debian 11.2.0-16)

> using? Any extra CFLAGS? Anything else I might need to reproduce?

IIRC e.g. ./configure --target=i386 --with-platform=pc

Daniel

