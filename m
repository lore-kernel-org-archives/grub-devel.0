Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gA91S-0008Bg-LM
	for mharc-grub-devel@gnu.org; Wed, 10 Oct 2018 03:35:10 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58277)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pmenzel@molgen.mpg.de>) id 1gA91Q-0008Ba-Pj
	for grub-devel@gnu.org; Wed, 10 Oct 2018 03:35:09 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <pmenzel@molgen.mpg.de>) id 1gA91J-00086t-DM
	for grub-devel@gnu.org; Wed, 10 Oct 2018 03:35:07 -0400
Received: from mx3.molgen.mpg.de ([141.14.17.11]:60479 helo=mx1.molgen.mpg.de)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <pmenzel@molgen.mpg.de>)
	id 1gA91E-0007rQ-0Y
	for grub-devel@gnu.org; Wed, 10 Oct 2018 03:34:57 -0400
Received: from [192.168.1.7] (x5ce2d053.dyn.telefonica.de [92.226.208.83])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested) (Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id 00AD42012D0DC0;
	Wed, 10 Oct 2018 09:34:44 +0200 (CEST)
Subject: Re: [PATCH v3 0/2] btrfs: Add zstd support to grub btrfs
To: Nick Terrell <terrelln@fb.com>
Cc: grub-devel@gnu.org, Daniel Kiper <dkiper@net-space.pl>,
	kernel-team@fb.com, David Sterba <dsterba@suse.cz>,
	linux-btrfs@vger.kernel.org
References: <20181009232137.1941290-1-terrelln@fb.com>
From: Paul Menzel <pmenzel@molgen.mpg.de>
Message-ID: <c00853f9-bc05-fe91-4e58-bf77f3da8583@molgen.mpg.de>
Date: Wed, 10 Oct 2018 09:34:44 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.9.1
MIME-Version: 1.0
In-Reply-To: <20181009232137.1941290-1-terrelln@fb.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 141.14.17.11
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
X-List-Received-Date: Wed, 10 Oct 2018 07:35:09 -0000

Dear Nick,


Thank you very much for your patches.


Am 10.10.2018 um 01:21 schrieb Nick Terrell:

> This patch set imports the upstream zstd library, adds zstd support to the
> btrfs module, and adds a test case. I've also tested the patch set by storing
> my boot partition in btrfs with and without zstd compression and rebooting.
> 
> The fist patch imports the files needed to support zstd decompression from
> zstd-1.3.6 as-is. It is a very large patch. In case it doesn't make it,
> I've included the commit hash and the script I used to download the files.
> 
> Upstream zstd commit hash: 4fa456d7f12f8b27bd3b2f5dfd4f46898cb31c24
> Upstream zstd commit name: Merge pull request #1354 from facebook/dev
> 
> ---
> #!/bin/sh -e
> 
> curl -L -O https://github.com/facebook/zstd/releases/download/v1.3.6/zstd-1.3.6.tar.gz
> curl -L -O https://github.com/facebook/zstd/releases/download/v1.3.6/zstd-1.3.6.tar.gz.sha256
> sha256sum --check zstd-1.3.6.tar.gz.sha256
> tar xzf zstd-1.3.6.tar.gz
> 
> SRC_LIB="zstd-1.3.6/lib"
> DST_LIB="grub-core/lib/zstd"
> rm -rf $DST_LIB
> mkdir -p $DST_LIB
> cp $SRC_LIB/zstd.h $DST_LIB/
> cp $SRC_LIB/common/*.[hc] $DST_LIB/
> cp $SRC_LIB/decompress/*.[hc] $DST_LIB/
> rm $DST_LIB/{pool.[hc],threading.[hc]}
> rm -rf zstd-1.3.6*
> echo SUCCESS!
> ---

Sorry for being ignorant, but you explain, why the library needs to be 
imported and it is not enough to use that library as an external dependency?

Importing the library means, it has to be maintained in the GRUB 
repository, which will result in some maintenance burden.


Kind regards,

Paul

