Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NRebv-0002Lf-4r
	for mharc-grub-devel@gnu.org; Sun, 03 Jan 2010 23:32:07 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NRebt-0002JM-8N
	for grub-devel@gnu.org; Sun, 03 Jan 2010 23:32:05 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NRebn-0002F4-Ux
	for grub-devel@gnu.org; Sun, 03 Jan 2010 23:32:04 -0500
Received: from [199.232.76.173] (port=47896 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NRebn-0002Ew-Oz
	for grub-devel@gnu.org; Sun, 03 Jan 2010 23:31:59 -0500
Received: from n17.bullet.mail.mud.yahoo.com ([68.142.206.144]:39348)
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <tibor.lapohos@rogers.com>) id 1NRebn-0000vk-40
	for grub-devel@gnu.org; Sun, 03 Jan 2010 23:31:59 -0500
Received: from [209.191.108.96] by n17.bullet.mail.mud.yahoo.com with NNFMP;
	04 Jan 2010 04:31:58 -0000
Received: from [76.13.13.26] by t3.bullet.mud.yahoo.com with NNFMP;
	04 Jan 2010 04:31:58 -0000
Received: from [68.142.237.89] by t3.bullet.mail.ac4.yahoo.com with NNFMP;
	04 Jan 2010 04:31:58 -0000
Received: from [216.252.110.140] by t5.bullet.re3.yahoo.com with NNFMP;
	04 Jan 2010 04:31:58 -0000
Received: from [127.0.0.1] by omp210.mail.re3.yahoo.com with NNFMP;
	04 Jan 2010 04:31:58 -0000
X-Yahoo-Newman-Property: ymail-3
X-Yahoo-Newman-Id: 234327.98505.bm@omp210.mail.re3.yahoo.com
Received: (qmail 83860 invoked by uid 60001); 4 Jan 2010 04:31:58 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=rogers.com; s=s1024;
	t=1262579518; bh=BBIJP7qvfonuE7BN74q9w0LVZtYJAjMZ/SKzFtcH5eg=;
	h=Message-ID:X-YMail-OSG:Received:X-Mailer:Date:From:Subject:To:MIME-Version:Content-Type;
	b=h5BqsNTQXLeqCd5xYqzHAJJ3djanMXgrgzB4Uv9O+N56PLddOSMayLlQwrQJZD4MSqa7GMuZzQDB418ebZjVEktkRTLy3jRE/YTlnKFulPOJh5v3T/ngKxQaNy1PgqItRdhxdxX7myJVQndV6X940hrJcCvPD3YGxgO/L33PakE=
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=rogers.com;
	h=Message-ID:X-YMail-OSG:Received:X-Mailer:Date:From:Subject:To:MIME-Version:Content-Type;
	b=r8ysxP/qn7iiiLaL7VegnhyvjUfyzLz4ioLlMIGwE/mBdkHExgFpwzHv6Z6QRI0gnva3ozSiLVWRyJz+l5+M5ihgi2zjKJ/PMjTs7xTQTS900Jv7Akgp3U/GMKZdRavKmbnsrCNIjf+Wz5pssu4Qd5zi2nbEwRqZav3Z3GyS/2Q=;
Message-ID: <124395.83609.qm@web88208.mail.re2.yahoo.com>
X-YMail-OSG: 5UQn3ZwVM1lhCZ52FBmwEytM3IVv0j7skQMz_9jOicOI..hM9bdjf1.zjUqfhpNvXA.22V7U_crcqARAEXiOdagSmfuNEmJkIFuykPkjKRRhrWgPr7xwy3o7AWIVK15_Pj62uykE9mcyIE0Ql_YVyuVALbvTh99VQ.uVm7_2yD8KSsZtPh2L9PhZJbQdgwyDhjYX3oThwtEN4bm9z_zn5RlweJI43usoAxMs0Kd3OY66Fcv4N0Pusy3aO.Oy.5JwDs3I6H87of6Rcb4foJVv7PkNPX9QZ3txPW.q2dyzcaMKKW2mfRI5I188_2s-
Received: from [99.224.176.102] by web88208.mail.re2.yahoo.com via HTTP;
	Sun, 03 Jan 2010 20:31:58 PST
X-Mailer: YahooMailClassic/9.0.20 YahooMailWebService/0.8.100.260964
Date: Sun, 3 Jan 2010 20:31:58 -0800 (PST)
From: Lapohos Tibor <tibor.lapohos@rogers.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="0-1927573769-1262579518=:83609"
X-detected-operating-system: by monty-python.gnu.org: FreeBSD 4.7-5.2 (or
	MacOS X 10.2-10.4) (2)
Subject: Re: grub-setup: error: no mapping exists for ... in GRUB2 v1.97.1
	on fake (IMSM) RAID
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
X-List-Received-Date: Mon, 04 Jan 2010 04:32:05 -0000

--0-1927573769-1262579518=:83609
Content-Type: multipart/alternative; boundary="0-582173567-1262579518=:83609"

--0-582173567-1262579518=:83609
Content-Type: text/plain; charset=us-ascii

.... forgot the files. Sorry,
Tibor
--0-582173567-1262579518=:83609
Content-Type: text/html; charset=us-ascii

<table cellspacing="0" cellpadding="0" border="0" ><tr><td valign="top" style="font: inherit;"><P class=plainMail>... forgot the files. Sorry,</DIV>
<P class=plainMail>Tibor</DIV></td></tr></table>
--0-582173567-1262579518=:83609--
--0-1927573769-1262579518=:83609
Content-Type: text/plain; name="dev_md127.txt"
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="dev_md127.txt"

L2Rldi9tZDEyNzoKICAgICAgICBWZXJzaW9uIDogaW1zbQogICAgIFJhaWQg
TGV2ZWwgOiBjb250YWluZXIKICBUb3RhbCBEZXZpY2VzIDogMgoKV29ya2lu
ZyBEZXZpY2VzIDogMgoKCiAgICAgICAgICAgVVVJRCA6IDQ2YTRmYzYwOjIx
NTU0ZGUxOjFlZGZhZDBmOmMxMzdkZGFjCiAgTWVtYmVyIEFycmF5cyA6Cgog
ICAgTnVtYmVyICAgTWFqb3IgICBNaW5vciAgIFJhaWREZXZpY2UKCiAgICAg
ICAwICAgICAgIDggICAgICAgIDAgICAgICAgIC0gICAgICAgIC9kZXYvc2Rh
CiAgICAgICAxICAgICAgIDggICAgICAgMTYgICAgICAgIC0gICAgICAgIC9k
ZXYvc2RiCg==

--0-1927573769-1262579518=:83609
Content-Type: text/plain; name="dev_md127-E.txt"
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="dev_md127-E.txt"

L2Rldi9tZDEyNzoKICAgICAgICAgIE1hZ2ljIDogSW50ZWwgUmFpZCBJU00g
Q2ZnIFNpZy4KICAgICAgICBWZXJzaW9uIDogMS4yLjAwCiAgICBPcmlnIEZh
bWlseSA6IGFkMTM5MmJiCiAgICAgICAgIEZhbWlseSA6IGFkMTM5MmJiCiAg
ICAgR2VuZXJhdGlvbiA6IDAwMDAwNDE2CiAgICAgICAgICAgVVVJRCA6IDQ2
YTRmYzYwOjIxNTU0ZGUxOjFlZGZhZDBmOmMxMzdkZGFjCiAgICAgICBDaGVj
a3N1bSA6IDBlZjA0NjM2IGNvcnJlY3QKICAgIE1QQiBTZWN0b3JzIDogMgog
ICAgICAgICAgRGlza3MgOiAyCiAgIFJBSUQgRGV2aWNlcyA6IDIKCiAgRGlz
azAwIFNlcmlhbCA6IDlWUzJBQTdNCiAgICAgICAgICBTdGF0ZSA6IGFjdGl2
ZQogICAgICAgICAgICAgSWQgOiAwMDAwMDAwMAogICAgVXNhYmxlIFNpemUg
OiAyOTMwMjcyNjU0ICgxMzk3LjI2IEdpQiAxNTAwLjMwIEdCKQoKW1ZvbHVt
ZTBdOgogICAgICAgICAgIFVVSUQgOiBiNTI5ZTRkNjoxZmI1MzdhYTpkMDBk
ZGNhYjo0NmUzN2EzYQogICAgIFJBSUQgTGV2ZWwgOiAxCiAgICAgICAgTWVt
YmVycyA6IDIKICAgICAgVGhpcyBTbG90IDogMAogICAgIEFycmF5IFNpemUg
OiAyNTE2NTgyNDAwICgxMjAwLjAwIEdpQiAxMjg4LjQ5IEdCKQogICBQZXIg
RGV2IFNpemUgOiAyNTE2NTgyNjY0ICgxMjAwLjAwIEdpQiAxMjg4LjQ5IEdC
KQogIFNlY3RvciBPZmZzZXQgOiAwCiAgICBOdW0gU3RyaXBlcyA6IDk4MzA0
MDAKICAgICBDaHVuayBTaXplIDogNjQgS2lCCiAgICAgICBSZXNlcnZlZCA6
IDAKICBNaWdyYXRlIFN0YXRlIDogaWRsZQogICAgICBNYXAgU3RhdGUgOiBu
b3JtYWwKICAgIERpcnR5IFN0YXRlIDogY2xlYW4KCltWb2x1bWUxXToKICAg
ICAgICAgICBVVUlEIDogNjk4ZTliODQ6YTBiMGU3Mzk6ZWU0NTM5YTM6YmZk
NWQ0MWYKICAgICBSQUlEIExldmVsIDogMAogICAgICAgIE1lbWJlcnMgOiAy
CiAgICAgIFRoaXMgU2xvdCA6IDAKICAgICBBcnJheSBTaXplIDogODI3MzY5
NDcyICgzOTQuNTIgR2lCIDQyMy42MSBHQikKICAgUGVyIERldiBTaXplIDog
NDEzNjg1MDAwICgxOTcuMjYgR2lCIDIxMS44MSBHQikKICBTZWN0b3IgT2Zm
c2V0IDogMjUxNjU4Njc2MAogICAgTnVtIFN0cmlwZXMgOiAxNjE1OTU2CiAg
ICAgQ2h1bmsgU2l6ZSA6IDEyOCBLaUIKICAgICAgIFJlc2VydmVkIDogMAog
IE1pZ3JhdGUgU3RhdGUgOiBpZGxlCiAgICAgIE1hcCBTdGF0ZSA6IG5vcm1h
bAogICAgRGlydHkgU3RhdGUgOiBjbGVhbgoKICBEaXNrMDEgU2VyaWFsIDog
OVZTMjlWSzUKICAgICAgICAgIFN0YXRlIDogYWN0aXZlCiAgICAgICAgICAg
ICBJZCA6IDAwMDEwMDAwCiAgICBVc2FibGUgU2l6ZSA6IDI5MzAyNzI2NTQg
KDEzOTcuMjYgR2lCIDE1MDAuMzAgR0IpCg==

--0-1927573769-1262579518=:83609
Content-Type: text/plain; name="dev_md126.txt"
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="dev_md126.txt"

L2Rldi9tZDEyNjoKICAgICAgQ29udGFpbmVyIDogL2Rldi9tZC9pbXNtMCwg
bWVtYmVyIDAKICAgICBSYWlkIExldmVsIDogcmFpZDEKICAgICBBcnJheSBT
aXplIDogMTI1ODI5MTIwMCAoMTIwMC4wMCBHaUIgMTI4OC40OSBHQikKICBV
c2VkIERldiBTaXplIDogMTI1ODI5MTMzMiAoMTIwMC4wMCBHaUIgMTI4OC40
OSBHQikKICAgUmFpZCBEZXZpY2VzIDogMgogIFRvdGFsIERldmljZXMgOiAy
CgogICAgVXBkYXRlIFRpbWUgOiBTdW4gSmFuICAzIDIyOjMzOjU3IDIwMTAK
ICAgICAgICAgIFN0YXRlIDogY2xlYW4KIEFjdGl2ZSBEZXZpY2VzIDogMgpX
b3JraW5nIERldmljZXMgOiAyCiBGYWlsZWQgRGV2aWNlcyA6IDAKICBTcGFy
ZSBEZXZpY2VzIDogMAoKICBEZWx0YSBEZXZpY2VzIDogMzI1OTQsICgtMzI1
OTItPjIpCiAgICAgIE5ldyBMZXZlbCA6IC11bmtub3duLQogIE5ldyBDaHVu
a3NpemUgOiAwSwoKCiAgICAgICAgICAgVVVJRCA6IGI1MjllNGQ2OjFmYjUz
N2FhOmQwMGRkY2FiOjQ2ZTM3YTNhCiAgICBOdW1iZXIgICBNYWpvciAgIE1p
bm9yICAgUmFpZERldmljZSBTdGF0ZQogICAgICAgMSAgICAgICA4ICAgICAg
ICAwICAgICAgICAwICAgICAgYWN0aXZlIHN5bmMgICAvZGV2L3NkYQogICAg
ICAgMCAgICAgICA4ICAgICAgIDE2ICAgICAgICAxICAgICAgYWN0aXZlIHN5
bmMgICAvZGV2L3NkYgo=

--0-1927573769-1262579518=:83609
Content-Type: text/plain; name="dev_md125.txt"
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="dev_md125.txt"

L2Rldi9tZDEyNToKICAgICAgQ29udGFpbmVyIDogL2Rldi9tZC9pbXNtMCwg
bWVtYmVyIDEKICAgICBSYWlkIExldmVsIDogcmFpZDAKICAgICBBcnJheSBT
aXplIDogNDEzNjg0NzM2ICgzOTQuNTIgR2lCIDQyMy42MSBHQikKICAgUmFp
ZCBEZXZpY2VzIDogMgogIFRvdGFsIERldmljZXMgOiAyCgogICAgICAgICAg
U3RhdGUgOiBjbGVhbgogQWN0aXZlIERldmljZXMgOiAyCldvcmtpbmcgRGV2
aWNlcyA6IDIKIEZhaWxlZCBEZXZpY2VzIDogMAogIFNwYXJlIERldmljZXMg
OiAwCgogICAgIENodW5rIFNpemUgOiAxMjhLCgogIERlbHRhIERldmljZXMg
OiAzMjUzMiwgKC0zMjUzMC0+MikKICAgICAgTmV3IExldmVsIDogLXVua25v
d24tCiAgTmV3IENodW5rc2l6ZSA6IDBLCgoKICAgICAgICAgICBVVUlEIDog
Njk4ZTliODQ6YTBiMGU3Mzk6ZWU0NTM5YTM6YmZkNWQ0MWYKICAgIE51bWJl
ciAgIE1ham9yICAgTWlub3IgICBSYWlkRGV2aWNlIFN0YXRlCiAgICAgICAx
ICAgICAgIDggICAgICAgIDAgICAgICAgIDAgICAgICBhY3RpdmUgc3luYyAg
IC9kZXYvc2RhCiAgICAgICAwICAgICAgIDggICAgICAgMTYgICAgICAgIDEg
ICAgICBhY3RpdmUgc3luYyAgIC9kZXYvc2RiCg==

--0-1927573769-1262579518=:83609--



