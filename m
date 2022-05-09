Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1no8ux-00058W-V9
	for mharc-grub-devel@gnu.org; Mon, 09 May 2022 15:19:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:36702)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xypron.glpk@gmx.de>)
 id 1no8uw-00054s-FS
 for grub-devel@gnu.org; Mon, 09 May 2022 15:19:38 -0400
Received: from mout.gmx.net ([212.227.17.21]:39927)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xypron.glpk@gmx.de>)
 id 1no8uu-00088R-F6
 for grub-devel@gnu.org; Mon, 09 May 2022 15:19:38 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=gmx.net;
 s=badeba3b8450; t=1652123971;
 bh=+6o3SIq2Wbq9yNbPO7A2jBkvJnCxdqAtEY77jAJikJI=;
 h=X-UI-Sender-Class:Date:Subject:To:Cc:References:From:In-Reply-To;
 b=JQobwd/9U6svqvJTIzErtUc/xWn+OXiejVWrFXERCaROu4BepVVn+CWpiyKcR6RIc
 BGy+5A1jrSah67xlhL6ZemwG/2iUGKroJeG6BSs7Wtsa5ZwIyMBtL3lrOIwQgI9M74
 psDoItGBJG0i9OnjdaVJGmCqFe+lYbExjIokVC4g=
X-UI-Sender-Class: 01bb95c1-4bf8-414a-932a-4f6e2808ef9c
Received: from [192.168.123.94] ([62.143.94.109]) by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1N3se8-1nwydX1E2q-00zko3; Mon, 09
 May 2022 21:19:31 +0200
Message-ID: <28588620-7141-eeaa-4fc7-a871143d1431@gmx.de>
Date: Mon, 9 May 2022 21:19:30 +0200
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.8.1
Subject: Re: [PATCH] efidisk: pass buffers with higher alignment
Content-Language: en-US
To: Stefan Agner <stefan@agner.ch>
Cc: leif@nuviainc.com, The development of GNU GRUB <grub-devel@gnu.org>
References: <a1f9fe773450de25258e1e3aa3d2625d85a929b9.1651758823.git.stefan@agner.ch>
From: Heinrich Schuchardt <xypron.glpk@gmx.de>
In-Reply-To: <a1f9fe773450de25258e1e3aa3d2625d85a929b9.1651758823.git.stefan@agner.ch>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:GiEbKFceL+UrhVEcwb90zxHDX6PAdtW4ACXj8W3b6PPqT1tCfcM
 8HqRvOymiZhrc0HVHF45S0eGtAMrMEVLUa7jdyvcXcTkFSZkOUkfEetPHFPo+5jmTmbedqC
 V2xRcP7Nz8/OqglIpQVheubwQKdZDpP9wUEBPXsuaBUoFKlFzxFTtZzmvhAOpVJBK+xV21W
 aXgQKWEKnuPaaN+BHppVQ==
X-UI-Out-Filterresults: notjunk:1;V03:K0:+yKil2xNAfc=:otenK+SKH8tGY6FlnwawWq
 gnr2BWb1rJTErEh7YFPljM3VjpmUdDjZ6nO1aE7bs4xCat9D0JEBwh022pV888cHOSw/7E17j
 7E0Nxyh1obN9GXVek7TmqD+at42qnfHcgi0/QC6RnI+i59Rj09WdO/cXbpuvqshRQ8Lv9riWH
 uBhF1rVIEP0aNxLUNvEC/fdpNTnzL0V9ONQpum9JXeepP4czTQaRToZlBPpPgLCHMXIVjqV3H
 tmTbc5QFupguMTnausF5bULZmdgOUcAnAg8X2nB03kb6bgfRJfJvuipxkBb7WeWgr7QNWNNXc
 NuvFqyI9dug8VlKoXufv/sTW/1t5eM6nXFlfiFCamu92+C63lJ/eMJwNoP4RLU2mTxKSMOu7c
 dbwaPP6EysxihRZJt+OXEeObuqZQJSvOOrUAA7e/Cs7aFFGiJS9FEIdv0mxjMULatYeQLg5Ql
 KfQCDDOCvGNJXHIlILGlv3EliZ+K170MnYUVfl9MZOhGrgzNxmga7nB6mZzoX4AjfZj7oUBem
 +LR1WllBwQq3RVmZy1ZnyL28ky6VJU/rmRLv9HqTwK3GZkM8WIk8b5i7IDPnYk8iUmwQwKs1F
 iTTV7+UzLxyK+qhvfW84KKPG3INO260xRdyRfNL+n+r4mmbvMYVaOfrZkOE2auA3TGiv4MD5y
 98P7FLcR/5/mb7yjPmJ2XhHPlAVYb8mkb0I3rx5SQxjvBv2vJ0WCDeA2L+4DDHNejugytFJn1
 X28LI7VXnI4kFFDLocR00VCkmdXqNMnHcxlp8e13cgax+whPgtXs8rqod4lo7Dtn8IrETFaV5
 0SXLEyE6r5VUGIqdrspRlWlhZI/26I+BvBerrF2+Yub3xM5FghHFsb/Thq/hfrEpCsKq6u7dm
 /CyGipKhHNWudz+PUkyQRjy+oN3Sv+UQ5CixInWEEmbAyhGe7XkKTvyK/iR6V12RS2731U+XB
 UPzfhHoiC5k5DYGuKSg0ORjCu5OLCUOrI5ELTNt7GXkGMn1BtziTUXGFesbaC+gg3aMHf53I3
 Pr2J2HSVX8faIau0y+l+Wf5tC8197Xqnsvaaby32TtseCAQ677KjzkPbQk2fcemxOYo/OCUAh
 JK2JoZkLii89o0=
Received-SPF: pass client-ip=212.227.17.21; envelope-from=xypron.glpk@gmx.de;
 helo=mout.gmx.net
X-Spam_score_int: -25
X-Spam_score: -2.6
X-Spam_bar: --
X-Spam_report: (-2.6 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, FREEMAIL_FROM=0.001, NICE_REPLY_A=-0.001,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 09 May 2022 19:19:38 -0000

On 5/5/22 15:54, Stefan Agner wrote:
> Despite the UEFI specification saying "the requirement is that the
> start address of a buffer must be evenly divisible by IoAlign with
> no remainder.", it seems that a higher alignment requirement is
> neecssary on some system (e.g. a Intel NUC system with NVMe SSD).
> That particular system has IoAlign set to 2, and sometimes returns
> status 7 when buffers with alignment of 2 are passed. Things seem
> to work fine with buffers aligned to 4 bytes.
>
> It seems that IoAlign > 1 means 2 ^ IoAlign. There is also such a hint
> in an example printed in the Driver Writer's Guide:
> ScsiPassThruMode.IoAlign =3D 2; // Data must be alligned on 4-byte bound=
ary
>
> Pass 2 ^ IoAlign aligned buffers to make sure GRUB2 works properly on
> all systems.
>
> Note: The problem has only noticed with compressed squashfs. It seems
> that ext4 (and presumably other file system drivers) pass buffers with
> a higher alignment already.
>
> Signed-off-by: Stefan Agner <stefan@agner.ch>
> ---
>   grub-core/disk/efi/efidisk.c | 12 ++++++++++--
>   1 file changed, 10 insertions(+), 2 deletions(-)
>
> diff --git a/grub-core/disk/efi/efidisk.c b/grub-core/disk/efi/efidisk.c
> index f077b5f55..0fc2f0826 100644
> --- a/grub-core/disk/efi/efidisk.c
> +++ b/grub-core/disk/efi/efidisk.c
> @@ -553,8 +553,16 @@ grub_efidisk_readwrite (struct grub_disk *disk, gru=
b_disk_addr_t sector,
>     d =3D disk->data;
>     bio =3D d->block_io;
>
> -  /* Set alignment to 1 if 0 specified */
> -  io_align =3D bio->media->io_align ? bio->media->io_align : 1;
> +  /*
> +   * If IoAlign is > 1, it means alignment by 2^IoAlign

The UEFI specification unambiguously says:

"IoAlign must be a power of 2, and the requirement is that the start
address of a buffer must be evenly divisible by IoAlign with no remainder.=
"

For instance U-Boot will set this value to the sector size (typically
512). As

   0 =3D=3D (int)(1 << 512)

with your code below you would set the alignment to 0 for U-Boot which
is obviously wrong.

There may be UEFI implementations that are broken. To support these you
might want to set the alignment value to the maximum of sector size and
media->io_align.

Best regards

Heinrich

> +   * Note: UEFI spec claims alignment by IoAlign. But there are systems
> +   * with IoAlign=3D2 which return status 7 if 2 bytes aligned buffers =
are
> +   * passed.
> +   */
> +  if (bio->media->io_align > 1)
> +    io_align =3D 1 << bio->media->io_align;
> +  else
> +    io_align =3D 1;
>     num_bytes =3D size << disk->log_sector_size;
>
>     if ((grub_addr_t) buf & (io_align - 1))


