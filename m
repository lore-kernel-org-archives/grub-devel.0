Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MUqXU-0001S6-0b
	for mharc-grub-devel@gnu.org; Sat, 25 Jul 2009 19:20:28 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MUqXS-0001S0-BN
	for grub-devel@gnu.org; Sat, 25 Jul 2009 19:20:26 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MUqXN-0001RZ-Q9
	for grub-devel@gnu.org; Sat, 25 Jul 2009 19:20:26 -0400
Received: from [199.232.76.173] (port=38199 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MUqXN-0001RW-Mq
	for grub-devel@gnu.org; Sat, 25 Jul 2009 19:20:21 -0400
Received: from mail-bw0-f217.google.com ([209.85.218.217]:44867)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MUqXN-0002yN-0j
	for grub-devel@gnu.org; Sat, 25 Jul 2009 19:20:21 -0400
Received: by bwz17 with SMTP id 17so1141910bwz.42
	for <grub-devel@gnu.org>; Sat, 25 Jul 2009 16:20:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=zJmKi7ZT112kxGBOkNU5S7JeIAQDz4oS7CWvhqjTzXU=;
	b=ag5uUEFvlzspkmSzjPb07wMdtUDrGhi1efn21qEwNdEVEQ58Z3NiH8XSD2vDo1ZIiO
	OzNL3wdJII82q2ZHZC101rLhcQoDAIQX22b/YhLvBKMDtIwZJgIWQY4suM0wblJt9GIy
	8u5tqCVsYTNJ5ZUlCs6Xo834somY1s1tdUloE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=OAWR+ZPaA0GeWVYuOzvlFXW9zO66d4msYTdNnAa0srgEEz25p6ndgQ/Jrl5HEdzJ9i
	+X7+lDCtXUiX46GZ5kima7ZPXsWlsK+IDgk539H7BERpFiUQ9KgZ4n2JbXEmmj4UFpzW
	kk3jCT/87KMGRHDY5OgNOHU+dLicGsIQfhwhI=
MIME-Version: 1.0
Received: by 10.204.52.136 with SMTP id i8mr1340796bkg.160.1248564019868; Sat, 
	25 Jul 2009 16:20:19 -0700 (PDT)
In-Reply-To: <d7ead6de0907251558ib6cce10x15111b9baac25a95@mail.gmail.com>
References: <1248454704.3510.67.camel@fz.local>
	<1248463471.3510.77.camel@fz.local> <20090725163636.GL12326@thorin>
	<d7ead6de0907250956j10e12acbl90c868c443bd6496@mail.gmail.com>
	<1248559576.11389.33.camel@mj>
	<d7ead6de0907251535v34e50f39w60149f89e3d1776b@mail.gmail.com>
	<d7ead6de0907251558ib6cce10x15111b9baac25a95@mail.gmail.com>
Date: Sun, 26 Jul 2009 01:20:19 +0200
Message-ID: <d7ead6de0907251620r485d4ecbj7e9208651a1ab7e1@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=001636c5bc0fe2361a046f8ff688
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] fix an infinite loop with a corrupted pc partition table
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
X-List-Received-Date: Sat, 25 Jul 2009 23:20:26 -0000

--001636c5bc0fe2361a046f8ff688
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

On Sun, Jul 26, 2009 at 12:58 AM, Vladimir 'phcoder'
Serbinenko<phcoder@gmail.com> wrote:
> On Sun, Jul 26, 2009 at 12:35 AM, Vladimir 'phcoder'
> Serbinenko<phcoder@gmail.com> wrote:
>>> Links backwards between extended partition entries are more likely to b=
e
>>> due to data corruption than due to buggy partitoning tools. =A0OK, if y=
ou
>>> want, let's support up to 10 backward links. =A0That's more than enough=
.
>> I remembered a compact algorithm for detecting loops of such kind I
>> will implement it and submit a patch and we'll see how really compact
>> it is
> Here it is. Strange that I haven't remembered this algorithm before.
> Can someone test this patch?
Small optimisation
>>
>> --
>> Regards
>> Vladimir 'phcoder' Serbinenko
>>
>> Personal git repository: http://repo.or.cz/w/grub2/phcoder.git
>>
>
>
>
> --
> Regards
> Vladimir 'phcoder' Serbinenko
>
> Personal git repository: http://repo.or.cz/w/grub2/phcoder.git
>



--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git

--001636c5bc0fe2361a046f8ff688
Content-Type: text/plain; charset=US-ASCII; name="loop.diff"
Content-Disposition: attachment; filename="loop.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fxkyrxzw1

ZGlmZiAtLWdpdCBhL0NoYW5nZUxvZyBiL0NoYW5nZUxvZwppbmRleCA3NTJiZGU4Li5lYWM4Yjhh
IDEwMDY0NAotLS0gYS9DaGFuZ2VMb2cKKysrIGIvQ2hhbmdlTG9nCkBAIC0xLDMgKzEsNyBAQAor
MjAwOS0wNy0yNSAgVmxhZGltaXIgU2VyYmluZW5rbyAgPHBoY29kZXJAZ21haWwuY29tPgorCisJ
KiBwYXJ0bWFwL3BjLmMgKHBjX3BhcnRpdGlvbl9tYXBfaXRlcmF0ZSk6IERldGVjdCBhbmQgYnJl
YWsgbG9vcHMuCisKIDIwMDktMDctMjUgIEZlbGl4IFppZWxja2UgIDxmemllbGNrZUB6LTUxLmRl
PgogCiAJKiBrZXJuL2ZpbGUuYyAoZ3J1Yl9maWxlX29wZW4pOiBSZXZlcnQgdG8gcHJldmlvdXMg
Y2hlY2sgd2l0aApkaWZmIC0tZ2l0IGEvcGFydG1hcC9wYy5jIGIvcGFydG1hcC9wYy5jCmluZGV4
IDZmNjhlY2YuLjE2NWQzYWMgMTAwNjQ0Ci0tLSBhL3BhcnRtYXAvcGMuYworKysgYi9wYXJ0bWFw
L3BjLmMKQEAgLTk3LDYgKzk3LDggQEAgcGNfcGFydGl0aW9uX21hcF9pdGVyYXRlIChncnViX2Rp
c2tfdCBkaXNrLAogICBzdHJ1Y3QgZ3J1Yl9wY19wYXJ0aXRpb25fbWJyIG1icjsKICAgc3RydWN0
IGdydWJfcGNfcGFydGl0aW9uX2Rpc2tfbGFiZWwgbGFiZWw7CiAgIHN0cnVjdCBncnViX2Rpc2sg
cmF3OworICBpbnQgbGFiZWxuID0gMDsKKyAgZ3J1Yl9kaXNrX2FkZHJfdCBsYXN0YWRkcjsKIAog
ICAvKiBFbmZvcmNlIHJhdyBkaXNrIGFjY2Vzcy4gICovCiAgIHJhdyA9ICpkaXNrOwpAQCAtMTE3
LDYgKzExOSwxOCBAQCBwY19wYXJ0aXRpb25fbWFwX2l0ZXJhdGUgKGdydWJfZGlza190IGRpc2ss
CiAgICAgICBpZiAoZ3J1Yl9kaXNrX3JlYWQgKCZyYXcsIHAub2Zmc2V0LCAwLCBzaXplb2YgKG1i
ciksICZtYnIpKQogCWdvdG8gZmluaXNoOwogCisgICAgICAvKiBUaGlzIGlzIG91ciBsb29wLWRl
dGVjdGlvbiBhbGdvcml0aG0uIEl0IHdvcmtzIHRoZSBmb2xsb3dpbmcgd2F5OgorCSBJdCBzYXZl
cyBsYXN0IHBvc2l0aW9uIHdoaWNoIHdhcyBhIHBvd2VyIG9mIHR3by4gVGhlbiBpdCBjb21wYXJl
cyB0aGUKKwkgc2F2ZWQgdmFsdWUgd2l0aCBhIGN1cnJlbnQgb25lLiBUaGlzIHdheSBpdCdzIGd1
YXJhbnRlZWQgdGhhdCB0aGUgbG9vcAorCSB3aWxsIGJlIGJyb2tlbiBieSBhdCBtb3N0IHRoaXJk
IHdhbGsuCisgICAgICAgKi8KKyAgICAgIGlmIChsYWJlbG4gJiYgbGFzdGFkZHIgPT0gcC5vZmZz
ZXQpCisJcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9QQVJUX1RBQkxFLCAibG9vcCBk
ZXRlY3RlZCIpOworCisgICAgICBsYWJlbG4rKzsKKyAgICAgIGlmICgobGFiZWxuICYgKGxhYmVs
biAtIDEpKSA9PSAwKQorCWxhc3RhZGRyID0gcC5vZmZzZXQ7CisKICAgICAgIC8qIENoZWNrIGlm
IGl0IGlzIHZhbGlkLiAgKi8KICAgICAgIGlmIChtYnIuc2lnbmF0dXJlICE9IGdydWJfY3B1X3Rv
X2xlMTYgKEdSVUJfUENfUEFSVElUSU9OX1NJR05BVFVSRSkpCiAJcmV0dXJuIGdydWJfZXJyb3Ig
KEdSVUJfRVJSX0JBRF9QQVJUX1RBQkxFLCAibm8gc2lnbmF0dXJlIik7Cg==
--001636c5bc0fe2361a046f8ff688--


