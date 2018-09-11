Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fzhfZ-0006bg-0t
	for mharc-grub-devel@gnu.org; Tue, 11 Sep 2018 08:21:25 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39343)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dsterba@suse.cz>) id 1fzfq6-0006ha-Pl
	for grub-devel@gnu.org; Tue, 11 Sep 2018 06:24:11 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dsterba@suse.cz>) id 1fzfpz-0006Jv-8A
	for grub-devel@gnu.org; Tue, 11 Sep 2018 06:24:08 -0400
Received: from mx2.suse.de ([195.135.220.15]:39956 helo=mx1.suse.de)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <dsterba@suse.cz>) id 1fzfpz-0006Gr-1c
	for grub-devel@gnu.org; Tue, 11 Sep 2018 06:24:03 -0400
X-Virus-Scanned: by amavisd-new at test-mx.suse.de
Received: from relay2.suse.de (unknown [195.135.220.254])
	by mx1.suse.de (Postfix) with ESMTP id 78FE5AE14;
	Tue, 11 Sep 2018 10:23:58 +0000 (UTC)
Received: by ds.suse.cz (Postfix, from userid 10065)
	id 109CFDAD8B; Tue, 11 Sep 2018 12:23:41 +0200 (CEST)
Date: Tue, 11 Sep 2018 12:23:40 +0200
From: David Sterba <dsterba@suse.cz>
To: Nick Terrell <terrelln@fb.com>
Cc: David Sterba <dsterba@suse.cz>, kernel-team@fb.com,
	linux-btrfs@vger.kernel.org, grub-devel@gnu.org
Subject: Re: [PATCH 0/3] btrfs: Add zstd support to btrfs
Message-ID: <20180911102340.GD24025@twin.jikos.cz>
Reply-To: dsterba@suse.cz
Mail-Followup-To: dsterba@suse.cz, Nick Terrell <terrelln@fb.com>,
	kernel-team@fb.com, linux-btrfs@vger.kernel.org, grub-devel@gnu.org
References: <20180828013654.1627080-1-terrelln@fb.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180828013654.1627080-1-terrelln@fb.com>
User-Agent: Mutt/1.5.23.1 (2014-03-12)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x (no
	timestamps) [generic]
X-Received-From: 195.135.220.15
X-Mailman-Approved-At: Tue, 11 Sep 2018 08:21:23 -0400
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
X-List-Received-Date: Tue, 11 Sep 2018 10:24:11 -0000

On Mon, Aug 27, 2018 at 06:36:51PM -0700, Nick Terrell wrote:
> Hi all,
> 
> This patch set imports the upstream kernel zstd library, patches it to work
> in grub, adds zstd support to the btrfs module, and adds a test case. I've
> separated the importing and patching of the upstream kernel zstd library
> for ease of review.
> 
> Thanks to David Sterba for starting this project! I started my patch from
> where he left off.

The first patch did not make it to vger.kernel.org mailinglist, which
suggests that it's big, and possibly too big for merging. I did only a
prototype to make it work, I'm afraid the patch won't be accepted.

Your follow patches clean it up and IMHO go in the right direction, but
I think this needs to be done from the beginning.

