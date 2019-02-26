Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gyesY-0003Sn-TY
	for mharc-grub-devel@gnu.org; Tue, 26 Feb 2019 10:42:46 -0500
Received: from eggs.gnu.org ([209.51.188.92]:46652)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <93sam@debian.org>) id 1gyesX-0003RC-9g
	for grub-devel@gnu.org; Tue, 26 Feb 2019 10:42:45 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <93sam@debian.org>) id 1gyesV-00060n-Kp
	for grub-devel@gnu.org; Tue, 26 Feb 2019 10:42:45 -0500
Received: from cheddar.halon.org.uk ([93.93.131.118]:33998)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <93sam@debian.org>) id 1gyesT-0005og-A1
	for grub-devel@gnu.org; Tue, 26 Feb 2019 10:42:43 -0500
Received: from bsmtp by cheddar.halon.org.uk with local-bsmtp (Exim 4.89)
	(envelope-from <93sam@debian.org>)
	id 1gyesA-0007tc-Ba; Tue, 26 Feb 2019 15:42:22 +0000
Received: from steve by tack.einval.org with local (Exim 4.92-RC6)
	(envelope-from <93sam@debian.org>)
	id 1gyerT-0001y0-Re; Tue, 26 Feb 2019 15:41:39 +0000
Date: Tue, 26 Feb 2019 15:41:39 +0000
From: Steve McIntyre <93sam@debian.org>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Leif Lindholm <leif.lindholm@linaro.org>, grub-devel@gnu.org
Subject: Re: [PATCH] grub-install: check for arm-efi as a default target
Message-ID: <20190226154134.GB6811@tack.einval.com>
References: <20190221114110.z5nm5zhoyr3q5ngh@bivouac.eciton.net>
	<20190221144611.27440-1-93sam@debian.org>
	<20190221150426.kyjti5rezgvty56o@bivouac.eciton.net>
	<20190221153132.ofb47rq3gjfpuxpo@tomti.i.net-space.pl>
	<20190226132721.cgmluvr2mddyhday@bivouac.eciton.net>
	<20190226145547.5qgqvkx4wxnar5ff@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190226145547.5qgqvkx4wxnar5ff@tomti.i.net-space.pl>
X-attached: none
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
X-List-Received-Date: Tue, 26 Feb 2019 15:42:46 -0000

On Tue, Feb 26, 2019 at 03:55:47PM +0100, Daniel Kiper wrote:
>On Tue, Feb 26, 2019 at 01:27:21PM +0000, Leif Lindholm wrote:
>>
>> As pointed out by Colin on IRC - it appears you have pushed Steves
>> original submission rather than the revised one which I gave my R-b
>> for.
>>
>> Could you address?
>
>Argh... Addressed. Sorry for the confusion. I took first email from
>the thread by mistake. Folks, next time please send new patches as
>not a reply to. Just create new threads.

ACK, will do!

-- 
Steve McIntyre, Cambridge, UK.                                steve@einval.com
"You can't barbecue lettuce!" -- Ellie Crane


