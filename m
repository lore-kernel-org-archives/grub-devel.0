Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ciyCT-0003V3-Gl
	for mharc-grub-devel@gnu.org; Wed, 01 Mar 2017 01:57:25 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45175)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ciyCR-0003Ux-8F
	for grub-devel@gnu.org; Wed, 01 Mar 2017 01:57:24 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ciyCQ-0008Kz-AF
	for grub-devel@gnu.org; Wed, 01 Mar 2017 01:57:23 -0500
Received: from mail-qk0-x22b.google.com ([2607:f8b0:400d:c09::22b]:33257)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <arvidjaar@gmail.com>) id 1ciyCQ-0008Kt-5k
	for grub-devel@gnu.org; Wed, 01 Mar 2017 01:57:22 -0500
Received: by mail-qk0-x22b.google.com with SMTP id n127so56069897qkf.0
	for <grub-devel@gnu.org>; Tue, 28 Feb 2017 22:57:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-transfer-encoding;
	bh=gdoX/Orahd3xgVEXt7/ecciyLCxyY5WLv4zPVoOytlk=;
	b=DQXG/KlK5X0O1n05jzHT/2vv2n1wpvOTE3+pPSNvBuHi9aQ2X0OqLFu4veTocJobqG
	DdOmdobdjNxA1+K4VWkTM/AMJCY9lxEfby5cUZHd/mWyheCV2xpHU4PLXXRWdoa9TutO
	+4udFNR1DPLRBXV96UEz2k2f7UbJmxRuVuiCsbO2b8WCB2I0cr5Xhd/ugsSWrSZvB7hX
	RamXO2BDC9H12m+LTAzWikmQ5V3AGzIuCiF45pNHGPm/lkt8sTqto8DREZp/6dcScDL0
	jXjCqHjdQif2Sl8GE/jbGSdaGzTCv4qeT8rnUbEFjjZYgHLao0HxQVwuU8B2tq5tQ7tX
	nbFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:content-transfer-encoding;
	bh=gdoX/Orahd3xgVEXt7/ecciyLCxyY5WLv4zPVoOytlk=;
	b=RPW6ZMA7a67hB0FRZp96UvXHvGtT7uuIwgWLoQdryDQQMe/uZFbNNLhDglm+so5+B6
	H7EiaFq7Qy9ssTmjEsYymqrgQ5staUW1/lzO1dzmHSE1jNmHRn6/paruUR2RMiU2G4PL
	rZgfD6BxnAKCB/9BlBFw0mDveyEfLQ+I9e4kzUAab2MNtM28WOBf35qT/5jxWUcwdDhM
	zRdrArFnr08PD8BIhIt+eeMxC/heEEYVUImirpWOleHdCtekjf+WaJ7yGESlQrlFJFxb
	8TExGHkD70ijhKBAtda2UjIaCUzpuhnDNZhPPkNNnFVvnxFa3/rVnAArKLms5+YfM/EL
	rQyA==
X-Gm-Message-State: AMke39kumc5Ak4z9JeS3PkkqRB5BnwgGCwPLGh6Rp1NJO8ofv0JPZSOzmlhDHdnvmzGQZyd000KBQriO7MA15A==
X-Received: by 10.200.49.129 with SMTP id h1mr8061893qte.277.1488351441546;
	Tue, 28 Feb 2017 22:57:21 -0800 (PST)
MIME-Version: 1.0
Received: by 10.200.41.131 with HTTP; Tue, 28 Feb 2017 22:57:21 -0800 (PST)
In-Reply-To: <CAOifn+281=_+w9cvyU2ztEp=ix_o44aCG7RPuNuKsnAoVFNv+g@mail.gmail.com>
References: <CAOifn+3gTwnp_u5Z_5DLcEX=XwWo6c_tC8GgzzvQvnYEqHsSBg@mail.gmail.com>
	<CAOifn+281=_+w9cvyU2ztEp=ix_o44aCG7RPuNuKsnAoVFNv+g@mail.gmail.com>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Date: Wed, 1 Mar 2017 09:57:21 +0300
Message-ID: <CAA91j0UNn=3qjj92yNemx+kg6qCBAbCzc-EJLCQYsP5z4UZnWQ@mail.gmail.com>
Subject: Re: USB3.0 XHCI support on GRUB2
To: The development of GNU GRUB <grub-devel@gnu.org>, bjorn.forsman@gmail.com,
	gailu96@gmail.com
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400d:c09::22b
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
X-List-Received-Date: Wed, 01 Mar 2017 06:57:24 -0000

Yes, Bj=C3=B8rn Forsman intended to work on implementation.

On Wed, Mar 1, 2017 at 9:14 AM, Gailu Singh <gailu96@gmail.com> wrote:
> Hi Experts,
>
> Is there any development on XHCI support on GRUB2? New Intel boards (e.g.
> Apollo Lake) has only XHCI controller so none my USB device (keyboarrd, m=
ass
> storage) works on GRUB2 on this board.
>
> If there is any work going on, I can help with testing/development but do=
n't
> know where to start from scratch.
>
> Looking forward to your help.
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

