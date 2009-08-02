Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MXjfI-0008TM-7j
	for mharc-grub-devel@gnu.org; Sun, 02 Aug 2009 18:36:28 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MXjfF-0008Qs-L7
	for grub-devel@gnu.org; Sun, 02 Aug 2009 18:36:25 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MXjfB-0008Na-Tb
	for grub-devel@gnu.org; Sun, 02 Aug 2009 18:36:25 -0400
Received: from [199.232.76.173] (port=42899 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MXjfB-0008NQ-OY
	for grub-devel@gnu.org; Sun, 02 Aug 2009 18:36:21 -0400
Received: from mail-bw0-f222.google.com ([209.85.218.222]:60542)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MXjfA-0006Ps-NQ
	for grub-devel@gnu.org; Sun, 02 Aug 2009 18:36:21 -0400
Received: by bwz22 with SMTP id 22so2791399bwz.42
	for <grub-devel@gnu.org>; Sun, 02 Aug 2009 15:36:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=exygbXCqV0hiua3YolPt8vwYhBZ2kG0fpM0IZ5RKIUA=;
	b=Sd9D1oPzOj2wYmX62qDLOVW5tHbHHPU5goxjVHgdeb0qSYeYXW1kKDop/jGuYKH27P
	nh+L4xaAuBkHZCu/JGK1HY26ErpJu0nf+8n3Q2T9RHMdmnqkis2HDfyJRr1a1QY6k2Rg
	0cV/+ny9y16rIE3kX1Htp/jtKCmkoeYLQyz9k=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=wW8M/zLe4bto/mg6XuwTp3p8InyyfMuonL23ajheGzqfa1RE+qCfw75IGf1TbOnOnj
	FcUEAPxv5vZY/ioBhMJKsTdm2S9FFVUyBQ/N3MW8KpgRbX3j08IqhSgdPnR0nhxdKuHu
	Dvl8V0mlLObH+U4WRXFYEKBMcm/GODUYFOTyk=
MIME-Version: 1.0
Received: by 10.204.114.9 with SMTP id c9mr4928408bkq.161.1249252579879; Sun, 
	02 Aug 2009 15:36:19 -0700 (PDT)
In-Reply-To: <20090802221707.GH15139@thorin>
References: <d7ead6de0906110851w2c309341p9f7dc20e9f82228f@mail.gmail.com>
	<d7ead6de0907161352n34fa7ce6se64416fead1a7b02@mail.gmail.com>
	<87ab2lwafk.fsf@xs4all.nl>
	<d7ead6de0907310239n800f88x92a83e06f46fb91c@mail.gmail.com>
	<d7ead6de0907311248v3314f2ffi1ed294ac133d29f4@mail.gmail.com>
	<20090802221707.GH15139@thorin>
Date: Mon, 3 Aug 2009 00:36:19 +0200
Message-ID: <d7ead6de0908021536w3d30e43fh98ec228054cf1e44@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=0016368e2aec422afe047030482c
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] nested partitions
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
X-List-Received-Date: Sun, 02 Aug 2009 22:36:26 -0000

--0016368e2aec422afe047030482c
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

On Mon, Aug 3, 2009 at 12:17 AM, Robert Millan<rmh@aybabtu.com> wrote:
> On Fri, Jul 31, 2009 at 09:48:21PM +0200, Vladimir 'phcoder' Serbinenko w=
rote:
>>
>> The proble it doesn't solve is when 2 partition labels pretend to
>> describe the same region. Solaris during install dd'es MBR to its
>> partition that it subdivides in further paritions. This way the
>> parition seems to have 2 valid subpartitioning tables. I think the
>> most sane way to handle this is to introduce partition labels
>> priority.
>
> Priority lists sound like an overkill solution.
I'm not sure that you see the problem. Let's say we have a disk
containing sun_pc label. sun_pc uses only sector number 1. So in
sector 0 you can put a standard msdos. So the same area is described
by 2 labels and grub has decide which to choose. If it was a purely
theoretical situation I wouldn't care. Unfortunately it's the
situation one encounters with opensolaris installer or if a bootsector
contains a lookalike of msdos partition (64 bytes zeros plus a
bootsector signature is a valid msdos label).
You can look at the patch if you want (I wasn't going to submit it yet
actually). It adds only 14 bytes to core size (first version added 6
but had a bug fixing which added another 8 bytes)
>=A0In practice, how many
> times are we going to recurse at most?
In practise we probably won't have more than 2 levels of partitions.
But code for just 2 levels and for unlimited number of levels is of
the same complexity. So I prefer to avoid artitficial limit. But AFAIK
no OS is able to load from a 3-nested partition except perhaps using
tricks like loopbacks.
I'm aware of 4 situations when nested partitions are used
BSDlabel inside msdos for *BSD
sun_pc (patch ready but not submitted yet) inside msdos for OpenSolaris.
msdos inside msdos for minix
msdos inside GPT is described in GPT specification but I never saw it to be=
 used
I vaguely heard of sun partitions inside apple partitions and AROS
mixing amiga and msdos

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

--0016368e2aec422afe047030482c
Content-Type: text/plain; charset=US-ASCII; name="partprio.diff"
Content-Disposition: attachment; filename="partprio.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fxwcnwv60

ZGlmZiAtLWdpdCBhL2NvbmYvY29tbW9uLnJtayBiL2NvbmYvY29tbW9uLnJtawppbmRleCBkYmJm
MzhmLi4wYzQ4NzNkIDEwMDY0NAotLS0gYS9jb25mL2NvbW1vbi5ybWsKKysrIGIvY29uZi9jb21t
b24ucm1rCkBAIC0xMyw2ICsxMyw3IEBAIGdydWJfcHJvYmVfU09VUkNFUyA9IHV0aWwvZ3J1Yi1w
cm9iZS5jCVwKIAl1dGlsL2hvc3RkaXNrLmMJdXRpbC9taXNjLmMgdXRpbC9nZXRyb290LmMJCVwK
IAlrZXJuL2RldmljZS5jIGtlcm4vZGlzay5jIGtlcm4vZXJyLmMga2Vybi9taXNjLmMJXAogCWtl
cm4vcGFyc2VyLmMga2Vybi9wYXJ0aXRpb24uYyBrZXJuL2ZpbGUuYwkJXAorCWtlcm4vbGlzdC5j
IFwKIAlcCiAJZnMvYWZmcy5jIGZzL2NwaW8uYyBmcy9mYXQuYyBmcy9leHQyLmMgZnMvaGZzLmMJ
CVwKIAlmcy9oZnNwbHVzLmMgZnMvaXNvOTY2MC5jIGZzL3VkZi5jIGZzL2pmcy5jIGZzL21pbml4
LmMJXApkaWZmIC0tZ2l0IGEvY29uZi9pMzg2LXBjLnJtayBiL2NvbmYvaTM4Ni1wYy5ybWsKaW5k
ZXggYzIxM2JmZC4uY2ZkYzUwZiAxMDA2NDQKLS0tIGEvY29uZi9pMzg2LXBjLnJtaworKysgYi9j
b25mL2kzODYtcGMucm1rCkBAIC0xMDAsNiArMTAwLDcgQEAgZ3J1Yl9zZXR1cF9TT1VSQ0VTID0g
dXRpbC9pMzg2L3BjL2dydWItc2V0dXAuYyB1dGlsL2hvc3RkaXNrLmMJXAogCXV0aWwvbWlzYy5j
IHV0aWwvZ2V0cm9vdC5jIGtlcm4vZGV2aWNlLmMga2Vybi9kaXNrLmMJXAogCWtlcm4vZXJyLmMg
a2Vybi9taXNjLmMga2Vybi9wYXJzZXIuYyBrZXJuL3BhcnRpdGlvbi5jCVwKIAlrZXJuL2ZpbGUu
YyBrZXJuL2ZzLmMga2Vybi9lbnYuYyBmcy9mc2hlbHAuYwkJXAorCWtlcm4vbGlzdC5jIFwKIAlc
CiAJZnMvYWZmcy5jIGZzL2NwaW8uYyBmcy9leHQyLmMgZnMvZmF0LmMgZnMvaGZzLmMJCVwKIAlm
cy9oZnNwbHVzLmMgZnMvaXNvOTY2MC5jIGZzL3VkZi5jIGZzL2pmcy5jIGZzL21pbml4LmMJXApk
aWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnViL3BhcnRpdGlvbi5oIGIvaW5jbHVkZS9ncnViL3BhcnRp
dGlvbi5oCmluZGV4IDZjMDkzOWIuLjZlNTA2NjEgMTAwNjQ0Ci0tLSBhL2luY2x1ZGUvZ3J1Yi9w
YXJ0aXRpb24uaAorKysgYi9pbmNsdWRlL2dydWIvcGFydGl0aW9uLmgKQEAgLTI4LDE2ICsyOCwx
OSBAQCB0eXBlZGVmIHN0cnVjdCBncnViX3BhcnRpdGlvbiAqZ3J1Yl9wYXJ0aXRpb25fdDsKIC8q
IFBhcnRpdGlvbiBtYXAgdHlwZS4gICovCiBzdHJ1Y3QgZ3J1Yl9wYXJ0aXRpb25fbWFwCiB7Cisg
IC8qIFRoZSBuZXh0IHBhcnRpdGlvbiBtYXAgdHlwZS4gICovCisgIHN0cnVjdCBncnViX3BhcnRp
dGlvbl9tYXAgKm5leHQ7CisKICAgLyogVGhlIG5hbWUgb2YgdGhlIHBhcnRpdGlvbiBtYXAgdHlw
ZS4gICovCiAgIGNvbnN0IGNoYXIgKm5hbWU7CiAKKyAgLyogUHJpb3JpdHkgb2YgdGhpcyBwYXJ0
aXRpb24gbWFwLiAgKi8KKyAgaW50IHByaW87CisKICAgLyogQ2FsbCBIT09LIHdpdGggZWFjaCBw
YXJ0aXRpb24sIHVudGlsIEhPT0sgcmV0dXJucyBub24temVyby4gICovCiAgIGdydWJfZXJyX3Qg
KCppdGVyYXRlKSAoc3RydWN0IGdydWJfZGlzayAqZGlzaywKIAkJCSBpbnQgKCpob29rKSAoc3Ry
dWN0IGdydWJfZGlzayAqZGlzaywKIAkJCQkgICAgICBjb25zdCBncnViX3BhcnRpdGlvbl90IHBh
cnRpdGlvbikpOwotCi0gIC8qIFRoZSBuZXh0IHBhcnRpdGlvbiBtYXAgdHlwZS4gICovCi0gIHN0
cnVjdCBncnViX3BhcnRpdGlvbl9tYXAgKm5leHQ7CiB9OwogdHlwZWRlZiBzdHJ1Y3QgZ3J1Yl9w
YXJ0aXRpb25fbWFwICpncnViX3BhcnRpdGlvbl9tYXBfdDsKIApkaWZmIC0tZ2l0IGEva2Vybi9w
YXJ0aXRpb24uYyBiL2tlcm4vcGFydGl0aW9uLmMKaW5kZXggYWE3MTYxZi4uNDE1NzY1YSAxMDA2
NDQKLS0tIGEva2Vybi9wYXJ0aXRpb24uYworKysgYi9rZXJuL3BhcnRpdGlvbi5jCkBAIC0yMCwz
OSArMjAsMzUgQEAKICNpbmNsdWRlIDxncnViL21tLmg+CiAjaW5jbHVkZSA8Z3J1Yi9wYXJ0aXRp
b24uaD4KICNpbmNsdWRlIDxncnViL2Rpc2suaD4KKyNpbmNsdWRlIDxncnViL2xpc3QuaD4KIAog
c3RhdGljIGdydWJfcGFydGl0aW9uX21hcF90IGdydWJfcGFydGl0aW9uX21hcF9saXN0OwogCitz
dGF0aWMgaW50IHRlc3QgKGdydWJfcGFydGl0aW9uX21hcF90IG5ld19pdGVtLCBncnViX3BhcnRp
dGlvbl9tYXBfdCBpdGVtKQoreworICByZXR1cm4gbmV3X2l0ZW0tPnByaW8gPiBpdGVtLT5wcmlv
OworfQorCiB2b2lkCiBncnViX3BhcnRpdGlvbl9tYXBfcmVnaXN0ZXIgKGdydWJfcGFydGl0aW9u
X21hcF90IHBhcnRtYXApCiB7Ci0gIHBhcnRtYXAtPm5leHQgPSBncnViX3BhcnRpdGlvbl9tYXBf
bGlzdDsKLSAgZ3J1Yl9wYXJ0aXRpb25fbWFwX2xpc3QgPSBwYXJ0bWFwOworICBncnViX2xpc3Rf
aW5zZXJ0IChHUlVCX0FTX0xJU1RfUCAoJmdydWJfcGFydGl0aW9uX21hcF9saXN0KSwKKwkJICAg
IEdSVUJfQVNfTElTVCAocGFydG1hcCksCisJCSAgICAoZ3J1Yl9saXN0X3Rlc3RfdCkgdGVzdCk7
CiB9CiAKIHZvaWQKIGdydWJfcGFydGl0aW9uX21hcF91bnJlZ2lzdGVyIChncnViX3BhcnRpdGlv
bl9tYXBfdCBwYXJ0bWFwKQogewotICBncnViX3BhcnRpdGlvbl9tYXBfdCAqcCwgcTsKLQotICBm
b3IgKHAgPSAmZ3J1Yl9wYXJ0aXRpb25fbWFwX2xpc3QsIHEgPSAqcDsgcTsgcCA9ICYocS0+bmV4
dCksIHEgPSBxLT5uZXh0KQotICAgIGlmIChxID09IHBhcnRtYXApCi0gICAgICB7Ci0gICAgICAg
ICpwID0gcS0+bmV4dDsKLQlicmVhazsKLSAgICAgIH0KKyAgZ3J1Yl9saXN0X3JlbW92ZSAoR1JV
Ql9BU19MSVNUX1AgKCZncnViX3BhcnRpdGlvbl9tYXBfbGlzdCksCisJCSAgICBHUlVCX0FTX0xJ
U1QgKHBhcnRtYXApKTsKIH0KIAogaW50CiBncnViX3BhcnRpdGlvbl9tYXBfaXRlcmF0ZSAoaW50
ICgqaG9vaykgKGNvbnN0IGdydWJfcGFydGl0aW9uX21hcF90IHBhcnRtYXApKQogewotICBncnVi
X3BhcnRpdGlvbl9tYXBfdCBwOwotCi0gIGZvciAocCA9IGdydWJfcGFydGl0aW9uX21hcF9saXN0
OyBwOyBwID0gcC0+bmV4dCkKLSAgICBpZiAoaG9vayAocCkpCi0gICAgICByZXR1cm4gMTsKLQot
ICByZXR1cm4gMDsKKyAgcmV0dXJuIGdydWJfbGlzdF9pdGVyYXRlIChHUlVCX0FTX0xJU1QgKGdy
dWJfcGFydGl0aW9uX21hcF9saXN0KSwKKwkJCSAgICAoZ3J1Yl9saXN0X2hvb2tfdCkgaG9vayk7
CiB9CiAKIHN0YXRpYyBncnViX3BhcnRpdGlvbl90CmRpZmYgLS1naXQgYS9wYXJ0bWFwL2Fjb3Ju
LmMgYi9wYXJ0bWFwL2Fjb3JuLmMKaW5kZXggMDMxOGJlYi4uOWQ0YmRjZSAxMDA2NDQKLS0tIGEv
cGFydG1hcC9hY29ybi5jCisrKyBiL3BhcnRtYXAvYWNvcm4uYwpAQCAtMTMxLDYgKzEzMSw3IEBA
IGFjb3JuX3BhcnRpdGlvbl9tYXBfaXRlcmF0ZSAoZ3J1Yl9kaXNrX3QgZGlzaywKIHN0YXRpYyBz
dHJ1Y3QgZ3J1Yl9wYXJ0aXRpb25fbWFwIGdydWJfYWNvcm5fcGFydGl0aW9uX21hcCA9CiB7CiAg
IC5uYW1lID0gIkxpbnV4L0FERlMgcGFydGl0aW9uIG1hcCIsCisgIC5wcmlvID0gMTAsCiAgIC5p
dGVyYXRlID0gYWNvcm5fcGFydGl0aW9uX21hcF9pdGVyYXRlLAogfTsKIApkaWZmIC0tZ2l0IGEv
cGFydG1hcC9hbWlnYS5jIGIvcGFydG1hcC9hbWlnYS5jCmluZGV4IDRmNWM5ZGQuLjJjZWU5ODYg
MTAwNjQ0Ci0tLSBhL3BhcnRtYXAvYW1pZ2EuYworKysgYi9wYXJ0bWFwL2FtaWdhLmMKQEAgLTEz
Niw2ICsxMzYsNyBAQCBhbWlnYV9wYXJ0aXRpb25fbWFwX2l0ZXJhdGUgKGdydWJfZGlza190IGRp
c2ssCiAvKiBQYXJ0aXRpb24gbWFwIHR5cGUuICAqLwogc3RhdGljIHN0cnVjdCBncnViX3BhcnRp
dGlvbl9tYXAgZ3J1Yl9hbWlnYV9wYXJ0aXRpb25fbWFwID0KICAgeworICAgIC5wcmlvID0gMTAs
CiAgICAgLm5hbWUgPSAiYW1pZ2FfcGFydGl0aW9uX21hcCIsCiAgICAgLml0ZXJhdGUgPSBhbWln
YV9wYXJ0aXRpb25fbWFwX2l0ZXJhdGUsCiAgIH07CmRpZmYgLS1naXQgYS9wYXJ0bWFwL2FwcGxl
LmMgYi9wYXJ0bWFwL2FwcGxlLmMKaW5kZXggMDkyNTlhMS4uM2E2N2I3OCAxMDA2NDQKLS0tIGEv
cGFydG1hcC9hcHBsZS5jCisrKyBiL3BhcnRtYXAvYXBwbGUuYwpAQCAtMTcyLDYgKzE3Miw3IEBA
IGFwcGxlX3BhcnRpdGlvbl9tYXBfaXRlcmF0ZSAoZ3J1Yl9kaXNrX3QgZGlzaywKIC8qIFBhcnRp
dGlvbiBtYXAgdHlwZS4gICovCiBzdGF0aWMgc3RydWN0IGdydWJfcGFydGl0aW9uX21hcCBncnVi
X2FwcGxlX3BhcnRpdGlvbl9tYXAgPQogICB7CisgICAgLnByaW8gPSA1LAogICAgIC5uYW1lID0g
ImFwcGxlX3BhcnRpdGlvbl9tYXAiLAogICAgIC5pdGVyYXRlID0gYXBwbGVfcGFydGl0aW9uX21h
cF9pdGVyYXRlLAogICB9OwpkaWZmIC0tZ2l0IGEvcGFydG1hcC9ic2RsYWJlbC5jIGIvcGFydG1h
cC9ic2RsYWJlbC5jCmluZGV4IGYzNzZkY2UuLmQwMDcxMDUgMTAwNjQ0Ci0tLSBhL3BhcnRtYXAv
YnNkbGFiZWwuYworKysgYi9wYXJ0bWFwL2JzZGxhYmVsLmMKQEAgLTczLDYgKzczLDcgQEAgYnNk
bGFiZWxfcGFydGl0aW9uX21hcF9pdGVyYXRlIChncnViX2Rpc2tfdCBkaXNrLAogc3RhdGljIHN0
cnVjdCBncnViX3BhcnRpdGlvbl9tYXAgZ3J1Yl9ic2RsYWJlbF9wYXJ0aXRpb25fbWFwID0KICAg
ewogICAgIC5uYW1lID0gImJzZGxhYmVsX3BhcnRpdGlvbl9tYXAiLAorICAgIC5wcmlvID0gNSwK
ICAgICAuaXRlcmF0ZSA9IGJzZGxhYmVsX3BhcnRpdGlvbl9tYXBfaXRlcmF0ZSwKICAgfTsKIApk
aWZmIC0tZ2l0IGEvcGFydG1hcC9ncHQuYyBiL3BhcnRtYXAvZ3B0LmMKaW5kZXggZTI1ODI5Ny4u
ZDUxYzhiMyAxMDA2NDQKLS0tIGEvcGFydG1hcC9ncHQuYworKysgYi9wYXJ0bWFwL2dwdC5jCkBA
IC0xMTIsNiArMTEyLDcgQEAgZ3B0X3BhcnRpdGlvbl9tYXBfaXRlcmF0ZSAoZ3J1Yl9kaXNrX3Qg
ZGlzaywKIC8qIFBhcnRpdGlvbiBtYXAgdHlwZS4gICovCiBzdGF0aWMgc3RydWN0IGdydWJfcGFy
dGl0aW9uX21hcCBncnViX2dwdF9wYXJ0aXRpb25fbWFwID0KICAgeworICAgIC5wcmlvID0gMTAs
CiAgICAgLm5hbWUgPSAiZ3B0X3BhcnRpdGlvbl9tYXAiLAogICAgIC5pdGVyYXRlID0gZ3B0X3Bh
cnRpdGlvbl9tYXBfaXRlcmF0ZSwKICAgfTsKZGlmZiAtLWdpdCBhL3BhcnRtYXAvcGMuYyBiL3Bh
cnRtYXAvcGMuYwppbmRleCBmZDlkYzA5Li5kOWQzZTZhIDEwMDY0NAotLS0gYS9wYXJ0bWFwL3Bj
LmMKKysrIGIvcGFydG1hcC9wYy5jCkBAIC0xMjAsNiArMTIwLDcgQEAgcGNfcGFydGl0aW9uX21h
cF9pdGVyYXRlIChncnViX2Rpc2tfdCBkaXNrLAogc3RhdGljIHN0cnVjdCBncnViX3BhcnRpdGlv
bl9tYXAgZ3J1Yl9wY19wYXJ0aXRpb25fbWFwID0KICAgewogICAgIC5uYW1lID0gInBjX3BhcnRp
dGlvbl9tYXAiLAorICAgIC5wcmlvID0gMSwKICAgICAuaXRlcmF0ZSA9IHBjX3BhcnRpdGlvbl9t
YXBfaXRlcmF0ZSwKICAgfTsKIApkaWZmIC0tZ2l0IGEvcGFydG1hcC9zdW4uYyBiL3BhcnRtYXAv
c3VuLmMKaW5kZXggNjNiYTZhZS4uMmM2ZWU0NCAxMDA2NDQKLS0tIGEvcGFydG1hcC9zdW4uYwor
KysgYi9wYXJ0bWFwL3N1bi5jCkBAIC0xMzgsNiArMTM4LDcgQEAgc3VuX3BhcnRpdGlvbl9tYXBf
aXRlcmF0ZSAoZ3J1Yl9kaXNrX3QgZGlzaywKIHN0YXRpYyBzdHJ1Y3QgZ3J1Yl9wYXJ0aXRpb25f
bWFwIGdydWJfc3VuX3BhcnRpdGlvbl9tYXAgPQogICB7CiAgICAgLm5hbWUgPSAic3VuX3BhcnRp
dGlvbl9tYXAiLAorICAgIC5wcmlvID0gMTAsCiAgICAgLml0ZXJhdGUgPSBzdW5fcGFydGl0aW9u
X21hcF9pdGVyYXRlLAogICB9OwogCg==
--0016368e2aec422afe047030482c--


