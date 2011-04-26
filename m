Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QEYZG-0004qo-QA
	for mharc-grub-devel@gnu.org; Mon, 25 Apr 2011 23:04:02 -0400
Received: from eggs.gnu.org ([140.186.70.92]:52418)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1QEYZE-0004qi-R7
	for grub-devel@gnu.org; Mon, 25 Apr 2011 23:04:01 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1QEYZE-0000dU-1b
	for grub-devel@gnu.org; Mon, 25 Apr 2011 23:04:00 -0400
Received: from mail-pz0-f41.google.com ([209.85.210.41]:65526)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1QEYZD-0000dQ-RB
	for grub-devel@gnu.org; Mon, 25 Apr 2011 23:04:00 -0400
Received: by pzk4 with SMTP id 4so25122pzk.0
	for <grub-devel@gnu.org>; Mon, 25 Apr 2011 20:03:58 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-type;
	bh=+2c7eQt6nCDfPMX9d6vvJUT0MEqP1HRTawOTCpFvEp0=;
	b=R2FJcmeJQUSNrXGmR45ysrZSO2gImJqk4n3djHyUj+Sf2IowfOrii5iIECd2lJc9+y
	MAaWieRB9GIGHSPTOQChpf10Yp8HIc/MfOTvxZpv+L4fhPMjExabU9Ho+mmR+Ocf+1Gv
	iT4K6q4XFILw8lYC7ORR2M5zcNDloUgmVVR2s=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=mMfyIGKIrQSCQBPjWHOVPx6g58a58wkF9Ud7SV/obmv3ST46EOaFBsiqUvzmqa7qxX
	psciTKOW80zzM+fWvq/a4Q63WVRtF4x+IB8K+syUjYA1ySTJqKijuFY/p35VOuA0IAbk
	l7UiwPYRBeAt1p9fu79IKyHERJvI0RlfmiIVE=
MIME-Version: 1.0
Received: by 10.68.23.74 with SMTP id k10mr321764pbf.400.1303787038845; Mon,
	25 Apr 2011 20:03:58 -0700 (PDT)
Received: by 10.68.58.103 with HTTP; Mon, 25 Apr 2011 20:03:58 -0700 (PDT)
In-Reply-To: <4DB553F3.3020503@gmail.com>
References: <775884.3554.qm@web120005.mail.ne1.yahoo.com>
	<4D9F38C9.3090203@gmail.com>
	<BANLkTimtBiZAf6D8P5RC=Mbwa_KFDbW2zA@mail.gmail.com>
	<4DA7EBF3.8090007@gmail.com>
	<BANLkTi=CB9Xc68Lp10ML8noTp7fVS0XJvw@mail.gmail.com>
	<4DB553F3.3020503@gmail.com>
Date: Tue, 26 Apr 2011 11:03:58 +0800
Message-ID: <BANLkTi=k0vZ=ndK5WU-+iUzOJR9N_O9aZw@mail.gmail.com>
Subject: Re: Grub2 EFI: Image loading from USB takes too long
From: Bean <bean123ch@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.210.41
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
X-List-Received-Date: Tue, 26 Apr 2011 03:04:01 -0000

Hi,

It's not decided by fs driver, it's configured by a flag in
grub_file_open, which is passed to the disk driver. There is only a
few places where we can expect large file, such as linux/initrd
command. And in this case, caching is useless since we only use the
data once and caching would only flush out useful data unnecessarily.
By setting a flag to indicate direct read is required, we can optimize
access for such situation while keeping the cache for others. This is
similar to the pass through flag for linux/windows.

> Which is an example of bad design. Rather than improving the existing
> function to do both caching and unbroken read (like in my 4096 branch)
> you have 2 functions and force upper layers to do the tradeoffs and care
> about matters which should be abstracted and invisible to them.

