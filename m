Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KDGH5-0003uB-79
	for mharc-grub-devel@gnu.org; Mon, 30 Jun 2008 06:06:19 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KDGH0-0003t5-QH
	for grub-devel@gnu.org; Mon, 30 Jun 2008 06:06:14 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KDGGz-0003sb-GY
	for grub-devel@gnu.org; Mon, 30 Jun 2008 06:06:14 -0400
Received: from [199.232.76.173] (port=59541 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KDGGy-0003sV-Sf
	for grub-devel@gnu.org; Mon, 30 Jun 2008 06:06:12 -0400
Received: from po-out-1718.google.com ([72.14.252.153]:38889)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KDGGy-000305-7n
	for grub-devel@gnu.org; Mon, 30 Jun 2008 06:06:12 -0400
Received: by po-out-1718.google.com with SMTP id c31so3577801poi.1
	for <grub-devel@gnu.org>; Mon, 30 Jun 2008 03:06:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type:references;
	bh=FAiYPClED5LDQTfFO+iYsiQZCMH/d+qoNSvlPiMjUiE=;
	b=nyGcARNv8T2cJmVS9hy1sqKnzm3wB8nmTYftNPj4J3P0/5E+oYdm3h+vu+3Rq2Eveb
	Xy7J08FR0uh8W59XlpfnSgRgcAncyuw1JwLmZS3uirCcMk+4fAVk7rO4iOPOKWDri5lC
	XAvsJpJONsxq7XvaaajAYhPeO9Zdol5glzPSE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:references;
	b=inXNnpZIpywIitEFcFoGx4GwWUY5M1yc5iyxVD5or8UdwrEVxdjNDy/1+ZiIHeIMOE
	E7zMVIJBJfzuoyLnxmfMFT7Puea/MRTS3O1IisTrIwDp1VLE8xSUBPzg8kpCl+rHM9KE
	mcGfel84HTNJwmyWeGzYJXMG97VCGkLON5OIM=
Received: by 10.110.84.3 with SMTP id h3mr4308901tib.48.1214820369308;
	Mon, 30 Jun 2008 03:06:09 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Mon, 30 Jun 2008 03:06:09 -0700 (PDT)
Message-ID: <ca0f59980806300306i636b51ffk9906b37a510832f2@mail.gmail.com>
Date: Mon, 30 Jun 2008 18:06:09 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <ca0f59980806241311q5f5448a4i701772b76fab1299@mail.gmail.com>
MIME-Version: 1.0
Content-Type: multipart/mixed; 
	boundary="----=_Part_8144_19497738.1214820369329"
References: <ca0f59980806241311q5f5448a4i701772b76fab1299@mail.gmail.com>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Loading windows in macbook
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
X-List-Received-Date: Mon, 30 Jun 2008 10:06:15 -0000

------=_Part_8144_19497738.1214820369329
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi,

Oh, actually a20 of macbook can be disabled with fast a20 port 92.
However, the current a20 code do the keyboard controller test before
trying port 92, which cause it to hang. To fix it, I only need to
adjust the order of tests.

-- 
Bean

------=_Part_8144_19497738.1214820369329
Content-Type: text/x-diff; name=a20_2.diff
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fi2wmbs20
Content-Disposition: attachment; filename=a20_2.diff

ZGlmZiAtLWdpdCBhL2tlcm4vaTM4Ni9wYy9zdGFydHVwLlMgYi9rZXJuL2kzODYvcGMvc3RhcnR1
cC5TCmluZGV4IDk1NDI5NzguLjk3NTI4MjggMTAwNjQ0Ci0tLSBhL2tlcm4vaTM4Ni9wYy9zdGFy
dHVwLlMKKysrIGIva2Vybi9pMzg2L3BjL3N0YXJ0dXAuUwpAQCAtMzY4LDkgKzM2OCwzMiBAQCBn
YXRlX2EyMF90cnlfYmlvczoKIAlwb3BsCSVlYnAKIAljYWxsCWdhdGVfYTIwX2NoZWNrX3N0YXRl
CiAJY21wYgklYWwsICVkbAotCWpueglnYXRlX2EyMF90cnlfa2V5Ym9hcmRfY29udHJvbGxlcgor
CWpueglnYXRlX2EyMF90cnlfc3lzdGVtX2NvbnRyb2xfcG9ydF9hCiAJcmV0CiAJCitnYXRlX2Ey
MF90cnlfc3lzdGVtX2NvbnRyb2xfcG9ydF9hOgorCS8qCisJICogSW4gbWFjYm9vaywgdGhlIGtl
eWJvYXJkIHRlc3Qgd291bGQgaGFuZyB0aGUgbWFjaGluZSwgc28gd2UgbW92ZQorCSAqIHRoaXMg
Zm9yd2FyZC4KKwkgKi8KKwkvKiBmb3VydGgsIHRyeSB0aGUgc3lzdGVtIGNvbnRyb2wgcG9ydCBB
ICovCisJaW5iCSQweDkyCisJYW5kYgkkKH4weDAzKSwgJWFsCisJdGVzdGIJJWRsLCAlZGwKKwlq
egk2ZgorCW9yYgkkMHgwMiwgJWFsCis2OglvdXRiCSQweDkyCisKKwkvKiBXaGVuIHR1cm5pbmcg
b2ZmIEdhdGUgQTIwLCBkbyBub3QgY2hlY2sgdGhlIHN0YXRlIHN0cmljdGx5LAorCSAgIGJlY2F1
c2UgYSBmYWlsdXJlIGlzIG5vdCBmYXRhbCB1c3VhbGx5LCBhbmQgR2F0ZSBBMjAgaXMgYWx3YXlz
CisJICAgb24gc29tZSBtb2Rlcm4gbWFjaGluZXMuICAqLworCXRlc3RiCSVkbCwgJWRsCisJanoJ
N2YKKwljYWxsCWdhdGVfYTIwX2NoZWNrX3N0YXRlCisJY21wYgklYWwsICVkbAorCWpueglnYXRl
X2EyMF90cnlfa2V5Ym9hcmRfY29udHJvbGxlcgorNzoJcmV0CisKIGdhdGVfYTIwX2ZsdXNoX2tl
eWJvYXJkX2J1ZmZlcjoKIAlpbmIJJDB4NjQKIAlhbmRiCSQweDAyLCAlYWwKQEAgLTQwOSwyOCAr
NDMyLDkgQEAgZ2F0ZV9hMjBfdHJ5X2tleWJvYXJkX2NvbnRyb2xsZXI6CiAKIAljYWxsCWdhdGVf
YTIwX2NoZWNrX3N0YXRlCiAJY21wYgklYWwsICVkbAotCWpueglnYXRlX2EyMF90cnlfc3lzdGVt
X2NvbnRyb2xfcG9ydF9hCi0JcmV0Ci0KLWdhdGVfYTIwX3RyeV9zeXN0ZW1fY29udHJvbF9wb3J0
X2E6Ci0JLyogZm91cnRoLCB0cnkgdGhlIHN5c3RlbSBjb250cm9sIHBvcnQgQSAqLwotCWluYgkk
MHg5MgotCWFuZGIJJCh+MHgwMyksICVhbAotCXRlc3RiCSVkbCwgJWRsCi0JanoJNmYKLQlvcmIJ
JDB4MDIsICVhbAotNjoJb3V0YgkkMHg5MgotCi0JLyogV2hlbiB0dXJuaW5nIG9mZiBHYXRlIEEy
MCwgZG8gbm90IGNoZWNrIHRoZSBzdGF0ZSBzdHJpY3RseSwKLQkgICBiZWNhdXNlIGEgZmFpbHVy
ZSBpcyBub3QgZmF0YWwgdXN1YWxseSwgYW5kIEdhdGUgQTIwIGlzIGFsd2F5cwotCSAgIG9uIHNv
bWUgbW9kZXJuIG1hY2hpbmVzLiAgKi8KLQl0ZXN0YgklZGwsICVkbAotCWp6CTdmCQotCWNhbGwJ
Z2F0ZV9hMjBfY2hlY2tfc3RhdGUKLQljbXBiCSVhbCwgJWRsCiAJLyogZXZlcnl0aGluZyBmYWls
ZWQsIHNvIHJlc3RhcnQgZnJvbSB0aGUgYmVnaW5uaW5nICovCiAJam56CWdhdGVfYTIwX3RyeV9i
aW9zCi03OglyZXQKKwlyZXQKIAkKIGdhdGVfYTIwX2NoZWNrX3N0YXRlOgogCS8qIGl0ZXJhdGUg
dGhlIGNoZWNraW5nIGZvciBhIHdoaWxlICovCg==
------=_Part_8144_19497738.1214820369329--


