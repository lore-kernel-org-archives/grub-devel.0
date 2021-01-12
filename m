Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kz9iP-0003Ho-P0
	for mharc-grub-devel@gnu.org; Mon, 11 Jan 2021 21:47:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:33892)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <prvs=639751e28=hchar@amazon.com>)
 id 1kz9iO-0003Ha-6t
 for grub-devel@gnu.org; Mon, 11 Jan 2021 21:47:24 -0500
Received: from smtp-fw-9101.amazon.com ([207.171.184.25]:11613)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <prvs=639751e28=hchar@amazon.com>)
 id 1kz9iM-00050G-8a
 for grub-devel@gnu.org; Mon, 11 Jan 2021 21:47:23 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amazon.com; i=@amazon.com; q=dns/txt; s=amazon201209;
 t=1610419642; x=1641955642;
 h=from:to:subject:date:message-id:mime-version;
 bh=il2DhKafNrytpwyDntYZBi5R936leXVeODRKwxE1kuQ=;
 b=SO0pzn2z7ZvRsOCnqN7WfYKWokpTokxPdb+/D6/BQLAS4aks4fNZP1vo
 7Byf3gOd7EM9OCg17uQe/6mNQK1qZOyajhwgceRbj0QrZi74P372G05jw
 U2TRpHmbEo+c6wljWFgTpFMBjXKpfOM0QOYTO29CP62ti2+12pVj/sfNG Q=;
X-Amazon-filename: remove_constraints_on_required_pages.patch
X-IronPort-AV: E=Sophos;i="5.79,340,1602547200"; 
 d="scan'208,217,223";a="103126557"
Received: from sea32-co-svc-lb4-vlan3.sea.corp.amazon.com (HELO
 email-inbound-relay-1a-7d76a15f.us-east-1.amazon.com) ([10.47.23.38])
 by smtp-border-fw-out-9101.sea19.amazon.com with ESMTP;
 12 Jan 2021 02:47:16 +0000
Received: from EX13MTAUWB001.ant.amazon.com
 (iad12-ws-svc-p26-lb9-vlan2.iad.amazon.com [10.40.163.34])
 by email-inbound-relay-1a-7d76a15f.us-east-1.amazon.com (Postfix) with ESMTPS
 id 47606A2816
 for <grub-devel@gnu.org>; Tue, 12 Jan 2021 02:47:14 +0000 (UTC)
Received: from EX13D07UWB003.ant.amazon.com (10.43.161.66) by
 EX13MTAUWB001.ant.amazon.com (10.43.161.249) with Microsoft SMTP Server (TLS)
 id 15.0.1497.2; Tue, 12 Jan 2021 02:47:14 +0000
Received: from EX13D07UWB003.ant.amazon.com (10.43.161.66) by
 EX13D07UWB003.ant.amazon.com (10.43.161.66) with Microsoft SMTP Server (TLS)
 id 15.0.1497.2; Tue, 12 Jan 2021 02:47:14 +0000
Received: from EX13D07UWB003.ant.amazon.com ([10.43.161.66]) by
 EX13D07UWB003.ant.amazon.com ([10.43.161.66]) with mapi id 15.00.1497.010;
 Tue, 12 Jan 2021 02:47:14 +0000
From: "Char, Hanson" <hchar@amazon.com>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: [PATCH] Remove unnecessary constraints on required_pages for EFI boot
Thread-Topic: [PATCH] Remove unnecessary constraints on required_pages for EFI
 boot
Thread-Index: AQHW6I07DcNFILpXoEyUEetKyUsIqA==
Date: Tue, 12 Jan 2021 02:47:14 +0000
Message-ID: <C13701AD-2F7A-43C4-82CE-61C5DA83FF2B@amazon.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: yes
X-MS-TNEF-Correlator: 
user-agent: Microsoft-MacOutlook/16.43.20110804
x-ms-exchange-messagesentrepresentingtype: 1
x-ms-exchange-transport-fromentityheader: Hosted
x-originating-ip: [10.43.161.8]
Content-Type: multipart/mixed;
 boundary="_004_C13701AD2F7A43C482CE61C5DA83FF2Bamazoncom_"
MIME-Version: 1.0
Received-SPF: pass client-ip=207.171.184.25;
 envelope-from=prvs=639751e28=hchar@amazon.com; helo=smtp-fw-9101.amazon.com
X-Spam_score_int: -147
X-Spam_score: -14.8
X-Spam_bar: --------------
X-Spam_report: (-14.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.251,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_HI=-5, RCVD_IN_MSPIKE_H3=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 USER_IN_DEF_SPF_WL=-7.5 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 12 Jan 2021 02:47:24 -0000

--_004_C13701AD2F7A43C482CE61C5DA83FF2Bamazoncom_
Content-Type: multipart/alternative;
	boundary="_000_C13701AD2F7A43C482CE61C5DA83FF2Bamazoncom_"

--_000_C13701AD2F7A43C482CE61C5DA83FF2Bamazoncom_
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64

UGxlYXNlIGZpbmQgYXR0YWNoZWQgdGhlIHBhdGNoIGVtYWlsIGdlbmVyYXRlZCB2aWEgImdpdCBz
ZW5kLWVtYWlsIi4NCg0KKFNvcnJ5IGFib3V0IHRoZSBub2lzZSBidXQgSSBoYWQgYSBoYXJkIHRp
bWUgZ2V0dGluZyAiZ2l0IHNlbmQtZW1haWwiIHRvIHdvcmsgZGlyZWN0bHkgZnJvbSBiZWhpbmQg
dGhlIGZpcmV3YWxsLiAgVGhlIGF0dGFjaGVkIGVtYWlsIGhvd2V2ZXIgc2hvdWxkIGhhdmUgYWxs
IHRoZSBmb3JtYXR0aW5nIGlzc3VlcyBmaXhlZCBub3cuKQ0KDQpSZWdhcmRzLA0KSGFuc29uDQo=

--_000_C13701AD2F7A43C482CE61C5DA83FF2Bamazoncom_
Content-Type: text/html; charset="utf-8"
Content-ID: <A6F31532ECC10845815FEF70EA545728@amazon.com>
Content-Transfer-Encoding: base64

PGh0bWwgeG1sbnM6bz0idXJuOnNjaGVtYXMtbWljcm9zb2Z0LWNvbTpvZmZpY2U6b2ZmaWNlIiB4
bWxuczp3PSJ1cm46c2NoZW1hcy1taWNyb3NvZnQtY29tOm9mZmljZTp3b3JkIiB4bWxuczptPSJo
dHRwOi8vc2NoZW1hcy5taWNyb3NvZnQuY29tL29mZmljZS8yMDA0LzEyL29tbWwiIHhtbG5zPSJo
dHRwOi8vd3d3LnczLm9yZy9UUi9SRUMtaHRtbDQwIj4NCjxoZWFkPg0KPG1ldGEgaHR0cC1lcXVp
dj0iQ29udGVudC1UeXBlIiBjb250ZW50PSJ0ZXh0L2h0bWw7IGNoYXJzZXQ9dXRmLTgiPg0KPG1l
dGEgbmFtZT0iR2VuZXJhdG9yIiBjb250ZW50PSJNaWNyb3NvZnQgV29yZCAxNSAoZmlsdGVyZWQg
bWVkaXVtKSI+DQo8c3R5bGU+PCEtLQ0KLyogRm9udCBEZWZpbml0aW9ucyAqLw0KQGZvbnQtZmFj
ZQ0KCXtmb250LWZhbWlseToiQ2FtYnJpYSBNYXRoIjsNCglwYW5vc2UtMToyIDQgNSAzIDUgNCA2
IDMgMiA0O30NCkBmb250LWZhY2UNCgl7Zm9udC1mYW1pbHk6Q2FsaWJyaTsNCglwYW5vc2UtMToy
IDE1IDUgMiAyIDIgNCAzIDIgNDt9DQovKiBTdHlsZSBEZWZpbml0aW9ucyAqLw0KcC5Nc29Ob3Jt
YWwsIGxpLk1zb05vcm1hbCwgZGl2Lk1zb05vcm1hbA0KCXttYXJnaW46MGluOw0KCWZvbnQtc2l6
ZToxMS4wcHQ7DQoJZm9udC1mYW1pbHk6IkNhbGlicmkiLHNhbnMtc2VyaWY7fQ0Kc3Bhbi5FbWFp
bFN0eWxlMTcNCgl7bXNvLXN0eWxlLXR5cGU6cGVyc29uYWwtY29tcG9zZTsNCglmb250LWZhbWls
eToiQ2FsaWJyaSIsc2Fucy1zZXJpZjsNCgljb2xvcjp3aW5kb3d0ZXh0O30NCi5Nc29DaHBEZWZh
dWx0DQoJe21zby1zdHlsZS10eXBlOmV4cG9ydC1vbmx5Ow0KCWZvbnQtZmFtaWx5OiJDYWxpYnJp
IixzYW5zLXNlcmlmO30NCkBwYWdlIFdvcmRTZWN0aW9uMQ0KCXtzaXplOjguNWluIDExLjBpbjsN
CgltYXJnaW46MS4waW4gMS4waW4gMS4waW4gMS4waW47fQ0KZGl2LldvcmRTZWN0aW9uMQ0KCXtw
YWdlOldvcmRTZWN0aW9uMTt9DQotLT48L3N0eWxlPg0KPC9oZWFkPg0KPGJvZHkgbGFuZz0iRU4t
VVMiIGxpbms9IiMwNTYzQzEiIHZsaW5rPSIjOTU0RjcyIiBzdHlsZT0id29yZC13cmFwOmJyZWFr
LXdvcmQiPg0KPGRpdiBjbGFzcz0iV29yZFNlY3Rpb24xIj4NCjxwIGNsYXNzPSJNc29Ob3JtYWwi
PlBsZWFzZSBmaW5kIGF0dGFjaGVkIHRoZSBwYXRjaCBlbWFpbCBnZW5lcmF0ZWQgdmlhICZxdW90
O2dpdCBzZW5kLWVtYWlsJnF1b3Q7LiZuYnNwOw0KPG86cD48L286cD48L3A+DQo8cCBjbGFzcz0i
TXNvTm9ybWFsIj48bzpwPiZuYnNwOzwvbzpwPjwvcD4NCjxwIGNsYXNzPSJNc29Ob3JtYWwiPihT
b3JyeSBhYm91dCB0aGUgbm9pc2UgYnV0IEkgaGFkIGEgaGFyZCB0aW1lIGdldHRpbmcgJnF1b3Q7
Z2l0IHNlbmQtZW1haWwmcXVvdDsgdG8gd29yayBkaXJlY3RseSBmcm9tIGJlaGluZCB0aGUgZmly
ZXdhbGwuJm5ic3A7IFRoZSBhdHRhY2hlZCBlbWFpbCBob3dldmVyIHNob3VsZCBoYXZlIGFsbCB0
aGUgZm9ybWF0dGluZyBpc3N1ZXMgZml4ZWQgbm93Lik8bzpwPjwvbzpwPjwvcD4NCjxwIGNsYXNz
PSJNc29Ob3JtYWwiPjxvOnA+Jm5ic3A7PC9vOnA+PC9wPg0KPHAgY2xhc3M9Ik1zb05vcm1hbCI+
UmVnYXJkcyw8bzpwPjwvbzpwPjwvcD4NCjxwIGNsYXNzPSJNc29Ob3JtYWwiPkhhbnNvbjxvOnA+
PC9vOnA+PC9wPg0KPC9kaXY+DQo8L2JvZHk+DQo8L2h0bWw+DQo=

--_000_C13701AD2F7A43C482CE61C5DA83FF2Bamazoncom_--

--_004_C13701AD2F7A43C482CE61C5DA83FF2Bamazoncom_
Content-Type: application/octet-stream;
	name="remove_constraints_on_required_pages.patch"
Content-Description: remove_constraints_on_required_pages.patch
Content-Disposition: attachment;
	filename="remove_constraints_on_required_pages.patch"; size=2695;
	creation-date="Tue, 12 Jan 2021 02:47:14 GMT";
	modification-date="Tue, 12 Jan 2021 02:47:14 GMT"
Content-ID: <E379C33A24C66542ABA2E48C58571157@amazon.com>
Content-Transfer-Encoding: base64

RnJvbSA5OTY2MGQzYjg2NDhjZDc1ZWJmODU2MWRhODMyM2MyMmQzOGFkOTdhIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBIYW5zb24gQ2hhciA8aGNoYXJAYW1hem9uLmNvbT4KRGF0ZTog
U3VuLCAxMCBKYW4gMjAyMSAxMDo1NzowNiAtMDgwMApTdWJqZWN0OiBbUEFUQ0hdIFJlbW92ZSB1
bm5lY2Vzc2FyeSBjb25zdHJhaW50cyBvbiByZXF1aXJlZF9wYWdlcyBmb3IgRUZJIGJvb3QKCkFz
IHJlcG9ydGVkIGVhcmxpZXIsIHdoZW4gYm9vdGVkIGluIFVFRkkgbW9kZSwgR3J1YiB3b3VsZCBm
YWlsIHRvIGxvYWQgYSAKcmFtZGlzayBvZiBzaXplIGxhcmdlciB0aGFuICIodG90YWxfcGFnZXMg
Pj4gMikiIHdpdGgKCiAgICAiZXJyb3I6IG91dCBvZiBtZW1vcnkiCgooaHR0cHM6Ly9naXQuc2F2
YW5uYWguZ251Lm9yZy9jZ2l0L2dydWIuZ2l0L3RyZWUvZ3J1Yi1jb3JlL2tlcm4vZWZpL21tLmMj
bjYxNikKCkZ1cnRoZXIgaW52ZXN0aWdhdGlvbiBpbnRvIHRoZSBFRkkgbWVtb3J5IG1hcCBpbmRp
Y2F0ZXMgdGhlIGN1cnJlbnQgbGltaXQgb2YgCk1BWF9IRUFQX01FTU9SWSBhbmQgdGhlIHVzZSBv
ZiBhIHF1YXJ0ZXIgb2YgdGhlIHRvdGFsX3BhZ2VzIHJldHVybmVkIGZyb20gRUZJIAphdmFpbGFi
bGUgbWVtb3J5ICh0eXBlIDcpIGFzIHRoZSBkZWZhdWx0IHNlZW1zIGFyYml0cmFyeSBhbmQgdW5u
ZWNlc3NhcnkuCgpUaGVyZWZvcmUgdGhpcyBwcm9wb3NlZCBwYXRjaCByZW1vdmVzIHRoZSBhcmJp
dHJhcnkgbGltaXQsIGFuZCBsZXRzIEdydWIgbWFrZSAKZnVsbCB1c2Ugb2YgdGhlIEVGSSBhdmFp
bGFibGUgbWVtb3J5IHJlcG9ydGVkIGJ5IHRoZSBCSU9TLgoKVGhpcyBwYXRjaCBoYXMgYmVlbiBz
dWNjZXNzZnVsbHkgdGVzdGVkIHRvIGxvYWQgbGFyZ2UgcmFtZGlzayB3aXRoIHNpemUgdGhhdCAK
d291bGQgb3RoZXJ3aXNlIGZhaWwuCgpSZWdhcmRzLApIYW5zb24KClNpZ25lZC1vZmYtYnk6IEhh
bnNvbiBDaGFyIDxoY2hhckBhbWF6b24uY29tPgotLS0KIGdydWItY29yZS9rZXJuL2VmaS9tbS5j
IHwgMTIgKysrLS0tLS0tLS0tCiAxIGZpbGUgY2hhbmdlZCwgMyBpbnNlcnRpb25zKCspLCA5IGRl
bGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9rZXJuL2VmaS9tbS5jIGIvZ3J1Yi1j
b3JlL2tlcm4vZWZpL21tLmMKaW5kZXggNDU3NzcyZDU3Li45Y2Y2YTRkMzQgMTAwNjQ0Ci0tLSBh
L2dydWItY29yZS9rZXJuL2VmaS9tbS5jCisrKyBiL2dydWItY29yZS9rZXJuL2VmaS9tbS5jCkBA
IC0zOCw5ICszOCw4IEBACiAgICBhIG11bHRpcGxpZXIgb2YgNEtCLiAgKi8KICNkZWZpbmUgTUVN
T1JZX01BUF9TSVpFCTB4MzAwMAogCi0vKiBUaGUgbWluaW11bSBhbmQgbWF4aW11bSBoZWFwIHNp
emUgZm9yIEdSVUIgaXRzZWxmLiAgKi8KKy8qIFRoZSBtaW5pbXVtIGhlYXAgc2l6ZSBmb3IgR1JV
QiBpdHNlbGYuICAqLwogI2RlZmluZSBNSU5fSEVBUF9TSVpFCTB4MTAwMDAwCi0jZGVmaW5lIE1B
WF9IRUFQX1NJWkUJKDE2MDAgKiAweDEwMDAwMCkKIAogc3RhdGljIHZvaWQgKmZpbmlzaF9tbWFw
X2J1ZiA9IDA7CiBzdGF0aWMgZ3J1Yl9lZmlfdWludG5fdCBmaW5pc2hfbW1hcF9zaXplID0gMDsK
QEAgLTU2OSw3ICs1NjgsNiBAQCBncnViX2VmaV9tbV9pbml0ICh2b2lkKQogICBncnViX2VmaV9t
ZW1vcnlfZGVzY3JpcHRvcl90ICpmaWx0ZXJlZF9tZW1vcnlfbWFwX2VuZDsKICAgZ3J1Yl9lZmlf
dWludG5fdCBtYXBfc2l6ZTsKICAgZ3J1Yl9lZmlfdWludG5fdCBkZXNjX3NpemU7Ci0gIGdydWJf
ZWZpX3VpbnQ2NF90IHRvdGFsX3BhZ2VzOwogICBncnViX2VmaV91aW50NjRfdCByZXF1aXJlZF9w
YWdlczsKICAgaW50IG1tX3N0YXR1czsKIApAQCAtNjEwLDE0ICs2MDgsMTAgQEAgZ3J1Yl9lZmlf
bW1faW5pdCAodm9pZCkKICAgZmlsdGVyZWRfbWVtb3J5X21hcF9lbmQgPSBmaWx0ZXJfbWVtb3J5
X21hcCAobWVtb3J5X21hcCwgZmlsdGVyZWRfbWVtb3J5X21hcCwKIAkJCQkJICAgICAgIGRlc2Nf
c2l6ZSwgbWVtb3J5X21hcF9lbmQpOwogCi0gIC8qIEJ5IGRlZmF1bHQsIHJlcXVlc3QgYSBxdWFy
dGVyIG9mIHRoZSBhdmFpbGFibGUgbWVtb3J5LiAgKi8KLSAgdG90YWxfcGFnZXMgPSBnZXRfdG90
YWxfcGFnZXMgKGZpbHRlcmVkX21lbW9yeV9tYXAsIGRlc2Nfc2l6ZSwKLQkJCQkgZmlsdGVyZWRf
bWVtb3J5X21hcF9lbmQpOwotICByZXF1aXJlZF9wYWdlcyA9ICh0b3RhbF9wYWdlcyA+PiAyKTsK
KyAgcmVxdWlyZWRfcGFnZXMgPSBnZXRfdG90YWxfcGFnZXMgKGZpbHRlcmVkX21lbW9yeV9tYXAs
IGRlc2Nfc2l6ZSwKKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIGZpbHRlcmVk
X21lbW9yeV9tYXBfZW5kKTsKICAgaWYgKHJlcXVpcmVkX3BhZ2VzIDwgQllURVNfVE9fUEFHRVMg
KE1JTl9IRUFQX1NJWkUpKQogICAgIHJlcXVpcmVkX3BhZ2VzID0gQllURVNfVE9fUEFHRVMgKE1J
Tl9IRUFQX1NJWkUpOwotICBlbHNlIGlmIChyZXF1aXJlZF9wYWdlcyA+IEJZVEVTX1RPX1BBR0VT
IChNQVhfSEVBUF9TSVpFKSkKLSAgICByZXF1aXJlZF9wYWdlcyA9IEJZVEVTX1RPX1BBR0VTIChN
QVhfSEVBUF9TSVpFKTsKIAogICAvKiBTb3J0IHRoZSBmaWx0ZXJlZCBkZXNjcmlwdG9ycywgc28g
dGhhdCBHUlVCIGNhbiBhbGxvY2F0ZSBwYWdlcwogICAgICBmcm9tIHNtYWxsZXIgcmVnaW9ucy4g
ICovCi0tIAoyLjI5LjIKCg==

--_004_C13701AD2F7A43C482CE61C5DA83FF2Bamazoncom_--

