Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1eCBOs-0008PX-J3
	for mharc-grub-devel@gnu.org; Tue, 07 Nov 2017 16:27:14 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45497)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1eCBOq-0008PQ-M2
	for grub-devel@gnu.org; Tue, 07 Nov 2017 16:27:13 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1eCBOl-00083V-Ox
	for grub-devel@gnu.org; Tue, 07 Nov 2017 16:27:12 -0500
Received: from aserp1040.oracle.com ([141.146.126.69]:35312)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1eCBOl-00082C-Hs
	for grub-devel@gnu.org; Tue, 07 Nov 2017 16:27:07 -0500
Received: from aserv0021.oracle.com (aserv0021.oracle.com [141.146.126.233])
	by aserp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id vA7LR4Am012431
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 7 Nov 2017 21:27:04 GMT
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
	by aserv0021.oracle.com (8.14.4/8.14.4) with ESMTP id vA7LR3nE026496
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Tue, 7 Nov 2017 21:27:03 GMT
Received: from abhmp0013.oracle.com (abhmp0013.oracle.com [141.146.116.19])
	by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id vA7LR2tt009985;
	Tue, 7 Nov 2017 21:27:02 GMT
Received: from olila.local.net-space.pl (/10.175.252.151)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Tue, 07 Nov 2017 13:27:02 -0800
Date: Tue, 7 Nov 2017 22:26:58 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	"Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Subject: Re: [PATCH] ls: prevent double open
Message-ID: <20171107212658.GT12877@olila.local.net-space.pl>
References: <1508184672-164532-1-git-send-email-eric.snowberg@oracle.com>
	<CAEaD8JMmtoVXdVhooWv6DFkZxxeODyjE=-D1yRmscqgq=hakmw@mail.gmail.com>
	<CF489EC2-C22E-4964-B31F-6D849A7B53C1@oracle.com>
	<CAEaD8JO8jOK5O+XaFSVKBKs4VTyGb7gxptfsb-CuZ4t7Zp4w0w@mail.gmail.com>
	<F667102D-C83C-4BF4-9584-570B15B89899@oracle.com>
	<4ccce9c6-adb6-5711-519f-dc258e492ea9@physik.fu-berlin.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4ccce9c6-adb6-5711-519f-dc258e492ea9@physik.fu-berlin.de>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Source-IP: aserv0021.oracle.com [141.146.126.233]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
	[fuzzy]
X-Received-From: 141.146.126.69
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
X-List-Received-Date: Tue, 07 Nov 2017 21:27:13 -0000

On Tue, Nov 07, 2017 at 10:17:34PM +0100, John Paul Adrian Glaubitz wrote:
> Hi Daniel and Eric!
>
> Is there any progress on these patches?

Vladimir had some concerns. Sadly he was ill last week and I was going to
ping him this one. Vladimir? If he does not voice his opinion I will apply
this patch by the end of this week.

> May I suggest that we continue with the remaining SPARC patches first if
> there is still disagreement on the patches that have been posted so far?

I am OK with that.

> I fear that this will fall into oblivion again and we continue to be stuck
> with SILO :(.

Unfortunately I am swamped by two internal very pesky bugs and traveling
next week. So, if it is possible to post new patches in the second half
of November I will be very grateful.

> Please be assured that the Debian sparc64 porters are very happy to help
> with any issues that might arise with the patches, be it in the form of
> testing or helping to fix potential bugs.

Great!

> Your work is highly appreciated and much anticipated :).

Thanks!

Daniel

