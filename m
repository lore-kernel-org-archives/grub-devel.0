Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oI6NA-0008QV-6v
	for mharc-grub-devel@gnu.org; Sun, 31 Jul 2022 06:40:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:50132)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <fabio.ornellas@gmail.com>)
 id 1oI6N8-0008Q4-Hw
 for grub-devel@gnu.org; Sun, 31 Jul 2022 06:40:34 -0400
Received: from mail-oa1-x34.google.com ([2001:4860:4864:20::34]:47089)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <fabio.ornellas@gmail.com>)
 id 1oI6N6-00008L-Rt
 for grub-devel@gnu.org; Sun, 31 Jul 2022 06:40:34 -0400
Received: by mail-oa1-x34.google.com with SMTP id
 586e51a60fabf-1013ecaf7e0so10494841fac.13
 for <grub-devel@gnu.org>; Sun, 31 Jul 2022 03:40:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=mime-version:from:date:message-id:subject:to;
 bh=PhWkoHKg2UMtvxXLw85KbnT6OQSGTgGM+lgjNaOSXco=;
 b=i5Yg73Sr5M6NrshZYYBiTyupga8Jw710IPQKpBJIamzGlCsHthFt5pTZFQy0M9NCpg
 zNs/odg8McFAnjTEdim6F2H6lZnefWUphg685fJmhd5PL4zd41gGaa+7LsahZK18M4u+
 5mlJu61ft0J8MXeNnJJppiAaddX7EhkGDyv5lVeiW6J1/2b/UgJrp5jl/CK+4eP7AsAJ
 HDLBOJzcXogp1A9g05PWP6vQ44f33F4GGhJEtvR29hNG6IP8tQnZVL/B0W9O/yGt+QI4
 RlrkpXD8DpT0JAVFjns1+igkPLtF3rw9s5AIVTLQF7pEqLHcmDKGrKSsid+QWejyvNiP
 G90w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
 bh=PhWkoHKg2UMtvxXLw85KbnT6OQSGTgGM+lgjNaOSXco=;
 b=r/+0Trg25oPUzavia0HePDfJfRqD/cp35akhoMLnn3v3oIPNgZwN+t1TGx7QAcFMeM
 rYRnU3BTk+qh6husCDl3PI/HG9nyhoDMxVyCCEqfuLyUyBUrbZWnHwZ4k59wWi9caQkq
 i3gm703ZjcL6Ghp+6f3ujvgMYMxWvu7WfRP2Jaq2vgOCW5aiavRsLflKnGg5F/0moDEB
 4jf6GLBvL0BNSHbGnjKfAIqw3vOq4H7JivDbw8GUs3KaXsjTp9oglOJSDdjieAavcws1
 DhC//X6djTsH6sajk9wWCNHF1E1fKROQ/ojsNoLMsXws7ihz1BGLiJVKSwIngdehTykY
 BlOw==
X-Gm-Message-State: AJIora+XaafeA28FWorU3c11qVveh2J3/UPgpWO/PkrznqCoKuHK7OvE
 DIRV2n7EPulJLDF10S929hjN76YFD97MiWaXiitn5bmtd4tCbg==
X-Google-Smtp-Source: AGRyM1tIiVtw+szvRaAWFx/DqWl8VFWMIwPp0Q63pontUuiKafsX3F3zuZtXd8HlHCbAFLzOONTpj2OmLPE7PA0pT7A=
X-Received: by 2002:a05:6870:171c:b0:10e:40b9:8cd0 with SMTP id
 h28-20020a056870171c00b0010e40b98cd0mr5911394oae.283.1659264030618; Sun, 31
 Jul 2022 03:40:30 -0700 (PDT)
MIME-Version: 1.0
From: Fabio Pugliese Ornellas <fabio.ornellas@gmail.com>
Date: Sun, 31 Jul 2022 11:39:54 +0100
Message-ID: <CADgii4Oz=xDAvZ0RmTOy8XsLeOkBVDrnuVEenSDhAg+N3i_Y3Q@mail.gmail.com>
Subject: Fix keyboard layouts other than us
To: grub-devel@gnu.org
Content-Type: multipart/mixed; boundary="00000000000022bfbb05e517832d"
Received-SPF: pass client-ip=2001:4860:4864:20::34;
 envelope-from=fabio.ornellas@gmail.com; helo=mail-oa1-x34.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 31 Jul 2022 10:40:34 -0000

--00000000000022bfbb05e517832d
Content-Type: text/plain; charset="UTF-8"

Hi there,

I've been trying to set up my grub for my Dvorak keyboard. It seems
that everywhere I look points to something like:

insmod keylayouts
keymap /boot/grub/bepo.gkb

In practice however, this does NOT work at all.

After some debugging, here's what I've found:

- grub-core/commands/keylayouts.c has grub_term_map_key() which does
the actual mapping.
- This function is only referred by
  - grub-core/term/at_keyboard.c (via ps2.c)
  - grub-core/term/usb_keyboard.c

In my case, at GRUB command prompt, terminal_input tells:

- Current terminal is console.
- Neither at_keyboard nor usb_keyboard are available.

So no wonder the keymap does not work...

I drafted the attached patch to grub-core/term/efi/console.c and
grub-core/i386/pc/console.c, which should make use of
grub_term_map_key() and fix the problem. I unfortunately can't test it
because of this Ubuntu build issue
https://bugs.launchpad.net/ubuntu/+source/grub2/+bug/1914953/comments/7
... separate issue though.

Anyhow, any advice on whether this patch would / would not work?

It seems reasonable to me that keyboard mapping should happen at
grub-core/kern/term.c at grub_getkey_noblock() instead though, as
fixing it there (immediately after term->getkey (term) call), in
theory, would fix things for all cases.

WDYT?

Thanks.

Fabio Pugliese Ornellas

--00000000000022bfbb05e517832d
Content-Type: text/x-patch; charset="US-ASCII"; name="fix.diff"
Content-Disposition: attachment; filename="fix.diff"
Content-Transfer-Encoding: base64
Content-ID: <f_l696u0cn0>
X-Attachment-Id: f_l696u0cn0

ZGlmZiAtLWdpdCBhL2dydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZiBiL2dydWItY29yZS9NYWtl
ZmlsZS5jb3JlLmRlZgppbmRleCA3MTU5OTQ4NzIuLmUyNDYwM2MzMiAxMDA2NDQKLS0tIGEvZ3J1
Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmCisrKyBiL2dydWItY29yZS9NYWtlZmlsZS5jb3JlLmRl
ZgpAQCAtMjA1LDYgKzIwNSw3IEBAIGtlcm5lbCA9IHsKICAgZWZpID0ga2Vybi9lZmkvaW5pdC5j
OwogICBlZmkgPSBrZXJuL2VmaS9tbS5jOwogICBlZmkgPSB0ZXJtL2VmaS9jb25zb2xlLmM7Cisg
IGVmaSA9IGNvbW1hbmRzL2tleWxheW91dHMuYzsKICAgZWZpID0ga2Vybi9hY3BpLmM7CiAgIGVm
aSA9IGtlcm4vZWZpL2FjcGkuYzsKICAgZWZpID0ga2Vybi9lZmkvc2IuYzsKQEAgLTI2OSw2ICsy
NzAsNyBAQCBrZXJuZWwgPSB7CiAgIGkzODZfcGMgPSBrZXJuL2kzODYvcGMvaW5pdC5jOwogICBp
Mzg2X3BjID0ga2Vybi9pMzg2L3BjL21tYXAuYzsKICAgaTM4Nl9wYyA9IHRlcm0vaTM4Ni9wYy9j
b25zb2xlLmM7CisgIGkzODZfcGMgPSBjb21tYW5kcy9rZXlsYXlvdXRzLmM7CiAKICAgaTM4Nl9x
ZW11ID0gYnVzL3BjaS5jOwogICBpMzg2X3FlbXUgPSBrZXJuL3ZnYV9pbml0LmM7CmRpZmYgLS1n
aXQgYS9ncnViLWNvcmUvdGVybS9lZmkvY29uc29sZS5jIGIvZ3J1Yi1jb3JlL3Rlcm0vZWZpL2Nv
bnNvbGUuYwppbmRleCBhMzYyMmU0ZmUuLjM3ZDVhOTcxYiAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3Jl
L3Rlcm0vZWZpL2NvbnNvbGUuYworKysgYi9ncnViLWNvcmUvdGVybS9lZmkvY29uc29sZS5jCkBA
IC0yMyw2ICsyMyw3IEBACiAjaW5jbHVkZSA8Z3J1Yi9lZmkvZWZpLmg+CiAjaW5jbHVkZSA8Z3J1
Yi9lZmkvYXBpLmg+CiAjaW5jbHVkZSA8Z3J1Yi9lZmkvY29uc29sZS5oPgorI2luY2x1ZGUgPGdy
dWIva2V5Ym9hcmRfbGF5b3V0cy5oPgogCiB0eXBlZGVmIGVudW0gewogICAgIEdSVUJfVEVYVF9N
T0RFX1VOREVGSU5FRCA9IC0xLApAQCAtMzc0LDEzICszNzUsMjUgQEAgZ3J1Yl9lZmlfY29uc29s
ZV9pbnB1dF9pbml0IChzdHJ1Y3QgZ3J1Yl90ZXJtX2lucHV0ICp0ZXJtKQogc3RhdGljIGludAog
Z3J1Yl9jb25zb2xlX2dldGtleSAoc3RydWN0IGdydWJfdGVybV9pbnB1dCAqdGVybSkKIHsKKyAg
aW50IGtleTsKKyAgaW50IHN0YXR1cyA9IDA7CisKICAgaWYgKGdydWJfZWZpX2lzX2ZpbmlzaGVk
KQogICAgIHJldHVybiAwOwogCiAgIGlmICh0ZXJtLT5kYXRhKQotICAgIHJldHVybiBncnViX2Nv
bnNvbGVfZ2V0a2V5X2V4KHRlcm0pOworICAgIGtleSA9IGdydWJfY29uc29sZV9nZXRrZXlfZXgo
dGVybSk7CiAgIGVsc2UKLSAgICByZXR1cm4gZ3J1Yl9jb25zb2xlX2dldGtleV9jb24odGVybSk7
CisgICAga2V5ID0gZ3J1Yl9jb25zb2xlX2dldGtleV9jb24odGVybSk7CisKKyAgaWYgKGtleSAm
IEdSVUJfVEVSTV9TSElGVCkKKyAgICBzdGF0dXMgfD0gR1JVQl9URVJNX1NUQVRVU19SU0hJRlQ7
CisgIGlmIChrZXkgJiBHUlVCX1RFUk1fQUxUKQorICAgIHN0YXR1cyB8PSBHUlVCX1RFUk1fU1RB
VFVTX1JBTFQ7CisgIGlmIChrZXkgJiBHUlVCX1RFUk1fQ1RSTCkKKyAgICBzdGF0dXMgfD0gR1JV
Ql9URVJNX1NUQVRVU19SQ1RSTAorCisgIHJldHVybiBncnViX3Rlcm1fbWFwX2tleShrZXkgJiBH
UlVCX1RFUk1fS0VZX01BU0ssIHN0YXR1cyk7CiB9CiAKIHN0YXRpYyBzdHJ1Y3QgZ3J1Yl90ZXJt
X2Nvb3JkaW5hdGUKZGlmZiAtLWdpdCBhL2dydWItY29yZS90ZXJtL2kzODYvcGMvY29uc29sZS5j
IGIvZ3J1Yi1jb3JlL3Rlcm0vaTM4Ni9wYy9jb25zb2xlLmMKaW5kZXggOTQwMzM5MGYxLi5iN2Iz
YmZjMTIgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS90ZXJtL2kzODYvcGMvY29uc29sZS5jCisrKyBi
L2dydWItY29yZS90ZXJtL2kzODYvcGMvY29uc29sZS5jCkBAIC0yMSw2ICsyMSw3IEBACiAjaW5j
bHVkZSA8Z3J1Yi90ZXJtLmg+CiAjaW5jbHVkZSA8Z3J1Yi90eXBlcy5oPgogI2luY2x1ZGUgPGdy
dWIvbWFjaGluZS9pbnQuaD4KKyNpbmNsdWRlIDxncnViL2tleWJvYXJkX2xheW91dHMuaD4KIAog
c3RhdGljIGdydWJfdWludDhfdCBncnViX2NvbnNvbGVfY3VyX2NvbG9yID0gMHg3OwogCkBAIC0x
ODMsNiArMTg0LDIxIEBAIGdydWJfY29uc29sZV9zZXRjdXJzb3IgKHN0cnVjdCBncnViX3Rlcm1f
b3V0cHV0ICp0ZXJtIF9fYXR0cmlidXRlX18gKCh1bnVzZWQpKSwKICAgZ3J1Yl9iaW9zX2ludGVy
cnVwdCAoMHgxMCwgJnJlZ3MpOwogfQogCitzdGF0aWMgaW50CittYXBfa2V5IChpbnQga2V5KQor
eworICBpbnQgc3RhdHVzID0gMDsKKworICBpZiAoa2V5ICYgR1JVQl9URVJNX1NISUZUKQorICAg
IHN0YXR1cyB8PSBHUlVCX1RFUk1fU1RBVFVTX1JTSElGVDsKKyAgaWYgKGtleSAmIEdSVUJfVEVS
TV9BTFQpCisgICAgc3RhdHVzIHw9IEdSVUJfVEVSTV9TVEFUVVNfUkFMVDsKKyAgaWYgKGtleSAm
IEdSVUJfVEVSTV9DVFJMKQorICAgIHN0YXR1cyB8PSBHUlVCX1RFUk1fU1RBVFVTX1JDVFJMOwor
CisgIHJldHVybiBncnViX3Rlcm1fbWFwX2tleShrZXkgJiBHUlVCX1RFUk1fS0VZX01BU0ssIHN0
YXR1cyk7Cit9CisKIC8qCiAgKglpZiB0aGVyZSBpcyBhIGNoYXJhY3RlciBwZW5kaW5nLCByZXR1
cm4gaXQ7IG90aGVyd2lzZSByZXR1cm4gLTEKICAqIEJJT1MgY2FsbCAiSU5UIDE2SCBGdW5jdGlv
biAwMUgiIHRvIGNoZWNrIHdoZXRoZXIgYSBjaGFyYWN0ZXIgaXMgcGVuZGluZwpAQCAtMjI2LDE2
ICsyNDIsMTYgQEAgZ3J1Yl9jb25zb2xlX2dldGtleSAoc3RydWN0IGdydWJfdGVybV9pbnB1dCAq
dGVybSBfX2F0dHJpYnV0ZV9fICgodW51c2VkKSkpCiAgIHJlZ3MuZmxhZ3MgPSBHUlVCX0NQVV9J
TlRfRkxBR1NfREVGQVVMVDsKICAgZ3J1Yl9iaW9zX2ludGVycnVwdCAoMHgxNiwgJnJlZ3MpOwog
ICBpZiAoIShyZWdzLmVheCAmIDB4ZmYpKQotICAgIHJldHVybiAoKHJlZ3MuZWF4ID4+IDgpICYg
MHhmZikgfCBHUlVCX1RFUk1fRVhURU5ERUQ7CisgICAgcmV0dXJuIG1hcF9rZXkgKCgocmVncy5l
YXggPj4gOCkgJiAweGZmKSB8IEdSVUJfVEVSTV9FWFRFTkRFRCk7CiAKICAgaWYgKChyZWdzLmVh
eCAmIDB4ZmYpID49ICcgJykKLSAgICByZXR1cm4gcmVncy5lYXggJiAweGZmOworICAgIHJldHVy
biBtYXBfa2V5IChyZWdzLmVheCAmIDB4ZmYpOwogCiAgIGZvciAoaSA9IDA7IGkgPCBBUlJBWV9T
SVpFIChieXBhc3NfdGFibGUpOyBpKyspCiAgICAgaWYgKGJ5cGFzc190YWJsZVtpXSA9PSAocmVn
cy5lYXggJiAweGZmZmYpKQotICAgICAgcmV0dXJuIHJlZ3MuZWF4ICYgMHhmZjsKKyAgICAgIHJl
dHVybiBtYXBfa2V5IChyZWdzLmVheCAmIDB4ZmYpOwogCi0gIHJldHVybiAocmVncy5lYXggJiAw
eGZmKSArICgoJ2EnIC0gMSkgfCBHUlVCX1RFUk1fQ1RSTCk7CisgIHJldHVybiBtYXBfa2V5ICgo
cmVncy5lYXggJiAweGZmKSArICgoJ2EnIC0gMSkgfCBHUlVCX1RFUk1fQ1RSTCkpOwogfQogCiBz
dGF0aWMgaW50Cg==
--00000000000022bfbb05e517832d--

