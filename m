Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RvApd-0003wF-FH
	for mharc-grub-devel@gnu.org; Wed, 08 Feb 2012 11:57:21 -0500
Received: from eggs.gnu.org ([140.186.70.92]:51319)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1RvApX-0003vV-D4
	for grub-devel@gnu.org; Wed, 08 Feb 2012 11:57:20 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1RvApR-0001bZ-F8
	for grub-devel@gnu.org; Wed, 08 Feb 2012 11:57:15 -0500
Received: from mail-tul01m020-f169.google.com ([209.85.214.169]:53319)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1RvApR-0001bO-AP
	for grub-devel@gnu.org; Wed, 08 Feb 2012 11:57:09 -0500
Received: by obbta7 with SMTP id ta7so1323016obb.0
	for <grub-devel@gnu.org>; Wed, 08 Feb 2012 08:57:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc:content-type;
	bh=JAvh+l89wSfafVndCzTifutKeNjj+el3oJMP0kM+QLQ=;
	b=nuoqP7MI7YHNwZM4dfMlBsS97YwAhRjOi9whbhd4AD40XHvy6w1WBy/XVvIWuxR3EH
	qZI9LTSjck6wOp7kRn/RwV5D4PbGlIDqU2eDOd5Pctw6AXeQL74p54b9jw2nVZGw6VR+
	e0IpLS18XcqjEZRpyDCVy1c5/WtN9WfLlTnro=
Received: by 10.182.160.2 with SMTP id xg2mr26498125obb.33.1328720228201; Wed,
	08 Feb 2012 08:57:08 -0800 (PST)
MIME-Version: 1.0
Received: by 10.182.50.234 with HTTP; Wed, 8 Feb 2012 08:56:48 -0800 (PST)
In-Reply-To: <CAMPnHXxxUibg-7U7fh3X-zw_d7xsbSLv1Luec_HgroLqaPwwiA@mail.gmail.com>
References: <1328543585-23977-1-git-send-email-mjg@redhat.com>
	<1328543585-23977-3-git-send-email-mjg@redhat.com>
	<CAMPnHXxqNo=7awxGdXtGepPMsWqs-zXJ6eZkmRnC4ggDn9KimQ@mail.gmail.com>
	<CAMPnHXw4cOt60GQq3QkC9UfaQtFwRRqxpjo5aXG6UO8x2AvroQ@mail.gmail.com>
	<20120206163814.GB32368@srcf.ucam.org>
	<CAMPnHXztZ3zHTKPeskCefSObSsh+xB2yYzk9pS7a9he8H3ZtEg@mail.gmail.com>
	<CAMPnHXxxUibg-7U7fh3X-zw_d7xsbSLv1Luec_HgroLqaPwwiA@mail.gmail.com>
From: Keshav P R <the.ridikulus.rat@gmail.com>
Date: Wed, 8 Feb 2012 22:26:48 +0530
Message-ID: <CAMPnHXxb--xZJHTo3kkLz4q5zgBYTNzvB8_9R-E2Ne=w1dnHTQ@mail.gmail.com>
Subject: Re: [PATCH V2 3/3] Update Linux loader to follow the kernel's
	preferences
To: Matthew Garrett <mjg59@srcf.ucam.org>
Content-Type: multipart/mixed; boundary=f46d0447961d3533cd04b876c96b
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.214.169
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Wed, 08 Feb 2012 16:57:20 -0000

--f46d0447961d3533cd04b876c96b
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Mon, Feb 6, 2012 at 22:19, Keshav P R <the.ridikulus.rat@gmail.com> wrot=
e:
> On Mon, Feb 6, 2012 at 22:10, Keshav P R <the.ridikulus.rat@gmail.com> wr=
ote:
>> On Mon, Feb 6, 2012 at 22:08, Matthew Garrett <mjg59@srcf.ucam.org> wrot=
e:
>>> On Mon, Feb 06, 2012 at 10:00:30PM +0530, Keshav P R wrote:
>>>> loader/i386/pc/plan9_module-plan9.o `test -f 'loader/i386/pc/plan9.c'
>>>> || echo './'`loader/i386/pc/plan9.c
>>>> loader/i386/pc/plan9.c: In function 'grub_cmd_plan9':
>>>> loader/i386/pc/plan9.c:420:9: error: too few arguments to function
>>>> 'grub_relocator_alloc_chunk_addr'
>>>> ../include/grub/relocator.h:34:1: note: declared here
>>>> loader/i386/pc/plan9.c:451:9: error: too few arguments to function
>>>> 'grub_relocator_alloc_chunk_addr'
>>>> ../include/grub/relocator.h:34:1: note: declared here
>>>> make[3]: *** [loader/i386/pc/plan9_module-plan9.o] Error 1
>>>>
>>>>
>>>> with all the three V2 patches applied in order (didn't try V1). No
>>>> error in x86_64-efi compile.
>>>
>>> Sigh. Sorry, I missed that the plan9 loader had been added. Just add a =
0
>>> as an additional argument to grub_relocator_alloc_chunk_addr() in
>>> plan9.c.
>>>
>>
>> Any other files that require this change?
>>
>
> After applying the patch, "git grep -n
> grub_relocator_alloc_chunk_addr" shows, among them the to-be-changed
> files (I think)
>
> grub-core/loader/i386/coreboot/chainloader.c:71: =C2=A0err =3D
> grub_relocator_alloc_chunk_addr (relocator, &ch,
> grub-core/loader/i386/pc/chainloader.c:168: =C2=A0 =C2=A0err =3D
> grub_relocator_alloc_chunk_addr (rel, &ch, 0x7C00,
> grub-core/loader/i386/pc/chainloader.c:173: =C2=A0 =C2=A0err =3D
> grub_relocator_alloc_chunk_addr (rel, &ch,
> grub-core/loader/i386/pc/plan9.c:419: =C2=A0 =C2=A0err =3D
> grub_relocator_alloc_chunk_addr (rel, &ch, GRUB_PLAN9_CONFIG_ADDR,
> grub-core/loader/i386/pc/plan9.c:450: =C2=A0 =C2=A0err =3D
> grub_relocator_alloc_chunk_addr (rel, &ch, GRUB_PLAN9_TARGET,
> grub-core/loader/i386/pc/pxechainloader.c:133: =C2=A0 =C2=A0err =3D
> grub_relocator_alloc_chunk_addr (rel, &ch, 0x7c00, imagesize);
>
>
>>> --
>>> Matthew Garrett | mjg59@srcf.ucam.org

Patch attached that fixes the remaining files (atleast i386-pc build succee=
ds)

- Keshav

--f46d0447961d3533cd04b876c96b
Content-Type: text/x-patch; charset=US-ASCII; name="mjg_missing_arg_fixes.patch"
Content-Disposition: attachment; filename="mjg_missing_arg_fixes.patch"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_gyelq6dw0

ZGlmZiAtLWdpdCBhL2dydWItY29yZS9sb2FkZXIvaTM4Ni9jb3JlYm9vdC9jaGFpbmxvYWRlci5j
IGIvZ3J1Yi1jb3JlL2xvYWRlci9pMzg2L2NvcmVib290L2NoYWlubG9hZGVyLmMKaW5kZXggM2Y4
NWFhMy4uMmJmMGM2YSAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2xvYWRlci9pMzg2L2NvcmVib290
L2NoYWlubG9hZGVyLmMKKysrIGIvZ3J1Yi1jb3JlL2xvYWRlci9pMzg2L2NvcmVib290L2NoYWlu
bG9hZGVyLmMKQEAgLTY5LDcgKzY5LDcgQEAgZ3J1Yl9jaGFpbl9lbGYzMl9ob29rIChFbGYzMl9Q
aGRyICogcGhkciwgZ3J1Yl9hZGRyX3QgKiBhZGRyLCBpbnQgKmRvX2xvYWQpCiAKICAgKmRvX2xv
YWQgPSAxOwogICBlcnIgPSBncnViX3JlbG9jYXRvcl9hbGxvY19jaHVua19hZGRyIChyZWxvY2F0
b3IsICZjaCwKLQkJCQkJIHBoZHItPnBfcGFkZHIsIHBoZHItPnBfbWVtc3opOworCQkJCQkgcGhk
ci0+cF9wYWRkciwgcGhkci0+cF9tZW1zeiwgMCk7CiAgIGlmIChlcnIpCiAgICAgcmV0dXJuIGVy
cjsKIApkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xvYWRlci9pMzg2L3BjL2NoYWlubG9hZGVyLmMg
Yi9ncnViLWNvcmUvbG9hZGVyL2kzODYvcGMvY2hhaW5sb2FkZXIuYwppbmRleCAzMGIxZThiLi45
ZGEwMTI4IDEwMDY0NAotLS0gYS9ncnViLWNvcmUvbG9hZGVyL2kzODYvcGMvY2hhaW5sb2FkZXIu
YworKysgYi9ncnViLWNvcmUvbG9hZGVyL2kzODYvcGMvY2hhaW5sb2FkZXIuYwpAQCAtMTY2LDEz
ICsxNjYsMTMgQEAgZ3J1Yl9jaGFpbmxvYWRlcl9jbWQgKGNvbnN0IGNoYXIgKmZpbGVuYW1lLCBn
cnViX2NoYWlubG9hZGVyX2ZsYWdzX3QgZmxhZ3MpCiAgICAgZ3J1Yl9lcnJfdCBlcnI7CiAKICAg
ICBlcnIgPSBncnViX3JlbG9jYXRvcl9hbGxvY19jaHVua19hZGRyIChyZWwsICZjaCwgMHg3QzAw
LAotCQkJCQkgICBHUlVCX0RJU0tfU0VDVE9SX1NJWkUpOworCQkJCQkgICBHUlVCX0RJU0tfU0VD
VE9SX1NJWkUsIDApOwogICAgIGlmIChlcnIpCiAgICAgICBnb3RvIGZhaWw7CiAgICAgYnMgPSBn
ZXRfdmlydHVhbF9jdXJyZW50X2FkZHJlc3MgKGNoKTsKICAgICBlcnIgPSBncnViX3JlbG9jYXRv
cl9hbGxvY19jaHVua19hZGRyIChyZWwsICZjaCwKIAkJCQkJICAgR1JVQl9NRU1PUllfTUFDSElO
RV9QQVJUX1RBQkxFX0FERFIsCi0JCQkJCSAgIDY0KTsKKwkJCQkJICAgNjQsIDApOwogICAgIGlm
IChlcnIpCiAgICAgICBnb3RvIGZhaWw7CiAgICAgcHRhYmxlID0gZ2V0X3ZpcnR1YWxfY3VycmVu
dF9hZGRyZXNzIChjaCk7CmRpZmYgLS1naXQgYS9ncnViLWNvcmUvbG9hZGVyL2kzODYvcGMvcGxh
bjkuYyBiL2dydWItY29yZS9sb2FkZXIvaTM4Ni9wYy9wbGFuOS5jCmluZGV4IDE2OWY4M2EuLjdk
ZThjNTQgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9sb2FkZXIvaTM4Ni9wYy9wbGFuOS5jCisrKyBi
L2dydWItY29yZS9sb2FkZXIvaTM4Ni9wYy9wbGFuOS5jCkBAIC00MTcsNyArNDE3LDcgQEAgZ3J1
Yl9jbWRfcGxhbjkgKGdydWJfZXh0Y21kX2NvbnRleHRfdCBjdHh0LCBpbnQgYXJnYywgY2hhciAq
YXJndltdKQogICAgIGdydWJfcmVsb2NhdG9yX2NodW5rX3QgY2g7CiAgICAgZ3J1Yl9lcnJfdCBl
cnI7CiAgICAgZXJyID0gZ3J1Yl9yZWxvY2F0b3JfYWxsb2NfY2h1bmtfYWRkciAocmVsLCAmY2gs
IEdSVUJfUExBTjlfQ09ORklHX0FERFIsCi0JCQkJCSAgIGNvbmZpZ3NpemUpOworCQkJCQkgICBj
b25maWdzaXplLCAwKTsKICAgICBpZiAoZXJyKQogICAgICAgZ290byBmYWlsOwogICAgIGNvbmZp
ZyA9IGdldF92aXJ0dWFsX2N1cnJlbnRfYWRkcmVzcyAoY2gpOwpAQCAtNDQ4LDcgKzQ0OCw3IEBA
IGdydWJfY21kX3BsYW45IChncnViX2V4dGNtZF9jb250ZXh0X3QgY3R4dCwgaW50IGFyZ2MsIGNo
YXIgKmFyZ3ZbXSkKICAgICBncnViX2Vycl90IGVycjsKIAogICAgIGVyciA9IGdydWJfcmVsb2Nh
dG9yX2FsbG9jX2NodW5rX2FkZHIgKHJlbCwgJmNoLCBHUlVCX1BMQU45X1RBUkdFVCwKLQkJCQkJ
ICAgbWVtc2l6ZSk7CisJCQkJCSAgIG1lbXNpemUsIDApOwogICAgIGlmIChlcnIpCiAgICAgICBn
b3RvIGZhaWw7CiAgICAgbWVtID0gZ2V0X3ZpcnR1YWxfY3VycmVudF9hZGRyZXNzIChjaCk7CmRp
ZmYgLS1naXQgYS9ncnViLWNvcmUvbG9hZGVyL2kzODYvcGMvcHhlY2hhaW5sb2FkZXIuYyBiL2dy
dWItY29yZS9sb2FkZXIvaTM4Ni9wYy9weGVjaGFpbmxvYWRlci5jCmluZGV4IDMwYTRjMjQuLmUw
ZDhlN2MgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9sb2FkZXIvaTM4Ni9wYy9weGVjaGFpbmxvYWRl
ci5jCisrKyBiL2dydWItY29yZS9sb2FkZXIvaTM4Ni9wYy9weGVjaGFpbmxvYWRlci5jCkBAIC0x
MzAsNyArMTMwLDcgQEAgZ3J1Yl9jbWRfcHhlY2hhaW4gKGdydWJfY29tbWFuZF90IGNtZCBfX2F0
dHJpYnV0ZV9fICgodW51c2VkKSksCiAgIGltYWdlc2l6ZSA9IGdydWJfZmlsZV9zaXplIChmaWxl
KTsKICAgewogICAgIGdydWJfcmVsb2NhdG9yX2NodW5rX3QgY2g7Ci0gICAgZXJyID0gZ3J1Yl9y
ZWxvY2F0b3JfYWxsb2NfY2h1bmtfYWRkciAocmVsLCAmY2gsIDB4N2MwMCwgaW1hZ2VzaXplKTsK
KyAgICBlcnIgPSBncnViX3JlbG9jYXRvcl9hbGxvY19jaHVua19hZGRyIChyZWwsICZjaCwgMHg3
YzAwLCBpbWFnZXNpemUsIDApOwogICAgIGlmIChlcnIpCiAgICAgICBnb3RvIGZhaWw7CiAgICAg
aW1hZ2UgPSBnZXRfdmlydHVhbF9jdXJyZW50X2FkZHJlc3MgKGNoKTsK
--f46d0447961d3533cd04b876c96b--

