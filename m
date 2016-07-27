Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bSdu4-0005nN-Q8
	for mharc-grub-devel@gnu.org; Thu, 28 Jul 2016 01:30:40 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48259)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rjw@rjwysocki.net>) id 1bSYUZ-0004dl-4R
	for grub-devel@gnu.org; Wed, 27 Jul 2016 19:44:00 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <rjw@rjwysocki.net>) id 1bSYUW-0003Lr-0l
	for grub-devel@gnu.org; Wed, 27 Jul 2016 19:43:59 -0400
Received: from cloudserver094114.home.net.pl ([79.96.170.134]:51480)
	by eggs.gnu.org with smtp (Exim 4.71)
	(envelope-from <rjw@rjwysocki.net>) id 1bSYUV-0003Kc-QO
	for grub-devel@gnu.org; Wed, 27 Jul 2016 19:43:55 -0400
Received: from 217.96.254.150.ipv4.supernova.orange.pl (217.96.254.150) (HELO
	vostro.rjw.lan)
	by serwer1319399.home.pl (79.96.170.134) with SMTP (IdeaSmtpServer
	v0.80.3) id 5a6660a95bf2e0a8; Thu, 28 Jul 2016 01:43:51 +0200
From: "Rafael J. Wysocki" <rjw@rjwysocki.net>
To: Lukas Wunner <lukas@wunner.de>
Cc: linux-efi@vger.kernel.org, Matt Fleming <matt@codeblueprint.co.uk>,
	linux-kernel@vger.kernel.org, Andreas Noever <andreas.noever@gmail.com>,
	Pierre Moreau <pierre.morrow@free.fr>, reverser@put.as,
	grub-devel@gnu.org, x86@kernel.org,
	Aleksey Makarov <aleksey.makarov@linaro.org>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	Mika Westerberg <mika.westerberg@linux.intel.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Subject: Re: [PATCH 0/6] Apple device properties
Date: Thu, 28 Jul 2016 01:48:56 +0200
Message-ID: <1493376.2sRvJz6u6v@vostro.rjw.lan>
User-Agent: KMail/4.11.5 (Linux/4.5.0-rc1+; KDE/4.11.5; x86_64; ; )
In-Reply-To: <cover.1469616641.git.lukas@wunner.de>
References: <cover.1469616641.git.lukas@wunner.de>
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 79.96.170.134
X-Mailman-Approved-At: Thu, 28 Jul 2016 01:30:39 -0400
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
X-List-Received-Date: Wed, 27 Jul 2016 23:44:00 -0000

On Wednesday, July 27, 2016 01:20:41 PM Lukas Wunner wrote:
> Apple EFI drivers supply device properties which are needed to support
> Macs optimally.
> 
> This series extends the efistub to retrieve the device properties before
> ExitBootServices is called (patch [1/6]). They are assigned to devices
> in an fs_initcall (patch [5/6]). As a first use case, the Thunderbolt
> driver is amended to take advantage of the Device ROM supplied by EFI
> (patch [6/6]).

Can you please CC the whole series to linux-acpi for easier/better review?

Thanks,
Rafael


