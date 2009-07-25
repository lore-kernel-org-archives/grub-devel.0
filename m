Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MUqCo-0005lB-Nf
	for mharc-grub-devel@gnu.org; Sat, 25 Jul 2009 18:59:06 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MUqCn-0005ky-JY
	for grub-devel@gnu.org; Sat, 25 Jul 2009 18:59:05 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MUqCj-0005kO-44
	for grub-devel@gnu.org; Sat, 25 Jul 2009 18:59:05 -0400
Received: from [199.232.76.173] (port=49037 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MUqCi-0005kJ-Un
	for grub-devel@gnu.org; Sat, 25 Jul 2009 18:59:00 -0400
Received: from mail-bw0-f217.google.com ([209.85.218.217]:35705)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MUqCi-00063P-3y
	for grub-devel@gnu.org; Sat, 25 Jul 2009 18:59:00 -0400
Received: by bwz17 with SMTP id 17so1136169bwz.42
	for <grub-devel@gnu.org>; Sat, 25 Jul 2009 15:58:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=kts5T0k7OjbKcZn+b9BCubtF1Znx+HP6gwJWEKPTMfA=;
	b=QdiMxXIrXuCCwXQQyMbmEdoBNQ81b0PpdXeZm0fkWJkRRd8ho40+zDzJZOwW8ypmIo
	guMFenGF9TR+dxBhqC6xRI7UW9+rXKtofJtEK1OX6cRBEmsKghd28OHAEZiH+koJRLSh
	ThFaNzX1AZajVyPLIuPx41wQ5syyeTfoiLphw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=mtaDbMImuW+YrPGIFo1s5ScBuoCAmpeZk+UcYBmV20vHFTXFnfc/PA7iCEXLKRYeIW
	B9WJPGoEJzeIqpgHlctlkg/3br8e9o3GEqovdharsbWQl/56iSz8pXG9RQ+0bTFyW7AA
	lGUkSNTN9rN67ghnK9lg7oawFFqoTMV1nvTyA=
MIME-Version: 1.0
Received: by 10.204.54.4 with SMTP id o4mr1315617bkg.208.1248562739201; Sat, 
	25 Jul 2009 15:58:59 -0700 (PDT)
In-Reply-To: <d7ead6de0907251535v34e50f39w60149f89e3d1776b@mail.gmail.com>
References: <1248454704.3510.67.camel@fz.local>
	<1248463471.3510.77.camel@fz.local> <20090725163636.GL12326@thorin>
	<d7ead6de0907250956j10e12acbl90c868c443bd6496@mail.gmail.com>
	<1248559576.11389.33.camel@mj>
	<d7ead6de0907251535v34e50f39w60149f89e3d1776b@mail.gmail.com>
Date: Sun, 26 Jul 2009 00:58:59 +0200
Message-ID: <d7ead6de0907251558ib6cce10x15111b9baac25a95@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=001636c5a9528cc6ad046f8faadc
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
X-List-Received-Date: Sat, 25 Jul 2009 22:59:05 -0000

--001636c5a9528cc6ad046f8faadc
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

On Sun, Jul 26, 2009 at 12:35 AM, Vladimir 'phcoder'
Serbinenko<phcoder@gmail.com> wrote:
>> Links backwards between extended partition entries are more likely to be
>> due to data corruption than due to buggy partitoning tools. =A0OK, if yo=
u
>> want, let's support up to 10 backward links. =A0That's more than enough.
> I remembered a compact algorithm for detecting loops of such kind I
> will implement it and submit a patch and we'll see how really compact
> it is
Here it is. Strange that I haven't remembered this algorithm before.
Can someone test this patch?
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

--001636c5a9528cc6ad046f8faadc
Content-Type: text/plain; charset=US-ASCII; name="loop.diff"
Content-Disposition: attachment; filename="loop.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fxkxz1we0

ZGlmZiAtLWdpdCBhL0NoYW5nZUxvZyBiL0NoYW5nZUxvZwppbmRleCA3NTJiZGU4Li5lYWM4Yjhh
IDEwMDY0NAotLS0gYS9DaGFuZ2VMb2cKKysrIGIvQ2hhbmdlTG9nCkBAIC0xLDMgKzEsNyBAQAor
MjAwOS0wNy0yNSAgVmxhZGltaXIgU2VyYmluZW5rbyAgPHBoY29kZXJAZ21haWwuY29tPgorCisJ
KiBwYXJ0bWFwL3BjLmMgKHBjX3BhcnRpdGlvbl9tYXBfaXRlcmF0ZSk6IERldGVjdCBhbmQgYnJl
YWsgbG9vcHMuCisKIDIwMDktMDctMjUgIEZlbGl4IFppZWxja2UgIDxmemllbGNrZUB6LTUxLmRl
PgogCiAJKiBrZXJuL2ZpbGUuYyAoZ3J1Yl9maWxlX29wZW4pOiBSZXZlcnQgdG8gcHJldmlvdXMg
Y2hlY2sgd2l0aApkaWZmIC0tZ2l0IGEvcGFydG1hcC9wYy5jIGIvcGFydG1hcC9wYy5jCmluZGV4
IDZmNjhlY2YuLmU2NGYxMTggMTAwNjQ0Ci0tLSBhL3BhcnRtYXAvcGMuYworKysgYi9wYXJ0bWFw
L3BjLmMKQEAgLTk3LDYgKzk3LDkgQEAgcGNfcGFydGl0aW9uX21hcF9pdGVyYXRlIChncnViX2Rp
c2tfdCBkaXNrLAogICBzdHJ1Y3QgZ3J1Yl9wY19wYXJ0aXRpb25fbWJyIG1icjsKICAgc3RydWN0
IGdydWJfcGNfcGFydGl0aW9uX2Rpc2tfbGFiZWwgbGFiZWw7CiAgIHN0cnVjdCBncnViX2Rpc2sg
cmF3OworICBpbnQgbGFiZWxuID0gMSwgbGFzdGxhYmVsbiA9IDE7CisgIC8qIEp1c3Qgbm90IHpl
cm8uIEl0IHdpbGwgYmUgb3ZlcndyaXR0ZW4gZHVyaW5nIGZpcnN0IGl0ZXJhdGlvbi4gKi8KKyAg
Z3J1Yl9kaXNrX2FkZHJfdCBsYXN0YWRkciA9IDB4MTsKIAogICAvKiBFbmZvcmNlIHJhdyBkaXNr
IGFjY2Vzcy4gICovCiAgIHJhdyA9ICpkaXNrOwpAQCAtMTE3LDYgKzEyMCwyMSBAQCBwY19wYXJ0
aXRpb25fbWFwX2l0ZXJhdGUgKGdydWJfZGlza190IGRpc2ssCiAgICAgICBpZiAoZ3J1Yl9kaXNr
X3JlYWQgKCZyYXcsIHAub2Zmc2V0LCAwLCBzaXplb2YgKG1iciksICZtYnIpKQogCWdvdG8gZmlu
aXNoOwogCisgICAgICAvKiBUaGlzIGlzIG91ciBsb29wLWRldGVjdGlvbiBhbGdvcml0aG0uIEl0
IHdvcmtzIHRoZSBmb2xsb3dpbmcgd2F5OgorCSBJdCBzYXZlcyBsYXN0IHBvc2l0aW9uIHdoaWNo
IHdhcyBhIHBvd2VyIG9mIHR3by4gVGhlbiBpdCBjb21wYXJlcyB0aGUKKwkgc2F2ZWQgdmFsdWUg
d2l0aCBhIGN1cnJlbnQgb25lLiBUaGlzIHdheSBpdCdzIGd1YXJhbnRlZWQgdGhhdCB0aGUgbG9v
cAorCSB3aWxsIGJlIGJyb2tlbiBieSBhdCBtb3N0IHRoaXJkIHdhbGsuCisgICAgICAgKi8KKyAg
ICAgIGlmIChsYXN0YWRkciA9PSBwLm9mZnNldCkKKwlyZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9F
UlJfQkFEX1BBUlRfVEFCTEUsICJsb29wIGRldGVjdGVkIik7CisKKyAgICAgIGxhYmVsbisrOwor
ICAgICAgaWYgKGxhYmVsbiA9PSAobGFzdGxhYmVsbiA8PCAxKSkKKwl7CisJICBsYXN0YWRkciA9
IHAub2Zmc2V0OworCSAgbGFzdGxhYmVsbiA8PD0gMTsKKwl9CisKICAgICAgIC8qIENoZWNrIGlm
IGl0IGlzIHZhbGlkLiAgKi8KICAgICAgIGlmIChtYnIuc2lnbmF0dXJlICE9IGdydWJfY3B1X3Rv
X2xlMTYgKEdSVUJfUENfUEFSVElUSU9OX1NJR05BVFVSRSkpCiAJcmV0dXJuIGdydWJfZXJyb3Ig
KEdSVUJfRVJSX0JBRF9QQVJUX1RBQkxFLCAibm8gc2lnbmF0dXJlIik7Cg==
--001636c5a9528cc6ad046f8faadc--


