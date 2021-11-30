Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ms712-0007Jq-OS
	for mharc-grub-devel@gnu.org; Tue, 30 Nov 2021 12:34:04 -0500
Received: from eggs.gnu.org ([209.51.188.92]:43826)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ms70y-0007Dn-7b
 for grub-devel@gnu.org; Tue, 30 Nov 2021 12:34:00 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:52714)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ms70v-0006jJ-M8
 for grub-devel@gnu.org; Tue, 30 Nov 2021 12:33:59 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:53644 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2122799AbhK3Rdx (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 30 Nov 2021 18:33:53 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 30 Nov 2021 18:33:20 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Shaun Reitan <shaun.reitan@ndchost.com>
Cc: Juergen Gross <jgross@suse.com>, grub-devel@gnu.org
Subject: Re: grub2 + xen + lz4 kernels
Message-ID: <20211130173320.jkbw4dmkzxv4r7jv@tomti.i.net-space.pl>
References: <em3db5f780-c842-4b06-9999-dadf523ef054@desktop-19ukaum>
 <7cc0acc4-34e3-7666-5e39-9470b0f34b4a@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <7cc0acc4-34e3-7666-5e39-9470b0f34b4a@suse.com>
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
X-List-Received-Date: Tue, 30 Nov 2021 17:34:00 -0000

On Tue, Nov 30, 2021 at 07:21:42AM +0100, Juergen Gross via Grub-devel wrote:
> On 30.11.21 00:25, Shaun Reitan wrote:
> > I currently use XEN to boot PV (paravirt) virtual server instances for
> > our customers. Grub2 introduced support for booting a xen kernel
> > directly from a guests disk image which has worked great for years. We
> > use the following command to build our image
> >
> > grub-mkstandalone -O x86_64-xen -o grub2-x86_64.gz boot/grub/grub.cfg
> >
> > What we have been seeing more and more is newer distros like Ubuntu
> > 20.04 using lz4 compressed kernel images which will not boot and
> > displays the error "not xen image."
> >
> > If i use the https://raw.githubusercontent.com/torvalds/linux/master/scripts/extract-vmlinux <https://raw.githubusercontent.com/torvalds/linux/master/scripts/extract-vmlinux> utility
> > to decompress the kernel image I am able to boot it without any issues
> > using our current grub2 xen loader.
> >
> > My question is how can I get lz4 support added into grub2 for xen? We
> > are willing to pay for a dev to add this support if needed as I have
> > limited time to really dig into this.
> >
> > There are a few workarounds out their, most involve a hook that
> > decompresses the kernel after an update but I'm not wanting to add
> > complexity to the kernel update process. It leaves too much room for
> > error and the possibility of a clients server failing to boot after what
> > should of been a simple kernel upgrade.
> >
> > Any help, even if just pointing me in the right direction would be
> > appreciated!
>
> Hmm, Grub2 already supports some compression methods, so adding LZ4
> shouldn't be that hard. Especially as there already is some LZ4
> support hidden in the ZFS handling.
>
> I guess this LZ4 support wants to be put into a grub module of its
> own and then be added to the filter list.
>
> You should have a look at:
>
> - GRUB_FILE_FILTER_GZIO for an example how a compression filter is
>   added via grub_file_filter_register()
>
> - the file grub-core/fs/zfs/zfs_lz4.c for current LZ4 support in
>   Grub2
>
> This should basically do the job.
>
> I've added Daniel to Cc: as he might have some more thoughts.

Yeah, in general I agree. However, I would look for an LZ4 library which
could be merged with the GRUB code, licensing compatibility is important
here, and is under active development/maintenance. If there is no such
we can reuse ZFS LZ4 code.

Daniel

