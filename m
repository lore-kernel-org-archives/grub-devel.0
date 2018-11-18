Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gOLai-00044L-DO
	for mharc-grub-devel@gnu.org; Sun, 18 Nov 2018 06:50:16 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53450)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bmeng.cn@gmail.com>) id 1gOLad-0003rd-Ev
	for grub-devel@gnu.org; Sun, 18 Nov 2018 06:50:14 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bmeng.cn@gmail.com>) id 1gOLSB-0002up-4e
	for grub-devel@gnu.org; Sun, 18 Nov 2018 06:41:27 -0500
Received: from mail-ed1-x541.google.com ([2a00:1450:4864:20::541]:43981)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <bmeng.cn@gmail.com>) id 1gOLSA-0002jg-UU
	for grub-devel@gnu.org; Sun, 18 Nov 2018 06:41:27 -0500
Received: by mail-ed1-x541.google.com with SMTP id f4so10358604edq.10
	for <grub-devel@gnu.org>; Sun, 18 Nov 2018 03:41:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=cRlti9G4z+tTCVkyxCQDqEBEW177YS6vfl4/Dg26PoQ=;
	b=h9Uth0vw6fST/WTs7MpEwU1d77TqBd1XXPsTkjI/nLgbZyQ4uhshb/OgEAat3RfJ31
	i6qzqUj3kvHMHSMwOeHh+9DFs5S0v9odQvH6Y0tp3lwFw5Vl5J2QzEG9UBNOCkeiqnKH
	bEiV8p5oJqxxzzF63kRA0DHjymeDrz3ss+touEXBWIeJa/xmamXDdU7/po+ylngLMNz8
	m74dARNAmOewwVP7B5ln7xxhkK90BejRpD9MQ2xJ1A42hFaNOwhrfRZoXQVE5JKBMU/D
	f1cj4AT1liTP1B6bsduD/2xJpY5QZ4Ysu3wam1N290lq4Xq89mtDXsTTh4gopm1M6NSa
	eF7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=cRlti9G4z+tTCVkyxCQDqEBEW177YS6vfl4/Dg26PoQ=;
	b=sOsQ2y1HN5LBOg0Q1bXOEZG62lNf0LYgAyEKjuOrZ7sCozFgZRgbUKRFyy6My8GcC+
	YdSiOx5rIkgTlMXB5RVIaP/luB0tdJIiAfLH+m6HZIrHEUhbWNeqgAOesmhSLBJ6Iols
	OaLN3fwbBVE6NbJjhvJ9pq7q9BY6v6Qnr68UWf+OcuzLKdi6FX9oZzbcWeb32AhjAVGk
	9yu3cB5dhrUUz2nh/4bLlTd+xR0116zFVYyTItPzC/RMDCkmB/agyYO+hYlofue7zdh+
	fUKy8dh/Jm8nrDQmVnKQF60Tcxd1bRWhs26/Uvga6XS6W3/ebpGVKpuwWSnAB3wdSi2p
	3oTQ==
X-Gm-Message-State: AGRZ1gJAYFo7qu6v9luDOK8A36Q4axXuBFENjaOOijTG3TSZQpTXzGcf
	nMlvcc/6F7LOMLYNySze5J7R2aTZjU0IKfszHGA=
X-Google-Smtp-Source: AJdET5cnxLYg2wvbZSpe7xB1c3uDlNo3bM7gOTLUPOvcdyqdf4fnREIC6rWkjRl0YRsuuZPpPiz3OygUZZMefiuFq/Y=
X-Received: by 2002:a17:906:7c52:: with SMTP id
	g18-v6mr8889059ejp.77.1542541284811; 
	Sun, 18 Nov 2018 03:41:24 -0800 (PST)
MIME-Version: 1.0
References: <20181114172739.51640-1-agraf@suse.de>
	<20181114172739.51640-4-agraf@suse.de>
In-Reply-To: <20181114172739.51640-4-agraf@suse.de>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Sun, 18 Nov 2018 19:41:13 +0800
Message-ID: <CAEUhbmWsjvvAZOH5x07aqKssHz5rMteGqW6KuPxHv_rX3AwoBw@mail.gmail.com>
Subject: Re: [PATCH v3 03/10] elf.h: Add RISC-V definitions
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
X-Received-From: 2a00:1450:4864:20::541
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
X-List-Received-Date: Sun, 18 Nov 2018 11:50:14 -0000

On Thu, Nov 15, 2018 at 1:27 AM Alexander Graf <agraf@suse.de> wrote:
>
> The RISC-V ABI document outlines ELF header structure and relocation
> information. Pull the respective magic numbers into our elf header
> so we can make use of them.
>
> Signed-off-by: Alexander Graf <agraf@suse.de>
> Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
> ---
>  include/grub/elf.h | 59 ++++++++++++++++++++++++++++++++++++++++++++++++++++++
>  1 file changed, 59 insertions(+)
>

Reviewed-by: Bin Meng <bmeng.cn@gmail.com>
Tested-by: Bin Meng <bmeng.cn@gmail.com>

