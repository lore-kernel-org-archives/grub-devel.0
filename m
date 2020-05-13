Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jYuLK-0005YD-6O
	for mharc-grub-devel@gnu.org; Wed, 13 May 2020 12:34:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:48284)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1jYuLH-0005TI-VY
 for grub-devel@gnu.org; Wed, 13 May 2020 12:34:48 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:39253)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1jYuLG-0002uP-K2
 for grub-devel@gnu.org; Wed, 13 May 2020 12:34:47 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:54856 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1950828AbgEMQem (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 13 May 2020 18:34:42 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 13 May 2020 18:34:40 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Hans Ulrich Niedermann <hun@n-dimensional.de>
Cc: grub-devel@gnu.org
Subject: Re: [MULTIBOOT2 SPEC PATCH v3 4/4] multiboot2: fix example kernel
 header tag alignment
Message-ID: <20200513163440.kdw3xasvupnjzpbi@tomti.i.net-space.pl>
References: <20200508045049.397997-1-hun@n-dimensional.de>
 <20200508045049.397997-5-hun@n-dimensional.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200508045049.397997-5-hun@n-dimensional.de>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/05/13 11:53:35
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic] [fuzzy]
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 SPF_PASS=-0.001 autolearn=_AUTOLEARN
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
X-List-Received-Date: Wed, 13 May 2020 16:34:48 -0000

On Fri, May 08, 2020 at 06:50:49AM +0200, Hans Ulrich Niedermann wrote:
> Properly align all Multiboot2 header tags to 8 byte
> boundaries as per the Multiboot2 specification.
>
> Note that the assembler directive ".align 8" is machine
> dependent: On i386, it means "align to 8 byte boundary".
> On mips, it means that the lower 8 bits of address must
> be zero, i.e. ".align 8" aligns to a 256 byte boundary!
>
> Therefore, this changes boot_mips.S to use ".balign 8"
> where it had mistakenly used ".align 8" before.
>
> The boot_i386.S file keeps using ".align 8".

I would use ".balign 8" everywhere to avoid confusion.

> Note also that the Multiboot2 header termination tag
> (unfortunately unlabeled in the source) actually needs
> that extra alignment to an 8 byte boundary, as the
> preceding tag (framebuffer_tag_start) is 20 bytes long
> which is not a multiple of 8.
>
> You can add "-Wa,-adhlns=$(@:.o=.lst)" to kernel_CCASFLAGS
> to generate a listing file which shows the offsets of the
> labels in the boot_*.S files to verify the alignment issues.
>
> Note also that the "grub-file --is-x86-multiboot2" utility
> does not recognize the wrong alignment of the Multiboot2
> header tags, as it only considers the beginning of the
> Multiboot2 header and completely ignores the Multiboot2
> header tags.

Please also mention here that you are additionally fixing
some formatting errors.

Daniel

