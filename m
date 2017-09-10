Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dr7Th-0006mY-Aw
	for mharc-grub-devel@gnu.org; Sun, 10 Sep 2017 15:01:09 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48683)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <scdbackup@gmx.net>) id 1dr7Te-0006l0-Nj
	for grub-devel@gnu.org; Sun, 10 Sep 2017 15:01:07 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <scdbackup@gmx.net>) id 1dr7Ta-00027d-Se
	for grub-devel@gnu.org; Sun, 10 Sep 2017 15:01:06 -0400
Received: from mout.gmx.net ([212.227.15.18]:53914)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <scdbackup@gmx.net>) id 1dr7Ta-00027A-IR
	for grub-devel@gnu.org; Sun, 10 Sep 2017 15:01:02 -0400
Received: from scdbackup.webframe.org ([91.8.165.231]) by mail.gmx.com
	(mrgmx001 [212.227.17.190]) with ESMTPSA (Nemesis) id
	0LyEJp-1dKvph0for-015bIt for <grub-devel@gnu.org>;
	Sun, 10 Sep 2017 21:01:00 +0200
Date: Sun, 10 Sep 2017 21:01:05 +0200
From: "Thomas Schmitt" <scdbackup@gmx.net>
To: grub-devel@gnu.org
Subject: What GPL requirements are implied by publishing an ISO with GRUB
	binaries ?
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <26009756064461301102@scdbackup.webframe.org>
X-Provags-ID: V03:K0:bIrIWJlhI6BBkOuP0NtGba1A1d1/U/RyuHbB/FTNoBVFrz1Zh3H
	XN3CKPdXupYJS8OQVUxHdRS2JN2U/jMEKXj2glEGk+Qyo5gbpi2L8UATB84G9PJ+xBtdHaM
	y5SwCU+FULp+oQtfYM3gPqtnJksGx+ph7dW6kGs7wTwswJolqVsnHeNZlVoz4OgPVCIxdLk
	mitqa7Oz4xrThCOolmjtQ==
X-UI-Out-Filterresults: notjunk:1;V01:K0:o7+4ETGlrVw=:O4xdUn2HOKdZe+M/BgKDyn
	1sQ6iqsWQE8WTwgQynLO2h9E8dnSxcU0GSNzirJHLRYvXrtbSwEWUyzu0ClbfhEE5Ag8ZTOHk
	l/DS10trZq0DrhKJxutru9uwbw6DZWFTa4jpasm7cVZxGjUGsDlcNnrrLQ34uHJec8hQNYgG7
	6Es4/ARYJbe73dV2HP0g9aPdrlH1dZ6tOAWlWiN0mIQ/4T9gqpTGsthPL8KpLA/x0iMoINnLq
	xMQOdgp4m5ogDutIB7LeBw6AEFldhwsk7gxUEc0MXE2MRLSDzilaHiIRHdaEqeduByUZZbDmg
	vdwqwUptLBv0PBuTuKk7iASA9IPFoIH/0J0kIDM/6V5sLg63hGPAgLf+uqKAcg9Aq2ans5gwq
	DtitDmULDJpyOw5PE3TShcFcp33TrIFOMXzo9HzeCHjETiiaypv0vr7MEZbvANsmduC8hdFrW
	GoQY2KYJZHsZ+msPAfMpfEjN0Ar+P8tBcVquOgwL3v50MA9hNcKBpoZFDaxdUAU5qLH9Z6Hf/
	arImLke6BdnBBE7Lr86oVRRDUreDy1xJd5Q9V0C0kx7umM9yCftZ7omTUueR8gJ73nIWwPmex
	ObxcEtQJeegRotEBB6BVRZACJrd8AeZagC6eOTym1/PE+IesbH7AErj5b7p74MpU69rjtnsAK
	1UZUMTQDDF8MBcahLF5YsSjzHMDE07dPVN3H5B7EvMHGOZIRpTmT7cSgXOm4zfIUlfMOnzMqT
	yaV2tK8ht7N3Y14MkOmI1WV1opXK+fHsJK+4MnC+GHsM1xoqBXzZbxq/fQPz5oCAuGJrsD+Aq
	AGwWBcBvwmEy6hWt23uzKOf0dz7UgSF3YECZzx83Kf1AicFO4E=
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 212.227.15.18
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
X-List-Received-Date: Sun, 10 Sep 2017 19:01:07 -0000

Hi,

i read on
  http://wiki.osdev.org/Bare_Bones#Building_a_bootable_cdrom_image
a cumbersome interpretation of GRUB's GPL for the case of publishing an ISO
with GRUB boot equipment. (See quote below.)

Is it really necessary to keep and publish the source package of the
binary distro package if the ISO contains such distro binaries ?
Is it really necessary to make and publish a GRUB release if binaries
stem from source versions from git repo ?

Is there no easier way to comply to GPL by giving a sufficient id string
of the used GRUB version ?
(Can GRUB binaries inside the ISO tell their exact git version ?
 Would the GRUB project consider GPLv3 fulfilled for an unmodified version
 from git by just pointing to the newest (thus better) git version ?)

If a publisher of grub-mkrescue made ISOs needs to actively fulfill GPL
demands, then this should be mentioned well visibly in
  https://www.gnu.org/software/grub/manual/grub/html_node/Making-a-GRUB-bootable-CD_002dROM.html#Making-a-GRUB-bootable-CD_002dROM


Quote from wiki.osdev.org
------------------------------------------------------------------
Warning:
[...]
The GPL requires you publish the source code corresponding to the bootloader.

You need to get the exact source package corresponding to the GRUB package
you have installed from your distribution, at the time grub-mkrescue is
invoked (as distro packages are occasionally updated). You then need to
publish that source code along with your ISO to satisfy the GPL.

Alternative, you can build GRUB from source code yourself. Clone the latest
GRUB git from savannah (do not use their last release from 2012, it's
severely out of date). Run autogen.sh, ./configure and make dist. [...]
ensure its grub-mkrescue program is used to produce your iso. Then publish
the GRUB tarball of your own making [...].
------------------------------------------------------------------
End of quote.

In general i'd be interested in correction proposals. Some statements
are obviously outdated or wrong, like the one about the youngest release.
Something more future-proof should be stated instead.


Have a nice day :)

Thomas


