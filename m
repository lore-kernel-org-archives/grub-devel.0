Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IoSyd-0000gq-2K
	for mharc-grub-devel@gnu.org; Sat, 03 Nov 2007 20:04:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IoSyc-0000fo-2M
	for grub-devel@gnu.org; Sat, 03 Nov 2007 20:04:30 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IoSya-0000dc-U9
	for grub-devel@gnu.org; Sat, 03 Nov 2007 20:04:29 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IoSya-0000dU-Kw
	for grub-devel@gnu.org; Sat, 03 Nov 2007 20:04:28 -0400
Received: from bigbox.boeglin.org ([88.191.20.48])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <alex@boeglin.org>) id 1IoSyY-0006st-Tf
	for grub-devel@gnu.org; Sat, 03 Nov 2007 20:04:27 -0400
Received: by bigbox.boeglin.org (Postfix, from userid 65534)
	id 0A1199408A; Sun,  4 Nov 2007 01:04:26 +0100 (CET)
Received: from boeglin.org (localhost [127.0.0.1])
	by bigbox.boeglin.org (Postfix) with ESMTP id A788594078
	for <grub-devel@gnu.org>; Sun,  4 Nov 2007 01:04:24 +0100 (CET)
MIME-Version: 1.0
Date: Sun, 4 Nov 2007 01:04:24 +0100
From: Alexandre Boeglin <alex@boeglin.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20071103230631.GA2875@boeglin.org>
References: <20071103230631.GA2875@boeglin.org>
Message-ID: <7e294475cc68725187c34c141b65a48c@boeglin.org>
X-Sender: alex@boeglin.org
User-Agent: RoundCube Webmail/0.1b
Content-Type: multipart/mixed;
	boundary="=_de114709508696768acc737c6fca34b6"
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: grub2 efi patches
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
X-List-Received-Date: Sun, 04 Nov 2007 00:04:30 -0000

--=_de114709508696768acc737c6fca34b6
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, 4 Nov 2007 00:06:31 +0100, Alexandre Boeglin <alex@boeglin.org>
wrote:
> grub2_efi_chainloader_options.patch adds support for efi chainload
> options,
> it is not really beautiful (for instance, the ascii to utf16 conversion=
),
> but it works for the MacOSX loader,

Sorry, there was a mistake in the previous one ...

By the way, it's using boot_services->allocate_pool instead of grub_mallo=
c.
I don't know if it's okay, but when I tried using grub_malloc, I was
getting "free magic is broken 0x0" errors.


Alex
--=_de114709508696768acc737c6fca34b6
Content-Transfer-Encoding: base64
Content-Type: text/x-patch; name="grub2_efi_chainloader_options.patch"; charset="UTF-8"
Content-Disposition: attachment; filename="grub2_efi_chainloader_options.patch"

SW5kZXg6IGluY2x1ZGUvZ3J1Yi9lZmkvY2hhaW5sb2FkZXIuaAo9PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09ClJDUyBmaWxl
OiAvc291cmNlcy9ncnViL2dydWIyL2luY2x1ZGUvZ3J1Yi9lZmkvY2hhaW5sb2FkZXIuaCx2CnJl
dHJpZXZpbmcgcmV2aXNpb24gMS4yCmRpZmYgLXUgLXIxLjIgY2hhaW5sb2FkZXIuaAotLS0gaW5j
bHVkZS9ncnViL2VmaS9jaGFpbmxvYWRlci5oCTIxIEp1bCAyMDA3IDIzOjMyOjIyIC0wMDAwCTEu
MgorKysgaW5jbHVkZS9ncnViL2VmaS9jaGFpbmxvYWRlci5oCTQgTm92IDIwMDcgMDA6MDA6NDAg
LTAwMDAKQEAgLTE5LDYgKzE5LDYgQEAKICNpZm5kZWYgR1JVQl9FRklfQ0hBSU5MT0FERVJfSEVB
REVSCiAjZGVmaW5lIEdSVUJfRUZJX0NIQUlOTE9BREVSX0hFQURFUgkxCiAKLXZvaWQgZ3J1Yl9j
aGFpbmxvYWRlcl9jbWQgKGNvbnN0IGNoYXIgKmZpbGVuYW1lKTsKK3ZvaWQgZ3J1Yl9jaGFpbmxv
YWRlcl9jbWQgKGludCBhcmdjLCBjaGFyICphcmd2W10pOwogCiAjZW5kaWYgLyogISBHUlVCX0VG
SV9DSEFJTkxPQURFUl9IRUFERVIgKi8KSW5kZXg6IGxvYWRlci9lZmkvY2hhaW5sb2FkZXIuYwo9
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09ClJDUyBmaWxlOiAvc291cmNlcy9ncnViL2dydWIyL2xvYWRlci9lZmkvY2hhaW5s
b2FkZXIuYyx2CnJldHJpZXZpbmcgcmV2aXNpb24gMS4yCmRpZmYgLXUgLXIxLjIgY2hhaW5sb2Fk
ZXIuYwotLS0gbG9hZGVyL2VmaS9jaGFpbmxvYWRlci5jCTIxIEp1bCAyMDA3IDIzOjMyOjI4IC0w
MDAwCTEuMgorKysgbG9hZGVyL2VmaS9jaGFpbmxvYWRlci5jCTQgTm92IDIwMDcgMDA6MDE6MDUg
LTAwMDAKQEAgLTE3LDggKzE3LDYgQEAKICAqICBhbG9uZyB3aXRoIEdSVUIuICBJZiBub3QsIHNl
ZSA8aHR0cDovL3d3dy5nbnUub3JnL2xpY2Vuc2VzLz4uCiAgKi8KIAotLyogVE9ETzogc3VwcG9y
dCBsb2FkIG9wdGlvbnMuICAqLwotCiAjaW5jbHVkZSA8Z3J1Yi9sb2FkZXIuaD4KICNpbmNsdWRl
IDxncnViL2ZpbGUuaD4KICNpbmNsdWRlIDxncnViL2Vyci5oPgpAQCAtMTc1LDcgKzE3Myw3IEBA
CiB9CiAKIHZvaWQKLWdydWJfY2hhaW5sb2FkZXJfY21kIChjb25zdCBjaGFyICpmaWxlbmFtZSkK
K2dydWJfY2hhaW5sb2FkZXJfY21kIChpbnQgYXJnYywgY2hhciAqYXJndltdKQogewogICBncnVi
X2ZpbGVfdCBmaWxlID0gMDsKICAgZ3J1Yl9zc2l6ZV90IHNpemU7CkBAIC0xODUsNiArMTgzLDEx
IEBACiAgIGdydWJfZGV2aWNlX3QgZGV2ID0gMDsKICAgZ3J1Yl9lZmlfZGV2aWNlX3BhdGhfdCAq
ZHAgPSAwOwogICBncnViX2VmaV9sb2FkZWRfaW1hZ2VfdCAqbG9hZGVkX2ltYWdlOworICBjaGFy
ICpmaWxlbmFtZSA9IGFyZ3ZbMF07CisgIGdydWJfZWZpX2NoYXIxNl90ICpvcHRpb25zID0gTlVM
TCwgKnA7CisgIGludCBpLCBqLCBvcHRpb25zX2xlbiA9IDA7CisKKyAgYiA9IGdydWJfZWZpX3N5
c3RlbV90YWJsZS0+Ym9vdF9zZXJ2aWNlczsKICAgCiAgIGdydWJfZGxfcmVmIChteV9tb2QpOwog
CkBAIC0xOTIsNiArMTk1LDMwIEBACiAgIGFkZHJlc3MgPSAwOwogICBpbWFnZV9oYW5kbGUgPSAw
OwogICBmaWxlX3BhdGggPSAwOworCisgIGlmIChhcmdjID09IDApCisgIHsKKyAgICBncnViX2Vy
cm9yIChHUlVCX0VSUl9CQURfQVJHVU1FTlQsICJubyBmaWxlIHNwZWNpZmllZCIpOworICAgIGdv
dG8gZmFpbDsKKyAgfQorCisgIC8qIGNvcHkgb3B0aW9ucyAqLworICBpZiAoYXJnYyA+IDEpCisg
IHsKKyAgICBmb3IgKGkgPSAxOyBpIDwgYXJnYzsgaSsrKQorICAgICAgb3B0aW9uc19sZW4gKz0g
KGdydWJfc3RybGVuIChhcmd2W2ldKSArIDEpICogc2l6ZW9mICgqb3B0aW9ucyk7CisKKyAgICBz
dGF0dXMgPSBiLT5hbGxvY2F0ZV9wb29sIChHUlVCX0VGSV9MT0FERVJfREFUQSwgb3B0aW9uc19s
ZW4gKyBzaXplb2YgKCpvcHRpb25zKSwgJm9wdGlvbnMpOworICAgIGlmIChzdGF0dXMgIT0gR1JV
Ql9FRklfU1VDQ0VTUykKKyAgICAgIGdvdG8gZmFpbDsKKyAgICBwID0gb3B0aW9uczsKKworICAg
IGZvciAoaSA9IDE7IGkgPCBhcmdjOyBpKyspeworICAgICAgKnArKyA9ICcgJzsKKyAgICAgIGZv
ciAoaiA9IDA7IGogPCBncnViX3N0cmxlbiAoYXJndltpXSkgKyAxOyBqKyspCisgICAgICAgIHBb
al0gPSBhcmd2W2ldW2pdOworICAgIH0KKyAgfQogICAKICAgYiA9IGdydWJfZWZpX3N5c3RlbV90
YWJsZS0+Ym9vdF9zZXJ2aWNlczsKIApAQCAtMjY3LDYgKzI5NCwxMCBAQAogICAgICAgZ290byBm
YWlsOwogICAgIH0KICAgbG9hZGVkX2ltYWdlLT5kZXZpY2VfaGFuZGxlID0gZGV2X2hhbmRsZTsK
KworICBpZiAob3B0aW9ucykKKyAgICBsb2FkZWRfaW1hZ2UtPmxvYWRfb3B0aW9ucyA9IG9wdGlv
bnM7CisgICAgbG9hZGVkX2ltYWdlLT5sb2FkX29wdGlvbnNfc2l6ZSA9IG9wdGlvbnNfbGVuICsg
MTsKICAgCiAgIGdydWJfZmlsZV9jbG9zZSAoZmlsZSk7CiAgIGdydWJfbG9hZGVyX3NldCAoZ3J1
Yl9jaGFpbmxvYWRlcl9ib290LCBncnViX2NoYWlubG9hZGVyX3VubG9hZCwgMCk7CkBAIC0yOTIs
MTAgKzMyMyw3IEBACiBzdGF0aWMgdm9pZAogZ3J1Yl9yZXNjdWVfY21kX2NoYWlubG9hZGVyIChp
bnQgYXJnYywgY2hhciAqYXJndltdKQogewotICBpZiAoYXJnYyA9PSAwKQotICAgIGdydWJfZXJy
b3IgKEdSVUJfRVJSX0JBRF9BUkdVTUVOVCwgIm5vIGZpbGUgc3BlY2lmaWVkIik7Ci0gIGVsc2UK
LSAgICBncnViX2NoYWlubG9hZGVyX2NtZCAoYXJndlswXSk7CisgIGdydWJfY2hhaW5sb2FkZXJf
Y21kIChhcmdjLCBhcmd2KTsKIH0KIAogc3RhdGljIGNvbnN0IGNoYXIgbG9hZGVyX25hbWVbXSA9
ICJjaGFpbmxvYWRlciI7CkluZGV4OiBsb2FkZXIvZWZpL2NoYWlubG9hZGVyX25vcm1hbC5jCj09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT0KUkNTIGZpbGU6IC9zb3VyY2VzL2dydWIvZ3J1YjIvbG9hZGVyL2VmaS9jaGFpbmxv
YWRlcl9ub3JtYWwuYyx2CnJldHJpZXZpbmcgcmV2aXNpb24gMS4yCmRpZmYgLXUgLXIxLjIgY2hh
aW5sb2FkZXJfbm9ybWFsLmMKLS0tIGxvYWRlci9lZmkvY2hhaW5sb2FkZXJfbm9ybWFsLmMJMjEg
SnVsIDIwMDcgMjM6MzI6MjggLTAwMDAJMS4yCisrKyBsb2FkZXIvZWZpL2NoYWlubG9hZGVyX25v
cm1hbC5jCTQgTm92IDIwMDcgMDA6MDE6MDUgLTAwMDAKQEAgLTI2LDEwICsyNiw3IEBACiBjaGFp
bmxvYWRlcl9jb21tYW5kIChzdHJ1Y3QgZ3J1Yl9hcmdfbGlzdCAqc3RhdGUgX19hdHRyaWJ1dGVf
XyAoKHVudXNlZCkpLAogCQkgICAgIGludCBhcmdjLCBjaGFyICoqYXJncykKIHsKLSAgaWYgKGFy
Z2MgPT0gMCkKLSAgICBncnViX2Vycm9yIChHUlVCX0VSUl9CQURfQVJHVU1FTlQsICJubyBmaWxl
IHNwZWNpZmllZCIpOwotICBlbHNlCi0gICAgZ3J1Yl9jaGFpbmxvYWRlcl9jbWQgKGFyZ3NbMF0p
OworICBncnViX2NoYWlubG9hZGVyX2NtZCAoYXJnYywgYXJncyk7CiAgIHJldHVybiBncnViX2Vy
cm5vOwogfQogCg==
--=_de114709508696768acc737c6fca34b6--




