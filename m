Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XhXvb-00006Z-2D
	for mharc-grub-devel@gnu.org; Fri, 24 Oct 2014 02:00:47 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42830)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mail.weber.wang@gmail.com>) id 1XhXvX-00006A-CT
	for grub-devel@gnu.org; Fri, 24 Oct 2014 02:00:44 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mail.weber.wang@gmail.com>) id 1XhXvS-0005k9-Vr
	for grub-devel@gnu.org; Fri, 24 Oct 2014 02:00:43 -0400
Received: from mail-yh0-x234.google.com ([2607:f8b0:4002:c01::234]:37385)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mail.weber.wang@gmail.com>) id 1XhXvS-0005jA-HA
	for grub-devel@gnu.org; Fri, 24 Oct 2014 02:00:38 -0400
Received: by mail-yh0-f52.google.com with SMTP id f10so2858843yha.39
	for <grub-devel@gnu.org>; Thu, 23 Oct 2014 23:00:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to:content-type;
	bh=cw0qzDf16Jmzv9plAqXSwxGcpR4nH+4Q60xn9/d1uDo=;
	b=zlu4L3gkzOQVoAGl/RPiHs9Qyky/+YvYVgkS19s2fsDwgRWQHxkuythEBkXKf8pFKr
	vBoVPnmlRJ1AP+v+GaOk+EK0y6JbvCGtGcD3UFzRkXBiaED+IQ7H3r/zui5jwaQGupTt
	dFqHDIziHqv5GAy8V3qNFnFFPZGDWJCvyhqbc4JIKcY1Tzk/1v+idc+GqSyT4HEDZKhP
	LfffYJiY9B7iPhN4126H/5eE8DDbHcdwXpzzFEXPLGvj0YEwD/0ENlf7QjbqIzUETWRY
	TZyQgmFgarFyuksHaszBSTWD/KfAJ69feHaoQxz3DPtBf8wsOOgDRcps/j1U4ehGypZn
	X5IA==
MIME-Version: 1.0
X-Received: by 10.170.72.7 with SMTP id o7mr2762416yko.73.1414130437559; Thu,
	23 Oct 2014 23:00:37 -0700 (PDT)
Received: by 10.53.12.172 with HTTP; Thu, 23 Oct 2014 23:00:37 -0700 (PDT)
Date: Fri, 24 Oct 2014 14:00:37 +0800
Message-ID: <CAAZN+A1=N_N3Mxte15aYnRfZrAhFN-+Py+1nmEigC13FYTNpuA@mail.gmail.com>
Subject: "couldn't terminate EFI services" error caused by buggy BIOS and the
	workaround
From: Wang Weber <mail.weber.wang@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=001a113b34aa659d84050624e61d
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4002:c01::234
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
X-List-Received-Date: Fri, 24 Oct 2014 06:00:44 -0000

--001a113b34aa659d84050624e61d
Content-Type: text/plain; charset=UTF-8

Hi,

I am using grub-1.99 on a x86 platform. The BIOS is originated from AMI and
customized a little by our company. When booting up Linux 3.X, I can see
the error message "couldn't terminate EFI services".

According to the colaberate debug by both SW/FW side, it is found that
before grub calls EFI API exit_boot_services(), the internal finish_key is
changed. See the following code and notes for details.


Code from GRUB-1.99
=====================================

  if (grub_efi_get_memory_map (&finish_mmap_size, finish_mmap_buf,
&finish_key,
                               &finish_desc_size, &finish_desc_version) < 0)
    return grub_error (GRUB_ERR_IO, "couldn't retrieve memory map");
  if (outbuf && *outbuf_size < finish_mmap_size)
    return grub_error (GRUB_ERR_IO, "memory map buffer is too small");
  finish_mmap_buf = grub_malloc (finish_mmap_size);
  if (!finish_mmap_buf)
    return grub_errno;
  if (grub_efi_get_memory_map (&finish_mmap_size, finish_mmap_buf,
&finish_key,
                               &finish_desc_size, &finish_desc_version) <=
0)      <== see note 1
    return grub_error (GRUB_ERR_IO, "couldn't retrieve memory map");
  b = grub_efi_system_table->boot_services;
  status = efi_call_2 (b->exit_boot_services,
grub_efi_image_handle,    <== see note 2
                       finish_key);
  if (status != GRUB_EFI_SUCCESS)
    return grub_error (GRUB_ERR_IO, "couldn't terminate EFI services");

Note 1:
BIOS returns the memory map and the finish_key = X

Note 2:
BIOS changes the memory map and the internal finish_key becomes X+1, so the
input finish_key does not match the interna key, the API call fails.

======================================


Since the BIOS core is from AMI we cannot correct the FW behavior so we did
a small modification to the GRUB (see below). We retry the exit boot
service API and this solves the problem.
Please consider if this modification is reasonable for future grub releases.

PS. I also checked the latest grub-2.00 code however this part of code is
the same as grub-1.99, so grub upgrade cannot help.


do {
  if (grub_efi_get_memory_map (&finish_mmap_size, finish_mmap_buf,
&finish_key,
                               &finish_desc_size, &finish_desc_version) < 0)
    return grub_error (GRUB_ERR_IO, "couldn't retrieve memory map");
  if (outbuf && *outbuf_size < finish_mmap_size)
    return grub_error (GRUB_ERR_IO, "memory map buffer is too small");
  finish_mmap_buf = grub_malloc (finish_mmap_size);
  if (!finish_mmap_buf)
    return grub_errno;
  if (grub_efi_get_memory_map (&finish_mmap_size, finish_mmap_buf,
&finish_key,
                               &finish_desc_size, &finish_desc_version) <=
0)
    return grub_error (GRUB_ERR_IO, "couldn't retrieve memory map");
  b = grub_efi_system_table->boot_services;
  status = efi_call_2 (b->exit_boot_services, grub_efi_image_handle,
                       finish_key);

  if (status != GRUB_EFI_SUCCESS) {
    grub_free(finish_mmap_buf);
  }

} while (status != GRUB_EFI_SUCCESS && retry++ < 2);  <== retry calling
exit boot service

if (status != GRUB_EFI_SUCCESS)
  return grub_error (GRUB_ERR_IO, "couldn't terminate EFI services");



Thanks,
- Weber Wang

--001a113b34aa659d84050624e61d
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Hi,</div><div>=C2=A0</div><div>I am using grub-1.99 o=
n a x86 platform. The BIOS is originated from AMI and customized a little b=
y our company. When booting up Linux 3.X, I can see the error message &quot=
;couldn&#39;t terminate EFI services&quot;. </div><div>=C2=A0</div><div>Acc=
ording to the colaberate debug by both SW/FW side, it is found that before =
grub calls EFI API exit_boot_services(), the internal finish_key is changed=
. See the following code and notes for details.</div><div>=C2=A0</div><div>=
=C2=A0</div><div>Code from GRUB-1.99</div><div>=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D</div><div>=C2=A0</div><div><font face=3D"courier new,monospace">=
=C2=A0 if (grub_efi_get_memory_map (&amp;finish_mmap_size, finish_mmap_buf,=
 &amp;finish_key,<br>=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 &amp;finish_desc_size, =
&amp;finish_desc_version) &lt; 0)<br>=C2=A0=C2=A0=C2=A0 return grub_error (=
GRUB_ERR_IO, &quot;couldn&#39;t retrieve memory map&quot;);</font></div><di=
v><font face=3D"courier new,monospace">=C2=A0 if (outbuf &amp;&amp; *outbuf=
_size &lt; finish_mmap_size)<br>=C2=A0=C2=A0=C2=A0 return grub_error (GRUB_=
ERR_IO, &quot;memory map buffer is too small&quot;);</font></div><div><font=
 face=3D"courier new,monospace">=C2=A0 finish_mmap_buf =3D grub_malloc (fin=
ish_mmap_size);<br>=C2=A0 if (!finish_mmap_buf)<br>=C2=A0=C2=A0=C2=A0 retur=
n grub_errno;</font></div><div><font face=3D"courier new,monospace">=C2=A0 =
if (grub_efi_get_memory_map (&amp;finish_mmap_size, finish_mmap_buf, &amp;f=
inish_key,<br>=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 &amp;finish_desc_size, &amp;f=
inish_desc_version) &lt;=3D 0)=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0&lt;=3D=
=3D=C2=A0see note=C2=A01<br>=C2=A0=C2=A0=C2=A0 return grub_error (GRUB_ERR_=
IO, &quot;couldn&#39;t retrieve memory map&quot;);</font></div><div><font f=
ace=3D"courier new,monospace">=C2=A0 b =3D grub_efi_system_table-&gt;boot_s=
ervices;<br>=C2=A0 status =3D efi_call_2 (b-&gt;exit_boot_services, grub_ef=
i_image_handle,=C2=A0=C2=A0=C2=A0=C2=A0&lt;=3D=3D=C2=A0see note 2<br>=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 finish_key);<br>=C2=A0 =
if (status !=3D GRUB_EFI_SUCCESS)<br>=C2=A0=C2=A0=C2=A0 return grub_error (=
GRUB_ERR_IO, &quot;couldn&#39;t terminate EFI services&quot;);</font></div>=
<div>=C2=A0</div><div>Note 1:</div><div>BIOS returns the memory map and the=
 finish_key =3D X</div><div>=C2=A0</div><div>Note 2:</div><div>BIOS changes=
 the memory map and the internal finish_key becomes X+1, so the input finis=
h_key does not match the interna key, the API call fails.</div><div>=C2=A0<=
/div><div>=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D</div><div>=C2=A0</div><=
div>=C2=A0</div><div>Since the BIOS core is from AMI we cannot correct the =
FW behavior so we did a small modification to the GRUB (see below). We retr=
y the exit boot service API and this solves the problem. </div><div>Please =
consider if this modification is reasonable for future grub releases.</div>=
<div>=C2=A0</div><div>PS. I also checked the latest grub-2.00 code however =
this part of code is the same as grub-1.99, so grub upgrade cannot help.</d=
iv><div>=C2=A0</div><div>=C2=A0</div><div><div><font face=3D"courier new,mo=
nospace">do {=C2=A0 </font></div><div><font face=3D"courier new,monospace">=
=C2=A0 if (grub_efi_get_memory_map (&amp;finish_mmap_size, finish_mmap_buf,=
 &amp;finish_key,<br>=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 &amp;finish_desc_size, =
&amp;finish_desc_version) &lt; 0)<br>=C2=A0=C2=A0=C2=A0 return grub_error (=
GRUB_ERR_IO, &quot;couldn&#39;t retrieve memory map&quot;);</font></div><di=
v><font face=3D"courier new,monospace">=C2=A0 if (outbuf &amp;&amp; *outbuf=
_size &lt; finish_mmap_size)<br>=C2=A0=C2=A0=C2=A0 return grub_error (GRUB_=
ERR_IO, &quot;memory map buffer is too small&quot;);</font></div><div><font=
 face=3D"courier new,monospace">=C2=A0 finish_mmap_buf =3D grub_malloc (fin=
ish_mmap_size);<br>=C2=A0 if (!finish_mmap_buf)<br>=C2=A0=C2=A0=C2=A0 retur=
n grub_errno;</font></div><div><font face=3D"courier new,monospace">=C2=A0 =
if (grub_efi_get_memory_map (&amp;finish_mmap_size, finish_mmap_buf, &amp;f=
inish_key,<br>=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 &amp;finish_desc_size, &amp;f=
inish_desc_version) &lt;=3D 0)=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0<br>=C2=
=A0=C2=A0=C2=A0 return grub_error (GRUB_ERR_IO, &quot;couldn&#39;t retrieve=
 memory map&quot;);</font></div><div><font face=3D"courier new,monospace">=
=C2=A0 b =3D grub_efi_system_table-&gt;boot_services;<br>=C2=A0 status =3D =
efi_call_2 (b-&gt;exit_boot_services, grub_efi_image_handle,=C2=A0=C2=A0=C2=
=A0=C2=A0<br>=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 fi=
nish_key);</font></div><div><font face=3D"Courier New"></font>=C2=A0</div><=
font face=3D"courier new,monospace"></font></div><div><font face=3D"courier=
 new,monospace">=C2=A0 if (status !=3D GRUB_EFI_SUCCESS) {=C2=A0=C2=A0<br>=
=C2=A0=C2=A0=C2=A0=C2=A0grub_free(finish_mmap_buf);<br>=C2=A0=C2=A0}</font>=
</div><div><font face=3D"Courier New"></font>=C2=A0</div><div><font face=3D=
"courier new,monospace">} while (status !=3D GRUB_EFI_SUCCESS &amp;&amp; re=
try++ &lt; 2);=C2=A0 &lt;=3D=3D retry calling exit boot service</font></div=
><div>=C2=A0</div><div><font face=3D"courier new,monospace">if (status !=3D=
 GRUB_EFI_SUCCESS)<br>=C2=A0=C2=A0return grub_error (GRUB_ERR_IO, &quot;cou=
ldn&#39;t terminate EFI services&quot;);</font></div><div><font face=3D"Cou=
rier New"></font>=C2=A0</div><div><font face=3D"Courier New"></font>=C2=A0<=
/div><div><font face=3D"Courier New"></font>=C2=A0</div><div><font face=3D"=
arial,helvetica,sans-serif">Thanks,</font></div><div><font face=3D"arial,he=
lvetica,sans-serif">- Weber Wang</font></div></div>

--001a113b34aa659d84050624e61d--

