Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RtsyO-0002YR-5H
	for mharc-grub-devel@gnu.org; Sat, 04 Feb 2012 22:41:04 -0500
Received: from eggs.gnu.org ([140.186.70.92]:60836)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dajhorn@vanadac.com>) id 1RtsyL-0002YL-68
	for grub-devel@gnu.org; Sat, 04 Feb 2012 22:41:02 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dajhorn@vanadac.com>) id 1RtsyJ-0006pG-DL
	for grub-devel@gnu.org; Sat, 04 Feb 2012 22:41:01 -0500
Received: from mail-iy0-f169.google.com ([209.85.210.169]:54363)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dajhorn@vanadac.com>) id 1RtsyJ-0006p4-6O
	for grub-devel@gnu.org; Sat, 04 Feb 2012 22:40:59 -0500
Received: by iagz16 with SMTP id z16so8748702iag.0
	for <grub-devel@gnu.org>; Sat, 04 Feb 2012 19:40:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vanadac.com; s=google;
	h=mime-version:x-originating-ip:in-reply-to:references:date
	:message-id:subject:from:to:cc:content-type;
	bh=XTE34qp/sTXRClGtjeGthAnW9IrnBMmtj+RmsN+tkPo=;
	b=OZsNSTzQXaZHrPINVcumgXLluYjodKdskOx9pb4uM064G7DJY/qRC1ZQeTmDxV/HfW
	uX1g34ud7EyKSOkXys8fV4p+qYzQb1a5TP2DU0M+bZxjHT0+gk/zl3/LcSiR/tioiXLI
	jnRY0OiYq+IKENovQHs2mi3DDXh8NcLYfDNk8=
MIME-Version: 1.0
Received: by 10.50.236.67 with SMTP id us3mr4637909igc.14.1328413257689; Sat,
	04 Feb 2012 19:40:57 -0800 (PST)
Received: by 10.50.34.225 with HTTP; Sat, 4 Feb 2012 19:40:57 -0800 (PST)
X-Originating-IP: [99.74.253.20]
In-Reply-To: <4F2DB2FB.5090309@gentoo.org>
References: <4F2D8D69.8040101@gentoo.org> <4F2D8FD8.40604@gmail.com>
	<4F2D9912.5040702@gentoo.org> <4F2DB2FB.5090309@gentoo.org>
Date: Sat, 4 Feb 2012 21:40:57 -0600
Message-ID: <CAPbcu1MrfnogN54iJzDMkRgj9at_bv-uy2yfn6YPDBb9JpRCMw@mail.gmail.com>
Subject: Re: [MERGE] Add a --disable-zfs configure flag.
From: Darik Horn <dajhorn@vanadac.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=14dae9340ba956eb8304b82f50db
X-Gm-Message-State: ALoCoQnHHLdN84SkxeKbW/CILovE3HsEqmHr6p9hygK4KaNJTcsUxNvBcvi9GOKjimK3L9whmNnp
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.210.169
Cc: Mike Gilbert <floppym@gentoo.org>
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
X-List-Received-Date: Sun, 05 Feb 2012 03:41:02 -0000

--14dae9340ba956eb8304b82f50db
Content-Type: text/plain; charset=ISO-8859-1

On Sat, Feb 4, 2012 at 16:36, Mike Gilbert <floppym@gentoo.org> wrote:
>
> 1. grub's configure is failing to detect libnvpair due to some breakage
> upstream. See https://github.com/zfsonlinux/zfs/issues/560 .
>

Please try the attached patch, which should fix this build failure on
Gentoo. Remember to run ./autogen.sh after applying the patch.

The same patch is posted to your Github ticket.

-- 
Darik Horn <dajhorn@vanadac.com>

--14dae9340ba956eb8304b82f50db
Content-Type: text/x-patch; charset=US-ASCII; 
	name="0001-Let-libnvpair-be-linked-independently-of-libzfs.patch"
Content-Disposition: attachment; 
	filename="0001-Let-libnvpair-be-linked-independently-of-libzfs.patch"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_gy9ispzq1

RnJvbSAzNDgzYjY3ZGFlODVhYzFmMDM5NjEzODY2YzU2YjUxZjYzNGZhZWI3IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBEYXJpayBIb3JuIDxkYWpob3JuQHZhbmFkYWMuY29tPgpEYXRl
OiBTYXQsIDQgRmViIDIwMTIgMjA6NTQ6NDMgLTA2MDAKU3ViamVjdDogW1BBVENIXSBMZXQgbGli
bnZwYWlyIGJlIGxpbmtlZCBpbmRlcGVuZGVudGx5IG9mIGxpYnpmcy4KCkF1dG9jb25mIHdpbGwg
ZmFpbCB0byBkZXRlY3QgdGhlIFpvTCBsaWJudnBhaXIgb24gc3lzdGVtcyB0aGF0IGRvIG5vdApp
bXBsaWNpdGx5IGxpbmsgbGlicmFyeSBydW50aW1lIGRlcGVuZGVuY2llcywgd2hpY2ggaXMgYW55
dGhpbmcgdGhhdApoYXMgdGhlIEdDQyA0LjUgRENPIHVwZGF0ZS4KCkJ1aWxkIGxpYnV1dGlsIGJl
Zm9yZSBsaWJudnBhaXIsIGFuZCBwdXQgaXQgb24gdGhlIHRoZSBMREFERCBsaW5lIG9mCnRoZSBs
aWJudnBhaXIgYXV0b21ha2UgdGVtcGxhdGUuCgpDbG9zZXM6ICM1NjAKLS0tCiBsaWIvTWFrZWZp
bGUuYW0gICAgICAgICAgIHwgICAgMiArLQogbGliL2xpYm52cGFpci9NYWtlZmlsZS5hbSB8ICAg
IDMgKysrCiAyIGZpbGVzIGNoYW5nZWQsIDQgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbnMoLSkK
CmRpZmYgLS1naXQgYS9saWIvTWFrZWZpbGUuYW0gYi9saWIvTWFrZWZpbGUuYW0KaW5kZXggNTFh
OGFiZC4uMDkxMzlkNSAxMDA2NDQKLS0tIGEvbGliL01ha2VmaWxlLmFtCisrKyBiL2xpYi9NYWtl
ZmlsZS5hbQpAQCAtNCw0ICs0LDQgQEAgU1VCRElSUyA9IGxpYnNwbCBsaWJhdmwgbGliZWZpIGxp
YnNoYXJlIGxpYnVuaWNvZGUKIAogIyBUaGVzZSBmb3VyIGxpYnJhcmllcywgd2hpY2ggYXJlIGlu
c3RhbGxlZCBhcyB0aGUgZmluYWwgYnVpbGQgcHJvZHVjdCwKICMgaW5jb3Jwb3JhdGUgdGhlIGZp
dmUgY29udmVuaWVuY2UgbGlicmFyaWVzIGdpdmVuIGFib3ZlLgotU1VCRElSUyArPSBsaWJudnBh
aXIgbGlidXV0aWwgbGlienBvb2wgbGliemZzCitTVUJESVJTICs9IGxpYnV1dGlsIGxpYm52cGFp
ciBsaWJ6cG9vbCBsaWJ6ZnMKZGlmZiAtLWdpdCBhL2xpYi9saWJudnBhaXIvTWFrZWZpbGUuYW0g
Yi9saWIvbGlibnZwYWlyL01ha2VmaWxlLmFtCmluZGV4IGIwY2Y4YWQuLjQ2N2Y0NjEgMTAwNjQ0
Ci0tLSBhL2xpYi9saWJudnBhaXIvTWFrZWZpbGUuYW0KKysrIGIvbGliL2xpYm52cGFpci9NYWtl
ZmlsZS5hbQpAQCAtMTQsNiArMTQsOSBAQCBsaWJudnBhaXJfbGFfU09VUkNFUyA9IFwKIAkkKHRv
cF9zcmNkaXIpL21vZHVsZS9udnBhaXIvbnZwYWlyX2FsbG9jX2ZpeGVkLmMgXAogCSQodG9wX3Ny
Y2RpcikvbW9kdWxlL252cGFpci9udnBhaXIuYwogCitsaWJudnBhaXJfbGFfTElCQUREID0gXAor
ICAgICAgICAkKHRvcF9idWlsZGRpcikvbGliL2xpYnV1dGlsL2xpYnV1dGlsLmxhCisKIGxpYm52
cGFpcl9sYV9MREZMQUdTID0gLXZlcnNpb24taW5mbyAxOjE6MAogCiBFWFRSQV9ESVNUID0gXAot
LSAKMS43LjUuNAoK
--14dae9340ba956eb8304b82f50db--

