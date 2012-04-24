Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SMcAm-0003fl-2c
	for mharc-grub-devel@gnu.org; Tue, 24 Apr 2012 05:36:36 -0400
Received: from eggs.gnu.org ([208.118.235.92]:34454)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <samuel.thibault@ens-lyon.org>) id 1SMcAh-0003fb-0n
	for grub-devel@gnu.org; Tue, 24 Apr 2012 05:36:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <samuel.thibault@ens-lyon.org>) id 1SMcAf-0007zI-A2
	for grub-devel@gnu.org; Tue, 24 Apr 2012 05:36:30 -0400
Received: from mail4-relais-sop.national.inria.fr ([192.134.164.105]:63027)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <samuel.thibault@ens-lyon.org>) id 1SMcAf-0007zA-45
	for grub-devel@gnu.org; Tue, 24 Apr 2012 05:36:29 -0400
X-IronPort-AV: E=Sophos;i="4.75,472,1330902000"; d="scan'208";a="141310287"
Received: from unknown (HELO type.ipv6) ([193.50.110.104])
	by mail4-relais-sop.national.inria.fr with ESMTP/TLS/AES256-SHA;
	24 Apr 2012 11:36:27 +0200
Received: from samy by type.ipv6 with local (Exim 4.77)
	(envelope-from <samuel.thibault@ens-lyon.org>) id 1SMcAd-0006Tt-5K
	for grub-devel@gnu.org; Tue, 24 Apr 2012 11:36:27 +0200
Date: Tue, 24 Apr 2012 11:36:27 +0200
From: Samuel Thibault <samuel.thibault@ens-lyon.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH,HURD] Fix grub-probe with userland partition support
Message-ID: <20120424093627.GI4453@type.bordeaux.inria.fr>
References: <4F9532B5.9050701@gmail.com>
	<20120423110627.GL4755@type.famille.thibault.fr>
	<4F953A3B.3000708@gmail.com>
	<20120423212606.GV4755@type.famille.thibault.fr>
	<20120423233423.GC4755@type.famille.thibault.fr>
	<4F966A79.8050700@gmail.com>
	<20120424090056.GB4453@type.bordeaux.inria.fr>
	<4F966E6B.7010306@gmail.com>
	<20120424091627.GC4453@type.bordeaux.inria.fr>
	<4F9671D6.9000008@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <4F9671D6.9000008@gmail.com>
User-Agent: Mutt/1.5.21+34 (58baf7c9f32f) (2010-12-30)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 192.134.164.105
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 24 Apr 2012 09:36:35 -0000

Vladimir 'φ-coder/phcoder' Serbinenko, le Tue 24 Apr 2012 11:26:46 +0200, a écrit :
> Theoretically you shouldn't stop until you find the partition if you
> know that your device is partition

What do you precisely mean by "device"?

What we don't know is whether the root storage for the file is
partitioned or not.

Samuel

