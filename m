Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gOLad-00040S-8q
	for mharc-grub-devel@gnu.org; Sun, 18 Nov 2018 06:50:11 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53530)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bmeng.cn@gmail.com>) id 1gOLaa-0003rr-Vp
	for grub-devel@gnu.org; Sun, 18 Nov 2018 06:50:10 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bmeng.cn@gmail.com>) id 1gOLSH-0003Ap-2k
	for grub-devel@gnu.org; Sun, 18 Nov 2018 06:41:33 -0500
Received: from mail-ed1-x543.google.com ([2a00:1450:4864:20::543]:43983)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <bmeng.cn@gmail.com>) id 1gOLSF-00039t-O9
	for grub-devel@gnu.org; Sun, 18 Nov 2018 06:41:32 -0500
Received: by mail-ed1-x543.google.com with SMTP id f4so10358695edq.10
	for <grub-devel@gnu.org>; Sun, 18 Nov 2018 03:41:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=9mnMBnj+gBfBxroSoAKOLNjvp2pMZ4o+xFdTZjtILCY=;
	b=jUOohbNUKeOeJkty+qqTjkBCeLTOiTv3siwqDzMNw88X0xDU/FeHKqMDcttTVql3tL
	L8VAbtZZM3fxbT7YYJu8HkLgC58EJTQ6qW+T1UoGZdf9lhue6f08j4QR5mzQR7YYc4Zp
	JAhMasjZ8yBZDttjB0cCWGsH+0CRC7kNbHYhfGvyhp7EIztyUfrMs/SYX3/EBDZAc5zt
	TpEvvysBC8IiANYCSWxtUDoZdYcWQ18EH0G2MKHSpJXJziQqnpjGilr53l+6NZrHiQ9Y
	+wzSdZD02PT2R+V3rs1inqLVeSIPPCQoXKge0HXPAnw9wjggSegFUuVsv2jip3GqfzPl
	zP0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=9mnMBnj+gBfBxroSoAKOLNjvp2pMZ4o+xFdTZjtILCY=;
	b=aTTMs+CN0jMbePxvY96X92nb7etOrup/hJB9MHNh7RG0O4bGhWmdcpUUkxL46brEgB
	1VmtW9bZ+mI6EW6V4DsKP1qzUIJ3nYDYsQ016sGynpB9xHWboEt2lAWe0hWQdVp8CxAl
	Xxp6j7ehHf1XY1G8wSlE7xObm5o1WTgNvO5xmEtXK1KUA6sHhR/DOyrgiPdlxENSIPBe
	Wh/bgHLE0WMoEupDkdIcTK0ls+69l7Cws0LGpibKyVA+WaIZyYnI/vyHJAkCOAYVGpG9
	GsHpqCqxzxviLqmeHoUaSnCup7v0QD5qRAUJRO2zulELqXRl36YFpWJqM7aKybuuLMmk
	D6vA==
X-Gm-Message-State: AGRZ1gJkeYU2zETVM7h1ns4BUAtpcF1d4fM3B8h2/g0lGE6dgMqwYzLA
	eWsBgECvgWHtYhkIpvJNhZsm/XSNdHYpiK9z71A=
X-Google-Smtp-Source: AJdET5d2GWHw959e2qpT3UUXJI267MZPO7axwubZppTV8DS5NtfsJ/H+PJwQHtsravaG9Vhohauu3sX3DH9ugsKI4pU=
X-Received: by 2002:a50:fc07:: with SMTP id i7mr16440830edr.153.1542541290737; 
	Sun, 18 Nov 2018 03:41:30 -0800 (PST)
MIME-Version: 1.0
References: <20181114172739.51640-1-agraf@suse.de>
	<20181114172739.51640-6-agraf@suse.de>
In-Reply-To: <20181114172739.51640-6-agraf@suse.de>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Sun, 18 Nov 2018 19:41:19 +0800
Message-ID: <CAEUhbmV046Hw0mc61iQK+2yHoHA2Oo8CDuJL7GuZJXL5ALWktg@mail.gmail.com>
Subject: Re: [PATCH v3 05/10] RISC-V: Add early startup code
To: Alexander Graf <agraf@suse.de>
Cc: grub-devel@gnu.org, Leif Lindholm <leif.lindholm@linaro.org>,
	pjones@redhat.com, paul.walmsley@sifive.com,
	David Abdurachmanov <david.abdurachmanov@gmail.com>, 
	atish.patra@wdc.com, schwab@suse.de, mchang@suse.com, 
	Alistair.Francis@wdc.com, Lukas Auer <lukas.auer@aisec.fraunhofer.de>, 
	greentime@andestech.com, rickchen36@gmail.com
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::543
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
X-List-Received-Date: Sun, 18 Nov 2018 11:50:10 -0000

On Thu, Nov 15, 2018 at 1:27 AM Alexander Graf <agraf@suse.de> wrote:
>
> On entry, we need to save the system table pointer as well as our image
> handle. Add an early startup file that saves them and then brings us
> into our main function.
>
> Signed-off-by: Alexander Graf <agraf@suse.de>
> Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
> ---
>  grub-core/kern/riscv/efi/startup.S | 49 ++++++++++++++++++++++++++++++++++++++
>  1 file changed, 49 insertions(+)
>  create mode 100644 grub-core/kern/riscv/efi/startup.S
>

Reviewed-by: Bin Meng <bmeng.cn@gmail.com>
Tested-by: Bin Meng <bmeng.cn@gmail.com>

