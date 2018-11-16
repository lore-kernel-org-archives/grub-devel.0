Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gNelu-0006ct-Bz
	for mharc-grub-devel@gnu.org; Fri, 16 Nov 2018 09:06:58 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53375)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gNels-0006cQ-2W
	for grub-devel@gnu.org; Fri, 16 Nov 2018 09:06:56 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gNelo-00079N-Vb
	for grub-devel@gnu.org; Fri, 16 Nov 2018 09:06:56 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:44412)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1gNelo-00078B-K0
	for grub-devel@gnu.org; Fri, 16 Nov 2018 09:06:52 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:48768 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S904307AbeKPOFZ (ORCPT <rfc822;grub-devel@gnu.org>);
	Fri, 16 Nov 2018 15:05:25 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Fri, 16 Nov 2018 15:05:22 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Leif Lindholm <leif.lindholm@linaro.org>
Cc: grub-devel@gnu.org, Fu Wei <fu.wei@linaro.org>,
	Julien Grall <julien.grall@arm.com>
Subject: Re: [PATCH 0/5] Fix non-x86 builds after verifiers framework merged
Message-ID: <20181116140522.kr2nqpgug57gxtfa@tomti.i.net-space.pl>
References: <20181114192919.24655-1-leif.lindholm@linaro.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20181114192919.24655-1-leif.lindholm@linaro.org>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 84.10.22.86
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
X-List-Received-Date: Fri, 16 Nov 2018 14:06:56 -0000

On Wed, Nov 14, 2018 at 07:29:14PM +0000, Leif Lindholm wrote:
> The verifiers framework caused some breakage for non-x86
> platforms that need fixing.
>
> Basically, this boils down to:
> - Add an include guard for verify.h.
> - Add a new file type for device tree blobs.
> - Fix an error added to arm64/linux.c.
> - Add file types to grub_file_open calls.
>
> Note: only the common and arm64 fixes have actually been tested.
>
> Fu Wei, Julien - can you guys have a look at fixing arm64/xen_boot.c?
> I'm not 100% certain how multiboot should be handled.
>
> Cc: Fu Wei <fu.wei@linaro.org>
> Cc: Julien Grall <julien.grall@arm.com>
> Reported-by: Alexander Graf <agraf@suse.de>

Thanks a lot! Pushed!

By the way, have you cross compiled GRUB2 ARM stuff on x86? I would
like to add ARM builds to my test suite and I do not want to reinvent
the wheel.

Daniel

