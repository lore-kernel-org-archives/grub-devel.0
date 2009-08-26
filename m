Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mg6YC-0006PW-FZ
	for mharc-grub-devel@gnu.org; Tue, 25 Aug 2009 20:39:44 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mg6YA-0006NU-4d
	for grub-devel@gnu.org; Tue, 25 Aug 2009 20:39:42 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mg6Y5-0006Gv-U8
	for grub-devel@gnu.org; Tue, 25 Aug 2009 20:39:41 -0400
Received: from [199.232.76.173] (port=59199 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mg6Y5-0006Gj-Nf
	for grub-devel@gnu.org; Tue, 25 Aug 2009 20:39:37 -0400
Received: from mail-fx0-f226.google.com ([209.85.220.226]:33506)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1Mg6Y5-0000tz-8L
	for grub-devel@gnu.org; Tue, 25 Aug 2009 20:39:37 -0400
Received: by fxm26 with SMTP id 26so3273375fxm.42
	for <grub-devel@gnu.org>; Tue, 25 Aug 2009 17:39:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=NSp3uAAFlt9yXNoiltH2F6U//hQf56TfwYUUtYnXKzg=;
	b=rqDd53B30ge9OzIhVrfsNEC0b2nx3p+igGL9LtLFNIvM/fPlehiuthMwhQpPmv1hog
	BsYu5xj5E+xe1euVVjT4acP/liILx/fLnrbOT4yRrJCST5cqZessdyhyowdzCn1tFzIT
	vm9Oh+aLbklwYYncLAJobIwS0Xd21iCLslCO0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=Owzf1+I5kPh9wzsJCbKTf2SF3mizNw19cnK7hR3jI3ixtorwW6fyuIWbVXL77t9QaF
	X5JkoGLqG/76Tfy8vgl1R1zCGt7tez57T/xKGL+JsDp4jG0bSBicPO9Ft3nJIUs2dCdr
	I2oH73fqtk17B0wn32LxhT/s3QRSfWYRIY+/4=
MIME-Version: 1.0
Received: by 10.204.155.69 with SMTP id r5mr3023225bkw.136.1251247175816; Tue, 
	25 Aug 2009 17:39:35 -0700 (PDT)
In-Reply-To: <20090826003427.GD25183@thorin>
References: <d7ead6de0908251337x11bd5d3s32ef4fd8d1b5e120@mail.gmail.com>
	<20090826003427.GD25183@thorin>
Date: Wed, 26 Aug 2009 02:39:35 +0200
Message-ID: <d7ead6de0908251739o5ef85d7bk75d5175669e44e77@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=0015175cfd1870d558047200af28
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Let user specify OpenBSD root device.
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
X-List-Received-Date: Wed, 26 Aug 2009 00:39:42 -0000

--0015175cfd1870d558047200af28
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

On Wed, Aug 26, 2009 at 2:34 AM, Robert Millan<rmh@aybabtu.com> wrote:
> On Tue, Aug 25, 2009 at 10:37:33PM +0200, Vladimir 'phcoder' Serbinenko w=
rote:
>> + =A0if (cmd->state[OPENBSD_ROOT_ARG].set)
>> + =A0 =A0{
>> + =A0 =A0 =A0const char *arg =3D cmd->state[OPENBSD_ROOT_ARG].arg;
>> + =A0 =A0 =A0int unit, part;
>> + =A0 =A0 =A0if (*(arg++) !=3D 'w' || *(arg++) !=3D 'd')
>> + =A0 =A0 return grub_error (GRUB_ERR_BAD_ARGUMENT,
>> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0"Only device specificat=
ions of form "
>> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0"wd<number><lowercase l=
etter> are supported.");
>> +
>> + =A0 =A0 =A0unit =3D grub_strtoul (arg, (char **) &arg, 10);
>> + =A0 =A0 =A0if (! (arg && *arg >=3D 'a' && *arg <=3D 'z'))
>> + =A0 =A0 return grub_error (GRUB_ERR_BAD_ARGUMENT,
>> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0"Only device specificat=
ions of form "
>> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0"wd<number><letter> are=
 supported.");
>
> Looks like the first error string could be used for both cases, saving
> a few bytes.
>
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

--0015175cfd1870d558047200af28
Content-Type: text/plain; charset=US-ASCII; name="openbsdroot.diff"
Content-Disposition: attachment; filename="openbsdroot.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fytc8o2k0

ZGlmZiAtLWdpdCBhL0NoYW5nZUxvZyBiL0NoYW5nZUxvZwppbmRleCA1NGIzZTQ4Li45YWJhMDYy
IDEwMDY0NAotLS0gYS9DaGFuZ2VMb2cKKysrIGIvQ2hhbmdlTG9nCkBAIC0xLDUgKzEsMTUgQEAK
IDIwMDktMDgtMjUgIFZsYWRpbWlyIFNlcmJpbmVua28gIDxwaGNvZGVyQGdtYWlsLmNvbT4KIAor
CUxldCB1c2VyIHNwZWNpZnkgT3BlbkJTRCByb290IGRldmljZS4KKworCSogbG9hZGVyL2kzODYv
YnNkLmMgKG9wZW5ic2Rfcm9vdCk6IE5ldyB2YXJpYWJsZS4KKwkob3BlbmJzZF9vcHRzKTogTmV3
IG9wdGlvbiAncm9vdCcuCisJKE9QRU5CU0RfUk9PVF9BUkcpOiBOZXcgbWFjcm8uCisJKGdydWJf
b3BlbmJzZF9ib290KTogVXNlICdvcGVuYnNkX3Jvb3QnLgorCShncnViX2NtZF9vcGVuYnNkKTog
RmlsbCAnb3BlbmJzZF9yb290Jy4KKworMjAwOS0wOC0yNSAgVmxhZGltaXIgU2VyYmluZW5rbyAg
PHBoY29kZXJAZ21haWwuY29tPgorCiAJTmV0QlNEIG1lbW9yeSBtYXAgc3VwcG9ydC4KIAogCSog
aW5jbHVkZS9ncnViL2kzODYvYnNkLmggKE5FVEJTRF9CVElORk9fTUVNTUFQKTogTmV3IGRlZmlu
aXRpb24uCmRpZmYgLS1naXQgYS9sb2FkZXIvaTM4Ni9ic2QuYyBiL2xvYWRlci9pMzg2L2JzZC5j
CmluZGV4IDFhY2NmYjYuLjFhZmFjOWUgMTAwNjQ0Ci0tLSBhL2xvYWRlci9pMzg2L2JzZC5jCisr
KyBiL2xvYWRlci9pMzg2L2JzZC5jCkBAIC01Nyw2ICs1Nyw3IEBAIHN0YXRpYyBjaGFyICptb2Rf
YnVmOwogc3RhdGljIGdydWJfdWludDMyX3QgbW9kX2J1Zl9sZW4sIG1vZF9idWZfbWF4LCBrZXJu
X2VuZF9tZG9mczsKIHN0YXRpYyBpbnQgaXNfZWxmX2tlcm5lbCwgaXNfNjRiaXQ7CiBzdGF0aWMg
Y2hhciAqbmV0YnNkX3Jvb3QgPSBOVUxMOworc3RhdGljIGdydWJfdWludDMyX3Qgb3BlbmJzZF9y
b290OwogCiBzdGF0aWMgY29uc3Qgc3RydWN0IGdydWJfYXJnX29wdGlvbiBmcmVlYnNkX29wdHNb
XSA9CiAgIHsKQEAgLTkzLDYgKzk0LDcgQEAgc3RhdGljIGNvbnN0IHN0cnVjdCBncnViX2FyZ19v
cHRpb24gb3BlbmJzZF9vcHRzW10gPQogICAgIHsiY29uZmlnIiwgJ2MnLCAwLCAiQ2hhbmdlIGNv
bmZpZ3VyZWQgZGV2aWNlcy4iLCAwLCAwfSwKICAgICB7InNpbmdsZSIsICdzJywgMCwgIkJvb3Qg
aW50byBzaW5nbGUgbW9kZS4iLCAwLCAwfSwKICAgICB7ImtkYiIsICdkJywgMCwgIkVudGVyIGlu
IEtEQiBvbiBib290LiIsIDAsIDB9LAorICAgIHsicm9vdCIsICdyJywgMCwgIlNldCByb290IGRl
dmljZS4iLCAid2RYWSIsIEFSR19UWVBFX1NUUklOR30sCiAgICAgezAsIDAsIDAsIDAsIDAsIDB9
CiAgIH07CiAKQEAgLTEwMiw2ICsxMDQsOCBAQCBzdGF0aWMgY29uc3QgZ3J1Yl91aW50MzJfdCBv
cGVuYnNkX2ZsYWdzW10gPQogICBPUEVOQlNEX1JCX1NJTkdMRSwgT1BFTkJTRF9SQl9LREIsIDAK
IH07CiAKKyNkZWZpbmUgT1BFTkJTRF9ST09UX0FSRyAoQVJSQVlfU0laRSAob3BlbmJzZF9mbGFn
cykgLSAxKQorCiBzdGF0aWMgY29uc3Qgc3RydWN0IGdydWJfYXJnX29wdGlvbiBuZXRic2Rfb3B0
c1tdID0KICAgewogICAgIHsibm8tc21wIiwgJzEnLCAwLCAiRGlzYWJsZSBTTVAuIiwgMCwgMH0s
CkBAIC01NjQsNyArNTY4LDYgQEAgZ3J1Yl9vcGVuYnNkX2Jvb3QgKHZvaWQpCiAgIGNoYXIgKmJ1
ZiA9IChjaGFyICopIEdSVUJfQlNEX1RFTVBfQlVGRkVSOwogICBzdHJ1Y3QgZ3J1Yl9vcGVuYnNk
X2Jpb3NfbW1hcCAqcG07CiAgIHN0cnVjdCBncnViX29wZW5ic2RfYm9vdGFyZ3MgKnBhOwotICBn
cnViX3VpbnQzMl90IGJvb3RkZXYsIGJpb3NkZXYsIHVuaXQsIHNsaWNlLCBwYXJ0OwogCiAgIGF1
dG8gaW50IE5FU1RFRF9GVU5DX0FUVFIgaG9vayAoZ3J1Yl91aW50NjRfdCwgZ3J1Yl91aW50NjRf
dCwgZ3J1Yl91aW50MzJfdCk7CiAgIGludCBORVNURURfRlVOQ19BVFRSIGhvb2sgKGdydWJfdWlu
dDY0X3QgYWRkciwgZ3J1Yl91aW50NjRfdCBzaXplLCBncnViX3VpbnQzMl90IHR5cGUpCkBAIC02
MTMsMTEgKzYxNiw3IEBAIGdydWJfb3BlbmJzZF9ib290ICh2b2lkKQogICBwYS0+YmFfdHlwZSA9
IE9QRU5CU0RfQk9PVEFSR19FTkQ7CiAgIHBhKys7CiAKLSAgZ3J1Yl9ic2RfZ2V0X2RldmljZSAo
JmJpb3NkZXYsICZ1bml0LCAmc2xpY2UsICZwYXJ0KTsKLSAgYm9vdGRldiA9IChPUEVOQlNEX0Jf
REVWTUFHSUMgKyAodW5pdCA8PCBPUEVOQlNEX0JfVU5JVFNISUZUKSArCi0JICAgICAocGFydCA8
PCBPUEVOQlNEX0JfUEFSVFNISUZUKSk7Ci0KLSAgZ3J1Yl91bml4X3JlYWxfYm9vdCAoZW50cnks
IGJvb3RmbGFncywgYm9vdGRldiwgT1BFTkJTRF9CT09UQVJHX0FQSVZFUiwKKyAgZ3J1Yl91bml4
X3JlYWxfYm9vdCAoZW50cnksIGJvb3RmbGFncywgb3BlbmJzZF9yb290LCBPUEVOQlNEX0JPT1RB
UkdfQVBJVkVSLAogCQkgICAgICAgMCwgKGdydWJfdWludDMyX3QpIChncnViX21tYXBfZ2V0X3Vw
cGVyICgpID4+IDEwKSwKIAkJICAgICAgIChncnViX3VpbnQzMl90KSAoZ3J1Yl9tbWFwX2dldF9s
b3dlciAoKSA+PiAxMCksCiAJCSAgICAgICAoY2hhciAqKSBwYSAtIGJ1ZiwgYnVmKTsKQEAgLTEw
MTEsMTEgKzEwMTAsMzkgQEAgZ3J1Yl9jbWRfZnJlZWJzZCAoZ3J1Yl9leHRjbWRfdCBjbWQsIGlu
dCBhcmdjLCBjaGFyICphcmd2W10pCiBzdGF0aWMgZ3J1Yl9lcnJfdAogZ3J1Yl9jbWRfb3BlbmJz
ZCAoZ3J1Yl9leHRjbWRfdCBjbWQsIGludCBhcmdjLCBjaGFyICphcmd2W10pCiB7CisgIGdydWJf
dWludDMyX3QgYm9vdGRldjsKKwogICBrZXJuZWxfdHlwZSA9IEtFUk5FTF9UWVBFX09QRU5CU0Q7
CiAgIGJvb3RmbGFncyA9IGdydWJfYnNkX3BhcnNlX2ZsYWdzIChjbWQtPnN0YXRlLCBvcGVuYnNk
X2ZsYWdzKTsKIAorICBpZiAoY21kLT5zdGF0ZVtPUEVOQlNEX1JPT1RfQVJHXS5zZXQpCisgICAg
eworICAgICAgY29uc3QgY2hhciAqYXJnID0gY21kLT5zdGF0ZVtPUEVOQlNEX1JPT1RfQVJHXS5h
cmc7CisgICAgICBpbnQgdW5pdCwgcGFydDsKKyAgICAgIGlmICgqKGFyZysrKSAhPSAndycgfHwg
KihhcmcrKykgIT0gJ2QnKQorCXJldHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9CQURfQVJHVU1F
TlQsCisJCQkgICAiT25seSBkZXZpY2Ugc3BlY2lmaWNhdGlvbnMgb2YgZm9ybSAiCisJCQkgICAi
d2Q8bnVtYmVyPjxsb3dlcmNhc2UgbGV0dGVyPiBhcmUgc3VwcG9ydGVkLiIpOworCisgICAgICB1
bml0ID0gZ3J1Yl9zdHJ0b3VsIChhcmcsIChjaGFyICoqKSAmYXJnLCAxMCk7CisgICAgICBpZiAo
ISAoYXJnICYmICphcmcgPj0gJ2EnICYmICphcmcgPD0gJ3onKSkKKwlyZXR1cm4gZ3J1Yl9lcnJv
ciAoR1JVQl9FUlJfQkFEX0FSR1VNRU5ULAorCQkJICAgIk9ubHkgZGV2aWNlIHNwZWNpZmljYXRp
b25zIG9mIGZvcm0gIgorCQkJICAgIndkPG51bWJlcj48bG93ZXJjYXNlIGxldHRlcj4gYXJlIHN1
cHBvcnRlZC4iKTsKKworICAgICAgcGFydCA9ICphcmcgLSAnYSc7CisKKyAgICAgIGJvb3RkZXYg
PSAoT1BFTkJTRF9CX0RFVk1BR0lDICsgKHVuaXQgPDwgT1BFTkJTRF9CX1VOSVRTSElGVCkgKwor
CQkgKHBhcnQgPDwgT1BFTkJTRF9CX1BBUlRTSElGVCkpOworICAgIH0KKyAgZWxzZQorICAgIGJv
b3RkZXYgPSAwOworCiAgIGlmIChncnViX2JzZF9sb2FkIChhcmdjLCBhcmd2KSA9PSBHUlVCX0VS
Ul9OT05FKQotICAgIGdydWJfbG9hZGVyX3NldCAoZ3J1Yl9vcGVuYnNkX2Jvb3QsIGdydWJfYnNk
X3VubG9hZCwgMSk7CisgICAgeworICAgICAgZ3J1Yl9sb2FkZXJfc2V0IChncnViX29wZW5ic2Rf
Ym9vdCwgZ3J1Yl9ic2RfdW5sb2FkLCAxKTsKKyAgICAgIG9wZW5ic2Rfcm9vdCA9IGJvb3RkZXY7
CisgICAgfQogCiAgIHJldHVybiBncnViX2Vycm5vOwogfQo=
--0015175cfd1870d558047200af28--


