Received: from list by lists.gnu.org with archive (Exim 4.86_2)
	id 1hc1lO-0005gx-8l
	for mharc-grub-devel@gnu.org; Sat, 15 Jun 2019 02:02:06 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:57673)
 by lists.gnu.org with esmtp (Exim 4.86_2)
 (envelope-from <pelzflorian@pelzflorian.de>) id 1hc1lL-0005gb-De
 for grub-devel@gnu.org; Sat, 15 Jun 2019 02:02:04 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <pelzflorian@pelzflorian.de>) id 1hc1lK-00017Y-9R
 for grub-devel@gnu.org; Sat, 15 Jun 2019 02:02:03 -0400
Received: from pelzflorian.de ([5.45.111.108]:34050 helo=mail.pelzflorian.de)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <pelzflorian@pelzflorian.de>)
 id 1hc1lJ-00015O-IK
 for grub-devel@gnu.org; Sat, 15 Jun 2019 02:02:01 -0400
Received: from pelzflorian.localdomain (unknown [5.45.111.108])
 by mail.pelzflorian.de (Postfix) with ESMTPSA id C886F36007F
 for <grub-devel@gnu.org>; Sat, 15 Jun 2019 08:01:58 +0200 (CEST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=pelzflorian.de;
 s=mail; t=1560578518;
 bh=bh4p58SDoegOqEYa7+R1WIQnXmLly9fR074u7z1kWlk=;
 h=Date:From:To:Subject:References:In-Reply-To;
 b=daiAh1BS5GUVXUf8/aM1ZPfUHF7DOlCJFB0vEixArk2L3UaFmMZGUE19zmd//cIBO
 cboNCViShBdOt5yuzB90XW1d1pWdPDGMQFYQ8x1zrZAttal09UfhcGchIjpGbDqO4+
 AEahEY6gbPS8exPOVe0UXM96J8Mo1OdwoVtEKR/Q=
Date: Sat, 15 Jun 2019 08:01:58 +0200
From: "pelzflorian (Florian Pelz)" <pelzflorian@pelzflorian.de>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: grub-mkrescue: Problem with MBR partition table at start of EFI
 partition
Message-ID: <20190615060158.eprrbbfsifx5m2ux@pelzflorian.localdomain>
References: <20190520123555.qvmguvdqygefujbz@tomti.i.net-space.pl>
 <6703675778695817334@scdbackup.webframe.org>
 <CAJCQCtTp3WZBDU5Sb+xH3pi9YApgSVwQ3eRH5JzBK0j5_f043w@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAJCQCtTp3WZBDU5Sb+xH3pi9YApgSVwQ3eRH5JzBK0j5_f043w@mail.gmail.com>
User-Agent: NeoMutt/20180716
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 5.45.111.108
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
X-List-Received-Date: Sat, 15 Jun 2019 06:02:04 -0000

On Fri, Jun 14, 2019 at 06:15:00PM -0600, Chris Murphy wrote:
> I would not be surprised if there are either bugs or intentional
> oddity with the firmware in Apple hardware. Only recently is it based
> on UEFI 2.x, for a long time it was based on Intel EFI 1.10 with a lot
> of Apple only stuff added on top of that. It would not at all surprise
> me if much of this is non-standard, not documented, and varies from
> model to model. In fact it would not surprise me if it varied quite a
> lot based on firmware revision for the same model.
>

The changes recommended by Thomas Schmitt not only made the iso image
created by grub-mkrescue work for my Mid 2010 Macbook Pro, they also
made it work on a Late 2009 iMac (irrelevant details see
<https://bugs.gnu.org/35856>).  It appears post-2010 Macs boot all
grub-mkrescue iso images without issue.

Regards,
Florian

