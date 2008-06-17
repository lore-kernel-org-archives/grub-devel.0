Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K8fFN-0007rv-T7
	for mharc-grub-devel@gnu.org; Tue, 17 Jun 2008 13:45:33 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K8fFM-0007rM-5n
	for grub-devel@gnu.org; Tue, 17 Jun 2008 13:45:32 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K8fFK-0007r9-KY
	for grub-devel@gnu.org; Tue, 17 Jun 2008 13:45:31 -0400
Received: from [199.232.76.173] (port=50699 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K8fFK-0007r6-En
	for grub-devel@gnu.org; Tue, 17 Jun 2008 13:45:30 -0400
Received: from ti-out-0910.google.com ([209.85.142.184]:11458)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K8fFI-0006fy-1P
	for grub-devel@gnu.org; Tue, 17 Jun 2008 13:45:30 -0400
Received: by ti-out-0910.google.com with SMTP id u5so1874140tia.10
	for <grub-devel@gnu.org>; Tue, 17 Jun 2008 10:45:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type:references;
	bh=3GZ2xwNQttksTMFN4D6EDTi/bR2VjZQ1dMB+gSEN8xg=;
	b=UrzIhdMSz6cvIwmytLbxJsrok24Rlr1oH3BpU6SErDX48rs4l0sJHybrSjTyoLKMmS
	ZFYNJTuTDQ1npQ6iD08ssGtM2h8cfrKEsHE8WWyH6vVaNhZYsRmrCuhDYtpyECyAvejD
	zcbwTVmsxGt3Guuya/4VibmCpkORBPMH8EY6s=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:references;
	b=HLjG7MN+H2Wtvxyil1nS+OGAwLJYcI7X7tKBIKRviZ7bvyPR0otWBSH3OYpqfp37G9
	CxfijD2QubMRdH1TSXKBupmhvbE+xz1Zh2x9X+vtsSx5ccx9G146k7kxWPavPFJKCqx3
	Apwx6/cLMERbvG1wxEACsJFqRi/YTC94PegNo=
Received: by 10.110.46.14 with SMTP id t14mr5608386tit.22.1213724722481;
	Tue, 17 Jun 2008 10:45:22 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Tue, 17 Jun 2008 10:45:22 -0700 (PDT)
Message-ID: <ca0f59980806171045y3da6fcf7k3919e1b91e1b4e3b@mail.gmail.com>
Date: Wed, 18 Jun 2008 01:45:22 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080617173900.GA21729@thorin>
MIME-Version: 1.0
Content-Type: multipart/mixed; 
	boundary="----=_Part_9126_25923355.1213724722481"
References: <ca0f59980806170844g2e67b35bt5f76b732ee170d2e@mail.gmail.com>
	<20080617173900.GA21729@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Patch for the open hackware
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
X-List-Received-Date: Tue, 17 Jun 2008 17:45:32 -0000

------=_Part_9126_25923355.1213724722481
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

On Wed, Jun 18, 2008 at 1:39 AM, Robert Millan <rmh@aybabtu.com> wrote:
> On Tue, Jun 17, 2008 at 11:44:36PM +0800, Bean wrote:
>> +  if (grub_ieee1275_test_flag (GRUB_IEEE1275_FLAG_CANNOT_INTERPRET))
>> +    {
>> +      grub_addr_t addr;
>> +      grub_uint32_t len;
>> +
>> +      addr = HEAP_MAX_ADDR - HEAP_MIN_SIZE;
>> +      len = HEAP_MIN_SIZE;
>> +
>> +      if (grub_claimmap (addr, len) < 0)
>> +        return grub_error (GRUB_ERR_OUT_OF_MEMORY,
>> +                           "Failed to claim heap at 0x%llx, len 0x%llx\n",
>> +                           addr, len);
>> +
>> +      grub_mm_init_region ((void *) addr, len);
>> +    }
>> +  else
>> +    grub_available_iterate (heap_init);
>>  }
>
> This skips all the checks in heap_init(), which were intended for situations
> that could also apply to Open Hackware.  Would be better if you call
> heap_init() with the desired parameters instead.

Hi,

You're right, this is the new patch.

btw, I also include the previous elf header patch. It's working in
linuxbios, olpc and ppc, I guess it should be all right.

-- 
Bean

------=_Part_9126_25923355.1213724722481
Content-Type: text/x-diff; name=ohw_3.diff
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fhksa9ge0
Content-Disposition: attachment; filename=ohw_3.diff

ZGlmZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi9pZWVlMTI3NS9pZWVlMTI3NS5oIGIvaW5jbHVkZS9n
cnViL2llZWUxMjc1L2llZWUxMjc1LmgKaW5kZXggNWMwNjAyNS4uZTczYzUxNiAxMDA2NDQKLS0t
IGEvaW5jbHVkZS9ncnViL2llZWUxMjc1L2llZWUxMjc1LmgKKysrIGIvaW5jbHVkZS9ncnViL2ll
ZWUxMjc1L2llZWUxMjc1LmgKQEAgLTg5LDYgKzg5LDE1IEBAIGVudW0gZ3J1Yl9pZWVlMTI3NV9m
bGFnCiAKICAgLyogT3BlbiBIYWNrJ1dhcmUgc3RvcHMgd2hlbiB0cnlpbmcgdG8gc2V0IGNvbG9y
cyAqLwogICBHUlVCX0lFRUUxMjc1X0ZMQUdfQ0FOTk9UX1NFVF9DT0xPUlMsCisKKyAgLyogT3Bl
biBIYWNrJ1dhcmUgc3RvcHMgd2hlbiBncnViX2llZWUxMjc1X2ludGVycHJldCBpcyB1c2VkLiAg
Ki8KKyAgR1JVQl9JRUVFMTI3NV9GTEFHX0NBTk5PVF9JTlRFUlBSRVQsCisKKyAgLyogT3BlbiBI
YWNrJ1dhcmUgaGFzIG5vIG1lbW9yeSBtYXAsIGp1c3QgY2xhaW0gd2hhdCB3ZSBuZWVkLiAgKi8K
KyAgR1JVQl9JRUVFMTI3NV9GTEFHX0ZPUkNFX0NMQUlNLAorCisgIC8qIE9wZW4gSGFjaydXYXJl
IGRvbid0IHN1cHBvcnQgdGhlIEFOU0kgc2VxdWVuY2UuICAqLworICBHUlVCX0lFRUUxMjc1X0ZM
QUdfTk9fQU5TSSwKIH07CiAKIGV4dGVybiBpbnQgRVhQT1JUX0ZVTkMoZ3J1Yl9pZWVlMTI3NV90
ZXN0X2ZsYWcpIChlbnVtIGdydWJfaWVlZTEyNzVfZmxhZyBmbGFnKTsKZGlmZiAtLWdpdCBhL2tl
cm4vaWVlZTEyNzUvY21haW4uYyBiL2tlcm4vaWVlZTEyNzUvY21haW4uYwppbmRleCA1NGE1MmI2
Li5iNWUyYmE2IDEwMDY0NAotLS0gYS9rZXJuL2llZWUxMjc1L2NtYWluLmMKKysrIGIva2Vybi9p
ZWVlMTI3NS9jbWFpbi5jCkBAIC0xNDQsNiArMTQ0LDkgQEAgZ3J1Yl9pZWVlMTI3NV9maW5kX29w
dGlvbnMgKHZvaWQpCiAJewogCSAgZ3J1Yl9pZWVlMTI3NV9zZXRfZmxhZyAoR1JVQl9JRUVFMTI3
NV9GTEFHX0JST0tFTl9PVVRQVVQpOwogCSAgZ3J1Yl9pZWVlMTI3NV9zZXRfZmxhZyAoR1JVQl9J
RUVFMTI3NV9GTEFHX0NBTk5PVF9TRVRfQ09MT1JTKTsKKwkgIGdydWJfaWVlZTEyNzVfc2V0X2Zs
YWcgKEdSVUJfSUVFRTEyNzVfRkxBR19DQU5OT1RfSU5URVJQUkVUKTsKKwkgIGdydWJfaWVlZTEy
NzVfc2V0X2ZsYWcgKEdSVUJfSUVFRTEyNzVfRkxBR19GT1JDRV9DTEFJTSk7CisJICBncnViX2ll
ZWUxMjc1X3NldF9mbGFnIChHUlVCX0lFRUUxMjc1X0ZMQUdfTk9fQU5TSSk7CiAJfQogICAgIH0K
IH0KZGlmZiAtLWdpdCBhL2tlcm4vaWVlZTEyNzUvaWVlZTEyNzUuYyBiL2tlcm4vaWVlZTEyNzUv
aWVlZTEyNzUuYwppbmRleCAxMzViMzBlLi4yNjA1OTAxIDEwMDY0NAotLS0gYS9rZXJuL2llZWUx
Mjc1L2llZWUxMjc1LmMKKysrIGIva2Vybi9pZWVlMTI3NS9pZWVlMTI3NS5jCkBAIC0zOTAsNiAr
MzkwLDkgQEAgZ3J1Yl9pZWVlMTI3NV9pbnRlcnByZXQgKGNvbnN0IGNoYXIgKmNvbW1hbmQsIGdy
dWJfaWVlZTEyNzVfY2VsbF90ICpjYXRjaCkKICAgfQogICBhcmdzOwogCisgIGlmIChncnViX2ll
ZWUxMjc1X3Rlc3RfZmxhZyAoR1JVQl9JRUVFMTI3NV9GTEFHX0NBTk5PVF9JTlRFUlBSRVQpKQor
ICAgIHJldHVybiAtMTsKKwogICBJTklUX0lFRUUxMjc1X0NPTU1PTiAoJmFyZ3MuY29tbW9uLCAi
aW50ZXJwcmV0IiwgMSwgMSk7CiAgIGFyZ3MuY29tbWFuZCA9IChncnViX2llZWUxMjc1X2NlbGxf
dCkgY29tbWFuZDsKIApkaWZmIC0tZ2l0IGEva2Vybi9pZWVlMTI3NS9pbml0LmMgYi9rZXJuL2ll
ZWUxMjc1L2luaXQuYwppbmRleCBiOGY0MTRiLi42NDVkMWJkIDEwMDY0NAotLS0gYS9rZXJuL2ll
ZWUxMjc1L2luaXQuYworKysgYi9rZXJuL2llZWUxMjc1L2luaXQuYwpAQCAtMTcxLDcgKzE3MSwx
MCBAQCBzdGF0aWMgdm9pZCBncnViX2NsYWltX2hlYXAgKHZvaWQpCiAgICAgcmV0dXJuIDA7CiAg
IH0KIAotICBncnViX2F2YWlsYWJsZV9pdGVyYXRlIChoZWFwX2luaXQpOworICBpZiAoZ3J1Yl9p
ZWVlMTI3NV90ZXN0X2ZsYWcgKEdSVUJfSUVFRTEyNzVfRkxBR19DQU5OT1RfSU5URVJQUkVUKSkK
KyAgICBoZWFwX2luaXQgKEhFQVBfTUFYX0FERFIgLSBIRUFQX01JTl9TSVpFLCAgSEVBUF9NSU5f
U0laRSk7CisgIGVsc2UKKyAgICBncnViX2F2YWlsYWJsZV9pdGVyYXRlIChoZWFwX2luaXQpOwog
fQogCiAjaWZkZWYgX19pMzg2X18KZGlmZiAtLWdpdCBhL3Rlcm0vaWVlZTEyNzUvb2Zjb25zb2xl
LmMgYi90ZXJtL2llZWUxMjc1L29mY29uc29sZS5jCmluZGV4IDNiMjY5Y2UuLjlhZjQzMjcgMTAw
NjQ0Ci0tLSBhL3Rlcm0vaWVlZTEyNzUvb2Zjb25zb2xlLmMKKysrIGIvdGVybS9pZWVlMTI3NS9v
ZmNvbnNvbGUuYwpAQCAtNjMsNiArNjMsOSBAQCBzdGF0aWMgaW50IGJnY29sb3IgPSAwOwogc3Rh
dGljIHZvaWQKIGdydWJfb2Zjb25zb2xlX3dyaXRlZXNjIChjb25zdCBjaGFyICpzdHIpCiB7Cisg
IGlmIChncnViX2llZWUxMjc1X3Rlc3RfZmxhZyAoR1JVQl9JRUVFMTI3NV9GTEFHX05PX0FOU0kp
KQorICAgIHJldHVybjsKKwogICB3aGlsZSAoKnN0cikKICAgICB7CiAgICAgICBjaGFyIGNociA9
ICooc3RyKyspOwpAQCAtMjg0LDExICsyODcsMjggQEAgc3RhdGljIHZvaWQKIGdydWJfb2Zjb25z
b2xlX2dvdG94eSAoZ3J1Yl91aW50OF90IHgsIGdydWJfdWludDhfdCB5KQogewogICBjaGFyIHNb
MTFdOyAvKiA1ICsgMyArIDMuICAqLwotICBncnViX2N1cnJfeCA9IHg7Ci0gIGdydWJfY3Vycl95
ID0geTsKIAotICBncnViX3NwcmludGYgKHMsICJcZVslZDslZEgiLCB5ICsgMSwgeCArIDEpOwot
ICBncnViX29mY29uc29sZV93cml0ZWVzYyAocyk7CisgIGlmICghIGdydWJfaWVlZTEyNzVfdGVz
dF9mbGFnIChHUlVCX0lFRUUxMjc1X0ZMQUdfTk9fQU5TSSkpCisgICAgeworICAgICAgZ3J1Yl9j
dXJyX3ggPSB4OworICAgICAgZ3J1Yl9jdXJyX3kgPSB5OworCisgICAgICBncnViX3NwcmludGYg
KHMsICJcZVslZDslZEgiLCB5ICsgMSwgeCArIDEpOworICAgICAgZ3J1Yl9vZmNvbnNvbGVfd3Jp
dGVlc2MgKHMpOworICAgIH0KKyAgZWxzZQorICAgIHsKKyAgICAgIGlmICgoeSA9PSBncnViX2N1
cnJfeSkgJiYgKHggPT0gZ3J1Yl9jdXJyX3ggLSAxKSkKKyAgICAgICAgeworICAgICAgICAgIGNo
YXIgY2hyOworCisgICAgICAgICAgY2hyID0gJ1xiJzsKKyAgICAgICAgICBncnViX2llZWUxMjc1
X3dyaXRlIChzdGRvdXRfaWhhbmRsZSwgJmNociwgMSwgMCk7CisgICAgICAgIH0KKworICAgICAg
Z3J1Yl9jdXJyX3ggPSB4OworICAgICAgZ3J1Yl9jdXJyX3kgPSB5OworICAgIH0KIH0KIAogc3Rh
dGljIHZvaWQKZGlmZiAtLWdpdCBhL3V0aWwvZWxmL2dydWItbWtpbWFnZS5jIGIvdXRpbC9lbGYv
Z3J1Yi1ta2ltYWdlLmMKaW5kZXggY2ExMzhkZC4uNDNjODczZSAxMDA2NDQKLS0tIGEvdXRpbC9l
bGYvZ3J1Yi1ta2ltYWdlLmMKKysrIGIvdXRpbC9lbGYvZ3J1Yi1ta2ltYWdlLmMKQEAgLTE2Niw4
ICsxNjYsOCBAQCBhZGRfc2VnbWVudHMgKGNoYXIgKmRpciwgRklMRSAqb3V0LCBpbnQgY2hycCwg
Y2hhciAqbW9kc1tdKQogICBGSUxFICppbjsKICAgY2hhciAqa2VybmVsX3BhdGg7CiAgIGdydWJf
YWRkcl90IGdydWJfZW5kID0gMDsKLSAgb2ZmX3QgcGhkcm9mZjsKLSAgaW50IGk7CisgIG9mZl90
IG9mZnNldDsKKyAgaW50IGksIHBoZHJfc2l6ZTsKIAogICAvKiBSZWFkIEVMRiBoZWFkZXIuICAq
LwogICBrZXJuZWxfcGF0aCA9IGdydWJfdXRpbF9nZXRfcGF0aCAoZGlyLCAia2VybmVsLmVsZiIp
OwpAQCAtMTc3LDggKzE3NywyMSBAQCBhZGRfc2VnbWVudHMgKGNoYXIgKmRpciwgRklMRSAqb3V0
LCBpbnQgY2hycCwgY2hhciAqbW9kc1tdKQogCiAgIGdydWJfdXRpbF9yZWFkX2F0ICgmZWhkciwg
c2l6ZW9mIChlaGRyKSwgMCwgaW4pOwogICAKLSAgcGhkcnMgPSB4bWFsbG9jIChncnViX3Rhcmdl
dF90b19ob3N0MTYgKGVoZHIuZV9waGVudHNpemUpCi0JCSAgICogKGdydWJfdGFyZ2V0X3RvX2hv
c3QxNiAoZWhkci5lX3BobnVtKSArIDIpKTsKKyAgb2Zmc2V0ID0gQUxJR05fVVAgKHNpemVvZiAo
ZWhkciksIHNpemVvZiAobG9uZykpOworICBlaGRyLmVfcGhvZmYgPSBncnViX2hvc3RfdG9fdGFy
Z2V0MzIgKG9mZnNldCk7CisKKyAgcGhkcl9zaXplID0gKGdydWJfdGFyZ2V0X3RvX2hvc3QxNiAo
ZWhkci5lX3BoZW50c2l6ZSkgKgorICAgICAgICAgICAgICAgZ3J1Yl90YXJnZXRfdG9faG9zdDE2
IChlaGRyLmVfcGhudW0pKTsKKworICBpZiAobW9kc1swXSAhPSBOVUxMKQorICAgIHBoZHJfc2l6
ZSArPSBncnViX3RhcmdldF90b19ob3N0MTYgKGVoZHIuZV9waGVudHNpemUpOworCisgIGlmIChj
aHJwKQorICAgIHBoZHJfc2l6ZSArPSBncnViX3RhcmdldF90b19ob3N0MTYgKGVoZHIuZV9waGVu
dHNpemUpOworCisgIHBoZHJzID0geG1hbGxvYyAocGhkcl9zaXplKTsKKyAgb2Zmc2V0ICs9IEFM
SUdOX1VQIChwaGRyX3NpemUsIHNpemVvZiAobG9uZykpOworCiAgIC8qIENvcHkgYWxsIGV4aXN0
aW5nIHNlZ21lbnRzLiAgKi8KICAgZm9yIChpID0gMDsgaSA8IGdydWJfdGFyZ2V0X3RvX2hvc3Qx
NiAoZWhkci5lX3BobnVtKTsgaSsrKQogICAgIHsKQEAgLTIwNyw4ICsyMjAsMTEgQEAgYWRkX3Nl
Z21lbnRzIChjaGFyICpkaXIsIEZJTEUgKm91dCwgaW50IGNocnAsIGNoYXIgKm1vZHNbXSkKICAg
CiAgICAgICBncnViX3V0aWxfcmVhZF9hdCAoc2VnbWVudF9pbWcsIGdydWJfdGFyZ2V0X3RvX2hv
c3QzMiAocGhkci0+cF9maWxlc3opLAogCQkJIGdydWJfdGFyZ2V0X3RvX2hvc3QzMiAocGhkci0+
cF9vZmZzZXQpLCBpbik7CisKKyAgICAgIHBoZHItPnBfb2Zmc2V0ID0gZ3J1Yl9ob3N0X3RvX3Rh
cmdldDMyIChvZmZzZXQpOwogICAgICAgZ3J1Yl91dGlsX3dyaXRlX2ltYWdlX2F0IChzZWdtZW50
X2ltZywgZ3J1Yl90YXJnZXRfdG9faG9zdDMyIChwaGRyLT5wX2ZpbGVzeiksCi0JCQkJZ3J1Yl90
YXJnZXRfdG9faG9zdDMyIChwaGRyLT5wX29mZnNldCksIG91dCk7CisJCQkJb2Zmc2V0LCBvdXQp
OworICAgICAgb2Zmc2V0ICs9IEFMSUdOX1VQIChncnViX3RhcmdldF90b19ob3N0MzIgKHBoZHIt
PnBfZmlsZXN6KSwgc2l6ZW9mIChsb25nKSk7CiAKICAgICAgIGZyZWUgKHNlZ21lbnRfaW1nKTsK
ICAgICB9CkBAIC0yNDksMTQgKzI2NSwxMCBAQCBhZGRfc2VnbWVudHMgKGNoYXIgKmRpciwgRklM
RSAqb3V0LCBpbnQgY2hycCwgY2hhciAqbW9kc1tdKQogICBlaGRyLmVfc2hudW0gPSAwOwogICBl
aGRyLmVfc2hzdHJuZHggPSAwOwogCi0gIC8qIEFwcGVuZCBlbnRpcmUgc2VnbWVudCB0YWJsZSB0
byB0aGUgZmlsZS4gICovCi0gIHBoZHJvZmYgPSBBTElHTl9VUCAoZ3J1Yl91dGlsX2dldF9mcF9z
aXplIChvdXQpLCBzaXplb2YgKGxvbmcpKTsKLSAgZ3J1Yl91dGlsX3dyaXRlX2ltYWdlX2F0IChw
aGRycywgZ3J1Yl90YXJnZXRfdG9faG9zdDE2IChlaGRyLmVfcGhlbnRzaXplKQotCQkJICAgICog
Z3J1Yl90YXJnZXRfdG9faG9zdDE2IChlaGRyLmVfcGhudW0pLCBwaGRyb2ZmLAotCQkJICAgIG91
dCk7CisgIC8qIFdyaXRlIGVudGlyZSBzZWdtZW50IHRhYmxlIHRvIHRoZSBmaWxlLiAgKi8KKyAg
Z3J1Yl91dGlsX3dyaXRlX2ltYWdlX2F0IChwaGRycywgcGhkcl9zaXplLCBncnViX3RhcmdldF90
b19ob3N0MzIgKGVoZHIuZV9waG9mZiksIG91dCk7CiAKICAgLyogV3JpdGUgRUxGIGhlYWRlci4g
ICovCi0gIGVoZHIuZV9waG9mZiA9IGdydWJfaG9zdF90b190YXJnZXQzMiAocGhkcm9mZik7CiAg
IGdydWJfdXRpbF93cml0ZV9pbWFnZV9hdCAoJmVoZHIsIHNpemVvZiAoZWhkciksIDAsIG91dCk7
CiAKICAgZnJlZSAocGhkcnMpOwo=
------=_Part_9126_25923355.1213724722481--


