Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hLW28-0004D2-20
	for mharc-grub-devel@gnu.org; Tue, 30 Apr 2019 12:55:08 -0400
Received: from eggs.gnu.org ([209.51.188.92]:39172)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <julien.robin28@free.fr>) id 1hLW24-000490-AB
	for grub-devel@gnu.org; Tue, 30 Apr 2019 12:55:06 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <julien.robin28@free.fr>) id 1hLW0a-0001O8-4v
	for grub-devel@gnu.org; Tue, 30 Apr 2019 12:53:34 -0400
Received: from smtp1-g21.free.fr ([212.27.42.1]:5837)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <julien.robin28@free.fr>)
	id 1hLW0Z-0001NJ-Qk
	for grub-devel@gnu.org; Tue, 30 Apr 2019 12:53:32 -0400
Received: from [192.168.28.40] (unknown [86.74.176.27])
	(Authenticated sender: julien.robin28)
	by smtp1-g21.free.fr (Postfix) with ESMTPSA id C89ABB0056A;
	Tue, 30 Apr 2019 18:53:12 +0200 (CEST)
Subject: Re: [PATCH] arm: Move trampolines into code section
To: Alexander Graf <agraf@csgraf.de>, grub-devel@gnu.org
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
	Leif Lindholm <leif.lindholm@linaro.org>,
	Heinrich Schuchardt <xypron.glpk@gmx.de>,
	Steve McIntyre <steve@einval.com>, Colin Watson <cjwatson@ubuntu.com>
References: <20190430001217.19304-1-agraf@csgraf.de>
From: Julien ROBIN <julien.robin28@free.fr>
Message-ID: <7962ce12-8590-d559-8648-6f94d6cad52c@free.fr>
Date: Tue, 30 Apr 2019 18:53:12 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:60.0) Gecko/20100101
	Thunderbird/60.6.1
MIME-Version: 1.0
In-Reply-To: <20190430001217.19304-1-agraf@csgraf.de>
Content-Type: multipart/mixed; boundary="------------7604FD08A0976B45E92F98DB"
Content-Language: en-US
X-detected-operating-system: by eggs.gnu.org: Windows NT kernel [generic]
	[fuzzy]
X-Received-From: 212.27.42.1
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
X-List-Received-Date: Tue, 30 Apr 2019 16:55:06 -0000

This is a multi-part message in MIME format.
--------------7604FD08A0976B45E92F98DB
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi,
This patch applied with "[PATCH] arm: Align section alignment with 
manual relocation offset code" seems to work perfect!

I tested as much EFI things as possible, with success in every case 
(using grub-mkstandalone EFI images).

     --target=arm-linux-gnueabihf --with-platform=efi
         fine with u-boot
         fine with https://efi.akeo.ie/QEMU_EFI/
         fine with "AAVMF32_code.fd" available into Debian 
"qemu-efi-arm" package (buster and experimental)
         fine with recent versions of : 
http://snapshots.linaro.org/components/kernel/leg-virt-tianocore-edk2-upstream/latest/QEMU-ARM/

     --target=aarch64-linux-gnu --with-platform=efi
         fine with https://efi.akeo.ie/QEMU_EFI/
         fine with "AAVMF_code.fd" available into Debian 
"qemu-efi-aarch64" package (buster and experimental)
         fine with "QEMU_EFI.fd" available into Debian 
"qemu-efi-aarch64" package (buster and experimental)
         fine with recent versions of : 
http://snapshots.linaro.org/components/kernel/leg-virt-tianocore-edk2-upstream/latest/QEMU-ARM/
         fine with Asus NovaGo TP370QL (Qualcomm Snapdragon 835)

     --target=i386  --with-platform=efi
         fine with OVMF-pure-efi.fd from 
https://www.kraxel.org/repos/jenkins/edk2/edk2.git-ovmf-ia32-0-20190308.1033.ge2d3a25f1a.noarch.rpm

     --target=x86_64  --with-platform=efi
         fine with OVMF.fd (from debian packages Debian)
         fine with an Asus R510JK-DM086H (Intel Core-i5 4200H)

For arm64, i386 and x86_64, none of the 2 patches changed the size of 
those 3 efi files resulting from grub-mkstandalone (the size only 
changed for arm-efi bootarm.efi). Which tends to confirm that the 
modification only implies arm 32 bits without impacting others efi 
architectures.

It's a chance we have efficient guys working with success on those 
complicated things! Thanks and congrats for having it repaired. Even if 
I'm not the user of arm-efi (32 bits) grub versions, I missed it when 
tested the patch about aarch64-laptops support so I'm glad those more 
advanced tests helped everyone.

Of course you can add "Tested-by: Julien ROBIN <julien.robin28@free.fr>" 
if relevant. If the patch is retouched I can still do some tests, but if 
you're hurried (or in case someone need it some day) the command lines I 
used are attached.

Bye !
Julien

On 4/30/19 2:12 AM, Alexander Graf wrote:
> When creating T32->A32 transition jumps, the relocation code in grub
> will generate trampolines. These trampolines live in the .data section
> of our PE binary which means they are not marked as executable.
> 
> This misbehavior was unmasked by commit a51f953f4ee87 ("mkimage: Align
> efi sections on 4k boundary") which made the X/NX boundary more obvious
> because everything became page aligned.
> 
> To put things into proper order, let's move the arm trampolines into the
> .text section instead. That way everyone knows they are executable.
> 
> Fixes: a51f953f4ee87 ("mkimage: Align efi sections on 4k boundary")
> Reported-by: Julien ROBIN <julien.robin28@free.fr>
> Reported-by: Leif Lindholm <leif.lindholm@linaro.org>
> 
> Signed-off-by: Alexander Graf <agraf@csgraf.de>
> ---
>   util/grub-mkimagexx.c | 29 +++++++++++++----------------
>   1 file changed, 13 insertions(+), 16 deletions(-)
> 
> diff --git a/util/grub-mkimagexx.c b/util/grub-mkimagexx.c
> index 2059890c3..af23fae52 100644
> --- a/util/grub-mkimagexx.c
> +++ b/util/grub-mkimagexx.c
> @@ -2197,25 +2197,10 @@ SUFFIX (locate_sections) (Elf_Ehdr *e, const char *kernel_path,
>   	  }
>         }
>   
> -  layout->kernel_size = ALIGN_UP (layout->kernel_size + image_target->vaddr_offset,
> -			      image_target->section_align)
> -    - image_target->vaddr_offset;
> -  layout->exec_size = layout->kernel_size;
> -
> -  /* .data */
> -  for (i = 0, s = smd->sections;
> -       i < smd->num_sections;
> -       i++, s = (Elf_Shdr *) ((char *) s + smd->section_entsize))
> -    if (SUFFIX (is_data_section) (s, image_target))
> -      layout->kernel_size = SUFFIX (put_section) (s, i, layout->kernel_size, smd,
> -						  image_target);
> -
>   #ifdef MKIMAGE_ELF32
>     if (image_target->elf_target == EM_ARM)
>       {
>         grub_size_t tramp;
> -      layout->kernel_size = ALIGN_UP (layout->kernel_size + image_target->vaddr_offset,
> -				      image_target->section_align) - image_target->vaddr_offset;
>   
>         layout->kernel_size = ALIGN_UP (layout->kernel_size, 16);
>   
> @@ -2223,10 +2208,22 @@ SUFFIX (locate_sections) (Elf_Ehdr *e, const char *kernel_path,
>   				       smd->num_sections, image_target);
>   
>         layout->tramp_off = layout->kernel_size;
> -      layout->kernel_size += ALIGN_UP (tramp, 16);
>       }
>   #endif
>   
> +  layout->kernel_size = ALIGN_UP (layout->kernel_size + image_target->vaddr_offset,
> +			      image_target->section_align)
> +    - image_target->vaddr_offset;
> +  layout->exec_size = layout->kernel_size;
> +
> +  /* .data */
> +  for (i = 0, s = smd->sections;
> +       i < smd->num_sections;
> +       i++, s = (Elf_Shdr *) ((char *) s + smd->section_entsize))
> +    if (SUFFIX (is_data_section) (s, image_target))
> +      layout->kernel_size = SUFFIX (put_section) (s, i, layout->kernel_size, smd,
> +						  image_target);
> +
>     layout->bss_start = layout->kernel_size;
>     layout->end = layout->kernel_size;
>     
> 

--------------7604FD08A0976B45E92F98DB
Content-Type: text/plain; charset=UTF-8;
 name="firsts-complete-tests.txt"
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="firsts-complete-tests.txt"

I01BU1RFUiAvIEFSTSAzMiA6CgoJI0FmdGVyIGhhdmluZyBpbnN0YWxsZWQKCWFwdCBpbnN0
YWxsIHBrZy1jb25maWcgYXV0b21ha2UgYXV0b3BvaW50IGNyb3NzYnVpbGQtZXNzZW50aWFs
LWFybWhmCgoJZ2l0IGNsb25lIGdpdDovL2dpdC5zYXZhbm5haC5nbnUub3JnL2dydWIuZ2l0
ICYmIGNkIGdydWIgJiYgLi9ib290c3RyYXAgJiYgLi9jb25maWd1cmUgLS10YXJnZXQ9YXJt
LWxpbnV4LWdudWVhYmloZiAtLXdpdGgtcGxhdGZvcm09ZWZpIC0tcHJlZml4PS9ob21lL3Vz
ZXIvRGVza3RvcC9ncnViLyAmJiBtYWtlIC1qIDggJiYgbWFrZSBpbnN0YWxsCgkvaG9tZS91
c2VyL0Rlc2t0b3AvZ3J1Yi9iaW4vZ3J1Yi1ta3N0YW5kYWxvbmUgLW8gYm9vdGFybS5lZmkg
LU8gYXJtLWVmaSAtLWRpcmVjdG9yeSAvaG9tZS91c2VyL0Rlc2t0b3AvZ3J1Yi9saWIvZ3J1
Yi9hcm0tZWZpCgoJI1RoZW4gSSBjcmVhdGVkIGEgR1BUIFVTQiBTdGljayB3aXRoIEVTUC9G
QVQzMiBwYXJ0aXRpb24gKG1hcmtlZCBhcyBFRkkgU3lzdGVtIFBhcnRpdGlvbikgaW4gd2hp
Y2ggL0VGSS9ib290L2Jvb3Rhcm0uZWZpIGlzIHBsYWNlZCwgdW5tb3VudGVkIGl0LCBhbmQg
bWFkZSBhbiBpbWFnZSBvZiBpdCBhdCAvaG9tZS91c2VyL0Rlc2t0b3AvZXNwL2VzcC1tYXN0
ZXIuaW1nCgoJY2QgL2hvbWUvdXNlci9EZXNrdG9wL2VzcAoJcWVtdS1zeXN0ZW0tYXJtIC1N
IHZpcnQgLW0gNTEyIC1uZXQgbm9uZSAtbW9uaXRvciBub25lIC1wYXJhbGxlbCBub25lIC1M
IC4vIC1iaW9zIFFFTVVfRUZJX0FSTS5mZCAtZHJpdmUgZm9ybWF0PXJhdyxmaWxlPWVzcC1t
YXN0ZXIuaW1nCgotLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0KI01BU1RFUiAvIEFSTSA2NCA6CgoJZ2l0IGNsb25lIGdpdDovL2dpdC5zYXZhbm5h
aC5nbnUub3JnL2dydWIuZ2l0ICYmIGNkIGdydWIgJiYgLi9ib290c3RyYXAgJiYgLi9jb25m
aWd1cmUgLS10YXJnZXQ9YWFyY2g2NC1saW51eC1nbnUgLS13aXRoLXBsYXRmb3JtPWVmaSAt
LXByZWZpeD0vaG9tZS91c2VyL0Rlc2t0b3AvZ3J1Yi1hcm02NC1lZmkgJiYgbWFrZSAtaiA4
ICYmIG1ha2UgaW5zdGFsbAoJY2QgLi4KCS9ob21lL3VzZXIvRGVza3RvcC9ncnViLWFybTY0
LWVmaS9iaW4vZ3J1Yi1ta3N0YW5kYWxvbmUgLW8gYm9vdGFhNjQuZWZpIC1PIGFybTY0LWVm
aSAtLWRpcmVjdG9yeSAvaG9tZS91c2VyL0Rlc2t0b3AvZ3J1Yi1hcm02NC1lZmkvbGliL2dy
dWIvYXJtNjQtZWZpLwoJcWVtdS1zeXN0ZW0tYWFyY2g2NCAtTSB2aXJ0IC1jcHUgY29ydGV4
LWE1NyAtbSAyMDQ4IC1tb25pdG9yIG5vbmUgLXBhcmFsbGVsIG5vbmUgLUwgLi8gLWJpb3Mg
UUVNVV9FRklfQUE2NC5mZCAtZHJpdmUgZm9ybWF0PXJhdyxmaWxlPWVzcC1tYXN0ZXIuaW1n
CgotLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0KUUVN
VV9FRklfQVJNIGZpcm13YXJlcyA6CglodHRwczovL2VmaS5ha2VvLmllL1FFTVVfRUZJLwoJ
aHR0cHM6Ly93aWtpLmxpbmFyby5vcmcvTEVHL1VFRklmb3JRRU1VCgl3Z2V0IGh0dHA6Ly9z
bmFwc2hvdHMubGluYXJvLm9yZy9jb21wb25lbnRzL2tlcm5lbC9sZWctdmlydC10aWFub2Nv
cmUtZWRrMi11cHN0cmVhbS9sYXRlc3QvUUVNVS1BUk0vREVCVUdfR0NDNS9RRU1VX0VGSS5m
ZAoJd2dldCBodHRwOi8vc25hcHNob3RzLmxpbmFyby5vcmcvY29tcG9uZW50cy9rZXJuZWwv
bGVnLXZpcnQtdGlhbm9jb3JlLWVkazItdXBzdHJlYW0vbGF0ZXN0L1FFTVUtQVJNL1JFTEVB
U0VfR0NDNS9RRU1VX0VGSS5mZAoJCkFub3RoZXIgb25lLCBzcGxpdCBpbiAyIGZpbGVzICh0
aGUgZmlyc3Qgb25lIGNhbiBiZSB1c2VkIGFzIGJpb3MpIDoKCWh0dHBzOi8vcGFja2FnZXMu
ZGViaWFuLm9yZy9idXN0ZXIvcWVtdS1lZmktYXJtCglzZWVtcyB0aGF0IHlvdSBjYW4gdXNl
ICItZmxhc2ggZmlyc3RGaWxlIC1mbGFzaCBzZWNvbmRGaWxlIiwgaW5zdGVhZCBvZiAiLWJp
b3MgZmlyc3RGaWxlIgoKLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tCi0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLQoKQ3Jvc3NidWlsZGluZyB1LWJvb3QuYmluIGZvciBBUk0sIHVzaW5nIHg4Nl82NCBj
b21wdXRlciAoaGF2aW5nIGNyb3NzYnVpbGQtZXNzZW50aWFsLWFybWhmIGluc3RhbGxlZCkK
CglnaXQgY2xvbmUgZ2l0Oi8vZ2l0LmRlbnguZGUvdS1ib290LWVmaS5naXQKCWNkIHUtYm9v
dC1lZmkvCgltYWtlIEFSQ0g9YXJtIHFlbXVfYXJtX2RlZmNvbmZpZwoJbWFrZSBBUkNIPWFy
bSBDUk9TU19DT01QSUxFPWFybS1saW51eC1nbnVlYWJpaGYtIC1qIDgKCgojUnVubmluZyB0
aGUgL0VGSS9ib290L2Jvb3Rhcm0uZWZpIChwbGFjZWQgaW50byBlc3AtbWFzdGVyLmltZykg
ZnJvbSB1LWJvb3QuYmluIGJpb3MgOgpxZW11LXN5c3RlbS1hcm0gLU0gdmlydCAtbSA1MTIg
LW5ldCBub25lIC1tb25pdG9yIG5vbmUgLXBhcmFsbGVsIG5vbmUgLUwgVS1CT09UIC1iaW9z
IHUtYm9vdC5iaW4gLWRyaXZlIGZvcm1hdD1yYXcsZmlsZT1lc3AtbWFzdGVyLmltZwoJdmly
dGlvIHNjYW4KCXZpcnRpbyBpbmZvCgl2aXJ0aW8gcGFydAoJbG9hZCB2aXJ0aW8gMDoxICR7
a2VybmVsX2FkZHJfcn0gRUZJL2Jvb3QvYm9vdGFybS5lZmkKCWJvb3RlZmkgJHtrZXJuZWxf
YWRkcl9yfQoKCiNCdWlsZGluZyB0aGUgUkZDIG1vZGlmaWVkIEdSVUIKCW1rZGlyIC9ob21l
L3VzZXIvRGVza3RvcC9ncnViLXJmYwoJY2QgL2hvbWUvdXNlci9EZXNrdG9wL2dydWItcmZj
CglnaXQgY2xvbmUgZ2l0Oi8vZ2l0LnNhdmFubmFoLmdudS5vcmcvZ3J1Yi5naXQKCSNtb2Rp
ZnlpbmcgZ3J1Yi9pbmNsdWRlL2dydWIvZWZpL3BlMzIuaCAKCWNkIGdydWIgJiYgLi9ib290
c3RyYXAgJiYgLi9jb25maWd1cmUgLS10YXJnZXQ9YXJtLWxpbnV4LWdudWVhYmloZiAtLXdp
dGgtcGxhdGZvcm09ZWZpIC0tcHJlZml4PS9ob21lL3VzZXIvRGVza3RvcC9ncnViLXJmYy8g
JiYgbWFrZSAtaiA4ICYmIG1ha2UgaW5zdGFsbAoJY2QgLi4KCS9ob21lL3VzZXIvRGVza3Rv
cC9ncnViLXJmYy9iaW4vZ3J1Yi1ta3N0YW5kYWxvbmUgLW8gYm9vdGFybS1yZmMuZWZpIC1P
IGFybS1lZmkgLS1kaXJlY3RvcnkgL2hvbWUvdXNlci9EZXNrdG9wL2dydWItcmZjL2xpYi9n
cnViL2FybS1lZmkKCSNwbGFjaW5nIHRoZSBmaWxlIGludG8gYW4gRVNQIGFuZCBkb2luZyBh
bmQgaW1hZ2Ugb2YgaXQsIG5hbWVkIGVzcC1yZmMtYXJtLmltZwoKI1J1bm5pbmcgaXQgb24g
UUVNVSA6CglxZW11LXN5c3RlbS1hcm0gLU0gdmlydCAtbSA1MTIgLW5ldCBub25lIC1tb25p
dG9yIG5vbmUgLXBhcmFsbGVsIG5vbmUgLUwgVS1CT09UIC1iaW9zIHUtYm9vdC5iaW4gLWRy
aXZlIGZvcm1hdD1yYXcsZmlsZT1lc3AtcmZjLWFybS5pbWcKCiNPbmNlIGluc2lkZSBRRU1V
IDoKCXZpcnRpbyBzY2FuCglsb2FkIHZpcnRpbyAwOjEgJHtrZXJuZWxfYWRkcl9yfSBFRkkv
Ym9vdC9ib290YXJtLXJmYy5lZmkKCWJvb3RlZmkgJHtrZXJuZWxfYWRkcl9yfQoKPT4gV29y
a3Mgd2l0aCBtb2RpZmllZCBncnViL2luY2x1ZGUvZ3J1Yi9lZmkvcGUzMi5oLg==
--------------7604FD08A0976B45E92F98DB
Content-Type: text/plain; charset=UTF-8;
 name="grub-efi-esp-arm-intel-32-64-test-V2.txt"
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="grub-efi-esp-arm-intel-32-64-test-V2.txt"

I2FybS1lZmkgYnVpbGQgKGFmdGVyIGhhdmluZyB0aGUgcGF0Y2hlcyBhcHBsaWVkKQ0KY2Qg
Z3J1YiAmJiAuL2Jvb3RzdHJhcCAmJiAuL2NvbmZpZ3VyZSAtLXRhcmdldD1hcm0tbGludXgt
Z251ZWFiaWhmIC0td2l0aC1wbGF0Zm9ybT1lZmkgLS1wcmVmaXg9L2hvbWUvdXNlci9EZXNr
dG9wL2dydWItYXJtLTMyLyAmJiBtYWtlIC1qIDggJiYgbWFrZSBpbnN0YWxsICYmIC9ob21l
L3VzZXIvRGVza3RvcC9ncnViLWFybS0zMi9iaW4vZ3J1Yi1ta3N0YW5kYWxvbmUgLW8gYm9v
dGFybS5lZmkgLU8gYXJtLWVmaSAtLWRpcmVjdG9yeSAvaG9tZS91c2VyL0Rlc2t0b3AvZ3J1
Yi1hcm0tMzIvbGliL2dydWIvYXJtLWVmaS8NCg0KI2FybTY0LWVmaSBidWlsZCAoYWZ0ZXIg
aGF2aW5nIHRoZSBwYXRjaGVzIGFwcGxpZWQpDQpjZCBncnViICYmIC4vYm9vdHN0cmFwICYm
IC4vY29uZmlndXJlIC0tdGFyZ2V0PWFhcmNoNjQtbGludXgtZ251IC0td2l0aC1wbGF0Zm9y
bT1lZmkgLS1wcmVmaXg9L2hvbWUvdXNlci9EZXNrdG9wL2dydWItYXJtLTY0LyAmJiBtYWtl
IC1qIDggJiYgbWFrZSBpbnN0YWxsICYmIC9ob21lL3VzZXIvRGVza3RvcC9ncnViLWFybS02
NC9iaW4vZ3J1Yi1ta3N0YW5kYWxvbmUgLW8gYm9vdGFhNjQuZWZpIC1PIGFybTY0LWVmaSAt
LWRpcmVjdG9yeSAvaG9tZS91c2VyL0Rlc2t0b3AvZ3J1Yi1hcm0tNjQvbGliL2dydWIvYXJt
NjQtZWZpLw0KDQojaTM4Ni1lZmkgYnVpbGQgKGFmdGVyIGhhdmluZyB0aGUgcGF0Y2hlcyBh
cHBsaWVkKQ0KY2QgZ3J1YiAmJiAuL2Jvb3RzdHJhcCAmJiAuL2NvbmZpZ3VyZSAtLXRhcmdl
dD1pMzg2IC0td2l0aC1wbGF0Zm9ybT1lZmkgLS1wcmVmaXg9L2hvbWUvdXNlci9EZXNrdG9w
L2dydWIteDg2XzMyLyAmJiBtYWtlIC1qIDggJiYgbWFrZSBpbnN0YWxsICYmIC9ob21lL3Vz
ZXIvRGVza3RvcC9ncnViLXg4Nl8zMi9iaW4vZ3J1Yi1ta3N0YW5kYWxvbmUgLW8gYm9vdGlh
MzIuZWZpIC1PIGkzODYtZWZpIC0tZGlyZWN0b3J5IC9ob21lL3VzZXIvRGVza3RvcC9ncnVi
LXg4Nl8zMi9saWIvZ3J1Yi9pMzg2LWVmaS8NCg0KI3g4Nl82NC1lZmkgYnVpbGQgKGFmdGVy
IGhhdmluZyB0aGUgcGF0Y2hlcyBhcHBsaWVkKQ0KY2QgZ3J1YiAmJiAuL2Jvb3RzdHJhcCAm
JiAuL2NvbmZpZ3VyZSAtLXRhcmdldD14ODZfNjQgLS13aXRoLXBsYXRmb3JtPWVmaSAtLXBy
ZWZpeD0vaG9tZS91c2VyL0Rlc2t0b3AvZ3J1Yi14ODZfNjQvICYmIG1ha2UgLWogOCAmJiBt
YWtlIGluc3RhbGwgJiYgL2hvbWUvdXNlci9EZXNrdG9wL2dydWIteDg2XzY0L2Jpbi9ncnVi
LW1rc3RhbmRhbG9uZSAtbyBib290eDY0LmVmaSAtTyB4ODZfNjQtZWZpIC0tZGlyZWN0b3J5
IC9ob21lL3VzZXIvRGVza3RvcC9ncnViLXg4Nl82NC9saWIvZ3J1Yi94ODZfNjQtZWZpLw0K
DQojUGxhY2VkIHRoZSA0IGJvb3RYWFguZWZpIGZpbGVzIGludG8gL0VGSS9ib290L2Jvb3RY
WFguZWZpIG9mIGFuIFVTQiBzdGljayAoR1BULCBmYXQzMiwgbWFya2VkIEVGSSBTeXN0ZW0g
UGFyaXRpdGlvbikNCiNVc2VkIGl0IGZvciBwaHlzaWNhbCBoYXJkd2FyZSwgYW5kIG1hZGUg
YW4gaW1hZ2Ugb2YgaXQgKGdydWItZWZpLWVzcC1hcm0taW50ZWwtMzItNjQuaW1nKSBmb3Ig
UUVNVSB0ZXN0cw0KDQojYXJtLWVmaSB0ZXN0IDoNCnFlbXUtc3lzdGVtLWFybSAtTSB2aXJ0
IC1tIDUxMiAtbmV0IG5vbmUgLW1vbml0b3Igbm9uZSAtcGFyYWxsZWwgbm9uZSAtTCAuL2Fy
bS1lZmkgLWJpb3MgQUFWTUYzMl9DT0RFX2J1c3Rlci5mZCAtZHJpdmUgZm9ybWF0PXJhdyxm
aWxlPS4uL2dydWItZWZpLWVzcC1hcm0taW50ZWwtMzItNjQuaW1nDQpxZW11LXN5c3RlbS1h
cm0gLU0gdmlydCAtbSA1MTIgLW5ldCBub25lIC1tb25pdG9yIG5vbmUgLXBhcmFsbGVsIG5v
bmUgLUwgLi9hcm0tZWZpIC1iaW9zIEFBVk1GMzJfQ09ERV9leHBlcmltZW50YWwuZmQgLWRy
aXZlIGZvcm1hdD1yYXcsZmlsZT0uLi9ncnViLWVmaS1lc3AtYXJtLWludGVsLTMyLTY0Lmlt
Zw0KcWVtdS1zeXN0ZW0tYXJtIC1NIHZpcnQgLW0gNTEyIC1uZXQgbm9uZSAtbW9uaXRvciBu
b25lIC1wYXJhbGxlbCBub25lIC1MIC4vYXJtLWVmaSAtYmlvcyBRRU1VX0VGSV9BUk1fQUtF
Ty5mZCAtZHJpdmUgZm9ybWF0PXJhdyxmaWxlPS4uL2dydWItZWZpLWVzcC1hcm0taW50ZWwt
MzItNjQuaW1nDQpxZW11LXN5c3RlbS1hcm0gLU0gdmlydCAtbSA1MTIgLW5ldCBub25lIC1t
b25pdG9yIG5vbmUgLXBhcmFsbGVsIG5vbmUgLUwgLi9hcm0tZWZpIC1iaW9zIFFFTVVfRUZJ
X0FSTV9ERUJVRy5mZCAtZHJpdmUgZm9ybWF0PXJhdyxmaWxlPS4uL2dydWItZWZpLWVzcC1h
cm0taW50ZWwtMzItNjQuaW1nDQpxZW11LXN5c3RlbS1hcm0gLU0gdmlydCAtbSA1MTIgLW5l
dCBub25lIC1tb25pdG9yIG5vbmUgLXBhcmFsbGVsIG5vbmUgLUwgLi9hcm0tZWZpIC1iaW9z
IFFFTVVfRUZJX0FSTV9SRUxFQVNFLmZkIC1kcml2ZSBmb3JtYXQ9cmF3LGZpbGU9Li4vZ3J1
Yi1lZmktZXNwLWFybS1pbnRlbC0zMi02NC5pbWcNCnFlbXUtc3lzdGVtLWFybSAtTSB2aXJ0
IC1tIDUxMiAtbmV0IG5vbmUgLW1vbml0b3Igbm9uZSAtcGFyYWxsZWwgbm9uZSAtTCAuL2Fy
bS1lZmkgLWJpb3MgdS1ib290LmJpbiAtZHJpdmUgZm9ybWF0PXJhdyxmaWxlPS4uL2dydWIt
ZWZpLWVzcC1hcm0taW50ZWwtMzItNjQuaW1nDQoNCg0KI2FybTY0LWVmaSB0ZXN0IDoNCnFl
bXUtc3lzdGVtLWFhcmNoNjQgLU0gdmlydCAtY3B1IGNvcnRleC1hNTcgLW0gMjA0OCAtbW9u
aXRvciBub25lIC1wYXJhbGxlbCBub25lIC1MIC4vYXJtNjQtZWZpIC1iaW9zIEFBVk1GX0NP
REVfYnVzdGVyLmZkIC1kcml2ZSBmb3JtYXQ9cmF3LGZpbGU9Li4vZ3J1Yi1lZmktZXNwLWFy
bS1pbnRlbC0zMi02NC5pbWcNCnFlbXUtc3lzdGVtLWFhcmNoNjQgLU0gdmlydCAtY3B1IGNv
cnRleC1hNTcgLW0gMjA0OCAtbW9uaXRvciBub25lIC1wYXJhbGxlbCBub25lIC1MIC4vYXJt
NjQtZWZpIC1iaW9zIEFBVk1GX0NPREVfZXhwZXJpbWVudGFsLmZkIC1kcml2ZSBmb3JtYXQ9
cmF3LGZpbGU9Li4vZ3J1Yi1lZmktZXNwLWFybS1pbnRlbC0zMi02NC5pbWcNCnFlbXUtc3lz
dGVtLWFhcmNoNjQgLU0gdmlydCAtY3B1IGNvcnRleC1hNTcgLW0gMjA0OCAtbW9uaXRvciBu
b25lIC1wYXJhbGxlbCBub25lIC1MIC4vYXJtNjQtZWZpIC1iaW9zIFFFTVVfRUZJX0FBNjRf
QUtFTy5mZCAtZHJpdmUgZm9ybWF0PXJhdyxmaWxlPS4uL2dydWItZWZpLWVzcC1hcm0taW50
ZWwtMzItNjQuaW1nDQpxZW11LXN5c3RlbS1hYXJjaDY0IC1NIHZpcnQgLWNwdSBjb3J0ZXgt
YTU3IC1tIDIwNDggLW1vbml0b3Igbm9uZSAtcGFyYWxsZWwgbm9uZSAtTCAuL2FybTY0LWVm
aSAtYmlvcyBRRU1VX0VGSV9BQTY0X2J1c3Rlci5mZCAtZHJpdmUgZm9ybWF0PXJhdyxmaWxl
PS4uL2dydWItZWZpLWVzcC1hcm0taW50ZWwtMzItNjQuaW1nDQpxZW11LXN5c3RlbS1hYXJj
aDY0IC1NIHZpcnQgLWNwdSBjb3J0ZXgtYTU3IC1tIDIwNDggLW1vbml0b3Igbm9uZSAtcGFy
YWxsZWwgbm9uZSAtTCAuL2FybTY0LWVmaSAtYmlvcyBRRU1VX0VGSV9BQTY0X2V4cGVyaW1l
bnRhbC5mZCAtZHJpdmUgZm9ybWF0PXJhdyxmaWxlPS4uL2dydWItZWZpLWVzcC1hcm0taW50
ZWwtMzItNjQuaW1nDQpxZW11LXN5c3RlbS1hYXJjaDY0IC1NIHZpcnQgLWNwdSBjb3J0ZXgt
YTU3IC1tIDIwNDggLW1vbml0b3Igbm9uZSAtcGFyYWxsZWwgbm9uZSAtTCAuL2FybTY0LWVm
aSAtYmlvcyBRRU1VX0VGSV9BQTY0X0RFQlVHLmZkIC1kcml2ZSBmb3JtYXQ9cmF3LGZpbGU9
Li4vZ3J1Yi1lZmktZXNwLWFybS1pbnRlbC0zMi02NC5pbWcNCnFlbXUtc3lzdGVtLWFhcmNo
NjQgLU0gdmlydCAtY3B1IGNvcnRleC1hNTcgLW0gMjA0OCAtbW9uaXRvciBub25lIC1wYXJh
bGxlbCBub25lIC1MIC4vYXJtNjQtZWZpIC1iaW9zIFFFTVVfRUZJX0FBNjRfUkVMRUFTRS5m
ZCAtZHJpdmUgZm9ybWF0PXJhdyxmaWxlPS4uL2dydWItZWZpLWVzcC1hcm0taW50ZWwtMzIt
NjQuaW1nDQoNCiNpMzg2LWVmaSB0ZXN0IDoNCnFlbXUtc3lzdGVtLWkzODYgLW0gMjA0OCAt
c21wIDQgLUwgLi9pMzg2LWVmaSAtYmlvcyBPVk1GLXB1cmUtZWZpLmZkIC12Z2EgdmlydGlv
IC1kcml2ZSBmb3JtYXQ9cmF3LGZpbGU9Li4vZ3J1Yi1lZmktZXNwLWFybS1pbnRlbC0zMi02
NC5pbWcNCg0KI3g4Nl82NC1lZmkgdGVzdCA6DQpxZW11LXN5c3RlbS14ODZfNjQgLW0gMjA0
OCAtc21wIDQgLUwgL3Vzci9zaGFyZS9vdm1mIC1iaW9zIE9WTUYuZmQgLXZnYSB2aXJ0aW8g
LWRyaXZlIGZvcm1hdD1yYXcsZmlsZT0uLi9ncnViLWVmaS1lc3AtYXJtLWludGVsLTMyLTY0
LmltZw==
--------------7604FD08A0976B45E92F98DB--

