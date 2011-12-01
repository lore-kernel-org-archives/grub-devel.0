Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RW0xW-0003zH-VO
	for mharc-grub-devel@gnu.org; Thu, 01 Dec 2011 02:21:30 -0500
Received: from eggs.gnu.org ([140.186.70.92]:57382)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jeff.chua.linux@gmail.com>) id 1RW0xU-0003ys-AH
	for grub-devel@gnu.org; Thu, 01 Dec 2011 02:21:29 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jeff.chua.linux@gmail.com>) id 1RW0xT-0004r6-A4
	for grub-devel@gnu.org; Thu, 01 Dec 2011 02:21:28 -0500
Received: from mail-gy0-f169.google.com ([209.85.160.169]:55268)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jeff.chua.linux@gmail.com>) id 1RW0xT-0004qP-7B
	for grub-devel@gnu.org; Thu, 01 Dec 2011 02:21:27 -0500
Received: by ghrr17 with SMTP id r17so1842984ghr.0
	for <grub-devel@gnu.org>; Wed, 30 Nov 2011 23:21:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=C6KtvVmXWkz6OqB07GWZcHRz6tZyb2iMQi4gLj9B1ww=;
	b=ievsU0Q+ZMN1IEbZcmx3wp5ciQTNYt7PAkIbDqAf7o7ZbY6PHC3ClYij+o1diQnnBK
	gbPRON6BYFi8WfQjNT/9koFfOj8CdbT9PaQcRi/qF4iXs5gp6Ig/gHT0q0r81TajfY4T
	K5gIk7dZ6eVfTxjD3eQ2XLvV/YnfHaOQB3WIo=
MIME-Version: 1.0
Received: by 10.182.159.99 with SMTP id xb3mr1211511obb.8.1322724085901; Wed,
	30 Nov 2011 23:21:25 -0800 (PST)
Received: by 10.182.53.6 with HTTP; Wed, 30 Nov 2011 23:21:25 -0800 (PST)
In-Reply-To: <4ECF9837.9030705@gmail.com>
References: <CAAJw_Zuq-2J1H8FoFsKQm2DhX-s2eq-pYuoJxoOCecxmJs_Tgg@mail.gmail.com>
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
	<CAAJw_ZuyR+RrmE=2qbZHbEVu_OuyBD91RWpifbkxZrTD60tYwQ@mail.gmail.com>
	<CAAJw_ZuGatCtonAupxTRzAjr+9+rqSrh8gsMXPiE2TemWSA3pg@mail.gmail.com>
	<CAAJw_ZvD03qH9Wf-swWGW0hS9rHV7ZFTasAw0enqFjhocz7C-g@mail.gmail.com>
	<4ECF9837.9030705@gmail.com>
Date: Thu, 1 Dec 2011 15:21:25 +0800
Message-ID: <CAAJw_ZunpsF-oLZt-a7VK2_SbpxFD+KoakVgEi+22tbghEixdA@mail.gmail.com>
Subject: Re: Fwd: boot/i386/pc/startup_raw.S:115: Error: attempt to move .org
	backwards
From: Jeff Chua <jeff.chua.linux@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.160.169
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
X-List-Received-Date: Thu, 01 Dec 2011 07:21:29 -0000

2011/11/25 Vladimir '=F6-coder/phcoder' Serbinenko <phcoder@gmail.com>:

> That's pretty weird since no recent changes to reiserfs or msdos part but=
 I
> can attempt to recreate. Could you perhaps try to bisect to get exact
> faulting revision? Your range spans 20 intensive commits. Bisecting it is=
 at
> most 5 attempts but will simplify the debugging greately.

I bisect it down further. Still workd at rev 3588. Couldn't compile
3589. Doesn't work at rev 3590.

It seems even on 32-bit, it's not 100% reliable. Works 99% of the
time, but hangs occasionally when I copy a new boot file to the
reiserfs partition.

Jeff

