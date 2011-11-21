Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RSOML-0007JD-V9
	for mharc-grub-devel@gnu.org; Mon, 21 Nov 2011 02:32:09 -0500
Received: from eggs.gnu.org ([140.186.70.92]:39057)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jeff.chua.linux@gmail.com>) id 1RSOMJ-0007Ea-Hp
	for grub-devel@gnu.org; Mon, 21 Nov 2011 02:32:08 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jeff.chua.linux@gmail.com>) id 1RSOMI-0003FK-O7
	for grub-devel@gnu.org; Mon, 21 Nov 2011 02:32:07 -0500
Received: from mail-gx0-f169.google.com ([209.85.161.169]:33858)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jeff.chua.linux@gmail.com>) id 1RSOMI-0003F9-Br
	for grub-devel@gnu.org; Mon, 21 Nov 2011 02:32:06 -0500
Received: by ggnq1 with SMTP id q1so5359743ggn.0
	for <grub-devel@gnu.org>; Sun, 20 Nov 2011 23:32:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=2dCoAcVZ3tXgPV2x2sxkOg1sVa8pDaaN7Eq6xF8IIiQ=;
	b=SVAI40sihFVvP3SNAIcwpMIQFL5yO6fSv8+Blq/leET4HFLjmMbZ+PJV3o7NwUW0bR
	jg94phjoNkxc6Aj5EIpj7d2Kuuve1iX4OsMlA7cgXZ3vA/yj8IrHdZBz3YRjR0B7hUvQ
	v2t8jHkK/cFYO41S4wH7OkdV/s8bX0Ddz3qRY=
MIME-Version: 1.0
Received: by 10.182.221.67 with SMTP id qc3mr134676obc.68.1321860725067; Sun,
	20 Nov 2011 23:32:05 -0800 (PST)
Received: by 10.182.187.66 with HTTP; Sun, 20 Nov 2011 23:32:04 -0800 (PST)
In-Reply-To: <4EC55D48.5090108@gmail.com>
References: <CAAJw_Zuq-2J1H8FoFsKQm2DhX-s2eq-pYuoJxoOCecxmJs_Tgg@mail.gmail.com>
	<4EC14160.5020404@gmail.com>
	<CAAJw_ZsFcae4rATuK4oMNV7bJzVfAQd5_gJw1t7tXhR59S-zzQ@mail.gmail.com>
	<4EC458D4.2090602@gmail.com>
	<CAAJw_ZucPUZA-r4uD7TzWSYzQhZfDTQ20JRReZVJP=jMf2keTA@mail.gmail.com>
	<4EC4DE5B.4000405@gmail.com>
	<CAAJw_ZvyjKhrwecUHyPb2y=q9P2se_D7Y2PypZJ-wUozT9B6jA@mail.gmail.com>
	<4EC53322.2070805@gmail.com>
	<CAAJw_ZuCWGiY5j-kM12uBeRcjve2mnreJ2cAUx0KFT7A=WBqew@mail.gmail.com>
	<4EC5376B.2000908@gmail.com>
	<CAAJw_ZvKvyXKs7e572Po5YmbLCEVMkHtkjTjQQv2=Y0x7vM25A@mail.gmail.com>
	<4EC549C2.7090701@gmail.com>
	<CAAJw_Zu-qa9zyFTkNKH8fTuHpTVHbkM5-gtPooF7L_brWwoyeg@mail.gmail.com>
	<4EC54FA4.4070303@gmail.com>
	<CAAJw_ZsE-x34yMw4L39v7d7BOdohpOMmgRxGfptEc7w+ci7okA@mail.gmail.com>
	<4EC55D48.5090108@gmail.com>
Date: Mon, 21 Nov 2011 15:32:04 +0800
Message-ID: <CAAJw_ZuyR+RrmE=2qbZHbEVu_OuyBD91RWpifbkxZrTD60tYwQ@mail.gmail.com>
Subject: Re: boot/i386/pc/startup_raw.S:115: Error: attempt to move .org
	backwards
From: Jeff Chua <jeff.chua.linux@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.161.169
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
X-List-Received-Date: Mon, 21 Nov 2011 07:32:08 -0000

2011/11/18 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>:

> Couly you try to find out the exact revision?

Vladimir, the source that works for is at rev 3586.

> It doesn't make any sense since there files modified since Nov 14 are
> always compiled as 32-bit

I checked further. When I ran the compiled 64-bit grub-install on an
SD card, the SD booted fine. The same grub-install doesn't work my
/dev/sda.

Thanks,
Jeff

