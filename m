Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ckY2c-0005Kt-Al
	for mharc-grub-devel@gnu.org; Sun, 05 Mar 2017 10:25:46 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39197)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bjorn.forsman@gmail.com>) id 1ckY2a-0005Kk-Os
	for grub-devel@gnu.org; Sun, 05 Mar 2017 10:25:45 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bjorn.forsman@gmail.com>) id 1ckY2Z-0005s8-IG
	for grub-devel@gnu.org; Sun, 05 Mar 2017 10:25:44 -0500
Received: from mail-wr0-x235.google.com ([2a00:1450:400c:c0c::235]:35405)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <bjorn.forsman@gmail.com>)
	id 1ckY2Z-0005re-BQ
	for grub-devel@gnu.org; Sun, 05 Mar 2017 10:25:43 -0500
Received: by mail-wr0-x235.google.com with SMTP id g10so101212180wrg.2
	for <grub-devel@gnu.org>; Sun, 05 Mar 2017 07:25:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc:content-transfer-encoding;
	bh=ILdlAVdG5unZVw8EznjOMEGDWa1iDWLmlaOip7QHrtY=;
	b=tS2lvMwUxuCFubitR9b8usNkL42UFO7hpZaKxzaEevdXhrfZ4QC9q5Yqv263NAi4KW
	dVJPBMPRkcECkh1mB4G/4BkXcr8DSEg1IYWXf9H4ighvln8bP1QM36yXqhsmvG728/92
	IZ3yAGRCyZcg/J1S04yxnGSsDmyaKAlDgLcNFvXHyXgDJfv8HNyuovA5QI2nlTjmnMA2
	laTgXPDK7w01hjYr6i7YQKqduK/zAPukApF7cBsP9+bE5MBUWffkGZ5w8//95DULU2Rv
	gACktapCHuFgkbhPPbAsRPIiyyiszI/0bGQltIXamrXc4Z0R7NmLPQElonxfbp8ixWKF
	ziLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc:content-transfer-encoding;
	bh=ILdlAVdG5unZVw8EznjOMEGDWa1iDWLmlaOip7QHrtY=;
	b=YWeiPm1VBV1axlpBfaDxdn2q2gXjpCl1eZewbjffZkTqkXqwWk+lNO/3/oO9+CfSrn
	89VEedFCfyfEgwhm7qeLpFh7MZMnsU/EPGWf2/a8dyFZ5am2S4jr/dAta3n7rLLde5G0
	6fZqmCPYYllSAuAfb+l05/VgXeqfl50lZ34366GaQp9vTk4kCP2eAT23Kb5+7zVM9CXv
	mSOokBRAoBDWtnQXa2xM8ZPwQwQdCEbw0afdZVHrZbbk4cs2Fyy5KTuQuxyW/oZn4klM
	rE86ql6pxPS+Vn3PvprEGPukN/mIWyMbgvLH9TpTPkqNorKLdUcDU1jKGAMr/2LsNf32
	voNw==
X-Gm-Message-State: AMke39leNoOq9o4tEfjxMzTbnwgdJEqCZUhrfEoKTxmedNQf4VfFjjTaoJaihr4Jj5gEU/bY4ObYWyvya2FfKQ==
X-Received: by 10.223.169.45 with SMTP id u42mr10252891wrc.187.1488727539445; 
	Sun, 05 Mar 2017 07:25:39 -0800 (PST)
MIME-Version: 1.0
Received: by 10.223.134.114 with HTTP; Sun, 5 Mar 2017 07:25:38 -0800 (PST)
In-Reply-To: <CAOifn+2tYtaX4ZE2xDagSOPHXsd+J5miGAPC1SB6bn5SDtGTaQ@mail.gmail.com>
References: <CAOifn+3gTwnp_u5Z_5DLcEX=XwWo6c_tC8GgzzvQvnYEqHsSBg@mail.gmail.com>
	<CAOifn+281=_+w9cvyU2ztEp=ix_o44aCG7RPuNuKsnAoVFNv+g@mail.gmail.com>
	<CAA91j0UNn=3qjj92yNemx+kg6qCBAbCzc-EJLCQYsP5z4UZnWQ@mail.gmail.com>
	<CAEYzJUH6UMEUv-_BzeBih+fs32qeX2qT4ktZ074uEHBXz87+YQ@mail.gmail.com>
	<CAOifn+0M519+xF-pcM_dBtEWydHTwdQNgkz2u1O3AvaoG2O+CA@mail.gmail.com>
	<fd49791b-dc92-fa6b-88d8-9e6e2428a69d@gmail.com>
	<CAOifn+3Q=fdB1hEk2tceL26rDZm-d3eD-9Ddd9wZeszuTDo51g@mail.gmail.com>
	<CAOifn+2tYtaX4ZE2xDagSOPHXsd+J5miGAPC1SB6bn5SDtGTaQ@mail.gmail.com>
From: =?UTF-8?Q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
Date: Sun, 5 Mar 2017 16:25:38 +0100
Message-ID: <CAEYzJUFhKtPqVUL=CYf=zxro-YKgWPgULoaTDHqg2siq+YBNGA@mail.gmail.com>
Subject: Re: USB3.0 XHCI support on GRUB2
To: Gailu Singh <gailu96@gmail.com>
Cc: Andrei Borzenkov <arvidjaar@gmail.com>,
	The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c0c::235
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
X-List-Received-Date: Sun, 05 Mar 2017 15:25:45 -0000

On 5 March 2017 at 16:11, Gailu Singh <gailu96@gmail.com> wrote:
> Getting Build error related to include path. Looks like some Makefile
> problem
>
> bus/usb/xhci/usb/xhci.c:36:26: fatal error: arch/virtual.h: No such file =
or
> directory
>  #include <arch/virtual.h>

What are your build commands?

This worked for me in a Ubuntu 16.04 machine (64-bit):

git clone https://github.com/bjornfor/grub/
git checkout add-coreboot-xhci-driver-2nd-attempt-v2
./autogen.sh
./configure --prefix=3D$PWD/_install
make
make install

Best regards,
Bj=C3=B8rn Forsman

