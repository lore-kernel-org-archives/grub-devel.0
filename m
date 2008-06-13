Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K78Ai-0008UO-Tz
	for mharc-grub-devel@gnu.org; Fri, 13 Jun 2008 08:14:24 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K78Ag-0008UI-Uo
	for grub-devel@gnu.org; Fri, 13 Jun 2008 08:14:22 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K78Ae-0008U4-Ih
	for grub-devel@gnu.org; Fri, 13 Jun 2008 08:14:21 -0400
Received: from [199.232.76.173] (port=44658 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K78Ae-0008U1-F4
	for grub-devel@gnu.org; Fri, 13 Jun 2008 08:14:20 -0400
Received: from ti-out-0910.google.com ([209.85.142.185]:11202)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K78Ae-0004H7-4e
	for grub-devel@gnu.org; Fri, 13 Jun 2008 08:14:20 -0400
Received: by ti-out-0910.google.com with SMTP id u5so1250660tia.10
	for <grub-devel@gnu.org>; Fri, 13 Jun 2008 05:14:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type:references;
	bh=idNTDTkcGuh/t+KSwnjJ4to/gR0Zi5frX/Bav95b6j8=;
	b=ISFZBRSrACxI8QHLPGYqpipDPQtkHQBnqObC/7731aTRYdQs1cbSbfDiDSRnbkmhNK
	IRXbqp3cwAa7yW8UNyy3ZPNRpqKc1wf23A943wgv2KtdgSdZWVZ4Zpr0SH8qQXBrRqCT
	j6YRSnO0uBTqbkTI+jO6CqqgjrdNxe8bR/axM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:references;
	b=w7PYl2wV7SYsBNX03gZnyKVlTtSUw+A1eB81V7J3uAKe+Am7mQ6oWOAERjp5whIF0V
	wCj0DihXLoQiX+ZGGRPxteJTWO5gkZmhR8J90jB9BgZ2D6LgroCGZ+MOrJiSiOqM4lRW
	z4jVJHuQfu5eVvngJC1eP/lQ6vhNNxUDYe9+k=
Received: by 10.110.15.19 with SMTP id 19mr1641289tio.42.1213359257997;
	Fri, 13 Jun 2008 05:14:17 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Fri, 13 Jun 2008 05:14:17 -0700 (PDT)
Message-ID: <ca0f59980806130514l58dfb104mdce83215edc5f7b2@mail.gmail.com>
Date: Fri, 13 Jun 2008 20:14:17 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <ca0f59980806130301s56702173m9873c22d0d2f1c0a@mail.gmail.com>
MIME-Version: 1.0
Content-Type: multipart/mixed; 
	boundary="----=_Part_12528_6688488.1213359257992"
References: <ca0f59980806130205g1d54b349o5e110ba6ab57bb13@mail.gmail.com>
	<ca0f59980806130301s56702173m9873c22d0d2f1c0a@mail.gmail.com>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Some concern about the journal support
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
X-List-Received-Date: Fri, 13 Jun 2008 12:14:23 -0000

------=_Part_12528_6688488.1213359257992
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

On Fri, Jun 13, 2008 at 6:01 PM, Bean <bean123ch@gmail.com> wrote:
> On Fri, Jun 13, 2008 at 5:05 PM, Bean <bean123ch@gmail.com> wrote:
>> Hi,
>>
>> I think we need to disable journal sometimes. Tools like grub-setup
>> and grub-install is run in an active system, that means sectors could
>> easily end up in the journal. However, journal is a temperately
>> buffer, space can be reused after a while. In this case, we should
>> bypass the journal and access the underlying file system directly.
>> Perhaps we can use a variable like no_journal to control the journal
>> support, any suggestions ?
>
> More thoughts about this issue. I think the problem is in the
> read_hook. If we're just reading, it make no difference whether it's
> from journal or real location, however, if the read_hook is not empty,
> we also need to pass the sector location to upper layer. Perhaps we
> can disable journal when the read hook is not null ?

Hi,

This patch should fix the above problem.

-- 
Bean

------=_Part_12528_6688488.1213359257992
Content-Type: text/x-diff; name=e1.diff
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fheqq6g60
Content-Disposition: attachment; filename=e1.diff

ZGlmZiAtLWdpdCBhL2ZzL2V4dDIuYyBiL2ZzL2V4dDIuYwppbmRleCAxODRiOTczLi4wYjk2OTA5
IDEwMDY0NAotLS0gYS9mcy9leHQyLmMKKysrIGIvZnMvZXh0Mi5jCkBAIC0zMTgsNyArMzE4LDcg
QEAgZ3J1Yl9leHQyX3JlYWRfYmxvY2sgKGdydWJfZnNoZWxwX25vZGVfdCBub2RlLCBncnViX2Rp
c2tfYWRkcl90IGZpbGVibG9jaykKICAgICAgIGJsa25yID0gLTE7CiAgICAgfQogCi0gIHJldHVy
biBncnViX2ZzaGVscF9tYXBfYmxvY2sgKGRhdGEtPmpvdXJuYWwsIGJsa25yKTsKKyAgcmV0dXJu
IGJsa25yOwogfQogCiAvKiBSZWFkIExFTiBieXRlcyBmcm9tIHRoZSBmaWxlIGRlc2NyaWJlZCBi
eSBEQVRBIHN0YXJ0aW5nIHdpdGggYnl0ZQpAQCAtMzI5LDcgKzMyOSw4IEBAIGdydWJfZXh0Ml9y
ZWFkX2ZpbGUgKGdydWJfZnNoZWxwX25vZGVfdCBub2RlLAogCQkJCQl1bnNpZ25lZCBvZmZzZXQs
IHVuc2lnbmVkIGxlbmd0aCksCiAJCSAgICAgaW50IHBvcywgZ3J1Yl9zaXplX3QgbGVuLCBjaGFy
ICpidWYpCiB7Ci0gIHJldHVybiBncnViX2ZzaGVscF9yZWFkX2ZpbGUgKG5vZGUtPmRhdGEtPmRp
c2ssIG5vZGUsIHJlYWRfaG9vaywKKyAgcmV0dXJuIGdydWJfZnNoZWxwX3JlYWRfam91ciAobm9k
ZS0+ZGF0YS0+am91cm5hbCwKKwkJCQlub2RlLT5kYXRhLT5kaXNrLCBub2RlLCByZWFkX2hvb2ss
CiAJCQkJcG9zLCBsZW4sIGJ1ZiwgZ3J1Yl9leHQyX3JlYWRfYmxvY2ssCiAJCQkJbm9kZS0+aW5v
ZGUuc2l6ZSwKIAkJCQlMT0cyX0VYVDJfQkxPQ0tfU0laRSAobm9kZS0+ZGF0YSkpOwpkaWZmIC0t
Z2l0IGEvZnMvZnNoZWxwLmMgYi9mcy9mc2hlbHAuYwppbmRleCAyZmFlMDY1Li4yM2EwMTllIDEw
MDY0NAotLS0gYS9mcy9mc2hlbHAuYworKysgYi9mcy9mc2hlbHAuYwpAQCAtMjY5LDYgKzI2OSwy
MSBAQCBncnViX2ZzaGVscF9yZWFkX2ZpbGUgKGdydWJfZGlza190IGRpc2ssIGdydWJfZnNoZWxw
X25vZGVfdCBub2RlLAogICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgZ3J1Yl9kaXNrX2FkZHJfdCBibG9jayksCiAJCSAgICAgICBncnViX29mZl90
IGZpbGVzaXplLCBpbnQgbG9nMmJsb2Nrc2l6ZSkKIHsKKyAgcmV0dXJuIGdydWJfZnNoZWxwX3Jl
YWRfam91ciAoMCwgZGlzaywgbm9kZSwgcmVhZF9ob29rLCBwb3MsIGxlbiwgYnVmLCBnZXRfYmxv
Y2ssCisgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIGZpbGVzaXplLCBsb2cyYmxvY2tz
aXplKTsKK30KKworZ3J1Yl9zc2l6ZV90CitncnViX2ZzaGVscF9yZWFkX2pvdXIgKGdydWJfZnNo
ZWxwX2pvdXJuYWxfdCBsb2csCisJCSAgICAgICBncnViX2Rpc2tfdCBkaXNrLCBncnViX2ZzaGVs
cF9ub2RlX3Qgbm9kZSwKKwkJICAgICAgIHZvaWQgTkVTVEVEX0ZVTkNfQVRUUiAoKnJlYWRfaG9v
aykgKGdydWJfZGlza19hZGRyX3Qgc2VjdG9yLAorICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICB1bnNpZ25lZCBvZmZzZXQsCisgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHVuc2ln
bmVkIGxlbmd0aCksCisJCSAgICAgICBncnViX29mZl90IHBvcywgZ3J1Yl9zaXplX3QgbGVuLCBj
aGFyICpidWYsCisJCSAgICAgICBncnViX2Rpc2tfYWRkcl90ICgqZ2V0X2Jsb2NrKSAoZ3J1Yl9m
c2hlbHBfbm9kZV90IG5vZGUsCisgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICBncnViX2Rpc2tfYWRkcl90IGJsb2NrKSwKKwkJICAgICAgIGdydWJf
b2ZmX3QgZmlsZXNpemUsIGludCBsb2cyYmxvY2tzaXplKQorewogICBncnViX2Rpc2tfYWRkcl90
IGksIGJsb2NrY250OwogICBpbnQgYmxvY2tzaXplID0gMSA8PCAobG9nMmJsb2Nrc2l6ZSArIEdS
VUJfRElTS19TRUNUT1JfQklUUyk7CiAKQEAgLTMxNCw2ICszMjksOCBAQCBncnViX2ZzaGVscF9y
ZWFkX2ZpbGUgKGdydWJfZGlza190IGRpc2ssIGdydWJfZnNoZWxwX25vZGVfdCBub2RlLAogICAg
ICAgaWYgKGJsa25yKQogCXsKIAkgIGRpc2stPnJlYWRfaG9vayA9IHJlYWRfaG9vazsJICAKKwkg
IGlmICghIHJlYWRfaG9vaykKKwkgICAgYmxrbnIgPSBncnViX2ZzaGVscF9tYXBfYmxvY2sgKGxv
ZywgYmxrbnIpOwogCiAJICBncnViX2Rpc2tfcmVhZCAoZGlzaywgYmxrbnIsIHNraXBmaXJzdCwK
IAkJCSAgYmxvY2tlbmQsIGJ1Zik7CmRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvZnNoZWxwLmgg
Yi9pbmNsdWRlL2dydWIvZnNoZWxwLmgKaW5kZXggODQ3Zjc4ZS4uZGE3MGU0ZSAxMDA2NDQKLS0t
IGEvaW5jbHVkZS9ncnViL2ZzaGVscC5oCisrKyBiL2luY2x1ZGUvZ3J1Yi9mc2hlbHAuaApAQCAt
MTA4LDYgKzEwOCwxNyBAQCBFWFBPUlRfRlVOQyhncnViX2ZzaGVscF9yZWFkX2ZpbGUpIChncnVi
X2Rpc2tfdCBkaXNrLCBncnViX2ZzaGVscF9ub2RlX3Qgbm9kZSwKICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBncnViX2Rp
c2tfYWRkcl90IGJsb2NrKSwKIAkJCQkgICAgZ3J1Yl9vZmZfdCBmaWxlc2l6ZSwgaW50IGxvZzJi
bG9ja3NpemUpOwogCitncnViX3NzaXplX3QKK0VYUE9SVF9GVU5DKGdydWJfZnNoZWxwX3JlYWRf
am91cikgKGdydWJfZnNoZWxwX2pvdXJuYWxfdCBsb2csCisJCQkJICAgIGdydWJfZGlza190IGRp
c2ssIGdydWJfZnNoZWxwX25vZGVfdCBub2RlLAorCQkJCSAgICB2b2lkIE5FU1RFRF9GVU5DX0FU
VFIgKCpyZWFkX2hvb2spIChncnViX2Rpc2tfYWRkcl90IHNlY3RvciwKKyAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
IHVuc2lnbmVkIG9mZnNldCwKKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHVuc2lnbmVkIGxlbmd0aCksCisJCQkJ
ICAgIGdydWJfb2ZmX3QgcG9zLCBncnViX3NpemVfdCBsZW4sIGNoYXIgKmJ1ZiwKKwkJCQkgICAg
Z3J1Yl9kaXNrX2FkZHJfdCAoKmdldF9ibG9jaykgKGdydWJfZnNoZWxwX25vZGVfdCBub2RlLAor
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgIGdydWJfZGlza19hZGRyX3QgYmxvY2spLAorCQkJCSAgICBncnViX29mZl90IGZp
bGVzaXplLCBpbnQgbG9nMmJsb2Nrc2l6ZSk7CisKIHVuc2lnbmVkIGludAogRVhQT1JUX0ZVTkMo
Z3J1Yl9mc2hlbHBfbG9nMmJsa3NpemUpICh1bnNpZ25lZCBpbnQgYmxrc2l6ZSwKIAkJCQkgICAg
ICB1bnNpZ25lZCBpbnQgKnBvdyk7Cg==
------=_Part_12528_6688488.1213359257992--


