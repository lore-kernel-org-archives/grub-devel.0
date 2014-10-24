Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XhZpb-0007oA-TD
	for mharc-grub-devel@gnu.org; Fri, 24 Oct 2014 04:02:43 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37088)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1XhZpZ-0007o4-BV
	for grub-devel@gnu.org; Fri, 24 Oct 2014 04:02:42 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1XhZpX-0001Uz-Qx
	for grub-devel@gnu.org; Fri, 24 Oct 2014 04:02:41 -0400
Received: from mail-qg0-x236.google.com ([2607:f8b0:400d:c04::236]:42812)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1XhZpX-0001Uv-KY
	for grub-devel@gnu.org; Fri, 24 Oct 2014 04:02:39 -0400
Received: by mail-qg0-f54.google.com with SMTP id f51so482205qge.41
	for <grub-devel@gnu.org>; Fri, 24 Oct 2014 01:02:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=h8p3m2Hp3Nj7WQVU7LgPlT959XNRv1YnO+26pX5jO1I=;
	b=mS7LL8sNh9m4eRJsorx4ftMx7ZmuUsEaxAO+bdUrdpFEdYOvrISjx4xMoMf71UFr5R
	JM20sz3CalxwiMoj+ERcohwW9k6fHKVOKTAibKvJd3fQ/Lp2bC+2u2jqQwoAX/n1rMTN
	5jBdILCubHMwvMk5mly9rn0RIc2WE04RNKy5rmXXgBOpkxZwuq51biOR1rSlLBtmW0gw
	QSD/9jXYE8+JyXDVCeK1YMjO0ba9Mg2J5ySv+itxolwzGqdclySbMWqASWDva/+108nO
	JwQt7n9yUxjDwgYHkWZMtjgE9/KSeY03AGGaG32pZBWsyT0Ec1gfTpED74nqPjd57FFS
	iSfg==
MIME-Version: 1.0
X-Received: by 10.170.135.82 with SMTP id b79mr4016643ykc.77.1414137758797;
	Fri, 24 Oct 2014 01:02:38 -0700 (PDT)
Received: by 10.140.225.136 with HTTP; Fri, 24 Oct 2014 01:02:38 -0700 (PDT)
Received: by 10.140.225.136 with HTTP; Fri, 24 Oct 2014 01:02:38 -0700 (PDT)
In-Reply-To: <CAAZN+A1=N_N3Mxte15aYnRfZrAhFN-+Py+1nmEigC13FYTNpuA@mail.gmail.com>
References: <CAAZN+A1=N_N3Mxte15aYnRfZrAhFN-+Py+1nmEigC13FYTNpuA@mail.gmail.com>
Date: Fri, 24 Oct 2014 10:02:38 +0200
Message-ID: <CAEaD8JNRMXR9YfJcrKuC+W1NVp9j1ePivw=+=m8dRThB+0b2PA@mail.gmail.com>
Subject: Re: "couldn't terminate EFI services" error caused by buggy BIOS and
	the workaround
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a11393238c6d4830506269ac0
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c04::236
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
X-List-Received-Date: Fri, 24 Oct 2014 08:02:43 -0000

--001a11393238c6d4830506269ac0
Content-Type: text/plain; charset=UTF-8

Long since resolved. Please upgrade your grub
On 24 Oct 2014 08:00, "Wang Weber" <mail.weber.wang@gmail.com> wrote:

> Hi,
>
> I am using grub-1.99 on a x86 platform. The BIOS is originated from AMI
> and customized a little by our company. When booting up Linux 3.X, I can
> see the error message "couldn't terminate EFI services".
>
> According to the colaberate debug by both SW/FW side, it is found that
> before grub calls EFI API exit_boot_services(), the internal finish_key is
> changed. See the following code and notes for details.
>
>
> Code from GRUB-1.99
> =====================================
>
>   if (grub_efi_get_memory_map (&finish_mmap_size, finish_mmap_buf,
> &finish_key,
>                                &finish_desc_size, &finish_desc_version) <
> 0)
>     return grub_error (GRUB_ERR_IO, "couldn't retrieve memory map");
>   if (outbuf && *outbuf_size < finish_mmap_size)
>     return grub_error (GRUB_ERR_IO, "memory map buffer is too small");
>   finish_mmap_buf = grub_malloc (finish_mmap_size);
>   if (!finish_mmap_buf)
>     return grub_errno;
>   if (grub_efi_get_memory_map (&finish_mmap_size, finish_mmap_buf,
> &finish_key,
>                                &finish_desc_size, &finish_desc_version) <=
> 0)      <== see note 1
>     return grub_error (GRUB_ERR_IO, "couldn't retrieve memory map");
>   b = grub_efi_system_table->boot_services;
>   status = efi_call_2 (b->exit_boot_services,
> grub_efi_image_handle,    <== see note 2
>                        finish_key);
>   if (status != GRUB_EFI_SUCCESS)
>     return grub_error (GRUB_ERR_IO, "couldn't terminate EFI services");
>
> Note 1:
> BIOS returns the memory map and the finish_key = X
>
> Note 2:
> BIOS changes the memory map and the internal finish_key becomes X+1, so
> the input finish_key does not match the interna key, the API call fails.
>
> ======================================
>
>
> Since the BIOS core is from AMI we cannot correct the FW behavior so we
> did a small modification to the GRUB (see below). We retry the exit boot
> service API and this solves the problem.
> Please consider if this modification is reasonable for future grub
> releases.
>
> PS. I also checked the latest grub-2.00 code however this part of code is
> the same as grub-1.99, so grub upgrade cannot help.
>
>
> do {
>   if (grub_efi_get_memory_map (&finish_mmap_size, finish_mmap_buf,
> &finish_key,
>                                &finish_desc_size, &finish_desc_version) <
> 0)
>     return grub_error (GRUB_ERR_IO, "couldn't retrieve memory map");
>   if (outbuf && *outbuf_size < finish_mmap_size)
>     return grub_error (GRUB_ERR_IO, "memory map buffer is too small");
>   finish_mmap_buf = grub_malloc (finish_mmap_size);
>   if (!finish_mmap_buf)
>     return grub_errno;
>   if (grub_efi_get_memory_map (&finish_mmap_size, finish_mmap_buf,
> &finish_key,
>                                &finish_desc_size, &finish_desc_version) <=
> 0)
>     return grub_error (GRUB_ERR_IO, "couldn't retrieve memory map");
>   b = grub_efi_system_table->boot_services;
>   status = efi_call_2 (b->exit_boot_services, grub_efi_image_handle,
>                        finish_key);
>
>   if (status != GRUB_EFI_SUCCESS) {
>     grub_free(finish_mmap_buf);
>   }
>
> } while (status != GRUB_EFI_SUCCESS && retry++ < 2);  <== retry calling
> exit boot service
>
> if (status != GRUB_EFI_SUCCESS)
>   return grub_error (GRUB_ERR_IO, "couldn't terminate EFI services");
>
>
>
> Thanks,
> - Weber Wang
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>

--001a11393238c6d4830506269ac0
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr">Long since resolved. Please upgrade your grub</p>
<div class=3D"gmail_quote">On 24 Oct 2014 08:00, &quot;Wang Weber&quot; &lt=
;<a href=3D"mailto:mail.weber.wang@gmail.com">mail.weber.wang@gmail.com</a>=
&gt; wrote:<br type=3D"attribution"><blockquote class=3D"gmail_quote" style=
=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><div dir=
=3D"ltr"><div>Hi,</div><div>=C2=A0</div><div>I am using grub-1.99 on a x86 =
platform. The BIOS is originated from AMI and customized a little by our co=
mpany. When booting up Linux 3.X, I can see the error message &quot;couldn&=
#39;t terminate EFI services&quot;. </div><div>=C2=A0</div><div>According t=
o the colaberate debug by both SW/FW side, it is found that before grub cal=
ls EFI API exit_boot_services(), the internal finish_key is changed. See th=
e following code and notes for details.</div><div>=C2=A0</div><div>=C2=A0</=
div><div>Code from GRUB-1.99</div><div>=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
</div><div>=C2=A0</div><div><font face=3D"courier new,monospace">=C2=A0 if =
(grub_efi_get_memory_map (&amp;finish_mmap_size, finish_mmap_buf, &amp;fini=
sh_key,<br>=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 &amp;finish_desc_size, &amp;fini=
sh_desc_version) &lt; 0)<br>=C2=A0=C2=A0=C2=A0 return grub_error (GRUB_ERR_=
IO, &quot;couldn&#39;t retrieve memory map&quot;);</font></div><div><font f=
ace=3D"courier new,monospace">=C2=A0 if (outbuf &amp;&amp; *outbuf_size &lt=
; finish_mmap_size)<br>=C2=A0=C2=A0=C2=A0 return grub_error (GRUB_ERR_IO, &=
quot;memory map buffer is too small&quot;);</font></div><div><font face=3D"=
courier new,monospace">=C2=A0 finish_mmap_buf =3D grub_malloc (finish_mmap_=
size);<br>=C2=A0 if (!finish_mmap_buf)<br>=C2=A0=C2=A0=C2=A0 return grub_er=
rno;</font></div><div><font face=3D"courier new,monospace">=C2=A0 if (grub_=
efi_get_memory_map (&amp;finish_mmap_size, finish_mmap_buf, &amp;finish_key=
,<br>=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 &amp;finish_desc_size, &amp;finish_des=
c_version) &lt;=3D 0)=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0&lt;=3D=3D=C2=A0se=
e note=C2=A01<br>=C2=A0=C2=A0=C2=A0 return grub_error (GRUB_ERR_IO, &quot;c=
ouldn&#39;t retrieve memory map&quot;);</font></div><div><font face=3D"cour=
ier new,monospace">=C2=A0 b =3D grub_efi_system_table-&gt;boot_services;<br=
>=C2=A0 status =3D efi_call_2 (b-&gt;exit_boot_services, grub_efi_image_han=
dle,=C2=A0=C2=A0=C2=A0=C2=A0&lt;=3D=3D=C2=A0see note 2<br>=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 finish_key);<br>=C2=A0 if (statu=
s !=3D GRUB_EFI_SUCCESS)<br>=C2=A0=C2=A0=C2=A0 return grub_error (GRUB_ERR_=
IO, &quot;couldn&#39;t terminate EFI services&quot;);</font></div><div>=C2=
=A0</div><div>Note 1:</div><div>BIOS returns the memory map and the finish_=
key =3D X</div><div>=C2=A0</div><div>Note 2:</div><div>BIOS changes the mem=
ory map and the internal finish_key becomes X+1, so the input finish_key do=
es not match the interna key, the API call fails.</div><div>=C2=A0</div><di=
v>=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D</div><div>=C2=A0</div><div>=C2=
=A0</div><div>Since the BIOS core is from AMI we cannot correct the FW beha=
vior so we did a small modification to the GRUB (see below). We retry the e=
xit boot service API and this solves the problem. </div><div>Please conside=
r if this modification is reasonable for future grub releases.</div><div>=
=C2=A0</div><div>PS. I also checked the latest grub-2.00 code however this =
part of code is the same as grub-1.99, so grub upgrade cannot help.</div><d=
iv>=C2=A0</div><div>=C2=A0</div><div><div><font face=3D"courier new,monospa=
ce">do {=C2=A0 </font></div><div><font face=3D"courier new,monospace">=C2=
=A0 if (grub_efi_get_memory_map (&amp;finish_mmap_size, finish_mmap_buf, &a=
mp;finish_key,<br>=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 &amp;finish_desc_size, &am=
p;finish_desc_version) &lt; 0)<br>=C2=A0=C2=A0=C2=A0 return grub_error (GRU=
B_ERR_IO, &quot;couldn&#39;t retrieve memory map&quot;);</font></div><div><=
font face=3D"courier new,monospace">=C2=A0 if (outbuf &amp;&amp; *outbuf_si=
ze &lt; finish_mmap_size)<br>=C2=A0=C2=A0=C2=A0 return grub_error (GRUB_ERR=
_IO, &quot;memory map buffer is too small&quot;);</font></div><div><font fa=
ce=3D"courier new,monospace">=C2=A0 finish_mmap_buf =3D grub_malloc (finish=
_mmap_size);<br>=C2=A0 if (!finish_mmap_buf)<br>=C2=A0=C2=A0=C2=A0 return g=
rub_errno;</font></div><div><font face=3D"courier new,monospace">=C2=A0 if =
(grub_efi_get_memory_map (&amp;finish_mmap_size, finish_mmap_buf, &amp;fini=
sh_key,<br>=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 &amp;finish_desc_size, &amp;fini=
sh_desc_version) &lt;=3D 0)=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0<br>=C2=A0=
=C2=A0=C2=A0 return grub_error (GRUB_ERR_IO, &quot;couldn&#39;t retrieve me=
mory map&quot;);</font></div><div><font face=3D"courier new,monospace">=C2=
=A0 b =3D grub_efi_system_table-&gt;boot_services;<br>=C2=A0 status =3D efi=
_call_2 (b-&gt;exit_boot_services, grub_efi_image_handle,=C2=A0=C2=A0=C2=A0=
=C2=A0<br>=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 finis=
h_key);</font></div><div><font face=3D"Courier New"></font>=C2=A0</div><fon=
t face=3D"courier new,monospace"></font></div><div><font face=3D"courier ne=
w,monospace">=C2=A0 if (status !=3D GRUB_EFI_SUCCESS) {=C2=A0=C2=A0<br>=C2=
=A0=C2=A0=C2=A0=C2=A0grub_free(finish_mmap_buf);<br>=C2=A0=C2=A0}</font></d=
iv><div><font face=3D"Courier New"></font>=C2=A0</div><div><font face=3D"co=
urier new,monospace">} while (status !=3D GRUB_EFI_SUCCESS &amp;&amp; retry=
++ &lt; 2);=C2=A0 &lt;=3D=3D retry calling exit boot service</font></div><d=
iv>=C2=A0</div><div><font face=3D"courier new,monospace">if (status !=3D GR=
UB_EFI_SUCCESS)<br>=C2=A0=C2=A0return grub_error (GRUB_ERR_IO, &quot;couldn=
&#39;t terminate EFI services&quot;);</font></div><div><font face=3D"Courie=
r New"></font>=C2=A0</div><div><font face=3D"Courier New"></font>=C2=A0</di=
v><div><font face=3D"Courier New"></font>=C2=A0</div><div><font face=3D"ari=
al,helvetica,sans-serif">Thanks,</font></div><div><font face=3D"arial,helve=
tica,sans-serif">- Weber Wang</font></div></div>
<br>_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br></blockquote></div>

--001a11393238c6d4830506269ac0--

