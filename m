Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TBovY-0007tU-J5
	for mharc-grub-devel@gnu.org; Wed, 12 Sep 2012 11:32:32 -0400
Received: from eggs.gnu.org ([208.118.235.92]:39614)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1TBovS-0007sJ-MV
	for grub-devel@gnu.org; Wed, 12 Sep 2012 11:32:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1TBovJ-0008GV-A9
	for grub-devel@gnu.org; Wed, 12 Sep 2012 11:32:26 -0400
Received: from qmta14.emeryville.ca.mail.comcast.net ([76.96.27.212]:32802)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1TBovJ-0008Fs-3v
	for grub-devel@gnu.org; Wed, 12 Sep 2012 11:32:17 -0400
Received: from omta12.emeryville.ca.mail.comcast.net ([76.96.30.44])
	by qmta14.emeryville.ca.mail.comcast.net with comcast
	id yEdS1j00F0x6nqcAEFYEiB; Wed, 12 Sep 2012 15:32:14 +0000
Received: from [192.168.1.145] ([24.9.205.42])
	by omta12.emeryville.ca.mail.comcast.net with comcast
	id yFYC1j00n0vQSkg8YFYDkz; Wed, 12 Sep 2012 15:32:14 +0000
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0 (Apple Message framework v1278)
Subject: Re: Grub with LUKS support: Passing a reference to the decrypted
	filesystem to the "linux" command
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <50502008.9020701@gmail.com>
Date: Wed, 12 Sep 2012 09:32:12 -0600
Content-Transfer-Encoding: quoted-printable
Message-Id: <4DD2CC25-5261-41B8-BE28-1115A52FEA05@colorremedies.com>
References: <5hafxin601eeac13md39jisn.1347194040233@email.android.com>,
	<COL111-W5918EC97EB7D012F60EC1890AD0@phx.gbl>
	<COL111-W60F59184E1AE2A7224166390920@phx.gbl>
	<50502008.9020701@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.1278)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 76.96.27.212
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
X-List-Received-Date: Wed, 12 Sep 2012 15:32:31 -0000


On Sep 11, 2012, at 11:39 PM, Vladimir '=CF=86-coder/phcoder' Serbinenko =
wrote:

> Linux simply doesn't have such a way. You need to get Linux guys to =
add
> it first. Or to do something with initramfs.

There may be some confusion between encrypted /boot and "secure boot" =
and "trusted boot". There isn't anything particularly private or secret =
about the contents of /boot so encryption doesn't seem to be indicated. =
But there's some legitimacy to concerns about whether the code being =
booted is valid (from the user's perspective).

Chris Murphy


