Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1q00xF-0005uf-69
	for mharc-grub-devel@gnu.org; Fri, 19 May 2023 10:19:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1q00xD-0005q9-NJ
 for grub-devel@gnu.org; Fri, 19 May 2023 10:19:35 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1q00xA-00064A-L6
 for grub-devel@gnu.org; Fri, 19 May 2023 10:19:35 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:60510 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2177172AbjESOT3 (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 19 May 2023 16:19:29 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 19 May 2023 16:19:28 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Oliver Steffen <osteffen@redhat.com>
Cc: grub-devel@gnu.org, Gerd Hoffmann <kraxel@redhat.com>
Subject: Re: [PATCH v7 00/10] Add basic Boot Loader Interface support
Message-ID: <20230519141928.3imvxdn4r4rx3hqs@tomti.i.net-space.pl>
References: <20230503135019.101181-1-osteffen@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20230503135019.101181-1-osteffen@redhat.com>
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
X-List-Received-Date: Fri, 19 May 2023 14:19:35 -0000

On Wed, May 03, 2023 at 03:50:09PM +0200, Oliver Steffen wrote:
> This is a step towards supporting unified kernel images (UKI) in Grub.
>
> Add a new module named bli.  It implements a small but quite useful part
> of the Boot Loader Interface [0].  This interface uses EFI variables for
> communication between the boot loader and the operating system.
>
> This module sets two EFI variables under the vendor GUID
> 4a67b082-0a4c-41cf-b6c7-440b29bb8c4f:
>
> - LoaderInfo: contains GRUB + <version number>.
>   This allows the running operating system to identify the boot loader
>   used during boot.
>
> - LoaderDevicePartUUID: contains the partition UUID of the
>   EFI System Partition (ESP). This is used by
>   systemd-gpt-auto-generator [1] to find the root partitions (and
>   others too), via partition type IDs [2]. This is especially useful for
>   UKIs, where the kernel command line is fixed and usually does not
>   contain any information about the root partition.
>
> This module is only available on EFI platforms.
>
> This series also unifies the GUID implementations and introduces a
> printf format specifier for them: %pG.

Sadly there are still some problems with this patch set... :-(

First of all please do rebase on latest master because there are some conflicts
due to recently merged LoongArch support.

Please add more missing static keywords to the GUID assignments in the patch #2, e.g.:
  @@ -139,12 +139,12 @@ grub_cmd_lssal (struct grub_command *cmd __attribute__ ((unused)),
     const grub_efi_system_table_t *st = grub_efi_system_table;
     grub_efi_configuration_table_t *t = st->configuration_table;
     unsigned int i;
  -  grub_efi_packed_guid_t guid = GRUB_EFI_SAL_TABLE_GUID;
  +  grub_guid_t guid = GRUB_EFI_SAL_TABLE_GUID;

Please do s/cannot opening/cannot open/ in the patch #8.

The build for arm-linux-gnueabihf target complains:
  arm-linux-gnueabihf-gcc
  kern/misc.c: In function ‘grub_vsnprintf_real’:
  kern/misc.c:1063:28: error: cast to pointer from integer of different size [-Werror=int-to-pointer-cast]
          grub_guid_t *guid = (grub_guid_t *) curarg;

I think s/(grub_guid_t *) curarg/(grub_guid_t *)(grub_addr_t) curarg/...
I hope you checked "pG" format specifier prints GUIDs correctly.

And last but not least, sadly you broke documentation build...
  grub.texi:3277: warning: node next `Environment' in menu `Commands' and in sectioning `Modules' differ
  grub.texi:3893: warning: unreferenced node `Modules'
  grub.texi:3893: warning: node `Commands' is next for `Modules' in sectioning but not in menu
  grub.texi:3893: warning: node `Environment' is prev for `Modules' in sectioning but not in menu
  grub.texi:3893: warning: node `Top' is up for `Modules' in sectioning but not in menu
  grub.texi:69: node `Top' lacks menu item for `Modules' despite being its Up target
  grub.texi:3916: warning: node prev `Commands' in menu `Environment' and in sectioning `Modules' differ

Daniel

