Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1j57WF-0001PB-ST
	for mharc-grub-devel@gnu.org; Fri, 21 Feb 2020 07:34:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:49223)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1j57WD-0001Oo-U7
 for grub-devel@gnu.org; Fri, 21 Feb 2020 07:34:58 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1j57WC-0000fO-W2
 for grub-devel@gnu.org; Fri, 21 Feb 2020 07:34:57 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:48776)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1j57WC-0000eR-LR
 for grub-devel@gnu.org; Fri, 21 Feb 2020 07:34:56 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:45020 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1819797AbgBUM2o (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 21 Feb 2020 13:28:44 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 21 Feb 2020 13:28:42 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Paul Dagnelie <pcd@delphix.com>, luizluca@gmail.com,
 Peter Jones <pjones@redhat.com>
Subject: Re: ZFS grubenv write support
Message-ID: <20200221122842.l7ly64zxx5fdc55z@tomti.i.net-space.pl>
References: <CAJ-UWOfEWqU+01erPbZ5OSUrjCY7XqPWtFreRU-jOPToP5erWw@mail.gmail.com>
 <20200117121006.irkljmsrp26wce3z@tomti.i.net-space.pl>
 <f7133144-5c93-3ed0-4c13-cf21d4e76f0e@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <f7133144-5c93-3ed0-4c13-cf21d4e76f0e@redhat.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 84.10.22.86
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
X-List-Received-Date: Fri, 21 Feb 2020 12:34:59 -0000

On Fri, Feb 21, 2020 at 11:14:25AM +0100, Javier Martinez Canillas wrote:
> On 1/17/20 1:10 PM, Daniel Kiper wrote:
> > Hi Paul,
> >
>
> [snip]
>
> >
> > In general I like the idea. Though I would like to have this
> > configurable by user if possible (some FSes may support traditional
> > grubenv and special regions for boot loaders). I would also take into
> > account Luiz's comments. UEFI variables? Seems interesting at first
> > sight. Though it may have some limitations.
> >
>
> Peter wrote support for this and we carry in our downstream patch-set. It
> is very useful for debugging purposes or when doing network booting from
> an EFI machine that has no grubenv file.
>
> The grubenv is stored in a GRUB_ENV-91376aff-cba6-42be-949d-06fde81128e8
> EFI variable, can be loaded with an efi-load-env command and the current
> grubenv exported to an EFI var with the efi-export-env command.
>
> The patches are [0] and [1]. If there's interest for this I can post to
> the list properly.

Yes, please do...

Daniel

