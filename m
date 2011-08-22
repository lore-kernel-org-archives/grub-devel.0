Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QvYpd-0001Yp-Up
	for mharc-grub-devel@gnu.org; Mon, 22 Aug 2011 14:02:41 -0400
Received: from eggs.gnu.org ([140.186.70.92]:48257)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <skodabenz@gmail.com>) id 1QvYpb-0001XW-Qz
	for grub-devel@gnu.org; Mon, 22 Aug 2011 14:02:40 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <skodabenz@gmail.com>) id 1QvYpa-000685-Q0
	for grub-devel@gnu.org; Mon, 22 Aug 2011 14:02:39 -0400
Received: from mail-bw0-f41.google.com ([209.85.214.41]:63897)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <skodabenz@gmail.com>) id 1QvYpa-000620-Ft
	for grub-devel@gnu.org; Mon, 22 Aug 2011 14:02:38 -0400
Received: by bkbzt4 with SMTP id zt4so4547205bkb.0
	for <grub-devel@gnu.org>; Mon, 22 Aug 2011 11:02:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:from:date:message-id:subject:to:content-type;
	bh=oVtlhJt/opRjVXirLX4i2Qp8ok78aCwbL+voO5AvMxI=;
	b=VD+R5j8ZBcKIRGLxNrhBsm4SuYz03nn0DvTRKW8GPs1Obm5Te+u+Zd2/okpKf28JJQ
	0A0fnQU+zZIjcON3CYBV+1xbdf2jLL5U7p17ZMhbgHLxoAWhFgEd+gMoVfQnU71/QAsS
	DVlrQiBCuesdTwnRWFSc8haoR3TasvQAgZDIQ=
Received: by 10.204.13.67 with SMTP id b3mr1066784bka.359.1314036151141; Mon,
	22 Aug 2011 11:02:31 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.205.83.203 with HTTP; Mon, 22 Aug 2011 11:02:11 -0700 (PDT)
From: "KESHAV P.R." <skodabenz@gmail.com>
Date: Mon, 22 Aug 2011 23:32:11 +0530
Message-ID: <CAH0pPxS_TrN0PFjJtAOHitkhFGD6PtPZVu0zz77PqYdJHCjbxw@mail.gmail.com>
Subject: Add prefix option to grub-mkconfig
To: grub-devel <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=00151750e3a402c45d04ab1be2f2
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.214.41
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
X-List-Received-Date: Mon, 22 Aug 2011 18:02:40 -0000

--00151750e3a402c45d04ab1be2f2
Content-Type: text/plain; charset=UTF-8

Hi,
     I made a small change to grub-mkconfig.in script to add
GRUB_PREFIX option as an argument so that a single grub-mkconfig can
be used to generate grub.cfg for both /boot/grub (with bios video
modules being loaded) and /boot/efi/efi/grub (uefi video modules
loaded in the config). Please review and apply it. Thanks in advance.

Regards.

Keshav

PS: Patch attached.

--00151750e3a402c45d04ab1be2f2
Content-Type: text/x-patch; charset=US-ASCII; name="grub-mkconfig-add-prefix-option.patch"
Content-Disposition: attachment; 
	filename="grub-mkconfig-add-prefix-option.patch"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_grnr5x5t0

ZGlmZiAtLWdpdCBhL3V0aWwvZ3J1Yi1ta2NvbmZpZy5pbiBiL3V0aWwvZ3J1Yi1ta2NvbmZpZy5p
bgppbmRleCBlMzE3Mjc5Li5hNDU3YjI2IDEwMDY0NAotLS0gYS91dGlsL2dydWItbWtjb25maWcu
aW4KKysrIGIvdXRpbC9ncnViLW1rY29uZmlnLmluCkBAIC00OSw2ICs0OSw3IEBAIHVzYWdlICgp
IHsKIFVzYWdlOiAkc2VsZiBbT1BUSU9OXQogR2VuZXJhdGUgYSBncnViIGNvbmZpZyBmaWxlCiAK
KyAgLXAsIC0tcHJlZml4PVBBVEggICAgICAgZ3J1YiBwcmVmaXggZGlyIFtkZWZhdWx0PS9ib290
L2dydWJdCiAgIC1vLCAtLW91dHB1dD1GSUxFICAgICAgIG91dHB1dCBnZW5lcmF0ZWQgY29uZmln
IHRvIEZJTEUgW2RlZmF1bHQ9c3Rkb3V0XQogICAtaCwgLS1oZWxwICAgICAgICAgICAgICBwcmlu
dCB0aGlzIG1lc3NhZ2UgYW5kIGV4aXQKICAgLXYsIC0tdmVyc2lvbiAgICAgICAgICAgcHJpbnQg
dGhlIHZlcnNpb24gaW5mb3JtYXRpb24gYW5kIGV4aXQKQEAgLTgxLDYgKzgyLDExIEBAIGRvCiAg
ICAgLXYgfCAtLXZlcnNpb24pCiAJZWNobyAiJHNlbGYgKCR7UEFDS0FHRV9OQU1FfSkgJHtQQUNL
QUdFX1ZFUlNJT059IgogCWV4aXQgMCA7OworICAgIC1wIHwgLS1wcmVmaXgpCisJR1JVQl9QUkVG
SVg9YGFyZ3VtZW50ICRvcHRpb24gIiRAImA7IHNoaWZ0OzsKKyAgICAtLXByZWZpeD0qKQorCUdS
VUJfUFJFRklYPWBlY2hvICIkb3B0aW9uIiB8IHNlZCAicywvLyosLyxnImAKKwk7OwogICAgIC1v
IHwgLS1vdXRwdXQpCiAJZ3J1Yl9jZmc9YGFyZ3VtZW50ICRvcHRpb24gIiRAImA7IHNoaWZ0OzsK
ICAgICAtLW91dHB1dD0qKQo=
--00151750e3a402c45d04ab1be2f2--

