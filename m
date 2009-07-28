Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MVuR7-0007wd-15
	for mharc-grub-devel@gnu.org; Tue, 28 Jul 2009 17:42:17 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MVuR5-0007uc-M9
	for grub-devel@gnu.org; Tue, 28 Jul 2009 17:42:15 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MVuR0-0007nt-JG
	for grub-devel@gnu.org; Tue, 28 Jul 2009 17:42:14 -0400
Received: from [199.232.76.173] (port=38789 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MVuR0-0007na-BR
	for grub-devel@gnu.org; Tue, 28 Jul 2009 17:42:10 -0400
Received: from mail-fx0-f217.google.com ([209.85.220.217]:51856)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MVuQz-0004ah-Hs
	for grub-devel@gnu.org; Tue, 28 Jul 2009 17:42:10 -0400
Received: by fxm17 with SMTP id 17so437630fxm.42
	for <grub-devel@gnu.org>; Tue, 28 Jul 2009 14:42:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=qKCZMrEedqNht3LeOTraW9UtToM45yoZ+ir3h0wOsi8=;
	b=wWVyvTZt5VnqgHW8KAkA9DhUoF3EtMi+D+KEDdjwTYPkmfKpeFm9GzMbGx0TW/dUVT
	A22y0LOwslkdc/JsLd74Tox+C9TusT6W1b/NNJMP9a3NIGvDUeV232VVeYtJTdf7UTXG
	WbVLCBfnI1TnBLOK+iHe6zdXmIGt/NvLUB8f4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=a95iXp4CpqOg8j93UH1MEaytj6s6wqL+8y0MwTUDtaR6s6eZPy6CaMS6txEHHIBytt
	mz2wxFnF8PIFu1fml3kgN2nmgOeEodDfaULtnd5oB6gfup7FBJEktudj7bDdJJTpjhEp
	A8lP6WwhHQB6/RipQlY3uNNhZk6xGb07QtnxU=
MIME-Version: 1.0
Received: by 10.204.60.133 with SMTP id p5mr4728463bkh.143.1248817327599; Tue, 
	28 Jul 2009 14:42:07 -0700 (PDT)
In-Reply-To: <20090728173329.GB32726@thorin>
References: <d7ead6de0907170941v377b4a95x283714d43fe6d885@mail.gmail.com>
	<20090718184255.GG8867@thorin>
	<d7ead6de0907181200i4f802544g75a061a6bfc9587e@mail.gmail.com>
	<20090718192211.GN8867@thorin>
	<d7ead6de0907181428t5a73e6c2w9317f29c864bf746@mail.gmail.com>
	<20090722172258.GD8706@thorin>
	<d7ead6de0907260654t6579cc18se4c4582ccd169041@mail.gmail.com>
	<20090728173329.GB32726@thorin>
Date: Tue, 28 Jul 2009 23:42:07 +0200
Message-ID: <d7ead6de0907281442m5ff49339t290735ccca24b39c@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=001636c5b541336fab046fcaf165
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Fix when installing on pationless but partionable medium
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
X-List-Received-Date: Tue, 28 Jul 2009 21:42:15 -0000

--001636c5b541336fab046fcaf165
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

On Tue, Jul 28, 2009 at 7:33 PM, Robert Millan<rmh@aybabtu.com> wrote:
> On Sun, Jul 26, 2009 at 03:54:41PM +0200, Vladimir 'phcoder' Serbinenko w=
rote:
>> + =A0 =A0 =A0for (i =3D 0; i < 4; i++)
>> + =A0 =A0 if (mbr.entries[i].flag & 0x7f)
>> + =A0 =A0 =A0 break;
>> +
>> + =A0 =A0 =A0if (i !=3D 4)
>> + =A0 =A0 return grub_error (GRUB_ERR_BAD_PART_TABLE, "bad boot flag");
>
> Why not just return directly?
>
Force of canned code written by DMA from memory to keyboard bypassing brain=
 ;)
> --
> Robert Millan
>
> =A0The DRM opt-in fallacy: "Your data belongs to us. We will decide when =
(and
> =A0how) you may access your data; but nobody's threatening your freedom: =
we
> =A0still allow you to remove your data and not access it at all."
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git

--001636c5b541336fab046fcaf165
Content-Type: text/plain; charset=US-ASCII; name="mbr.diff"
Content-Disposition: attachment; filename="mbr.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fxp5jws80

ZGlmZiAtLWdpdCBhL0NoYW5nZUxvZyBiL0NoYW5nZUxvZwppbmRleCAyM2MyODhlLi43NGI5MjQ3
IDEwMDY0NAotLS0gYS9DaGFuZ2VMb2cKKysrIGIvQ2hhbmdlTG9nCkBAIC0xLDUgKzEsMTAgQEAK
IDIwMDktMDctMjggIFZsYWRpbWlyIFNlcmJpbmVua28gIDxwaGNvZGVyQGdtYWlsLmNvbT4KIAor
CSogcGFydG1hcC9wYy5jIChwY19wYXJ0aXRpb25fbWFwX2l0ZXJhdGUpOiBDaGVjayB0aGF0IGJv
b3QgZmxhZ3MgYXJlCisJdmFsaWQuCisKKzIwMDktMDctMjggIFZsYWRpbWlyIFNlcmJpbmVua28g
IDxwaGNvZGVyQGdtYWlsLmNvbT4KKwogCSogbG9hZGVyL2kzODYvbXVsdGlib290X2hlbHBlci5T
IChncnViX211bHRpYm9vdF9iYWNrd2FyZF9yZWxvY2F0b3IpOgogCUNsZWFyIGRpcmVjdGlvbiBm
bGFnIGJlZm9yZSBqdW1waW5nIHRvIE9TLgogCShncnViX211bHRpYm9vdDJfcmVhbF9ib290KTog
TGlrZXdpc2UuCmRpZmYgLS1naXQgYS9wYXJ0bWFwL3BjLmMgYi9wYXJ0bWFwL3BjLmMKaW5kZXgg
NmY2OGVjZi4uNmEyZWZkMiAxMDA2NDQKLS0tIGEvcGFydG1hcC9wYy5jCisrKyBiL3BhcnRtYXAv
cGMuYwpAQCAtMTIxLDYgKzEyMSwxMCBAQCBwY19wYXJ0aXRpb25fbWFwX2l0ZXJhdGUgKGdydWJf
ZGlza190IGRpc2ssCiAgICAgICBpZiAobWJyLnNpZ25hdHVyZSAhPSBncnViX2NwdV90b19sZTE2
IChHUlVCX1BDX1BBUlRJVElPTl9TSUdOQVRVUkUpKQogCXJldHVybiBncnViX2Vycm9yIChHUlVC
X0VSUl9CQURfUEFSVF9UQUJMRSwgIm5vIHNpZ25hdHVyZSIpOwogCisgICAgICBmb3IgKGkgPSAw
OyBpIDwgNDsgaSsrKQorCWlmIChtYnIuZW50cmllc1tpXS5mbGFnICYgMHg3ZikKKwkgIHJldHVy
biBncnViX2Vycm9yIChHUlVCX0VSUl9CQURfUEFSVF9UQUJMRSwgImJhZCBib290IGZsYWciKTsK
KwogICAgICAgLyogQW5hbHl6ZSBET1MgcGFydGl0aW9ucy4gICovCiAgICAgICBmb3IgKHAuaW5k
ZXggPSAwOyBwLmluZGV4IDwgNDsgcC5pbmRleCsrKQogCXsK
--001636c5b541336fab046fcaf165--


