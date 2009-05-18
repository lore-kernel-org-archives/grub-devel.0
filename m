Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M67Ht-0001eL-GJ
	for mharc-grub-devel@gnu.org; Mon, 18 May 2009 14:10:09 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M67Hr-0001db-Qa
	for grub-devel@gnu.org; Mon, 18 May 2009 14:10:07 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M67Hn-0001cP-K1
	for grub-devel@gnu.org; Mon, 18 May 2009 14:10:07 -0400
Received: from [199.232.76.173] (port=47908 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M67Hn-0001cM-He
	for grub-devel@gnu.org; Mon, 18 May 2009 14:10:03 -0400
Received: from mail-bw0-f209.google.com ([209.85.218.209]:50688)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1M67Hn-0006wd-0C
	for grub-devel@gnu.org; Mon, 18 May 2009 14:10:03 -0400
Received: by bwz5 with SMTP id 5so3544911bwz.42
	for <grub-devel@gnu.org>; Mon, 18 May 2009 11:10:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=AYtanyK4mVj+Hx+QxB9iB3fhLGXzhQrvm9Q8v61yuAE=;
	b=Or5JoUpStr6dYTSFcENmMNSrjS9ztzmnmWWXW/pyanHDqstjx7L+DUw6r6qX7Z83en
	XT0X+6oNTXxs2Nvbe9ClVgT30ySI4c+5KG1KrZNch4lkV+JvrVPQXbY5AiBKsHMj73bK
	iM4ss+Qe1UMROddtMWmTX4/VnVzJzbs0PxQLI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=sG439CGeZCtiNLFToq0nRLrnjxFFDZ97J/qG54hPuCBf89Ekcup0MIptf4Yj8LR8gB
	cz1F+FbT02heCPmUBOwo53KrYOhLzcXl59WksAORDeX+DtlNq0ni6WdN1vDq6da0oeYI
	IiP/p6TVAtwvPpe6DuK9a4+2+mSK2LaFq2Zb8=
MIME-Version: 1.0
Received: by 10.204.103.203 with SMTP id l11mr7076394bko.71.1242669851249; 
	Mon, 18 May 2009 11:04:11 -0700 (PDT)
In-Reply-To: <d7ead6de0905181059m39d37f65kb6506a1336ba7437@mail.gmail.com>
References: <d7ead6de0905181059i52f33c0fs40c48fb08e13f23b@mail.gmail.com>
	<d7ead6de0905181059m39d37f65kb6506a1336ba7437@mail.gmail.com>
Date: Mon, 18 May 2009 20:04:11 +0200
Message-ID: <d7ead6de0905181104pca0dc43y656348070447d977@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=0016e6d7dff40e8b6f046a339f19
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] ata.mod under qemu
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
X-List-Received-Date: Mon, 18 May 2009 18:10:08 -0000

--0016e6d7dff40e8b6f046a339f19
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

On Mon, May 18, 2009 at 7:59 PM, Vladimir 'phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> On Mon, May 18, 2009 at 7:59 PM, Vladimir 'phcoder' Serbinenko
> <phcoder@gmail.com> wrote:
>> Hello. While experimenting with ata.mod on qemu I noticed it doesn't
>> see the CD when it wasn't already initialised by bios. Just putting
>> the status check after identify check solves the problem. However I'm
>> not familiar with ata so I would like someone to have a look at it
> Forgotten attachement
File was empty and mailer was rejecting it. I haven't forgotten it
actually. Anyway here you go
>>
>> --
>> Regards
>> Vladimir 'phcoder' Serbinenko
>>
>
>
>
> --
> Regards
> Vladimir 'phcoder' Serbinenko
>



-- 
Regards
Vladimir 'phcoder' Serbinenko

--0016e6d7dff40e8b6f046a339f19
Content-Type: text/x-diff; charset=US-ASCII; name="ata.diff"
Content-Disposition: attachment; filename="ata.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fuvhg4xl0

ZGlmZiAtLWdpdCBhL0NoYW5nZUxvZyBiL0NoYW5nZUxvZwppbmRleCBmNWJjMjhiLi40ZGVjMTRk
IDEwMDY0NAotLS0gYS9DaGFuZ2VMb2cKKysrIGIvQ2hhbmdlTG9nCkBAIC0xLDMgKzEsMTAgQEAK
KzIwMDktMDUtMTggIFZsYWRpbWlyIFNlcmJpbmVua28gIDxwaGNvZGVyQGdtYWlsLmNvbT4KKwor
CUZpeCBhIGZhbHNlIG5lZ2F0aXZlIGZvciBhdGEgZGlza3MKKworCSogZGlzay9hdGEuYyAoZ3J1
Yl9hdGFfZGV2aWNlX2luaXRpYWxpemUpOiBjaGVjayBmb3Igc3RhdHVzIGFmdGVyIAorCWlkZW50
aWZ5CisJCiAyMDA5LTA1LTE3ICBWbGFkaW1pciBTZXJiaW5lbmtvICA8cGhjb2RlckBnbWFpbC5j
b20+CiAKIAlOb3QgZmFpbCBpZiB1bmFibGUgdG8gcmV0cmlldmUgQy9IL1Mgb24gTEJBIGRpc2tz
CmRpZmYgLS1naXQgYS9kaXNrL2F0YS5jIGIvZGlzay9hdGEuYwppbmRleCBlYTQyZDU5Li4zMmEz
MTRiIDEwMDY0NAotLS0gYS9kaXNrL2F0YS5jCisrKyBiL2Rpc2svYXRhLmMKQEAgLTMzNCwxNiAr
MzM0LDYgQEAgZ3J1Yl9hdGFfZGV2aWNlX2luaXRpYWxpemUgKGludCBwb3J0LCBpbnQgZGV2aWNl
LCBpbnQgYWRkciwgaW50IGFkZHIyKQogICBncnViX2F0YV9yZWdzZXQgKGRldiwgR1JVQl9BVEFf
UkVHX0RJU0ssIGRldi0+ZGV2aWNlIDw8IDQpOwogICBncnViX2F0YV93YWl0ICgpOwogCi0gIC8q
IElmIHN0YXR1cyBpcyAweDAwLCBpdCBpcyBzYWZlIHRvIGFzc3VtZSB0aGF0IHRoZXJlCi0gICAg
IGlzIG5vIGRldmljZSAob3Igb25seSBhICFSRUFEWSkgZGV2aWNlIGNvbm5lY3RlZC4gICovCi0g
IGdydWJfaW50OF90IHN0cyA9IGdydWJfYXRhX3JlZ2dldCAoZGV2LCBHUlVCX0FUQV9SRUdfU1RB
VFVTKTsKLSAgZ3J1Yl9kcHJpbnRmICgiYXRhIiwgInN0YXR1cz0weCV4XG4iLCBzdHMpOwotICBp
ZiAoc3RzID09IDB4MDApCi0gICAgewotICAgICAgZ3J1Yl9mcmVlKGRldik7Ci0gICAgICByZXR1
cm4gMDsKLSAgICB9Ci0KICAgLyogVHJ5IHRvIGRldGVjdCBpZiB0aGUgcG9ydCBpcyBpbiB1c2Ug
Ynkgd3JpdGluZyB0byBpdCwKICAgICAgd2FpdGluZyBmb3IgYSB3aGlsZSBhbmQgcmVhZGluZyBp
dCBhZ2Fpbi4gIElmIHRoZSB2YWx1ZQogICAgICB3YXMgcHJlc2VydmVkLCB0aGVyZSBpcyBhIGRl
dmljZSBjb25uZWN0ZWQuCkBAIC0zNjUsNiArMzU1LDE3IEBAIGdydWJfYXRhX2RldmljZV9pbml0
aWFsaXplIChpbnQgcG9ydCwgaW50IGRldmljZSwgaW50IGFkZHIsIGludCBhZGRyMikKICAgaWYg
KGdydWJfYXRhX2lkZW50aWZ5IChkZXYpKQogICAgIHsKICAgICAgIGdydWJfZnJlZSAoZGV2KTsK
KyAgICAgIGdydWJfZXJybm8gPSBHUlVCX0VSUl9OT05FOworICAgICAgcmV0dXJuIDA7CisgICAg
fQorCisgIC8qIElmIHN0YXR1cyBpcyAweDAwLCBpdCBpcyBzYWZlIHRvIGFzc3VtZSB0aGF0IHRo
ZXJlCisgICAgIGlzIG5vIGRldmljZSAob3Igb25seSBhICFSRUFEWSkgZGV2aWNlIGNvbm5lY3Rl
ZC4gICovCisgIGdydWJfaW50OF90IHN0cyA9IGdydWJfYXRhX3JlZ2dldCAoZGV2LCBHUlVCX0FU
QV9SRUdfU1RBVFVTKTsKKyAgZ3J1Yl9kcHJpbnRmICgiYXRhIiwgInN0YXR1cz0weCV4XG4iLCBz
dHMpOworICBpZiAoc3RzID09IDB4MDApCisgICAgeworICAgICAgZ3J1Yl9mcmVlKGRldik7CiAg
ICAgICByZXR1cm4gMDsKICAgICB9CiAK
--0016e6d7dff40e8b6f046a339f19--


