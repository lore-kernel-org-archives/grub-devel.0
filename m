Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ddJGf-0006Qs-M5
	for mharc-grub-devel@gnu.org; Thu, 03 Aug 2017 12:46:37 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38503)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ddJGb-0006Of-Tt
	for grub-devel@gnu.org; Thu, 03 Aug 2017 12:46:36 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ddJGZ-0001Lt-Vv
	for grub-devel@gnu.org; Thu, 03 Aug 2017 12:46:33 -0400
Received: from mail-yw0-x242.google.com ([2607:f8b0:4002:c05::242]:36474)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1ddJGZ-0001Ky-PG
	for grub-devel@gnu.org; Thu, 03 Aug 2017 12:46:31 -0400
Received: by mail-yw0-x242.google.com with SMTP id n83so1160148ywn.3
	for <grub-devel@gnu.org>; Thu, 03 Aug 2017 09:46:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=2vW7J+8AYlPMHq5HMAlSefUX2gA69SWtocjg3lc5AF0=;
	b=Z0+9dcmQTrkTvO8ONjDvsQZQIbF55xu0qlVo8IMItgv1VksUPJvHicSTAj8f1OJnzR
	7MUI9Id/xozmAbkX5EF8B7W0r+6LaJqTwyaPvCwzOJj1V2gPvNp3yBRww2WUZa9288r+
	ulz7BUmUOGYrhW9Z7rdCCMb3Oq8mI5gYpMxxo84QUlU2+YvNqx3YAcV6OMtpGakfP0Wg
	s319SFY2liEyQgdVcevA7fw7RsRvARJVh26Go+XHl7XcgPbf6wFF7QpM5in2MhaoxYvG
	KoeY0T9TMT2LSB3jHZHdekBci+ZTLFjKKEyv3DMuhEqXgplTXTpSi2QoN9M1fnfaeRI7
	2PHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=2vW7J+8AYlPMHq5HMAlSefUX2gA69SWtocjg3lc5AF0=;
	b=NINJ2SLnMzFPHaYvYU25vc+Sxa9VmPZT7jeJbZe6Mo5+3mI8qPGH0F2e6bGU+rGotQ
	PAutLiKjJGW+K9yIxm8wFyUvHIEoawM2oOHAxBj11GJ/EzOPJZenVfc3uITP4+i6/eeV
	q7j8iiCoGqIglp0XUl45U3lIqmviiu1VOlt2ZBbdAoGldOhFvd01S+Gbe91ppoa+09Q9
	HKA+I73nfK3YEXl57xG728h7rmkcqX4aG9Tau+BKNEmBRJ+TEMAv7KPoxYyGvlYaF0dQ
	SANynlyG7dwHYWzBkSgAIsEVayWXPhJqEyOgimrtfmbAE2rIHKenchUfgLbnvxN0E8KK
	a05A==
X-Gm-Message-State: AIVw112vwaGlcR0qtu6JM9yHJXM5tL2QMCwOOdcs2J3z/t3JmnTLNjeA
	1v2wO0SR3Gm9dTAq+wvg9+a3VVmWdKQ/
X-Received: by 10.37.196.130 with SMTP id u124mr1666454ybf.135.1501778790490; 
	Thu, 03 Aug 2017 09:46:30 -0700 (PDT)
MIME-Version: 1.0
References: <20170803100432.29913-1-leif.lindholm@linaro.org>
	<20170803100432.29913-10-leif.lindholm@linaro.org>
	<CAEaD8JPtg-aFp8sX51eT5jtbKEWphg6+5GgU9T_fFY87Z_PoHg@mail.gmail.com>
In-Reply-To: <CAEaD8JPtg-aFp8sX51eT5jtbKEWphg6+5GgU9T_fFY87Z_PoHg@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 03 Aug 2017 16:46:20 +0000
Message-ID: <CAEaD8JMMQ68sJw0Wc+W_BsWVGRbPY9HFBJ3XYxL5BeXehdOigA@mail.gmail.com>
Subject: Re: [PATCH v2 09/14] arm64 linux loader: rename functions and macros
	and move to common headers
To: The development of GRUB 2 <grub-devel@gnu.org>
Cc: Daniel Kiper <dkiper@net-space.pl>
Content-Type: multipart/alternative; boundary="94eb2c0541f05750350555dc1fa5"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4002:c05::242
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
X-List-Received-Date: Thu, 03 Aug 2017 16:46:36 -0000

--94eb2c0541f05750350555dc1fa5
Content-Type: text/plain; charset="UTF-8"

We can use armxx as an infix for names that are for both arm and aarch64

On Thu, Aug 3, 2017, 18:44 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
wrote:

>
>
> On Thu, Aug 3, 2017, 12:14 Leif Lindholm <leif.lindholm@linaro.org> wrote:
>
>> In preparation for using the linux loader for 32-bit and 64-bit
>> platforms, rename
>> grub_arm64*/GRUB_ARM64* to grub_efi*/GRUB_EFI*.
>>
>> Move prototypes for now-common functions to efi/efi.h.
>>
>> Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
>> ---
>>  grub-core/loader/arm64/linux.c    | 14 +++++++-------
>>  grub-core/loader/arm64/xen_boot.c | 12 ++++++------
>>  include/grub/arm64/linux.h        | 11 ++---------
>>  include/grub/efi/efi.h            |  4 ++++
>>  4 files changed, 19 insertions(+), 22 deletions(-)
>>
>> diff --git a/grub-core/loader/arm64/linux.c
>> b/grub-core/loader/arm64/linux.c
>> index c60469e53..8cd44230d 100644
>> --- a/grub-core/loader/arm64/linux.c
>> +++ b/grub-core/loader/arm64/linux.c
>> @@ -48,9 +48,9 @@ static grub_addr_t initrd_start;
>>  static grub_addr_t initrd_end;
>>
>>  grub_err_t
>> -grub_arm64_uefi_check_image (struct grub_arm64_linux_kernel_header * lh)
>> +grub_efi_linux_check_image (struct grub_linux_kernel_header * lh)
>>  {
>> -  if (lh->magic != GRUB_ARM64_LINUX_MAGIC)
>> +  if (lh->magic != GRUB_LINUX_MAGIC_SIGNATURE)
>>      return grub_error(GRUB_ERR_BAD_OS, "invalid magic number");
>>
>>    if ((lh->code0 & 0xffff) != GRUB_PE32_MAGIC)
>> @@ -109,7 +109,7 @@ failure:
>>  }
>>
>>  grub_err_t
>> -grub_arm64_uefi_boot_image (grub_addr_t addr, grub_size_t size, char
>> *args)
>> +grub_efi_linux_boot_image (grub_addr_t addr, grub_size_t size, char
>> *args)
>>  {
>>    grub_efi_memory_mapped_device_path_t *mempath;
>>    grub_efi_handle_t image_handle;
>> @@ -173,8 +173,8 @@ grub_linux_boot (void)
>>    if (finalize_params_linux () != GRUB_ERR_NONE)
>>      return grub_errno;
>>
>> -  return (grub_arm64_uefi_boot_image((grub_addr_t)kernel_addr,
>> -                                     kernel_size, linux_args));
>> +  return (grub_efi_linux_boot_image((grub_addr_t)kernel_addr,
>> +                                    kernel_size, linux_args));
>>  }
>>
>>  static grub_err_t
>> @@ -250,7 +250,7 @@ grub_cmd_linux (grub_command_t cmd __attribute__
>> ((unused)),
>>                 int argc, char *argv[])
>>  {
>>    grub_file_t file = 0;
>> -  struct grub_arm64_linux_kernel_header lh;
>> +  struct grub_linux_kernel_header lh;
>>
>>    grub_dl_ref (my_mod);
>>
>> @@ -269,7 +269,7 @@ grub_cmd_linux (grub_command_t cmd __attribute__
>> ((unused)),
>>    if (grub_file_read (file, &lh, sizeof (lh)) < (long) sizeof (lh))
>>      return grub_errno;
>>
>> -  if (grub_arm64_uefi_check_image (&lh) != GRUB_ERR_NONE)
>> +  if (grub_efi_linux_check_image (&lh) != GRUB_ERR_NONE)
>>      goto fail;
>>
>>    grub_loader_unset();
>> diff --git a/grub-core/loader/arm64/xen_boot.c
>> b/grub-core/loader/arm64/xen_boot.c
>> index d092a53ed..e8720584b 100644
>> --- a/grub-core/loader/arm64/xen_boot.c
>> +++ b/grub-core/loader/arm64/xen_boot.c
>> @@ -67,7 +67,7 @@ typedef enum module_type module_type_t;
>>
>>  struct xen_hypervisor_header
>>  {
>> -  struct grub_arm64_linux_kernel_header efi_head;
>> +  struct grub_linux_kernel_header efi_head;
>>
>>    /* This is always PE\0\0.  */
>>    grub_uint8_t signature[GRUB_PE32_SIGNATURE_SIZE];
>> @@ -254,9 +254,9 @@ xen_boot (void)
>>    if (err)
>>      return err;
>>
>> -  return grub_arm64_uefi_boot_image (xen_hypervisor->start,
>> -                                    xen_hypervisor->size,
>> -                                    xen_hypervisor->cmdline);
>> +  return grub_efi_linux_boot_image (xen_hypervisor->start,
>> +                                   xen_hypervisor->size,
>> +                                   xen_hypervisor->cmdline);
>>  }
>>
>>  static void
>> @@ -458,8 +458,8 @@ grub_cmd_xen_hypervisor (grub_command_t cmd
>> __attribute__ ((unused)),
>>
>>    if (grub_file_read (file, &sh, sizeof (sh)) != (long) sizeof (sh))
>>      goto fail;
>> -  if (grub_arm64_uefi_check_image
>> -      ((struct grub_arm64_linux_kernel_header *) &sh) != GRUB_ERR_NONE)
>> +  if (grub_efi_linux_check_image
>> +      ((struct grub_linux_kernel_header *) &sh) != GRUB_ERR_NONE)
>>      goto fail;
>>    grub_file_seek (file, 0);
>>
>> diff --git a/include/grub/arm64/linux.h b/include/grub/arm64/linux.h
>> index a981df5d1..e53be83b1 100644
>> --- a/include/grub/arm64/linux.h
>> +++ b/include/grub/arm64/linux.h
>> @@ -19,12 +19,10 @@
>>  #ifndef GRUB_LINUX_CPU_HEADER
>>  #define GRUB_LINUX_CPU_HEADER 1
>>
>> -#include <grub/efi/efi.h>
>> -
>> -#define GRUB_ARM64_LINUX_MAGIC 0x644d5241 /* 'ARM\x64' */
>> +#define GRUB_LINUX_MAGIC_SIGNATURE 0x644d5241 /* 'ARM\x64' */
>>
> This doesn't sound arm64-independent.
>
>>
>>  /* From linux/Documentation/arm64/booting.txt */
>> -struct grub_arm64_linux_kernel_header
>> +struct grub_linux_kernel_header
>>  {
>>
> This makes it confusing with x86 counterpart.
>
   grub_uint32_t code0;         /* Executable code */
>>    grub_uint32_t code1;         /* Executable code */
>> @@ -38,9 +36,4 @@ struct grub_arm64_linux_kernel_header
>>    grub_uint32_t hdr_offset;    /* Offset of PE/COFF header */
>>  };
>>
>> -grub_err_t grub_arm64_uefi_check_image (struct
>> grub_arm64_linux_kernel_header
>> -                                        *lh);
>> -grub_err_t grub_arm64_uefi_boot_image (grub_addr_t addr, grub_size_t
>> size,
>> -                                       char *args);
>> -
>>  #endif /* ! GRUB_LINUX_CPU_HEADER */
>> diff --git a/include/grub/efi/efi.h b/include/grub/efi/efi.h
>> index a58774efc..149969941 100644
>> --- a/include/grub/efi/efi.h
>> +++ b/include/grub/efi/efi.h
>> @@ -92,6 +92,10 @@ void *EXPORT_FUNC(grub_efi_get_firmware_fdt)(void);
>>  #endif
>>  #if defined(__aarch64__)
>>  grub_err_t EXPORT_FUNC(grub_efi_get_ram_base)(grub_addr_t *);
>> +#include <grub/cpu/linux.h>
>> +grub_err_t grub_efi_linux_check_image(struct grub_linux_kernel_header
>> *lh);
>> +grub_err_t grub_efi_linux_boot_image(grub_addr_t addr, grub_size_t size,
>> +                                    char *args);
>>  #endif
>>
>>  grub_addr_t grub_efi_modules_addr (void);
>> --
>> 2.11.0
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
>

--94eb2c0541f05750350555dc1fa5
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

We can use armxx as an infix for names that are for both arm and aarch64<br=
><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Thu, Aug 3, 2017, 18:44=
 Vladimir &#39;phcoder&#39; Serbinenko &lt;<a href=3D"mailto:phcoder@gmail.=
com">phcoder@gmail.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_q=
uote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1e=
x"><br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Thu, Aug 3, 2017,=
 12:14 Leif Lindholm &lt;<a href=3D"mailto:leif.lindholm@linaro.org" target=
=3D"_blank">leif.lindholm@linaro.org</a>&gt; wrote:<br></div><blockquote cl=
ass=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;p=
adding-left:1ex">In preparation for using the linux loader for 32-bit and 6=
4-bit platforms, rename<br>
grub_arm64*/GRUB_ARM64* to grub_efi*/GRUB_EFI*.<br>
<br>
Move prototypes for now-common functions to efi/efi.h.<br>
<br>
Signed-off-by: Leif Lindholm &lt;<a href=3D"mailto:leif.lindholm@linaro.org=
" target=3D"_blank">leif.lindholm@linaro.org</a>&gt;<br>
---<br>
=C2=A0grub-core/loader/arm64/linux.c=C2=A0 =C2=A0 | 14 +++++++-------<br>
=C2=A0grub-core/loader/arm64/xen_boot.c | 12 ++++++------<br>
=C2=A0include/grub/arm64/linux.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 | 11 ++--------=
-<br>
=C2=A0include/grub/efi/efi.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=
=A0 4 ++++<br>
=C2=A04 files changed, 19 insertions(+), 22 deletions(-)<br>
<br>
diff --git a/grub-core/loader/arm64/linux.c b/grub-core/loader/arm64/linux.=
c<br>
index c60469e53..8cd44230d 100644<br>
--- a/grub-core/loader/arm64/linux.c<br>
+++ b/grub-core/loader/arm64/linux.c<br>
@@ -48,9 +48,9 @@ static grub_addr_t initrd_start;<br>
=C2=A0static grub_addr_t initrd_end;<br>
<br>
=C2=A0grub_err_t<br>
-grub_arm64_uefi_check_image (struct grub_arm64_linux_kernel_header * lh)<b=
r>
+grub_efi_linux_check_image (struct grub_linux_kernel_header * lh)<br>
=C2=A0{<br>
-=C2=A0 if (lh-&gt;magic !=3D GRUB_ARM64_LINUX_MAGIC)<br>
+=C2=A0 if (lh-&gt;magic !=3D GRUB_LINUX_MAGIC_SIGNATURE)<br>
=C2=A0 =C2=A0 =C2=A0return grub_error(GRUB_ERR_BAD_OS, &quot;invalid magic =
number&quot;);<br>
<br>
=C2=A0 =C2=A0if ((lh-&gt;code0 &amp; 0xffff) !=3D GRUB_PE32_MAGIC)<br>
@@ -109,7 +109,7 @@ failure:<br>
=C2=A0}<br>
<br>
=C2=A0grub_err_t<br>
-grub_arm64_uefi_boot_image (grub_addr_t addr, grub_size_t size, char *args=
)<br>
+grub_efi_linux_boot_image (grub_addr_t addr, grub_size_t size, char *args)=
<br>
=C2=A0{<br>
=C2=A0 =C2=A0grub_efi_memory_mapped_device_path_t *mempath;<br>
=C2=A0 =C2=A0grub_efi_handle_t image_handle;<br>
@@ -173,8 +173,8 @@ grub_linux_boot (void)<br>
=C2=A0 =C2=A0if (finalize_params_linux () !=3D GRUB_ERR_NONE)<br>
=C2=A0 =C2=A0 =C2=A0return grub_errno;<br>
<br>
-=C2=A0 return (grub_arm64_uefi_boot_image((grub_addr_t)kernel_addr,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0kernel_size, lin=
ux_args));<br>
+=C2=A0 return (grub_efi_linux_boot_image((grub_addr_t)kernel_addr,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 kernel_size, linux_arg=
s));<br>
=C2=A0}<br>
<br>
=C2=A0static grub_err_t<br>
@@ -250,7 +250,7 @@ grub_cmd_linux (grub_command_t cmd __attribute__ ((unus=
ed)),<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 int argc, char *arg=
v[])<br>
=C2=A0{<br>
=C2=A0 =C2=A0grub_file_t file =3D 0;<br>
-=C2=A0 struct grub_arm64_linux_kernel_header lh;<br>
+=C2=A0 struct grub_linux_kernel_header lh;<br>
<br>
=C2=A0 =C2=A0grub_dl_ref (my_mod);<br>
<br>
@@ -269,7 +269,7 @@ grub_cmd_linux (grub_command_t cmd __attribute__ ((unus=
ed)),<br>
=C2=A0 =C2=A0if (grub_file_read (file, &amp;lh, sizeof (lh)) &lt; (long) si=
zeof (lh))<br>
=C2=A0 =C2=A0 =C2=A0return grub_errno;<br>
<br>
-=C2=A0 if (grub_arm64_uefi_check_image (&amp;lh) !=3D GRUB_ERR_NONE)<br>
+=C2=A0 if (grub_efi_linux_check_image (&amp;lh) !=3D GRUB_ERR_NONE)<br>
=C2=A0 =C2=A0 =C2=A0goto fail;<br>
<br>
=C2=A0 =C2=A0grub_loader_unset();<br>
diff --git a/grub-core/loader/arm64/xen_boot.c b/grub-core/loader/arm64/xen=
_boot.c<br>
index d092a53ed..e8720584b 100644<br>
--- a/grub-core/loader/arm64/xen_boot.c<br>
+++ b/grub-core/loader/arm64/xen_boot.c<br>
@@ -67,7 +67,7 @@ typedef enum module_type module_type_t;<br>
<br>
=C2=A0struct xen_hypervisor_header<br>
=C2=A0{<br>
-=C2=A0 struct grub_arm64_linux_kernel_header efi_head;<br>
+=C2=A0 struct grub_linux_kernel_header efi_head;<br>
<br>
=C2=A0 =C2=A0/* This is always PE\0\0.=C2=A0 */<br>
=C2=A0 =C2=A0grub_uint8_t signature[GRUB_PE32_SIGNATURE_SIZE];<br>
@@ -254,9 +254,9 @@ xen_boot (void)<br>
=C2=A0 =C2=A0if (err)<br>
=C2=A0 =C2=A0 =C2=A0return err;<br>
<br>
-=C2=A0 return grub_arm64_uefi_boot_image (xen_hypervisor-&gt;start,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 xen_hypervisor-&gt;siz=
e,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 xen_hypervisor-&gt;cmd=
line);<br>
+=C2=A0 return grub_efi_linux_boot_image (xen_hypervisor-&gt;start,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0xen_hypervisor-&gt;size=
,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0xen_hypervisor-&gt;cmdl=
ine);<br>
=C2=A0}<br>
<br>
=C2=A0static void<br>
@@ -458,8 +458,8 @@ grub_cmd_xen_hypervisor (grub_command_t cmd __attribute=
__ ((unused)),<br>
<br>
=C2=A0 =C2=A0if (grub_file_read (file, &amp;sh, sizeof (sh)) !=3D (long) si=
zeof (sh))<br>
=C2=A0 =C2=A0 =C2=A0goto fail;<br>
-=C2=A0 if (grub_arm64_uefi_check_image<br>
-=C2=A0 =C2=A0 =C2=A0 ((struct grub_arm64_linux_kernel_header *) &amp;sh) !=
=3D GRUB_ERR_NONE)<br>
+=C2=A0 if (grub_efi_linux_check_image<br>
+=C2=A0 =C2=A0 =C2=A0 ((struct grub_linux_kernel_header *) &amp;sh) !=3D GR=
UB_ERR_NONE)<br>
=C2=A0 =C2=A0 =C2=A0goto fail;<br>
=C2=A0 =C2=A0grub_file_seek (file, 0);<br>
<br>
diff --git a/include/grub/arm64/linux.h b/include/grub/arm64/linux.h<br>
index a981df5d1..e53be83b1 100644<br>
--- a/include/grub/arm64/linux.h<br>
+++ b/include/grub/arm64/linux.h<br>
@@ -19,12 +19,10 @@<br>
=C2=A0#ifndef GRUB_LINUX_CPU_HEADER<br>
=C2=A0#define GRUB_LINUX_CPU_HEADER 1<br>
<br>
-#include &lt;grub/efi/efi.h&gt;<br>
-<br>
-#define GRUB_ARM64_LINUX_MAGIC 0x644d5241 /* &#39;ARM\x64&#39; */<br>
+#define GRUB_LINUX_MAGIC_SIGNATURE 0x644d5241 /* &#39;ARM\x64&#39; */<br><=
/blockquote></div><div>This doesn&#39;t sound arm64-independent.</div><div =
class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0=
 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br>
=C2=A0/* From linux/Documentation/arm64/booting.txt */<br>
-struct grub_arm64_linux_kernel_header<br>
+struct grub_linux_kernel_header<br>
=C2=A0{<br></blockquote></div><div>This makes it confusing with x86 counter=
part.</div></blockquote></div><div class=3D"gmail_quote"><blockquote class=
=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padd=
ing-left:1ex"><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" =
style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
=C2=A0 =C2=A0grub_uint32_t code0;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* Execu=
table code */<br>
=C2=A0 =C2=A0grub_uint32_t code1;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* Execu=
table code */<br>
@@ -38,9 +36,4 @@ struct grub_arm64_linux_kernel_header<br>
=C2=A0 =C2=A0grub_uint32_t hdr_offset;=C2=A0 =C2=A0 /* Offset of PE/COFF he=
ader */<br>
=C2=A0};<br>
<br>
-grub_err_t grub_arm64_uefi_check_image (struct grub_arm64_linux_kernel_hea=
der<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 *lh);<br=
>
-grub_err_t grub_arm64_uefi_boot_image (grub_addr_t addr, grub_size_t size,=
<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0char *arg=
s);<br>
-<br>
=C2=A0#endif /* ! GRUB_LINUX_CPU_HEADER */<br>
diff --git a/include/grub/efi/efi.h b/include/grub/efi/efi.h<br>
index a58774efc..149969941 100644<br>
--- a/include/grub/efi/efi.h<br>
+++ b/include/grub/efi/efi.h<br>
@@ -92,6 +92,10 @@ void *EXPORT_FUNC(grub_efi_get_firmware_fdt)(void);<br>
=C2=A0#endif<br>
=C2=A0#if defined(__aarch64__)<br>
=C2=A0grub_err_t EXPORT_FUNC(grub_efi_get_ram_base)(grub_addr_t *);<br>
+#include &lt;grub/cpu/linux.h&gt;<br>
+grub_err_t grub_efi_linux_check_image(struct grub_linux_kernel_header *lh)=
;<br>
+grub_err_t grub_efi_linux_boot_image(grub_addr_t addr, grub_size_t size,<b=
r>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 char *args);<br>
=C2=A0#endif<br>
<br>
=C2=A0grub_addr_t grub_efi_modules_addr (void);<br>
--<br>
2.11.0<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div></blockquote></div>

--94eb2c0541f05750350555dc1fa5--

