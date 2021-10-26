Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mfNM2-0004kC-4u
	for mharc-grub-devel@gnu.org; Tue, 26 Oct 2021 10:23:09 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:50812)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mfNM0-0004ez-JM
 for grub-devel@gnu.org; Tue, 26 Oct 2021 10:23:04 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:52382)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mfNLu-00013B-Dh
 for grub-devel@gnu.org; Tue, 26 Oct 2021 10:23:04 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:41196 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2094985AbhJZOWq (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 26 Oct 2021 16:22:46 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 26 Oct 2021 16:22:44 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Chris Murphy <lists@colorremedies.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 behlendorf1@llnl.gov, chris.coulson@canonical.com,
 george.wilson@delphix.com, Javier Martinez Canillas <javierm@redhat.com>,
 konrad.wilk@oracle.com, Luiz Angelo Daros de Luca <luizluca@gmail.com>,
 mahrens@delphix.com, Michael Chang <mchang@suse.com>,
 pcd@delphix.com, Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 Peter Jones <pjones@redhat.com>, sebastien.roy@delphix.com,
 Toomas Soome <tsoome@me.com>, xnox@ubuntu.com
Subject: Re: RFC: A partition for grubenv, etc.
Message-ID: <20211026142244.wdlmuo365utlfakk@tomti.i.net-space.pl>
References: <CAJCQCtRkJ+LJB2CMg=meqn4jsV08wWPwf26DtBFAvOFcGYfH5A@mail.gmail.com>
 <20210526091621.GB3985@mercury>
 <CAJCQCtS5yOvX3b232efi2OnmR7Ss4Sz5tjptnCnf=k-0d8pOTw@mail.gmail.com>
 <20210527085942.GA8422@mercury>
 <CAJCQCtSRspHMcw0CG06F3VL5uheJr7rC+3=h4B5wk5AW=9KVLw@mail.gmail.com>
 <20210728122334.zl5obnjymlq626zy@tomti.i.net-space.pl>
 <CAJCQCtTJ3RxZStJyX7+j+255OU3U8q=xM1J6qpQ6YVpVJ6=-Fw@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAJCQCtTJ3RxZStJyX7+j+255OU3U8q=xM1J6qpQ6YVpVJ6=-Fw@mail.gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 26 Oct 2021 14:23:04 -0000

On Thu, Sep 23, 2021 at 08:59:14PM -0600, Chris Murphy wrote:
> On Wed, Jul 28, 2021 at 6:23 AM Daniel Kiper <dkiper@net-space.pl> wrote:
> >
> > At this point I am not fully convinced the /boot/grub should be on
> > a separate filesystem. Though after going through this thread it seems
> > to me we should add full write support to the GRUB for a simple file
> > system. The FAT looks like a good candidate. Does not it? This way we
> > will be able to support writable grubenv without any limitations and have
> > flexibility to add other writable files without bigger hassle if needed.
>
> On UEFI, the firmware's FAT driver should be write capable, but I
> don't know if GRUB can make use of it directly rather than using
> GRUB's own FAT driver?

IIRC it uses own driver. I am not sure at this point we can piggyback
on the UEFI FAT driver. If not we have to be sure both drivers,
the GRUB and UEFI ones, do not conflict with each other in some ways.

> On non-UEFI systems, we still need GRUB to have its own read-write
> capable driver. I think parity between BIOS and UEFI is important, but
> I'd also say if there's a faster/easier/more maintainable path with
> some other file system for other bootloaders, that'd be even more
> preferred. I don't know of such a file system. But UDF is in the same
> ballpark, long since supported in the kernel, supports optical,
> removable, hard drive use cases.

We can consider UDF too. Though FAT is much more common and I think we
should take it into account.

> > Additionally, it is worth mentioning the [1] work which adds a save_env
> > redirection layer. It allows us to choose target for grubenv. However,
> > if we want make it more generic then we could redirect any writes to any
> > target which can be potentially useful.
>
> Btrfs has two fairly large areas for exclusive bootloader usage,
> ~64KiB from partition start to the superblock. And ~1-2 MiB after the
> first superblock and before the first block group. But no other file
> system I'm aware of has such a large reservation for the bootloader.
> XFS has none. ext4 might have 512 bytes. I think it's valid to ask for
> an explicit reservation for bootloader usage, but this is just more of
> the same issue as grubenv and BIOS Boot. There is no file system in
> such a location so in effect it's up to GRUB to internally implement
> something, in which case it might as well just have a dedicated
> partition for grubfs or whatever it'd be.

I think we should use well know simple filesystem to write/store the
GRUB data. Coming up with own structure to store the data requires
maintaining this custom structure and write e.g. tools which checks and
fix their integrity. If we choose filesystem solution we have these
tools out of the box and they are maintained by others. So, (potentially)
less work for the GRUB folks... :-)

> > Last but not least, I think we do not need to change anything in current
> > partitions usage. In particular it seems to me the BIOS Boot Partition
> > usage should stay as is.
>
> I don't mind just retasking BIOS Boot into a  general "bootloader"
> partition that bootloaders can use. Or even make it explicitly a GRUB
> bootloader partition type GUID. It's better if each bootloader has its
> own? Originally BIOS Boot wasn't "owned" by GRUB, any bootloader can
> use it, but insofar as I'm aware it's the only bootloader that uses
> this partition type GUID.

I think the BIOS boot partition should stay as is and we should
introduce separate partition type called e.g. Bootloader data partition.
Then it should be formatted as FAT and have relevant directory structure,
e.g. the GRUB should store its data in /bootloader/grub directory.

Daniel

