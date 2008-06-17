Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K8dMR-0001d2-Fx
	for mharc-grub-devel@gnu.org; Tue, 17 Jun 2008 11:44:43 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K8dMP-0001bb-R0
	for grub-devel@gnu.org; Tue, 17 Jun 2008 11:44:41 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K8dMN-0001Yb-Ck
	for grub-devel@gnu.org; Tue, 17 Jun 2008 11:44:40 -0400
Received: from [199.232.76.173] (port=34330 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K8dMN-0001YY-6L
	for grub-devel@gnu.org; Tue, 17 Jun 2008 11:44:39 -0400
Received: from ti-out-0910.google.com ([209.85.142.189]:62645)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K8dMM-0000Aq-Ce
	for grub-devel@gnu.org; Tue, 17 Jun 2008 11:44:38 -0400
Received: by ti-out-0910.google.com with SMTP id u5so1860068tia.10
	for <grub-devel@gnu.org>; Tue, 17 Jun 2008 08:44:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:mime-version:content-type;
	bh=oDLRtVBxaY1r5gr7JWXwdqIPIuwCRjmsKan1S6x3BLQ=;
	b=Bn5gKi1qKbge39kGy6/pz3BJJSf4ziqP1sodDJT20u9QFirfq5VgRwxtNej1P8GXmn
	udUR1b3C3aTQBE3F2XadoSNYLM0b/zeyfYUWfIlYyjJHzyTtJiQ5Y1yPR3cGkG78ITEt
	c+vEcOnj1PxyhxIL7jl4F1AQ++FHxZnskxvxU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:mime-version:content-type;
	b=jWYNcj6fjlRg4HHs2h9KjQRl2sHkLJJG4UJ6F05wkjiR0EU+SJ7XDhXZf/0hyJ3EQL
	c2MBTIaV2u5mFJWI01a5rdYM5YvMtm5bBJEd37g9EFt+n+YT4FAZwNydcb3ARkBEjnv+
	8kqxVclyusQPDw8CybA02x+B2mBvCa7gVNBxY=
Received: by 10.110.63.6 with SMTP id l6mr5522333tia.4.1213717476661;
	Tue, 17 Jun 2008 08:44:36 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Tue, 17 Jun 2008 08:44:36 -0700 (PDT)
Message-ID: <ca0f59980806170844g2e67b35bt5f76b732ee170d2e@mail.gmail.com>
Date: Tue, 17 Jun 2008 23:44:36 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; 
	boundary="----=_Part_8489_8893779.1213717476669"
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: [PATCH] Patch for the open hackware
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
X-List-Received-Date: Tue, 17 Jun 2008 15:44:42 -0000

------=_Part_8489_8893779.1213717476669
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi,

This patch fix a few problem regarding the open hackware
implementation of qemu-ppc:

1, halts when calling grub_ieee1275_interpret
Add new flag GRUB_IEEE1275_FLAG_CANNOT_INTERPRET

2, no memory map, which cause out of memory error
Add new flag GRUB_IEEE1275_FLAG_FORCE_CLAIM, just claim what we need.

3. Can't understand ansi sequence.
Add new flag GRUB_IEEE1275_FLAG_NO_ANSI

-- 
Bean

------=_Part_8489_8893779.1213717476669
Content-Type: text/x-diff; name=ohw.diff
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fhko0k7s0
Content-Disposition: attachment; filename=ohw.diff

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
ZWUxMjc1L2luaXQuYwppbmRleCBiOGY0MTRiLi45M2MwZTY4IDEwMDY0NAotLS0gYS9rZXJuL2ll
ZWUxMjc1L2luaXQuYworKysgYi9rZXJuL2llZWUxMjc1L2luaXQuYwpAQCAtMTcxLDcgKzE3MSwy
MyBAQCBzdGF0aWMgdm9pZCBncnViX2NsYWltX2hlYXAgKHZvaWQpCiAgICAgcmV0dXJuIDA7CiAg
IH0KIAotICBncnViX2F2YWlsYWJsZV9pdGVyYXRlIChoZWFwX2luaXQpOworICBpZiAoZ3J1Yl9p
ZWVlMTI3NV90ZXN0X2ZsYWcgKEdSVUJfSUVFRTEyNzVfRkxBR19DQU5OT1RfSU5URVJQUkVUKSkK
KyAgICB7CisgICAgICBncnViX2FkZHJfdCBhZGRyOworICAgICAgZ3J1Yl91aW50MzJfdCBsZW47
CisKKyAgICAgIGFkZHIgPSBIRUFQX01BWF9BRERSIC0gSEVBUF9NSU5fU0laRTsKKyAgICAgIGxl
biA9IEhFQVBfTUlOX1NJWkU7CisKKyAgICAgIGlmIChncnViX2NsYWltbWFwIChhZGRyLCBsZW4p
IDwgMCkKKyAgICAgICAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX09VVF9PRl9NRU1PUlks
CisgICAgICAgICAgICAgICAgICAgICAgICAgICAiRmFpbGVkIHRvIGNsYWltIGhlYXAgYXQgMHgl
bGx4LCBsZW4gMHglbGx4XG4iLAorICAgICAgICAgICAgICAgICAgICAgICAgICAgYWRkciwgbGVu
KTsKKworICAgICAgZ3J1Yl9tbV9pbml0X3JlZ2lvbiAoKHZvaWQgKikgYWRkciwgbGVuKTsKKyAg
ICB9CisgIGVsc2UKKyAgICBncnViX2F2YWlsYWJsZV9pdGVyYXRlIChoZWFwX2luaXQpOwogfQog
CiAjaWZkZWYgX19pMzg2X18KZGlmZiAtLWdpdCBhL3Rlcm0vaWVlZTEyNzUvb2Zjb25zb2xlLmMg
Yi90ZXJtL2llZWUxMjc1L29mY29uc29sZS5jCmluZGV4IDNiMjY5Y2UuLmI5MjA2YTggMTAwNjQ0
Ci0tLSBhL3Rlcm0vaWVlZTEyNzUvb2Zjb25zb2xlLmMKKysrIGIvdGVybS9pZWVlMTI3NS9vZmNv
bnNvbGUuYwpAQCAtMjg3LDggKzI4NywxMSBAQCBncnViX29mY29uc29sZV9nb3RveHkgKGdydWJf
dWludDhfdCB4LCBncnViX3VpbnQ4X3QgeSkKICAgZ3J1Yl9jdXJyX3ggPSB4OwogICBncnViX2N1
cnJfeSA9IHk7CiAKLSAgZ3J1Yl9zcHJpbnRmIChzLCAiXGVbJWQ7JWRIIiwgeSArIDEsIHggKyAx
KTsKLSAgZ3J1Yl9vZmNvbnNvbGVfd3JpdGVlc2MgKHMpOworICBpZiAoISBncnViX2llZWUxMjc1
X3Rlc3RfZmxhZyAoR1JVQl9JRUVFMTI3NV9GTEFHX05PX0FOU0kpKQorICAgIHsKKyAgICAgIGdy
dWJfc3ByaW50ZiAocywgIlxlWyVkOyVkSCIsIHkgKyAxLCB4ICsgMSk7CisgICAgICBncnViX29m
Y29uc29sZV93cml0ZWVzYyAocyk7CisgICAgfQogfQogCiBzdGF0aWMgdm9pZApAQCAtMjk3LDgg
KzMwMCwxMSBAQCBncnViX29mY29uc29sZV9jbHMgKHZvaWQpCiAgIC8qIENsZWFyIHRoZSBzY3Jl
ZW4uICBVc2luZyBzZXJpYWwgY29uc29sZSwgc2NyZWVuKDEpIG9ubHkgcmVjb2duaXplcyB0aGUK
ICAgICogQU5TSSBlc2NhcGUgc2VxdWVuY2UuICBVc2luZyB2aWRlbyBjb25zb2xlLCBBcHBsZSBP
cGVuIEZpcm13YXJlICh2ZXJzaW9uCiAgICAqIDMuMS4xKSBvbmx5IHJlY29nbml6ZXMgdGhlIGxp
dGVyYWwgXkwuICBTbyB1c2UgYm90aC4gICovCi0gIGdydWJfb2Zjb25zb2xlX3dyaXRlZXNjICgi
DFxlWzJKIik7Ci0gIGdydWJfZ290b3h5ICgwLCAwKTsKKyAgaWYgKCEgZ3J1Yl9pZWVlMTI3NV90
ZXN0X2ZsYWcgKEdSVUJfSUVFRTEyNzVfRkxBR19OT19BTlNJKSkKKyAgICB7CisgICAgICBncnVi
X29mY29uc29sZV93cml0ZWVzYyAoIgxcZVsySiIpOworICAgICAgZ3J1Yl9nb3RveHkgKDAsIDAp
OworICAgIH0KIH0KIAogc3RhdGljIHZvaWQK
------=_Part_8489_8893779.1213717476669--


