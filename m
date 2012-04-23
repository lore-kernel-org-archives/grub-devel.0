Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SMMcn-0005e9-Li
	for mharc-grub-devel@gnu.org; Mon, 23 Apr 2012 13:00:29 -0400
Received: from eggs.gnu.org ([208.118.235.92]:51790)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SMMcl-0005ds-9B
	for grub-devel@gnu.org; Mon, 23 Apr 2012 13:00:28 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SMMcg-0000j2-86
	for grub-devel@gnu.org; Mon, 23 Apr 2012 13:00:26 -0400
Received: from mail-qc0-f169.google.com ([209.85.216.169]:51809)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SMMcg-0000hW-0q
	for grub-devel@gnu.org; Mon, 23 Apr 2012 13:00:22 -0400
Received: by qcsd16 with SMTP id d16so8167004qcs.0
	for <grub-devel@gnu.org>; Mon, 23 Apr 2012 10:00:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=AXlWItwwZXjfxMtjMB8R6DuMqYncki91Rr5EDOC4HN4=;
	b=SuD73OQ2gstycRDZTKtqUHDv4uQpL+LGX4gm9su5LEHP6BLtxSb5ATI5rrxs9K3lQD
	PIcjPnnK7F2NJY+ylg6br/kR5wBsmTxw7oxF4SMdcXEbI40tvFvh7vDsseTj4Jn5KGTD
	+xKyWAbfBmsd7wUXC9+llX9bPDBVT3rbnJ8J+CLB/bfqbikdHJRKYbTqpQFO7d1FFHUS
	Tq98ZTgk8pN+nXkh2dqslwqti0+y7aGPaUZ+X+o0YKjWdyJBk+5fJbD2Xqw7WyDqRPNo
	PtVcHzadlUE0rkDViyD75wlYzjuLdl+UIcENWK1XLnIFJc4BtarzbWnwm4asLF+psmeV
	GpdA==
MIME-Version: 1.0
Received: by 10.224.185.201 with SMTP id cp9mr14486256qab.91.1335200420313;
	Mon, 23 Apr 2012 10:00:20 -0700 (PDT)
Received: by 10.229.35.9 with HTTP; Mon, 23 Apr 2012 10:00:20 -0700 (PDT)
In-Reply-To: <CAF-6-Q1nXp8e2aEuXBDxdLJ3V_fiSABP9k0LVfc4UQB5311=Sg@mail.gmail.com>
References: <CAF-6-Q2=O+waSt9jaWvEzMHj5iHRBFP7TejncQ8n-S6X4Weuqw@mail.gmail.com>
	<4F956F96.6030502@gmail.com>
	<CAF-6-Q0BtFC6S0fdoUz+yRL=NGVzHBAduHcgE2OJfLBLEPJ-RA@mail.gmail.com>
	<4F957816.9030104@gmail.com>
	<CAF-6-Q0RSmZfx1hYShNjhi=eG_Dkn=8NBDB+FehEsnxv5Gj5_g@mail.gmail.com>
	<4F9583E7.8060500@gmail.com>
	<CAF-6-Q1nXp8e2aEuXBDxdLJ3V_fiSABP9k0LVfc4UQB5311=Sg@mail.gmail.com>
Date: Tue, 24 Apr 2012 01:00:20 +0800
Message-ID: <CAF-6-Q15cDGb18b6pdJhxEtfg2nRr_qcHe0Awau58_ADaq9kHw@mail.gmail.com>
Subject: Re: [PATCH] bug fix for ntfs
From: Bean <bean123ch@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.216.169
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
X-List-Received-Date: Mon, 23 Apr 2012 17:00:28 -0000

Hi,

2012/4/24 Bean <bean123ch@gmail.com>:
> BTW, I think i understand how this flag works. If the file is
> installed by Windows and not writable, it has a TrustedInstaller
> security descriptor and namespace is set =A0to 0, for example
> C:\Windows\notepad.exe. If the file is modified, there is no
> TrustedInstaller descriptor and namespace is set to 1, such as
> C:\Windows\win.ini. It seems this flag is not used for unix namespace
> anymore.

Oh, C:\Windows\notepad.exe also set namespace =3D 0, but files created
after installation set namespace =3D 1, like
C:\Windows\WindowsUpdate.log

--=20
Best wishes
Bean

