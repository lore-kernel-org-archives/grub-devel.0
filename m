Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cjy6u-0001Oh-9i
	for mharc-grub-devel@gnu.org; Fri, 03 Mar 2017 20:03:48 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40699)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <robert@leblancnet.us>) id 1cjy6q-0001Oa-0H
	for grub-devel@gnu.org; Fri, 03 Mar 2017 20:03:44 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <robert@leblancnet.us>) id 1cjy6p-0003XA-5t
	for grub-devel@gnu.org; Fri, 03 Mar 2017 20:03:44 -0500
Received: from mail-ot0-x234.google.com ([2607:f8b0:4003:c0f::234]:33283)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <robert@leblancnet.us>)
	id 1cjy6p-0003X4-1m
	for grub-devel@gnu.org; Fri, 03 Mar 2017 20:03:43 -0500
Received: by mail-ot0-x234.google.com with SMTP id 19so13894014oti.0
	for <grub-devel@gnu.org>; Fri, 03 Mar 2017 17:03:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=leblancnet-us.20150623.gappssmtp.com; s=20150623;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to; 
	bh=zBSGFeu8LaeVWA79Ivw1rOOa+iuZMWG8bTk0AnSA/kg=;
	b=pjZ44cdJY5kqm5zGglE2S49vk/ySCU6lBON12CRl2gNy6spK3buhsGmRyICiF7MSBl
	zfDZe55QtkkyiFGCmfcOyDl7q3P5mGmq34Tf9hz5ZGjhfyLSUmfsG10nE2UES0WlC5jT
	2EwN3iQs/kYGLtKgHQAs/PEjBGPOXa4w8LIo5AR3kSwqALTg2IMfev3uXHKNqmWdE5qn
	hw/Sk+8OhEdWcY+uC6a7MJ9aBrXvNDT67w6F3QWBlrIvj27msMQtCkE/gHEpHta7aRAF
	wq7Ukso1+eqbd/C7S/3apWRV3ZGZ98LLO3LLviaL/1UAJuLhN58k8VsyZUkr827heNaC
	/0fQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to;
	bh=zBSGFeu8LaeVWA79Ivw1rOOa+iuZMWG8bTk0AnSA/kg=;
	b=Z26ZEFhN1rohRUB9uYVlEKOGE9CI7d5bsDQQFk8j1bVjfFs/S84e6SrYTM2ANQRUEV
	OmkA5lAVmGQm5YZxRRJ+ZWZ3J5cPUJSXAq/nUmHI59moPQZTlEoPtlMHNJ2P/tnPkgOY
	CMcnws8aoX3S62bjcwnN1/7B+DTQVDvY5ZH+N9wZmcN9Q9kUODOOp82ggBOk5BD1/aNJ
	XVkdqP55BgRiHFK4DEy0wgGG306a01sCak+t+5aO4ynuo8pcFXcK+e6LjVaFl+kA71S+
	gg8dOiRc62xUs9VPlX5Xtp5LKss6aXZPGQqYQ7tR2QilKBY5C1tsfDnZUVEY59OMR8Do
	XMNw==
X-Gm-Message-State: AMke39mu9pQMOSBCnHIyfLVQhpKe1lDBjKLJC/+NJr8PoSPhLJiqZ2WcLwHt0yW5aUsqV+iiJNHBEkossCeJRw==
X-Received: by 10.157.14.166 with SMTP id 35mr2796421otj.136.1488589422202;
	Fri, 03 Mar 2017 17:03:42 -0800 (PST)
MIME-Version: 1.0
Received: by 10.182.129.16 with HTTP; Fri, 3 Mar 2017 17:03:41 -0800 (PST)
X-Originating-IP: [2001:470:40ba:21:3ac4:8ae4:383f:9873]
In-Reply-To: <c3cb7210-aa80-86d1-7b02-cfe5bba020c8@gmail.com>
References: <CAANLjFoVbytniNFJeiA-ujcVdh2+=BbFrZ_ZL7127YiR=Padkg@mail.gmail.com>
	<c3cb7210-aa80-86d1-7b02-cfe5bba020c8@gmail.com>
From: Robert LeBlanc <robert@leblancnet.us>
Date: Fri, 3 Mar 2017 18:03:41 -0700
Message-ID: <CAANLjFqFAJUj_KhcCuhXpuY+73YonTXtnYO2QV9E3c5VvJZXsA@mail.gmail.com>
Subject: Re: Menu for booting BTRFS snapshots
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4003:c0f::234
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
X-List-Received-Date: Sat, 04 Mar 2017 01:03:44 -0000

On Thu, Mar 2, 2017 at 8:34 PM, Andrei Borzenkov <arvidjaar@gmail.com> wrote:
>> It loads the config for my RXE snapshot, but in doesn't select the
>> default menuentry as specified in the snapshot's grubenv. This makes
>
> What is exact "default" value in loaded grubenv?

Please see my reply to Jordan which should have those details.

----------------
Robert LeBlanc
PGP Fingerprint 79A2 9CA4 6CC4 45DD A904  C70E E654 3BB2 FA62 B9F1

