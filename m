Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hHRVQ-00051P-Ul
	for mharc-grub-devel@gnu.org; Fri, 19 Apr 2019 07:16:32 -0400
Received: from eggs.gnu.org ([209.51.188.92]:59535)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <steve@einval.com>) id 1hHRVP-0004pn-2V
	for grub-devel@gnu.org; Fri, 19 Apr 2019 07:16:31 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <steve@einval.com>) id 1hHRTG-0002vc-LW
	for grub-devel@gnu.org; Fri, 19 Apr 2019 07:14:19 -0400
Received: from cheddar.halon.org.uk ([93.93.131.118]:51114)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <steve@einval.com>)
	id 1hHRTG-0002tq-Fc; Fri, 19 Apr 2019 07:14:18 -0400
Received: from bsmtp by cheddar.halon.org.uk with local-bsmtp (Exim 4.89)
	(envelope-from <steve@einval.com>)
	id 1hHRT9-0006hJ-7a; Fri, 19 Apr 2019 12:14:11 +0100
Received: from steve by tack.local with local (Exim 4.92)
	(envelope-from <steve@einval.com>)
	id 1hHRT4-000081-RP; Fri, 19 Apr 2019 12:14:06 +0100
Date: Fri, 19 Apr 2019 12:14:06 +0100
From: Steve McIntyre <steve@einval.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>, Alexander Graf <agraf@csgraf.de>,
	Julien ROBIN <julien.robin28@free.fr>,
	Leif Lindholm <leif.lindholm@linaro.org>, bug-grub@gnu.org
Subject: Re: [RFC 1/1] mkimage: revert "Align efi sections on 4k boundary"
Message-ID: <20190419111406.GQ25446@tack.einval.com>
References: <20190417055009.3449-1-xypron.glpk@gmx.de>
	<20190418104118.nriveb7oyamizrby@tomti.i.net-space.pl>
	<83355d4f-efde-ba13-2480-22fbc4786940@gmx.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <83355d4f-efde-ba13-2480-22fbc4786940@gmx.de>
X-attached: unknown
User-Agent: Mutt/1.10.1 (2018-07-13)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 93.93.131.118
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
X-List-Received-Date: Fri, 19 Apr 2019 11:16:32 -0000

On Thu, Apr 18, 2019 at 05:14:58PM +0200, Heinrich Schuchardt wrote:
>On 4/18/19 12:41 PM, Daniel Kiper wrote:
>> On Wed, Apr 17, 2019 at 07:50:09AM +0200, Heinrich Schuchardt wrote:
>> > Since this commit a51f953f4ee8 ("mkimage: Align efi sections on 4k
>> > boundary") grubarm.efi crashes. Let's revert it.
>> 
>> Everywhere or on a specific machines?
>
>I observed the issue on a TinkerBoard (Rockchip RK3288 CPU) and on
>qemu-arm-system -machine virt with the current Debian Buster GRUB.

Nod. I've seen similar in a qemu VM and on a Beaglebone Black. Leif's
aware and promised me he'd look when he's back from his travels.

-- 
Steve McIntyre, Cambridge, UK.                                steve@einval.com
"This dress doesn't reverse." -- Alden Spiess


