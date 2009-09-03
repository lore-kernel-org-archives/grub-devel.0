Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MjHrL-0006nx-SH
	for mharc-grub-devel@gnu.org; Thu, 03 Sep 2009 15:20:39 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MjHrJ-0006kH-EF
	for grub-devel@gnu.org; Thu, 03 Sep 2009 15:20:37 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MjHrD-0006bN-JK
	for grub-devel@gnu.org; Thu, 03 Sep 2009 15:20:36 -0400
Received: from [199.232.76.173] (port=37532 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MjHrD-0006b3-Cd
	for grub-devel@gnu.org; Thu, 03 Sep 2009 15:20:31 -0400
Received: from mail-iw0-f195.google.com ([209.85.223.195]:56694)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MjHrD-0004Nb-39
	for grub-devel@gnu.org; Thu, 03 Sep 2009 15:20:31 -0400
Received: by iwn33 with SMTP id 33so118585iwn.24
	for <grub-devel@gnu.org>; Thu, 03 Sep 2009 12:20:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=j+D9wsSvdTk2pyxJ5SLq5k1xPeHYcNtFnEjfnE7Rzfo=;
	b=UopBJudKXNAlSnWVJFU+JqAc6eWeK1f+mnwWe+MpfxWZwFHJWnfuBdOODQ8zvewIUO
	om2/5OCl4nVpZHKYAKkebBT4zo3Mpjd5rHvt4tr9qCL2YBMWQbskphPxd/GP16ghVUPW
	1KcJ64dmi25IZMMS5Gte5M2CJgPL2R3IbnIpg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=vIhxSvcK5WeNp5qKi82/RP4Hkv/jcDMJ2aTMzIaQYxcJuL621tqQk3IQGyY0JXA1jO
	ZFNP7XwmIogYQQ5tz/S7nqSOUNeI2KB4J2jU5Tz/Vzu3WW/7sJSsJYo/4v2oY5c8rZl1
	+/zoCxjYydbdfDbnDCB10nAduoPA98WvyAmNw=
MIME-Version: 1.0
Received: by 10.231.122.208 with SMTP id m16mr9589677ibr.16.1252005630448; 
	Thu, 03 Sep 2009 12:20:30 -0700 (PDT)
Date: Fri, 4 Sep 2009 03:20:30 +0800
Message-ID: <ca0f59980909031220v53e9dba7qdd597f66d934a5e3@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=0016e64078f0dc16870472b14640
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [PATCH] Bug fix for loadenv.c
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
X-List-Received-Date: Thu, 03 Sep 2009 19:20:37 -0000

--0016e64078f0dc16870472b14640
Content-Type: text/plain; charset=ISO-8859-1

Hi,

This is the bug fix for command/loadenv.c. Here is a small program to
illustrate what happen:

#include <stdio.h>
#include <stdlib.h>

struct data
{
  struct data *next;
  int length;
};

struct data *
new_data ()
{
  struct data *p;

  p = malloc (sizeof (*p));
  p->length = 1;
  p->next = 0;

  return p;
}

int
main ()
{
  int index;
  struct data *head, *p;

  head = new_data ();
  for (p = head, index = 0; p; p = p->next, index += p->length)
    printf ("%d\n", index);

  return 0;
}

Compile it with gcc-4.0 from OSX:
i686-apple-dawin8-gcc-4.0.1 -Os test.c

The assembly dump shows:

L4:
	movl	%edi, 4(%esp)
	movl	-28(%ebp), %eax
	movl	%eax, (%esp)
	call	L_printf$stub
	movl	(%esi), %esi
	addl	4(%esi), %edi
	jmp	L4

Why would it uses unconditional jumps ? I think it's some over
optimization in gcc. We have index += p->length after p = p->next, if
p is null, p->length would be invalid, so gcc figure that p would
never be null and the end condition is always false. In fact, the bug
is in the code itself, even if it tests p, in OS environment, access
null pointer is not allowed, so index += p->length can't be executed
anyway.

The correct way is:

  for (p = head, index = 0; p;)
  {
    printf ("%d\n", index);
   p = p->next;
  if (p)
   index += p->length;
  }


-- 
Bean

gitgrub home: http://github.com/grub/grub/
my fork page: http://github.com/bean123/grub/

--0016e64078f0dc16870472b14640
Content-Type: application/octet-stream; name="loadenv.diff"
Content-Disposition: attachment; filename="loadenv.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fz5ve7nd0

ZGlmZiAtLWdpdCBhL2NvbW1hbmRzL2xvYWRlbnYuYyBiL2NvbW1hbmRzL2xvYWRlbnYuYwppbmRl
eCA1MWNmZmQzLi4xNWRjNDlhIDEwMDY0NAotLS0gYS9jb21tYW5kcy9sb2FkZW52LmMKKysrIGIv
Y29tbWFuZHMvbG9hZGVudi5jCkBAIC0yNDAsNyArMjQwLDcgQEAgY2hlY2tfYmxvY2tsaXN0cyAo
Z3J1Yl9lbnZibGtfdCBlbnZibGssIHN0cnVjdCBibG9ja2xpc3QgKmJsb2NrbGlzdHMsCiAgIHBh
cnRfc3RhcnQgPSBncnViX3BhcnRpdGlvbl9nZXRfc3RhcnQgKGRpc2stPnBhcnRpdGlvbik7CiAK
ICAgYnVmID0gZ3J1Yl9lbnZibGtfYnVmZmVyIChlbnZibGspOwotICBmb3IgKHAgPSBibG9ja2xp
c3RzLCBpbmRleCA9IDA7IHA7IHAgPSBwLT5uZXh0LCBpbmRleCArPSBwLT5sZW5ndGgpCisgIGZv
ciAocCA9IGJsb2NrbGlzdHMsIGluZGV4ID0gMDsgcDspCiAgICAgewogICAgICAgY2hhciBibG9j
a2J1ZltHUlVCX0RJU0tfU0VDVE9SX1NJWkVdOwogCkBAIC0yNTMsNiArMjUzLDEwIEBAIGNoZWNr
X2Jsb2NrbGlzdHMgKGdydWJfZW52YmxrX3QgZW52YmxrLCBzdHJ1Y3QgYmxvY2tsaXN0ICpibG9j
a2xpc3RzLAogICAgICAgICAgIGdydWJfZXJyb3IgKEdSVUJfRVJSX0ZJTEVfUkVBRF9FUlJPUiwg
ImludmFsaWQgYmxvY2tsaXN0Iik7CiAgICAgICAgICAgcmV0dXJuIDA7CiAgICAgICAgIH0KKwor
ICAgICAgcCA9IHAtPm5leHQ7CisgICAgICBpZiAocCkKKwlpbmRleCArPSBwLT5sZW5ndGg7CiAg
ICAgfQogCiAgIHJldHVybiAxOwpAQCAtMjczLDExICsyNzcsMTUgQEAgd3JpdGVfYmxvY2tsaXN0
cyAoZ3J1Yl9lbnZibGtfdCBlbnZibGssIHN0cnVjdCBibG9ja2xpc3QgKmJsb2NrbGlzdHMsCiAg
IHBhcnRfc3RhcnQgPSBncnViX3BhcnRpdGlvbl9nZXRfc3RhcnQgKGRpc2stPnBhcnRpdGlvbik7
CiAKICAgaW5kZXggPSAwOwotICBmb3IgKHAgPSBibG9ja2xpc3RzOyBwOyBwID0gcC0+bmV4dCwg
aW5kZXggKz0gcC0+bGVuZ3RoKQorICBmb3IgKHAgPSBibG9ja2xpc3RzOyBwOykKICAgICB7CiAg
ICAgICBpZiAoZ3J1Yl9kaXNrX3dyaXRlIChkaXNrLCBwLT5zZWN0b3IgLSBwYXJ0X3N0YXJ0LAog
ICAgICAgICAgICAgICAgICAgICAgICAgICAgcC0+b2Zmc2V0LCBwLT5sZW5ndGgsIGJ1ZiArIGlu
ZGV4KSkKICAgICAgICAgcmV0dXJuIDA7CisKKyAgICAgIHAgPSBwLT5uZXh0OworICAgICAgaWYg
KHApCisJaW5kZXggKz0gcC0+bGVuZ3RoOwogICAgIH0KIAogICByZXR1cm4gMTsK
--0016e64078f0dc16870472b14640--


