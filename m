Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S2DTB-0005zJ-O4
	for mharc-grub-devel@gnu.org; Mon, 27 Feb 2012 22:11:17 -0500
Received: from eggs.gnu.org ([208.118.235.92]:49685)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1S2DT9-0005zD-Dn
	for grub-devel@gnu.org; Mon, 27 Feb 2012 22:11:16 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1S2DT7-0007Mw-I6
	for grub-devel@gnu.org; Mon, 27 Feb 2012 22:11:14 -0500
Received: from smtp.gentoo.org ([140.211.166.183]:40558)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1S2DT7-0007Mo-8n
	for grub-devel@gnu.org; Mon, 27 Feb 2012 22:11:13 -0500
Received: from mail-pz0-f41.google.com (mail-pz0-f41.google.com
	[209.85.210.41])
	(using TLSv1 with cipher ECDHE-RSA-RC4-SHA (128/128 bits))
	(No client certificate requested) (Authenticated sender: floppym)
	by smtp.gentoo.org (Postfix) with ESMTPSA id 5C3F11B4006
	for <grub-devel@gnu.org>; Tue, 28 Feb 2012 03:11:10 +0000 (UTC)
Received: by dadv6 with SMTP id v6so6036558dad.0
	for <grub-devel@gnu.org>; Mon, 27 Feb 2012 19:11:09 -0800 (PST)
Received-SPF: pass (google.com: domain of floppym@gentoo.org designates
	10.68.211.201 as permitted sender) client-ip=10.68.211.201; 
Authentication-Results: mr.google.com;
	spf=pass (google.com: domain of floppym@gentoo.org
	designates 10.68.211.201 as permitted sender)
	smtp.mail=floppym@gentoo.org
Received: from mr.google.com ([10.68.211.201])
	by 10.68.211.201 with SMTP id ne9mr29854453pbc.97.1330398669098
	(num_hops = 1); Mon, 27 Feb 2012 19:11:09 -0800 (PST)
MIME-Version: 1.0
Received: by 10.68.211.201 with SMTP id ne9mr25428177pbc.97.1330398669085;
	Mon, 27 Feb 2012 19:11:09 -0800 (PST)
Received: by 10.68.46.135 with HTTP; Mon, 27 Feb 2012 19:11:09 -0800 (PST)
Date: Mon, 27 Feb 2012 22:11:09 -0500
Message-ID: <CAJ0EP43_-_FGXO1uLmbZqnnAc7BA7B6hfc7Ydtt3hL0aD41G_g@mail.gmail.com>
Subject: Segfault in grub_find_root_devices_from_btrfs
From: Mike Gilbert <floppym@gentoo.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=e89a8ffba93f149d7004b9fd94c3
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
X-List-Received-Date: Tue, 28 Feb 2012 03:11:16 -0000

--e89a8ffba93f149d7004b9fd94c3
Content-Type: text/plain; charset=UTF-8

grub-probe is segfaulting in grub_find_root_devices_from_btrfs. Back
trace attached.

The variable "j" is being used as an array offset. However, j is never
initialized or set to any value.

--e89a8ffba93f149d7004b9fd94c3
Content-Type: text/plain; name="gdb.txt"
Content-Disposition: attachment; filename="gdb.txt"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_gz6cwzw10

U3RhcnRpbmcgcHJvZ3JhbTogL2hvbWUvZmxvcHB5bS9zcmMvZ3J1Yi9idWlsZDEvZ3J1Yi1wcm9i
ZSAtLXRhcmdldD1kZXZpY2UgLwpbVGhyZWFkIGRlYnVnZ2luZyB1c2luZyBsaWJ0aHJlYWRfZGIg
ZW5hYmxlZF0KClByb2dyYW0gcmVjZWl2ZWQgc2lnbmFsIFNJR1NFR1YsIFNlZ21lbnRhdGlvbiBm
YXVsdC4KMHgwMDAwMDAwMDAwNDkwZTAzIGluIGdydWJfZmluZF9yb290X2RldmljZXNfZnJvbV9i
dHJmcyAoZGlyPTB4NmYyNzEwICIvIikKICAgIGF0IC4uL2JyYW5jaDEvdXRpbC9nZXRyb290LmM6
NDg5CjQ4OQkgIHJldFtqXSA9IDA7CiMwICAweDAwMDAwMDAwMDA0OTBlMDMgaW4gZ3J1Yl9maW5k
X3Jvb3RfZGV2aWNlc19mcm9tX2J0cmZzIChkaXI9MHg2ZjI3MTAgIi8iKQogICAgYXQgLi4vYnJh
bmNoMS91dGlsL2dldHJvb3QuYzo0ODkKICAgICAgICBmZCA9IDkKICAgICAgICBmc2kgPSB7bWF4
X2lkID0gMSwgbnVtX2RldmljZXMgPSAxLCBmc2lkID0gIiDHtFwzNTRcMzcxXDM2N0V4XDIyNXJc
MDIxXDM2MidcMzA0XDMxNFciLCAKICAgICAgICAgIHJlc2VydmVkID0gezAgPHJlcGVhdHMgMTI0
IHRpbWVzPn19CiAgICAgICAgaSA9IDEKICAgICAgICBqID0gNDIwNjE3NgogICAgICAgIHJldCA9
IDB4NmYxMDgwCiMxICAweDAwMDAwMDAwMDA0OTE0YzkgaW4gZ3J1Yl9maW5kX3Jvb3RfZGV2aWNl
c19mcm9tX21vdW50aW5mbyAoZGlyPTB4NmYyNzEwICIvIiwgcmVscm9vdD0weDApCiAgICBhdCAu
Li9icmFuY2gxL3V0aWwvZ2V0cm9vdC5jOjYyNgogICAgICAgIHJldCA9IDB4MAogICAgICAgIGZw
ID0gMHg2ZjM3MjAKICAgICAgICBidWYgPSAweDZmMzk2MCAiMzIgMTYgODoxIC8gL2Jvb3Qgcncs
cmVsYXRpbWUgLSBleHQyIC9kZXYvc2RhMSBydyx1c2VyX3hhdHRyLGFjbCxiYXJyaWVyPTFcbiIK
ICAgICAgICBsZW4gPSAxMjAKICAgICAgICBlbnRyeV9sZW4gPSAyCiAgICAgICAgZW50cnlfbWF4
ID0gNAogICAgICAgIGVudHJpZXMgPSAweDdmZmZmNzNjMDAxMAogICAgICAgIHBhcmVudF9lbnRy
eSA9IHtpZCA9IDE2LCBtYWpvciA9IDAsIG1pbm9yID0gMCwgZW5jX3Jvb3QgPSAnXDAwMCcgPHJl
cGVhdHMgMTYzODQgdGltZXM+LCAKICAgICAgICAgIGVuY19wYXRoID0gJ1wwMDAnIDxyZXBlYXRz
IDE2Mzg0IHRpbWVzPiwgZnN0eXBlID0gJ1wwMDAnIDxyZXBlYXRzIDE2Mzg0IHRpbWVzPiwgCiAg
ICAgICAgICBkZXZpY2UgPSAnXDAwMCcgPHJlcGVhdHMgMTYzODQgdGltZXM+fQogICAgICAgIGkg
PSAxCiMyICAweDAwMDAwMDAwMDA0OTFhODUgaW4gZ3J1Yl9ndWVzc19yb290X2RldmljZXMgKGRp
cj0weDZmMjcxMCAiLyIpCiAgICBhdCAuLi9icmFuY2gxL3V0aWwvZ2V0cm9vdC5jOjk3MwogICAg
ICAgIG9zX2RldiA9IDB4MAogICAgICAgIHN0ID0ge3N0X2RldiA9IDAsIHN0X2lubyA9IDAsIHN0
X25saW5rID0gMCwgc3RfbW9kZSA9IDQxNTg1NjM2MjgsIHN0X3VpZCA9IDMyNzY3LCAKICAgICAg
ICAgIHN0X2dpZCA9IDEsIF9fcGFkMCA9IDAsIHN0X3JkZXYgPSAwLCBzdF9zaXplID0gMTQwNzM3
NDg4MzQ3NjgwLCAKICAgICAgICAgIHN0X2Jsa3NpemUgPSAxNDA3MzczNDU5NjQ5ODQsIHN0X2Js
b2NrcyA9IDE0MDczNzQ4ODM0ODQxNiwgc3RfYXRpbSA9IHt0dl9zZWMgPSAwLCAKICAgICAgICAg
ICAgdHZfbnNlYyA9IDE0MDczNzQ4ODM0NzcyOH0sIHN0X210aW0gPSB7dHZfc2VjID0gNDIwNjE3
NiwgdHZfbnNlYyA9IDE0MDczNzQ4ODM0ODQxNn0sIAogICAgICAgICAgc3RfY3RpbSA9IHt0dl9z
ZWMgPSAxNDA3MzczNTE5NzY4NTMsIHR2X25zZWMgPSA3Mjc5MzkyfSwgX191bnVzZWQgPSB7MTAw
LCA3Mjg0NDk2LCAwfX0KICAgICAgICBkZXYgPSAwCiMzICAweDAwMDAwMDAwMDA0MDM4NGEgaW4g
cHJvYmUgKHBhdGg9MHg2ZjEzMjAgIi8iLCBkZXZpY2VfbmFtZXM9MHgwLCBkZWxpbT0xMCAnXG4n
KQogICAgYXQgLi4vYnJhbmNoMS91dGlsL2dydWItcHJvYmUuYzozMzMKICAgICAgICBkcml2ZXNf
bmFtZXMgPSAweDAKICAgICAgICBjdXJkZXYgPSAweDAKICAgICAgICBjdXJkcml2ZSA9IDB4N2Zm
ZmZmZmZlMzkwCiAgICAgICAgZ3J1Yl9wYXRoID0gMHg2ZjI3MTAgIi8iCiAgICAgICAgbmRldiA9
IDAKIzQgIDB4MDAwMDAwMDAwMDQwNGQ1MSBpbiBtYWluIChhcmdjPTMsIGFyZ3Y9MHg3ZmZmZmZm
ZmU1MDgpIGF0IC4uL2JyYW5jaDEvdXRpbC9ncnViLXByb2JlLmM6ODc4CiAgICAgICAgZGVsaW0g
PSAxMCAnXG4nCiAgICAgICAgYXJndW1lbnRzID0ge2RldmljZXMgPSAweDZmMTA1MCwgZGV2aWNl
X21heCA9IDQsIG5kZXZpY2VzID0gMSwgZGV2X21hcCA9IDB4MCwgCiAgICAgICAgICB6ZXJvX2Rl
bGltID0gMH0KQSBkZWJ1Z2dpbmcgc2Vzc2lvbiBpcyBhY3RpdmUuCgoJSW5mZXJpb3IgMSBbcHJv
Y2VzcyAyNDM4XSB3aWxsIGJlIGtpbGxlZC4KClF1aXQgYW55d2F5PyAoeSBvciBuKSA=
--e89a8ffba93f149d7004b9fd94c3--

