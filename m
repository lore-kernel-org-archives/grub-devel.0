Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pnNEk-0007H6-N7
	for mharc-grub-devel@gnu.org; Fri, 14 Apr 2023 13:29:26 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pnNEi-0007Gr-DK
 for grub-devel@gnu.org; Fri, 14 Apr 2023 13:29:24 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pnNEg-00035X-G8
 for grub-devel@gnu.org; Fri, 14 Apr 2023 13:29:24 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:54644 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2185267AbjDNR3T (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 14 Apr 2023 19:29:19 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 14 Apr 2023 19:29:15 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Laszlo Ersek <lersek@redhat.com>
Cc: grub-devel <grub-devel@gnu.org>
Subject: Re: reading grub.cfg
Message-ID: <20230414172915.kzk4rb4gexfkiih3@tomti.i.net-space.pl>
References: <0f4f6cfa-cdcf-a937-5757-36e73dc44d07@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <0f4f6cfa-cdcf-a937-5757-36e73dc44d07@redhat.com>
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
X-List-Received-Date: Fri, 14 Apr 2023 17:29:24 -0000

Hey,

On Wed, Apr 12, 2023 at 01:47:56PM +0200, Laszlo Ersek wrote:
> Hi,
>
> sorry for the beginner questions in advance.
>
> How does grub2 locate and read "grub.cfg"?
>
> My (very superficial) understanding is this:
>
> - grub2 relies on its own filesystem drivers; for example, it does not
> attempt to consume EFI_SIMPLE_FILE_SYSTEM_PROTOCOL directly on a UEFI
> system -- it presumably consumes the BlockIo and/or DiskIo protocols, as
> a dependency of its own filesystem drivers

Yep, here is the driver: grub-core/disk/efi/efidisk.c

> - in one of those detected filesystems, it locates "grub.cfg", and reads it.

It works in a bit different way. Please take a look at [1], [2], [3],
grub-core/kern/main.c:grub_load_normal_mode() and grub-core/normal/main.c.

> Is this more or less correct?
>
> What about the following dependency problem:
> - some filesystem driver is built as a grub2 module,
> - grub.cfg contains a matching "insmod" grub2 command, loading said module,
> - but "grub.cfg" is placed on a filesystem of that particular type.
>
> Is this a realistic problem? If so, how is it solved? Is there something
> obvious I'm missing?

Required filesystem drivers (modules) are embedded into GRUB core.img
and loaded automatically [4] (the picture mentions "stages" which are
legacy thing and should not be used when you speak about GRUB2; though
otherwise it is OK).

> Another question: assuming an EFI_SIMPLE_FILE_SYSTEM_PROTOCOL-based fs
> driver existed in grub2, a particular filesystem might then appear
> *twice* to grub2, once via its own "native" driver, and another time via
> the UEFI SimpleFs-backed driver.

Yes, if both drivers do not communicate between each other to remove duplicates
then a given filesystem can be seen twice through different paths.

> Would this be a problem?

Due to lack of write support in the GRUB, except an environment file,
it should not be big deal. Though I think it would be better if GRUB
uses only EFI_SIMPLE_FILE_SYSTEM_PROTOCOL and ignores "own drivers"
where possible.

I hope that helps.

Daniel

[1] https://www.gnu.org/software/grub/manual/grub/grub.html#prefix
[2] https://www.gnu.org/software/grub/manual/grub/grub.html#root
[3] https://www.gnu.org/software/grub/manual/grub/grub.html#normal
[4] https://en.wikipedia.org/wiki/GNU_GRUB#/media/File:GNU_GRUB_on_MBR_partitioned_hard_disk_drives.svg

