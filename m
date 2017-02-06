Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cat4w-0005Uh-4q
	for mharc-grub-devel@gnu.org; Mon, 06 Feb 2017 18:52:14 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49113)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1cat4q-0005UD-46
	for grub-devel@gnu.org; Mon, 06 Feb 2017 18:52:12 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1cat4m-0005C4-8l
	for grub-devel@gnu.org; Mon, 06 Feb 2017 18:52:08 -0500
Received: from mail-vk0-x229.google.com ([2607:f8b0:400c:c05::229]:35537)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1cat4l-0005Bk-WF
	for grub-devel@gnu.org; Mon, 06 Feb 2017 18:52:04 -0500
Received: by mail-vk0-x229.google.com with SMTP id x75so67014540vke.2
	for <grub-devel@gnu.org>; Mon, 06 Feb 2017 15:52:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:from:date:message-id:subject:to;
	bh=mDFKb1d6S0byWf2U8KferD8OMozoUbtooWaXDcSDB8c=;
	b=V/unIiMIzmQbALsNcTRIvkV1OxWI5k7DC0tCxWsSUCoGIu0VmhGKTfoyTq4IFDOykD
	LZ2VKPCRG/PVMuNpV8l8lDh+13Nwk5fTciTE3ie37XqPRCr2sldIT9TCfo1xRkYCx9Ff
	VsR9gPT1cRPa3IgR+SqhGmZY/Uxm8WiyqZUWVqcM9WNro/P/qDL9aVNR5ddwCTLOzVzQ
	UUFWtQrb7ojhPcXF57sKx4aCUnMllS7gNzZV280BS3EOBlhoCUct9R4Qhn/+LOj7us4d
	UjYAr/E2pC2xEN4Dj1EtWnokAIhQl5hEbQvL0vxidX5it2u+gUWDER6+f86tmVEhI9+K
	yPpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
	bh=mDFKb1d6S0byWf2U8KferD8OMozoUbtooWaXDcSDB8c=;
	b=O8Pd3iNv7xGvc2wsUP4kwwm/KEurGij4zLbC5grJi/5s/Fnha1FzJD1jj4A7DR/3Wa
	i9ZrVrbMKyiWwNVagv/zDvCERrSVOUMMD0rD/uQ5JrAJeQiy/MjNAzaISbrolWrt5ApJ
	j/GrFafAYHK03Bhb3esUBP7xtCNePswkMsXyWL/ExNKem6wu71IPSm+PrHiB6XZTSqFF
	kuakpJqvZep7iexf22Amj34tYlNzTL4nR5zgXq88HohDEzeBQF61VfVbEK301YNtvLqt
	cs0Pl3uS6HUat1ZzmsaOav/TkEc4hVslfQHZIF9Nh30j3L7qHHlnfUckTfVX8lIP+u1l
	M4hQ==
X-Gm-Message-State: AMke39kTh/0hfqAu6zfcx5vaPfSYgO8S/As8gn+h1o6vWZDagHNdWyCff+tglUj/yRR0S0+me3/EFHb4R8NxFg==
X-Received: by 10.31.21.84 with SMTP id 81mr5997449vkv.17.1486425122964; Mon,
	06 Feb 2017 15:52:02 -0800 (PST)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 06 Feb 2017 23:51:52 +0000
Message-ID: <CAEaD8JPwUY5epqJ+=Qsmjx4C=aXJvAV2m6Ru7p1z_ndCQSpsAw@mail.gmail.com>
Subject: xen: Fix parsing of XZ kernel.
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a11430488708bea0547e55158
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400c:c05::229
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
X-List-Received-Date: Mon, 06 Feb 2017 23:52:12 -0000

--001a11430488708bea0547e55158
Content-Type: text/plain; charset=UTF-8

In case of xz, the uncompressed size is appended to xz data which confuses
our xz decompressor. Trim it.

Daniel, Andrei, Alexander, do you agree that this should go into 2.02?
---
 grub-core/loader/i386/xen_file.c | 30 ++++++++++++++++++++++++------
 1 file changed, 24 insertions(+), 6 deletions(-)

diff --git a/grub-core/loader/i386/xen_file.c
b/grub-core/loader/i386/xen_file.c
index 37f9ad8..eabaf8f 100644
--- a/grub-core/loader/i386/xen_file.c
+++ b/grub-core/loader/i386/xen_file.c
@@ -26,6 +26,8 @@ grub_xen_file (grub_file_t file)
   grub_elf_t elf;
   struct linux_kernel_header lh;
   grub_file_t off_file;
+  grub_uint32_t payload_offset, payload_length;
+  grub_uint8_t magic[6];

   elf = grub_elf_file (file, file->name);
   if (elf)
@@ -46,20 +48,36 @@ grub_xen_file (grub_file_t file)
       return NULL;
     }

-  if (lh.payload_length < 4)
+  payload_length = lh.payload_length;
+  payload_offset = (lh.setup_sects + 1) * 512
+    + lh.payload_offset;
+
+  if (payload_length < sizeof (magic))
     {
       grub_error (GRUB_ERR_BAD_OS, "payload too short");
       return NULL;
     }

   grub_dprintf ("xen", "found bzimage payload 0x%llx-0x%llx\n",
- (unsigned long long) (lh.setup_sects + 1) * 512
- + lh.payload_offset,
+ (unsigned long long) payload_offset,
  (unsigned long long) lh.payload_length);

-  off_file = grub_file_offset_open (file, (lh.setup_sects + 1) * 512
-    + lh.payload_offset,
-    lh.payload_length);
+  grub_file_seek (file, payload_offset);
+
+  if (grub_file_read (file, &magic, sizeof (magic)) != sizeof (magic))
+    {
+      if (!grub_errno)
+ grub_error (GRUB_ERR_BAD_OS, N_("premature end of file %s"),
+    file->name);
+      goto fail;
+    }
+
+  /* Kernel suffixes xz payload with their uncompressed size.
+     Trim it.  */
+  if (grub_memcmp (magic, "\3757zXZ\0", 6) == 0)
+    payload_length -= 4;
+  off_file = grub_file_offset_open (file, payload_offset,
+    payload_length);
   if (!off_file)
     goto fail;

-- 
2.9.3

--001a11430488708bea0547e55158
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>In case of xz, the uncompressed size is appended to x=
z data which confuses<br></div><div>our xz decompressor. Trim it.</div><div=
><br></div><div>Daniel, Andrei, Alexander, do you agree that this should go=
 into 2.02?</div><div>---</div><div>=C2=A0grub-core/loader/i386/xen_file.c =
| 30 ++++++++++++++++++++++++------</div><div>=C2=A01 file changed, 24 inse=
rtions(+), 6 deletions(-)</div><div><br></div><div>diff --git a/grub-core/l=
oader/i386/xen_file.c b/grub-core/loader/i386/xen_file.c</div><div>index 37=
f9ad8..eabaf8f 100644</div><div>--- a/grub-core/loader/i386/xen_file.c</div=
><div>+++ b/grub-core/loader/i386/xen_file.c</div><div>@@ -26,6 +26,8 @@ gr=
ub_xen_file (grub_file_t file)</div><div>=C2=A0 =C2=A0grub_elf_t elf;</div>=
<div>=C2=A0 =C2=A0struct linux_kernel_header lh;</div><div>=C2=A0 =C2=A0gru=
b_file_t off_file;</div><div>+ =C2=A0grub_uint32_t payload_offset, payload_=
length;</div><div>+ =C2=A0grub_uint8_t magic[6];</div><div>=C2=A0</div><div=
>=C2=A0 =C2=A0elf =3D grub_elf_file (file, file-&gt;name);</div><div>=C2=A0=
 =C2=A0if (elf)</div><div>@@ -46,20 +48,36 @@ grub_xen_file (grub_file_t fi=
le)</div><div>=C2=A0 =C2=A0 =C2=A0 =C2=A0return NULL;</div><div>=C2=A0 =C2=
=A0 =C2=A0}</div><div>=C2=A0</div><div>- =C2=A0if (lh.payload_length &lt; 4=
)</div><div>+ =C2=A0payload_length =3D lh.payload_length;</div><div>+ =C2=
=A0payload_offset =3D (lh.setup_sects + 1) * 512</div><div>+ =C2=A0 =C2=A0+=
 lh.payload_offset;</div><div>+</div><div>+ =C2=A0if (payload_length &lt; s=
izeof (magic))</div><div>=C2=A0 =C2=A0 =C2=A0{</div><div>=C2=A0 =C2=A0 =C2=
=A0 =C2=A0grub_error (GRUB_ERR_BAD_OS, &quot;payload too short&quot;);</div=
><div>=C2=A0 =C2=A0 =C2=A0 =C2=A0return NULL;</div><div>=C2=A0 =C2=A0 =C2=
=A0}</div><div>=C2=A0</div><div>=C2=A0 =C2=A0grub_dprintf (&quot;xen&quot;,=
 &quot;found bzimage payload 0x%llx-0x%llx\n&quot;,</div><div>-<span class=
=3D"Apple-tab-span" style=3D"white-space:pre">		</span>(unsigned long long)=
 (lh.setup_sects + 1) * 512</div><div>-<span class=3D"Apple-tab-span" style=
=3D"white-space:pre">		</span>+ lh.payload_offset,</div><div>+<span class=
=3D"Apple-tab-span" style=3D"white-space:pre">		</span>(unsigned long long)=
 payload_offset,</div><div>=C2=A0<span class=3D"Apple-tab-span" style=3D"wh=
ite-space:pre">		</span>(unsigned long long) lh.payload_length);</div><div>=
=C2=A0</div><div>- =C2=A0off_file =3D grub_file_offset_open (file, (lh.setu=
p_sects + 1) * 512</div><div>-<span class=3D"Apple-tab-span" style=3D"white=
-space:pre">				</span> =C2=A0 =C2=A0+ lh.payload_offset,</div><div>-<span =
class=3D"Apple-tab-span" style=3D"white-space:pre">				</span> =C2=A0 =C2=
=A0lh.payload_length);</div><div>+ =C2=A0grub_file_seek (file, payload_offs=
et);</div><div>+</div><div>+ =C2=A0if (grub_file_read (file, &amp;magic, si=
zeof (magic)) !=3D sizeof (magic))</div><div>+ =C2=A0 =C2=A0{</div><div>+ =
=C2=A0 =C2=A0 =C2=A0if (!grub_errno)</div><div>+<span class=3D"Apple-tab-sp=
an" style=3D"white-space:pre">	</span>grub_error (GRUB_ERR_BAD_OS, N_(&quot=
;premature end of file %s&quot;),</div><div>+<span class=3D"Apple-tab-span"=
 style=3D"white-space:pre">		</span> =C2=A0 =C2=A0file-&gt;name);</div><div=
>+ =C2=A0 =C2=A0 =C2=A0goto fail;</div><div>+ =C2=A0 =C2=A0}</div><div>+</d=
iv><div>+ =C2=A0/* Kernel suffixes xz payload with their uncompressed size.=
</div><div>+ =C2=A0 =C2=A0 Trim it. =C2=A0*/</div><div>+ =C2=A0if (grub_mem=
cmp (magic, &quot;\3757zXZ\0&quot;, 6) =3D=3D 0)</div><div>+ =C2=A0 =C2=A0p=
ayload_length -=3D 4;</div><div>+ =C2=A0off_file =3D grub_file_offset_open =
(file, payload_offset,</div><div>+<span class=3D"Apple-tab-span" style=3D"w=
hite-space:pre">				</span> =C2=A0 =C2=A0payload_length);</div><div>=C2=A0 =
=C2=A0if (!off_file)</div><div>=C2=A0 =C2=A0 =C2=A0goto fail;</div><div>=C2=
=A0</div><div>--=C2=A0</div><div>2.9.3</div><div><br></div></div>

--001a11430488708bea0547e55158--

