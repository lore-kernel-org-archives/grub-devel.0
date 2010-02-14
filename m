Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NgdaC-00013j-4G
	for mharc-grub-devel@gnu.org; Sun, 14 Feb 2010 07:28:16 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ngda8-00012Y-OH
	for grub-devel@gnu.org; Sun, 14 Feb 2010 07:28:12 -0500
Received: from [140.186.70.92] (port=36349 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ngda7-00011c-3w
	for grub-devel@gnu.org; Sun, 14 Feb 2010 07:28:11 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <hramrach@gmail.com>) id 1Ngda6-0000Y0-Gp
	for grub-devel@gnu.org; Sun, 14 Feb 2010 07:28:11 -0500
Received: from mail-fx0-f217.google.com ([209.85.220.217]:64343)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <hramrach@gmail.com>) id 1Ngda6-0000Xv-9d
	for grub-devel@gnu.org; Sun, 14 Feb 2010 07:28:10 -0500
Received: by fxm9 with SMTP id 9so523202fxm.30
	for <grub-devel@gnu.org>; Sun, 14 Feb 2010 04:28:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:from:date
	:x-google-sender-auth:message-id:subject:to:content-type;
	bh=fZkpeYjfdwUAH0Tm87tFDkr0GqecFK3YcyPHEA45mr4=;
	b=Rsr126ydWizV2TjGp9UQH22U2uuwwfiTbWwho6jc/qUkbyk7Qd3qGvyvW1qLdiL0X1
	9J8fl9tSM3e2UbK3IJjgtec98KdupQ7xaiJ6GgpN6XNaAF8rIffO3vBGJuoFXoQNQvV8
	AibRtSMGzR/rDfGaw/pZ1yVKYVuwtbvU6oSrM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:from:date:x-google-sender-auth:message-id
	:subject:to:content-type;
	b=LkcrFwernaIDs7XE1D3PaP4Iovjp7+IUE7Zgw4SdiMvmCvrNE7T9+0xde187UQYmqy
	8RxRAKvY1bQHUvBE3bymvAiLTwsNfwh4Yek8jzZQ1R5tUn2q/NeqXsAJD+owkwZoYp/8
	sy9IRHt28rl3c3yw9OeuLGmABBQSGC/iqhURc=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.239.160.84 with SMTP id b20mr376967hbd.103.1266150489260; Sun, 
	14 Feb 2010 04:28:09 -0800 (PST)
From: Michal Suchanek <hramrach@centrum.cz>
Date: Sun, 14 Feb 2010 13:26:45 +0100
X-Google-Sender-Auth: e4bc93c4d2876151
Message-ID: <a5d587fb1002140426s4a33a70fn936686689608a5f6@mail.gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=0016363b9f562503fb047f8ea2f1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: scrolling bug
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 14 Feb 2010 12:28:12 -0000

--0016363b9f562503fb047f8ea2f1
Content-Type: text/plain; charset=UTF-8

Hello

while trying to merge the recent changes with the framebuffer rotation
patches I found that terminal without a background picture does not
work for me in non-default directions.

I have not found the major issue which causes the part which is
scrolled to not get redrawn but I noticed that scrolling does not work
as expected - there is some off-by-one error in determining the
scrolled area which will likely cause memory adjacent to the render
target's framebuffer to be overwritten if the whole render target is
scrolled.

So far I have tracked this to r2112

Attaching a small patch which includes a crude visual scroll test in
the videotest command.

Before r2112 the area to the left is solid blue after (second)
scrolling but after the change the area is striped and right part of
the red frame is overwritten.

Thanks

Michal

--0016363b9f562503fb047f8ea2f1
Content-Type: text/x-diff; charset=US-ASCII; name="scrolltest.patch"
Content-Disposition: attachment; filename="scrolltest.patch"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_g5nt65st0

PT09IG1vZGlmaWVkIGZpbGUgJ2NvbW1hbmRzL3ZpZGVvdGVzdC5jJwotLS0gY29tbWFuZHMvdmlk
ZW90ZXN0LmMJMjAxMC0wMi0wMyAwMDoyNDowNyArMDAwMAorKysgY29tbWFuZHMvdmlkZW90ZXN0
LmMJMjAxMC0wMi0xMyAyMzoxMjoxNCArMDAwMApAQCAtNjAsNiArNjAsNDUgQEAKIAogICBncnVi
X3ZpZGVvX3NldF9hY3RpdmVfcmVuZGVyX3RhcmdldCAoR1JVQl9WSURFT19SRU5ERVJfVEFSR0VU
X0RJU1BMQVkpOwogCisjZGVmaW5lIEJPUkRFUiAzMgorI2RlZmluZSBJTkMxIDIKKyNkZWZpbmUg
SU5DMiA0CisgIHggKz0gQk9SREVSOworICB5ICs9IEJPUkRFUjsKKyAgd2lkdGggLT0gMiogQk9S
REVSOworICBoZWlnaHQgLT0gMiogQk9SREVSOworICBjb2xvciA9IGdydWJfdmlkZW9fbWFwX3Jn
YiAoMjU1LCAwLCAwKTsKKyAgZ3J1Yl92aWRlb19maWxsX3JlY3QgKGNvbG9yLCB4IC0xLCB5IC0x
LCB3aWR0aCArMiwgaGVpZ2h0ICsyKTsKKyAgZ3J1Yl92aWRlb19zZXRfdmlld3BvcnQgKHgsIHks
IHdpZHRoLCBoZWlnaHQpOworCisgIGNvbG9yID0gZ3J1Yl92aWRlb19tYXBfcmdiICgwLCAwLCAw
KTsKKyAgZ3J1Yl92aWRlb19maWxsX3JlY3QgKGNvbG9yLCAwLCAwLCB3aWR0aCwgaGVpZ2h0KTsK
KworICBjb2xvciA9IGdydWJfdmlkZW9fbWFwX3JnYiAoMCwgMjU1LCAwKTsKKyAgZ3J1Yl92aWRl
b19maWxsX3JlY3QgKGNvbG9yLCBCT1JERVIsIEJPUkRFUiwgd2lkdGggLSAyKiBCT1JERVIsIGhl
aWdodCAtIDIqIEJPUkRFUik7CisgIGNvbG9yID0gZ3J1Yl92aWRlb19tYXBfcmdiICgwLCAwLCAw
KTsKKyAgZ3J1Yl92aWRlb19maWxsX3JlY3QgKGNvbG9yLCBCT1JERVIgKyAxLCBCT1JERVIgKyAx
LCB3aWR0aCAtIDIqIEJPUkRFUiAtMiAsIGhlaWdodCAtIDIqIEJPUkRFUiAtMik7CisgIGNvbG9y
ID0gZ3J1Yl92aWRlb19tYXBfcmdiICgwLCAyNTUsIDApOworICBncnViX3ZpZGVvX2ZpbGxfcmVj
dCAoY29sb3IsIEJPUkRFUiArIDIsIEJPUkRFUiArIDIsIHdpZHRoIC0gMiogQk9SREVSIC00ICwg
aGVpZ2h0IC0gMiogQk9SREVSIC00KTsKKworICBjb2xvciA9IGdydWJfdmlkZW9fbWFwX3JnYiAo
MCwgMCwgMjU1KTsKKworICBmb3IoaT0wOyBpPEJPUkRFUjsgaSs9IElOQzEpCisgICAgZ3J1Yl92
aWRlb19zY3JvbGwoY29sb3IsIC1JTkMxLCAwKTsKKyAgZ3J1Yl9nZXRrZXkoKTsKKworICBmb3Io
aT0wOyBpPEJPUkRFUjsgaSs9IElOQzIpCisgICAgZ3J1Yl92aWRlb19zY3JvbGwoY29sb3IsIElO
QzIsIDApOworICBncnViX2dldGtleSgpOworCisgIGZvcihpPTA7IGk8Qk9SREVSOyBpKz0gSU5D
MSkKKyAgICBncnViX3ZpZGVvX3Njcm9sbChjb2xvciwgMCwgLUlOQzEpOworICBncnViX2dldGtl
eSgpOworCisgIGZvcihpPTA7IGk8Qk9SREVSOyBpKz0gSU5DMikKKyAgICBncnViX3ZpZGVvX3Nj
cm9sbChjb2xvciwgMCwgSU5DMik7CisgIGdydWJfZ2V0a2V5KCk7CisKICAgY29sb3IgPSBncnVi
X3ZpZGVvX21hcF9yZ2IgKDAsIDAsIDApOwogICBncnViX3ZpZGVvX2ZpbGxfcmVjdCAoY29sb3Is
IDAsIDAsIHdpZHRoLCBoZWlnaHQpOwogCgo=
--0016363b9f562503fb047f8ea2f1--


