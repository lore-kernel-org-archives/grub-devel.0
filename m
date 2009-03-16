Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LjHhu-0004k2-Ll
	for mharc-grub-devel@gnu.org; Mon, 16 Mar 2009 14:38:38 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LjHhr-0004he-Ae
	for grub-devel@gnu.org; Mon, 16 Mar 2009 14:38:35 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LjHhm-0004fG-95
	for grub-devel@gnu.org; Mon, 16 Mar 2009 14:38:34 -0400
Received: from [199.232.76.173] (port=45458 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LjHhm-0004fD-3M
	for grub-devel@gnu.org; Mon, 16 Mar 2009 14:38:30 -0400
Received: from ti-out-0910.google.com ([209.85.142.187]:2453)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <deepak.vankadaru@gmail.com>) id 1LjHhk-0002oI-OK
	for grub-devel@gnu.org; Mon, 16 Mar 2009 14:38:29 -0400
Received: by ti-out-0910.google.com with SMTP id j3so973381tid.10
	for <grub-devel@gnu.org>; Mon, 16 Mar 2009 11:38:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=VcE4b83p9zaWo/amsGdMmMFCQ6pTAs+gSs+ebGo113w=;
	b=Kra3AqTVD6vjWT62i2WLJ38OWFNjnHCyRbdVSjdqPNU5ZVl2r1qfgHbHqDJVc/1tk2
	aWNsTS4c4Pxwh/Wh3H8B6xM/dnU+lGlhQRTDMpzkcvXZJgQWszJ1Cn7uiSjg7dLGQKEb
	0mnvMjfhjAyhgwUSvPbtJ/wDNCk+JkQMORaOk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=oQv6xPHD0UqDbiNAeWllnnmwmSxXZS1xa3KYAlc6qfPLj/dkZ2XgnNrZSY26VsZcJI
	jbAd228IoRuavexq49S1Oq7t/JiPrqMckmSOhYaP1KAQOh+UcVUDghJGFoY179EeYdIu
	Focl+PH+gz0JfUmq8QdpBU5mm0GNdXU2iO0DU=
MIME-Version: 1.0
Received: by 10.110.31.5 with SMTP id e5mr8000484tie.35.1237228705080; Mon, 16 
	Mar 2009 11:38:25 -0700 (PDT)
In-Reply-To: <20090313192016.GD17068@thorin>
References: <affa79920808171058s2eee060cub12928ea33b50d82@mail.gmail.com>
	<affa79920808172222j1dd7565bmdcdec43e988e723e@mail.gmail.com>
	<affa79920808220526w8727609x7d5a5e2d62fe431b@mail.gmail.com>
	<affa79920903120149i381f13a6m3131283e0f9b2506@mail.gmail.com>
	<20090313192016.GD17068@thorin>
Date: Tue, 17 Mar 2009 00:08:25 +0530
Message-ID: <affa79920903161138o580c3216h617cf2666f4df7b7@mail.gmail.com>
From: Deepak Vankadaru <deepak.vankadaru@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=001485ec101878e43c046540c162
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: precision formatting in grub_printf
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
X-List-Received-Date: Mon, 16 Mar 2009 18:38:35 -0000

--001485ec101878e43c046540c162
Content-Type: multipart/alternative; boundary=001485ec101878e433046540c160

--001485ec101878e433046540c160
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Hi,

There was a redundant piece of code in the diff file I sent earlier. I have
removed it and prepared another patch file. I am attaching the same. Please
use this one instead.

Following is the changelog.

Changelog:
2008-08-17  Deepak Vankadaru  <deepak.vankadaru@gmail.com>

       Support for precision formatting in grub_printf

       * kern/misc.c: modified grub_vsprintf to parse and handle precision
formatting

Thanks
Deepak

On Sat, Mar 14, 2009 at 12:50 AM, Robert Millan <rmh@aybabtu.com> wrote:

> On Thu, Mar 12, 2009 at 02:19:44PM +0530, Deepak Vankadaru wrote:
> > Hi
> >
> > I have completed the copyright assignment procedure. Just a reminder.
>
> Hi Deepak,
>
> Thanks for the reminder.  Could you please include a ChangeLog entry?
>
> --
> Robert Millan
>
>  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
>  how) you may access your data; but nobody's threatening your freedom: we
>  still allow you to remove your data and not access it at all."
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

--001485ec101878e433046540c160
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<span>Hi,<br><br>There was a redundant piece of code in the diff file I sen=
t earlier. I have removed it and prepared another patch file. I am attachin=
g the same. Please use this one instead.</span><br><br><span>Following is t=
he changelog. <br>


<br>Changelog</span>:<br>
2008-08-17=A0 Deepak Vankadaru=A0 &lt;<a href=3D"mailto:deepak.vankadaru@gm=
ail.com" target=3D"_blank">deepak.vankadaru@gmail.com</a>&gt;<br>
<br>
 =A0 =A0 =A0=A0 Support for precision formatting in grub_printf<br>
<br>
 =A0 =A0 =A0 =A0* kern/misc.c: modified grub_vsprintf to parse and handle p=
recision formatting<br><br>Thanks<br>Deepak<br><br><div class=3D"gmail_quot=
e">On Sat, Mar 14, 2009 at 12:50 AM, Robert Millan <span dir=3D"ltr">&lt;<a=
 href=3D"mailto:rmh@aybabtu.com" target=3D"_blank">rmh@aybabtu.com</a>&gt;<=
/span> wrote:<br>





<blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, =
204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
<div>On Thu, Mar 12, 2009 at 02:19:44PM +0530, Deepak Vankadaru wrote:<br>
&gt; Hi<br>
&gt;<br>
&gt; I have completed the copyright assignment procedure. Just a reminder.<=
br>
<br>
</div>Hi Deepak,<br>
<br>
Thanks for the reminder. =A0Could you please include a ChangeLog entry?<br>
<div><br>
--<br>
Robert Millan<br>
<br>
 =A0The DRM opt-in fallacy: &quot;Your data belongs to us. We will decide w=
hen (and<br>
 =A0how) you may access your data; but nobody&#39;s threatening your freedo=
m: we<br>
 =A0still allow you to remove your data and not access it at all.&quot;<br>
<br>
<br>
</div><div><div></div><div>_______________________________________________<=
br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</div></div></blockquote></div><br>

--001485ec101878e433046540c160--
--001485ec101878e43c046540c162
Content-Type: application/octet-stream; name="misc.c.patch"
Content-Disposition: attachment; filename="misc.c.patch"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fsd36fw50

KioqIGtlcm4vbWlzYy5jLm9yZwkyMDA5LTAzLTE2IDA0OjE0OjMyLjQ2Njk5OTAwMCAtMDcwMAot
LS0ga2Vybi9taXNjLmMJMjAwOS0wMy0xNiAwNDozNjo1Ny42NzkxMTAwMDAgLTA3MDAKKioqKioq
KioqKioqKioqCioqKiA2OTEsNjk2ICoqKioKLS0tIDY5MSw3MDIgLS0tLQogIAl3cml0ZV9jaGFy
ICgqcysrKTsKICAgICAgfQogIAorICAgdm9pZCB3cml0ZV9zdHJfbGltaXQgKGNvbnN0IGNoYXIg
KnMsIGludCBjb3VudCkKKyAgICAgeworICAgICAgIHdoaWxlICgqcyAmJiBjb3VudC0tKQorIAl3
cml0ZV9jaGFyICgqcysrKTsKKyAgICAgfQorIAogICAgdm9pZCB3cml0ZV9maWxsIChjb25zdCBj
aGFyIGNoLCBpbnQgbikKICAgICAgewogICAgICAgIGludCBpOwoqKioqKioqKioqKioqKioKKioq
IDcwNyw3MTMgKioqKgogIAkgIGNoYXIgdG1wWzMyXTsKICAJICBjaGFyICpwOwogIAkgIHVuc2ln
bmVkIGludCBmb3JtYXQxID0gMDsKISAJICB1bnNpZ25lZCBpbnQgZm9ybWF0MiA9IDM7CiAgCSAg
Y2hhciB6ZXJvZmlsbCA9ICcgJzsKICAJICBpbnQgcmlnaHRmaWxsID0gMDsKICAJICBpbnQgbjsK
LS0tIDcxMyw3MjAgLS0tLQogIAkgIGNoYXIgdG1wWzMyXTsKICAJICBjaGFyICpwOwogIAkgIHVu
c2lnbmVkIGludCBmb3JtYXQxID0gMDsKISAJICB1bnNpZ25lZCBpbnQgZm9ybWF0MiA9IDE7CiEg
CSAgZ3J1Yl9ib29sX3QgZm9ybWF0Ml9kZWZhdWx0ID0gVFJVRTsKICAJICBjaGFyIHplcm9maWxs
ID0gJyAnOwogIAkgIGludCByaWdodGZpbGwgPSAwOwogIAkgIGludCBuOwoqKioqKioqKioqKioq
KioKKioqIDcyNSw3MzggKioqKgogIAkgIHdoaWxlICgqcCAmJiBncnViX2lzZGlnaXQgKCpwKSkK
ICAJICAgIHArKzsKICAKISAJICBpZiAocCA+IGZtdCkKICAJICAgIHsKICAJICAgICAgY2hhciBz
W3AgLSBmbXQgKyAxXTsKICAJICAgICAgZ3J1Yl9zdHJuY3B5IChzLCBmbXQsIHAgLSBmbXQpOwog
IAkgICAgICBzW3AgLSBmbXRdID0gMDsKICAJICAgICAgaWYgKHNbMF0gPT0gJzAnKQogIAkJemVy
b2ZpbGwgPSAnMCc7CiEgCSAgICAgIGZvcm1hdDEgPSBncnViX3N0cnRvdWwgKHMsIDAsIDEwKTsK
ICAJICAgICAgZm10ID0gcDsKICAJICAgICAgaWYgKCpwICYmICpwID09ICcuJykKICAJCXsKLS0t
IDczMiw3NDYgLS0tLQogIAkgIHdoaWxlICgqcCAmJiBncnViX2lzZGlnaXQgKCpwKSkKICAJICAg
IHArKzsKICAKISAJICBpZiAocCA+IGZtdCB8fCAqcCA9PSAnLicpCiAgCSAgICB7CiAgCSAgICAg
IGNoYXIgc1twIC0gZm10ICsgMV07CiAgCSAgICAgIGdydWJfc3RybmNweSAocywgZm10LCBwIC0g
Zm10KTsKICAJICAgICAgc1twIC0gZm10XSA9IDA7CiAgCSAgICAgIGlmIChzWzBdID09ICcwJykK
ICAJCXplcm9maWxsID0gJzAnOwohIAkgICAgICBpZiAocCAtIGZtdCkKISAJICAgICAgICBmb3Jt
YXQxID0gZ3J1Yl9zdHJ0b3VsIChzLCAwLCAxMCk7CiAgCSAgICAgIGZtdCA9IHA7CiAgCSAgICAg
IGlmICgqcCAmJiAqcCA9PSAnLicpCiAgCQl7CioqKioqKioqKioqKioqKgoqKiogNzQ4LDc1MyAq
KioqCi0tLSA3NTYsNzY0IC0tLS0KICAJCSAgICAgIGZvcm1hdDIgPSBncnViX3N0cnRvdWwgKGZz
dHIsIDAsIDEwKTsKICAJCSAgICAgIGZtdCA9IHA7CiAgCQkgICAgfQorIAkJICBlbHNlCisgCQkg
ICAgZm9ybWF0MiA9IDA7CisgCQkgIGZvcm1hdDJfZGVmYXVsdCA9IEZBTFNFOwogIAkJfQogIAkg
ICAgfQogIAoqKioqKioqKioqKioqKioKKioqIDc4OCw3OTggKioqKgogIAkJICAgIG4gPSB2YV9h
cmcgKGFyZ3MsIGludCk7CiAgCQkgIGdydWJfaXRvYSAodG1wLCBjLCBuKTsKICAJCX0KISAJICAg
ICAgaWYgKCEgcmlnaHRmaWxsICYmIGdydWJfc3RybGVuICh0bXApIDwgZm9ybWF0MSkKISAJCXdy
aXRlX2ZpbGwgKHplcm9maWxsLCBmb3JtYXQxIC0gZ3J1Yl9zdHJsZW4gKHRtcCkpOwogIAkgICAg
ICB3cml0ZV9zdHIgKHRtcCk7CiEgCSAgICAgIGlmIChyaWdodGZpbGwgJiYgZ3J1Yl9zdHJsZW4g
KHRtcCkgPCBmb3JtYXQxKQohIAkJd3JpdGVfZmlsbCAoemVyb2ZpbGwsIGZvcm1hdDEgLSBncnVi
X3N0cmxlbiAodG1wKSk7CiAgCSAgICAgIGJyZWFrOwogIAkgICAgICAKICAJICAgIGNhc2UgJ2Mn
OgotLS0gNzk5LDgxNSAtLS0tCiAgCQkgICAgbiA9IHZhX2FyZyAoYXJncywgaW50KTsKICAJCSAg
Z3J1Yl9pdG9hICh0bXAsIGMsIG4pOwogIAkJfQohIAkgICAgICBpZiAoIGZvcm1hdDIgPT0gMCAm
JiBncnViX3N0cmNtcCAodG1wLCAiMCIpID09IDApCiEgCQlicmVhazsKISAJICAgICAgaWYgKCBn
cnViX3N0cmxlbiAodG1wKSA+IGZvcm1hdDIpCiEgCSAgICAgICAgZm9ybWF0MiA9IGdydWJfc3Ry
bGVuICh0bXApOwohIAkgICAgICBpZiAoISByaWdodGZpbGwgJiYgZm9ybWF0MiA8IGZvcm1hdDEp
CiEgCQl3cml0ZV9maWxsICh6ZXJvZmlsbCwgZm9ybWF0MSAtIGZvcm1hdDIpOwohIAkgICAgICBp
ZiAoIGdydWJfc3RybGVuICh0bXApIDwgZm9ybWF0MikKISAJCXdyaXRlX2ZpbGwgKCcwJywgZm9y
bWF0MiAtIGdydWJfc3RybGVuICh0bXApKTsKICAJICAgICAgd3JpdGVfc3RyICh0bXApOwohIAkg
ICAgICBpZiAocmlnaHRmaWxsICYmIGZvcm1hdDIgPCBmb3JtYXQxKQohIAkJd3JpdGVfZmlsbCAo
emVyb2ZpbGwsIGZvcm1hdDEgLSBmb3JtYXQyKTsKICAJICAgICAgYnJlYWs7CiAgCSAgICAgIAog
IAkgICAgY2FzZSAnYyc6CioqKioqKioqKioqKioqKgoqKiogODY3LDg3OSAqKioqCiAgCSAgICAg
IHAgPSB2YV9hcmcgKGFyZ3MsIGNoYXIgKik7CiAgCSAgICAgIGlmIChwKQogIAkJewohIAkJICBp
ZiAoIXJpZ2h0ZmlsbCAmJiBncnViX3N0cmxlbiAocCkgPCBmb3JtYXQxKQohIAkJICAgIHdyaXRl
X2ZpbGwgKHplcm9maWxsLCBmb3JtYXQxIC0gZ3J1Yl9zdHJsZW4gKHApKTsKICAJCSAgCiEgCQkg
IHdyaXRlX3N0ciAocCk7CiAgCQkgIAohIAkJICBpZiAocmlnaHRmaWxsICYmIGdydWJfc3RybGVu
IChwKSA8IGZvcm1hdDEpCiEgCQkgICAgd3JpdGVfZmlsbCAoemVyb2ZpbGwsIGZvcm1hdDEgLSBn
cnViX3N0cmxlbiAocCkpOwogIAkJfQogIAkgICAgICBlbHNlCiAgCQl3cml0ZV9zdHIgKCIobnVs
bCkiKTsKLS0tIDg4NCw5MTcgLS0tLQogIAkgICAgICBwID0gdmFfYXJnIChhcmdzLCBjaGFyICop
OwogIAkgICAgICBpZiAocCkKICAJCXsKISAJCSAgaWYgKCBmb3JtYXQyX2RlZmF1bHQgKQohIAkJ
ICAgIHsKISAJCSAgICAgIGlmICghcmlnaHRmaWxsICYmIGdydWJfc3RybGVuIChwKSA8IGZvcm1h
dDEpCiEgCQkgICAgICAgIHdyaXRlX2ZpbGwgKCcgJywgZm9ybWF0MSAtIGdydWJfc3RybGVuIChw
KSk7CiAgCQkgIAohIAkJICAgICAgd3JpdGVfc3RyIChwKTsKICAJCSAgCiEgCQkgICAgICBpZiAo
cmlnaHRmaWxsICYmIGdydWJfc3RybGVuIChwKSA8IGZvcm1hdDEpCiEgCQkgICAgICAgIHdyaXRl
X2ZpbGwgKCcgJywgZm9ybWF0MSAtIGdydWJfc3RybGVuIChwKSk7CiEgCQkgICAgfQohIAkJICAg
IGVsc2UKISAJCSAgICB7CiEgCQkgICAgICBpZiAoIXJpZ2h0ZmlsbCAmJiBmb3JtYXQyIDwgZm9y
bWF0MSkKISAJCSAgICAgICAgd3JpdGVfZmlsbCAoJyAnLCBmb3JtYXQxIC0gZm9ybWF0Mik7CiEg
CQkgIAohIAkJICAgICAgaWYgKCBncnViX3N0cmxlbiAocCkgPCBmb3JtYXQyKQohIAkJICAgICAg
ICB7CiEgCQkgICAgICAgICAgaWYgKCBmb3JtYXQyIDw9IGZvcm1hdDEpCiEgCQkgICAgICAgICAg
ICB3cml0ZV9maWxsICgnICcsIGZvcm1hdDIgLSBncnViX3N0cmxlbiAocCkpOwohIAkJICAgICAg
ICAgIGVsc2UKISAJCSAgICAgICAgICAgIHdyaXRlX2ZpbGwgKCcgJywgZm9ybWF0MSAtIGdydWJf
c3RybGVuIChwKSk7CiEgCQkgICAgICAgIH0KISAKISAJCSAgICAgIHdyaXRlX3N0cl9saW1pdCAo
cCwgZm9ybWF0Mik7CiEgCQkgIAohIAkJICAgICAgaWYgKHJpZ2h0ZmlsbCAmJiBmb3JtYXQyIDwg
Zm9ybWF0MSkKISAJCSAgICAgICAgd3JpdGVfZmlsbCAoJyAnLCBmb3JtYXQxIC0gZm9ybWF0Mik7
CiEgCQkgICAgfQogIAkJfQogIAkgICAgICBlbHNlCiAgCQl3cml0ZV9zdHIgKCIobnVsbCkiKTsK
--001485ec101878e43c046540c162--


