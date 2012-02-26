Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S1jWK-0001zn-K4
	for mharc-grub-devel@gnu.org; Sun, 26 Feb 2012 14:12:32 -0500
Received: from eggs.gnu.org ([208.118.235.92]:56957)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1S1jWH-0001zf-Sz
	for grub-devel@gnu.org; Sun, 26 Feb 2012 14:12:31 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1S1jWG-0000nN-HN
	for grub-devel@gnu.org; Sun, 26 Feb 2012 14:12:29 -0500
Received: from smtp.gentoo.org ([140.211.166.183]:33860)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1S1jWG-0000nG-8V
	for grub-devel@gnu.org; Sun, 26 Feb 2012 14:12:28 -0500
Received: from mail-pz0-f41.google.com (mail-pz0-f41.google.com
	[209.85.210.41])
	(using TLSv1 with cipher ECDHE-RSA-RC4-SHA (128/128 bits))
	(No client certificate requested) (Authenticated sender: floppym)
	by smtp.gentoo.org (Postfix) with ESMTPSA id 832101B4006
	for <grub-devel@gnu.org>; Sun, 26 Feb 2012 19:12:26 +0000 (UTC)
Received: by dadv6 with SMTP id v6so4493277dad.0
	for <grub-devel@gnu.org>; Sun, 26 Feb 2012 11:12:25 -0800 (PST)
Received-SPF: pass (google.com: domain of floppym@gentoo.org designates
	10.68.132.40 as permitted sender) client-ip=10.68.132.40; 
Authentication-Results: mr.google.com;
	spf=pass (google.com: domain of floppym@gentoo.org
	designates 10.68.132.40 as permitted sender)
	smtp.mail=floppym@gentoo.org
Received: from mr.google.com ([10.68.132.40])
	by 10.68.132.40 with SMTP id or8mr5687713pbb.34.1330283545250 (num_hops
	= 1); Sun, 26 Feb 2012 11:12:25 -0800 (PST)
MIME-Version: 1.0
Received: by 10.68.132.40 with SMTP id or8mr5048676pbb.34.1330283545237; Sun,
	26 Feb 2012 11:12:25 -0800 (PST)
Received: by 10.68.46.135 with HTTP; Sun, 26 Feb 2012 11:12:25 -0800 (PST)
Date: Sun, 26 Feb 2012 14:12:25 -0500
Message-ID: <CAJ0EP40sPjT9kPPL3neWkcTUALriGRLzBnUKAboOW8s9A8fvsQ@mail.gmail.com>
Subject: Infinite loop in __argp_get_display_len
From: Mike Gilbert <floppym@gentoo.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=047d7b10cde32a169604b9e2c61e
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 140.211.166.183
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
X-List-Received-Date: Sun, 26 Feb 2012 19:12:31 -0000

--047d7b10cde32a169604b9e2c61e
Content-Type: text/plain; charset=UTF-8

Running grub-mkimage --help triggers an infinite loop in
__argp_get_display_len. Backtrace attached.

The following change seems to resolve it; I wonder if it should be
applied to the other functions in argp-fmtstream.c?

=== modified file 'grub-core/gnulib/argp-fmtstream.c'
--- grub-core/gnulib/argp-fmtstream.c   2012-02-26 18:07:59 +0000
+++ grub-core/gnulib/argp-fmtstream.c   2012-02-26 19:04:10 +0000
@@ -133,7 +133,7 @@
       size_t s;

       s = mbrtowc (&wc, ptr, end - ptr, &ps);
-      if (s == (size_t) -1)
+      if (s == 0 || s == (size_t) -1 || s == (size_t) -2)
        break;
       r += wcwidth (wc);
       ptr += s;

--047d7b10cde32a169604b9e2c61e
Content-Type: text/plain; charset=US-ASCII; name="gdb.txt"
Content-Disposition: attachment; filename="gdb.txt"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_gz4ggqdo0

U3RhcnRpbmcgcHJvZ3JhbTogL2hvbWUvZmxvcHB5bS9zcmMvZ3J1Yi9idWlsZDEvZ3J1Yi1ta2lt
YWdlIC0taGVscApbVGhyZWFkIGRlYnVnZ2luZyB1c2luZyBsaWJ0aHJlYWRfZGIgZW5hYmxlZF0K
ClByb2dyYW0gcmVjZWl2ZWQgc2lnbmFsIFNJR0lOVCwgSW50ZXJydXB0LgoweDAwMDAwMDAwMDA0
MWU0ZDkgaW4gX19hcmdwX2dldF9kaXNwbGF5X2xlbiAoYmVnPTB4NjJjNGIwICIiLCBlbmQ9MHg2
MmM1MTggIjEiKQogICAgYXQgLi4vLi4vLi4vYnJhbmNoMS9ncnViLWNvcmUvZ251bGliL2FyZ3At
Zm10c3RyZWFtLmM6MTMwCjEzMAkgIGZvciAocHRyID0gYmVnOyBwdHIgPCBlbmQ7ICkKIzAgIDB4
MDAwMDAwMDAwMDQxZTRkOSBpbiBfX2FyZ3BfZ2V0X2Rpc3BsYXlfbGVuIChiZWc9MHg2MmM0YjAg
IiIsIGVuZD0weDYyYzUxOCAiMSIpCiAgICBhdCAuLi8uLi8uLi9icmFuY2gxL2dydWItY29yZS9n
bnVsaWIvYXJncC1mbXRzdHJlYW0uYzoxMzAKICAgICAgICBwdHIgPSAweDYyYzRiMCAiIgogICAg
ICAgIHIgPSAwCiAgICAgICAgcHMgPSB7X19jb3VudCA9IDAsIF9fdmFsdWUgPSB7X193Y2ggPSAw
LCBfX3djaGIgPSAiXDAwMFwwMDBcMDAwIn19CiMxICAweDAwMDAwMDAwMDA0MWVhYzQgaW4gX2Fy
Z3BfZm10c3RyZWFtX3VwZGF0ZSAoZnM9MHg2MmM0MDApCiAgICBhdCAuLi8uLi8uLi9icmFuY2gx
L2dydWItY29yZS9nbnVsaWIvYXJncC1mbXRzdHJlYW0uYzozMzUKICAgICAgICBwID0gMHg2MmM0
ODYgIlIgW2RlZmF1bHQ9L3Vzci9sb2NhbC9saWIvZ3J1Yi88cGxhdGZvcm0+XSIKICAgICAgICBu
ZXh0bGluZSA9IDB4NjJjNDg4ICJbZGVmYXVsdD0vdXNyL2xvY2FsL2xpYi9ncnViLzxwbGF0Zm9y
bT5dIgogICAgICAgIGkgPSAwCiAgICAgICAgciA9IDc4CiAgICAgICAgYnVmID0gMHg2MmM0NWYg
IiAgICAgICAgdXNlIGltYWdlcyBhbmQgbW9kdWxlcyB1bmRlciBESVIgW2RlZmF1bHQ9L3Vzci9s
b2NhbC9saWIvZ3J1Yi88cGxhdGZvcm0+XSIKICAgICAgICBubCA9IDB4NjJjNDg3ICIgW2RlZmF1
bHQ9L3Vzci9sb2NhbC9saWIvZ3J1Yi88cGxhdGZvcm0+XSIKICAgICAgICBsZW4gPSA4MQojMiAg
MHgwMDAwMDAwMDAwNDFmMmI1IGluIGFyZ3BfZm10c3RyZWFtX3NldF9sbWFyZ2luIChfX2ZzPTB4
NjJjNDAwLCBfX2xtYXJnaW49MCkKICAgIGF0IC4uLy4uLy4uL2JyYW5jaDEvZ3J1Yi1jb3JlL2du
dWxpYi9hcmdwLWZtdHN0cmVhbS5oOjI5OQogICAgICAgIF9fb2xkID0gMTQwNzM3MzM5NjYzOTQ4
CiMzICAweDAwMDAwMDAwMDA0MWFlMWIgaW4gaG9sX2VudHJ5X2hlbHAgKGVudHJ5PTB4NjJjYzIw
LCBzdGF0ZT0weDdmZmZmZmZmZDgyMCwgc3RyZWFtPTB4NjJjNDAwLCAKICAgIGhoc3RhdGU9MHg3
ZmZmZmZmZmQ0NzApIGF0IC4uLy4uLy4uL2JyYW5jaDEvZ3J1Yi1jb3JlL2dudWxpYi9hcmdwLWhl
bHAuYzoxMjE5CiAgICAgICAgdHN0ciA9IDB4NDIxZWM4ICJ1c2UgaW1hZ2VzIGFuZCBtb2R1bGVz
IHVuZGVyIERJUiBbZGVmYXVsdD0lcy88cGxhdGZvcm0+XSIKICAgICAgICBmc3RyID0gMHg2MmM5
ZDAgIiIKICAgICAgICBudW0gPSAwCiAgICAgICAgcmVhbCA9IDB4NjI4ZDQwCiAgICAgICAgb3B0
ID0gMHg2MjhkNzAKICAgICAgICBzbyA9IDB4NjJjNzgxICJwbWNub09Ddj9WIgogICAgICAgIGhh
dmVfbG9uZ19vcHQgPSAxCiAgICAgICAgb2xkX2xtID0gMAogICAgICAgIG9sZF93bSA9IDAKICAg
ICAgICBwZXN0ID0ge2VudHJ5ID0gMHg2MmNjMjAsIHN0cmVhbSA9IDB4NjJjNDAwLCBoaHN0YXRl
ID0gMHg3ZmZmZmZmZmQ0NzAsIGZpcnN0ID0gMCwgCiAgICAgICAgICBzdGF0ZSA9IDB4N2ZmZmZm
ZmZkODIwfQojNCAgMHgwMDAwMDAwMDAwNDFhZWNiIGluIGhvbF9oZWxwIChob2w9MHg2MmM1MjAs
IHN0YXRlPTB4N2ZmZmZmZmZkODIwLCBzdHJlYW09MHg2MmM0MDApCiAgICBhdCAuLi8uLi8uLi9i
cmFuY2gxL2dydWItY29yZS9nbnVsaWIvYXJncC1oZWxwLmM6MTI0MAogICAgICAgIG51bSA9IDEy
CiAgICAgICAgZW50cnkgPSAweDYyY2MyMAogICAgICAgIGhoc3RhdGUgPSB7cHJldl9lbnRyeSA9
IDB4NjJjYmU4LCBzZXBfZ3JvdXBzID0gMCwgc3VwcHJlc3NlZF9kdXBfYXJnID0gMX0KIzUgIDB4
MDAwMDAwMDAwMDQxYmU5NSBpbiBfaGVscCAoYXJncD0weDdmZmZmZmZmZDY5MCwgc3RhdGU9MHg3
ZmZmZmZmZmQ4MjAsIHN0cmVhbT0weDdmZmZmNzUzZDdjMCwgCiAgICBmbGFncz02MzQsIG5hbWU9
MHg3ZmZmZmZmZmRlMzEgImdydWItbWtpbWFnZSIpCiAgICBhdCAuLi8uLi8uLi9icmFuY2gxL2dy
dWItY29yZS9nbnVsaWIvYXJncC1oZWxwLmM6MTY5NAogICAgICAgIGFueXRoaW5nID0gMQogICAg
ICAgIGhvbCA9IDB4NjJjNTIwCiAgICAgICAgZnMgPSAweDYyYzQwMAojNiAgMHgwMDAwMDAwMDAw
NDFjMDYwIGluIGFyZ3Bfc3RhdGVfaGVscCAoc3RhdGU9MHg3ZmZmZmZmZmQ4MjAsIHN0cmVhbT0w
eDdmZmZmNzUzZDdjMCwgZmxhZ3M9NjM0KQogICAgYXQgLi4vLi4vLi4vYnJhbmNoMS9ncnViLWNv
cmUvZ251bGliL2FyZ3AtaGVscC5jOjE3NjUKTm8gbG9jYWxzLgojNyAgMHgwMDAwMDAwMDAwNDFj
NTI0IGluIGFyZ3BfZGVmYXVsdF9wYXJzZXIgKGtleT02MywgYXJnPTB4MCwgc3RhdGU9MHg3ZmZm
ZmZmZmQ4MjApCiAgICBhdCAuLi8uLi8uLi9icmFuY2gxL2dydWItY29yZS9nbnVsaWIvYXJncC1w
YXJzZS5jOjk1Ck5vIGxvY2Fscy4KIzggIDB4MDAwMDAwMDAwMDQxYzdjMCBpbiBncm91cF9wYXJz
ZSAoZ3JvdXA9MHg2MmMwZjgsIHN0YXRlPTB4N2ZmZmZmZmZkODIwLCBrZXk9NjMsIGFyZz0weDAp
CiAgICBhdCAuLi8uLi8uLi9icmFuY2gxL2dydWItY29yZS9nbnVsaWIvYXJncC1wYXJzZS5jOjIz
MgogICAgICAgIGVyciA9IDAKIzkgIDB4MDAwMDAwMDAwMDQxZDdlOSBpbiBwYXJzZXJfcGFyc2Vf
b3B0IChwYXJzZXI9MHg3ZmZmZmZmZmQ3YjAsIG9wdD0zMzU1NDQ5NSwgdmFsPTB4MCkKICAgIGF0
IC4uLy4uLy4uL2JyYW5jaDEvZ3J1Yi1jb3JlL2dudWxpYi9hcmdwLXBhcnNlLmM6NzQzCiAgICAg
ICAgZ3JvdXBfa2V5ID0gMgogICAgICAgIGVyciA9IDcKIzEwIDB4MDAwMDAwMDAwMDQxZGIzYyBp
biBwYXJzZXJfcGFyc2VfbmV4dCAocGFyc2VyPTB4N2ZmZmZmZmZkN2IwLCBhcmdfZWJhZGtleT0w
eDdmZmZmZmZmZDdhYykKICAgIGF0IC4uLy4uLy4uL2JyYW5jaDEvZ3J1Yi1jb3JlL2dudWxpYi9h
cmdwLXBhcnNlLmM6ODU1CiAgICAgICAgb3B0ID0gMzM1NTQ0OTUKICAgICAgICBlcnIgPSAwCiMx
MSAweDAwMDAwMDAwMDA0MWRlNmMgaW4gYXJncF9wYXJzZSAoYXJncD0weDdmZmZmZmZmZDY5MCwg
YXJnYz0yLCBhcmd2PTB4N2ZmZmZmZmZkYTY4LCBmbGFncz0wLCAKICAgIGVuZF9pbmRleD0weDAs
IGlucHV0PTB4N2ZmZmZmZmZkOGUwKSBhdCAuLi8uLi8uLi9icmFuY2gxL2dydWItY29yZS9nbnVs
aWIvYXJncC1wYXJzZS5jOjkyMwogICAgICAgIGVyciA9IDAKICAgICAgICBwYXJzZXIgPSB7YXJn
cCA9IDB4N2ZmZmZmZmZkNjkwLCBzaG9ydF9vcHRzID0gMHg2MmMzYzggImQ6cDptOmM6bm86TzpD
OnY/ViIsIAogICAgICAgICAgbG9uZ19vcHRzID0gMHg2MmMxZTgsIG9wdF9kYXRhID0ge3JwbF9v
cHRpbmQgPSAyLCBycGxfb3B0ZXJyID0gMSwgcnBsX29wdG9wdCA9IC0xLCAKICAgICAgICAgICAg
cnBsX29wdGFyZyA9IDB4MCwgX19pbml0aWFsaXplZCA9IDEsIF9fbmV4dGNoYXIgPSAweDdmZmZm
ZmZmZGU0NCAiIiwgCiAgICAgICAgICAgIF9fb3JkZXJpbmcgPSBQRVJNVVRFLCBfX3Bvc2l4bHlf
Y29ycmVjdCA9IDAsIF9fZmlyc3Rfbm9ub3B0ID0gMSwgX19sYXN0X25vbm9wdCA9IDF9LCAKICAg
ICAgICAgIGdyb3VwcyA9IDB4NjJjMGIwLCBlZ3JvdXAgPSAweDYyYzE4OCwgY2hpbGRfaW5wdXRz
ID0gMHg2MmMxZDAsIHRyeV9nZXRvcHQgPSAxLCBzdGF0ZSA9IHsKICAgICAgICAgICAgcm9vdF9h
cmdwID0gMHg3ZmZmZmZmZmQ2OTAsIGFyZ2MgPSAyLCBhcmd2ID0gMHg3ZmZmZmZmZmRhNjgsIG5l
eHQgPSAyLCBmbGFncyA9IDAsIAogICAgICAgICAgICBhcmdfbnVtID0gMCwgcXVvdGVkID0gMCwg
aW5wdXQgPSAweDAsIGNoaWxkX2lucHV0cyA9IDB4MCwgaG9vayA9IDB4MCwgCiAgICAgICAgICAg
IG5hbWUgPSAweDdmZmZmZmZmZGUzMSAiZ3J1Yi1ta2ltYWdlIiwgZXJyX3N0cmVhbSA9IDB4N2Zm
ZmY3NTNkNmUwLCAKICAgICAgICAgICAgb3V0X3N0cmVhbSA9IDB4N2ZmZmY3NTNkN2MwLCBwc3Rh
dGUgPSAweDdmZmZmZmZmZDdiMH0sIHN0b3JhZ2UgPSAweDYyYzBiMH0KICAgICAgICBhcmdfZWJh
ZGtleSA9IDAKIzEyIDB4MDAwMDAwMDAwMDQwOWUwNCBpbiBtYWluIChhcmdjPTIsIGFyZ3Y9MHg3
ZmZmZmZmZmRhNjgpIGF0IC4uL2JyYW5jaDEvdXRpbC9ncnViLW1raW1hZ2UuYzoxODM4CiAgICAg
ICAgZnAgPSAweDdmZmZmNzUzZDdjMAogICAgICAgIGFyZ3VtZW50cyA9IHtubW9kdWxlcyA9IDAs
IG1vZHVsZXNfbWF4ID0gMywgbW9kdWxlcyA9IDB4NjJjMDgwLCBvdXRwdXQgPSAweDAsIGRpciA9
IDB4MCwgCiAgICAgICAgICBwcmVmaXggPSAweDAsIG1lbWRpc2sgPSAweDAsIGZvbnQgPSAweDAs
IGNvbmZpZyA9IDB4MCwgbm90ZSA9IDAsIGltYWdlX3RhcmdldCA9IDB4MCwgCiAgICAgICAgICBj
b21wID0gQ09NUFJFU1NJT05fQVVUT30KQSBkZWJ1Z2dpbmcgc2Vzc2lvbiBpcyBhY3RpdmUuCgoJ
SW5mZXJpb3IgMSBbcHJvY2VzcyAyNDM4Nl0gd2lsbCBiZSBraWxsZWQuCgpRdWl0IGFueXdheT8g
KHkgb3Igbikg
--047d7b10cde32a169604b9e2c61e--

