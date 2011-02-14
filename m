Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ponhm-0002zk-Fg
	for mharc-grub-devel@gnu.org; Sun, 13 Feb 2011 20:58:22 -0500
Received: from [140.186.70.92] (port=48123 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ponhj-0002zS-O5
	for grub-devel@gnu.org; Sun, 13 Feb 2011 20:58:20 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <baisheng.wang.cn@gmail.com>) id 1Ponhi-0000bQ-SU
	for grub-devel@gnu.org; Sun, 13 Feb 2011 20:58:19 -0500
Received: from mail-iy0-f169.google.com ([209.85.210.169]:53872)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <baisheng.wang.cn@gmail.com>) id 1Ponhi-0000bK-KO
	for grub-devel@gnu.org; Sun, 13 Feb 2011 20:58:18 -0500
Received: by iyi20 with SMTP id 20so4787161iyi.0
	for <grub-devel@gnu.org>; Sun, 13 Feb 2011 17:58:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:date:message-id:subject:from:to
	:content-type; bh=/luhWHh1tc1/c9WQZfXFrkotiHCl6GPcmVD8JLCMzAk=;
	b=ikGLwX6yo0w7RZRW7BKU9zN57kd080E/sBKYpkwz6ojbp7ANqmEn70yFwGQdDKQwJS
	eOg0/JvqZHeAlL196qHupZtwJ/CAHTsq8VhlcOZQgtA51nn51U9vqLwGplpSJVaLC01W
	wE420xV2skr9NhbkE6KxMRwdpmbFYUhLcVTy4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=q/hBDct2hvb3Mz8ELlqDdKv5xrofzGtfalcGbu0h/OGKDJ++RsoCHdpLMFnzX7bLBO
	sg3IpxhM5Pqrg0HoxkAYD7i8yc9T67ZTzKcu+kN7Ya6Kj/+rPMxWC6syvxT/oJnL3DgJ
	/GIyvxQVNotOgQbKpPy8ZgS/ztkdxPH+lPIhM=
MIME-Version: 1.0
Received: by 10.42.173.199 with SMTP id s7mr4170524icz.272.1297648697124; Sun,
	13 Feb 2011 17:58:17 -0800 (PST)
Received: by 10.42.141.66 with HTTP; Sun, 13 Feb 2011 17:58:17 -0800 (PST)
Date: Mon, 14 Feb 2011 09:58:17 +0800
Message-ID: <AANLkTimsJMgvyARPVfkP1id-WzgWygW2wnge7zf3ppQi@mail.gmail.com>
From: Baisheng Wang <baisheng.wang.cn@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=90e6ba6e84eaa2a8ec049c3461f7
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.210.169
Subject: where GRUB is decompressed ?
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 14 Feb 2011 01:58:20 -0000

--90e6ba6e84eaa2a8ec049c3461f7
Content-Type: text/plain; charset=ISO-8859-1

Dear All,

In grub-1.98/kern/i386/pc/startup.S, it seems that the grub is decompressed
by _LzmaDecodeA to GRUB_MEMORY_MACHINE_DECOMPRESSION_ADDR which is defined
in include/grub/i386/pc/memory.h and its value is 0x100000. But the bzImage
is also loaded to 0x100000, so if the grub is overwritten by the bzImage ?

Thanks,
Baisheng

--90e6ba6e84eaa2a8ec049c3461f7
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Dear All,<br><br>In grub-1.98/kern/i386/pc/startup.S, it seems that the gru=
b is decompressed by _LzmaDecodeA to GRUB_MEMORY_MACHINE_DECOMPRESSION_ADDR=
 which is defined in include/grub/i386/pc/memory.h and its value is 0x10000=
0. But the bzImage is also loaded to 0x100000, so if the grub is overwritte=
n by the bzImage ?<br>
<br>Thanks,<br>Baisheng <br><br>

--90e6ba6e84eaa2a8ec049c3461f7--

