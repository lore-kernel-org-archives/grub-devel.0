Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Rfdh4-0006CP-OO
	for mharc-grub-devel@gnu.org; Tue, 27 Dec 2011 15:32:18 -0500
Received: from eggs.gnu.org ([140.186.70.92]:48704)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1Rfdh0-00068g-LP
	for grub-devel@gnu.org; Tue, 27 Dec 2011 15:32:15 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1Rfdgv-0003Ne-9g
	for grub-devel@gnu.org; Tue, 27 Dec 2011 15:32:14 -0500
Received: from mail-tul01m020-f169.google.com ([209.85.214.169]:40085)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1Rfdgu-0003NE-Sl
	for grub-devel@gnu.org; Tue, 27 Dec 2011 15:32:09 -0500
Received: by obcwo8 with SMTP id wo8so9309380obc.0
	for <grub-devel@gnu.org>; Tue, 27 Dec 2011 12:32:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:from:date:message-id:subject:to:content-type;
	bh=ZHmpfKFVF+afjcjgtikaoZYHZdv6miVm9NH+plWQCZY=;
	b=JmkJuqiOq/S5+HqbM4iP1/7+EKyYx3S22T8xBxFUXmyy5/KWGUtAoc9h1+yzb5xrR6
	XoRjYHKi66cpKbdJ43nw6pPf5cxmKAQitN/J4DrbhFyJV1RzNeVy2JEwOmVieADc6ml5
	NlYKcrU9N9MuDa9CQX9nM4TZo9LouLOucexVM=
Received: by 10.182.54.80 with SMTP id h16mr26165368obp.59.1325017601290; Tue,
	27 Dec 2011 12:26:41 -0800 (PST)
MIME-Version: 1.0
Received: by 10.182.47.167 with HTTP; Tue, 27 Dec 2011 12:26:20 -0800 (PST)
From: Keshav P R <the.ridikulus.rat@gmail.com>
Date: Wed, 28 Dec 2011 01:56:20 +0530
Message-ID: <CAMPnHXzqsB9CNXwzE89iW+5h=Khz+Fk7ML+=suRTdQHi9TrEbQ@mail.gmail.com>
Subject: conf/Makefile.common fails with automake 1.11.2 in autogen.sh step
To: grub-devel <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=14dae93a13377232ae04b518b348
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.214.169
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
X-List-Received-Date: Tue, 27 Dec 2011 20:32:16 -0000

--14dae93a13377232ae04b518b348
Content-Type: multipart/alternative; boundary=14dae93a13377232ab04b518b346

--14dae93a13377232ab04b518b346
Content-Type: text/plain; charset=UTF-8

Hi,
    grub2-bzr r3732 fails to compile in Archlinux x86_64 with automake
1.11.2 due to upstream change
http://git.savannah.gnu.org/cgit/automake.git/commit/?h=maint&id=9ca632642b006ac6b0fc4ce0ae5b34023faa8cbf.

Due to this change pkglib_{DATA,SCRIPTS} is invalid. It needs to be
pkgdata_{DATA_SCRIPTS} due to which grub2 modules are not longer installed
at /usr/lib/grub but at /usr/share/grub. I added --datadir=/usr/lib and
--datarootdir=/usr/share to ./configure to workaround this problem, but
this is a dirty hack.

Since this seems to be a well discussed change among automake devs, I don't
think they might revert back. Therefore grub2 need to use a valid prerix
for DATA and SCRIPTS. I have attached the patch I have used (in combination
with --datadir configure option). Please fix this. Thanks in advance.

Regards.

Keshav

--14dae93a13377232ab04b518b346
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hi,<br>=C2=A0=C2=A0=C2=A0 grub2-bzr r3732 fails to compile in Archlinux x86=
_64 with automake 1.11.2 due to upstream change <a href=3D"http://git.savan=
nah.gnu.org/cgit/automake.git/commit/?h=3Dmaint&amp;id=3D9ca632642b006ac6b0=
fc4ce0ae5b34023faa8cbf">http://git.savannah.gnu.org/cgit/automake.git/commi=
t/?h=3Dmaint&amp;id=3D9ca632642b006ac6b0fc4ce0ae5b34023faa8cbf</a> . <br>

<br>Due to this change pkglib_{DATA,SCRIPTS} is invalid. It needs to be pkg=
data_{DATA_SCRIPTS} due to which grub2 modules are not longer installed at =
/usr/lib/grub but at /usr/share/grub. I added --datadir=3D/usr/lib and --da=
tarootdir=3D/usr/share to ./configure to workaround this problem, but this =
is a dirty hack. <br>

<br>Since this seems to be a well discussed change among automake devs, I d=
on&#39;t think they might revert back. Therefore grub2 need to use a valid =
prerix for DATA and SCRIPTS. I have attached the patch I have used (in comb=
ination with --datadir configure option). Please fix this. Thanks in advanc=
e.<br>

<br>Regards.<br><br>Keshav <br>

--14dae93a13377232ab04b518b346--
--14dae93a13377232ae04b518b348
Content-Type: text/x-patch; charset=US-ASCII; 
	name="grub2_automake_1.11.2_pkglib_to_pkgdata.patch"
Content-Disposition: attachment; 
	filename="grub2_automake_1.11.2_pkglib_to_pkgdata.patch"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_gwpd96x00

ZGlmZiAtLWdpdCBhL0NoYW5nZUxvZyBiL0NoYW5nZUxvZwppbmRleCAwMTYwNTZhLi5jZjVkODIy
IDEwMDY0NAotLS0gYS9DaGFuZ2VMb2cKKysrIGIvQ2hhbmdlTG9nCkBAIC0xLDMgKzEsMTcgQEAK
KzIwMTEtMTItMjQgIEtlc2hhdiBQIFIgIDx0aGUucmlkaWt1bHVzLnJhdEBnbWFpbC5jb20+CisK
KwlGaXhlcyBmb3IgYXV0b21ha2UgMS4xMS4yCisKKwkqIGNvbmYvTWFrZWZpbGUuY29tbW9uOiBD
aGFuZ2UgcGtnbGliX1NDUklQVFMgdG8gcGtnZGF0YV9TQ1JJUFRTLgorCSogY29uZi9NYWtlZmls
ZS5jb21tb246IENoYW5nZSBwa2dsaWJfREFUQSB0byBwa2dkYXRhX0RBVEEuCisJKiBNYWtlZmls
ZS5hbTogTGlrZXdpc2UuCisJKiBnZW50cGwucHk6IExpa2V3aXNlLgorCSogdXRpbC9ncnViLW1r
c3RhbmRhbG9uZS5pbjogTGlrZXdpc2UuCisJKiB1dGlsL2dydWItbWtuZXRkaXIuaW46IExpa2V3
aXNlLgorCSogdXRpbC9ncnViLW1rcmVzY3VlLmluOiBMaWtld2lzZS4KKwkqIHV0aWwvZ3J1Yi1t
a3N0YW5kYWxvbmUuaW46IExpa2V3aXNlLgorCisKIDIwMTEtMTItMjQgIFZsYWRpbWlyIFNlcmJp
bmVua28gIDxwaGNvZGVyQGdtYWlsLmNvbT4KIAogCUludGVncmF0ZSBoaW50cyBpbnRvIGF1dG9n
ZW5lcmF0aW9uIHNjcmlwdHMuCmRpZmYgLS1naXQgYS9NYWtlZmlsZS5hbSBiL01ha2VmaWxlLmFt
CmluZGV4IGM1ZjQ4NmUuLjM5NWIwZGQgMTAwNjQ0Ci0tLSBhL01ha2VmaWxlLmFtCisrKyBiL01h
a2VmaWxlLmFtCkBAIC0xMDEsOCArMTAxLDggQEAgQ0xFQU5GSUxFUyArPSB3aWR0aHNwZWMuaAog
IyBJbnN0YWxsIGNvbmZpZy5oIGludG8gcGxhdGZvcm1kaXIKIHBsYXRmb3JtX0hFQURFUlMgPSBj
b25maWcuaAogCi1wa2dsaWJfREFUQSArPSBncnViLW1rY29uZmlnX2xpYgotcGtnbGliX0RBVEEg
Kz0gdXBkYXRlLWdydWJfbGliCitwa2dkYXRhX0RBVEEgKz0gZ3J1Yi1ta2NvbmZpZ19saWIKK3Br
Z2RhdGFfREFUQSArPSB1cGRhdGUtZ3J1Yl9saWIKIAogCiBpZiBDT05EX2kzODZfY29yZWJvb3QK
ZGlmZiAtLWdpdCBhL2NvbmYvTWFrZWZpbGUuY29tbW9uIGIvY29uZi9NYWtlZmlsZS5jb21tb24K
aW5kZXggNzUxMTg4Yi4uYmJkNTljYyAxMDA2NDQKLS0tIGEvY29uZi9NYWtlZmlsZS5jb21tb24K
KysrIGIvY29uZi9NYWtlZmlsZS5jb21tb24KQEAgLTEzNyw3ICsxMzcsNyBAQCBLRVJORUxfSEVB
REVSX0ZJTEVTID0KIAogbWFuX01BTlMgPQogbm9pbnN0X0RBVEEgPQotcGtnbGliX0RBVEEgPQor
cGtnZGF0YV9EQVRBID0KIGJpbl9TQ1JJUFRTID0KIHNiaW5fU0NSSVBUUyA9CiBiaW5fUFJPR1JB
TVMgPQpAQCAtMTQ3LDcgKzE0Nyw3IEBAIGNoZWNrX1NDUklQVFMgPQogZ3J1YmNvbmZfREFUQSA9
CiBjaGVja19QUk9HUkFNUyA9CiBub2luc3RfU0NSSVBUUyA9Ci1wa2dsaWJfU0NSSVBUUyA9Citw
a2dkYXRhX1NDUklQVFMgPQogbm9pbnN0X1BST0dSQU1TID0KIGdydWJjb25mX1NDUklQVFMgPQog
bm9pbnN0X0xJQlJBUklFUyA9CmRpZmYgLS1naXQgYS9nZW50cGwucHkgYi9nZW50cGwucHkKaW5k
ZXggMzAwOGI4MC4uYTkzNWY0ZCAxMDA2NDQKLS0tIGEvZ2VudHBsLnB5CisrKyBiL2dlbnRwbC5w
eQpAQCAtNTEyLDcgKzUxMiw3IEBAIGRlZiBzY3JpcHQocGxhdGZvcm0pOgogICAgIHIgKz0gIlsr
IEVORElGICtdIgogCiAgICAgciArPSBydWxlKCJbKyBuYW1lICtdIiwgcGxhdGZvcm1fc291cmNl
cyhwbGF0Zm9ybSkgKyAiICQodG9wX2J1aWxkZGlyKS9jb25maWcuc3RhdHVzIiwgIiIiCi0kKHRv
cF9idWlsZGRpcikvY29uZmlnLnN0YXR1cyAtLWZpbGU9LTokPCB8IHNlZCAtZSAncyxAcGtnbGli
X0RBVEFALCQocGtnbGliX0RBVEEpLGcnID4gJEAKKyQodG9wX2J1aWxkZGlyKS9jb25maWcuc3Rh
dHVzIC0tZmlsZT0tOiQ8IHwgc2VkIC1lICdzLEBwa2dkYXRhX0RBVEFALCQocGtnZGF0YV9EQVRB
KSxnJyA+ICRACiBjaG1vZCBhK3ggWysgbmFtZSArXQogIiIiKQogCmRpZmYgLS1naXQgYS91dGls
L2dydWItbWtuZXRkaXIuaW4gYi91dGlsL2dydWItbWtuZXRkaXIuaW4KaW5kZXggZTVhMjE3Mi4u
N2Y2YTM2ZCAxMDA2NDQKLS0tIGEvdXRpbC9ncnViLW1rbmV0ZGlyLmluCisrKyBiL3V0aWwvZ3J1
Yi1ta25ldGRpci5pbgpAQCAtMzAsNyArMzAsNyBAQCBQQUNLQUdFX1ZFUlNJT049QFBBQ0tBR0Vf
VkVSU0lPTkAKIGhvc3Rfb3M9QGhvc3Rfb3NACiBsb2NhbGVkaXI9QGRhdGFkaXJAL2xvY2FsZQog
ZGF0YXJvb3RkaXI9QGRhdGFyb290ZGlyQAotcGtnbGliX0RBVEE9Im1vZGRlcC5sc3QgY29tbWFu
ZC5sc3QgZnMubHN0IHBhcnRtYXAubHN0IHBhcnR0b29sLmxzdCBoYW5kbGVyLmxzdCB2aWRlby5s
c3QgY3J5cHRvLmxzdCB0ZXJtaW5hbC5sc3QiCitwa2dkYXRhX0RBVEE9Im1vZGRlcC5sc3QgY29t
bWFuZC5sc3QgZnMubHN0IHBhcnRtYXAubHN0IHBhcnR0b29sLmxzdCBoYW5kbGVyLmxzdCB2aWRl
by5sc3QgY3J5cHRvLmxzdCB0ZXJtaW5hbC5sc3QiCiAKIHNlbGY9YGJhc2VuYW1lICQwYAogCkBA
IC0xODMsNyArMTgzLDcgQEAgcHJvY2Vzc19pbnB1dF9kaXIgKCkKICAgICAgICAgICAgIGNwIC1m
ICIkZmlsZSIgIiRncnViZGlyLyIKICAgICAgICAgZmkKICAgICBkb25lCi0gICAgZm9yIGZpbGUg
aW4gJHtwa2dsaWJfREFUQX07IGRvCisgICAgZm9yIGZpbGUgaW4gJHtwa2dkYXRhX0RBVEF9OyBk
bwogCWlmIHRlc3QgLWYgIiR7aW5wdXRfZGlyfS8ke2ZpbGV9IjsgdGhlbgogICAgICAgICAgICAg
Y3AgLWYgIiR7aW5wdXRfZGlyfS8ke2ZpbGV9IiAiJGdydWJkaXIvIgogCWZpCmRpZmYgLS1naXQg
YS91dGlsL2dydWItbWtyZXNjdWUuaW4gYi91dGlsL2dydWItbWtyZXNjdWUuaW4KaW5kZXggZWZm
NzcwOC4uZjZiOTZkNCAxMDA2NDQKLS0tIGEvdXRpbC9ncnViLW1rcmVzY3VlLmluCisrKyBiL3V0
aWwvZ3J1Yi1ta3Jlc2N1ZS5pbgpAQCAtMjcsNyArMjcsNyBAQCBsaWJkaXI9QGxpYmRpckAKIFBB
Q0tBR0VfTkFNRT1AUEFDS0FHRV9OQU1FQAogUEFDS0FHRV9UQVJOQU1FPUBQQUNLQUdFX1RBUk5B
TUVACiBQQUNLQUdFX1ZFUlNJT049QFBBQ0tBR0VfVkVSU0lPTkAKLXBrZ2xpYl9EQVRBPSJtb2Rk
ZXAubHN0IGNvbW1hbmQubHN0IGZzLmxzdCBwYXJ0bWFwLmxzdCBwYXJ0dG9vbC5sc3QgaGFuZGxl
ci5sc3QgdmlkZW8ubHN0IGNyeXB0by5sc3QgdGVybWluYWwubHN0IgorcGtnZGF0YV9EQVRBPSJt
b2RkZXAubHN0IGNvbW1hbmQubHN0IGZzLmxzdCBwYXJ0bWFwLmxzdCBwYXJ0dG9vbC5sc3QgaGFu
ZGxlci5sc3QgdmlkZW8ubHN0IGNyeXB0by5sc3QgdGVybWluYWwubHN0IgogCiBzZWxmPWBiYXNl
bmFtZSAkMGAKIApAQCAtMTYzLDcgKzE2Myw3IEBAIHByb2Nlc3NfaW5wdXRfZGlyICgpCiAgICAg
ICAgICAgICBjcCAtZiAiJGZpbGUiICR7aXNvOTY2MF9kaXJ9L2Jvb3QvZ3J1Yi8ke3BsYXRmb3Jt
fS8KICAgICAgICAgZmkKICAgICBkb25lCi0gICAgZm9yIGZpbGUgaW4gJHtwa2dsaWJfREFUQX07
IGRvCisgICAgZm9yIGZpbGUgaW4gJHtwa2dkYXRhX0RBVEF9OyBkbwogCWlmIHRlc3QgLWYgIiR7
aW5wdXRfZGlyfS8ke2ZpbGV9IjsgdGhlbgogICAgICAgICAgICAgY3AgLWYgIiR7aW5wdXRfZGly
fS8ke2ZpbGV9IiAke2lzbzk2NjBfZGlyfS9ib290L2dydWIvJHtwbGF0Zm9ybX0vCiAJZmkKZGlm
ZiAtLWdpdCBhL3V0aWwvZ3J1Yi1ta3N0YW5kYWxvbmUuaW4gYi91dGlsL2dydWItbWtzdGFuZGFs
b25lLmluCmluZGV4IGIwZGJmOWIuLjkyYjczMDYgMTAwNjQ0Ci0tLSBhL3V0aWwvZ3J1Yi1ta3N0
YW5kYWxvbmUuaW4KKysrIGIvdXRpbC9ncnViLW1rc3RhbmRhbG9uZS5pbgpAQCAtMjcsNyArMjcs
NyBAQCBsaWJkaXI9QGxpYmRpckAKIFBBQ0tBR0VfTkFNRT1AUEFDS0FHRV9OQU1FQAogUEFDS0FH
RV9UQVJOQU1FPUBQQUNLQUdFX1RBUk5BTUVACiBQQUNLQUdFX1ZFUlNJT049QFBBQ0tBR0VfVkVS
U0lPTkAKLXBrZ2xpYl9EQVRBPSJtb2RkZXAubHN0IGNvbW1hbmQubHN0IGZzLmxzdCBwYXJ0bWFw
LmxzdCBwYXJ0dG9vbC5sc3QgaGFuZGxlci5sc3QgdmlkZW8ubHN0IGNyeXB0by5sc3QgdGVybWlu
YWwubHN0IgorcGtnZGF0YV9EQVRBPSJtb2RkZXAubHN0IGNvbW1hbmQubHN0IGZzLmxzdCBwYXJ0
bWFwLmxzdCBwYXJ0dG9vbC5sc3QgaGFuZGxlci5sc3QgdmlkZW8ubHN0IGNyeXB0by5sc3QgdGVy
bWluYWwubHN0IgogCiBzZWxmPWBiYXNlbmFtZSAkMGAKIApAQCAtMTYzLDcgKzE2Myw3IEBAIGZv
ciBmaWxlIGluICIke3NvdXJjZV9kaXJlY3Rvcnl9LyIqLm1vZCAiJHtzb3VyY2VfZGlyZWN0b3J5
fS8iZWZpZW11MzIubyAiJHtzb3VyCiAgICAgZmkKIGRvbmUKIAotZm9yIGZpbGUgaW4gJHtwa2ds
aWJfREFUQX07IGRvCitmb3IgZmlsZSBpbiAke3BrZ2RhdGFfREFUQX07IGRvCiAgICAgaWYgdGVz
dCAtZiAiJHtzb3VyY2VfZGlyZWN0b3J5fS8ke2ZpbGV9IjsgdGhlbgogICAgICAgICBjcCAtZiAi
JHtzb3VyY2VfZGlyZWN0b3J5fS8ke2ZpbGV9IiAiJHttZW1kaXNrX2Rpcn0iL2Jvb3QvZ3J1Yi8K
ICAgICBmaQo=
--14dae93a13377232ae04b518b348--

