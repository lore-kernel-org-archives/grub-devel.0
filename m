Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hYY4H-0007I6-Jv
	for mharc-grub-devel@gnu.org; Wed, 05 Jun 2019 11:43:13 -0400
Received: from eggs.gnu.org ([209.51.188.92]:46832)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sonnie.hook@gmail.com>) id 1hYY4B-0007FN-Ue
	for grub-devel@gnu.org; Wed, 05 Jun 2019 11:43:09 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sonnie.hook@gmail.com>) id 1hYY3Y-0002kg-CK
	for grub-devel@gnu.org; Wed, 05 Jun 2019 11:42:30 -0400
Received: from mail-ed1-x535.google.com ([2a00:1450:4864:20::535]:43057)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <sonnie.hook@gmail.com>)
	id 1hYY3W-0002Xf-HE
	for grub-devel@gnu.org; Wed, 05 Jun 2019 11:42:28 -0400
Received: by mail-ed1-x535.google.com with SMTP id w33so6380414edb.10
	for <grub-devel@gnu.org>; Wed, 05 Jun 2019 08:42:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:from:date:message-id:subject:to;
	bh=Dj7LQUFq/z6xoK0AkcRG2wv9gILI7AmWotLPAFBvEvs=;
	b=CKvtk9LKK+qAypuB5A+zLgWTsOUC6dtDZyiRnbX4Fy8HR+6cJ/tAyqgwSGvjGxsgx4
	hG2JvuTCAH66u9JH/namrLKmQymLZuz4ot2HPRX95mVzHUpjnv2R8zb7IhEpPg0YKaYk
	88wvYa0v1uyK2ZYUDa9CZ0vtwwUueFcTqZOeUq2a5yVhCiDmppYeK/JLV+aCUoBG1VCK
	Kt3cVuhpgARWVF6EmI8L2Q13EZFld2pHHStXB1gaMfLeQ75QvJcoypaL561Ho+u7ieKz
	wgHI3dfLnhpV/+21b/rVeR1a0Xp7a72ppu2UPeJSlFVAPbWqc2JRqpnlOxvpvZIEViZO
	jILQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
	bh=Dj7LQUFq/z6xoK0AkcRG2wv9gILI7AmWotLPAFBvEvs=;
	b=BTrpsVLsG6TuUzpngRqzxVGZ51IivcaFSZZ6g6/HihXByS8Jn8B67vISbCytLnAeu6
	jq5yy7JkHyItF645IK0CAV3yT98PVwTY0tz0MyvhNrQ+qxHQKgp5mF9CMJrquTA+Cqjd
	d0AH43ifgTrWvErCzNQDyDxOOj8JYrdAnObWvnf9/k3FCQrLf+nR2kKRBGgk0MapQe9T
	AR+L6QwlBLq9OeLPNT71gtgr0t5nA5KhJw636cQyW3ZDfnv6bjXpkaCBfZUwAiAmPMru
	9lxQvqaGuz92SSfQzSfzVAmjodJy8EzOjL/hLJ9vI2yFgPwNANFdeG10fSgcbakEg05f
	6znw==
X-Gm-Message-State: APjAAAVFD8hWsQjMB/L9Ccs+wHHLNcGQV7dMvB9c2mGX7s/E2mKVCNP+
	5TEB9pbZVJGVCZmqeJC/exZ9IcrgNlNc7VBh3xhD/YdoXsY=
X-Google-Smtp-Source: APXvYqwAC4yV8VsA3QYGLqK9Qee/kpr1Uz0hKjpUtprbpeuDTwDhfs2yE7YNt66IwvMqgZNi36g0+CGd8Oy5q/WLcCw=
X-Received: by 2002:a50:f286:: with SMTP id f6mr5426684edm.44.1559749341592;
	Wed, 05 Jun 2019 08:42:21 -0700 (PDT)
MIME-Version: 1.0
From: Sonnie Hook <sonnie.hook@gmail.com>
Date: Wed, 5 Jun 2019 23:42:10 +0800
Message-ID: <CAKKxTjRbopVHF+EzdLEgAg83gmD6ocAbm8-aLeiOqp6FnmXmMw@mail.gmail.com>
Subject: Summary: GRUB installed but boot failed on Fujitsu M10-4
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="00000000000071c087058a95712b"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::535
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 05 Jun 2019 15:43:09 -0000

--00000000000071c087058a95712b
Content-Type: text/plain; charset="UTF-8"

This is an Fujitsu M10-4 machine. DVD drive is installed on rear USB. Flash
disk is installed on front USB.

cdrom is an alias of /pci@8000/pci@4/pci@0/pci@1/pci@0/usb@4,1/storage@1
/disk

When booting from cdrom, the first lines are pasted below. I'm not sure if
this is a problem:
[    1.265722] pci_sun4v: pci_iotsb_conf failed error: 6
[    1.265754] pci_sun4v: Error creating ATU IOTSB
[    1.265760] pci_sun4v: ATU init failed, err=6
[    1.285642] pci_sun4v: pci_iotsb_conf failed error: 6
[    1.285672] pci_sun4v: Error creating ATU IOTSB
[    1.285676] pci_sun4v: ATU init failed, err=6
[    1.306054] pci_sun4v: pci_iotsb_conf failed error: 6
[    1.306085] pci_sun4v: Error creating ATU IOTSB
[    1.306090] pci_sun4v: ATU init failed, err=6
[    1.326480] pci_sun4v: pci_iotsb_conf failed error: 6
[    1.326512] pci_sun4v: Error creating ATU IOTSB
[    1.326517] pci_sun4v: ATU init failed, err=6

The whole installation procedure is fine. After installing GRUB on
/dev/sda1, I entered a shell and installed GRUB on /dev/sdb1 manually.
Below are some outputs of commands that might help.

# archdetect
sparc64/sun4v_gpt


# partmap /dev/sda
gpt

# parted /dev/sda print
Model: LSI Logical Volume (scsi)
Disk /dev/sda: 599GB
Sector size (logical/physical): 512B/4096B
Partition Table: gpt
Disk Flags:

Number  Start   End     Size    File system     Name  Flags
 1      1049kB  10.5MB  9437kB                     bios_grub
 2      10.5MB  533GB   533GB   ext4
 3      533GB   599GB   66.4GB  linux-swap(v1)

# parted /dev/sdb print
Model: Generic Flash Disk (scsi)
Disk /dev/sdb: 8179MB
Sector size (logical/physical): 512B/512B
Partition Table: gpt
Disk Flags:

Number  Start   End     Size    File system  Name  Flags
 1      1049kB  30.4MB  29.4MB  ntfs               bios_grub

# mount -o bind /dev /target/dev
# mount -o bind /proc /target/proc
# mount -o bind /sys /target/sys
# chroot /target

# grub-ofpathname /dev/sda1
/pci@8000/pci@4/pci@0/pci@0/scsi@0/disk@w0,0:a
# grub-ofpathname /dev/sdb1
/pci@8000/pci@4/pci@0/pci@1/pci@0/usb@4,1/disk@0,0:a

# grub-install --force-extra-removable "/dev/sdb"
Installing for sparc64-ieee1275 platform.
Installation finished. No error reported.

-------

{0} ok cd /packages/disk-label
{0} ok .properties
gpt
supported-labels gpt
sun
mbr
name disk-label

{0} ok boot /pci@8000/pci@4/pci@0/pci@0/scsi@0/disk@w0,0:a
Boot device: /pci@8000/pci@4/pci@0/pci@0/scsi@0/disk@w0,0:a  File and args:

Can't open boot device

{0} ok boot /pci@8000/pci@4/pci@0/pci@1/pci@0/usb@4,1/disk@0,0:a
Boot device: /pci@8000/pci@4/pci@0/pci@1/pci@0/usb@4,1/disk@0,0:a  File and
args:
GRUB Loading kernel.
vitual-device not found.
ERROR: Last Trap: Fast Data Access MMU Miss
TL:   1

%TL:1 %TT:68 %TPC:127a0 %TnPC:127a4
%TSTATE:1602  %CWP:2
   %PSTATE:16 AG:0 IE:1 PRIV:1 AM:0 PEF:1 RED:0 MM:0 TLE:0 CLE:0 MG:0 IG:0
   %ASI:0  %CCR:0  XCC:nzvc   ICC:nzvc

%TL:2 %TT:183 %TPC:f0249ccc %TnPC:f0200d00
%TSTATE:10000001402  %CWP:2
   %PSTATE:14 AG:0 IE:0 PRIV:1 AM:0 PEF:1 RED:0 MM:0 TLE:0 CLE:0 MG:0 IG:0
   %ASI:0  %CCR:0  XCC:nzvc   ICC:nzvc

        INs             LOCALs          OUTs
0:             254c0         2d3c2808            25360
1:                 0         6db08fa4                0
2:             257c2                0                0
3:             255e0                0                3
4:             2c200         ffb06cb0            25620
5:                 0         fefc57f8            25520
6:             6b2b1         f0285e54            6b201
7:              53d8         f022a2fc            11e10

        Normal          GL=1
0:                 0                0
1:                 0                2
2:                 0     7c000fffc000
3:                 0     7c0000400740
4:             19000     7c000fffc000
5:                2f     7c000ff53a90
6:                 0     7c000ff53d60
7:                 0         f0249c04
%PC  127a0 %nPC 127a4
%TBA f0200000 %CCR 16 XCC:nzvC   ICC:nZVc
alive-check-started-number = 8

Instruction Fault Address:            25e000
Instruction Fault Context:                 0
Data Fault Address:                        0
Data Fault Context:                        0

Instruction code: d80a4001


            255e0
                0
            19028
            2c1a0
            2a180
 fee58c3800000004
              63c
       100000000c
                0
            25820
                3

--00000000000071c087058a95712b
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: base64

PGRpdiBkaXI9Imx0ciI+VGhpcyBpcyBhbiBGdWppdHN1IE0xMC00IG1hY2hpbmUuIERWRCBkcml2
ZSBpcyBpbnN0YWxsZWQgb24gcmVhciBVU0IuIEZsYXNoIGRpc2sgaXMgaW5zdGFsbGVkIG9uIGZy
b250IFVTQi48YnI+PGJyPmNkcm9tIGlzIGFuIGFsaWFzIG9mIC9wY2lAODAwMC9wY2lANC9wY2lA
MC9wY2lAMS9wY2lAMC91c2JANCwxL3N0b3JhZ2VAMS9kaXNrPGJyPjxicj5XaGVuIGJvb3Rpbmcg
ZnJvbSBjZHJvbSwgdGhlIGZpcnN0IGxpbmVzIGFyZSBwYXN0ZWQgYmVsb3cuIEkmIzM5O20gbm90
IHN1cmUgaWYgdGhpcyBpcyBhIHByb2JsZW06PGJyPlsgwqAgwqAxLjI2NTcyMl0gcGNpX3N1bjR2
OiBwY2lfaW90c2JfY29uZiBmYWlsZWQgZXJyb3I6IDY8YnI+WyDCoCDCoDEuMjY1NzU0XSBwY2lf
c3VuNHY6IEVycm9yIGNyZWF0aW5nIEFUVSBJT1RTQjxicj5bIMKgIMKgMS4yNjU3NjBdIHBjaV9z
dW40djogQVRVIGluaXQgZmFpbGVkLCBlcnI9Njxicj5bIMKgIMKgMS4yODU2NDJdIHBjaV9zdW40
djogcGNpX2lvdHNiX2NvbmYgZmFpbGVkIGVycm9yOiA2PGJyPlsgwqAgwqAxLjI4NTY3Ml0gcGNp
X3N1bjR2OiBFcnJvciBjcmVhdGluZyBBVFUgSU9UU0I8YnI+WyDCoCDCoDEuMjg1Njc2XSBwY2lf
c3VuNHY6IEFUVSBpbml0IGZhaWxlZCwgZXJyPTY8YnI+WyDCoCDCoDEuMzA2MDU0XSBwY2lfc3Vu
NHY6IHBjaV9pb3RzYl9jb25mIGZhaWxlZCBlcnJvcjogNjxicj5bIMKgIMKgMS4zMDYwODVdIHBj
aV9zdW40djogRXJyb3IgY3JlYXRpbmcgQVRVIElPVFNCPGJyPlsgwqAgwqAxLjMwNjA5MF0gcGNp
X3N1bjR2OiBBVFUgaW5pdCBmYWlsZWQsIGVycj02PGJyPlsgwqAgwqAxLjMyNjQ4MF0gcGNpX3N1
bjR2OiBwY2lfaW90c2JfY29uZiBmYWlsZWQgZXJyb3I6IDY8YnI+WyDCoCDCoDEuMzI2NTEyXSBw
Y2lfc3VuNHY6IEVycm9yIGNyZWF0aW5nIEFUVSBJT1RTQjxicj5bIMKgIMKgMS4zMjY1MTddIHBj
aV9zdW40djogQVRVIGluaXQgZmFpbGVkLCBlcnI9Njxicj48YnI+VGhlIHdob2xlIGluc3RhbGxh
dGlvbiBwcm9jZWR1cmUgaXMgZmluZS4gQWZ0ZXIgaW5zdGFsbGluZyBHUlVCIG9uIC9kZXYvc2Rh
MSwgSSBlbnRlcmVkIGEgc2hlbGwgYW5kIGluc3RhbGxlZCBHUlVCIG9uIC9kZXYvc2RiMSBtYW51
YWxseS4gQmVsb3cgYXJlIHNvbWUgb3V0cHV0cyBvZiBjb21tYW5kcyB0aGF0IG1pZ2h0IGhlbHAu
PGJyPjxicj4jIGFyY2hkZXRlY3Q8YnI+c3BhcmM2NC9zdW40dl9ncHQgwqAgwqAgwqAgwqAgwqAg
wqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAg
wqAgwqAgwqAgwqAgwqAgwqAgwqAgPGJyPjxicj4jIHBhcnRtYXAgL2Rldi9zZGE8YnI+Z3B0PGJy
Pjxicj4jIHBhcnRlZCAvZGV2L3NkYSBwcmludCA8YnI+TW9kZWw6IExTSSBMb2dpY2FsIFZvbHVt
ZSAoc2NzaSkgPGJyPkRpc2sgL2Rldi9zZGE6IDU5OUdCIDxicj5TZWN0b3Igc2l6ZSAobG9naWNh
bC9waHlzaWNhbCk6IDUxMkIvNDA5NkI8YnI+UGFydGl0aW9uIFRhYmxlOiBncHQgPGJyPkRpc2sg
RmxhZ3M6IDxicj48YnI+TnVtYmVyIMKgU3RhcnQgwqAgRW5kIMKgIMKgIFNpemUgwqAgwqBGaWxl
IHN5c3RlbSDCoCDCoCBOYW1lIMKgRmxhZ3M8YnI+wqAxIMKgIMKgIMKgMTA0OWtCIMKgMTAuNU1C
IMKgOTQzN2tCIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIGJpb3NfZ3J1Yjxicj7CoDIg
wqAgwqAgwqAxMC41TUIgwqA1MzNHQiDCoCA1MzNHQiDCoCBleHQ0PGJyPsKgMyDCoCDCoCDCoDUz
M0dCIMKgIDU5OUdCIMKgIDY2LjRHQiDCoGxpbnV4LXN3YXAodjEpPGJyPjxicj4jIHBhcnRlZCAv
ZGV2L3NkYiBwcmludDxicj5Nb2RlbDogR2VuZXJpYyBGbGFzaCBEaXNrIChzY3NpKTxicj5EaXNr
IC9kZXYvc2RiOiA4MTc5TUI8YnI+U2VjdG9yIHNpemUgKGxvZ2ljYWwvcGh5c2ljYWwpOiA1MTJC
LzUxMkI8YnI+UGFydGl0aW9uIFRhYmxlOiBncHQ8YnI+RGlzayBGbGFnczogPGJyPjxicj5OdW1i
ZXIgwqBTdGFydCDCoCBFbmQgwqAgwqAgU2l6ZSDCoCDCoEZpbGUgc3lzdGVtIMKgTmFtZSDCoEZs
YWdzPGJyPsKgMSDCoCDCoCDCoDEwNDlrQiDCoDMwLjRNQiDCoDI5LjRNQiDCoG50ZnMgwqAgwqAg
wqAgwqAgwqAgwqAgwqAgYmlvc19ncnViPGJyPsKgPGJyPiMgbW91bnQgLW8gYmluZCAvZGV2IC90
YXJnZXQvZGV2PGJyPiMgbW91bnQgLW8gYmluZCAvcHJvYyAvdGFyZ2V0L3Byb2M8YnI+IyBtb3Vu
dCAtbyBiaW5kIC9zeXMgL3RhcmdldC9zeXM8YnI+IyBjaHJvb3QgL3RhcmdldDxicj48YnI+IyBn
cnViLW9mcGF0aG5hbWUgL2Rldi9zZGExPGJyPi9wY2lAODAwMC9wY2lANC9wY2lAMC9wY2lAMC9z
Y3NpQDAvZGlza0B3MCwwOmE8YnI+IyBncnViLW9mcGF0aG5hbWUgL2Rldi9zZGIxPGJyPi9wY2lA
ODAwMC9wY2lANC9wY2lAMC9wY2lAMS9wY2lAMC91c2JANCwxL2Rpc2tAMCwwOmE8YnI+PGJyPiMg
Z3J1Yi1pbnN0YWxsIC0tZm9yY2UtZXh0cmEtcmVtb3ZhYmxlICZxdW90Oy9kZXYvc2RiJnF1b3Q7
PGJyPkluc3RhbGxpbmcgZm9yIHNwYXJjNjQtaWVlZTEyNzUgcGxhdGZvcm0uPGJyPkluc3RhbGxh
dGlvbiBmaW5pc2hlZC4gTm8gZXJyb3IgcmVwb3J0ZWQuPGJyPjxicj4tLS0tLS0tPGJyPjxicj57
MH0gb2sgY2QgL3BhY2thZ2VzL2Rpc2stbGFiZWw8YnI+ezB9IG9rIC5wcm9wZXJ0aWVzPGJyPmdw
dDxicj5zdXBwb3J0ZWQtbGFiZWxzCWdwdDxicj5zdW48YnI+bWJyPGJyPm5hbWUJCQlkaXNrLWxh
YmVsPGJyPjxicj57MH0gb2sgYm9vdCAvcGNpQDgwMDAvcGNpQDQvcGNpQDAvcGNpQDAvc2NzaUAw
L2Rpc2tAdzAsMDphPGJyPkJvb3QgZGV2aWNlOiAvcGNpQDgwMDAvcGNpQDQvcGNpQDAvcGNpQDAv
c2NzaUAwL2Rpc2tAdzAsMDphIMKgRmlsZSBhbmQgYXJnczogPGJyPjxicj5DYW4mIzM5O3Qgb3Bl
biBib290IGRldmljZTxicj48YnI+ezB9IG9rIGJvb3QgL3BjaUA4MDAwL3BjaUA0L3BjaUAwL3Bj
aUAxL3BjaUAwL3VzYkA0LDEvZGlza0AwLDA6YTxicj5Cb290IGRldmljZTogL3BjaUA4MDAwL3Bj
aUA0L3BjaUAwL3BjaUAxL3BjaUAwL3VzYkA0LDEvZGlza0AwLDA6YSDCoEZpbGUgYW5kIGFyZ3M6
IDxicj5HUlVCIExvYWRpbmcga2VybmVsLjxicj52aXR1YWwtZGV2aWNlIG5vdCBmb3VuZC48YnI+
RVJST1I6IExhc3QgVHJhcDogRmFzdCBEYXRhIEFjY2VzcyBNTVUgTWlzczxicj5UTDogwqAgMSA8
YnI+PGJyPiVUTDoxICVUVDo2OCAlVFBDOjEyN2EwICVUblBDOjEyN2E0IDxicj4lVFNUQVRFOjE2
MDIgwqAlQ1dQOjIgPGJyPsKgIMKgJVBTVEFURToxNiBBRzowIElFOjEgUFJJVjoxIEFNOjAgUEVG
OjEgUkVEOjAgTU06MCBUTEU6MCBDTEU6MCBNRzowIElHOjAgPGJyPsKgIMKgJUFTSTowIMKgJUND
UjowIMKgWENDOm56dmMgwqAgSUNDOm56dmM8YnI+PGJyPiVUTDoyICVUVDoxODMgJVRQQzpmMDI0
OWNjYyAlVG5QQzpmMDIwMGQwMCA8YnI+JVRTVEFURToxMDAwMDAwMTQwMiDCoCVDV1A6MiA8YnI+
wqAgwqAlUFNUQVRFOjE0IEFHOjAgSUU6MCBQUklWOjEgQU06MCBQRUY6MSBSRUQ6MCBNTTowIFRM
RTowIENMRTowIE1HOjAgSUc6MCA8YnI+wqAgwqAlQVNJOjAgwqAlQ0NSOjAgwqBYQ0M6bnp2YyDC
oCBJQ0M6bnp2Yzxicj48YnI+wqAgwqAgwqAgwqAgSU5zIMKgIMKgIMKgIMKgIMKgIMKgIExPQ0FM
cyDCoCDCoCDCoCDCoCDCoE9VVHM8YnI+MDogwqAgwqAgwqAgwqAgwqAgwqAgMjU0YzAgwqAgwqAg
wqAgwqAgMmQzYzI4MDggwqAgwqAgwqAgwqAgwqAgwqAyNTM2MDxicj4xOiDCoCDCoCDCoCDCoCDC
oCDCoCDCoCDCoCAwIMKgIMKgIMKgIMKgIDZkYjA4ZmE0IMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKg
MDxicj4yOiDCoCDCoCDCoCDCoCDCoCDCoCAyNTdjMiDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoDAg
wqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAwPGJyPjM6IMKgIMKgIMKgIMKgIMKgIMKgIDI1NWUwIMKg
IMKgIMKgIMKgIMKgIMKgIMKgIMKgMCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoDM8YnI+NDogwqAg
wqAgwqAgwqAgwqAgwqAgMmMyMDAgwqAgwqAgwqAgwqAgZmZiMDZjYjAgwqAgwqAgwqAgwqAgwqAg
wqAyNTYyMDxicj41OiDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCAwIMKgIMKgIMKgIMKgIGZlZmM1
N2Y4IMKgIMKgIMKgIMKgIMKgIMKgMjU1MjA8YnI+NjogwqAgwqAgwqAgwqAgwqAgwqAgNmIyYjEg
wqAgwqAgwqAgwqAgZjAyODVlNTQgwqAgwqAgwqAgwqAgwqAgwqA2YjIwMTxicj43OiDCoCDCoCDC
oCDCoCDCoCDCoCDCoDUzZDggwqAgwqAgwqAgwqAgZjAyMmEyZmMgwqAgwqAgwqAgwqAgwqAgwqAx
MWUxMDxicj48YnI+wqAgwqAgwqAgwqAgTm9ybWFsIMKgIMKgIMKgIMKgIMKgR0w9MTxicj4wOiDC
oCDCoCDCoCDCoCDCoCDCoCDCoCDCoCAwIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgMDxicj4xOiDC
oCDCoCDCoCDCoCDCoCDCoCDCoCDCoCAwIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgMjxicj4yOiDC
oCDCoCDCoCDCoCDCoCDCoCDCoCDCoCAwIMKgIMKgIDdjMDAwZmZmYzAwMDxicj4zOiDCoCDCoCDC
oCDCoCDCoCDCoCDCoCDCoCAwIMKgIMKgIDdjMDAwMDQwMDc0MDxicj40OiDCoCDCoCDCoCDCoCDC
oCDCoCAxOTAwMCDCoCDCoCA3YzAwMGZmZmMwMDA8YnI+NTogwqAgwqAgwqAgwqAgwqAgwqAgwqAg
wqAyZiDCoCDCoCA3YzAwMGZmNTNhOTA8YnI+NjogwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgMCDC
oCDCoCA3YzAwMGZmNTNkNjA8YnI+NzogwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgMCDCoCDCoCDC
oCDCoCBmMDI0OWMwNDxicj4lUEMgwqAxMjdhMCAlblBDIDEyN2E0IDxicj4lVEJBIGYwMjAwMDAw
ICVDQ1IgMTYgWENDOm56dkMgwqAgSUNDOm5aVmM8YnI+YWxpdmUtY2hlY2stc3RhcnRlZC1udW1i
ZXIgPSA4IDxicj48YnI+SW5zdHJ1Y3Rpb24gRmF1bHQgQWRkcmVzczogwqAgwqAgwqAgwqAgwqAg
wqAyNWUwMDA8YnI+SW5zdHJ1Y3Rpb24gRmF1bHQgQ29udGV4dDogwqAgwqAgwqAgwqAgwqAgwqAg
wqAgwqAgMDxicj5EYXRhIEZhdWx0IEFkZHJlc3M6IMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKg
IMKgIMKgIMKgMDxicj5EYXRhIEZhdWx0IENvbnRleHQ6IMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKg
IMKgIMKgIMKgIMKgMDxicj48YnI+SW5zdHJ1Y3Rpb24gY29kZTogZDgwYTQwMDE8YnI+PGJyPjxi
cj7CoCDCoCDCoCDCoCDCoCDCoCAyNTVlMDxicj7CoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCAwPGJy
PsKgIMKgIMKgIMKgIMKgIMKgIDE5MDI4PGJyPsKgIMKgIMKgIMKgIMKgIMKgIDJjMWEwPGJyPsKg
IMKgIMKgIMKgIMKgIMKgIDJhMTgwPGJyPsKgZmVlNThjMzgwMDAwMDAwNDxicj7CoCDCoCDCoCDC
oCDCoCDCoCDCoCA2M2M8YnI+wqAgwqAgwqAgwqAxMDAwMDAwMDBjPGJyPsKgIMKgIMKgIMKgIMKg
IMKgIMKgIMKgIDA8YnI+wqAgwqAgwqAgwqAgwqAgwqAgMjU4MjA8YnI+wqAgwqAgwqAgwqAgwqAg
wqAgwqAgwqAgMzxicj48L2Rpdj4NCg==
--00000000000071c087058a95712b--

