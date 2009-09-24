Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MqqVz-0008WJ-LD
	for mharc-grub-devel@gnu.org; Thu, 24 Sep 2009 11:45:51 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MqqVx-0008W1-7v
	for grub-devel@gnu.org; Thu, 24 Sep 2009 11:45:49 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MqqVr-0008V3-Oj
	for grub-devel@gnu.org; Thu, 24 Sep 2009 11:45:47 -0400
Received: from [199.232.76.173] (port=41147 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MqqVr-0008V0-Ix
	for grub-devel@gnu.org; Thu, 24 Sep 2009 11:45:43 -0400
Received: from mail-px0-f202.google.com ([209.85.216.202]:38421)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <garimella.kashyap@gmail.com>) id 1MqqVq-0003HO-T5
	for grub-devel@gnu.org; Thu, 24 Sep 2009 11:45:43 -0400
Received: by pxi40 with SMTP id 40so1939211pxi.24
	for <grub-devel@gnu.org>; Thu, 24 Sep 2009 08:45:41 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=my/QWdA7ktUWl8xPNYiOUDH05pdT7sBHYpXj7yUOJiA=;
	b=YqnDLnk9Xj5hjgEJ+mO4J6kZw9y+/O2XmntExzrjEkhV8TktAUlQxqEO6Pr99+yl8U
	f+ps9xypB0nQsspXOdzPW/WJiOfsWnGrnrzGJ7lGfy4nc40pIZiF9vy5C3oU+/eLq7mt
	ds45R9LTokumjGC83rqoukaljzfZQC0DeDQAw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=dvxet77xU3HuAmhBRtLpUysBPlciABAx3YBhjiqoCRJaqPpwSMuEMvKZ64YuzNd/Ij
	kbZJOLRKKqKB/AOwds+J7dGgemxtkUFAO7Yt8PB/6JWXBPr5XwSyHO0FMdKPYlMtsMpX
	UYi7ni8Q1UKdbeHzEfHGnNVESRsfvT6mTKNAE=
MIME-Version: 1.0
Received: by 10.114.248.20 with SMTP id v20mr5354719wah.132.1253807141241; 
	Thu, 24 Sep 2009 08:45:41 -0700 (PDT)
In-Reply-To: <4AB9D76C.5040307@peda.net>
References: <c202cdf80909120705u58aff93x7215a2eb5252b044@mail.gmail.com>
	<4AB9D76C.5040307@peda.net>
Date: Thu, 24 Sep 2009 21:15:41 +0530
Message-ID: <c202cdf80909240845v24c0097ck25d693e00c2b1858@mail.gmail.com>
From: kashyap garimella <garimella.kashyap@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=0016e64dd78a4543f8047454b951
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH]: Save boot record before writing to the dest_drive
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 24 Sep 2009 15:45:49 -0000

--0016e64dd78a4543f8047454b951
Content-Type: multipart/alternative; boundary=0016e64dd78a4543f2047454b94f

--0016e64dd78a4543f2047454b94f
Content-Type: text/plain; charset=ISO-8859-1

On Wed, Sep 23, 2009 at 1:38 PM, Mikko Rantalainen <
mikko.rantalainen@peda.net> wrote:

> I looked at the patch and it seems that the problem could be caused by
> following code:
>
> > +  if (!backup_fp)
> > +  {
> > +    strcpy(grub_errmsg,"Unable to create the backup file");
> > +    goto unable_to_save;
> > +  }
> > +
> > +  /* 8 bytes for embed_region.start, another 8 for core_size */
> > +  int backup_img_size =  core_size + GRUB_DISK_SECTOR_SIZE + 8  + 8 + 1
> /* seperation byte 0xff */ ;
> > +  backup_img = (char *) xmalloc (backup_img_size);
> ...
> > +save_finish:
> > +  fclose (backup_fp);
> > +  free(backup_path);
> > +  free(backup_img);
>
> Notice that you're using "goto" to skip initialization of backup_img and
> you blindly free()ing it in "save_finish".
>
> I think a nice way to fix this (if you want to use "goto") is to use
> multiple clean up labels. Like this:
>
> +save_cleanup_backup_img:
> +  free(backup_img);
> +save_cleanup_backup_fp:
> +  fclose (backup_fp);
> +save_cleanup_backup_path:
> +  free(backup_path);
>
> Note that you should release the resources in reverse order compared to
> the order of acquiring the resources. If you need to bail out after you
> have acquired the backup_fp but have not yet acquired the backup_img,
> use "goto save_cleanup_backup_fp".
>

Thank you for the help. I followed your suggestion.  I thought of putting a
check before freeing, but that did not remove the warning.

ChangeLog entry:
 * util/i386/pc/grub-setup.c:  Added sections for saving the boot + embed
sector before writing to them. Also added another
section for restoring the boot+embed sectors, given the backup file. The
backup file is relative to the root directory.
 * grub-setup takes more options ( -Z to specify the backup file, -z to
restore the backup file )

I did not use indent(1), because it indented many other parts of the code,
which I did not write. I indented only my code.

Thank you,
Kashyap Garimella Jagannadh (irc: garimella )
Undergraduate student,
Department of Computer Science & Eng
Indian Instition of Technology (IIT), Madras.

--0016e64dd78a4543f2047454b94f
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<div class=3D"gmail_quote">On Wed, Sep 23, 2009 at 1:38 PM, Mikko Rantalain=
en <span dir=3D"ltr">&lt;<a href=3D"mailto:mikko.rantalainen@peda.net">mikk=
o.rantalainen@peda.net</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_=
quote" style=3D"border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt =
0pt 0.8ex; padding-left: 1ex;">
<div class=3D"im">
</div>I looked at the patch and it seems that the problem could be caused b=
y<br>
following code:<br>
<br>
&gt; + =A0if (!backup_fp)<br>
&gt; + =A0{<br>
&gt; + =A0 =A0strcpy(grub_errmsg,&quot;Unable to create the backup file&quo=
t;);<br>
&gt; + =A0 =A0goto unable_to_save;<br>
&gt; + =A0}<br>
&gt; +<br>
&gt; + =A0/* 8 bytes for embed_region.start, another 8 for core_size */<br>
&gt; + =A0int backup_img_size =3D =A0core_size + GRUB_DISK_SECTOR_SIZE + 8 =
=A0+ 8 + 1 /* seperation byte 0xff */ ;<br>
&gt; + =A0backup_img =3D (char *) xmalloc (backup_img_size);<br>
...<br>
&gt; +save_finish:<br>
&gt; + =A0fclose (backup_fp);<br>
&gt; + =A0free(backup_path);<br>
&gt; + =A0free(backup_img);<br>
<br>
Notice that you&#39;re using &quot;goto&quot; to skip initialization of bac=
kup_img and<br>
you blindly free()ing it in &quot;save_finish&quot;.<br>
<br>
I think a nice way to fix this (if you want to use &quot;goto&quot;) is to =
use<br>
multiple clean up labels. Like this:<br>
<br>
+save_cleanup_backup_img:<br>
+ =A0free(backup_img);<br>
+save_cleanup_backup_fp:<br>
+ =A0fclose (backup_fp);<br>
+save_cleanup_backup_path:<br>
+ =A0free(backup_path);<br>
<br>
Note that you should release the resources in reverse order compared to<br>
the order of acquiring the resources. If you need to bail out after you<br>
have acquired the backup_fp but have not yet acquired the backup_img,<br>
use &quot;goto save_cleanup_backup_fp&quot;.<br>
</blockquote></div><br>Thank you for the help. I followed your suggestion.=
=A0 I thought of putting a check before freeing, but that did not remove th=
e warning. <br><br>ChangeLog entry:<br>=A0* util/i386/pc/grub-setup.c:=A0 A=
dded sections for saving the boot + embed sector before writing to them. Al=
so added another <br>
section for restoring the boot+embed sectors, given the backup file. The ba=
ckup file is relative to the root directory. <br>=A0* grub-setup takes more=
 options ( -Z to specify the backup file, -z to restore the backup file )<b=
r>
<br>I did not use indent(1), because it indented many other parts of the co=
de, which I did not write. I indented only my code.<br><br>Thank you,<br><f=
ont color=3D"#888888">Kashyap Garimella Jagannadh (irc: garimella )<br>Unde=
rgraduate student,<br>
Department of Computer Science &amp; Eng<br>Indian Instition of Technology =
(IIT), Madras.</font><br>

--0016e64dd78a4543f2047454b94f--
--0016e64dd78a4543f8047454b951
Content-Type: application/octet-stream; name=patch_save_mbr_final
Content-Disposition: attachment; filename=patch_save_mbr_final
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fzzo5nc22

SW5kZXg6IHV0aWwvaTM4Ni9wYy9ncnViLXNldHVwLmMKPT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PQotLS0gdXRpbC9pMzg2
L3BjL2dydWItc2V0dXAuYwkocmV2aXNpb24gMjYxNCkKKysrIHV0aWwvaTM4Ni9wYy9ncnViLXNl
dHVwLmMJKHdvcmtpbmcgY29weSkKQEAgLTUzLDYgKzUzLDcgQEAKIAogI2RlZmluZSBERUZBVUxU
X0JPT1RfRklMRQkiYm9vdC5pbWciCiAjZGVmaW5lIERFRkFVTFRfQ09SRV9GSUxFCSJjb3JlLmlt
ZyIKKyNkZWZpbmUgREVGQVVMVF9CQUNLVVBfRklMRQkiYm9vdHNlY3Rvci5iYWsiCiAKIC8qIFRo
aXMgaXMgdGhlIGJsb2NrbGlzdCB1c2VkIGluIHRoZSBkaXNrYm9vdCBpbWFnZS4gICovCiBzdHJ1
Y3QgYm9vdF9ibG9ja2xpc3QKQEAgLTg1LDExICs4NiwxMSBAQAogCiBzdGF0aWMgdm9pZAogc2V0
dXAgKGNvbnN0IGNoYXIgKmRpciwKLSAgICAgICBjb25zdCBjaGFyICpib290X2ZpbGUsIGNvbnN0
IGNoYXIgKmNvcmVfZmlsZSwKLSAgICAgICBjb25zdCBjaGFyICpyb290LCBjb25zdCBjaGFyICpk
ZXN0LCBpbnQgbXVzdF9lbWJlZCwgaW50IGZvcmNlKQorICAgICAgIGNvbnN0IGNoYXIgKmJvb3Rf
ZmlsZSwgY29uc3QgY2hhciAqY29yZV9maWxlLCBjb25zdCBjaGFyICpiYWNrdXBfZmlsZSwKKyAg
ICAgICBjb25zdCBjaGFyICpyb290LCBjb25zdCBjaGFyICpkZXN0LCBpbnQgbXVzdF9lbWJlZCwg
aW50IGZvcmNlLCBpbnQgcmVzdG9yZSkKIHsKLSAgY2hhciAqYm9vdF9wYXRoLCAqY29yZV9wYXRo
LCAqY29yZV9wYXRoX2RldjsKLSAgY2hhciAqYm9vdF9pbWcsICpjb3JlX2ltZzsKKyAgY2hhciAq
Ym9vdF9wYXRoLCAqY29yZV9wYXRoLCAqYmFja3VwX3BhdGgsICpjb3JlX3BhdGhfZGV2OworICBj
aGFyICpib290X2ltZywgKmNvcmVfaW1nLCAqYmFja3VwX2ltZzsKICAgc2l6ZV90IGJvb3Rfc2l6
ZSwgY29yZV9zaXplOwogICBncnViX3VpbnQxNl90IGNvcmVfc2VjdG9yczsKICAgZ3J1Yl9kZXZp
Y2VfdCByb290X2RldiwgZGVzdF9kZXY7CkBAIC0xMDcsNyArMTA4LDcgQEAKICAgICA9IEdSVUJf
Qk9PVF9NQUNISU5FX0tFUk5FTF9TRUcgKyAoR1JVQl9ESVNLX1NFQ1RPUl9TSVpFID4+IDQpOwog
ICBncnViX3VpbnQxNl90IGxhc3RfbGVuZ3RoID0gR1JVQl9ESVNLX1NFQ1RPUl9TSVpFOwogICBn
cnViX2ZpbGVfdCBmaWxlOwotICBGSUxFICpmcDsKKyAgRklMRSAqZnAsICpiYWNrdXBfZnA7CiAg
IHN0cnVjdCB7IGdydWJfdWludDY0X3Qgc3RhcnQ7IGdydWJfdWludDY0X3QgZW5kOyB9IGVtYmVk
X3JlZ2lvbjsKICAgZW1iZWRfcmVnaW9uLnN0YXJ0ID0gZW1iZWRfcmVnaW9uLmVuZCA9IH4wVUw7
CiAKQEAgLTE5Niw2ICsxOTcsNzMgQEAKICAgICAgIGN1cnJlbnRfc2VnbWVudCArPSBHUlVCX0RJ
U0tfU0VDVE9SX1NJWkUgPj4gNDsKICAgICB9CiAKKyAgaWYocmVzdG9yZSkKKyAgeyAgCisgICAg
LyogcmVzdG9yZSB0aGUgYm9vdCBzZWN0b3JzIHRvIHRoZSBwcmV2aW91cyBzdGF0ZSAqLworCisg
ICAgLyogb3BlbiB0aGUgYmFja3VwIGZpbGUgdG8gcmVzdG9yZSB0aGUgYm9vdCBzZWN0b3JzICov
CisgICAgYmFja3VwX3BhdGggPSBncnViX3V0aWxfZ2V0X3BhdGggKGRpciwgYmFja3VwX2ZpbGUp
OworICAgIGJhY2t1cF9pbWcgPSBncnViX3V0aWxfcmVhZF9pbWFnZSAoYmFja3VwX3BhdGgpOwor
CisgICAgLyogT3BlbiB0aGUgZGVzdGluYXRpb24gZGV2aWNlLiAgKi8KKyAgICBkZXN0X2RldiA9
IGdydWJfZGV2aWNlX29wZW4gKGRlc3QpOworICAgIGlmICghIGRlc3RfZGV2KQorICAgICAgZ3J1
Yl91dGlsX2Vycm9yICgiJXMiLCBncnViX2Vycm1zZyk7CisKKyAgICBncnViX3V0aWxfaW5mbyAo
InNldHRpbmcgdGhlIHJvb3QgZGV2aWNlIHRvIGAlcyciLCByb290KTsKKyAgICBpZiAoZ3J1Yl9l
bnZfc2V0ICgicm9vdCIsIHJvb3QpICE9IEdSVUJfRVJSX05PTkUpCisgICAgICBncnViX3V0aWxf
ZXJyb3IgKCIlcyIsIGdydWJfZXJybXNnKTsKKworCisgICAgLyogcmVhZCB0aGUgaW1hZ2UgYW5k
IGdldCB0aGUgdmFyaWFibGVzICovCisgICAgaW50IG9mZnNldCA9IDA7CisgICAgZ3J1Yl91aW50
NjRfdCBzdGFydCA9ICooKGdydWJfdWludDY0X3QgKikgYmFja3VwX2ltZyk7CisgICAgb2Zmc2V0
ICs9IDg7CisKKyAgICBjb3JlX3NpemUgPSAqKChzaXplX3QgKikgKGJhY2t1cF9pbWcrb2Zmc2V0
KSk7CisgICAgb2Zmc2V0ICs9IDg7CisKKyAgICAvKiBjaGVjayB0aGUgc2l6ZSBvZiB0aGUgYmFj
a3VwIGltYWdlICovCisgICAgc2l6ZV90IGJhY2t1cF9pbWdfc2l6ZSA9ICBjb3JlX3NpemUgKyBH
UlVCX0RJU0tfU0VDVE9SX1NJWkUgKyBzaXplb2YoZ3J1Yl91aW50NjRfdCkgKyBzaXplb2Yoc2l6
ZV90KSArIDEgLyogc2VwZXJhdGlvbiBieXRlIDB4ZmYgKi8gOworICAgIGlmKCBncnViX3V0aWxf
Z2V0X2ltYWdlX3NpemUgKGJhY2t1cF9wYXRoKSAhPSBiYWNrdXBfaW1nX3NpemUpCisgICAgewor
ICAgICAgc3RyY3B5KGdydWJfZXJybXNnLCJJbnZhbGlkIHNpemUgb2YgdGhlIGltYWdlXG4iKTsK
KyAgICAgIGdvdG8gdW5hYmxlX3RvX3Jlc3RvcmU7CisgICAgfQorCisgICAgaWYoICh1bnNpZ25l
ZCBjaGFyKWJhY2t1cF9pbWdbb2Zmc2V0ICsgY29yZV9zaXplXSAhPSAgMHhmZikKKyAgICB7Cisg
ICAgICBzdHJjcHkoZ3J1Yl9lcnJtc2csIlRoZSBiYWNrdXAgZmlsZSBpcyBjb3JydXB0ZWRcbiIp
OworICAgICAgZ290byB1bmFibGVfdG9fcmVzdG9yZTsKKyAgICB9CisKKyAgICAvKiBXcml0ZSB0
aGUgY29yZSBpbWFnZSBvbiB0aGUgZGlzay4gICovCisgICAgaWYgKGdydWJfZGlza193cml0ZSAo
ZGVzdF9kZXYtPmRpc2ssIHN0YXJ0LCAwLCBjb3JlX3NpemUsIChjaGFyICopKGJhY2t1cF9pbWcr
b2Zmc2V0KSkpCisgICAgICBncnViX3V0aWxfZXJyb3IgKCIlcyIsIGdydWJfZXJybXNnKTsKKwor
ICAgIC8qIHRoZSBieXRlIGFmdGVyIHRoZSBjb3JlIGltYWdlIGhhcyAweGZmIGluIHRoZSBmaWxl
ICovCisgICAgb2Zmc2V0ICs9IGNvcmVfc2l6ZSArIDE7CisKKyAgICAvKiBXcml0ZSB0aGUgbWJy
IG9uIHRoZSBkaXNrLiAgKi8KKyAgICBpZiAoZ3J1Yl9kaXNrX3dyaXRlIChkZXN0X2Rldi0+ZGlz
aywgMCwgMCwgR1JVQl9ESVNLX1NFQ1RPUl9TSVpFLCAoY2hhciAqKShiYWNrdXBfaW1nK29mZnNl
dCkpKQorICAgICAgZ3J1Yl91dGlsX2Vycm9yICgiJXMiLCBncnViX2Vycm1zZyk7CisKKyAgICAv
KiBmcmVlIHRoZSB1c2VkIHN0dWZmICovCisgICAgZnJlZShiYWNrdXBfaW1nKTsgICAKKyAgICBn
cnViX2RldmljZV9jbG9zZSAoZGVzdF9kZXYpOworCisgICAgcmV0dXJuOworCit1bmFibGVfdG9f
cmVzdG9yZToKKyAgICAvKiBmaXJzdCBmcmVlIHRoZSB1c2VkIHN0dWZmICovCisgICAgZnJlZShi
YWNrdXBfaW1nKTsgICAKKyAgICBncnViX2RldmljZV9jbG9zZSAoZGVzdF9kZXYpOworICAgIC8q
IHRoZW4gcmVwb3J0IGVycm9ycyAqLworICAgIGdydWJfdXRpbF9lcnJvcigiJXNcblVuYWJsZSB0
byByZXN0b3JlIHRoZSBib290IHNlY3RvciIsZ3J1Yl9lcnJtc2cpOworICAgIHJldHVybjsKKwor
ICB9CisKICAgLyogUmVhZCB0aGUgYm9vdCBpbWFnZSBieSB0aGUgT1Mgc2VydmljZS4gICovCiAg
IGJvb3RfcGF0aCA9IGdydWJfdXRpbF9nZXRfcGF0aCAoZGlyLCBib290X2ZpbGUpOwogICBib290
X3NpemUgPSBncnViX3V0aWxfZ2V0X2ltYWdlX3NpemUgKGJvb3RfcGF0aCk7CkBAIC0zODAsNiAr
NDQ4LDYzIEBACiAgIGJsb2NrLT5sZW4gPSAwOwogICBibG9jay0+c2VnbWVudCA9IDA7CiAKKyAg
LyogU2F2ZSB0aGUgYm9vdCBzZWN0b3JzIChpbmNsdWRpbmcgdGhlIGVtYmVkIHJlZ2lvbikgYmVm
b3JlIHdyaXRpbmcgKi8KKyAgYmFja3VwX3BhdGggPSBncnViX3V0aWxfZ2V0X3BhdGggKGRpciwg
YmFja3VwX2ZpbGUpOworICBiYWNrdXBfZnAgPSBmb3BlbiAoYmFja3VwX3BhdGgsICJ3Iik7CisK
KyAgaWYgKCFiYWNrdXBfZnApCisgICAgeworICAgICAgZ3J1Yl91dGlsX3dhcm4KKwkoIlVuYWJs
ZSB0byBzYXZlIHRoZSBib290IHNlY3Rvci4gUmVhc29uOiB1bmFibGUgdG8gb3BlbiBmaWxlXG4i
KTsKKyAgICAgIGdvdG8gc2F2ZV9jbGVhbnVwX2JhY2t1cF9mcDsKKyAgICB9CisKKyAgLyogOCBi
eXRlcyBmb3IgZW1iZWRfcmVnaW9uLnN0YXJ0LCBhbm90aGVyIDggZm9yIGNvcmVfc2l6ZSwgMSBi
eXRlIGZvciBzZXBlcmF0aW9uICovCisgIGludCBiYWNrdXBfaW1nX3NpemUgPQorICAgIGNvcmVf
c2l6ZSArIEdSVUJfRElTS19TRUNUT1JfU0laRSArIDggKyA4ICsgMSAvKiBzZXBlcmF0aW9uIGJ5
dGUgMHhmZiAqLyA7CisgIGJhY2t1cF9pbWcgPSAoY2hhciAqKSB4bWFsbG9jIChiYWNrdXBfaW1n
X3NpemUpOworCisKKyAgaW50IG9mZnNldCA9IDA7CisKKyAgbWVtY3B5IChiYWNrdXBfaW1nLCAo
Y2hhciAqKSAoJmVtYmVkX3JlZ2lvbi5zdGFydCksIHNpemVvZiAoZ3J1Yl91aW50NjRfdCkpOwor
ICBvZmZzZXQgKz0gODsKKworICBtZW1jcHkgKGJhY2t1cF9pbWcgKyBvZmZzZXQsIChjaGFyICop
ICgmY29yZV9zaXplKSwgc2l6ZW9mIChzaXplX3QpKTsKKyAgb2Zmc2V0ICs9IDg7CisKKyAgaWYg
KGdydWJfZGlza19yZWFkCisgICAgICAoZGVzdF9kZXYtPmRpc2ssIGVtYmVkX3JlZ2lvbi5zdGFy
dCwgMCwgY29yZV9zaXplLCBiYWNrdXBfaW1nICsgb2Zmc2V0KSkKKyAgICB7CisgICAgICBncnVi
X3V0aWxfd2FybiAoIlVuYWJsZSB0byBzYXZlIHRoZSBib290IHNlY3Rvci4gUmVhc29uOiVzXG4i
LAorCQkgICAgICBncnViX2Vycm1zZyk7CisgICAgICBnb3RvIHNhdmVfY2xlYW51cF9iYWNrdXBf
aW1nOworICAgIH0KKyAgb2Zmc2V0ICs9IGNvcmVfc2l6ZTsKKworICBiYWNrdXBfaW1nW29mZnNl
dCsrXSA9IDB4ZmY7CS8qIHNlcGVyYXRpb24gYnl0ZSBiZXR3ZWVuIGNvcmUgaW1nIGFuZCBtYnIg
Ki8KKworICBpZiAoZ3J1Yl9kaXNrX3JlYWQKKyAgICAgIChkZXN0X2Rldi0+ZGlzaywgMCwgMCwg
R1JVQl9ESVNLX1NFQ1RPUl9TSVpFLCBiYWNrdXBfaW1nICsgb2Zmc2V0KSkKKyAgICB7CisgICAg
ICBncnViX3V0aWxfd2FybiAoIlVuYWJsZSB0byBzYXZlIHRoZSBib290IHNlY3Rvci4gUmVhc29u
OiVzXG4iLAorCQkgICAgICBncnViX2Vycm1zZyk7CisgICAgICBnb3RvIHNhdmVfY2xlYW51cF9i
YWNrdXBfaW1nOworICAgIH0KKyAgb2Zmc2V0ICs9IEdSVUJfRElTS19TRUNUT1JfU0laRTsKKwor
ICAvKiB3cml0ZSBpbWFnZSB0byBmaWxlICovCisgIGZ3cml0ZSAoYmFja3VwX2ltZywgMSwgYmFj
a3VwX2ltZ19zaXplLCBiYWNrdXBfZnApOworCisgIGdvdG8gc2F2ZV9jbGVhbnVwX2JhY2t1cF9p
bWc7CisKKworc2F2ZV9jbGVhbnVwX2JhY2t1cF9pbWc6CisgIGZyZWUgKGJhY2t1cF9pbWcpOwor
c2F2ZV9jbGVhbnVwX2JhY2t1cF9mcDoKKyAgZmNsb3NlIChiYWNrdXBfZnApOworICBmcmVlIChi
YWNrdXBfcGF0aCk7CisKICAgLyogV3JpdGUgdGhlIGNvcmUgaW1hZ2Ugb250byB0aGUgZGlzay4g
ICovCiAgIGlmIChncnViX2Rpc2tfd3JpdGUgKGRlc3RfZGV2LT5kaXNrLCBlbWJlZF9yZWdpb24u
c3RhcnQsIDAsIGNvcmVfc2l6ZSwgY29yZV9pbWcpKQogICAgIGdydWJfdXRpbF9lcnJvciAoIiVz
IiwgZ3J1Yl9lcnJtc2cpOwpAQCAtNTU1LDkgKzY4MCwxMSBAQAogICAgIHsiZGlyZWN0b3J5Iiwg
cmVxdWlyZWRfYXJndW1lbnQsIDAsICdkJ30sCiAgICAgeyJkZXZpY2UtbWFwIiwgcmVxdWlyZWRf
YXJndW1lbnQsIDAsICdtJ30sCiAgICAgeyJyb290LWRldmljZSIsIHJlcXVpcmVkX2FyZ3VtZW50
LCAwLCAncid9LAorICAgIHsiYmFja3VwLWZpbGUiLCByZXF1aXJlZF9hcmd1bWVudCwgMCwgJ1on
fSwKICAgICB7ImZvcmNlIiwgbm9fYXJndW1lbnQsIDAsICdmJ30sCiAgICAgeyJoZWxwIiwgbm9f
YXJndW1lbnQsIDAsICdoJ30sCiAgICAgeyJ2ZXJzaW9uIiwgbm9fYXJndW1lbnQsIDAsICdWJ30s
CisgICAgeyJyZXN0b3JlIiwgbm9fYXJndW1lbnQsIDAsICd6J30sCiAgICAgeyJ2ZXJib3NlIiwg
bm9fYXJndW1lbnQsIDAsICd2J30sCiAgICAgezAsIDAsIDAsIDB9CiAgIH07CkBAIC01NzYsMTcg
KzcwMywxOSBAQAogXG5cCiAgIC1iLCAtLWJvb3QtaW1hZ2U9RklMRSAgIHVzZSBGSUxFIGFzIHRo
ZSBib290IGltYWdlIFtkZWZhdWx0PSVzXVxuXAogICAtYywgLS1jb3JlLWltYWdlPUZJTEUgICB1
c2UgRklMRSBhcyB0aGUgY29yZSBpbWFnZSBbZGVmYXVsdD0lc11cblwKKyAgLVosIC0tYmFja3Vw
LWZpbGU9RklMRSAgdXNlIEZJTEUgYXMgdGhlIGJhY2t1cC9yZXN0b3JlIGZpbGUgW2RlZmF1bHQ9
JXNdXG5cCiAgIC1kLCAtLWRpcmVjdG9yeT1ESVIgICAgIHVzZSBHUlVCIGZpbGVzIGluIHRoZSBk
aXJlY3RvcnkgRElSIFtkZWZhdWx0PSVzXVxuXAogICAtbSwgLS1kZXZpY2UtbWFwPUZJTEUgICB1
c2UgRklMRSBhcyB0aGUgZGV2aWNlIG1hcCBbZGVmYXVsdD0lc11cblwKICAgLXIsIC0tcm9vdC1k
ZXZpY2U9REVWICAgdXNlIERFViBhcyB0aGUgcm9vdCBkZXZpY2UgW2RlZmF1bHQ9Z3Vlc3NlZF1c
blwKICAgLWYsIC0tZm9yY2UgICAgICAgICAgICAgaW5zdGFsbCBldmVuIGlmIHByb2JsZW1zIGFy
ZSBkZXRlY3RlZFxuXAogICAtaCwgLS1oZWxwICAgICAgICAgICAgICBkaXNwbGF5IHRoaXMgbWVz
c2FnZSBhbmQgZXhpdFxuXAorICAteiwgLS1yZXN0b3JlICAgICAgICAgICByZXN0b3JlIHRoZSBi
b290IHNlY3RvcnNcblwKICAgLVYsIC0tdmVyc2lvbiAgICAgICAgICAgcHJpbnQgdmVyc2lvbiBp
bmZvcm1hdGlvbiBhbmQgZXhpdFxuXAogICAtdiwgLS12ZXJib3NlICAgICAgICAgICBwcmludCB2
ZXJib3NlIG1lc3NhZ2VzXG5cCiBcblwKIFJlcG9ydCBidWdzIHRvIDwlcz4uXG5cCiAiLAotCSAg
ICBERUZBVUxUX0JPT1RfRklMRSwgREVGQVVMVF9DT1JFX0ZJTEUsIERFRkFVTFRfRElSRUNUT1JZ
LAorCSAgICBERUZBVUxUX0JPT1RfRklMRSwgREVGQVVMVF9DT1JFX0ZJTEUsIERFRkFVTFRfQkFD
S1VQX0ZJTEUsIERFRkFVTFRfRElSRUNUT1JZLAogCSAgICBERUZBVUxUX0RFVklDRV9NQVAsIFBB
Q0tBR0VfQlVHUkVQT1JUKTsKIAogICBleGl0IChzdGF0dXMpOwpAQCAtNjA5LDE4ICs3MzgsMTkg
QEAKIHsKICAgY2hhciAqYm9vdF9maWxlID0gMDsKICAgY2hhciAqY29yZV9maWxlID0gMDsKKyAg
Y2hhciAqYmFja3VwX2ZpbGUgPSAwOwogICBjaGFyICpkaXIgPSAwOwogICBjaGFyICpkZXZfbWFw
ID0gMDsKICAgY2hhciAqcm9vdF9kZXYgPSAwOwogICBjaGFyICpkZXN0X2RldjsKLSAgaW50IG11
c3RfZW1iZWQgPSAwLCBmb3JjZSA9IDA7CisgIGludCBtdXN0X2VtYmVkID0gMCwgZm9yY2UgPSAw
LCByZXN0b3JlID0gMDsKIAogICBwcm9nbmFtZSA9ICJncnViLXNldHVwIjsKIAogICAvKiBDaGVj
ayBmb3Igb3B0aW9ucy4gICovCiAgIHdoaWxlICgxKQogICAgIHsKLSAgICAgIGludCBjID0gZ2V0
b3B0X2xvbmcgKGFyZ2MsIGFyZ3YsICJiOmM6ZDptOnI6aFZ2ZiIsIG9wdGlvbnMsIDApOworICAg
ICAgaW50IGMgPSBnZXRvcHRfbG9uZyAoYXJnYywgYXJndiwgImI6YzpkOm06cjpaOmhWdmZ6Iiwg
b3B0aW9ucywgMCk7CiAKICAgICAgIGlmIChjID09IC0xKQogCWJyZWFrOwpAQCAtNjc4LDYgKzgw
OCwxNyBAQAogCSAgICB2ZXJib3NpdHkrKzsKIAkgICAgYnJlYWs7CiAKKwkgIGNhc2UgJ1onOgor
CSAgICBpZiAoYmFja3VwX2ZpbGUpCisJICAgICAgZnJlZSAoYmFja3VwX2ZpbGUpOworCisJICAg
IGJhY2t1cF9maWxlID0geHN0cmR1cCAob3B0YXJnKTsKKwkgICAgYnJlYWs7CisKKwkgIGNhc2Ug
J3onOgorCSAgICByZXN0b3JlPTE7CisJICAgIGJyZWFrOworCiAJICBkZWZhdWx0OgogCSAgICB1
c2FnZSAoMSk7CiAJICAgIGJyZWFrOwpAQCAtNzY3LDcgKzkwOCw4IEBACiAJICBzZXR1cCAoZGly
ID8gOiBERUZBVUxUX0RJUkVDVE9SWSwKIAkJIGJvb3RfZmlsZSA/IDogREVGQVVMVF9CT09UX0ZJ
TEUsCiAJCSBjb3JlX2ZpbGUgPyA6IERFRkFVTFRfQ09SRV9GSUxFLAotCQkgcm9vdF9kZXYsIGdy
dWJfdXRpbF9nZXRfZ3J1Yl9kZXYgKGRldmljZWxpc3RbaV0pLCAxLCBmb3JjZSk7CisJCSBiYWNr
dXBfZmlsZSA/IDogREVGQVVMVF9CQUNLVVBfRklMRSwKKwkJIHJvb3RfZGV2LCBncnViX3V0aWxf
Z2V0X2dydWJfZGV2IChkZXZpY2VsaXN0W2ldKSwgMSwgZm9yY2UscmVzdG9yZSk7CiAJfQogICAg
IH0KICAgZWxzZQpAQCAtNzc2LDcgKzkxOCw4IEBACiAgICAgc2V0dXAgKGRpciA/IDogREVGQVVM
VF9ESVJFQ1RPUlksCiAJICAgYm9vdF9maWxlID8gOiBERUZBVUxUX0JPT1RfRklMRSwKIAkgICBj
b3JlX2ZpbGUgPyA6IERFRkFVTFRfQ09SRV9GSUxFLAotCSAgIHJvb3RfZGV2LCBkZXN0X2Rldiwg
bXVzdF9lbWJlZCwgZm9yY2UpOworCSAgIGJhY2t1cF9maWxlID8gOiBERUZBVUxUX0JBQ0tVUF9G
SUxFLAorCSAgIHJvb3RfZGV2LCBkZXN0X2RldiwgbXVzdF9lbWJlZCwgZm9yY2UscmVzdG9yZSk7
CiAKICAgLyogRnJlZSByZXNvdXJjZXMuICAqLwogICBncnViX2ZpbmlfYWxsICgpOwo=
--0016e64dd78a4543f8047454b951--


