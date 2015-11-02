Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Zt9W3-0004Sq-3o
	for mharc-grub-devel@gnu.org; Mon, 02 Nov 2015 02:26:55 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59404)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Zt9Vz-0004R3-B1
	for grub-devel@gnu.org; Mon, 02 Nov 2015 02:26:53 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Zt9Vw-0006lW-Ms
	for grub-devel@gnu.org; Mon, 02 Nov 2015 02:26:51 -0500
Received: from mail-wi0-x235.google.com ([2a00:1450:400c:c05::235]:33682)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Zt9Vw-0006lK-AD
	for grub-devel@gnu.org; Mon, 02 Nov 2015 02:26:48 -0500
Received: by wijp11 with SMTP id p11so45258577wij.0
	for <grub-devel@gnu.org>; Sun, 01 Nov 2015 23:26:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=hEzA0EKVQy4nxQwBiZSFDLC3d1sB4ayThkEBW6Yd8II=;
	b=PutpHji06CJQc8G2zZOS649rvyiad2LL3GNsFADNIBlA//ZhrWOMM/J/SNpq0lGwcz
	LB+j8NTD3uyBxojd/2Old52JvdlkLwvevpqQ96o3BcYs8sQFQCGociwm5q5bL8ULFNgl
	2beE1Ho78OBY239sUcY69/q+eB2KVb/s4AZVq9++fWQ+Dl7RePNB3nAMOaIrXq79NmWc
	/1vY8yeBrPTh1l/qQ/h+q5zoZIvkZdlzQ89Nl+J8k6KcxeKY4nfnroTxnrwgmvhALyZe
	RqxUNDIVNDjAyx0xsO+63K6tOkMr34L+InVT+BxDYO5PG15mvY0dW9yYjWHacRalVgK0
	G5ig==
MIME-Version: 1.0
X-Received: by 10.194.79.170 with SMTP id k10mr10476290wjx.81.1446449207830;
	Sun, 01 Nov 2015 23:26:47 -0800 (PST)
Received: by 10.27.75.146 with HTTP; Sun, 1 Nov 2015 23:26:47 -0800 (PST)
Received: by 10.27.75.146 with HTTP; Sun, 1 Nov 2015 23:26:47 -0800 (PST)
In-Reply-To: <CAEaD8JMni2=piEtktfT4F_DO1QKghhLiaO2dd3tgkLUF6ksXTA@mail.gmail.com>
References: <5633CF47.6060905@gmail.com>
	<1446280721-2087-1-git-send-email-arvidjaar@gmail.com>
	<CAEaD8JMni2=piEtktfT4F_DO1QKghhLiaO2dd3tgkLUF6ksXTA@mail.gmail.com>
Date: Mon, 2 Nov 2015 08:26:47 +0100
Message-ID: <CAEaD8JO0PRxXV3U69cvQ-+-6yCGep0eEwdQtRxxZTeWoNGbHzg@mail.gmail.com>
Subject: Re: [PATCH V2] mkimage: zero fill alignment space
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=047d7beb93c237f3ad052389b316
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::235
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
X-List-Received-Date: Mon, 02 Nov 2015 07:26:53 -0000

--047d7beb93c237f3ad052389b316
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Le 2 nov. 2015 8:25 AM, "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
a =C3=A9crit :
>
> Go ahead
>
Actually please wait till Savannah admins kill the empty commit
> Le 31 oct. 2015 9:39 AM, "Andrei Borzenkov" <arvidjaar@gmail.com> a
=C3=A9crit :
>>
>> This did not cause real problem but is good for reproducible builds. I
hit
>> it with recent bootinfoscript that displays embedded config; I was
puzzled
>> by random garbage at the end.
>>
>> Prezero memory buffer used to assemble core.img. This makes individual
>> memset redundant. Also ensure buffer is filled with zeroes in several
other
>> places.
>>
>> Also remove redundant zeroing code where we fill in the whole memory
block
>> anyway.
>>
>> ---
>>  util/grub-mkimagexx.c |  3 ++-
>>  util/mkimage.c        | 30 +++++++++---------------------
>>  2 files changed, 11 insertions(+), 22 deletions(-)
>>
>> diff --git a/util/grub-mkimagexx.c b/util/grub-mkimagexx.c
>> index 3c76d07..a1ddc62 100644
>> --- a/util/grub-mkimagexx.c
>> +++ b/util/grub-mkimagexx.c
>> @@ -101,7 +101,7 @@ SUFFIX (generate_elf) (const struct
grub_install_image_target_desc *image_target
>>    program_size =3D ALIGN_ADDR (*core_size);
>>
>>    elf_img =3D xmalloc (program_size + header_size + footer_size);
>> -  memset (elf_img, 0, program_size + header_size);
>> +  memset (elf_img, 0, program_size + header_size + footer_size);
>>    memcpy (elf_img  + header_size, *core_img, *core_size);
>>    ehdr =3D (void *) elf_img;
>>    phdr =3D (void *) (elf_img + sizeof (*ehdr));
>> @@ -1587,6 +1587,7 @@ SUFFIX (load_image) (const char *kernel_path,
size_t *exec_size,
>>      }
>>
>>    out_img =3D xmalloc (*kernel_sz + total_module_size);
>> +  memset (out_img, 0, *kernel_sz + total_module_size);
>>
>>    if (image_target->id =3D=3D IMAGE_EFI)
>>      {
>> diff --git a/util/mkimage.c b/util/mkimage.c
>> index 35df998..dc40461 100644
>> --- a/util/mkimage.c
>> +++ b/util/mkimage.c
>> @@ -992,7 +992,7 @@ grub_install_generate_image (const char *dir, const
char *prefix,
>>  {
>>    char *kernel_img, *core_img;
>>    size_t kernel_size, total_module_size, core_size, exec_size;
>> -  size_t memdisk_size =3D 0, config_size =3D 0, config_size_pure =3D 0;
>> +  size_t memdisk_size =3D 0, config_size =3D 0;
>>    size_t prefix_size =3D 0;
>>    char *kernel_path;
>>    size_t offset;
>> @@ -1043,8 +1043,7 @@ grub_install_generate_image (const char *dir,
const char *prefix,
>>
>>    if (config_path)
>>      {
>> -      config_size_pure =3D grub_util_get_image_size (config_path) + 1;
>> -      config_size =3D ALIGN_ADDR (config_size_pure);
>> +      config_size =3D ALIGN_ADDR (grub_util_get_image_size (config_path=
)
+ 1);
>>        grub_util_info ("the size of config file is 0x%"
GRUB_HOST_PRIxLONG_LONG,
>>                       (unsigned long long) config_size);
>>        total_module_size +=3D config_size + sizeof (struct
grub_module_header);
>> @@ -1080,7 +1079,10 @@ grub_install_generate_image (const char *dir,
const char *prefix,
>>        =3D grub_host_to_target32 (total_module_size);
>>
>>    if (image_target->flags & PLATFORM_FLAGS_MODULES_BEFORE_KERNEL)
>> -    memmove (kernel_img + total_module_size, kernel_img, kernel_size);
>> +    {
>> +      memmove (kernel_img + total_module_size, kernel_img, kernel_size)=
;
>> +      memset (kernel_img, 0, total_module_size);
>> +    }
>>
>>    if (image_target->voidp_sizeof =3D=3D 8)
>>      {
>> @@ -1090,7 +1092,6 @@ grub_install_generate_image (const char *dir,
const char *prefix,
>>         modinfo =3D (struct grub_module_info64 *) kernel_img;
>>        else
>>         modinfo =3D (struct grub_module_info64 *) (kernel_img +
kernel_size);
>> -      memset (modinfo, 0, sizeof (struct grub_module_info64));
>>        modinfo->magic =3D grub_host_to_target32 (GRUB_MODULE_MAGIC);
>>        modinfo->offset =3D grub_host_to_target_addr (sizeof (struct
grub_module_info64));
>>        modinfo->size =3D grub_host_to_target_addr (total_module_size);
>> @@ -1107,7 +1108,6 @@ grub_install_generate_image (const char *dir,
const char *prefix,
>>         modinfo =3D (struct grub_module_info32 *) kernel_img;
>>        else
>>         modinfo =3D (struct grub_module_info32 *) (kernel_img +
kernel_size);
>> -      memset (modinfo, 0, sizeof (struct grub_module_info32));
>>        modinfo->magic =3D grub_host_to_target32 (GRUB_MODULE_MAGIC);
>>        modinfo->offset =3D grub_host_to_target_addr (sizeof (struct
grub_module_info32));
>>        modinfo->size =3D grub_host_to_target_addr (total_module_size);
>> @@ -1120,17 +1120,14 @@ grub_install_generate_image (const char *dir,
const char *prefix,
>>    for (p =3D path_list; p; p =3D p->next)
>>      {
>>        struct grub_module_header *header;
>> -      size_t mod_size, orig_size;
>> +      size_t mod_size;
>>
>> -      orig_size =3D grub_util_get_image_size (p->name);
>> -      mod_size =3D ALIGN_ADDR (orig_size);
>> +      mod_size =3D ALIGN_ADDR (grub_util_get_image_size (p->name));
>>
>>        header =3D (struct grub_module_header *) (kernel_img + offset);
>> -      memset (header, 0, sizeof (struct grub_module_header));
>>        header->type =3D grub_host_to_target32 (OBJ_TYPE_ELF);
>>        header->size =3D grub_host_to_target32 (mod_size + sizeof
(*header));
>>        offset +=3D sizeof (*header);
>> -      memset (kernel_img + offset + orig_size, 0, mod_size - orig_size)=
;
>>
>>        grub_util_load_image (p->name, kernel_img + offset);
>>        offset +=3D mod_size;
>> @@ -1146,7 +1143,6 @@ grub_install_generate_image (const char *dir,
const char *prefix,
>>         curs =3D grub_util_get_image_size (pubkey_paths[i]);
>>
>>         header =3D (struct grub_module_header *) (kernel_img + offset);
>> -       memset (header, 0, sizeof (struct grub_module_header));
>>         header->type =3D grub_host_to_target32 (OBJ_TYPE_PUBKEY);
>>         header->size =3D grub_host_to_target32 (curs + sizeof (*header))=
;
>>         offset +=3D sizeof (*header);
>> @@ -1161,7 +1157,6 @@ grub_install_generate_image (const char *dir,
const char *prefix,
>>        struct grub_module_header *header;
>>
>>        header =3D (struct grub_module_header *) (kernel_img + offset);
>> -      memset (header, 0, sizeof (struct grub_module_header));
>>        header->type =3D grub_host_to_target32 (OBJ_TYPE_MEMDISK);
>>        header->size =3D grub_host_to_target32 (memdisk_size + sizeof
(*header));
>>        offset +=3D sizeof (*header);
>> @@ -1175,13 +1170,11 @@ grub_install_generate_image (const char *dir,
const char *prefix,
>>        struct grub_module_header *header;
>>
>>        header =3D (struct grub_module_header *) (kernel_img + offset);
>> -      memset (header, 0, sizeof (struct grub_module_header));
>>        header->type =3D grub_host_to_target32 (OBJ_TYPE_CONFIG);
>>        header->size =3D grub_host_to_target32 (config_size + sizeof
(*header));
>>        offset +=3D sizeof (*header);
>>
>>        grub_util_load_image (config_path, kernel_img + offset);
>> -      *(kernel_img + offset + config_size_pure - 1) =3D 0;
>>        offset +=3D config_size;
>>      }
>>
>> @@ -1190,12 +1183,10 @@ grub_install_generate_image (const char *dir,
const char *prefix,
>>        struct grub_module_header *header;
>>
>>        header =3D (struct grub_module_header *) (kernel_img + offset);
>> -      memset (header, 0, sizeof (struct grub_module_header));
>>        header->type =3D grub_host_to_target32 (OBJ_TYPE_PREFIX);
>>        header->size =3D grub_host_to_target32 (prefix_size + sizeof
(*header));
>>        offset +=3D sizeof (*header);
>>
>> -      grub_memset (kernel_img + offset, 0, prefix_size);
>>        grub_strcpy (kernel_img + offset, prefix);
>>        offset +=3D prefix_size;
>>      }
>> @@ -1269,15 +1260,11 @@ grub_install_generate_image (const char *dir,
const char *prefix,
>>        full_size =3D core_size + decompress_size;
>>
>>        full_img =3D xmalloc (full_size);
>> -      memset (full_img, 0, full_size);
>>
>>        memcpy (full_img, decompress_img, decompress_size);
>>
>>        memcpy (full_img + decompress_size, core_img, core_size);
>>
>> -      memset (full_img + decompress_size + core_size, 0,
>> -             full_size - (decompress_size + core_size));
>> -
>>        free (core_img);
>>        core_img =3D full_img;
>>        core_size =3D full_size;
>> @@ -1428,6 +1415,7 @@ grub_install_generate_image (const char *dir,
const char *prefix,
>>         pe_img =3D xmalloc (reloc_addr + reloc_size);
>>         memset (pe_img, 0, header_size);
>>         memcpy ((char *) pe_img + header_size, core_img, core_size);
>> +       memset ((char *) pe_img + header_size + core_size, 0, reloc_addr
- (header_size + core_size));
>>         memcpy ((char *) pe_img + reloc_addr, rel_section, reloc_size);
>>         header =3D pe_img;
>>
>> --
>> tg: (2066766..) u/mkimage-zero-pad (depends on: master)
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel

--047d7beb93c237f3ad052389b316
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr"><br>
Le=C2=A02 nov. 2015 8:25 AM, &quot;Vladimir &#39;phcoder&#39; Serbinenko&qu=
ot; &lt;<a href=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a>&gt; a =
=C3=A9crit=C2=A0:<br>
&gt;<br>
&gt; Go ahead<br>
&gt;<br>
Actually please wait till Savannah admins kill the empty commit<br>
&gt; Le=C2=A031 oct. 2015 9:39 AM, &quot;Andrei Borzenkov&quot; &lt;<a href=
=3D"mailto:arvidjaar@gmail.com">arvidjaar@gmail.com</a>&gt; a =C3=A9crit=C2=
=A0:<br>
&gt;&gt;<br>
&gt;&gt; This did not cause real problem but is good for reproducible build=
s. I hit<br>
&gt;&gt; it with recent bootinfoscript that displays embedded config; I was=
 puzzled<br>
&gt;&gt; by random garbage at the end.<br>
&gt;&gt;<br>
&gt;&gt; Prezero memory buffer used to assemble core.img. This makes indivi=
dual<br>
&gt;&gt; memset redundant. Also ensure buffer is filled with zeroes in seve=
ral other<br>
&gt;&gt; places.<br>
&gt;&gt;<br>
&gt;&gt; Also remove redundant zeroing code where we fill in the whole memo=
ry block<br>
&gt;&gt; anyway.<br>
&gt;&gt;<br>
&gt;&gt; ---<br>
&gt;&gt; =C2=A0util/grub-mkimagexx.c |=C2=A0 3 ++-<br>
&gt;&gt; =C2=A0util/mkimage.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 | 30 +++++++++----=
-----------------<br>
&gt;&gt; =C2=A02 files changed, 11 insertions(+), 22 deletions(-)<br>
&gt;&gt;<br>
&gt;&gt; diff --git a/util/grub-mkimagexx.c b/util/grub-mkimagexx.c<br>
&gt;&gt; index 3c76d07..a1ddc62 100644<br>
&gt;&gt; --- a/util/grub-mkimagexx.c<br>
&gt;&gt; +++ b/util/grub-mkimagexx.c<br>
&gt;&gt; @@ -101,7 +101,7 @@ SUFFIX (generate_elf) (const struct grub_insta=
ll_image_target_desc *image_target<br>
&gt;&gt; =C2=A0 =C2=A0program_size =3D ALIGN_ADDR (*core_size);<br>
&gt;&gt;<br>
&gt;&gt; =C2=A0 =C2=A0elf_img =3D xmalloc (program_size + header_size + foo=
ter_size);<br>
&gt;&gt; -=C2=A0 memset (elf_img, 0, program_size + header_size);<br>
&gt;&gt; +=C2=A0 memset (elf_img, 0, program_size + header_size + footer_si=
ze);<br>
&gt;&gt; =C2=A0 =C2=A0memcpy (elf_img=C2=A0 + header_size, *core_img, *core=
_size);<br>
&gt;&gt; =C2=A0 =C2=A0ehdr =3D (void *) elf_img;<br>
&gt;&gt; =C2=A0 =C2=A0phdr =3D (void *) (elf_img + sizeof (*ehdr));<br>
&gt;&gt; @@ -1587,6 +1587,7 @@ SUFFIX (load_image) (const char *kernel_path=
, size_t *exec_size,<br>
&gt;&gt; =C2=A0 =C2=A0 =C2=A0}<br>
&gt;&gt;<br>
&gt;&gt; =C2=A0 =C2=A0out_img =3D xmalloc (*kernel_sz + total_module_size);=
<br>
&gt;&gt; +=C2=A0 memset (out_img, 0, *kernel_sz + total_module_size);<br>
&gt;&gt;<br>
&gt;&gt; =C2=A0 =C2=A0if (image_target-&gt;id =3D=3D IMAGE_EFI)<br>
&gt;&gt; =C2=A0 =C2=A0 =C2=A0{<br>
&gt;&gt; diff --git a/util/mkimage.c b/util/mkimage.c<br>
&gt;&gt; index 35df998..dc40461 100644<br>
&gt;&gt; --- a/util/mkimage.c<br>
&gt;&gt; +++ b/util/mkimage.c<br>
&gt;&gt; @@ -992,7 +992,7 @@ grub_install_generate_image (const char *dir, =
const char *prefix,<br>
&gt;&gt; =C2=A0{<br>
&gt;&gt; =C2=A0 =C2=A0char *kernel_img, *core_img;<br>
&gt;&gt; =C2=A0 =C2=A0size_t kernel_size, total_module_size, core_size, exe=
c_size;<br>
&gt;&gt; -=C2=A0 size_t memdisk_size =3D 0, config_size =3D 0, config_size_=
pure =3D 0;<br>
&gt;&gt; +=C2=A0 size_t memdisk_size =3D 0, config_size =3D 0;<br>
&gt;&gt; =C2=A0 =C2=A0size_t prefix_size =3D 0;<br>
&gt;&gt; =C2=A0 =C2=A0char *kernel_path;<br>
&gt;&gt; =C2=A0 =C2=A0size_t offset;<br>
&gt;&gt; @@ -1043,8 +1043,7 @@ grub_install_generate_image (const char *dir=
, const char *prefix,<br>
&gt;&gt;<br>
&gt;&gt; =C2=A0 =C2=A0if (config_path)<br>
&gt;&gt; =C2=A0 =C2=A0 =C2=A0{<br>
&gt;&gt; -=C2=A0 =C2=A0 =C2=A0 config_size_pure =3D grub_util_get_image_siz=
e (config_path) + 1;<br>
&gt;&gt; -=C2=A0 =C2=A0 =C2=A0 config_size =3D ALIGN_ADDR (config_size_pure=
);<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 config_size =3D ALIGN_ADDR (grub_util_get_im=
age_size (config_path) + 1);<br>
&gt;&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_util_info (&quot;the size of confi=
g file is 0x%&quot; GRUB_HOST_PRIxLONG_LONG,<br>
&gt;&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 (unsigned long long) config_size);<br>
&gt;&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0total_module_size +=3D config_size + si=
zeof (struct grub_module_header);<br>
&gt;&gt; @@ -1080,7 +1079,10 @@ grub_install_generate_image (const char *di=
r, const char *prefix,<br>
&gt;&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0=3D grub_host_to_target32 (total_module=
_size);<br>
&gt;&gt;<br>
&gt;&gt; =C2=A0 =C2=A0if (image_target-&gt;flags &amp; PLATFORM_FLAGS_MODUL=
ES_BEFORE_KERNEL)<br>
&gt;&gt; -=C2=A0 =C2=A0 memmove (kernel_img + total_module_size, kernel_img=
, kernel_size);<br>
&gt;&gt; +=C2=A0 =C2=A0 {<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 memmove (kernel_img + total_module_size, ker=
nel_img, kernel_size);<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 memset (kernel_img, 0, total_module_size);<b=
r>
&gt;&gt; +=C2=A0 =C2=A0 }<br>
&gt;&gt;<br>
&gt;&gt; =C2=A0 =C2=A0if (image_target-&gt;voidp_sizeof =3D=3D 8)<br>
&gt;&gt; =C2=A0 =C2=A0 =C2=A0{<br>
&gt;&gt; @@ -1090,7 +1092,6 @@ grub_install_generate_image (const char *dir=
, const char *prefix,<br>
&gt;&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 modinfo =3D (struct grub_module_info64=
 *) kernel_img;<br>
&gt;&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0else<br>
&gt;&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 modinfo =3D (struct grub_module_info64=
 *) (kernel_img + kernel_size);<br>
&gt;&gt; -=C2=A0 =C2=A0 =C2=A0 memset (modinfo, 0, sizeof (struct grub_modu=
le_info64));<br>
&gt;&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0modinfo-&gt;magic =3D grub_host_to_targ=
et32 (GRUB_MODULE_MAGIC);<br>
&gt;&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0modinfo-&gt;offset =3D grub_host_to_tar=
get_addr (sizeof (struct grub_module_info64));<br>
&gt;&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0modinfo-&gt;size =3D grub_host_to_targe=
t_addr (total_module_size);<br>
&gt;&gt; @@ -1107,7 +1108,6 @@ grub_install_generate_image (const char *dir=
, const char *prefix,<br>
&gt;&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 modinfo =3D (struct grub_module_info32=
 *) kernel_img;<br>
&gt;&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0else<br>
&gt;&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 modinfo =3D (struct grub_module_info32=
 *) (kernel_img + kernel_size);<br>
&gt;&gt; -=C2=A0 =C2=A0 =C2=A0 memset (modinfo, 0, sizeof (struct grub_modu=
le_info32));<br>
&gt;&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0modinfo-&gt;magic =3D grub_host_to_targ=
et32 (GRUB_MODULE_MAGIC);<br>
&gt;&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0modinfo-&gt;offset =3D grub_host_to_tar=
get_addr (sizeof (struct grub_module_info32));<br>
&gt;&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0modinfo-&gt;size =3D grub_host_to_targe=
t_addr (total_module_size);<br>
&gt;&gt; @@ -1120,17 +1120,14 @@ grub_install_generate_image (const char *d=
ir, const char *prefix,<br>
&gt;&gt; =C2=A0 =C2=A0for (p =3D path_list; p; p =3D p-&gt;next)<br>
&gt;&gt; =C2=A0 =C2=A0 =C2=A0{<br>
&gt;&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0struct grub_module_header *header;<br>
&gt;&gt; -=C2=A0 =C2=A0 =C2=A0 size_t mod_size, orig_size;<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 size_t mod_size;<br>
&gt;&gt;<br>
&gt;&gt; -=C2=A0 =C2=A0 =C2=A0 orig_size =3D grub_util_get_image_size (p-&g=
t;name);<br>
&gt;&gt; -=C2=A0 =C2=A0 =C2=A0 mod_size =3D ALIGN_ADDR (orig_size);<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 mod_size =3D ALIGN_ADDR (grub_util_get_image=
_size (p-&gt;name));<br>
&gt;&gt;<br>
&gt;&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0header =3D (struct grub_module_header *=
) (kernel_img + offset);<br>
&gt;&gt; -=C2=A0 =C2=A0 =C2=A0 memset (header, 0, sizeof (struct grub_modul=
e_header));<br>
&gt;&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0header-&gt;type =3D grub_host_to_target=
32 (OBJ_TYPE_ELF);<br>
&gt;&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0header-&gt;size =3D grub_host_to_target=
32 (mod_size + sizeof (*header));<br>
&gt;&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0offset +=3D sizeof (*header);<br>
&gt;&gt; -=C2=A0 =C2=A0 =C2=A0 memset (kernel_img + offset + orig_size, 0, =
mod_size - orig_size);<br>
&gt;&gt;<br>
&gt;&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_util_load_image (p-&gt;name, kerne=
l_img + offset);<br>
&gt;&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0offset +=3D mod_size;<br>
&gt;&gt; @@ -1146,7 +1143,6 @@ grub_install_generate_image (const char *dir=
, const char *prefix,<br>
&gt;&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 curs =3D grub_util_get_image_size (pub=
key_paths[i]);<br>
&gt;&gt;<br>
&gt;&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 header =3D (struct grub_module_header =
*) (kernel_img + offset);<br>
&gt;&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0memset (header, 0, sizeof (struct grub=
_module_header));<br>
&gt;&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 header-&gt;type =3D grub_host_to_targe=
t32 (OBJ_TYPE_PUBKEY);<br>
&gt;&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 header-&gt;size =3D grub_host_to_targe=
t32 (curs + sizeof (*header));<br>
&gt;&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 offset +=3D sizeof (*header);<br>
&gt;&gt; @@ -1161,7 +1157,6 @@ grub_install_generate_image (const char *dir=
, const char *prefix,<br>
&gt;&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0struct grub_module_header *header;<br>
&gt;&gt;<br>
&gt;&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0header =3D (struct grub_module_header *=
) (kernel_img + offset);<br>
&gt;&gt; -=C2=A0 =C2=A0 =C2=A0 memset (header, 0, sizeof (struct grub_modul=
e_header));<br>
&gt;&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0header-&gt;type =3D grub_host_to_target=
32 (OBJ_TYPE_MEMDISK);<br>
&gt;&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0header-&gt;size =3D grub_host_to_target=
32 (memdisk_size + sizeof (*header));<br>
&gt;&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0offset +=3D sizeof (*header);<br>
&gt;&gt; @@ -1175,13 +1170,11 @@ grub_install_generate_image (const char *d=
ir, const char *prefix,<br>
&gt;&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0struct grub_module_header *header;<br>
&gt;&gt;<br>
&gt;&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0header =3D (struct grub_module_header *=
) (kernel_img + offset);<br>
&gt;&gt; -=C2=A0 =C2=A0 =C2=A0 memset (header, 0, sizeof (struct grub_modul=
e_header));<br>
&gt;&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0header-&gt;type =3D grub_host_to_target=
32 (OBJ_TYPE_CONFIG);<br>
&gt;&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0header-&gt;size =3D grub_host_to_target=
32 (config_size + sizeof (*header));<br>
&gt;&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0offset +=3D sizeof (*header);<br>
&gt;&gt;<br>
&gt;&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_util_load_image (config_path, kern=
el_img + offset);<br>
&gt;&gt; -=C2=A0 =C2=A0 =C2=A0 *(kernel_img + offset + config_size_pure - 1=
) =3D 0;<br>
&gt;&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0offset +=3D config_size;<br>
&gt;&gt; =C2=A0 =C2=A0 =C2=A0}<br>
&gt;&gt;<br>
&gt;&gt; @@ -1190,12 +1183,10 @@ grub_install_generate_image (const char *d=
ir, const char *prefix,<br>
&gt;&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0struct grub_module_header *header;<br>
&gt;&gt;<br>
&gt;&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0header =3D (struct grub_module_header *=
) (kernel_img + offset);<br>
&gt;&gt; -=C2=A0 =C2=A0 =C2=A0 memset (header, 0, sizeof (struct grub_modul=
e_header));<br>
&gt;&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0header-&gt;type =3D grub_host_to_target=
32 (OBJ_TYPE_PREFIX);<br>
&gt;&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0header-&gt;size =3D grub_host_to_target=
32 (prefix_size + sizeof (*header));<br>
&gt;&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0offset +=3D sizeof (*header);<br>
&gt;&gt;<br>
&gt;&gt; -=C2=A0 =C2=A0 =C2=A0 grub_memset (kernel_img + offset, 0, prefix_=
size);<br>
&gt;&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_strcpy (kernel_img + offset, prefi=
x);<br>
&gt;&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0offset +=3D prefix_size;<br>
&gt;&gt; =C2=A0 =C2=A0 =C2=A0}<br>
&gt;&gt; @@ -1269,15 +1260,11 @@ grub_install_generate_image (const char *d=
ir, const char *prefix,<br>
&gt;&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0full_size =3D core_size + decompress_si=
ze;<br>
&gt;&gt;<br>
&gt;&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0full_img =3D xmalloc (full_size);<br>
&gt;&gt; -=C2=A0 =C2=A0 =C2=A0 memset (full_img, 0, full_size);<br>
&gt;&gt;<br>
&gt;&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0memcpy (full_img, decompress_img, decom=
press_size);<br>
&gt;&gt;<br>
&gt;&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0memcpy (full_img + decompress_size, cor=
e_img, core_size);<br>
&gt;&gt;<br>
&gt;&gt; -=C2=A0 =C2=A0 =C2=A0 memset (full_img + decompress_size + core_si=
ze, 0,<br>
&gt;&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0full_size - (deco=
mpress_size + core_size));<br>
&gt;&gt; -<br>
&gt;&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0free (core_img);<br>
&gt;&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0core_img =3D full_img;<br>
&gt;&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0core_size =3D full_size;<br>
&gt;&gt; @@ -1428,6 +1415,7 @@ grub_install_generate_image (const char *dir=
, const char *prefix,<br>
&gt;&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 pe_img =3D xmalloc (reloc_addr + reloc=
_size);<br>
&gt;&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 memset (pe_img, 0, header_size);<br>
&gt;&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 memcpy ((char *) pe_img + header_size,=
 core_img, core_size);<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0memset ((char *) pe_img + header_size =
+ core_size, 0, reloc_addr - (header_size + core_size));<br>
&gt;&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 memcpy ((char *) pe_img + reloc_addr, =
rel_section, reloc_size);<br>
&gt;&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 header =3D pe_img;<br>
&gt;&gt;<br>
&gt;&gt; --<br>
&gt;&gt; tg: (2066766..) u/mkimage-zero-pad (depends on: master)<br>
&gt;&gt;<br>
&gt;&gt; _______________________________________________<br>
&gt;&gt; Grub-devel mailing list<br>
&gt;&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt;&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel">http=
s://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</p>

--047d7beb93c237f3ad052389b316--

