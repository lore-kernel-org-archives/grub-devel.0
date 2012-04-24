Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SMcNs-0006Q7-4o
	for mharc-grub-devel@gnu.org; Tue, 24 Apr 2012 05:50:08 -0400
Received: from eggs.gnu.org ([208.118.235.92]:56807)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <samuel.thibault@ens-lyon.org>) id 1SMcNk-0006NF-Iq
	for grub-devel@gnu.org; Tue, 24 Apr 2012 05:50:06 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <samuel.thibault@ens-lyon.org>) id 1SMcNi-0004eE-LX
	for grub-devel@gnu.org; Tue, 24 Apr 2012 05:50:00 -0400
Received: from mail4-relais-sop.national.inria.fr ([192.134.164.105]:14577)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <samuel.thibault@ens-lyon.org>) id 1SMcNi-0004Zb-FF
	for grub-devel@gnu.org; Tue, 24 Apr 2012 05:49:58 -0400
X-IronPort-AV: E=Sophos;i="4.75,472,1330902000"; d="scan'208";a="141312351"
Received: from unknown (HELO type.ipv6) ([193.50.110.104])
	by mail4-relais-sop.national.inria.fr with ESMTP/TLS/AES256-SHA;
	24 Apr 2012 11:49:46 +0200
Received: from samy by type.ipv6 with local (Exim 4.77)
	(envelope-from <samuel.thibault@ens-lyon.org>) id 1SMcNV-0006lg-VO
	for grub-devel@gnu.org; Tue, 24 Apr 2012 11:49:45 +0200
Date: Tue, 24 Apr 2012 11:49:45 +0200
From: Samuel Thibault <samuel.thibault@ens-lyon.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH,HURD] Fix grub-probe with userland partition support
Message-ID: <20120424094945.GL4453@type.bordeaux.inria.fr>
References: <20120423212606.GV4755@type.famille.thibault.fr>
	<20120423233423.GC4755@type.famille.thibault.fr>
	<4F966A79.8050700@gmail.com>
	<20120424090056.GB4453@type.bordeaux.inria.fr>
	<4F966E6B.7010306@gmail.com>
	<20120424091627.GC4453@type.bordeaux.inria.fr>
	<4F9671D6.9000008@gmail.com>
	<20120424093627.GI4453@type.bordeaux.inria.fr>
	<20120424093823.GK4453@type.bordeaux.inria.fr>
	<4F967603.6080400@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <4F967603.6080400@gmail.com>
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
X-List-Received-Date: Tue, 24 Apr 2012 09:50:06 -0000

Vladimir 'φ-coder/phcoder' Serbinenko, le Tue 24 Apr 2012 11:44:35 +0200, a écrit :
> On 24.04.2012 11:38, Samuel Thibault wrote:
> > Samuel Thibault, le Tue 24 Apr 2012 11:36:27 +0200, a écrit :
> >> Vladimir 'φ-coder/phcoder' Serbinenko, le Tue 24 Apr 2012 11:26:46 +0200, a écrit :
> >>> Theoretically you shouldn't stop until you find the partition if you
> >>> know that your device is partition
> >> What do you precisely mean by "device"?
> > I mean "your device", not device in general: what variable are you
> > talking about in the source.
> I meant: if we know that /boot/grub/grub.cfg resides on a partition then
> we can iterate as long as we need to.

We don't know whether grub.cfg resides on a partition.

Samuel

