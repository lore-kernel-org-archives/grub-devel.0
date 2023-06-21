Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qBxo3-0006or-AY
	for mharc-grub-devel@gnu.org; Wed, 21 Jun 2023 09:23:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qBxo1-0006ng-Hd
 for grub-devel@gnu.org; Wed, 21 Jun 2023 09:23:29 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qBxny-00062S-IN
 for grub-devel@gnu.org; Wed, 21 Jun 2023 09:23:29 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:43834 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2192649AbjFUNXV (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 21 Jun 2023 15:23:21 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 21 Jun 2023 15:23:20 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: vincent@cojot.name
Cc: grub-devel@gnu.org
Subject: Re: GRUB 2.02 and APFS filesystems causing boot-time issue
Message-ID: <20230621132320.ouyaejhlz62m6goj@tomti.i.net-space.pl>
References: <17244732-1d2b-f508-09ef-45f95257dcb3@cojot.name>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <17244732-1d2b-f508-09ef-45f95257dcb3@cojot.name>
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
X-List-Received-Date: Wed, 21 Jun 2023 13:23:29 -0000

Hi,

On Thu, Jun 15, 2023 at 06:16:07PM -0400, vincent@cojot.name wrote:
> Hi all,
>
> I'm new to this list and I hope it's the right place to ask for help..
>
> I'd like to better understand how to rebuild grubx64.efi from upstream
> source so I could give a try at fixing the issue I've come across:
>
> https://bugzilla.redhat.com/show_bug.cgi?id=1524685
>
> https://savannah.gnu.org/bugs/?64304
>
> Long story short: the simple presence of an APFS filesystem on any disk in
> an x86_64 system makes GRUB spit out errors (as if multiple disks were
> unreadable). The machine still boots fine (after pressing 'q') but the
> process requires human intervention on every reboot.
>
> The machine in question is a Mac Pro (Later 2013) but at this point I'm
> pretty sure it's a software problem since changing the partition type of the
> APFS partition to something else makes GRUB happy again.
>
> This system uses UEFI and the Linux boot entry shows this:
>
> [root@neraka ~]# efibootmgr -v|grep shim
> Boot0000* Red Hat Enterprise Linux HD(2,GPT,d36bfc93-9920-4346-9c56-bd7c57bdb0bb,0x1000,0x3f800)/File(\EFI\redhat\shimx64.efi)
>
> Is my interpretation of the issue correct? Something causes GRUB to get
> confused when it probes/enumerates the partition and it fails in shimx64.efi
> (a signed grubx64.efi rebuild)
>
> Since shimx64.efi is a signed binary which would not possible for me to
> rebuild, am I correct to think that I instead want to boot grubx64.efi an
> learn how to rebuild it (with efibootmgr it would be easy to add another
> entry pointing to that binary and try to boot from it).

shimx64.efi calls grubx64.efi from ESP. But you are right, you have to
rebuild grubx64.efi. Though it should be signed too. Or disable UEFI
Secure Boot for testing and development.

> I would love to have a few pointers, Thank you. (I've done some 'C' and
> 'ASM' in my past lives so I hope that will be enough... ) :)

The INSTALL file in the GRUB source should have all info which you need
to build your own GRUB binary. The upstream source code is here [1].
Please remember that (unfortunately) GRUB from Red Hat differs in many
aspects from the GRUB upstream.

If you still have any questions drop us a line.

Daniel

[1] http://git.savannah.gnu.org/gitweb/?p=grub.git&view=view+git+repository

