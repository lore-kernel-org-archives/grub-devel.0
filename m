Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gHvhi-0004tW-Ff
	for mharc-grub-devel@gnu.org; Wed, 31 Oct 2018 14:58:58 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36012)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dsterba@suse.cz>) id 1gHvhh-0004so-2n
	for grub-devel@gnu.org; Wed, 31 Oct 2018 14:58:57 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dsterba@suse.cz>) id 1gHvhZ-0004Y8-8p
	for grub-devel@gnu.org; Wed, 31 Oct 2018 14:58:57 -0400
Received: from mx2.suse.de ([195.135.220.15]:57992 helo=mx1.suse.de)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <dsterba@suse.cz>) id 1gHvhZ-0004Vn-27
	for grub-devel@gnu.org; Wed, 31 Oct 2018 14:58:49 -0400
X-Virus-Scanned: by amavisd-new at test-mx.suse.de
Received: from relay2.suse.de (unknown [195.135.220.254])
	by mx1.suse.de (Postfix) with ESMTP id 728F3B166;
	Wed, 31 Oct 2018 18:58:46 +0000 (UTC)
Received: by ds.suse.cz (Postfix, from userid 10065)
	id 79BADDAB9E; Wed, 31 Oct 2018 19:58:35 +0100 (CET)
Date: Wed, 31 Oct 2018 19:58:35 +0100
From: David Sterba <dsterba@suse.cz>
To: kreijack@inwind.it
Cc: Daniel Kiper <dkiper@net-space.pl>, Nick Terrell <terrelln@fb.com>,
	"grub-devel@gnu.org" <grub-devel@gnu.org>,
	"linux-btrfs@vger.kernel.org" <linux-btrfs@vger.kernel.org>
Subject: Re: [PATCH V10] Add support for BTRFS raid5/6 to GRUB
Message-ID: <20181031185835.GK9136@twin.jikos.cz>
Reply-To: dsterba@suse.cz
Mail-Followup-To: dsterba@suse.cz, kreijack@inwind.it,
	Daniel Kiper <dkiper@net-space.pl>, Nick Terrell <terrelln@fb.com>,
	"grub-devel@gnu.org" <grub-devel@gnu.org>,
	"linux-btrfs@vger.kernel.org" <linux-btrfs@vger.kernel.org>
References: <20181018175541.9532-1-kreijack@libero.it>
	<20181022110245.GB12705@router-fw-old.i.net-space.pl>
	<2F6AF0F1-DD4A-4406-9319-431CB1783BF5@fb.com>
	<20181031120623.GA13223@router-fw-old.i.net-space.pl>
	<71116ba1-997d-44ed-54fa-4b6eff5d8cdd@libero.it>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <71116ba1-997d-44ed-54fa-4b6eff5d8cdd@libero.it>
User-Agent: Mutt/1.5.23.1 (2014-03-12)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x (no
	timestamps) [generic]
X-Received-From: 195.135.220.15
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
X-List-Received-Date: Wed, 31 Oct 2018 18:58:57 -0000

On Wed, Oct 31, 2018 at 07:48:08PM +0100, Goffredo Baroncelli wrote:
> On 31/10/2018 13.06, Daniel Kiper wrote:
> [...]
> > 
> > v11 pushed.
> > 
> > Goffredo, thank you for doing the work.
> 
> Great ! Many thanks for your support !!

Thank you very much for the work! I've updated wiki with the good news.

