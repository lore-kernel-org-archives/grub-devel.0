Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1e89pX-0006rY-Ab
	for mharc-grub-devel@gnu.org; Fri, 27 Oct 2017 14:58:07 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37701)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <m.radtke@uib.de>) id 1e85gl-0000Ak-Sz
	for grub-devel@gnu.org; Fri, 27 Oct 2017 10:32:49 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <m.radtke@uib.de>) id 1e85gg-0002rb-VK
	for grub-devel@gnu.org; Fri, 27 Oct 2017 10:32:47 -0400
Received: from mxh1.animate.de ([83.246.66.188]:51918)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <m.radtke@uib.de>) id 1e85gg-00019A-OB
	for grub-devel@gnu.org; Fri, 27 Oct 2017 10:32:42 -0400
Received: from [192.168.1.245] (unknown [93.95.133.18])
	(using TLSv1.2 with cipher AECDH-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by mxh1.animate.de (Postfix) with ESMTPS id 760389FBBE
	for <grub-devel@gnu.org>; Fri, 27 Oct 2017 16:31:24 +0200 (CEST)
Received: from localhost (localhost.localhost [127.0.0.1])
	by endian.uib.local (Postfix) with ESMTP id 3295E9C004C
	for <grub-devel@gnu.org>; Fri, 27 Oct 2017 16:31:24 +0200 (CEST)
X-Virus-Scanned: by Endian Firewall
Received: from groupware.uib.local (unknown [192.168.1.12])
	by endian.uib.local (Postfix) with ESMTP id 211D29C0043
	for <grub-devel@gnu.org>; Fri, 27 Oct 2017 16:31:23 +0200 (CEST)
Received: from [192.168.2.16] (unknown [192.168.2.16])
	by groupware.uib.local (Postfix) with ESMTPS id 1E62B58007D
	for <grub-devel@gnu.org>; Fri, 27 Oct 2017 16:31:23 +0200 (CEST)
To: grub-devel@gnu.org
From: Mathias Radtke <m.radtke@uib.de>
Subject: Mathcing the mac doesn't work
Message-ID: <c94cd8e3-f0d5-f9af-0896-3f9863c6f75e@uib.de>
Date: Fri, 27 Oct 2017 16:31:23 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.4.0
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 83.246.66.188
X-Mailman-Approved-At: Fri, 27 Oct 2017 14:58:06 -0400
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
X-List-Received-Date: Fri, 27 Oct 2017 14:32:49 -0000

Hi

I am currently trying to match the mac address in grub

regexp --set=3D1:m1 --set=3D2:m2 --set=3D3:m3 --set=3D4:m4 --set=3D5:m5 -=
-set=3D6:m6=20
'^([0-9a-f]{1,2})\:([0-9a-f]{1,2})\:([0-9a-f]{1,2})\:([0-9a-f]{1,2})\:([0=
-9a-f]{1,2})\:([0-9a-f]{1,2})'=20
"$net_default_mac"
set mac=3D${m1}-${m2}-${m3}-${m4}-${m5}-${m6}

I need them formated like 01-AF-FE-AF-FE-AF-FE.
However all I can see that 01------ is requested. It seems the matching=20
isn't working.

Can someone help me with the regexp ?
Cheers

--=20
Mathias Radtke


---
http://uib.de/de/support-schulung/schulung/

---
uib gmbh
Bonifaziusplatz 1B
55118 Mainz

Tel. 06131 / 27561-16 <phone:061312756116>
Fax  06131 / 27561-22 <phone:061312756122>

E-Mail: m.radtke@uib.de
Internet: www.uib.de

Gesch=C3=A4ftsf=C3=BChrer: dr. detlef oertel & erol ueluekmen
Handelsregister: Amtsgericht Mainz HRB 6942


