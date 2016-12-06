Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cEMtx-0007jD-JV
	for mharc-grub-devel@gnu.org; Tue, 06 Dec 2016 16:03:49 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60266)
	by lists.gnu.org with esmtp (Exim 4.71) (envelope-from <jflb@gmx.se>)
	id 1cEMtv-0007hO-4k
	for grub-devel@gnu.org; Tue, 06 Dec 2016 16:03:47 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jflb@gmx.se>) id 1cEMts-0007w3-29
	for grub-devel@gnu.org; Tue, 06 Dec 2016 16:03:47 -0500
Received: from mout.gmx.net ([212.227.15.15]:57627)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <jflb@gmx.se>) id 1cEMtr-0007vf-NW
	for grub-devel@gnu.org; Tue, 06 Dec 2016 16:03:43 -0500
Received: from [78.240.252.198] by 3capp-mailcom-bs08.server.lan (via HTTP);
	Tue, 6 Dec 2016 22:03:39 +0100
MIME-Version: 1.0
Message-ID: <trinity-7abc752f-131c-4917-a665-834ba7258f49-1481058219089@3capp-mailcom-bs08>
From: "Jean-Francois Le Breton" <jflb@gmx.se>
To: grub-devel@gnu.org
Subject: edif / create files from a grub module
Content-Type: text/html; charset=UTF-8
Date: Tue, 6 Dec 2016 22:03:39 +0100
Importance: normal
Sensitivity: Normal
X-Priority: 3
X-Provags-ID: V03:K0:wvMm8Y0ZLkMrClavCtmF6gkkTYwMOHs86ux1DppxJFB
	If87ZjKrcu7ZnmvR8Qs7axMihAKcc+ygCuaPTMaFbZ5w3LWHXU
	vOuFz4tlZJRErwFhxH0NCnIBBwQAolpt0u9/Cu4bqhfLyG/Lbg
	0Je8bHXln4LbLxEGZsoKXLhlJZP80Tr+ioEpZ2Hy93JxTMPsJH
	gFv17ZOhnB5jNCVB2p2/SvPvO8Cr+1M8PIi1d6lELRC6jV5sUs
	8frPqf/Nh/K9mNgchlOTeIUBJv/Vrq7LC/tCIOQlEtgU2OlO3J
	QS/Su2kk4OaokO1sRvu6PtkZsfR
X-UI-Out-Filterresults: notjunk:1;V01:K0:M6lL6DaVeDk=:3qkqcpmtiR+rbow5xyljMd
	MFo011sfdIoal+HBGM6KxB68+iMBHjZyQKOvyW0PSfSS8y4ylP9AhibX2troD1UXO3xM9PHTB
	//1bzWafvWR/kmPT5wwdrCiaobJ37Msvpk5T4hip/Gng7/BdjxrqpEnuxfYdMFXugz8tEt/IB
	o3ebpOhRDaT3uV4SA5E3kbn5b35cXYjAfgMq1748nUIL+2N48xdaVfEhORJp+4Q9AEGZJdR5g
	6ya5asIDeadbUd7WruF5XoAr7Ge1/uux12SQuS6ZR8lhUXXmjV+QX/KSCkluDdWqainOr/4+8
	ps5dwZ3zRv75SRlbTPpsF3VqipAoxMmWgV3wDf/75Bl1/lhEFnCupD32sMw1RHpl5n7dQOvBC
	UgFCW7/ZxvYJC+tJS6KxZQ7OmbnudNikaWmZ+6r/NsbSHhQNOE4eMradX9e2AlBwrMHPNaKmM
	I2PjSbJ/fw==
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 212.227.15.15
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
X-List-Received-Date: Tue, 06 Dec 2016 21:03:48 -0000

<html><head></head><body><div style="font-family: Verdana;font-size: 12.0px;"><div>Hello,</div>

<div>&nbsp;</div>

<div>&nbsp;&nbsp;&nbsp; I would like to add some checks and modifications to the Linux command line before booting the OS.</div>

<div>&nbsp;&nbsp;&nbsp; So I am considering writing a grub module which will modify some grub.cfg parameters according to data retreived somewhere on dedicated hardware.</div>

<div>&nbsp;&nbsp;&nbsp;&nbsp; I just realized that it was not possible to write files (on EFI partition or EXT4 partition).</div>

<div>&nbsp;&nbsp;&nbsp;&nbsp; Is there an available patch to allow file modifications ?&nbsp;</div>

<div>&nbsp;&nbsp;&nbsp;&nbsp; I am using grubx64.efi + my module.</div>

<div>&nbsp;</div>

<div>Thanks,</div>

<div>&nbsp;</div>

<div>Jean-Francois</div>

<div class="signature">&nbsp;</div></div></body></html>

