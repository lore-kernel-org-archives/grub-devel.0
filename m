Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K8en5-0005YK-Iy
	for mharc-grub-devel@gnu.org; Tue, 17 Jun 2008 13:16:19 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K8en3-0005Y6-1e
	for grub-devel@gnu.org; Tue, 17 Jun 2008 13:16:17 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K8en0-0005WL-9l
	for grub-devel@gnu.org; Tue, 17 Jun 2008 13:16:15 -0400
Received: from [199.232.76.173] (port=50054 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K8en0-0005W7-40
	for grub-devel@gnu.org; Tue, 17 Jun 2008 13:16:14 -0400
Received: from ti-out-0910.google.com ([209.85.142.189]:10247)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K8emz-0001qV-F3
	for grub-devel@gnu.org; Tue, 17 Jun 2008 13:16:14 -0400
Received: by ti-out-0910.google.com with SMTP id u5so1870888tia.10
	for <grub-devel@gnu.org>; Tue, 17 Jun 2008 10:16:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type:references;
	bh=Yt/nw6fEoieiZNszY1aFl0VMEqreXUdabf5mMQ6LKJk=;
	b=pDAhg3ZPsCIME9mBrHi5flm1I9tl5Ctze2fTXi93LWMI6cMPsJfq2uIc8b7pTDMu3v
	Mnw7HpIJBSSEnmbkMp88f9NRaxfXSYNHToJvpYZH0l1PLFtsXRp4qQVj8IAG4bu9/erM
	i+0s/Nxo1F6E160SiHRz4KvVrd+M/DUELraFk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:references;
	b=Yo48eNw53vG0gRjrbajK3EKuaNqSwHchUxASokknFjFyovojPVtPWiLuZzO2Usg6sg
	idetDh4IBMP1W1Fahp3ymxrMCzeU/Vsi24jSURna1TrE9uQFlYcaukBdieQTtS4n5T0W
	mnNGjHfqiy950AElY/1nQCmHES9hZUrcsLgIw=
Received: by 10.110.41.17 with SMTP id o17mr5586977tio.18.1213722970746;
	Tue, 17 Jun 2008 10:16:10 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Tue, 17 Jun 2008 10:16:10 -0700 (PDT)
Message-ID: <ca0f59980806171016h3b000fb3qf35b445b69d5d9b4@mail.gmail.com>
Date: Wed, 18 Jun 2008 01:16:10 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <1213718532.11567.28.camel@dv>
MIME-Version: 1.0
Content-Type: multipart/mixed; 
	boundary="----=_Part_8971_32338468.1213722970738"
References: <ca0f59980806170844g2e67b35bt5f76b732ee170d2e@mail.gmail.com>
	<1213718532.11567.28.camel@dv>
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
X-List-Received-Date: Tue, 17 Jun 2008 17:16:17 -0000

------=_Part_8971_32338468.1213722970738
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi,

This new patch uses a little trick to make the backspace key works, as
it's quite annoying not being able to delete character.

-- 
Bean

------=_Part_8971_32338468.1213722970738
Content-Type: text/x-diff; name=ohw_2.diff
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fhkr5e8f0
Content-Disposition: attachment; filename=ohw_2.diff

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
ZWUxMjc1L2luaXQuYwppbmRleCBiOGY0MTRiLi5kY2FhZmEyIDEwMDY0NAotLS0gYS9rZXJuL2ll
ZWUxMjc1L2luaXQuYworKysgYi9rZXJuL2llZWUxMjc1L2luaXQuYwpAQCAtMTcxLDcgKzE3MSwy
NiBAQCBzdGF0aWMgdm9pZCBncnViX2NsYWltX2hlYXAgKHZvaWQpCiAgICAgcmV0dXJuIDA7CiAg
IH0KIAotICBncnViX2F2YWlsYWJsZV9pdGVyYXRlIChoZWFwX2luaXQpOworICBpZiAoZ3J1Yl9p
ZWVlMTI3NV90ZXN0X2ZsYWcgKEdSVUJfSUVFRTEyNzVfRkxBR19DQU5OT1RfSU5URVJQUkVUKSkK
KyAgICB7CisgICAgICBncnViX2FkZHJfdCBhZGRyOworICAgICAgZ3J1Yl91aW50MzJfdCBsZW47
CisKKyAgICAgIGFkZHIgPSBIRUFQX01BWF9BRERSIC0gSEVBUF9NSU5fU0laRTsKKyAgICAgIGxl
biA9IEhFQVBfTUlOX1NJWkU7CisKKyAgICAgIGlmIChncnViX2NsYWltbWFwIChhZGRyLCBsZW4p
IDwgMCkKKyAgICAgICAgeworICAgICAgICAgIGdydWJfZXJyb3IgKEdSVUJfRVJSX09VVF9PRl9N
RU1PUlksCisgICAgICAgICAgICAgICAgICAgICAgIkZhaWxlZCB0byBjbGFpbSBoZWFwIGF0IDB4
JWxseCwgbGVuIDB4JWxseFxuIiwKKyAgICAgICAgICAgICAgICAgICAgICBhZGRyLCBsZW4pOwor
ICAgICAgICAgIHJldHVybjsKKyAgICAgICAgfQorCisgICAgICBncnViX21tX2luaXRfcmVnaW9u
ICgodm9pZCAqKSBhZGRyLCBsZW4pOworICAgIH0KKyAgZWxzZQorICAgIGdydWJfYXZhaWxhYmxl
X2l0ZXJhdGUgKGhlYXBfaW5pdCk7CiB9CiAKICNpZmRlZiBfX2kzODZfXwpkaWZmIC0tZ2l0IGEv
dGVybS9pZWVlMTI3NS9vZmNvbnNvbGUuYyBiL3Rlcm0vaWVlZTEyNzUvb2Zjb25zb2xlLmMKaW5k
ZXggM2IyNjljZS4uOWFmNDMyNyAxMDA2NDQKLS0tIGEvdGVybS9pZWVlMTI3NS9vZmNvbnNvbGUu
YworKysgYi90ZXJtL2llZWUxMjc1L29mY29uc29sZS5jCkBAIC02Myw2ICs2Myw5IEBAIHN0YXRp
YyBpbnQgYmdjb2xvciA9IDA7CiBzdGF0aWMgdm9pZAogZ3J1Yl9vZmNvbnNvbGVfd3JpdGVlc2Mg
KGNvbnN0IGNoYXIgKnN0cikKIHsKKyAgaWYgKGdydWJfaWVlZTEyNzVfdGVzdF9mbGFnIChHUlVC
X0lFRUUxMjc1X0ZMQUdfTk9fQU5TSSkpCisgICAgcmV0dXJuOworCiAgIHdoaWxlICgqc3RyKQog
ICAgIHsKICAgICAgIGNoYXIgY2hyID0gKihzdHIrKyk7CkBAIC0yODQsMTEgKzI4NywyOCBAQCBz
dGF0aWMgdm9pZAogZ3J1Yl9vZmNvbnNvbGVfZ290b3h5IChncnViX3VpbnQ4X3QgeCwgZ3J1Yl91
aW50OF90IHkpCiB7CiAgIGNoYXIgc1sxMV07IC8qIDUgKyAzICsgMy4gICovCi0gIGdydWJfY3Vy
cl94ID0geDsKLSAgZ3J1Yl9jdXJyX3kgPSB5OwogCi0gIGdydWJfc3ByaW50ZiAocywgIlxlWyVk
OyVkSCIsIHkgKyAxLCB4ICsgMSk7Ci0gIGdydWJfb2Zjb25zb2xlX3dyaXRlZXNjIChzKTsKKyAg
aWYgKCEgZ3J1Yl9pZWVlMTI3NV90ZXN0X2ZsYWcgKEdSVUJfSUVFRTEyNzVfRkxBR19OT19BTlNJ
KSkKKyAgICB7CisgICAgICBncnViX2N1cnJfeCA9IHg7CisgICAgICBncnViX2N1cnJfeSA9IHk7
CisKKyAgICAgIGdydWJfc3ByaW50ZiAocywgIlxlWyVkOyVkSCIsIHkgKyAxLCB4ICsgMSk7Cisg
ICAgICBncnViX29mY29uc29sZV93cml0ZWVzYyAocyk7CisgICAgfQorICBlbHNlCisgICAgewor
ICAgICAgaWYgKCh5ID09IGdydWJfY3Vycl95KSAmJiAoeCA9PSBncnViX2N1cnJfeCAtIDEpKQor
ICAgICAgICB7CisgICAgICAgICAgY2hhciBjaHI7CisKKyAgICAgICAgICBjaHIgPSAnXGInOwor
ICAgICAgICAgIGdydWJfaWVlZTEyNzVfd3JpdGUgKHN0ZG91dF9paGFuZGxlLCAmY2hyLCAxLCAw
KTsKKyAgICAgICAgfQorCisgICAgICBncnViX2N1cnJfeCA9IHg7CisgICAgICBncnViX2N1cnJf
eSA9IHk7CisgICAgfQogfQogCiBzdGF0aWMgdm9pZAo=
------=_Part_8971_32338468.1213722970738--


