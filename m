Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RR5xK-0007oX-C6
	for mharc-grub-devel@gnu.org; Thu, 17 Nov 2011 12:40:58 -0500
Received: from eggs.gnu.org ([140.186.70.92]:36855)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jeff.chua.linux@gmail.com>) id 1RR5xG-0007ns-3p
	for grub-devel@gnu.org; Thu, 17 Nov 2011 12:40:56 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jeff.chua.linux@gmail.com>) id 1RR5xF-0000VM-48
	for grub-devel@gnu.org; Thu, 17 Nov 2011 12:40:53 -0500
Received: from mail-fx0-f41.google.com ([209.85.161.41]:62217)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jeff.chua.linux@gmail.com>) id 1RR5xE-0000V0-Uo
	for grub-devel@gnu.org; Thu, 17 Nov 2011 12:40:53 -0500
Received: by faas10 with SMTP id s10so4005578faa.0
	for <grub-devel@gnu.org>; Thu, 17 Nov 2011 09:40:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=dbQsZqf0Kdm1y3NiieAZsLUpm+8Iudf4YV5badCXSxs=;
	b=fBiCZnmOwYXh/ZG3eLG76N3vYdfda1JrWbklgmgn3vBPFY6RSUvctLk7Ymyb9q5vZU
	vwd/F+UCe0C8d29GBokFKi2ccEvGo7j3qUwZyGZQNhofFXhmKX0ulc6ScfvkJS9vf4D6
	sN4yF81UIngnleWwi/baSRjWZ5pHkB7XsN5/A=
MIME-Version: 1.0
Received: by 10.182.74.41 with SMTP id q9mr11896045obv.28.1321551651623; Thu,
	17 Nov 2011 09:40:51 -0800 (PST)
Received: by 10.182.187.66 with HTTP; Thu, 17 Nov 2011 09:40:51 -0800 (PST)
In-Reply-To: <4EC5376B.2000908@gmail.com>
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
Date: Fri, 18 Nov 2011 01:40:51 +0800
Message-ID: <CAAJw_ZvKvyXKs7e572Po5YmbLCEVMkHtkjTjQQv2=Y0x7vM25A@mail.gmail.com>
Subject: Re: boot/i386/pc/startup_raw.S:115: Error: attempt to move .org
	backwards
From: Jeff Chua <jeff.chua.linux@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.161.41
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
X-List-Received-Date: Thu, 17 Nov 2011 17:40:56 -0000

2011/11/18 Vladimir '=F6-coder/phcoder' Serbinenko <phcoder@gmail.com>:

> have you cleaned your tree with bzr clean-tree --ignored and rerun
> ./autogen.sh ?

Vladimir,

Just removed and do a clean download from
http://bzr.savannah.gnu.org/r/grub/trunk/grub and run autogen.sh and
configure and ended up getting stuck at "Loading GRUB".

Tried "grub-emu" and it runs fine, but on "real" pc, it doesn't run.

If I replace the whole grub-core directory with those from Nov 14, it
works ok, and I see quite a few changes in there after Nov 14.

Thanks,
Jeff

