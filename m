Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nyI6T-00031L-NA
	for mharc-grub-devel@gnu.org; Mon, 06 Jun 2022 15:09:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:52978)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nyI6R-0002z9-N8
 for grub-devel@gnu.org; Mon, 06 Jun 2022 15:09:27 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:38195)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nyI6Q-0002BI-1I
 for grub-devel@gnu.org; Mon, 06 Jun 2022 15:09:27 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:59736 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2107714AbiFFTJE (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 6 Jun 2022 21:09:04 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 6 Jun 2022 21:08:59 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
Cc: Stefan Agner <stefan@agner.ch>, grub-devel@gnu.org,
	leif@nuviainc.com
Subject: Re: [PATCH v4] efidisk: pass buffers with higher alignment
Message-ID: <20220606190859.quuv4n3lnd4uvid5@tomti.i.net-space.pl>
References: <2503b892c747111e78f06fd76f2b1351140ca24b.1654012409.git.stefan@agner.ch>
 <377cfb96-d9ca-f4ec-3463-acd1a2d02d07@canonical.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <377cfb96-d9ca-f4ec-3463-acd1a2d02d07@canonical.com>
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
X-List-Received-Date: Mon, 06 Jun 2022 19:09:27 -0000

On Tue, May 31, 2022 at 06:10:42PM +0200, Heinrich Schuchardt wrote:
> On 5/31/22 17:53, Stefan Agner wrote:
> > Some devices report IoAlign values but seem to require buffers with
> > higher alignment.
> >
> > The UEFI specification is saying: "IoAlign values of 0 and 1 mean that
> > the buffer can be placed anywhere in memory. Otherwise, IoAlign must
> > be a power of 2, and the requirement is that the start address of a
> > buffer must be evenly divisible by IoAlign with no remainder."
> >
> > Some devices report IoAlign of 2, however seem to require 4 bytes
> > aligned buffers. It seems that this got misinterpreted by some vendors
> > assuming IoAlign is 2^IoAlign. There is also such a hint in an example
> > in earlier versions of the Driver Writer's Guide:
> > ScsiPassThruMode.IoAlign = 2; // Data must be alligned on 4-byte boundary
> >
> > Some devices report no alignment requirements at all but seem to read
> > corrupted data or report read errors when passing unaligned buffers.
> >
> > Work around by using an alignment of at least BlockSize (typically 512
> > bytes) in any case. If IoAlign (interpreted as per UEFI specification)
> > requests a higher alignment than BlockSize, follow IoAlign still.
> >
> > Note: The problem has only noticed with compressed squashfs. It seems
> > that ext4 (and presumably other file system drivers) pass buffers with
> > a higher alignment already.
> >
> > Signed-off-by: Stefan Agner <stefan@agner.ch>
>
> Acked-by: Heinrich Schuchardt <heinrich.schuchardt@canaonical.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

