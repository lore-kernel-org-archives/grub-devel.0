Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KP8oN-0002cd-Ap
	for mharc-grub-devel@gnu.org; Sat, 02 Aug 2008 00:33:47 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KP8oL-0002cR-Rz
	for grub-devel@gnu.org; Sat, 02 Aug 2008 00:33:45 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KP8oJ-0002cF-6S
	for grub-devel@gnu.org; Sat, 02 Aug 2008 00:33:44 -0400
Received: from [199.232.76.173] (port=51502 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KP8oJ-0002cC-4A
	for grub-devel@gnu.org; Sat, 02 Aug 2008 00:33:43 -0400
Received: from ti-out-0910.google.com ([209.85.142.189]:58708)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KP8oI-0003IP-H9
	for grub-devel@gnu.org; Sat, 02 Aug 2008 00:33:43 -0400
Received: by ti-out-0910.google.com with SMTP id u5so301784tia.10
	for <grub-devel@gnu.org>; Fri, 01 Aug 2008 21:33:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:mime-version:content-type;
	bh=ROUUJTd7lPO8FYaiAtxapr/9r4S0sheRvBxpcw9lKQk=;
	b=fPfaZZzRn+EGyAM0ubfwTnC68j7TmCE45TLAk2VzVWqH4omOawH0+Y8Z91P6CPx7LX
	beiGL3yD1BbsZRe4OrJ1z/wiJEyANwq2eXiQDoBDFpmzI5zTNd8DqRI1sm2ASqz5idHI
	y7QVLU41Yu50Nz/k1IMyLqo3r8k4exUy7p4QU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:mime-version:content-type;
	b=NULPR7JEKY/EkEux4KeqvwPLJVZGo6lphOwaWqN9qvYRZhK+VY0Ks3ZJlWL+u9gmJr
	QyhzXSoR6SoRZYpK4YIIK2B8PtUGmtz8oyU1wW2mnm5b4MF7P0HDKJfuLlY69fkXiGNt
	q+i7jSdOezwHAjTgdexR2qDVpQe3RLpVJT9TQ=
Received: by 10.110.5.18 with SMTP id 18mr8781294tie.43.1217651619288;
	Fri, 01 Aug 2008 21:33:39 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Fri, 1 Aug 2008 21:33:39 -0700 (PDT)
Message-ID: <ca0f59980808012133w43d18603t905e91f25ee64ccf@mail.gmail.com>
Date: Sat, 2 Aug 2008 12:33:39 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; 
	boundary="----=_Part_30002_29873351.1217651619291"
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: [PATCH] Fix color problem the grub-emu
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
X-List-Received-Date: Sat, 02 Aug 2008 04:33:46 -0000

------=_Part_30002_29873351.1217651619291
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi,

Currently, the color handling in grub-emu is broken, sometimes you see
nothing on screen. This patch fix it, now variable menu_color_normal
and menu_color_highlight works properly in grub-emu.

2008-08-02  Bean  <bean123ch@gmail.com>

	* util/console.c (grub_console_cur_color): New variable.
	(grub_console_standard_color): Likewise.
	(grub_console_normal_color): Likewise.
	(grub_console_highlight_color): Likewise.
	(color_map): Likewise.
	(use_color): Likewise.
	(NUM_COLORS): New macro.
	(grub_ncurses_setcolorstate): Handle color properly.
	(grub_ncurses_setcolor): Don't change color here, just remember the
	settings, color will be set in grub_ncurses_setcolorstate.
	(grub_ncurses_getcolor): New function.
	(grub_ncurses_init): Initialize color pairs.
	(grub_term grub_ncurses_term): New member grub_ncurses_getcolor.

-- 
Bean

------=_Part_30002_29873351.1217651619291
Content-Type: text/x-diff; name=color.diff
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fjdq7z7r0
Content-Disposition: attachment; filename=color.diff

ZGlmZiAtLWdpdCBhL3V0aWwvY29uc29sZS5jIGIvdXRpbC9jb25zb2xlLmMKaW5kZXggOGM5NDAx
Yy4uNTNmYzVkMCAxMDA2NDQKLS0tIGEvdXRpbC9jb25zb2xlLmMKKysrIGIvdXRpbC9jb25zb2xl
LmMKQEAgLTQxLDYgKzQxLDI4IEBACiAKIHN0YXRpYyBpbnQgZ3J1Yl9jb25zb2xlX2F0dHIgPSBB
X05PUk1BTDsKIAorZ3J1Yl91aW50OF90IGdydWJfY29uc29sZV9jdXJfY29sb3IgPSA3OworCitz
dGF0aWMgZ3J1Yl91aW50OF90IGdydWJfY29uc29sZV9zdGFuZGFyZF9jb2xvciA9IDB4NzsKK3N0
YXRpYyBncnViX3VpbnQ4X3QgZ3J1Yl9jb25zb2xlX25vcm1hbF9jb2xvciA9IDB4NzsKK3N0YXRp
YyBncnViX3VpbnQ4X3QgZ3J1Yl9jb25zb2xlX2hpZ2hsaWdodF9jb2xvciA9IDB4NzA7CisKKyNk
ZWZpbmUgTlVNX0NPTE9SUwk4CisKK3N0YXRpYyBncnViX3VpbnQ4X3QgY29sb3JfbWFwW05VTV9D
T0xPUlNdID0KK3sKKyAgQ09MT1JfQkxBQ0ssCisgIENPTE9SX0JMVUUsCisgIENPTE9SX0dSRUVO
LAorICBDT0xPUl9DWUFOLAorICBDT0xPUl9SRUQsCisgIENPTE9SX01BR0VOVEEsCisgIENPTE9S
X1lFTExPVywKKyAgQ09MT1JfV0hJVEUKK307CisKK3N0YXRpYyBpbnQgdXNlX2NvbG9yOworCiBz
dGF0aWMgdm9pZAogZ3J1Yl9uY3Vyc2VzX3B1dGNoYXIgKGdydWJfdWludDMyX3QgYykKIHsKQEAg
LTEwMCwyNCArMTIyLDQ2IEBAIGdydWJfbmN1cnNlc19zZXRjb2xvcnN0YXRlIChncnViX3Rlcm1f
Y29sb3Jfc3RhdGUgc3RhdGUpCiAgIHN3aXRjaCAoc3RhdGUpIAogICAgIHsKICAgICBjYXNlIEdS
VUJfVEVSTV9DT0xPUl9TVEFOREFSRDoKKyAgICAgIGdydWJfY29uc29sZV9jdXJfY29sb3IgPSBn
cnViX2NvbnNvbGVfc3RhbmRhcmRfY29sb3I7CiAgICAgICBncnViX2NvbnNvbGVfYXR0ciA9IEFf
Tk9STUFMOwogICAgICAgYnJlYWs7CiAgICAgY2FzZSBHUlVCX1RFUk1fQ09MT1JfTk9STUFMOgor
ICAgICAgZ3J1Yl9jb25zb2xlX2N1cl9jb2xvciA9IGdydWJfY29uc29sZV9ub3JtYWxfY29sb3I7
CiAgICAgICBncnViX2NvbnNvbGVfYXR0ciA9IEFfTk9STUFMOwogICAgICAgYnJlYWs7CiAgICAg
Y2FzZSBHUlVCX1RFUk1fQ09MT1JfSElHSExJR0hUOgorICAgICAgZ3J1Yl9jb25zb2xlX2N1cl9j
b2xvciA9IGdydWJfY29uc29sZV9oaWdobGlnaHRfY29sb3I7CiAgICAgICBncnViX2NvbnNvbGVf
YXR0ciA9IEFfU1RBTkRPVVQ7CiAgICAgICBicmVhazsKICAgICBkZWZhdWx0OgogICAgICAgYnJl
YWs7CiAgICAgfQorCisgIGlmICh1c2VfY29sb3IpCisgICAgeworICAgICAgZ3J1Yl91aW50OF90
IGZnLCBiZzsKKworICAgICAgZmcgPSAoZ3J1Yl9jb25zb2xlX2N1cl9jb2xvciAmIDcpOworICAg
ICAgYmcgPSAoZ3J1Yl9jb25zb2xlX2N1cl9jb2xvciA+PiA0KSAmIDc7CisKKyAgICAgIGdydWJf
Y29uc29sZV9hdHRyID0gKGdydWJfY29uc29sZV9jdXJfY29sb3IgJiA4KSA/IEFfQk9MRCA6IEFf
Tk9STUFMOworICAgICAgY29sb3Jfc2V0ICgoYmcgPDwgMykgKyBmZywgMCk7CisgICAgfQogfQog
CiAvKiBYWFg6IFRoaXMgZnVuY3Rpb24gaXMgbmV2ZXIgY2FsbGVkLiAgKi8KIHN0YXRpYyB2b2lk
CiBncnViX25jdXJzZXNfc2V0Y29sb3IgKGdydWJfdWludDhfdCBub3JtYWxfY29sb3IsIGdydWJf
dWludDhfdCBoaWdobGlnaHRfY29sb3IpCiB7Ci0gIGNvbG9yX3NldCAobm9ybWFsX2NvbG9yIDw8
IDggfCBoaWdobGlnaHRfY29sb3IsIDApOworICBncnViX2NvbnNvbGVfbm9ybWFsX2NvbG9yID0g
bm9ybWFsX2NvbG9yOworICBncnViX2NvbnNvbGVfaGlnaGxpZ2h0X2NvbG9yID0gaGlnaGxpZ2h0
X2NvbG9yOworfQorCitzdGF0aWMgdm9pZAorZ3J1Yl9uY3Vyc2VzX2dldGNvbG9yIChncnViX3Vp
bnQ4X3QgKm5vcm1hbF9jb2xvciwgZ3J1Yl91aW50OF90ICpoaWdobGlnaHRfY29sb3IpCit7Cisg
ICpub3JtYWxfY29sb3IgPSBncnViX2NvbnNvbGVfbm9ybWFsX2NvbG9yOworICAqaGlnaGxpZ2h0
X2NvbG9yID0gZ3J1Yl9jb25zb2xlX2hpZ2hsaWdodF9jb2xvcjsKIH0KIAogc3RhdGljIGludCBz
YXZlZF9jaGFyID0gRVJSOwpAQCAtMjcyLDcgKzMxNiwyMyBAQCBncnViX25jdXJzZXNfaW5pdCAo
dm9pZCkKICAgbm9ubCAoKTsKICAgaW50cmZsdXNoIChzdGRzY3IsIEZBTFNFKTsKICAga2V5cGFk
IChzdGRzY3IsIFRSVUUpOwotICBzdGFydF9jb2xvciAoKTsKKworICBpZiAoaGFzX2NvbG9ycyAo
KSkKKyAgICB7CisgICAgICBzdGFydF9jb2xvciAoKTsKKworICAgICAgaWYgKChDT0xPUlMgPj0g
TlVNX0NPTE9SUykgJiYgKENPTE9SX1BBSVJTID49IE5VTV9DT0xPUlMgKiBOVU1fQ09MT1JTKSkK
KyAgICAgICAgeworICAgICAgICAgIGludCBpLCBqLCBuOworCisgICAgICAgICAgbiA9IDA7Cisg
ICAgICAgICAgZm9yIChpID0gMDsgaSA8IE5VTV9DT0xPUlM7IGkrKykKKyAgICAgICAgICAgIGZv
ciAoaiA9IDA7IGogPCBOVU1fQ09MT1JTOyBqKyspCisgICAgICAgICAgICAgIGluaXRfcGFpcihu
KyssIGNvbG9yX21hcFtqXSwgY29sb3JfbWFwW2ldKTsKKworICAgICAgICAgIHVzZV9jb2xvciA9
IDE7CisgICAgICAgIH0KKyAgICB9CiAKICAgcmV0dXJuIDA7CiB9CkBAIC0zMDAsNiArMzYwLDcg
QEAgc3RhdGljIHN0cnVjdCBncnViX3Rlcm0gZ3J1Yl9uY3Vyc2VzX3Rlcm0gPQogICAgIC5jbHMg
PSBncnViX25jdXJzZXNfY2xzLAogICAgIC5zZXRjb2xvcnN0YXRlID0gZ3J1Yl9uY3Vyc2VzX3Nl
dGNvbG9yc3RhdGUsCiAgICAgLnNldGNvbG9yID0gZ3J1Yl9uY3Vyc2VzX3NldGNvbG9yLAorICAg
IC5nZXRjb2xvciA9IGdydWJfbmN1cnNlc19nZXRjb2xvciwKICAgICAuc2V0Y3Vyc29yID0gZ3J1
Yl9uY3Vyc2VzX3NldGN1cnNvciwKICAgICAucmVmcmVzaCA9IGdydWJfbmN1cnNlc19yZWZyZXNo
LAogICAgIC5mbGFncyA9IDAsCg==
------=_Part_30002_29873351.1217651619291--


