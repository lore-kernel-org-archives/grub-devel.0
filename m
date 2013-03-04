Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UCe31-0008R5-Lj
	for mharc-grub-devel@gnu.org; Mon, 04 Mar 2013 17:39:55 -0500
Received: from eggs.gnu.org ([208.118.235.92]:47401)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1UCe2y-0008Qy-My
	for grub-devel@gnu.org; Mon, 04 Mar 2013 17:39:54 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1UCe2x-0005GR-Rc
	for grub-devel@gnu.org; Mon, 04 Mar 2013 17:39:52 -0500
Received: from [50.115.112.57] (port=24585 helo=slmp-550-94.slc.westdc.net)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1UCe2x-0005CH-Fg
	for grub-devel@gnu.org; Mon, 04 Mar 2013 17:39:51 -0500
Received: from c-24-9-205-42.hsd1.co.comcast.net ([24.9.205.42]:59628
	helo=mingisapsycho.hsd1.co.comcast.net)
	by slmp-550-94.slc.westdc.net with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.80) (envelope-from <lists@colorremedies.com>)
	id 1UCe2n-000t8c-At
	for grub-devel@gnu.org; Mon, 04 Mar 2013 15:39:42 -0700
Content-Type: text/plain; charset=us-ascii
Mime-Version: 1.0 (Mac OS X Mail 6.2 \(1499\))
Subject: Re: USB3 3TB HDD boot
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <CAN+r_44uOX0WarOGAu8XhbyZUfEohxzSBScB+it_woKUR0sfoQ@mail.gmail.com>
Date: Mon, 4 Mar 2013 15:39:41 -0700
Content-Transfer-Encoding: quoted-printable
Message-Id: <48F8876D-4650-47A8-8CA2-923F852FC426@colorremedies.com>
References: <CAN+r_45iPQV6yKAopDX4L5i3-E3AOttVtsYSzWz9dRZ0nsYQoQ@mail.gmail.com>
	<1360696755.21718.53.camel@pracovna>
	<CAN+r_44uOX0WarOGAu8XhbyZUfEohxzSBScB+it_woKUR0sfoQ@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.1499)
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - slmp-550-94.slc.westdc.net
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - colorremedies.com
X-Get-Message-Sender-Via: slmp-550-94.slc.westdc.net: authenticated_id:
	whatever@colorremedies.com
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
X-Received-From: 50.115.112.57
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
X-List-Received-Date: Mon, 04 Mar 2013 22:39:54 -0000


On Mar 4, 2013, at 9:27 AM, Bob Lemar <forega17@gmail.com> wrote:

> - External drive is logically 4K (not a 512e thing). It is not a =
problem yet.

They are now shipping? When you use 'parted -l' does it say Sector size =
is 4096B/4096B or does it say 512B/4096B ? What model?


Chris Murphy


