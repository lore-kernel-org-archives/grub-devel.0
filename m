Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mn0R3-0004BT-Ge
	for mharc-grub-devel@gnu.org; Tue, 16 Nov 2021 10:31:49 -0500
Received: from eggs.gnu.org ([209.51.188.92]:37614)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1mn0Qw-00048o-Hq
 for grub-devel@gnu.org; Tue, 16 Nov 2021 10:31:42 -0500
Received: from [2a00:1450:4864:20::534] (port=39440
 helo=mail-ed1-x534.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1mn0Qu-000516-Mn
 for grub-devel@gnu.org; Tue, 16 Nov 2021 10:31:42 -0500
Received: by mail-ed1-x534.google.com with SMTP id w1so23535259edc.6
 for <grub-devel@gnu.org>; Tue, 16 Nov 2021 07:31:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :content-transfer-encoding;
 bh=75pEmOXWSY1FF9f74+9iui0itiq7ZHc0c06iyxh0B5M=;
 b=Xh6Qqf/4ha+rzgCnfwyoiRyhSfsBrdYB/ISa657/IH+kGiW8zd4fCujZ1Aj7kFrlyv
 p0YVnVnFgotMSOcdhRLPTG/eMoyh0skHSxoabCrExgF/QKqWBIqxtFBUUetIennU9eKw
 1BqRIWCsxgV98GUWc6trRcmyhghoNJV9pG1fmOSqkuHAgFcuuNVbD96Eu2dRmdoU6prC
 Sxr9aJA0KdE1Ifg8yy4z9rkvZw1mnVlvAzsusEahlbEWCOqZBPU2g1ssU7dV75USCl3c
 7JQh1dqa7tDxdgpAB/Duz29qOVtjhWz/HJFLmG8Uu8brTvKhMptgirYj5xujK+Z3pHSq
 3KuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:content-transfer-encoding;
 bh=75pEmOXWSY1FF9f74+9iui0itiq7ZHc0c06iyxh0B5M=;
 b=CoqSBVdu0JbX2hXbmwTXMX4tFH5Z5jvCsCUM6E+6uGBcKVTu5WmKH+vwiDzMpNPKoR
 W/bmWkpU7x/KzthBkNVq61krS+VWzJ7mvxNFuGNh/xoqyetqoVde5LBMxLhI+Cdl3aN0
 BqNO4uxeR503/6bAumxCHjdFNNV0BpEGUZF0JaJ3Oz4ba4tk6LzArlhSHNi+MsicoXUj
 EHxu1ojqvIVzg9WSUWj+UGZFNOjiX7wxV09w7uX1idjF7KuhlqQYAcMQQXgBouTXMz5U
 9GfjwjKiPV2Cd5kA6KDjhCspEBMpWdACTjTl8NdZNe84W7OBwBlxqHPtX4VfKKWM4E06
 S+2w==
X-Gm-Message-State: AOAM530zloV4tDx+4vUaVuhFrItYc5VUknngz+T4jmPpm2ENnQVa3tB/
 9ixDEruzNBWYjywcV/+KjtvuAUHlGu7+2MPNkGXCyKZY/LQ=
X-Google-Smtp-Source: ABdhPJwovp5A54ghhY2uzVK19NAnfEhNncKnRJDPRozqZoX7rteRhJTngeEr0W9/+BY6JVgF/3h1wfULAUzBHkl9z24=
X-Received: by 2002:a17:906:3b84:: with SMTP id
 u4mr11065094ejf.310.1637076688552; 
 Tue, 16 Nov 2021 07:31:28 -0800 (PST)
MIME-Version: 1.0
References: <20211116034205.463101-1-dja@axtens.net>
 <20211116034205.463101-2-dja@axtens.net>
In-Reply-To: <20211116034205.463101-2-dja@axtens.net>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 16 Nov 2021 16:31:16 +0100
Message-ID: <CAEaD8JPpwPZXU=S+b43_FVpFcWv5Rk-4bg0OZXe8Jc5EgY1nDg@mail.gmail.com>
Subject: Re: [PATCH 1/2] powerpc-ieee1275: load grub at 8MB, not 2MB
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2a00:1450:4864:20::534
 (failed)
Received-SPF: pass client-ip=2a00:1450:4864:20::534;
 envelope-from=phcoder@gmail.com; helo=mail-ed1-x534.google.com
X-Spam_score_int: -12
X-Spam_score: -1.3
X-Spam_bar: -
X-Spam_report: (-1.3 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 PDS_HP_HELO_NORDNS=0.001, RCVD_IN_DNSWL_NONE=-0.0001, RDNS_NONE=0.793,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-List-Received-Date: Tue, 16 Nov 2021 15:31:42 -0000

Was it tested on powerpc-based Macs? They're still useful for
debugging and developpement despite their age

On Tue, Nov 16, 2021 at 4:42 AM Daniel Axtens <dja@axtens.net> wrote:
>
> RHEL9.0 builds were failing to boot with bizzare errors about module
> licensing.
>
> This was first reported under PFW but reproduces under SLOF.
>
> What is going wrong?
> --------------------
>
> Much debugging later, it turned out that this was because their image was
> greater than 2MB - 16KB in size:
>
>  - The core.elf was 2126152 =3D 0x207148 bytes in size with the following
>    program headers (per readelf):
>
> Entry point 0x200000
> There are 4 program headers, starting at offset 52
>
> Program Headers:
>   Type           Offset   VirtAddr   PhysAddr   FileSiz MemSiz  Flg Align
>   LOAD           0x000160 0x00200000 0x00200000 0x21f98 0x2971c RWE 0x8
>   GNU_STACK      0x0220f8 0x00000000 0x00000000 0x00000 0x00000 RWE 0x4
>   LOAD           0x0220f8 0x00232000 0x00232000 0x1e4e50 0x1e4e50 RWE 0x4
>   NOTE           0x206f48 0x00000000 0x00000000 0x00200 0x00000 R   0x4
>
>  - SLOF places the ELF file at 0x4000 (after the reserved space for
>    interrupt handlers etc.) upwards. The image was 2126152 =3D 0x207148
>    bytes in size, so it runs from 0x4000 - 0x20b148. We'll call 0x4000 th=
e
>    load address.
>
> 0x0        0x4000         0x20b148
>  |----------|--------------|
>  | reserved | ELF contents |
>
>  - SLOF then copies the first LOAD program header (for .text). That runs
>    for 0x21f98 bytes. It runs from
>       (load addr + 0x160) to (load addr + 0x160 + 0x21f98)
>     =3D 0x4160 to 0x260f8
>    and we copy it to 0x200000 to 0x221f98. This overwrites the end of the
>    image:
>
> 0x0       0x4000     0x200000        0x221f98
>  |----------|------------|---------------|
>  | reserved | ELF cont.. | .text section |
>
>  - SLOF zeros the bss up to PhysAddr + MemSize =3D 0x22971c
>
> 0x0       0x4000      0x200000       0x221f98 0x22971c
>  |----------|------------|---------------|--------|
>  | reserved | ELF cont.. | .text section | bss 0s |
>
>  - SLOF then goes to fulfil the next LOAD header (for mods), which is
>    for 0x1e4e50 bytes. We copy from
>       (load addr + 0x220f8) to (load addr + 0x220f8 + 0x1e4e50)
>     =3D 0x260f8 to 0x20af48
>    and we copy it to 0x232000 to 0x416e50:
>
> 0x0       0x4000      0x200000       0x221f98 0x22971c
>  |----------|------------|---------------|--------|
>  | reserved | ELF cont.. | .text section | bss 0s |
>                |-------------|
>                | copied area |
>             0x260f8      0x20af48
>
>    This goes poorly:
>
> 0x0       0x4000      0x200000       0x221f98 0x22971c 0x232000 0x40bf08 =
     0x416e50
>  |----------|------------|---------------|--------|-----|-----------|----=
---------|
>  | reserved | ELF cont.. | .text section | bss 0s | pad | some mods | .te=
xt start |
>
> This matches the observations on the running system - 0x40bf08 was where
> the contents of memory no longer matched the contents of the ELF file.
>
> This was reported as a license verification failure on SLOF as the
> last module's .module_license section fell past where the corruption
> began.
>
> load-base
> ---------
>
> From LoPAR:
>
> B.10.1 Load Address
>
>   The client=E2=80=99s load address is specified by the value of the load=
-base
>   Configuration Variable. The value of load-base defines the default
>   load address for client programs when using the load
>   method. Load-base shall be a real address in real mode or a virtual
>   address in virtual mode. Note that this address represents the area,
>   within the first LMB, into which the client program file will be
>   read by load; it does not correspond to the addresses at which the
>   program will be executed. All of physical memory from load-base to
>   either the start of OF physical memory or the end of physical
>   memory, whichever comes first, shall be available for loading the
>   client program.
>
>     Note: The load-base address represents the area into which the
>           client program will be read by load and does not correspond
>           to the address at which the program will be executed.
>
> We can specify load-base via setting a configuration variable, via
> CAS, or via an 1275 PowerPC Note.
>
> We can indeed override load-base and successfully load such a binary
> in SLOF. Drop to the OF shell and run:
>
> 0 > a000000 to load-base-override
> 0 > boot
>
> Sadly, asking people to drop to OF is not a super practical
> solution. SLOF ignores the 1275 PowerPC Note, which is the only thing
> we can (sanely) set in grub rather than in OF.
>
> PFW's load-base also defaults to 0x4000 but will honour the note. (The
> PFW team has been asking me to get grub to include the note and set
> appropriate values. See the next patch.)
>
> Fixing this
> -----------
>
> Unless I'm mistaken, if we want backwards compat with SLOF, we will
> need to change grub so that we ask the linker instruct the loader to
> load the program data somewhere else, giving us more headroom for the
> ELF image.
>
> This is fairly straight-forward to do. I've picked 8MB as that's a
> fairly common size for the PReP partition. We could potentially pick
> 4MB, I think I've seen some partitions that size too.
>
> The tests with powerpc32 using the OpenBIOS OF implementation seem to
> still work. I have no 32-bit Apple hardware to test on.
>
> Signed-off-by: Daniel Axtens <dja@axtens.net>
> ---
>  grub-core/Makefile.core.def | 2 +-
>  include/grub/offsets.h      | 2 +-
>  2 files changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
> index 8022e1c0a794..ce338def0f84 100644
> --- a/grub-core/Makefile.core.def
> +++ b/grub-core/Makefile.core.def
> @@ -89,7 +89,7 @@ kernel =3D {
>    i386_xen_pvh_ldflags     =3D '$(TARGET_IMG_BASE_LDOPT),0x100000';
>
>    mips_loongson_ldflags    =3D '-Wl,-Ttext,0x80200000';
> -  powerpc_ieee1275_ldflags =3D '-Wl,-Ttext,0x200000';
> +  powerpc_ieee1275_ldflags =3D '-Wl,-Ttext,0x800000';
>    sparc64_ieee1275_ldflags =3D '-Wl,-Ttext,0x4400';
>    mips_arc_ldflags    =3D '-Wl,-Ttext,$(TARGET_LINK_ADDR)';
>    mips_qemu_mips_ldflags    =3D '-Wl,-Ttext,0x80200000';
> diff --git a/include/grub/offsets.h b/include/grub/offsets.h
> index 871e1cd4c38c..8b2d6ab971be 100644
> --- a/include/grub/offsets.h
> +++ b/include/grub/offsets.h
> @@ -63,7 +63,7 @@
>  #define GRUB_KERNEL_SPARC64_IEEE1275_LINK_ADDR 0x4400
>
>  #define GRUB_KERNEL_POWERPC_IEEE1275_LINK_ALIGN 4
> -#define GRUB_KERNEL_POWERPC_IEEE1275_LINK_ADDR 0x200000
> +#define GRUB_KERNEL_POWERPC_IEEE1275_LINK_ADDR 0x800000
>
>  #define GRUB_KERNEL_MIPS_LOONGSON_LINK_ADDR         0x80200000
>
> --
> 2.32.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel



--=20
Regards
Vladimir 'phcoder' Serbinenko

