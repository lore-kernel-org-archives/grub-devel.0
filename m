Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KQVG3-0006ZY-HV
	for mharc-grub-devel@gnu.org; Tue, 05 Aug 2008 18:43:59 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KQVFz-0006U2-JO
	for grub-devel@gnu.org; Tue, 05 Aug 2008 18:43:55 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KQVFy-0006T7-SM
	for grub-devel@gnu.org; Tue, 05 Aug 2008 18:43:55 -0400
Received: from [199.232.76.173] (port=51596 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KQVFy-0006Ss-Mr
	for grub-devel@gnu.org; Tue, 05 Aug 2008 18:43:54 -0400
Received: from relay00.pair.com ([209.68.5.9]:3163)
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <dkg@fifthhorseman.net>) id 1KQVFy-0007t1-6Y
	for grub-devel@gnu.org; Tue, 05 Aug 2008 18:43:54 -0400
Received: (qmail 27865 invoked from network); 5 Aug 2008 22:43:51 -0000
Received: from unknown (HELO squeak.fifthhorseman.net) (unknown)
	by unknown with SMTP; 5 Aug 2008 22:43:51 -0000
X-pair-Authenticated: 216.254.116.241
Received: by squeak.fifthhorseman.net (Postfix, from userid 1000)
	id 8F26B2CF84; Tue,  5 Aug 2008 18:43:50 -0400 (EDT)
To: Grub 2 Development List <grub-devel@gnu.org>
From: Daniel Kahn Gillmor <dkg@fifthhorseman.net>
Face: iVBORw0KGgoAAAANSUhEUgAAADAAAAAwBAMAAAClLOS0AAAAAXNSR0IArs4c6QAAABtQTFRF
	Y3MvEhIOLCUeRzkvZU5Bk3FgqG5iwpN+3KuY6yKk5wAAAAF0Uk5TAEDm2GYAAAHtSURBVDjLZZNB
	lqIwEIbTOnMA4hzABHqvSdg7JPTa90zkAi1uZzEYbwDH7j+QKGJtgPqq6q9UBUIIWUuWzYx/kmgr
	MfdnNE9gnkBDSgKazgCnjO4iqFLx6cHodvL/EhlqsQfIsiiyoqEUZQA0RkzgIxYPynTsI4pEv5TG
	yLya1Rr9hfP3YfDOjsXkCPBKVR38IF3FYMVYaw9g3ASGzu4RuDmkjDoBpDw0FkADfM7BMAF/wvfu
	CRrvJ78/IYMkkJVuAv0chG2UTdToPU6yeYCneO8cy4onMMY1w3hyqVhsiugwWs5ljXAhJWdZ3Mea
	Yc0YYO07Z5yze3qIi5JsE/zO951V1lXqGFer9B9T6gbg1pX/6+orAfNdWNRw1963F3upmn8J2MKZ
	88Vd/fXWthft0vWxAOfWAwTrjE2gU9K1fgRDAH8T+C1EDXAGuAOU+gEqEabbQiPMSqWLiCMKlcDg
	T+rwAEQUAdz7Nqy2ePrJKnf+FgAkqlkCIZsag73eIG/5cQ6wEEzLKudt/gKyUmPwArPXcwnsPRec
	55zzotq+gD3nAtGC5+JFmwhamK/22+j8VRs/jzItJmsWEliv0iDGLCSCuhxtv1uAiqLZ0PBxAdYU
	veZS5GRpiOeS8+0bWAEAvvnJmgd7T5hq8WdPP/xqtePvshO+AAAAAElFTkSuQmCC
Date: Tue, 05 Aug 2008 18:43:43 -0400
Message-ID: <87tzdzjd5s.fsf@squeak.fifthhorseman.net>
User-Agent: Gnus/5.11 (Gnus v5.11) Emacs/22.2 (gnu/linux)
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="=-=-=";
	micalg=pgp-sha1; protocol="application/pgp-signature"
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: grub-ieee1275 on powerpc says "DEFAULT CATCH!" and then drops me
	into Open Firmware
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 05 Aug 2008 22:43:55 -0000

--=-=-=
Content-Transfer-Encoding: quoted-printable

Hey folks--

I'm trying to create a grub-based rescue USB stick for PowerPC
machines.

I've successfully gotten one machine to boot to this device, and grub
can see both the USB disk itself and the onboard (ide) HD.

However, when i try to load a linux kernel from either disk, i get an
error:

grub> linux (hd)/boot/vmlinux-2.6.25-2-powerpc
DEFAULT CATCH!, code=3D300 at %SRR0: 00013ae4 %SRR1: 00003030

(this is from my scribbled notes, not from a serial console,
unfortunately).

at this point, i get dropped to openfirmware, but it's in a
sufficiently weird state that even "mac-boot" doesn't work for me.  If
i reboot the machine, i can boot normally (via ofboot/yaboot
combination off of onboard disk).

This is with 1.96+20080724-5 and the kernel from debian lenny.

The machine in question is an old iBook (clamshell model) with 96M of
RAM, described by lshw as:

    product: iBook (first generation)
    vendor: Copyright 1983-1999 Apple Computer, Inc. All Rights Reserved

Any thoughts about what i might need to do to get grub to boot a linux
kernel properly?  Should i try to load something different from grub?

Regards,

        --dkg

0 clam:~# cat /proc/cpuinfo=20
processor	: 0
cpu		: 740/750
temperature 	: 54-56 C (uncalibrated)
clock		: 299.999997MHz
revision	: 131.0 (pvr 0008 8300)
bogomips	: 33.15
timebase	: 16644650
platform	: PowerMac
machine		: PowerBook2,1
motherboard	: PowerBook2,1 MacRISC Power Macintosh
detected as	: 64 (iBook (first generation))
pmac flags	: 0000000d
L2 cache	: 512K unified
pmac-generation	: NewWorld
0 clam:~#=20

--=-=-=
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.9 (GNU/Linux)

iQIVAwUBSJjXn8zS7ZTSFznpAQLeag//X9yfqxq2dQWChPBLNFmkFPaKndFxOp6A
KxJCZbZo1MJAnjWYIBz3dQVuXvgtfvKdYqfzGn+RhPbl9zocmr4q5bc5U4pS/KYR
epQddW0U/QOp915q3YqzRxHKvA8Fryp867Gw1+5sU9mKIUYEbdU38ya5p9TAB9QZ
uW+RHuoZTWBD4KVJ1WgWZydURpKEgFxCDDo30ALE0D5aKVPaz9AvV3rsNEHdpqXA
rH5Mn190KvA3oO1+vM5UkBThjlq1eDtkvU0cfO7rx53yc0DQELhE4pmQ0J4cbVKo
chRHpfucXjjccne40qhogEzptWHM44oHQXv0Vy+DHCeDY9XHGU0QWcTUhOsy08Rf
4QljmqPYq8Czu6Tn9uhtDrThXgdshAMUK1Zv97vvrA8+INOuWFYp9jfdMjuYLweh
2BDSXAWYKVao+7RpqJsY4nA1SffiwcA89bZ9Y6sYHaMrwIEsWsrvQ/7AQ5avvAIQ
/Uwpt0J5bIoGZYEj/J0UkovP/IA5yHFAsB0ZwX7I5rPIMw2FMopdaVNS0VCc5SIE
btdL9hhMZJtdNysO8L87dsT+n2WEy7ziUPExHpGNLba3AdGvQVcpPCQPA1GYiAgk
5hIvCKZ8qj7BddL+Qwsd+UgSeIMYwI6Dg3/IMQxWDxIV9tlU2Fhnz0Q+6c9/qSFw
aJrQcPAgY4g=
=Elf5
-----END PGP SIGNATURE-----
--=-=-=--


