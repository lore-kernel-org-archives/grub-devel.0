Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PnTYh-0004ZB-5y
	for mharc-grub-devel@gnu.org; Thu, 10 Feb 2011 05:15:31 -0500
Received: from [140.186.70.92] (port=58074 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PnTYf-0004XZ-20
	for grub-devel@gnu.org; Thu, 10 Feb 2011 05:15:29 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <baisheng.wang.cn@gmail.com>) id 1PnTYX-000241-LT
	for grub-devel@gnu.org; Thu, 10 Feb 2011 05:15:23 -0500
Received: from mail-iy0-f169.google.com ([209.85.210.169]:64352)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <baisheng.wang.cn@gmail.com>) id 1PnTYX-00023p-II
	for grub-devel@gnu.org; Thu, 10 Feb 2011 05:15:21 -0500
Received: by iyi20 with SMTP id 20so1247105iyi.0
	for <grub-devel@gnu.org>; Thu, 10 Feb 2011 02:15:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:date:message-id:subject:from:to
	:content-type; bh=5YD3WH7vCY7YD9p11QctZc/EyN7LvcsaEpuDPO8vqsA=;
	b=nRbjiVcrTRkAlbJr/tD49jWSCozpWwIHqiivof1OwBjSa51MYYxtv7lXyiMDsLJafX
	Wul8N7uowjzlIku1FJL+ZEBmbicA/B58h+Mvu7K5F2rXupZU7gc7/WfeuwknzT5PyD4C
	KfbNf3IG3wWMT0R58SS/+N6JwvRVleBG5YteI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=g+Xi0OD/PYH2Gu03L72t1evnKm2dxuPChK4tux67yZqj9/9gAldX6apSadS3eupFC9
	CcyxEbKU0OFmnEcpEmHvhqy1tTTzIYuWNn1M/fpDMcG+8sVFiOenlIIFhV1fnZiDviFD
	gE8aHJAX9iaIc9fq8E+FPzgHfkATwSFB0Hsl8=
MIME-Version: 1.0
Received: by 10.42.220.132 with SMTP id hy4mr23453068icb.83.1297332920781;
	Thu, 10 Feb 2011 02:15:20 -0800 (PST)
Received: by 10.42.148.134 with HTTP; Thu, 10 Feb 2011 02:15:20 -0800 (PST)
Date: Thu, 10 Feb 2011 18:15:20 +0800
Message-ID: <AANLkTineCsf_u4V-Tz0iUWCf4QjE6DDfyRpCGhn0PgGP@mail.gmail.com>
From: Baisheng Wang <baisheng.wang.cn@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=20cf305497e3e611b2049beadb3a
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.210.169
Subject: Why prot_size subtract GRUB_DISK_SECTOR_SIZE in the file
 grub-1.98/loader/i386/linux.c ?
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
X-List-Received-Date: Thu, 10 Feb 2011 10:15:30 -0000

--20cf305497e3e611b2049beadb3a
Content-Type: text/plain; charset=ISO-8859-1

Dear all:

In the file grub-1.98/loader/i386/linux.c, for the variable prot_size, why
subtract GRUB_DISK_SECTOR_SIZE ?

Thanks & Regards,
Baisheng

--20cf305497e3e611b2049beadb3a
Content-Type: text/html; charset=ISO-8859-1

Dear all:<br><br>In the file grub-1.98/loader/i386/linux.c, for the variable prot_size, why subtract GRUB_DISK_SECTOR_SIZE ?<br><br>Thanks &amp; Regards,<br>Baisheng<br><br>

--20cf305497e3e611b2049beadb3a--

