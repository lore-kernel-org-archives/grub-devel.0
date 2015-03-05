Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YTeEm-0003Oj-4h
	for mharc-grub-devel@gnu.org; Thu, 05 Mar 2015 17:27:24 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38901)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1YTeEj-0003LW-AW
	for grub-devel@gnu.org; Thu, 05 Mar 2015 17:27:22 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1YTeEi-0000fJ-25
	for grub-devel@gnu.org; Thu, 05 Mar 2015 17:27:21 -0500
Received: from mail-ie0-x235.google.com ([2607:f8b0:4001:c03::235]:37236)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1YTeEh-0000ev-QZ
	for grub-devel@gnu.org; Thu, 05 Mar 2015 17:27:19 -0500
Received: by iebtr6 with SMTP id tr6so7653574ieb.4
	for <grub-devel@gnu.org>; Thu, 05 Mar 2015 14:27:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to:content-type;
	bh=NDPZQvPdtCLM07bkVBBlk2o7+5sEMKvonjNj01yjjxQ=;
	b=X8cGSwdwL76FaZjHzmfzSGYAuEE++2j9MdWXvz57T+vYRrOThRZcVIdwKbiDFKXdo2
	Hm4m8kolJHxQMTpJSsBQfh0/DdWK6a/AB/bkZcNWjGidf4IvWXawSFqonaT9i1O1zjy9
	CUVf23ixMgbH2X2+skRUTAI7sVd7pID00+G0d0j5Me37sSFX6BovqgQgLloqvL8FqY/p
	coRny5GhAm4QPmt3YHWYdeGIIRFdfRhUhbf4lPjM9u68tAbP6DlZKgGnyj9B0+Nxz0+v
	rs2OC9kmi3069Bh7SFUouIiIsYjdoGwNEyxYEwKRBCAZkPGhP5V8fB/e/N68yBmfz63B
	Xh9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:date:message-id:subject:from:to
	:content-type;
	bh=NDPZQvPdtCLM07bkVBBlk2o7+5sEMKvonjNj01yjjxQ=;
	b=OTMNWt1M38aiam0EpyXgAlXw2C85yiYDkv9IzENLJ/r+0UPD5iZfNEDAfsI9ACS48v
	U3mJv9kPsQg9EhmEhVeX1ECKzRg1J9Ya3cxO8WPhMTMTyJIrKKca79PYDYxdVtPwxhEo
	N+j5VohR6gHwPNZL52fTkqHHgPxweid+Z0Lx626Qq35Vcxt0FgEcZ/go/SRq+p4s63jn
	nF0Uec4bUNnUMpVAIatdgz5BJwssPrbq2tlEnqgIW0eqHu0K5fX1Bl5RoCroDolZO0gW
	3FTD09o3BMLjRt+NJY3lbsCwuwewgljc/b3njv36I1etacAGvWyV7qXvdV/kNYIQTbJp
	WttQ==
X-Gm-Message-State: ALoCoQl91iRVnhZ1cViBydONaC961OZUUNeeQBdUiIEcd/2c02YlNcW7Vj1emDUS2miTduphCL5u
MIME-Version: 1.0
X-Received: by 10.43.70.10 with SMTP id ye10mr6737839icb.66.1425594438691;
	Thu, 05 Mar 2015 14:27:18 -0800 (PST)
Received: by 10.64.149.7 with HTTP; Thu, 5 Mar 2015 14:27:18 -0800 (PST)
Date: Thu, 5 Mar 2015 14:27:18 -0800
Message-ID: <CADtfRCVbu=EtAVSKR0_Zb1yzz0f=HNFv+jsW=BOQ9hnmewGU7A@mail.gmail.com>
Subject: selecting the right python to use
From: Jonathan McCune <jonmccune@google.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=bcaec51b204d1d0fa30510921276
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4001:c03::235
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
X-List-Received-Date: Thu, 05 Mar 2015 22:27:22 -0000

--bcaec51b204d1d0fa30510921276
Content-Type: multipart/alternative; boundary=bcaec51b204d1d0f9e0510921274

--bcaec51b204d1d0f9e0510921274
Content-Type: text/plain; charset=UTF-8

Some installations have several python versions installed. This patch
allows the user to choose which one to use by setting $PYTHON, otherwise it
falls back to 'python'.

Signed-off-by: Jon McCune <jonmccune@google.com>

Thanks,
-Jon

--bcaec51b204d1d0f9e0510921274
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Some installations have several python versions insta=
lled. This patch allows the user to choose which one to use by setting $PYT=
HON, otherwise it falls back to &#39;python&#39;.</div><div><br></div><div>=
Signed-off-by: Jon McCune &lt;<a href=3D"mailto:jonmccune@google.com">jonmc=
cune@google.com</a>&gt;</div><div><br></div><div>Thanks,</div><div>-Jon</di=
v><div><br></div></div>

--bcaec51b204d1d0f9e0510921274--
--bcaec51b204d1d0fa30510921276
Content-Type: text/x-patch; charset=US-ASCII; name="python.diff"
Content-Disposition: attachment; filename="python.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: 14bea9f1260ab813dd71

QXV0aG9yOiBKb24gTWNDdW5lIDxqb25tY2N1bmVAZ29vZ2xlLmNvbT4KCiAgICBhdXRvZ2VuLnNo
OiBBbGxvdyBvdmVycmlkaW5nIHRoZSBweXRob24gdG8gYmUgdXNlZCBieSBzZXR0aW5nICRQWVRI
T04uCiAgICAKICAgIFNvbWUgaW5zdGFsbGF0aW9ucyBoYXZlIHNldmVyYWwgcHl0aG9uIHZlcnNp
b25zIGluc3RhbGxlZC4gQWxsb3cgdXNlcgogICAgdG8gY2hvb3NlIHdoaWNoIG9uZSB0byB1c2Ug
Ynkgc2V0dGluZyAkUFlUSE9OLgoKZGlmZiAtLWdpdCBhL0lOU1RBTEwgYi9JTlNUQUxMCmluZGV4
IDg0NmFjMzguLmU1YjA4MTEgMTAwNjQ0Ci0tLSBhL0lOU1RBTEwKKysrIGIvSU5TVEFMTApAQCAt
MTA0LDYgKzEwNCw5IEBAIFRoZSBzaW1wbGVzdCB3YXkgdG8gY29tcGlsZSB0aGlzIHBhY2thZ2Ug
aXM6CiAgIAogICAzLiBUeXBlIGAuL2F1dG9nZW4uc2gnLgogCisgICAgICogYXV0b2dlbi5zaCB1
c2VzIHB5dGhvbi4gQnkgZGVmYXVsdCBpbnZvY2F0aW9uIGlzICJweXRob24iIGJ1dCBjYW4gYmUK
KyAgICAgICBvdmVycmlkZW4gYnkgc2V0dGluZyB2YXJpYWJsZSAkUFlUSE9OLgorCiAgIDQuIFR5
cGUgYC4vY29uZmlndXJlJyB0byBjb25maWd1cmUgdGhlIHBhY2thZ2UgZm9yIHlvdXIgc3lzdGVt
LgogICAgICBJZiB5b3UncmUgdXNpbmcgYGNzaCcgb24gYW4gb2xkIHZlcnNpb24gb2YgU3lzdGVt
IFYsIHlvdSBtaWdodAogICAgICBuZWVkIHRvIHR5cGUgYHNoIC4vY29uZmlndXJlJyBpbnN0ZWFk
IHRvIHByZXZlbnQgYGNzaCcgZnJvbSB0cnlpbmcKZGlmZiAtLWdpdCBhL2F1dG9nZW4uc2ggYi9h
dXRvZ2VuLnNoCmluZGV4IDc0MjQ0MjguLjUwMjA0NTYgMTAwNzU1Ci0tLSBhL2F1dG9nZW4uc2gK
KysrIGIvYXV0b2dlbi5zaApAQCAtMiw2ICsyLDkgQEAKIAogc2V0IC1lCiAKKyMgU2V0ICR7UFlU
SE9OfSB0byBwbGFpbiAncHl0aG9uJyBpZiBub3Qgc2V0IGFscmVhZHkKKzogJHtQWVRIT046PXB5
dGhvbn0KKwogZXhwb3J0IExDX0NPTExBVEU9QwogdW5zZXQgTENfQUxMCiAKQEAgLTksMTAgKzEy
LDEwIEBAIGZpbmQgLiAtaW5hbWUgJyouW2NoXScgISAtaXBhdGggJy4vZ3J1Yi1jb3JlL2xpYi9s
aWJnY3J5cHQtZ3J1Yi8qJyAhIC1pcGF0aCAnLi9iCiBmaW5kIHV0aWwgLWluYW1lICcqLmluJyAh
IC1uYW1lIE1ha2VmaWxlLmluICB8c29ydCA+IHBvL1BPVEZJTEVTLXNoZWxsLmluCiAKIGVjaG8g
IkltcG9ydGluZyB1bmljb2RlLi4uIgotcHl0aG9uIHV0aWwvaW1wb3J0X3VuaWNvZGUucHkgdW5p
Y29kZS9Vbmljb2RlRGF0YS50eHQgdW5pY29kZS9CaWRpTWlycm9yaW5nLnR4dCB1bmljb2RlL0Fy
YWJpY1NoYXBpbmcudHh0IGdydWItY29yZS91bmlkYXRhLmMKKyR7UFlUSE9OfSB1dGlsL2ltcG9y
dF91bmljb2RlLnB5IHVuaWNvZGUvVW5pY29kZURhdGEudHh0IHVuaWNvZGUvQmlkaU1pcnJvcmlu
Zy50eHQgdW5pY29kZS9BcmFiaWNTaGFwaW5nLnR4dCBncnViLWNvcmUvdW5pZGF0YS5jCiAKIGVj
aG8gIkltcG9ydGluZyBsaWJnY3J5cHQuLi4iCi1weXRob24gdXRpbC9pbXBvcnRfZ2NyeS5weSBn
cnViLWNvcmUvbGliL2xpYmdjcnlwdC8gZ3J1Yi1jb3JlCiske1BZVEhPTn0gdXRpbC9pbXBvcnRf
Z2NyeS5weSBncnViLWNvcmUvbGliL2xpYmdjcnlwdC8gZ3J1Yi1jb3JlCiBzZWQgLW4gLWYgdXRp
bC9pbXBvcnRfZ2NyeXB0aC5zZWQgPCBncnViLWNvcmUvbGliL2xpYmdjcnlwdC9zcmMvZ2NyeXB0
LmguaW4gPiBpbmNsdWRlL2dydWIvZ2NyeXB0L2djcnlwdC5oCiBpZiBbIC1mIGluY2x1ZGUvZ3J1
Yi9nY3J5cHQvZzEwbGliLmggXTsgdGhlbgogICAgIHJtIGluY2x1ZGUvZ3J1Yi9nY3J5cHQvZzEw
bGliLmgKQEAgLTU0LDggKzU3LDggQEAgZm9yIGV4dHJhIGluIGNvbnRyaWIvKi9NYWtlZmlsZS5j
b3JlLmRlZjsgZG8KICAgZmkKIGRvbmUKIAotcHl0aG9uIGdlbnRwbC5weSAkVVRJTF9ERUZTID4g
TWFrZWZpbGUudXRpbC5hbQotcHl0aG9uIGdlbnRwbC5weSAkQ09SRV9ERUZTID4gZ3J1Yi1jb3Jl
L01ha2VmaWxlLmNvcmUuYW0KKyR7UFlUSE9OfSBnZW50cGwucHkgJFVUSUxfREVGUyA+IE1ha2Vm
aWxlLnV0aWwuYW0KKyR7UFlUSE9OfSBnZW50cGwucHkgJENPUkVfREVGUyA+IGdydWItY29yZS9N
YWtlZmlsZS5jb3JlLmFtCiAKIGZvciBleHRyYSBpbiBjb250cmliLyovTWFrZWZpbGUuY29tbW9u
OyBkbwogICBpZiB0ZXN0IC1lICIkZXh0cmEiOyB0aGVuCg==
--bcaec51b204d1d0fa30510921276--

