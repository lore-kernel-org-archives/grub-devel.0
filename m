Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1f4Qan-00046Z-94
	for mharc-grub-devel@gnu.org; Fri, 06 Apr 2018 08:35:45 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53435)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1f4Qak-00044I-AL
	for grub-devel@gnu.org; Fri, 06 Apr 2018 08:35:43 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1f4Qah-0003Ch-6G
	for grub-devel@gnu.org; Fri, 06 Apr 2018 08:35:42 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:57842)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1f4Qag-0003Ah-S2
	for grub-devel@gnu.org; Fri, 06 Apr 2018 08:35:39 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1835084AbeDFMff (ORCPT <rfc822;grub-devel@gnu.org>);
	Fri, 6 Apr 2018 14:35:35 +0200
Date: Fri, 6 Apr 2018 14:35:35 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: kristian.amlie@northern.tech
Cc: grub-devel@gnu.org
Subject: Re: Checksummed environments
Message-ID: <20180406123535.GB22814@router-fw-old.local.net-space.pl>
References: <cd6d150e-784a-9b7b-9e7d-0aec04212a50@northern.tech>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cd6d150e-784a-9b7b-9e7d-0aec04212a50@northern.tech>
User-Agent: Mutt/1.3.28i
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 185.15.1.105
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
X-List-Received-Date: Fri, 06 Apr 2018 12:35:43 -0000

On Fri, Apr 06, 2018 at 11:25:22AM +0200, Kristian Amlie wrote:
> Hey, I work for Northern.tech, developing update software for embedded
> Linux devices.
>
> I have a question about GRUB's environment block: This block is not

I am not sure what exactly you mean by "GRUB's environment block".
Could you send me some references to the code?

> checksummed, and hence I reckon it can become corrupt if power is lost
> in the middle of a write.

What about the other blocks?

> This is an important safety criterion for us, so we've been thinking of
> developing environment block checksumming as an extension to the
> existing save_env and load_env commands. The most likely approach will
> be to grab X amount of bytes at the end of the block and use these for
> the checksum.

Could you tell us more about that?

> This would also allow us to fall back to an earlier environment file if
> the current one is corrupt, hence implementing redundancy.
>
> Is this something that the GRUB project would be interested in? We want
> to upstream this if possible, since we think many people may benefit
> from this.

Great! However, first of all we need some more info about that.

Daniel

