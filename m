Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Jeyf0-0002Qq-Rd
	for mharc-grub-devel@gnu.org; Thu, 27 Mar 2008 16:25:18 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Jeyey-0002Po-EG
	for grub-devel@gnu.org; Thu, 27 Mar 2008 16:25:16 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Jeyew-0002Or-Qe
	for grub-devel@gnu.org; Thu, 27 Mar 2008 16:25:16 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Jeyew-0002Oo-Jv
	for grub-devel@gnu.org; Thu, 27 Mar 2008 16:25:14 -0400
Received: from ti-out-0910.google.com ([209.85.142.191])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1Jeyev-0003hj-S2
	for grub-devel@gnu.org; Thu, 27 Mar 2008 16:25:14 -0400
Received: by ti-out-0910.google.com with SMTP id a20so1706705tia.10
	for <grub-devel@gnu.org>; Thu, 27 Mar 2008 13:25:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:references;
	bh=3K99ZX3wKlLY281aKjsO2TY71n7ddzstfaY/q9CG7+M=;
	b=Tl/6o7VjdLMIhmlaynuqlWMlSmWgZKB3qoct0BVxR0yK60R88nFvPD0F8RYzQxoOyRWTZmz52pO+fZkRwM60VzXsbNGa5ZQOUMBaaCeDMGjalH0Sd2bzaLM0EK5OR/oG7sqVpv1nxG7ALP3+zpnm3dOyq/A4KmW/U36VYa7npSc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:references;
	b=gR34Bckl7V45aJt5PgBy3QrojDTV4nPFzlgUaBNEpkHBJVXDq2atWbD358GfUGH1Qkw/8JwIbEn89I3EwXA8mcT8VSHjCGx8LkWGhUVUGDnFTVfXrUawLe5zfuwFiq9KOn5RjlF3Q9GCfCGYC35Fmma74kEXtcgarL998Pep9Kc=
Received: by 10.110.10.11 with SMTP id 11mr1845252tij.3.1206649507036;
	Thu, 27 Mar 2008 13:25:07 -0700 (PDT)
Received: by 10.110.62.19 with HTTP; Thu, 27 Mar 2008 13:25:06 -0700 (PDT)
Message-ID: <ca0f59980803271325jdf471acq601a5f85bde46af9@mail.gmail.com>
Date: Fri, 28 Mar 2008 04:25:06 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <1206631822.2380.2.camel@dv>
MIME-Version: 1.0
Content-Type: multipart/mixed; 
	boundary="----=_Part_14768_3102465.1206649507017"
References: <20080326220948.xw0fmregqocog0s0@webmail.spamcop.net>
	<ca0f59980803270124j125b58baoa6dd70fd537d320@mail.gmail.com>
	<1206631822.2380.2.camel@dv>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Native CD test results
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
X-List-Received-Date: Thu, 27 Mar 2008 20:25:16 -0000

------=_Part_14768_3102465.1206649507017
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

On Thu, Mar 27, 2008 at 11:30 PM, Pavel Roskin <proski@gnu.org> wrote:
> On Thu, 2008-03-27 at 16:24 +0800, Bean wrote:
>  > On Thu, Mar 27, 2008 at 10:09 AM, Pavel Roskin <proski@gnu.org> wrote:
>  > >  It turned out that the splash image called isolinux/splash.jpg is
>  > >  actually a png file.  What's worse, GRUB won't use it because it's not
>  > >  8-bit:
>  > >
>  > >  $ identify splash.jpg
>  > >  splash.jpg PNG 640x480 640x480+0+0 DirectClass 16-bit 436.441kb
>  >
>  > It's quite easy to support 16-bit png, but i don't have one to test.
>  > would you please send the image to me ?
>
>  http://red-bean.com/proski/splash.png

Hi,

This patch add support for 16-bit png. Unfortuanate, grub itself
doesn't support 16-bit color, so I convert the image to 8 bit to
display.

-- 
Bean

------=_Part_14768_3102465.1206649507017
Content-Type: text/plain; name=png.diff
Content-Transfer-Encoding: base64
X-Attachment-Id: f_febrx00f0
Content-Disposition: attachment; filename=png.diff

ZGlmZiAtLWdpdCBhL3ZpZGVvL3JlYWRlcnMvcG5nLmMgYi92aWRlby9yZWFkZXJzL3BuZy5jCmlu
ZGV4IGZkOTdjYTQuLjYwOGZhNWUgMTAwNjQ0Ci0tLSBhL3ZpZGVvL3JlYWRlcnMvcG5nLmMKKysr
IGIvdmlkZW8vcmVhZGVycy9wbmcuYwpAQCAtODksNyArODksOCBAQCBzdHJ1Y3QgZ3J1Yl9wbmdf
ZGF0YQogCiAgIGdydWJfdWludDMyX3QgbmV4dF9vZmZzZXQ7CiAKLSAgaW50IGltYWdlX3dpZHRo
LCBpbWFnZV9oZWlnaHQsIGJwcCwgcmF3X2J5dGVzOworICBpbnQgaW1hZ2Vfd2lkdGgsIGltYWdl
X2hlaWdodCwgYnBwLCBpc18xNmJpdCwgcmF3X2J5dGVzOworICBncnViX3VpbnQ4X3QgKmltYWdl
X2RhdGE7CiAKICAgaW50IGluc2lkZV9pZGF0LCBpZGF0X3JlbWFpbjsKIApAQCAtMjExLDYgKzIx
Miw3IEBAIHN0YXRpYyBncnViX2Vycl90CiBncnViX3BuZ19kZWNvZGVfaW1hZ2VfaGVhZGVyIChz
dHJ1Y3QgZ3J1Yl9wbmdfZGF0YSAqZGF0YSkKIHsKICAgaW50IGNvbG9yX3R5cGU7CisgIGludCBj
b2xvcl9iaXRzOwogCiAgIGRhdGEtPmltYWdlX3dpZHRoID0gZ3J1Yl9wbmdfZ2V0X2R3b3JkIChk
YXRhKTsKICAgZGF0YS0+aW1hZ2VfaGVpZ2h0ID0gZ3J1Yl9wbmdfZ2V0X2R3b3JkIChkYXRhKTsK
QEAgLTIxOCw4ICsyMjAsMTEgQEAgZ3J1Yl9wbmdfZGVjb2RlX2ltYWdlX2hlYWRlciAoc3RydWN0
IGdydWJfcG5nX2RhdGEgKmRhdGEpCiAgIGlmICgoIWRhdGEtPmltYWdlX2hlaWdodCkgfHwgKCFk
YXRhLT5pbWFnZV93aWR0aCkpCiAgICAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9G
SUxFX1RZUEUsICJwbmc6IGludmFsaWQgaW1hZ2Ugc2l6ZSIpOwogCi0gIGlmIChncnViX3BuZ19n
ZXRfYnl0ZSAoZGF0YSkgIT0gOCkKLSAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFE
X0ZJTEVfVFlQRSwgInBuZzogYml0IGRlcHRoIG11c3QgYmUgOCIpOworICBjb2xvcl9iaXRzID0g
Z3J1Yl9wbmdfZ2V0X2J5dGUgKGRhdGEpOworICBpZiAoKGNvbG9yX2JpdHMgIT0gOCkgJiYgKGNv
bG9yX2JpdHMgIT0gMTYpKQorICAgIHJldHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9CQURfRklM
RV9UWVBFLAorICAgICAgICAgICAgICAgICAgICAgICAicG5nOiBiaXQgZGVwdGggbXVzdCBiZSA4
IG9yIDE2Iik7CisgIGRhdGEtPmlzXzE2Yml0ID0gKGNvbG9yX2JpdHMgPT0gMTYpOwogCiAgIGNv
bG9yX3R5cGUgPSBncnViX3BuZ19nZXRfYnl0ZSAoZGF0YSk7CiAgIGlmIChjb2xvcl90eXBlID09
IFBOR19DT0xPUl9UWVBFX1JHQikKQEAgLTI0Miw5ICsyNDcsMjUgQEAgZ3J1Yl9wbmdfZGVjb2Rl
X2ltYWdlX2hlYWRlciAoc3RydWN0IGdydWJfcG5nX2RhdGEgKmRhdGEpCiAgICAgcmV0dXJuIGdy
dWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9GSUxFX1RZUEUsCiAJCSAgICAgICAicG5nOiBjb2xvciB0
eXBlIG5vdCBzdXBwb3J0ZWQiKTsKIAorICBpZiAoZGF0YS0+aXNfMTZiaXQpCisgICAgeworICAg
ICAgZGF0YS0+YnBwIDw8PSAxOworCisgICAgICBkYXRhLT5pbWFnZV9kYXRhID0gZ3J1Yl9tYWxs
b2MgKGRhdGEtPmltYWdlX2hlaWdodCAqCisgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgIGRhdGEtPmltYWdlX3dpZHRoICogIGRhdGEtPmJwcCk7CisgICAgICBpZiAoZ3J1Yl9l
cnJubykKKyAgICAgICAgcmV0dXJuIGdydWJfZXJybm87CisKKyAgICAgIGRhdGEtPmN1cl9yZ2Ig
PSBkYXRhLT5pbWFnZV9kYXRhOworICAgIH0KKyAgZWxzZQorICAgIHsKKyAgICAgIGRhdGEtPmlt
YWdlX2RhdGEgPSAwOworICAgICAgZGF0YS0+Y3VyX3JnYiA9ICgqZGF0YS0+Yml0bWFwKS0+ZGF0
YTsKKyAgICB9CisKICAgZGF0YS0+cmF3X2J5dGVzID0gZGF0YS0+aW1hZ2VfaGVpZ2h0ICogKGRh
dGEtPmltYWdlX3dpZHRoICsgMSkgKiBkYXRhLT5icHA7CiAKLSAgZGF0YS0+Y3VyX3JnYiA9ICgq
ZGF0YS0+Yml0bWFwKS0+ZGF0YTsKICAgZGF0YS0+Y3VyX2NvbHVtZSA9IDA7CiAgIGRhdGEtPmZp
cnN0X2xpbmUgPSAxOwogCkBAIC03MDUsNiArNzI2LDIxIEBAIGdydWJfcG5nX2RlY29kZV9pbWFn
ZV9kYXRhIChzdHJ1Y3QgZ3J1Yl9wbmdfZGF0YSAqZGF0YSkKIHN0YXRpYyBjb25zdCBncnViX3Vp
bnQ4X3QgcG5nX21hZ2ljWzhdID0KICAgeyAweDg5LCAweDUwLCAweDRlLCAweDQ3LCAweGQsIDB4
YSwgMHgxYSwgMHgwYSB9OwogCitzdGF0aWMgdm9pZAorZ3J1Yl9wbmdfY29udmVydF9pbWFnZSAo
c3RydWN0IGdydWJfcG5nX2RhdGEgKmRhdGEpCit7CisgIGludCBpOworICBncnViX3VpbnQ4X3Qg
KmQxLCAqZDI7CisKKyAgZDEgPSAoKmRhdGEtPmJpdG1hcCktPmRhdGE7CisgIGQyID0gZGF0YS0+
aW1hZ2VfZGF0YSArIDE7CisKKyAgLyogT25seSBjb3B5IHRoZSB1cHBlciA4IGJpdC4gICovCisg
IGZvciAoaSA9IDA7IGkgPCAoZGF0YS0+aW1hZ2Vfd2lkdGggKiBkYXRhLT5pbWFnZV9oZWlnaHQg
KiBkYXRhLT5icHAgPj4gMSk7CisgICAgICAgaSsrLCBkMSsrLCBkMis9MikKKyAgICAqZDEgPSAq
ZDI7Cit9CisKIHN0YXRpYyBncnViX2Vycl90CiBncnViX3BuZ19kZWNvZGVfcG5nIChzdHJ1Y3Qg
Z3J1Yl9wbmdfZGF0YSAqZGF0YSkKIHsKQEAgLTc0MSw2ICs3NzcsOSBAQCBncnViX3BuZ19kZWNv
ZGVfcG5nIChzdHJ1Y3QgZ3J1Yl9wbmdfZGF0YSAqZGF0YSkKIAkgIGJyZWFrOwogCiAJY2FzZSBQ
TkdfQ0hVTktfSUVORDoKKyAgICAgICAgICBpZiAoZGF0YS0+aXNfMTZiaXQpCisgICAgICAgICAg
ICBncnViX3BuZ19jb252ZXJ0X2ltYWdlIChkYXRhKTsKKwogCSAgcmV0dXJuIGdydWJfZXJybm87
CiAKIAlkZWZhdWx0OgpAQCAtNzc4LDYgKzgxNyw3IEBAIGdydWJfdmlkZW9fcmVhZGVyX3BuZyAo
c3RydWN0IGdydWJfdmlkZW9fYml0bWFwICoqYml0bWFwLAogCiAgICAgICBncnViX3BuZ19kZWNv
ZGVfcG5nIChkYXRhKTsKIAorICAgICAgZ3J1Yl9mcmVlIChkYXRhLT5pbWFnZV9kYXRhKTsKICAg
ICAgIGdydWJfZnJlZSAoZGF0YSk7CiAgICAgfQogCg==
------=_Part_14768_3102465.1206649507017--


