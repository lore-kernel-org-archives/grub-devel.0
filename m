Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TGw7I-0006bj-Qi
	for mharc-grub-devel@gnu.org; Wed, 26 Sep 2012 14:13:48 -0400
Received: from eggs.gnu.org ([208.118.235.92]:38779)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1TGw7C-0006Nj-FH
	for grub-devel@gnu.org; Wed, 26 Sep 2012 14:13:48 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1TGw77-0005GP-RS
	for grub-devel@gnu.org; Wed, 26 Sep 2012 14:13:41 -0400
Received: from qmta03.westchester.pa.mail.comcast.net ([76.96.62.32]:44487)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1TGw77-0005GB-NN
	for grub-devel@gnu.org; Wed, 26 Sep 2012 14:13:37 -0400
Received: from omta22.westchester.pa.mail.comcast.net ([76.96.62.73])
	by qmta03.westchester.pa.mail.comcast.net with comcast
	id 3nsW1k0031ap0As53uDgpL; Wed, 26 Sep 2012 18:13:40 +0000
Received: from [192.168.1.145] ([24.9.205.42])
	by omta22.westchester.pa.mail.comcast.net with comcast
	id 3u971k00i0vQSkg3iu98G9; Wed, 26 Sep 2012 18:09:09 +0000
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0 (Apple Message framework v1283)
Subject: Re: [2.00] grub-install use on UEFI system?
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <506338A0.7090701@gmail.com>
Date: Wed, 26 Sep 2012 12:08:34 -0600
Content-Transfer-Encoding: quoted-printable
Message-Id: <10BDB000-AA1A-4445-9FD7-A5E1BECA4A48@colorremedies.com>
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
X-List-Received-Date: Wed, 26 Sep 2012 18:13:48 -0000


On Sep 26, 2012, at 11:17 AM, Vladimir '=CF=86-coder/phcoder' Serbinenko =
wrote:

> No. It just means that DIR has to be the ESP mountpoint. IT doesn't
> imply anything about where the .efi effectively lands.

That's the problem. The help for --boot-directory makes it clear where =
it will land. The entry for --efi-directory leaves it up to the =
imagination.

Chris Murphy


