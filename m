Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Zwrxa-0008HO-2h
	for mharc-grub-devel@gnu.org; Thu, 12 Nov 2015 08:30:42 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34767)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1ZwrxX-0008GV-JU
	for grub-devel@gnu.org; Thu, 12 Nov 2015 08:30:40 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1ZwrxW-0000xQ-Pd
	for grub-devel@gnu.org; Thu, 12 Nov 2015 08:30:39 -0500
Received: from mail-ob0-x22e.google.com ([2607:f8b0:4003:c01::22e]:35742)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1ZwrxW-0000xM-HH
	for grub-devel@gnu.org; Thu, 12 Nov 2015 08:30:38 -0500
Received: by obbnk6 with SMTP id nk6so46080538obb.2
	for <grub-devel@gnu.org>; Thu, 12 Nov 2015 05:30:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linaro_org.20150623.gappssmtp.com; s=20150623;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type:content-transfer-encoding;
	bh=jyjQ/bx17o6G/mCtfmSFNZhE6o0JQFqT+6tVCbHc8pE=;
	b=IG6paoFBF8vWXci0i6Kp5R8zc5jti6Jy68fLmXuqgNeWh0usVT4iU9JjJgkP0mK5gZ
	AhxGMukJ0aebabcTRChT0XwSpuewWRc2rWxJTJIsW+sKbNMDrfu/CNBbY2d4Qd+4hvs5
	E6nwasw36LUBQMCjsm7pBftYFgNq/Puwlja0Bf9C4diaBH2+4L7H4R2PGFFh7cQ32Go2
	5jwOgScIw3Cj2uRSFBLQxMJvH0AlIlH1IC6pJ2hj25RMn81GgxdyMBJIGz3f1OyX337q
	OqCRlQZ7mydsg5w12ezaUruMNFGSmrrh21xr39V2lgPkhhbMnTooM/gsqL9TTIY019b3
	Jh3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc:content-type
	:content-transfer-encoding;
	bh=jyjQ/bx17o6G/mCtfmSFNZhE6o0JQFqT+6tVCbHc8pE=;
	b=hq6w5tcpszn3NyOUVKxkanfnly85cawXNwxs89sJue6HFs86qO/YCb/IqMZOjIcHOZ
	fqVw9SAE4gyiltSwjX5x2/ilzCiD1z515AQa92eEilFbu7nIbSsOqv3KO5Vrr4pEww8r
	23UZNbIyyE6GP0uEGX1F/NfWmO52BpZYpEWa1OOaha9Np4KKQkjvwdHCNIQvxKk5g8Xd
	02qFBkQ8KoSbFjhguy/dlTXhdJ/9Tc00WgVaQHpaYnlciZu2KRbmL5kVcOrhiOzzwgo+
	0ue+MriS3224vqryHxEVZYnNZVp3nrlBoQ7nBz+Vb5/8mtMCgTvM7NF+r/IhZKoIZKws
	hL6A==
X-Gm-Message-State: ALoCoQmFsgJYvsTZj1eRrPdZhPw+vLwq++n0BBkpj9KKaGJFQ27fqM4E/0VJTZfHWMuNf9/4bpUV
MIME-Version: 1.0
X-Received: by 10.60.227.166 with SMTP id sb6mr8463431oec.25.1447335037722;
	Thu, 12 Nov 2015 05:30:37 -0800 (PST)
Received: by 10.202.195.73 with HTTP; Thu, 12 Nov 2015 05:30:37 -0800 (PST)
In-Reply-To: <56448F4A.2090609@gmail.com>
References: <56448F4A.2090609@gmail.com>
Date: Thu, 12 Nov 2015 21:30:37 +0800
Message-ID: <CADyBb7ts=TmoZhBTE9SkAYSAGWuVqLVrkPzZtBiAs=Aq+AAciw@mail.gmail.com>
Subject: Re: [PATCH GRUB] Allow initrd concatenation on ARM64
From: Fu Wei <fu.wei@linaro.org>
To: =?UTF-8?Q?Vladimir_=27=CF=86=2Dcoder=2Fphcoder=27_Serbinenko?=
	<phcoder@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c01::22e
Cc: The development of GRUB 2 <grub-devel@gnu.org>,
	"xen-devel@lists.xen.org" <xen-devel@lists.xen.org>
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
X-List-Received-Date: Thu, 12 Nov 2015 13:30:40 -0000

Hi Vladimir,

OK, I will test it.

On 12 November 2015 at 21:08, Vladimir '=CF=86-coder/phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> While on it also change "xen_linux" to "xen_kernel" to be vendor-neutral
> Could someone test please? I only compile-tested it



--=20
Best regards,

Fu Wei
Software Engineer
Red Hat Software (Beijing) Co.,Ltd.Shanghai Branch
Ph: +86 21 61221326(direct)
Ph: +86 186 2020 4684 (mobile)
Room 1512, Regus One Corporate Avenue,Level 15,
One Corporate Avenue,222 Hubin Road,Huangpu District,
Shanghai,China 200021

