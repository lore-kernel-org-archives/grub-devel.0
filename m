Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TGwab-0004s5-SS
	for mharc-grub-devel@gnu.org; Wed, 26 Sep 2012 14:44:05 -0400
Received: from eggs.gnu.org ([208.118.235.92]:36023)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1TGwaZ-0004px-W7
	for grub-devel@gnu.org; Wed, 26 Sep 2012 14:44:04 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1TGwaY-0000xz-U3
	for grub-devel@gnu.org; Wed, 26 Sep 2012 14:44:03 -0400
Received: from qmta03.westchester.pa.mail.comcast.net ([76.96.62.32]:42841)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1TGwaY-0000xq-QC
	for grub-devel@gnu.org; Wed, 26 Sep 2012 14:44:02 -0400
Received: from omta03.westchester.pa.mail.comcast.net ([76.96.62.27])
	by qmta03.westchester.pa.mail.comcast.net with comcast
	id 3m6k1k0040bG4ec53uk6oM; Wed, 26 Sep 2012 18:44:06 +0000
Received: from [192.168.1.145] ([24.9.205.42])
	by omta03.westchester.pa.mail.comcast.net with comcast
	id 3ues1k00U0vQSkg3Puet6y; Wed, 26 Sep 2012 18:38:53 +0000
Content-Type: text/plain; charset=us-ascii
Mime-Version: 1.0 (Apple Message framework v1283)
Subject: Re: [2.00] grub-install use on UEFI system?
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <1348683759.1735.4.camel@opensuse.site>
Date: Wed, 26 Sep 2012 12:39:01 -0600
Content-Transfer-Encoding: quoted-printable
Message-Id: <02C28A6B-C84C-46A3-BE5E-CA894A43363C@colorremedies.com>
References: <CAHCtW1j=H5WRXSvoCgst5mtYnAcXH_Pa-HWz==T5TCjoUXeTvQ@mail.gmail.com>
	<CAO3UsUSR_5jgFQ5wd_72rcQSZkaeQDVBHpv7gYMcu4Kpax5R5Q@mail.gmail.com>
	<CAHCtW1gR7bWUes-P-UoOtGuatff9Q5fh53PCnYEysKZWWq-7rg@mail.gmail.com>
	<2454CB9A-1CA0-4A60-95E8-10CF0A1975EB@colorremedies.com>
	<CAHCtW1goPzO4ZNhazGAi9WfO-gKsXTuXdz6X5U4DnsZHDeWzqw@mail.gmail.com>
	<50629EE1.1080000@gmail.com>
	<CAHCtW1i8RsBuEa3KVmxbxrSYY_BaxW-fQDoh_tQuWH4m1bvFFQ@mail.gmail.com>
	<5062C6E7.5050603@gmail.com>
	<98A9D87A-00D2-4F55-8A1D-ED0B5023F87A@colorremedies.com>
	<506338A0.7090701@gmail.com>
	<10BDB000-AA1A-4445-9FD7-A5E1BECA4A48@colorremedies.com>
	<1348683759.1735.4.camel@opensuse.site>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.1283)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 76.96.62.32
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
X-List-Received-Date: Wed, 26 Sep 2012 18:44:05 -0000


On Sep 26, 2012, at 12:22 PM, Andrey Borzenkov wrote:

> One problem is, where it lands depends on whether it is removable
> install or not and whether distributor is set or not. How you describe
> it in single help line? It rather belongs to grub documentation.

It would be useful in the --help version to note if it's required or not =
on UEFI systems. Right now it's ambiguous if it's a necessary option or =
not. If the landing place of grub.efi is variable, merely say "grub.efi =
installation location depends on destination device and distribution".

And yes, it rather belongs to grub documentation which is why I find it =
hilarious a GRUB developer is writing RTFM when well prior to that it =
should be WTFM. The GRUB manual is a C.F. of mayhem and obscurity as it =
is, but it's a waste land of nothingness when it comes to UEFI. So RTFM? =
That's pure GRUB comedy. Maybe it's an inside joke to tell people to go =
read non-existent documentation.

Chris Murphy


