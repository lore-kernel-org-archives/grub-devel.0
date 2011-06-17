Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QXbe0-0004uc-Iy
	for mharc-grub-devel@gnu.org; Fri, 17 Jun 2011 12:11:40 -0400
Received: from eggs.gnu.org ([140.186.70.92]:36958)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zepini@gmail.com>) id 1QXbdx-0004tL-4j
	for grub-devel@gnu.org; Fri, 17 Jun 2011 12:11:38 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <zepini@gmail.com>) id 1QXbdv-00058L-3a
	for grub-devel@gnu.org; Fri, 17 Jun 2011 12:11:36 -0400
Received: from mail-vw0-f41.google.com ([209.85.212.41]:42424)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zepini@gmail.com>) id 1QXbdu-00058A-Kz
	for grub-devel@gnu.org; Fri, 17 Jun 2011 12:11:34 -0400
Received: by vws4 with SMTP id 4so2645634vws.0
	for <grub-devel@gnu.org>; Fri, 17 Jun 2011 09:11:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:date:x-google-sender-auth
	:message-id:subject:from:to:content-type;
	bh=N/ZSKKHiM1FeKwGEchRxtCs4fzgQjXE1qsLZEGGzur4=;
	b=crueI9RSY/IRjQsWBsMJaE97QDFL9CDr0FPDjmdxFUutfZQwe3wNHzfnAlRMUTKA+s
	TpsAmdJVRYDsGvU2XN0jM6L2lHla6puXqps2gkFTKG+4trejuGxobMdj0MV3ndS5dA6b
	6Mr4un9gJSRLCqMTlQ5Lrw1CabHeDD+ZaPWgI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:date:x-google-sender-auth:message-id:subject
	:from:to:content-type;
	b=jzDeHHRPKwJQULjsaL1D3ql7RRXwkl4kDTkk89WXBH/gFe+t+y8JylCEIyFhTdcTMC
	/I3B/xpv0jZy5EeRj4pVoJiBf/3fDljZi3tFrIJox3ZpyqSFwIlYHIUXllu3wicR1ktE
	1wOXeoAOTf64JmH/cTHlbTh5D6D7kwsDS0TVM=
MIME-Version: 1.0
Received: by 10.220.7.132 with SMTP id d4mr927712vcd.42.1308327092805; Fri, 17
	Jun 2011 09:11:32 -0700 (PDT)
Sender: zepini@gmail.com
Received: by 10.220.70.142 with HTTP; Fri, 17 Jun 2011 09:11:32 -0700 (PDT)
Date: Fri, 17 Jun 2011 18:11:32 +0200
X-Google-Sender-Auth: K6mY2U5xPYnpDoR7DeqgO5Nh88c
Message-ID: <BANLkTikOnfjuu-7z-pYDFQuA-J2gpkUDPg@mail.gmail.com>
Subject: Contribution: a file loading module
From: Pierre-Nicolas Clauss <pini@tuxfamily.org>
To: grub-devel@gnu.org
Content-Type: multipart/mixed; boundary=000325572cb29de07c04a5eaa393
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.212.41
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
X-List-Received-Date: Fri, 17 Jun 2011 16:11:39 -0000

--000325572cb29de07c04a5eaa393
Content-Type: text/plain; charset=UTF-8

Hi folks,

I subscribed to this list in order to share with you a humble
contribution of mine to grub.

As an OS developer enthusiastic, I needed to load a file to memory at
a given specific address.
No command in grub 1.99 was fitting my needs (as my file as no
semantic known to grub: it's not a module, it's not an initrd, it's
not a multiboot kernel either), so I developed my own module.

Please find included the source code of this module. For now, I've
added a copyright notice with my name and a mention to the GPLv3, but
I'm willing to share the source under GPLv3+ and/or hand over my
copyright rights to the GNU project if needed.
Also note that I wrote this module based on what I understand from
grub after reading its source, so please forgive me if I used the
wrong method.

Cheers,

Pierre-Nicolas "pini" Clauss

--000325572cb29de07c04a5eaa393
Content-Type: text/x-csrc; charset=US-ASCII; name="loadfile.c"
Content-Disposition: attachment; filename="loadfile.c"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_gp1c47kd0

LyogbG9hZGZpbGUuYyAtIGZpbGUgbG9hZGluZyBtb2R1bGUKICogQ29weXJpZ2h0IChDKSAyMDEx
ICBQaWVycmUtTmljb2xhcyBDbGF1c3MKICoKICogTG9hZGZpbGUgaXMgZnJlZSBzb2Z0d2FyZTog
eW91IGNhbiByZWRpc3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlmeQogKiBpdCB1bmRlciB0aGUgdGVy
bXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIHZlcnNpb24gMyBhcwogKiBwdWJs
aXNoZWQgYnkgdGhlIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbi4KICoKICogTG9hZGZpbGUgaXMg
ZGlzdHJpYnV0ZWQgaW4gdGhlIGhvcGUgdGhhdCBpdCB3aWxsIGJlIHVzZWZ1bCwKICogYnV0IFdJ
VEhPVVQgQU5ZIFdBUlJBTlRZOyB3aXRob3V0IGV2ZW4gdGhlIGltcGxpZWQgd2FycmFudHkgb2YK
ICogTUVSQ0hBTlRBQklMSVRZIG9yIEZJVE5FU1MgRk9SIEEgUEFSVElDVUxBUiBQVVJQT1NFLiAg
U2VlIHRoZQogKiBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBmb3IgbW9yZSBkZXRhaWxzLgog
KgogKiBZb3Ugc2hvdWxkIGhhdmUgcmVjZWl2ZWQgYSBjb3B5IG9mIHRoZSBHTlUgR2VuZXJhbCBQ
dWJsaWMgTGljZW5zZQogKiBhbG9uZyB3aXRoIExvYWRmaWxlLiAgSWYgbm90LCBzZWUgPGh0dHA6
Ly93d3cuZ251Lm9yZy9saWNlbnNlcy8+LgogKi8KCi8qCiAqICBHUlVCICAtLSAgR1JhbmQgVW5p
ZmllZCBCb290bG9hZGVyCiAqICBDb3B5cmlnaHQgKEMpIDIwMDMsMjAwNyAgRnJlZSBTb2Z0d2Fy
ZSBGb3VuZGF0aW9uLCBJbmMuCiAqICBDb3B5cmlnaHQgKEMpIDIwMDMgIE5JSUJFIFl1dGFrYSA8
Z25paWJlQG0xN24ub3JnPgogKgogKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJl
ZGlzdHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5CiAqICBpdCB1bmRlciB0aGUgdGVybXMgb2YgdGhl
IEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFzIHB1Ymxpc2hlZCBieQogKiAgdGhlIEZyZWUg
U29mdHdhcmUgRm91bmRhdGlvbiwgZWl0aGVyIHZlcnNpb24gMyBvZiB0aGUgTGljZW5zZSwgb3IK
ICogIChhdCB5b3VyIG9wdGlvbikgYW55IGxhdGVyIHZlcnNpb24uCiAqCiAqICBHUlVCIGlzIGRp
c3RyaWJ1dGVkIGluIHRoZSBob3BlIHRoYXQgaXQgd2lsbCBiZSB1c2VmdWwsCiAqICBidXQgV0lU
SE9VVCBBTlkgV0FSUkFOVFk7IHdpdGhvdXQgZXZlbiB0aGUgaW1wbGllZCB3YXJyYW50eSBvZgog
KiAgTUVSQ0hBTlRBQklMSVRZIG9yIEZJVE5FU1MgRk9SIEEgUEFSVElDVUxBUiBQVVJQT1NFLiAg
U2VlIHRoZQogKiAgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgZm9yIG1vcmUgZGV0YWlscy4K
ICoKICogIFlvdSBzaG91bGQgaGF2ZSByZWNlaXZlZCBhIGNvcHkgb2YgdGhlIEdOVSBHZW5lcmFs
IFB1YmxpYyBMaWNlbnNlCiAqICBhbG9uZyB3aXRoIEdSVUIuICBJZiBub3QsIHNlZSA8aHR0cDov
L3d3dy5nbnUub3JnL2xpY2Vuc2VzLz4uCiAqLwoKI2luY2x1ZGUgPGdydWIvZGwuaD4KI2luY2x1
ZGUgPGdydWIvZXJyLmg+CiNpbmNsdWRlIDxncnViL2V4dGNtZC5oPgojaW5jbHVkZSA8Z3J1Yi9m
aWxlLmg+CiNpbmNsdWRlIDxncnViL2kxOG4uaD4KI2luY2x1ZGUgPGdydWIvbWlzYy5oPgojaW5j
bHVkZSA8Z3J1Yi9yZWxvY2F0b3IuaD4KI2luY2x1ZGUgPGdydWIvdHlwZXMuaD4KCkdSVUJfTU9E
X0xJQ0VOU0UoIkdQTHYzIik7CgpzdGF0aWMgc3RydWN0IGdydWJfcmVsb2NhdG9yKiByZWw7Cgpz
dGF0aWMgZ3J1Yl9leHRjbWRfdCBjbWQ7CgpzdGF0aWMgY29uc3Qgc3RydWN0IGdydWJfYXJnX29w
dGlvbiBvcHRpb25zW10gPSB7CiAgIHsic2tpcCIsICdzJywgMCwgTl8oIlNraXAgb2Zmc2V0IGJ5
dGVzIGZyb20gZmlsZS4iKSwgMCwgQVJHX1RZUEVfSU5UfSwKICAgezAsIDAsIDAsIDAsIDAsIDB9
Cn07CgpzdGF0aWMgZ3J1Yl9lcnJfdApncnViX2NtZF9sb2FkZmlsZShncnViX2V4dGNtZF9jb250
ZXh0X3QgY3R4dCwgaW50IGFyZ2MsIGNoYXIqKiBhcmd2KSB7CiAgc3RydWN0IGdydWJfYXJnX2xp
c3QqIHN0YXRlID0gY3R4dC0+c3RhdGU7CiAgZ3J1Yl9maWxlX3QgZmlsZTsKICBncnViX3JlbG9j
YXRvcl9jaHVua190IGNodW5rOwogIGNoYXIqIGRlc3Q7CiAgZ3J1Yl9vZmZfdCBza2lwLCBzaXpl
OwogIGdydWJfc3NpemVfdCBkb25lOwoKICBpZihhcmdjICE9IDIpIHsKICAgIHJldHVybiBncnVi
X2Vycm9yKEdSVUJfRVJSX0JBRF9BUkdVTUVOVCwKICAgICAgICAgICAgICAgICAgICAgICJmaWxl
IG5hbWUgYW5kIG1lbW9yeSBhZGRyZXNzIHJlcXVpcmVkIik7CiAgfQogIHNraXAgPSAoZ3J1Yl9v
ZmZfdCkoc3RhdGVbMF0uc2V0ID8gZ3J1Yl9zdHJ0b3VsbChzdGF0ZVswXS5hcmcsIDAsIDApIDog
MCk7CiAgZmlsZSA9IGdydWJfZmlsZV9vcGVuKGFyZ3ZbMF0pOwogIGlmKCFmaWxlKSB7CiAgICBy
ZXR1cm4gZ3J1Yl9lcnJubzsKICB9CiAgc2l6ZSA9IGdydWJfZmlsZV9zaXplKGZpbGUpOwogIGlm
KHNpemUgPT0gR1JVQl9GSUxFX1NJWkVfVU5LTk9XTikgewogICAgcmV0dXJuIGdydWJfZXJyb3Io
R1JVQl9FUlJfRklMRV9SRUFEX0VSUk9SLAogICAgICAgICAgICAgICAgICAgICAgImNvdWxkIG5v
dCBkZXRlcm1pbmUgc2l6ZSBvZiAlcyIsIGFyZ3ZbMF0pOwogIH0KICBpZihza2lwID49IHNpemUp
IHsKICAgIHJldHVybiBncnViX2Vycm9yKEdSVUJfRVJSX0JBRF9BUkdVTUVOVCwKICAgICAgICAg
ICAgICAgICAgICAgICJjYW5ub3Qgc2tpcCAlbGx1IGJ5dGVzLCBmaWxlIGlzIG9ubHkgJWxsdSIs
IHNraXAsIHNpemUpOwogIH0KICBpZihncnViX3JlbG9jYXRvcl9hbGxvY19jaHVua19hZGRyKHJl
bCwgJmNodW5rLAogICAgICAgKGdydWJfcGh5c19hZGRyX3QpZ3J1Yl9zdHJ0b3VsbChhcmd2WzFd
LCAwLCAwKSwgc2l6ZSkpIHsKICAgIHJldHVybiBncnViX2Vycm5vOwogIH0KICBkZXN0ID0gZ2V0
X3ZpcnR1YWxfY3VycmVudF9hZGRyZXNzKGNodW5rKTsKICBpZihza2lwID4gMCkgewogICAgZ3J1
Yl9wcmludGYoIlNraXBwaW5nICVsbHUgYnl0ZXMgZnJvbSAlcy4uLlxuIiwgc2tpcCwgYXJndlsw
XSk7CiAgICBzaXplIC09IHNraXA7CiAgICBpZihncnViX2ZpbGVfc2Vla2FibGUoZmlsZSkpIHsK
ICAgICAgZ3J1Yl9maWxlX3NlZWsoZmlsZSwgc2tpcCk7CiAgICB9IGVsc2Ugd2hpbGUoc2tpcCA+
IDAgJiYgKGRvbmUgPSBncnViX2ZpbGVfcmVhZChmaWxlLCBkZXN0LCBza2lwKSkgPiAwKSB7CiAg
ICAgIHNraXAgLT0gZG9uZTsKICAgIH0KICB9CiAgZ3J1Yl9wcmludGYoIkxvYWRpbmcgJWxsdSBi
eXRlcyBmcm9tICVzIHRvICVwLi4uXG4iLCBzaXplLCBhcmd2WzBdLCBkZXN0KTsKICB3aGlsZShz
aXplID4gMCAmJiAoZG9uZSA9IGdydWJfZmlsZV9yZWFkKGZpbGUsIGRlc3QsIHNpemUpKSA+IDAp
IHsKICAgIGRlc3QgKz0gZG9uZTsKICAgIHNpemUgLT0gZG9uZTsKICB9CiAgZ3J1Yl9maWxlX2Ns
b3NlKGZpbGUpOwogIGlmKHNpemUgPiAwKSB7CiAgICByZXR1cm4gZ3J1Yl9lcnJvcihHUlVCX0VS
Ul9GSUxFX1JFQURfRVJST1IsCiAgICAgICAgICAgICAgICAgICAgICAiZWFybHkgc3RvcCB3aGls
ZSByZWFkaW5nICVzOiAlbGx1IGJ5dGVzIG1pc3NpbmciLAogICAgICAgICAgICAgICAgICAgICAg
YXJndlswXSwgc2l6ZSk7CiAgfQogIHJldHVybiAwOwp9CgpHUlVCX01PRF9JTklUKGxvYWRmaWxl
KSB7CiAgcmVsID0gZ3J1Yl9yZWxvY2F0b3JfbmV3KCk7CiAgY21kID0gZ3J1Yl9yZWdpc3Rlcl9l
eHRjbWQoImxvYWRmaWxlIiwgZ3J1Yl9jbWRfbG9hZGZpbGUsIDAsCiAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgTl8oIltPUFRJT05TXSBGSUxFIEFERFIiKSwKICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICBOXygiTG9hZCBhIGZpbGUgdG8gbWVtb3J5LiIpLCBvcHRpb25zKTsKfQoKR1JV
Ql9NT0RfRklOSShsb2FkZmlsZSkgewogIGdydWJfdW5yZWdpc3Rlcl9leHRjbWQoY21kKTsKICBn
cnViX3JlbG9jYXRvcl91bmxvYWQocmVsKTsKfQo=
--000325572cb29de07c04a5eaa393--

