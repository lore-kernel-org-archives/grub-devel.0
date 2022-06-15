Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1o1MTf-0002ue-0C
	for mharc-grub-devel@gnu.org; Wed, 15 Jun 2022 02:26:11 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:50314)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eugene@bright.gdn>) id 1o1MSs-0002pM-Oi
 for grub-devel@gnu.org; Wed, 15 Jun 2022 02:25:23 -0400
Received: from eugene2.servers.bright.gdn ([95.216.136.5]:35476)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eugene@bright.gdn>) id 1o1MSp-00071d-Gi
 for grub-devel@gnu.org; Wed, 15 Jun 2022 02:25:18 -0400
Received: from dummy.faircode.eu (unknown [188.163.22.14])
 by eugene2.servers.bright.gdn (Postfix) with ESMTPSA id 00C8B52F5E0
 for <grub-devel@gnu.org>; Wed, 15 Jun 2022 09:25:05 +0300 (MSK)
DKIM-Filter: OpenDKIM Filter v2.10.3 eugene2.servers.bright.gdn 00C8B52F5E0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bright.gdn; s=mail;
 t=1655274306; bh=5gBCrJ8FfJ06O0UStOGX4WzTfclXo++VK/pb0rcQTLk=;
 h=Date:From:To:Subject:From;
 b=3S4Fg7w/GDIaEuIfDH/xLkT6uRYAumpw/m+Up32V+q/0RXemKiHkD8X98NOEJww3q
 4SH5IvHBeeWxgS8deQ35ZCm1uRQ54eaehIQEDmSXzC7DdCWPxCFKN1P8UD3xUoIRJH
 2AmxZSNVr3qKPmlq+360b4JOLjL2jlqFAueqlte9Q1R6GFtvTqX2SgnIe75eLNIS5J
 kFFEcS3ujHS9pmssjGsXD83PMJz/QLCEo7o0RHo3WS9D50kQmOOna898cTdRK3qS4q
 p/uJkSu6rEaUv3/xa8b60zqgISgGGbQD9CBb65VNCLrzHjMEy5X1nzdJNt85i4gbT4
 NDI1BKYU43RllYXRm/gNHuKKUzNhlA6R3bqExzaxSGWm+IsASWZODfz8p02KG7h/km
 qCbiOuz/Y3SKlZAQ8Q4BVCb3WcnFtsZKga5J7WhYUsv5OGEVJptQ4zl3yfJhpqbk2V
 n3TyCiWgJCr132BRqVzHr4xwmh7pWSxlZfCAdpFZ9n/Uz0xxWp0+qWi2qUuAGS93XH
 VqKyyBahKIamKnVCLWbeNgP02aI9bvCMxcAJQI1EX8mgsARD354puVB5IDi76F2nkp
 jkl0vM6KudHpo2/b5Hd1rvvrqEBvlSimzpLDLOrjQbaifKqFKbfdYjBHdGrRM6X7mc
 qf3G5gTEgnMPNTRICMJe0VNM=
Date: Wed, 15 Jun 2022 06:25:02 +0000 (UTC)
From: Eugene Bright <eugene@bright.gdn>
To: grub-devel@gnu.org
Message-ID: <28ae1490-1107-466d-bc35-dcb80c06898e@bright.gdn>
Subject: grub-mkimage ignores compression option
MIME-Version: 1.0
Content-Type: multipart/alternative; 
 boundary="----=_Part_6_234265294.1655274302614"
X-Correlation-ID: <28ae1490-1107-466d-bc35-dcb80c06898e@bright.gdn>
Received-SPF: pass client-ip=95.216.136.5; envelope-from=eugene@bright.gdn;
 helo=eugene2.servers.bright.gdn
X-Spam_score_int: 24
X-Spam_score: 2.4
X-Spam_bar: ++
X-Spam_report: (2.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FROM_SUSPICIOUS_NTLD=0.499,
 FROM_SUSPICIOUS_NTLD_FP=1.997, HTML_MESSAGE=0.001, PDS_OTHER_BAD_TLD=1.997,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=no autolearn_force=no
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
X-List-Received-Date: Wed, 15 Jun 2022 06:25:27 -0000
X-List-Received-Date: Wed, 15 Jun 2022 06:25:27 -0000

------=_Part_6_234265294.1655274302614
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hello!

Option --compression doesn't affect the core image size. Does it work at al=
l?

Running grub-mkimage with compression `none`
> # grub-mkimage -v -O i386-pc -p /boot btrfs -C none | wc -c
> grub-mkimage: info: the total module size is 0x1a380.
> grub-mkimage: info: reading /usr/lib/grub/i386-pc/kernel.img.
> grub-mkimage: info: locating the section .text at 0x0.
> grub-mkimage: info: locating the section .rodata at 0x5d14.
> grub-mkimage: info: locating the section .data at 0x6f40.
> grub-mkimage: info: locating the section .module_license at 0x77c0.
> grub-mkimage: info: locating the section .bss at 0x77e0.
> grub-mkimage: info: reading /usr/lib/grub/i386-pc/crypto.mod.
> grub-mkimage: info: reading /usr/lib/grub/i386-pc/gcry_crc.mod.
> grub-mkimage: info: reading /usr/lib/grub/i386-pc/gzio.mod.
> grub-mkimage: info: reading /usr/lib/grub/i386-pc/diskfilter.mod.
> grub-mkimage: info: reading /usr/lib/grub/i386-pc/raid6rec.mod.
> grub-mkimage: info: reading /usr/lib/grub/i386-pc/lzopio.mod.
> grub-mkimage: info: reading /usr/lib/grub/i386-pc/zstd.mod.
> grub-mkimage: info: reading /usr/lib/grub/i386-pc/btrfs.mod.
> grub-mkimage: info: kernel_img=3D0x7f5fb6bc1010, kernel_size=3D0x77cf.
> grub-mkimage: info: the core size is 0x10092.
> grub-mkimage: info: reading /usr/lib/grub/i386-pc/lzma_decompress.img.
> grub-mkimage: info: reading /usr/lib/grub/i386-pc/diskboot.img.
> grub-mkimage: info: writing 0x200 bytes.
> grub-mkimage: info: writing 0x10ba2 bytes.
> grub-mkimage: error: cannot sync `stdout': Invalid argument.
> 69026

Running grub-mkimage with compression `xz`
> # grub-mkimage -v -O i386-pc -p /boot btrfs -C xz | wc -c
> grub-mkimage: info: the total module size is 0x1a380.
> grub-mkimage: info: reading /usr/lib/grub/i386-pc/kernel.img.
> grub-mkimage: info: locating the section .text at 0x0.
> grub-mkimage: info: locating the section .rodata at 0x5d14.
> grub-mkimage: info: locating the section .data at 0x6f40.
> grub-mkimage: info: locating the section .module_license at 0x77c0.
> grub-mkimage: info: locating the section .bss at 0x77e0.
> grub-mkimage: info: reading /usr/lib/grub/i386-pc/crypto.mod.
> grub-mkimage: info: reading /usr/lib/grub/i386-pc/gcry_crc.mod.
> grub-mkimage: info: reading /usr/lib/grub/i386-pc/gzio.mod.
> grub-mkimage: info: reading /usr/lib/grub/i386-pc/diskfilter.mod.
> grub-mkimage: info: reading /usr/lib/grub/i386-pc/raid6rec.mod.
> grub-mkimage: info: reading /usr/lib/grub/i386-pc/lzopio.mod.
> grub-mkimage: info: reading /usr/lib/grub/i386-pc/zstd.mod.
> grub-mkimage: info: reading /usr/lib/grub/i386-pc/btrfs.mod.
> grub-mkimage: info: kernel_img=3D0x7f42a5b1d010, kernel_size=3D0x77cf.
> grub-mkimage: info: the core size is 0x10092.
> grub-mkimage: info: reading /usr/lib/grub/i386-pc/lzma_decompress.img.
> grub-mkimage: info: reading /usr/lib/grub/i386-pc/diskboot.img.
> grub-mkimage: info: writing 0x200 bytes.
> grub-mkimage: info: writing 0x10ba2 bytes.
> grub-mkimage: error: cannot sync `stdout': Invalid argument.
> 69026

Is it a problem or am I missing something?

Compression could alleviate "core.img is unusually large.=C2=A0 It
won't fit in the embedding area." issue.

https://lists.gnu.org/archive/html/grub-devel/2019-11/msg00057.html
---
Eugene Bright
IT-engineer
Tel: +380635426132

------=_Part_6_234265294.1655274302614
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 7bit

<html> 
 <head></head> 
 <body>
  <div style="font-family:sans-serif"> <span dir="ltr" style="margin-top:0; margin-bottom:0;">Hello!</span> 
   <br> 
   <br> <span dir="ltr" style="margin-top:0; margin-bottom:0;">Option --compression doesn't affect the core image size. Does it work at all?</span> 
   <br> 
   <br> <span dir="ltr" style="margin-top:0; margin-bottom:0;">Running grub-mkimage with compression `none`</span> 
   <br> <span dir="ltr" style="margin-top:0; margin-bottom:0;">&gt; # grub-mkimage -v -O i386-pc -p /boot btrfs -C none | wc -c</span> 
   <br> <span dir="ltr" style="margin-top:0; margin-bottom:0;">&gt; grub-mkimage: info: the total module size is 0x1a380.</span> 
   <br> <span dir="ltr" style="margin-top:0; margin-bottom:0;">&gt; grub-mkimage: info: reading /usr/lib/grub/i386-pc/kernel.img.</span> 
   <br> <span dir="ltr" style="margin-top:0; margin-bottom:0;">&gt; grub-mkimage: info: locating the section .text at 0x0.</span> 
   <br> <span dir="ltr" style="margin-top:0; margin-bottom:0;">&gt; grub-mkimage: info: locating the section .rodata at 0x5d14.</span> 
   <br> <span dir="ltr" style="margin-top:0; margin-bottom:0;">&gt; grub-mkimage: info: locating the section .data at 0x6f40.</span> 
   <br> <span dir="ltr" style="margin-top:0; margin-bottom:0;">&gt; grub-mkimage: info: locating the section .module_license at 0x77c0.</span> 
   <br> <span dir="ltr" style="margin-top:0; margin-bottom:0;">&gt; grub-mkimage: info: locating the section .bss at 0x77e0.</span> 
   <br> <span dir="ltr" style="margin-top:0; margin-bottom:0;">&gt; grub-mkimage: info: reading /usr/lib/grub/i386-pc/crypto.mod.</span> 
   <br> <span dir="ltr" style="margin-top:0; margin-bottom:0;">&gt; grub-mkimage: info: reading /usr/lib/grub/i386-pc/gcry_crc.mod.</span> 
   <br> <span dir="ltr" style="margin-top:0; margin-bottom:0;">&gt; grub-mkimage: info: reading /usr/lib/grub/i386-pc/gzio.mod.</span> 
   <br> <span dir="ltr" style="margin-top:0; margin-bottom:0;">&gt; grub-mkimage: info: reading /usr/lib/grub/i386-pc/diskfilter.mod.</span> 
   <br> <span dir="ltr" style="margin-top:0; margin-bottom:0;">&gt; grub-mkimage: info: reading /usr/lib/grub/i386-pc/raid6rec.mod.</span> 
   <br> <span dir="ltr" style="margin-top:0; margin-bottom:0;">&gt; grub-mkimage: info: reading /usr/lib/grub/i386-pc/lzopio.mod.</span> 
   <br> <span dir="ltr" style="margin-top:0; margin-bottom:0;">&gt; grub-mkimage: info: reading /usr/lib/grub/i386-pc/zstd.mod.</span> 
   <br> <span dir="ltr" style="margin-top:0; margin-bottom:0;">&gt; grub-mkimage: info: reading /usr/lib/grub/i386-pc/btrfs.mod.</span> 
   <br> <span dir="ltr" style="margin-top:0; margin-bottom:0;">&gt; grub-mkimage: info: kernel_img=0x7f5fb6bc1010, kernel_size=0x77cf.</span> 
   <br> <span dir="ltr" style="margin-top:0; margin-bottom:0;">&gt; grub-mkimage: info: the core size is 0x10092.</span> 
   <br> <span dir="ltr" style="margin-top:0; margin-bottom:0;">&gt; grub-mkimage: info: reading /usr/lib/grub/i386-pc/lzma_decompress.img.</span> 
   <br> <span dir="ltr" style="margin-top:0; margin-bottom:0;">&gt; grub-mkimage: info: reading /usr/lib/grub/i386-pc/diskboot.img.</span> 
   <br> <span dir="ltr" style="margin-top:0; margin-bottom:0;">&gt; grub-mkimage: info: writing 0x200 bytes.</span> 
   <br> <span dir="ltr" style="margin-top:0; margin-bottom:0;">&gt; grub-mkimage: info: writing 0x10ba2 bytes.</span> 
   <br> <span dir="ltr" style="margin-top:0; margin-bottom:0;">&gt; grub-mkimage: error: cannot sync `stdout': Invalid argument.</span> 
   <br> <span dir="ltr" style="margin-top:0; margin-bottom:0;">&gt; 69026</span> 
   <br> 
   <br> <span dir="ltr" style="margin-top:0; margin-bottom:0;">Running grub-mkimage with compression `xz`</span> 
   <br> <span dir="ltr" style="margin-top:0; margin-bottom:0;">&gt; # grub-mkimage -v -O i386-pc -p /boot btrfs -C xz | wc -c</span> 
   <br> <span dir="ltr" style="margin-top:0; margin-bottom:0;">&gt; grub-mkimage: info: the total module size is 0x1a380.</span> 
   <br> <span dir="ltr" style="margin-top:0; margin-bottom:0;">&gt; grub-mkimage: info: reading /usr/lib/grub/i386-pc/kernel.img.</span> 
   <br> <span dir="ltr" style="margin-top:0; margin-bottom:0;">&gt; grub-mkimage: info: locating the section .text at 0x0.</span> 
   <br> <span dir="ltr" style="margin-top:0; margin-bottom:0;">&gt; grub-mkimage: info: locating the section .rodata at 0x5d14.</span> 
   <br> <span dir="ltr" style="margin-top:0; margin-bottom:0;">&gt; grub-mkimage: info: locating the section .data at 0x6f40.</span> 
   <br> <span dir="ltr" style="margin-top:0; margin-bottom:0;">&gt; grub-mkimage: info: locating the section .module_license at 0x77c0.</span> 
   <br> <span dir="ltr" style="margin-top:0; margin-bottom:0;">&gt; grub-mkimage: info: locating the section .bss at 0x77e0.</span> 
   <br> <span dir="ltr" style="margin-top:0; margin-bottom:0;">&gt; grub-mkimage: info: reading /usr/lib/grub/i386-pc/crypto.mod.</span> 
   <br> <span dir="ltr" style="margin-top:0; margin-bottom:0;">&gt; grub-mkimage: info: reading /usr/lib/grub/i386-pc/gcry_crc.mod.</span> 
   <br> <span dir="ltr" style="margin-top:0; margin-bottom:0;">&gt; grub-mkimage: info: reading /usr/lib/grub/i386-pc/gzio.mod.</span> 
   <br> <span dir="ltr" style="margin-top:0; margin-bottom:0;">&gt; grub-mkimage: info: reading /usr/lib/grub/i386-pc/diskfilter.mod.</span> 
   <br> <span dir="ltr" style="margin-top:0; margin-bottom:0;">&gt; grub-mkimage: info: reading /usr/lib/grub/i386-pc/raid6rec.mod.</span> 
   <br> <span dir="ltr" style="margin-top:0; margin-bottom:0;">&gt; grub-mkimage: info: reading /usr/lib/grub/i386-pc/lzopio.mod.</span> 
   <br> <span dir="ltr" style="margin-top:0; margin-bottom:0;">&gt; grub-mkimage: info: reading /usr/lib/grub/i386-pc/zstd.mod.</span> 
   <br> <span dir="ltr" style="margin-top:0; margin-bottom:0;">&gt; grub-mkimage: info: reading /usr/lib/grub/i386-pc/btrfs.mod.</span> 
   <br> <span dir="ltr" style="margin-top:0; margin-bottom:0;">&gt; grub-mkimage: info: kernel_img=0x7f42a5b1d010, kernel_size=0x77cf.</span> 
   <br> <span dir="ltr" style="margin-top:0; margin-bottom:0;">&gt; grub-mkimage: info: the core size is 0x10092.</span> 
   <br> <span dir="ltr" style="margin-top:0; margin-bottom:0;">&gt; grub-mkimage: info: reading /usr/lib/grub/i386-pc/lzma_decompress.img.</span> 
   <br> <span dir="ltr" style="margin-top:0; margin-bottom:0;">&gt; grub-mkimage: info: reading /usr/lib/grub/i386-pc/diskboot.img.</span> 
   <br> <span dir="ltr" style="margin-top:0; margin-bottom:0;">&gt; grub-mkimage: info: writing 0x200 bytes.</span> 
   <br> <span dir="ltr" style="margin-top:0; margin-bottom:0;">&gt; grub-mkimage: info: writing 0x10ba2 bytes.</span> 
   <br> <span dir="ltr" style="margin-top:0; margin-bottom:0;">&gt; grub-mkimage: error: cannot sync `stdout': Invalid argument.</span> 
   <br> <span dir="ltr" style="margin-top:0; margin-bottom:0;">&gt; 69026</span> 
   <br> 
   <br> <span dir="ltr" style="margin-top:0; margin-bottom:0;">Is it a problem or am I missing something?</span> 
   <br> 
   <br> <span dir="ltr" style="margin-top:0; margin-bottom:0;">Compression could alleviate "core.img is unusually large.&nbsp; It</span> 
   <br> <span dir="ltr" style="margin-top:0; margin-bottom:0;">won't fit in the embedding area." issue.</span> 
   <br> 
   <br> <span dir="ltr" style="margin-top:0; margin-bottom:0;">https://lists.gnu.org/archive/html/grub-devel/2019-11/msg00057.html</span> 
   <br> 
  </div>
  <div> <span dir="ltr" style="margin-top:0; margin-bottom:0;">---</span> 
   <br> <span dir="ltr" style="margin-top:0; margin-bottom:0;">Eugene Bright</span> 
   <br> <span dir="ltr" style="margin-top:0; margin-bottom:0;">IT-engineer</span> 
   <br> <span dir="ltr" style="margin-top:0; margin-bottom:0;">Tel: +380635426132</span> 
   <br> 
  </div>  
 </body>
</html>
------=_Part_6_234265294.1655274302614--

