Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MfJnX-0007T6-JX
	for mharc-grub-devel@gnu.org; Sun, 23 Aug 2009 16:36:19 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MfJnV-0007Rc-MP
	for grub-devel@gnu.org; Sun, 23 Aug 2009 16:36:17 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MfJnR-0007Lk-Al
	for grub-devel@gnu.org; Sun, 23 Aug 2009 16:36:17 -0400
Received: from [199.232.76.173] (port=35239 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MfJnR-0007LX-2S
	for grub-devel@gnu.org; Sun, 23 Aug 2009 16:36:13 -0400
Received: from mail-ew0-f211.google.com ([209.85.219.211]:50814)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MfJnP-0008UD-Kg
	for grub-devel@gnu.org; Sun, 23 Aug 2009 16:36:12 -0400
Received: by ewy7 with SMTP id 7so1922141ewy.31
	for <grub-devel@gnu.org>; Sun, 23 Aug 2009 13:36:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=2YZXRl1IovH6KyGD6yRjIAlQVzg45anI1zZJaCtqlrM=;
	b=GZe1oxADCpno8E9qW0pnPSysGCwzk0FGcdo6I7i0SPblXeQ2pfzKOXZiuckuLpG5Yz
	Wzt2to3YFmVbcg2UEBPxHUOxq7ajLvIbu5Nb3UUc/EprXgNsF5vWX1NKqab+fbpXafSU
	wGyr9YWJzN5D3Quy3/tsWQQqqZ88gVBWWFduA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=SNrtQiDGeOEME2wWCq4NqqhuSBxHuEiqLNWatKEAU0rxaBCJWYH3s8xGGjNKe4tDwy
	IE00YpXY9bwDNVuogvC6ukktWto0O5sRdrnYaH1amWmnaVy0Sc69RihtVkNW3SoDg+HY
	vNYVHwRevb5phNqBO9FpHpPmD82vDcjHZr2Rc=
MIME-Version: 1.0
Received: by 10.210.126.11 with SMTP id y11mr3987443ebc.42.1251059770639; Sun, 
	23 Aug 2009 13:36:10 -0700 (PDT)
Date: Sun, 23 Aug 2009 22:36:10 +0200
Message-ID: <d7ead6de0908231336m4b8042y629550c9e7fd8e4@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=0015174c1c2238c47f0471d50d0b
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [PATCH] BSD fixes (make OpenBSD work again)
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
X-List-Received-Date: Sun, 23 Aug 2009 20:36:18 -0000

--0015174c1c2238c47f0471d50d0b
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git

--0015174c1c2238c47f0471d50d0b
Content-Type: text/plain; charset=US-ASCII; name="openbsd.diff"
Content-Disposition: attachment; filename="openbsd.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fyq8obom0

ZGlmZiAtLWdpdCBhL0NoYW5nZUxvZyBiL0NoYW5nZUxvZwppbmRleCBhMDA4NDJjLi5mMWEwNDQ3
IDEwMDY0NAotLS0gYS9DaGFuZ2VMb2cKKysrIGIvQ2hhbmdlTG9nCkBAIC0xLDUgKzEsMTkgQEAK
IDIwMDktMDgtMjMgIFZsYWRpbWlyIFNlcmJpbmVua28gIDxwaGNvZGVyQGdtYWlsLmNvbT4KIAor
CUZpeCBPcGVuQlNEIGFuZCBOZXRCU0Qgc3VwcG9ydC4KKworCSogaW5jbHVkZS9ncnViL2kzODYv
YnNkLmggKEdSVUJfQlNEX1RFTVBfQlVGRkVSKTogQ2hhbmdlIHRvIHJlc29sdmUKKwltZW1vcnkg
YWRkcmVzcyBjb25mbGljdC4KKwkoT1BFTkJTRF9NTUFQX0FDUEkpOiBOZXcgZGVmaW5pdGlvbi4K
KwkoT1BFTkJTRF9NTUFQX05WUyk6IExpa2V3aXNlLgorCSogbG9hZGVyL2kzODYvYnNkLmMgKGdy
dWJfb3BlbmJzZF9ib290KTogU3VwcG9ydCBPUEVOQlNEX01NQVBfQUNQSQorCWFuZCBPUEVOQlNE
X01NQVBfTlZTLgorCUFkZCBtZW1vcnkgbWFwIHRlcm1pbmF0b3IKKwlFeHBsaWNpdCBjYXN0IHdo
ZW4gY2FsbGluZyBncnViX3VuaXhfcmVhbF9ib290LgorCShncnViX25lYnNkX2Jvb3QpOiBFeHBs
aWNpdCBjYXN0IHdoZW4gY2FsbGluZyBncnViX3VuaXhfcmVhbF9ib290LgorCisyMDA5LTA4LTIz
ICBWbGFkaW1pciBTZXJiaW5lbmtvICA8cGhjb2RlckBnbWFpbC5jb20+CisKIAkqIGNvbW1hbmRz
L3NlYXJjaC5jIChzZWFyY2hfZnMpOiBUcnkgc2VhcmNoaW5nIHdpdGhvdXQgYXV0b2xvYWQgZmly
c3QuCiAJKiB1dGlsL2dydWItbWtjb25maWdfbGliLmluIChwcmVwYXJlX2dydWJfdG9fYWNjZXNz
X2RldmljZSk6IExvYWQKIAlmaWxlc3lzdGVtIG1vZHVsZSBleHBsaWNpdGx5IGZvciBmYXN0ZXIg
Ym9vdGluZy4KZGlmZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi9pMzg2L2JzZC5oIGIvaW5jbHVkZS9n
cnViL2kzODYvYnNkLmgKaW5kZXggMTE3ZWQ1Yy4uNTJjZmYyMyAxMDA2NDQKLS0tIGEvaW5jbHVk
ZS9ncnViL2kzODYvYnNkLmgKKysrIGIvaW5jbHVkZS9ncnViL2kzODYvYnNkLmgKQEAgLTI5LDcg
KzI5LDcgQEAgZW51bSBic2Rfa2VybmVsX3R5cGVzCiAgICAgS0VSTkVMX1RZUEVfTkVUQlNELAog
ICB9OwogCi0jZGVmaW5lIEdSVUJfQlNEX1RFTVBfQlVGRkVSCTB4NjgwMDAKKyNkZWZpbmUgR1JV
Ql9CU0RfVEVNUF9CVUZGRVIgICAweDgwMDAwCiAKICNkZWZpbmUgRlJFRUJTRF9SQl9BU0tOQU1F
CSgxIDw8IDApICAvKiBhc2sgZm9yIGZpbGUgbmFtZSB0byByZWJvb3QgZnJvbSAqLwogI2RlZmlu
ZSBGUkVFQlNEX1JCX1NJTkdMRSAgICAgICAoMSA8PCAxKSAgLyogcmVib290IHRvIHNpbmdsZSB1
c2VyIG9ubHkgKi8KQEAgLTE1Nyw2ICsxNTcsOCBAQCBzdHJ1Y3QgZ3J1Yl9vcGVuYnNkX2Jpb3Nf
bW1hcAogICBncnViX3VpbnQ2NF90IGxlbjsKICNkZWZpbmUJT1BFTkJTRF9NTUFQX0FWQUlMQUJM
RQkxCiAjZGVmaW5lCU9QRU5CU0RfTU1BUF9SRVNFUlZFRCAyCisjZGVmaW5lCU9QRU5CU0RfTU1B
UF9BQ1BJCTMKKyNkZWZpbmUJT1BFTkJTRF9NTUFQX05WUyAJNAogICBncnViX3VpbnQzMl90IHR5
cGU7CiB9OwogCmRpZmYgLS1naXQgYS9sb2FkZXIvaTM4Ni9ic2QuYyBiL2xvYWRlci9pMzg2L2Jz
ZC5jCmluZGV4IGQ1ZjY3N2EuLjJkNmZlNDggMTAwNjQ0Ci0tLSBhL2xvYWRlci9pMzg2L2JzZC5j
CisrKyBiL2xvYWRlci9pMzg2L2JzZC5jCkBAIC01NjgsNiArNTY4LDE0IEBAIGdydWJfb3BlbmJz
ZF9ib290ICh2b2lkKQogCSAgcG0tPnR5cGUgPSBPUEVOQlNEX01NQVBfQVZBSUxBQkxFOwogCSAg
YnJlYWs7CiAKKyAgICAgICAgY2FzZSBHUlVCX01BQ0hJTkVfTUVNT1JZX0FDUEk6CisJICBwbS0+
dHlwZSA9IE9QRU5CU0RfTU1BUF9BQ1BJOworCSAgYnJlYWs7CisKKyAgICAgICAgY2FzZSBHUlVC
X01BQ0hJTkVfTUVNT1JZX05WUzoKKwkgIHBtLT50eXBlID0gT1BFTkJTRF9NTUFQX05WUzsKKwkg
IGJyZWFrOworCiAJZGVmYXVsdDoKIAkgIHBtLT50eXBlID0gT1BFTkJTRF9NTUFQX1JFU0VSVkVE
OwogCSAgYnJlYWs7CkBAIC01ODMsNiArNTkxLDEyIEBAIGdydWJfb3BlbmJzZF9ib290ICh2b2lk
KQogICBwbSA9IChzdHJ1Y3QgZ3J1Yl9vcGVuYnNkX2Jpb3NfbW1hcCAqKSAocGEgKyAxKTsKICAg
Z3J1Yl9tbWFwX2l0ZXJhdGUgKGhvb2spOwogCisgIC8qIE1lbW9yeSBtYXAgdGVybWluYXRvci4g
ICovCisgIHBtLT5hZGRyID0gMDsKKyAgcG0tPmxlbiA9IDA7CisgIHBtLT50eXBlID0gMDsKKyAg
cG0rKzsKKwogICBwYS0+YmFfc2l6ZSA9IChjaGFyICopIHBtIC0gKGNoYXIgKikgcGE7CiAgIHBh
LT5iYV9uZXh0ID0gKHN0cnVjdCBncnViX29wZW5ic2RfYm9vdGFyZ3MgKikgcG07CiAgIHBhID0g
cGEtPmJhX25leHQ7CkBAIC01OTQsOCArNjA4LDggQEAgZ3J1Yl9vcGVuYnNkX2Jvb3QgKHZvaWQp
CiAJICAgICAocGFydCA8PCBPUEVOQlNEX0JfUEFSVFNISUZUKSk7CiAKICAgZ3J1Yl91bml4X3Jl
YWxfYm9vdCAoZW50cnksIGJvb3RmbGFncywgYm9vdGRldiwgT1BFTkJTRF9CT09UQVJHX0FQSVZF
UiwKLQkJICAgICAgIDAsIGdydWJfbW1hcF9nZXRfdXBwZXIgKCkgPj4gMTAsCi0JCSAgICAgICBn
cnViX21tYXBfZ2V0X2xvd2VyICgpID4+IDEwLAorCQkgICAgICAgMCwgKGdydWJfdWludDMyX3Qp
IChncnViX21tYXBfZ2V0X3VwcGVyICgpID4+IDEwKSwKKwkJICAgICAgIChncnViX3VpbnQzMl90
KSAoZ3J1Yl9tbWFwX2dldF9sb3dlciAoKSA+PiAxMCksCiAJCSAgICAgICAoY2hhciAqKSBwYSAt
IGJ1ZiwgYnVmKTsKIAogICAvKiBOb3QgcmVhY2hlZC4gICovCkBAIC02MjMsOCArNjM3LDggQEAg
Z3J1Yl9uZXRic2RfYm9vdCAodm9pZCkKICAgYm9vdGluZm8tPmJpX2RhdGFbMF0gPSByb290ZGV2
OwogCiAgIGdydWJfdW5peF9yZWFsX2Jvb3QgKGVudHJ5LCBib290ZmxhZ3MsIDAsIGJvb3RpbmZv
LAotCQkgICAgICAgMCwgZ3J1Yl9tbWFwX2dldF91cHBlciAoKSA+PiAxMCwKLQkJICAgICAgIGdy
dWJfbW1hcF9nZXRfbG93ZXIgKCkgPj4gMTApOworCQkgICAgICAgMCwgKGdydWJfdWludDMyX3Qp
IChncnViX21tYXBfZ2V0X3VwcGVyICgpID4+IDEwKSwKKwkJICAgICAgIChncnViX3VpbnQzMl90
KSAoZ3J1Yl9tbWFwX2dldF9sb3dlciAoKSA+PiAxMCkpOwogCiAgIC8qIE5vdCByZWFjaGVkLiAg
Ki8KICAgcmV0dXJuIEdSVUJfRVJSX05PTkU7Cg==
--0015174c1c2238c47f0471d50d0b--


