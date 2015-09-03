Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZXVsP-0006gh-1U
	for mharc-grub-devel@gnu.org; Thu, 03 Sep 2015 10:52:33 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56424)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <deffo@gmx.de>) id 1ZXTxf-0006rd-Bb
	for grub-devel@gnu.org; Thu, 03 Sep 2015 08:49:52 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <deffo@gmx.de>) id 1ZXTxc-0000A8-5i
	for grub-devel@gnu.org; Thu, 03 Sep 2015 08:49:51 -0400
Received: from mout.gmx.net ([212.227.15.15]:50068)
	by eggs.gnu.org with esmtp (Exim 4.71) (envelope-from <deffo@gmx.de>)
	id 1ZXTxb-00009m-S4
	for grub-devel@gnu.org; Thu, 03 Sep 2015 08:49:48 -0400
Received: from [78.43.42.110] by 3capp-gmx-bs12.server.lan (via HTTP); Thu,
	3 Sep 2015 14:49:45 +0200
MIME-Version: 1.0
Message-ID: <trinity-de97546c-0cce-49aa-8b77-d0a45f60d9b8-1441284585418@3capp-gmx-bs12>
From: deffo@gmx.de
To: grub-devel@gnu.org
Subject: Where in GRUB2 source code is the handover/jump to kernel code on x86?
Content-Type: text/html; charset=UTF-8
Date: Thu, 3 Sep 2015 14:49:45 +0200
Importance: normal
Sensitivity: Normal
X-Priority: 3
X-Provags-ID: V03:K0:7ePy4jIq5lUCOjC9g8hh1m+2MYo/tgAyK+BlMqKtH8q
	jv4LLm4U9lBPua8Q28SeZRzvNKsPh1G5jtI6wYNKC3otY0hpPu
	CadTvNgXZ+kZ05Rp67n1u972iK99Iaq2n4ZbsTwzqO6XpPmv9R
	UreMexxrNRRxkqqx24K6bOjDdXVu8z3Gv6ZB74bbvfGtFyU/2x
	AFPXfUmO8Bk/PYz1lOwPBG0fwCwM3HxTlmyLGiYfMZowayXn3m
	QmJCdA0+I5CHh9d+eFTd/SRgS0tZ1L32KzdgF1i6ie7AuPVb0w lSynek=
X-UI-Out-Filterresults: notjunk:1;V01:K0:VUtLGDJHHsY=:WatxUTO/UStF8XgrBP19qo
	ZFOmg9SW/tqesYKB6QvObgNhvex7XcA4qjqqvbNkdZzGX+FeO4Cd96Uej+w7diwadMyAJzIMw
	rNQ5FhSmGJsL45k0ko/3R0TccyWAP1XMiLJjfhVPtmoJ5cBh3s+ZKn9b3oPw8UyPS/oRUll+7
	n8Non+WcFvPr0ooLbfrX0gnWIHU642QlzzPU/ZYLPU+XJtVNszDaWBRDzsW0sAPxhJzSnD40D
	3NnpEdPtvstzo7zGS2EVXcFgp/dWTvWARp+BxRBDbKVj0YoEsxa8wLm7axxn0PLBiWqdl2oWg
	2lb4kdgCvWAjIysApRHsN9MRKt4jNHmiZn+tN9rqpb2jTLddfGeb438DY6KNEde1pOAnXLeIV
	MM24xqZ7OM1lhVHmx2DXUsS53a3b5Q9ub8Mrxgwy1LP9HNLHfxSA/FE4vIk/u3WdS/vuPe9vP
	htIy+zoo/g==
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 212.227.15.15
X-Mailman-Approved-At: Thu, 03 Sep 2015 10:52:31 -0400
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
X-List-Received-Date: Thu, 03 Sep 2015 12:49:52 -0000

<html><head></head><body><div style="font-family: Verdana;font-size: 12.0px;"><div>I&#39;m looking for the line of code where GRUB2 finally jumps to kernel code and thus hands over execution on x86 systems? I guess it&#39;s in an assembler file since this is very low architecture stuff. I looked at the source files in /grub-core/boot/i386/pc/*.S and found a JMP in boot.S at line 455 but kernel_address could be the address of the GRUB2 kernel in memory and not the linux kernel.</div>

<div>&nbsp;</div>

<div>Thanks in advance!</div></div></body></html>

