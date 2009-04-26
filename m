Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ly5VE-0003n6-SJ
	for mharc-grub-devel@gnu.org; Sun, 26 Apr 2009 10:38:44 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ly5VC-0003mx-Jh
	for grub-devel@gnu.org; Sun, 26 Apr 2009 10:38:42 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ly5V7-0003ml-0x
	for grub-devel@gnu.org; Sun, 26 Apr 2009 10:38:41 -0400
Received: from [199.232.76.173] (port=33411 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ly5V6-0003mi-Qp
	for grub-devel@gnu.org; Sun, 26 Apr 2009 10:38:36 -0400
Received: from mail-ew0-f162.google.com ([209.85.219.162]:56796)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1Ly5V6-0001if-4s
	for grub-devel@gnu.org; Sun, 26 Apr 2009 10:38:36 -0400
Received: by ewy6 with SMTP id 6so1697046ewy.42
	for <grub-devel@gnu.org>; Sun, 26 Apr 2009 07:38:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=BeQy9sF8OVj2rvXwl8Ua5quPFkEgJZDUzLvo8UwV3a0=;
	b=kcu2seCAknDC+0/G6YLQ0m9U/es23qsbtk9qHUNf+jMTEJfLdyIBazJD1NAJOLwu6K
	bmzJteOkdbQrPOu6M89Oyqubbf8MDgdV62Tnfks6JkJP94FoGmW6XNAnMwFy8qbcaBXf
	qwQ8IOC1ct4jLHoXejOHx3tsdcaJMZdKCEPyQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=CDKyNrc0gd6YY+MHXlYX540mPonvRTo/DJnYgI7kFdomYOW0xTEDhVzJihQlUEMwuj
	qff9X3RIIMGmtVWggZ6vKfI/uQFeK5dRZdOVerwGJeJjXC+i1eeodX2snf0sPjZ/9h+Y
	u7V6WZu74IeSEvuQmHWhUzfh0LMY970u5DWa4=
MIME-Version: 1.0
Received: by 10.211.168.5 with SMTP id v5mr3657755ebo.3.1240756714025; Sun, 26 
	Apr 2009 07:38:34 -0700 (PDT)
In-Reply-To: <49E59D8D.7050500@verizon.net>
References: <49DFDAB7.1080009@gmail.com> <49E0BAC7.2030503@gmail.com>
	<49E2228B.7040600@gmail.com> <200904142342.52968.okuji@enbug.org>
	<49E5998C.7030200@gmail.com> <49E59D8D.7050500@verizon.net>
Date: Sun, 26 Apr 2009 16:38:33 +0200
Message-ID: <d7ead6de0904260738i62040226m9a1f698d04963e22@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=0015174bdc103136610468762f1a
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Preboot support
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
X-List-Received-Date: Sun, 26 Apr 2009 14:38:42 -0000

--0015174bdc103136610468762f1a
Content-Type: multipart/alternative; boundary=0015174bdc103136520468762f18

--0015174bdc103136520468762f18
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Warning fixed in the patch. If nobody objects I commit it tomorrow

On Wed, Apr 15, 2009 at 10:40 AM, John Stanley <jpsinthemix@verizon.net>wrote:

> The way it looks to me is that preboot_func is the function to be executed
>  a preboot time, whereas preboot_rest_func is a cleanup function to be
> called to "restore" things to the pre-preboot_func state. Something like
> this anyway.. its not yet real clear to me either.
>
> phcoder wrote:
>
>> Yoshinori K. Okuji wrote:
>>
>>  - I don't understand how preboot_func and preboot_rest_func are
>>> different. At least, not obvious. Can you elaborate on them?
>>>
>> preboot_rest_func is a function which should undo any action taken by
>> preboot_func. It's used if either loader aborts due to an error or returns
>> (which is possible on some platforms)
>>
>>>
>>> _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>>
>>
>>
>> ------------------------------------------------------------------------
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



-- 
Regards
Vladimir 'phcoder' Serbinenko

--0015174bdc103136520468762f18
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Warning fixed in the patch. If nobody objects I commit it tomorrow<br><br><=
div class=3D"gmail_quote">On Wed, Apr 15, 2009 at 10:40 AM, John Stanley <s=
pan dir=3D"ltr">&lt;<a href=3D"mailto:jpsinthemix@verizon.net">jpsinthemix@=
verizon.net</a>&gt;</span> wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, =
204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">The way it looks =
to me is that preboot_func is the function to be executed =A0a preboot time=
, whereas preboot_rest_func is a cleanup function to be called to &quot;res=
tore&quot; things to the pre-preboot_func state. Something like this anyway=
.. its not yet real clear to me either.<br>

<br>
phcoder wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, =
204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;"><div><div></div><=
div class=3D"h5">
Yoshinori K. Okuji wrote:<br>
<br>
<blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, =
204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
- I don&#39;t understand how preboot_func and preboot_rest_func are differe=
nt. At least, not obvious. Can you elaborate on them?<br>
</blockquote>
preboot_rest_func is a function which should undo any action taken by prebo=
ot_func. It&#39;s used if either loader aborts due to an error or returns (=
which is possible on some platforms)<br>
<blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, =
204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote>
<br>
<br></div></div>
------------------------------------------------------------------------<di=
v class=3D"im"><br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</div></blockquote><div><div></div><div class=3D"h5">
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</div></div></blockquote></div><br><br clear=3D"all"><br>-- <br>Regards<br>=
Vladimir &#39;phcoder&#39; Serbinenko<br>

--0015174bdc103136520468762f18--
--0015174bdc103136610468762f1a
Content-Type: text/x-diff; charset=US-ASCII; name="preboot.patch"
Content-Disposition: attachment; filename="preboot.patch"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_ftzui9hh0

ZGlmZiAtLWdpdCBhL0NoYW5nZUxvZyBiL0NoYW5nZUxvZwppbmRleCBlNWIzMDg2Li4yZjJhZmMy
IDEwMDY0NAotLS0gYS9DaGFuZ2VMb2cKKysrIGIvQ2hhbmdlTG9nCkBAIC0xLDMgKzEsMTcgQEAK
KzIwMDktMDQtMjYgIFZsYWRpbWlyIFNlcmJpbmVua28gPHBoY29kZXJAZ21haWwuY29tPgorCisJ
UHJlYm9vdCBob29rcyBzdXBwb3J0CisKKwkqIGNvbW1hbmRzL2Jvb3QuYyAoc3RydWN0IGdydWJf
cHJlYm9vdF90KTogbmV3IGRlY2xhcmF0aW9uCisJKHByZWJvb3RzX2hlYWQpOiBuZXcgdmFyaWFi
bGUKKwkocHJlYm9vdHNfdGFpbCk6IGxpa2V3aXNlCisJKGdydWJfbG9hZGVyX3JlZ2lzdGVyX3By
ZWJvb3RfaG9vayk6IG5ldyBmdW5jdGlvbgorCShncnViX2xvYWRlcl91bnJlZ2lzdGVyX3ByZWJv
b3RfaG9vayk6IGxpa2V3aXNlCisJKGdydWJfbG9hZGVyX3NldCk6IGxhdW5jaCBwcmVib290IGhv
b2tzCisJKiBpbmNsdWRlL2dydWIvbG9hZGVyLmggKGdydWJfbG9hZGVyX3JlZ2lzdGVyX3ByZWJv
b3RfaG9vayk6IAorCW5ldyBkZWNsYXJhdGlvbgorCShncnViX2xvYWRlcl91bnJlZ2lzdGVyX3By
ZWJvb3RfaG9vayk6IGxpa2V3aXNlCisKIDIwMDktMDQtMjYgIERhdmlkIFMuIE1pbGxlciAgPGRh
dmVtQGRhdmVtbG9mdC5uZXQ+CiAKIAkqIHV0aWwvZ3J1Yi1ta2RldmljZW1hcC5jIChtYWtlX2Rl
dmljZV9tYXApOiBBZGQgbWlzc2luZwpkaWZmIC0tZ2l0IGEvY29tbWFuZHMvYm9vdC5jIGIvY29t
bWFuZHMvYm9vdC5jCmluZGV4IDlhMDhmZWEuLmM4YmQwMzAgMTAwNjQ0Ci0tLSBhL2NvbW1hbmRz
L2Jvb3QuYworKysgYi9jb21tYW5kcy9ib290LmMKQEAgLTIyLDEyICsyMiwyNCBAQAogI2luY2x1
ZGUgPGdydWIvbWlzYy5oPgogI2luY2x1ZGUgPGdydWIvbG9hZGVyLmg+CiAjaW5jbHVkZSA8Z3J1
Yi9rZXJuZWwuaD4KKyNpbmNsdWRlIDxncnViL21tLmg+CiAKIHN0YXRpYyBncnViX2Vycl90ICgq
Z3J1Yl9sb2FkZXJfYm9vdF9mdW5jKSAodm9pZCk7CiBzdGF0aWMgZ3J1Yl9lcnJfdCAoKmdydWJf
bG9hZGVyX3VubG9hZF9mdW5jKSAodm9pZCk7CiBzdGF0aWMgaW50IGdydWJfbG9hZGVyX25vcmV0
dXJuOwogCitzdHJ1Y3QgZ3J1Yl9wcmVib290X3QKK3sKKyAgZ3J1Yl9lcnJfdCAoKnByZWJvb3Rf
ZnVuYykgKGludCk7CisgIGdydWJfZXJyX3QgKCpwcmVib290X3Jlc3RfZnVuYykgKHZvaWQpOwor
ICBncnViX2xvYWRlcl9wcmVib290X2hvb2tfcHJpb190IHByaW87CisgIHN0cnVjdCBncnViX3By
ZWJvb3RfdCAqbmV4dDsKKyAgc3RydWN0IGdydWJfcHJlYm9vdF90ICpwcmV2OworfTsKKwogc3Rh
dGljIGludCBncnViX2xvYWRlcl9sb2FkZWQ7CitzdGF0aWMgc3RydWN0IGdydWJfcHJlYm9vdF90
ICpwcmVib290c19oZWFkID0gMCwgCisgICpwcmVib290c190YWlsID0gMDsKIAogaW50CiBncnVi
X2xvYWRlcl9pc19sb2FkZWQgKHZvaWQpCkBAIC0zNSw2ICs0Nyw2OCBAQCBncnViX2xvYWRlcl9p
c19sb2FkZWQgKHZvaWQpCiAgIHJldHVybiBncnViX2xvYWRlcl9sb2FkZWQ7CiB9CiAKKy8qIFJl
Z2lzdGVyIGEgcHJlYm9vdCBob29rLiAqLwordm9pZCAqCitncnViX2xvYWRlcl9yZWdpc3Rlcl9w
cmVib290X2hvb2sgKGdydWJfZXJyX3QgKCpwcmVib290X2Z1bmMpIChpbnQgbm9yZXR1cm4pLAor
CQkJCSAgIGdydWJfZXJyX3QgKCpwcmVib290X3Jlc3RfZnVuYykgKHZvaWQpLAorCQkJCSAgIGdy
dWJfbG9hZGVyX3ByZWJvb3RfaG9va19wcmlvX3QgcHJpbykKK3sKKyAgc3RydWN0IGdydWJfcHJl
Ym9vdF90ICpjdXIsICpuZXdfcHJlYm9vdDsKKworICBpZiAoISBwcmVib290X2Z1bmMgJiYgISBw
cmVib290X3Jlc3RfZnVuYykKKyAgICByZXR1cm4gMDsKKworICBuZXdfcHJlYm9vdCA9IChzdHJ1
Y3QgZ3J1Yl9wcmVib290X3QgKikgCisgICAgZ3J1Yl9tYWxsb2MgKHNpemVvZiAoc3RydWN0IGdy
dWJfcHJlYm9vdF90KSk7CisgIGlmICghIG5ld19wcmVib290KQorICAgIHsKKyAgICAgIGdydWJf
ZXJyb3IgKEdSVUJfRVJSX09VVF9PRl9NRU1PUlksICJob29rIG5vdCBhZGRlZCIpOworICAgICAg
cmV0dXJuIDA7CisgICAgfQorCisgIG5ld19wcmVib290LT5wcmVib290X2Z1bmMgPSBwcmVib290
X2Z1bmM7CisgIG5ld19wcmVib290LT5wcmVib290X3Jlc3RfZnVuYyA9IHByZWJvb3RfcmVzdF9m
dW5jOworICBuZXdfcHJlYm9vdC0+cHJpbyA9IHByaW87CisKKyAgZm9yIChjdXIgPSBwcmVib290
c19oZWFkOyBjdXIgJiYgY3VyLT5wcmlvID4gcHJpbzsgY3VyID0gY3VyLT5uZXh0KTsKKworICBp
ZiAoY3VyKQorICAgIHsKKyAgICAgIG5ld19wcmVib290LT5uZXh0ID0gY3VyOworICAgICAgbmV3
X3ByZWJvb3QtPnByZXYgPSBjdXItPnByZXY7CisgICAgICBjdXItPnByZXYgPSBuZXdfcHJlYm9v
dDsKKyAgICB9CisgIGVsc2UKKyAgICB7CisgICAgICBuZXdfcHJlYm9vdC0+bmV4dCA9IDA7Cisg
ICAgICBuZXdfcHJlYm9vdC0+cHJldiA9IHByZWJvb3RzX3RhaWw7CisgICAgICBwcmVib290c190
YWlsID0gbmV3X3ByZWJvb3Q7CisgICAgfQorICBpZiAobmV3X3ByZWJvb3QtPnByZXYpCisgICAg
bmV3X3ByZWJvb3QtPnByZXYtPm5leHQgPSBuZXdfcHJlYm9vdDsKKyAgZWxzZQorICAgIHByZWJv
b3RzX2hlYWQgPSBuZXdfcHJlYm9vdDsKKworICByZXR1cm4gbmV3X3ByZWJvb3Q7Cit9CisKK3Zv
aWQgCitncnViX2xvYWRlcl91bnJlZ2lzdGVyX3ByZWJvb3RfaG9vayAodm9pZCAqaG5kKQorewor
ICBzdHJ1Y3QgZ3J1Yl9wcmVib290X3QgKnByZWIgPSBobmQ7CisKKyAgaWYgKHByZWItPm5leHQp
CisgICAgcHJlYi0+bmV4dC0+cHJldiA9IHByZWItPnByZXY7CisgIGVsc2UKKyAgICBwcmVib290
c190YWlsID0gcHJlYi0+cHJldjsKKyAgaWYgKHByZWItPnByZXYpCisgICAgcHJlYi0+cHJldi0+
bmV4dCA9IHByZWItPm5leHQ7CisgIGVsc2UKKyAgICBwcmVib290c19oZWFkID0gcHJlYi0+bmV4
dDsKKworICBncnViX2ZyZWUgKHByZWIpOworfQorCiB2b2lkCiBncnViX2xvYWRlcl9zZXQgKGdy
dWJfZXJyX3QgKCpib290KSAodm9pZCksCiAJCSBncnViX2Vycl90ICgqdW5sb2FkKSAodm9pZCks
CkBAIC02NSwxNSArMTM5LDM1IEBAIGdydWJfbG9hZGVyX3Vuc2V0KHZvaWQpCiBncnViX2Vycl90
CiBncnViX2xvYWRlcl9ib290ICh2b2lkKQogeworICBncnViX2Vycl90IGVyciA9IEdSVUJfRVJS
X05PTkU7CisgIHN0cnVjdCBncnViX3ByZWJvb3RfdCAqY3VyOworCiAgIGlmICghIGdydWJfbG9h
ZGVyX2xvYWRlZCkKICAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfTk9fS0VSTkVMLCAi
bm8gbG9hZGVkIGtlcm5lbCIpOwogCiAgIGlmIChncnViX2xvYWRlcl9ub3JldHVybikKICAgICBn
cnViX21hY2hpbmVfZmluaSAoKTsKLSAgCi0gIHJldHVybiAoZ3J1Yl9sb2FkZXJfYm9vdF9mdW5j
KSAoKTsKLX0KIAorICBmb3IgKGN1ciA9IHByZWJvb3RzX2hlYWQ7IGN1cjsgY3VyID0gY3VyLT5u
ZXh0KQorICAgIHsKKyAgICAgIGVyciA9IGN1ci0+cHJlYm9vdF9mdW5jIChncnViX2xvYWRlcl9u
b3JldHVybik7CisgICAgICBpZiAoZXJyKQorCXsKKwkgIGZvciAoY3VyID0gY3VyLT5wcmV2OyBj
dXI7IGN1ciA9IGN1ci0+cHJldikKKwkgICAgY3VyLT5wcmVib290X3Jlc3RfZnVuYyAoKTsKKwkg
IHJldHVybiBlcnI7CisJfQorICAgIH0KKyAgZXJyID0gKGdydWJfbG9hZGVyX2Jvb3RfZnVuYykg
KCk7CisKKyAgZm9yIChjdXIgPSBwcmVib290c190YWlsOyBjdXI7IGN1ciA9IGN1ci0+cHJldikK
KyAgICBpZiAoISBlcnIpIAorICAgICAgZXJyID0gY3VyLT5wcmVib290X3Jlc3RfZnVuYyAoKTsK
KyAgICBlbHNlCisgICAgICBjdXItPnByZWJvb3RfcmVzdF9mdW5jICgpOworCisgIHJldHVybiBl
cnI7Cit9CiAKIC8qIGJvb3QgKi8KIHN0YXRpYyBncnViX2Vycl90CmRpZmYgLS1naXQgYS9pbmNs
dWRlL2dydWIvbG9hZGVyLmggYi9pbmNsdWRlL2dydWIvbG9hZGVyLmgKaW5kZXggMTg1ZDI5Ny4u
MzE5ZjNjNSAxMDA2NDQKLS0tIGEvaW5jbHVkZS9ncnViL2xvYWRlci5oCisrKyBiL2luY2x1ZGUv
Z3J1Yi9sb2FkZXIuaApAQCAtNDEsNCArNDEsMjYgQEAgdm9pZCBncnViX2xvYWRlcl91bnNldCAo
dm9pZCk7CiAgICBkZXBlbmRpbmcgb24gdGhlIHNldHRpbmcgYnkgZ3J1Yl9sb2FkZXJfc2V0LiAg
Ki8KIGdydWJfZXJyX3QgZ3J1Yl9sb2FkZXJfYm9vdCAodm9pZCk7CiAKKy8qIFRoZSBzcGFjZSBi
ZXR3ZWVuIG51bWJlcnMgaXMgaW50ZW50aW9uYWwgZm9yIHRoZSBzaW1wbGljaXR5IG9mIGFkZGlu
ZyBuZXcKKyAgIHZhbHVlcyBldmVuIGlmIGV4dGVybmFsIG1vZHVsZXMgdXNlIHRoZW0uICovCit0
eXBlZGVmIGVudW0geworICAvKiBBIHByZWJvb3QgaG9vayB3aGljaCBjYW4gdXNlIGV2ZXJ5dGhp
bmcgYW5kIHR1cm5zIG5vdGhpbmcgb2ZmLiAqLworICBHUlVCX0xPQURFUl9QUkVCT09UX0hPT0tf
UFJJT19OT1JNQUwgPSA0MDAsCisgIC8qIEEgcHJlYm9vdCBob29rIHdoaWNoIGNhbid0IHVzZSBk
aXNrcyBhbmQgbWF5IHN0b3AgZGlza3MuICovCisgIEdSVUJfTE9BREVSX1BSRUJPT1RfSE9PS19Q
UklPX0RJU0sgPSAzMDAsCisgIC8qIEEgcHJlYm9vdCBob29rIHdoaWNoIGNhbid0IHVzZSBkaXNr
cyBvciBjb25zb2xlIGFuZCBtYXkgc3RvcCBjb25zb2xlLiAqLworICBHUlVCX0xPQURFUl9QUkVC
T09UX0hPT0tfUFJJT19DT05TT0xFID0gMjAwLAorICAvKiBBIHByZWJvb3QgaG9vayB3aGljaCBj
YW4ndCB1c2UgZGlza3Mgb3IgY29uc29sZSwgY2FuJ3QgbW9kaWZ5IG1lbW9yeSBtYXAKKyAgICAg
YW5kIG1heSBzdG9wIG1lbW9yeSBzZXJ2aWNlcyBvciBmaW5hbGl6ZSBtZW1vcnkgbWFwLiAqLwor
ICBHUlVCX0xPQURFUl9QUkVCT09UX0hPT0tfUFJJT19NRU1PUlkgPSAxMDAsCit9IGdydWJfbG9h
ZGVyX3ByZWJvb3RfaG9va19wcmlvX3Q7CisKKy8qIFJlZ2lzdGVyIGEgcHJlYm9vdCBob29rLiAq
Lwordm9pZCAqZ3J1Yl9sb2FkZXJfcmVnaXN0ZXJfcHJlYm9vdF9ob29rIChncnViX2Vycl90ICgq
cHJlYm9vdF9mdW5jKSAoaW50IG5vcmV0KSwKKwkJCQkJIGdydWJfZXJyX3QgKCpwcmVib290X3Jl
c3RfZnVuYykgKHZvaWQpLAorCQkJCQkgZ3J1Yl9sb2FkZXJfcHJlYm9vdF9ob29rX3ByaW9fdCBw
cmlvKTsKKworLyogVW5yZWdpc3RlciBnaXZlbiBwcmVib290IGhvb2suICovCit2b2lkIGdydWJf
bG9hZGVyX3VucmVnaXN0ZXJfcHJlYm9vdF9ob29rICh2b2lkICpobmQpOworCiAjZW5kaWYgLyog
ISBHUlVCX0xPQURFUl9IRUFERVIgKi8K
--0015174bdc103136610468762f1a--


