Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1noWRq-0005ak-5b
	for mharc-grub-devel@gnu.org; Tue, 10 May 2022 16:27:10 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:53204)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xypron.glpk@gmx.de>)
 id 1noWRo-0005TR-GC
 for grub-devel@gnu.org; Tue, 10 May 2022 16:27:08 -0400
Received: from mout.gmx.net ([212.227.17.22]:54127)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xypron.glpk@gmx.de>)
 id 1noWRk-0003D8-VK
 for grub-devel@gnu.org; Tue, 10 May 2022 16:27:06 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=gmx.net;
 s=badeba3b8450; t=1652214420;
 bh=5uyPQ0VefJ98oVggHA/7MlU8qun1oU0i0YuWqiEX0Ns=;
 h=X-UI-Sender-Class:Date:Subject:To:Cc:References:From:In-Reply-To;
 b=DZPHEpg47Gqm1+26ui6E0Kajt8KJM5efCakaa+PJZ8LaCsg3VR9r2Y/IcMVP32Yk9
 b7yOiPmUiL7pAc9ZYBdmZFUP/eZ/6ChsqiGAJfZrXa08QSoVRywXtYgQ4FOOtDKuGC
 7gWJ5YY875avw4QS/IA01xJMgdkGGx3gAj5Xg6VM=
X-UI-Sender-Class: 01bb95c1-4bf8-414a-932a-4f6e2808ef9c
Received: from [192.168.123.94] ([62.143.94.109]) by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1N0oBx-1o2ucz0CJB-00wkAt; Tue, 10
 May 2022 22:27:00 +0200
Message-ID: <14a949fc-a96e-852c-a93f-2e84daf9dbab@gmx.de>
Date: Tue, 10 May 2022 22:26:54 +0200
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.8.1
Subject: Re: [PATCH v2] efidisk: pass buffers with higher alignment
Content-Language: en-US
To: Stefan Agner <stefan@agner.ch>
Cc: leif@nuviainc.com, grub-devel@gnu.org
References: <af22b6a914c4aba9cce1e2d210804fcebd6d28e6.1652212718.git.stefan@agner.ch>
From: Heinrich Schuchardt <xypron.glpk@gmx.de>
In-Reply-To: <af22b6a914c4aba9cce1e2d210804fcebd6d28e6.1652212718.git.stefan@agner.ch>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:8/ZK4nU4k3WieIB63L5aUmArVykmw3fkxCeiCvTJy1AvKpswdT8
 7UkaT0pkGMCi8TwKg3FLoRkjm5GA5KM3f+C305uMODTvhAWZ9AVj5z3m+zak4jZG3O2A5ec
 VfZDYbalXgQQRhnrm8dh/PAE82P88MZBIA07TeRT4yQPIH4cA/MAhGRpUgqYB04UjSWfhOQ
 f9Q0WPt/b6EjnuqGDtfeg==
X-UI-Out-Filterresults: notjunk:1;V03:K0:ZL+88fy4Prk=:6bUa3+bPaqtYIfi/f+iDtx
 wBeWYyWVZtAXi7pVuX2egSvM603ODMeskBkyNi3W34AJT0u1h39krRgljuKKhf6vO2DnIP1Vc
 HI7L0KjD+FCX7gyuJCVL672eJEjaaGruFUee2z7SiFmukgJ++X0anOiygIBu3hwUkjSGIA98h
 yZ2xpNw/qjG/RZcS0GbcNEIylkkldyexQPdYKD0FEMb1+dFoJhZUuUUXM9Nn10p56S+xvvnOZ
 r//RCcAXmfoVGX8UqM9Vi35cL0muGGbL+mCsaYJel2tu/UGTf207WEO+7ChcBjXUrQXlEvIAa
 1zi+nLkDxc5y2FuWsrvk0CJPcd844SIVQpfnZc+pHMgV1uwNXLspUNHFht5ngXpsLXqyhMsZv
 S/u5GzUNojShiYGypj+WLn5UQb/U8/VKarPsefMC6J3M74ZYl2UvKMYuD91mv8b4uGPMAILVJ
 0uiCELLXul7aRPXl+ocnlN/bf2Y4pAtB30yl5H2uY3p/Xh0gPzaIWGtX/2Yy+GrK4N0hvWVHu
 N9M1Ffc95NdHrTIZPG+D3WfVwDV/A9MOC5uOkHLg0YqAVWeSzFZRRbV3mugkt7Ycmo/EnERDZ
 CrGkeVmZuZvh+YxbYUVMYEUaqNJWZfqZ03ItQJHOdjEgPPGUkHMRMYHaNevOvANBeIv8MTxHJ
 hl7MRz/GD5Rkl1CQCNIMJUu1la4uk6ZWqjBTXb0WptaqMuQ1QMxWSd97HOWOLk/pNmYm6U+Oe
 A8YdMXM93S0UjVNctr05RcWNMpphoob9b90R4BmgPWUqIrjH7GzKcFovT5z8bC1IM7KLHlMMB
 NpbGqM0/tzPGDg7nk8cqfrdcHTYJc9y1qaWDh8c5gL3+g7HwjNPVqzoqse55M4CGDiVyVYo5R
 70kGVBMqNMf63dBG/P0exVj6AoE4vn4BmhFXgRCIObB1PhK2T1HTKZyodZKpBC9caBgEcHYGm
 2daJyLRtuoKKKN7ZvH2FYtpHfUeOSnwOifWyMiw+wkP5UBQzhS14qpEKIMOzjbWs6OgonH3X5
 4kBu74CRqvInlwJOFEcAO6K5/RyYBIlJI+CcKBTsC7iEdVZHdcAafPgk/q7WfguO4gyAIziX9
 xfhtyzc1qfGrLc=
Received-SPF: pass client-ip=212.227.17.22; envelope-from=xypron.glpk@gmx.de;
 helo=mout.gmx.net
X-Spam_score_int: -25
X-Spam_score: -2.6
X-Spam_bar: --
X-Spam_report: (-2.6 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, FREEMAIL_FROM=0.001, NICE_REPLY_A=-0.001,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 10 May 2022 20:27:08 -0000

On 5/10/22 21:59, Stefan Agner wrote:
> Despite the UEFI specification saying "the requirement is that the
> start address of a buffer must be evenly divisible by IoAlign with
> no remainder.", it seems that a higher alignment requirement is
> neecssary on some system (e.g. a Intel NUC system with NVMe SSD).
> That particular system has IoAlign set to 2, and sometimes returns
> status 7 when buffers with alignment of 2 are passed. Things seem
> to work fine with buffers aligned to 4 bytes.
>
> It seems that some system interpret IoAlign > 1 to mean 2 ^ IoAlign.
> There is also such a hint in an example printed in the Driver Writer's
> Guide:
> ScsiPassThruMode.IoAlign =3D 2; // Data must be alligned on 4-byte bound=
ary
>
> However, some systems (e.g. U-Boot and some drivers in EDK II) do follow
> the UEFI specification.
>
> Work around by using an alignment of at least 512 bytes in case
> alignment is requested. Also make sure that IoAlign is still respected
> as per UEFI specification if a higher alignment than block size is
> requested.
>
> Note: The problem has only noticed with compressed squashfs. It seems
> that ext4 (and presumably other file system drivers) pass buffers with
> a higher alignment already.
>
> Signed-off-by: Stefan Agner <stefan@agner.ch>
> ---
>   grub-core/disk/efi/efidisk.c | 18 ++++++++++++++++--
>   1 file changed, 16 insertions(+), 2 deletions(-)
>
> diff --git a/grub-core/disk/efi/efidisk.c b/grub-core/disk/efi/efidisk.c
> index 562543b35..dec4e2e8f 100644
> --- a/grub-core/disk/efi/efidisk.c
> +++ b/grub-core/disk/efi/efidisk.c
> @@ -553,8 +553,22 @@ grub_efidisk_readwrite (struct grub_disk *disk, gru=
b_disk_addr_t sector,
>     d =3D disk->data;
>     bio =3D d->block_io;
>
> -  /* Set alignment to 1 if 0 specified */
> -  io_align =3D bio->media->io_align ? bio->media->io_align : 1;
> +  /*
> +   * If IoAlign is > 1, it should represent the required alignment. How=
ever,
> +   * some UEFI implementation on Intel NUC systems seem to use IoAlign=
=3D2 but
> +   * require 2^IoAlign.
> +   * Make sure to align to at least block size if IO alignment is requi=
red.
> +   */
> +  if (bio->media->io_align > 1)
> +    {
> +      if (bio->media->io_align < bio->media->block_size)

block_size is not required to be a power of two (though it typically
is). But io_align should be a power of two. So here some logic is
missing. E.g.

if (bio->media->io_align < bio->media->block_size &&
     !(bio->media->block_size & (bio->media->block_size - 1))

Or simply use a fixed value 512 as lower limit.

Best regards

Heinrich

> +        io_align =3D bio->media->block_size;
> +      else
> +        io_align =3D bio->media->io_align;
> +    }
> +  else
> +    io_align =3D 1;
> +
>     num_bytes =3D size << disk->log_sector_size;
>
>     if ((grub_addr_t) buf & (io_align - 1))


