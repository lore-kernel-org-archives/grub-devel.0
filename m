Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gMwrg-0006Io-7E
	for mharc-grub-devel@gnu.org; Wed, 14 Nov 2018 10:14:00 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48665)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bmeng.cn@gmail.com>) id 1gMwqL-0005Yg-KV
	for grub-devel@gnu.org; Wed, 14 Nov 2018 10:12:38 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bmeng.cn@gmail.com>) id 1gMwqK-0006hq-Pw
	for grub-devel@gnu.org; Wed, 14 Nov 2018 10:12:37 -0500
Received: from mail-ed1-x544.google.com ([2a00:1450:4864:20::544]:36101)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <bmeng.cn@gmail.com>) id 1gMwqI-0006T2-HM
	for grub-devel@gnu.org; Wed, 14 Nov 2018 10:12:34 -0500
Received: by mail-ed1-x544.google.com with SMTP id f23so4727949edb.3
	for <grub-devel@gnu.org>; Wed, 14 Nov 2018 07:12:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=iZT4Yu6szEoI9bROQmsnrIpP02C2HNtbvarAUnVbQVA=;
	b=bWlrZ8cYf828T5VTdF8/K99NRBUmVYgt6/b+H2Pb8wuyAdBBmHeZ+cLW9fzkcCkD4J
	8KUqoMMyzP9y/uePQ/rek+WaeMwo2of71cAXhoJFa9OPi4rTTALJ9G90Lp/vbVp9UA19
	/t2tzPblougQ2BnppDBG+9YD3QEOW8rQdVQFj/YtwJF7Y1PGu4pNSrpyJ4PPsfitg5Eu
	S6HtE1N0DBGJUNNRdtomnw/wIJGGF3z3a64VcFA4IM6qkxmPnxWR7ubpulvSdz3paCIO
	Zy9lRUXEqGD5wuCw+nA44XKfAJFSYlGwcD5p3jDrn9kukow0At0ryebB4OHauQ8WsoZ0
	O6ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=iZT4Yu6szEoI9bROQmsnrIpP02C2HNtbvarAUnVbQVA=;
	b=gUFPcZ3r0qoR6rags2J2M8P/IHh57htTrSh3WQ0No6dKG46ekAnZs9j/VVpoofNFX9
	khMICYOfDyHKNWE+aaH7sVjVrn5q7I5K1amx3vgZ9Od1G++EJPFGBnA3FThTlUmS6TW4
	sU3k8Wi2pJDM5n8bxL2+GIiyUr3NgVsKHEY6j9BNOz89r7F222AJiwOpxOVKEiRar8fp
	Z0NB9Z2O6TnJiX1vfgC4/du1aHUNO8epUpsUCbcfJ27AMpb4qdmQ0rBRpmTQJTMp90UO
	7rr+BdwiO0TDKSRejiLwAm/nNu6K75yXU7Wy/UwiYZ1WLQ27r7y7yKF/+7g1WN5RS4Ru
	AiLw==
X-Gm-Message-State: AGRZ1gJDFFDvw6EH0h426c04DdSrr0e1gWXAOyw/aCKLskCzGvyWg5is
	wEwa4YHrkXWdFsOVSxS987/Z9ICYB4VSDVpYClE=
X-Google-Smtp-Source: AJdET5ePp1ylbf0Q0ATc1X7jpJfT/TaMvd7azaowg+QKvHlyXJAndW0LTAoSX0D2cAfan887UTqy1AEX98Nk4zMQo6M=
X-Received: by 2002:a50:9a45:: with SMTP id
	o63-v6mr2441722edb.105.1542208343742; 
	Wed, 14 Nov 2018 07:12:23 -0800 (PST)
MIME-Version: 1.0
References: <20181114131138.43713-1-agraf@suse.de>
	<20181114131138.43713-3-agraf@suse.de>
In-Reply-To: <20181114131138.43713-3-agraf@suse.de>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Wed, 14 Nov 2018 23:12:12 +0800
Message-ID: <CAEUhbmWPp6F+JaaRGi8dUcXUoX-gNwWjCkuK42ePLPa6oDA7fg@mail.gmail.com>
Subject: Re: [PATCH v2 02/10] PE: Add RISC-V definitions
To: Alexander Graf <agraf@suse.de>
Cc: grub-devel@gnu.org, leif.lindholm@linaro.org, pjones@redhat.com, 
	paul.walmsley@sifive.com, david.abdurachmanov@gmail.com,
	atish.patra@wdc.com, 
	schwab@suse.de, mchang@suse.com, Alistair.Francis@wdc.com, 
	Lukas Auer <lukas.auer@aisec.fraunhofer.de>, greentime@andestech.com, 
	rickchen36@gmail.com
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::544
X-Mailman-Approved-At: Wed, 14 Nov 2018 10:13:56 -0500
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
X-List-Received-Date: Wed, 14 Nov 2018 15:12:38 -0000

On Wed, Nov 14, 2018 at 9:11 PM Alexander Graf <agraf@suse.de> wrote:
>
> The PE format defines magic numbers as well as relocation identifiers for
> RISC-V. Add them to our include file, so we can make use of them.
>
> Signed-off-by: Alexander Graf <agraf@suse.de>
> Reviewed-by: Leif Lindholm <leif.lindholm@linaro.org>
> Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
> ---
>  include/grub/efi/pe32.h | 5 +++++
>  1 file changed, 5 insertions(+)
>

Reviewed-by: Bin Meng <bmeng.cn@gmail.com>
Tested via 'bootefi' command from U-Boot on QEMU riscv64
Tested-by: Bin Meng <bmeng.cn@gmail.com>

