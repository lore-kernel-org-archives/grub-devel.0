Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hP4Oj-0006Xl-5w
	for mharc-grub-devel@gnu.org; Fri, 10 May 2019 08:13:09 -0400
Received: from eggs.gnu.org ([209.51.188.92]:45533)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pelzflorian@pelzflorian.de>) id 1hP4Oh-0006Wv-K1
	for grub-devel@gnu.org; Fri, 10 May 2019 08:13:08 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <pelzflorian@pelzflorian.de>) id 1hP4Og-0005FV-Pe
	for grub-devel@gnu.org; Fri, 10 May 2019 08:13:07 -0400
Received: from pelzflorian.de ([5.45.111.108]:35030 helo=mail.pelzflorian.de)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <pelzflorian@pelzflorian.de>)
	id 1hP4Of-0005Ej-Vo
	for grub-devel@gnu.org; Fri, 10 May 2019 08:13:06 -0400
Received: from pelzflorian.localdomain (unknown [5.45.111.108])
	by mail.pelzflorian.de (Postfix) with ESMTPSA id 0D06A360038
	for <grub-devel@gnu.org>; Fri, 10 May 2019 14:12:43 +0200 (CEST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=pelzflorian.de;
	s=mail; t=1557490363;
	bh=rpbW7elWC3/T+/sXdHxAs3fUNjbeQ1sZr5N7Zrihjm4=;
	h=Date:From:To:Subject:References:In-Reply-To;
	b=CL4yWO51KXTjYZy6J5YjvzqaSvWmqe6Y582KyHpVciyjAHFEkV75XNJDRwv+A1/Lz
	juKdhaM/9QKf8lTzJCWg/ndHJQp1xbCqdSopi8CvVqPS7vKC2yAxTSy1hwrqjn3wGu
	oIgleRRPfDPnYp+kNdAVrO3w1c8PpW+VNGMcMTNs=
Date: Fri, 10 May 2019 14:12:42 +0200
From: "pelzflorian (Florian Pelz)" <pelzflorian@pelzflorian.de>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: grub-mkrescue: Problem with MBR partition table at start of EFI
	partition
Message-ID: <20190510121242.zr46jx7fzd7i6goj@pelzflorian.localdomain>
References: <9287678441821258435@scdbackup.webframe.org>
	<8780678430873998037@scdbackup.webframe.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <8780678430873998037@scdbackup.webframe.org>
User-Agent: NeoMutt/20180716
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 5.45.111.108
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
X-List-Received-Date: Fri, 10 May 2019 12:13:08 -0000

On Fri, May 10, 2019 at 09:09:25AM +0200, Thomas Schmitt wrote:
> The firmware of the affected Macbook probably tolerates everything
> except four zeros at byte offset 454 (here: 0x1039c6), where Microsoft
> has 20 61  6e 64.


I would like to test but on this bootable German Windows 10
32-bit+64-bit USB install medium, the content is different.  How would
I find the offset in the USB image (you call it offset 454) which I
should zero out to break Windows?

Regards,
Florian

