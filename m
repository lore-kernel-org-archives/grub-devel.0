Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NZgdJ-0000Rp-G9
	for mharc-grub-devel@gnu.org; Tue, 26 Jan 2010 03:18:45 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NZgdD-0000QN-UD
	for grub-devel@gnu.org; Tue, 26 Jan 2010 03:18:40 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NZgdC-0000PO-0t
	for grub-devel@gnu.org; Tue, 26 Jan 2010 03:18:38 -0500
Received: from [199.232.76.173] (port=60647 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NZgdB-0000PA-1u
	for grub-devel@gnu.org; Tue, 26 Jan 2010 03:18:37 -0500
Received: from mx20.gnu.org ([199.232.41.8]:42266)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <bvk.groups@gmail.com>)
	id 1NZgdA-0005yB-5D
	for grub-devel@gnu.org; Tue, 26 Jan 2010 03:18:36 -0500
Received: from qw-out-1920.google.com ([74.125.92.145])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bvk.groups@gmail.com>) id 1NZgd7-0002fs-LC
	for grub-devel@gnu.org; Tue, 26 Jan 2010 03:18:33 -0500
Received: by qw-out-1920.google.com with SMTP id 5so167561qwc.24
	for <grub-devel@gnu.org>; Tue, 26 Jan 2010 00:18:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=R6UJfZe+NprV+chW8BEACZxKvy0ZTrY3itgYv7nB3+k=;
	b=j3AzvyPcYRiSJ5JtewFH4t8fva4SqqYC4/87gQBTWM+npwYc+jCYna56e00rvWIVhj
	kW98mHQotjmPSBPQSNq44JtJj839KlANVdGcxV2OIZEmm5A8ctUkAdp9y2uvSVJY2oAl
	ul/K/K3y/2AeujA67zO9I92Kj9tOoCvcHx3u8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=FZUebTtxTh5x7RRvHQC5gMRH/ArTFxRl5iIHq+ev86ugV24sY6y/V4GvpgloBbOVqZ
	g5Byfp245JKpyT96SpanY/GWuS6Tq55TKba2sOQfd7/PTFs9uc80Cu5InlszDBoHlAK0
	Sbj9Iwiec/afQ2sbSp09qZuYSwEFIGhqpQUJg=
MIME-Version: 1.0
Received: by 10.220.121.168 with SMTP id h40mr1148502vcr.13.1264493911332; 
	Tue, 26 Jan 2010 00:18:31 -0800 (PST)
Date: Tue, 26 Jan 2010 13:48:31 +0530
Message-ID: <d019d53c1001260018l75c981b6re9e1c3cbfcb99168@mail.gmail.com>
From: BVK Chaitanya <bvk.groups@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=001636d33d1367d764047e0cee29
X-detected-operating-system: by mx20.gnu.org: GNU/Linux 2.6 (newer, 2)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: [PATCH] Making parenthesis part of word;
	fixes set root=(hd1,1) issue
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
X-List-Received-Date: Tue, 26 Jan 2010 08:18:40 -0000

--001636d33d1367d764047e0cee29
Content-Type: text/plain; charset=ISO-8859-1

Hi,


Recent lexer-rewrite merge into experimental has an issue, that it
rejects "set root=(hd1,1)" statement (because its not valid syntax in
BASH, which is what GRUB script was trying to emulate).  Attached
patch fixes this issue, by treating parenthesis as valid word
alphabets.



-- 
bvk.chaitanya

--001636d33d1367d764047e0cee29
Content-Type: text/plain; charset=US-ASCII; 
	name="make-parenthesis-as-valid-word-chars.patch.txt"
Content-Disposition: attachment; 
	filename="make-parenthesis-as-valid-word-chars.patch.txt"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_g4wez9ma0

PT09IG1vZGlmaWVkIGZpbGUgJ0NoYW5nZUxvZy5sZXhlci1yZXdyaXRlJwotLS0gQ2hhbmdlTG9n
LmxleGVyLXJld3JpdGUJMjAxMC0wMS0yMiAxMzozNzoyNyArMDAwMAorKysgQ2hhbmdlTG9nLmxl
eGVyLXJld3JpdGUJMjAxMC0wMS0yNSAxNjozMDozOCArMDAwMApAQCAtMSwzICsxLDggQEAKKzIw
MTAtMDEtMjUgIEJWSyBDaGFpdGFueWEgIDxidmsuZ3JvdXBzQGdtYWlsLmNvbT4KKworCSogc2Ny
aXB0L3l5bGV4Lmw6IEFjY2VwdCBwYXJlbnRoZXNpcyBhcyBwYXJ0IG9mIHdvcmQuCisJKiBzY3Jp
cHQvcGFyc2VyLnk6IFJlbW92ZSBHUlVCX1BBUlNFUl9UT0tFTl97TFBBUixSUEFSfSB0b2tlbnMu
CisKIDIwMTAtMDEtMTAgIEJWSyBDaGFpdGFueWEgIDxidmsuZ3JvdXBzQGdtYWlsLmNvbT4KIAog
CSogY29uZi9hbnktZW11LnJtazogQnVpbGQgcnVsZSB1cGRhdGVzLgoKPT09IG1vZGlmaWVkIGZp
bGUgJ3NjcmlwdC9wYXJzZXIueScKLS0tIHNjcmlwdC9wYXJzZXIueQkyMDEwLTAxLTIzIDA0OjQ2
OjA1ICswMDAwCisrKyBzY3JpcHQvcGFyc2VyLnkJMjAxMC0wMS0yNSAxNDozNzozMyArMDAwMApA
QCAtNDUsOCArNDUsNiBAQAogJXRva2VuIEdSVUJfUEFSU0VSX1RPS0VOX1BJUEUgICAgInwiCiAl
dG9rZW4gR1JVQl9QQVJTRVJfVE9LRU5fQU1QICAgICAiJiIKICV0b2tlbiBHUlVCX1BBUlNFUl9U
T0tFTl9TRU1JICAgICI7IgotJXRva2VuIEdSVUJfUEFSU0VSX1RPS0VOX0xQQVIgICAgIigiCi0l
dG9rZW4gR1JVQl9QQVJTRVJfVE9LRU5fUlBBUiAgICAiKSIKICV0b2tlbiBHUlVCX1BBUlNFUl9U
T0tFTl9MQlIgICAgICJ7IgogJXRva2VuIEdSVUJfUEFSU0VSX1RPS0VOX1JCUiAgICAgIn0iCiAl
dG9rZW4gR1JVQl9QQVJTRVJfVE9LRU5fTk9UICAgICAiISIKCj09PSBtb2RpZmllZCBmaWxlICdz
Y3JpcHQveXlsZXgubCcKLS0tIHNjcmlwdC95eWxleC5sCTIwMTAtMDEtMjMgMDQ6NDQ6MzIgKzAw
MDAKKysrIHNjcmlwdC95eWxleC5sCTIwMTAtMDEtMjUgMTQ6MzI6MTAgKzAwMDAKQEAgLTEyOCw3
ICsxMjgsNyBAQAogQkxBTksgICAgICAgICAgIFsgXHRdCiBDT01NRU5UICAgICAgICAgXlsgXHRd
KiMuKiQKIAotQ0hBUiAgICAgICAgICAgIFtefCYkOygpPD4gXHRcblwnXCJcXF0KK0NIQVIgICAg
ICAgICAgICBbXnwmJDs8PiBcdFxuXCdcIlxcXQogRElHSVRTICAgICAgICAgIFtbOmRpZ2l0Ol1d
KwogTkFNRSAgICAgICAgICAgIFtbOmFscGhhOl1fXVtbOmFsbnVtOl1bOmRpZ2l0Ol1fXSoKIApA
QCAtMTU3LDggKzE1Nyw2IEBACiAifCIgICAgICAgICAgICAgeyBSRUNPUkQ7IHJldHVybiBHUlVC
X1BBUlNFUl9UT0tFTl9QSVBFOyAgICB9CiAiJiIgICAgICAgICAgICAgeyBSRUNPUkQ7IHJldHVy
biBHUlVCX1BBUlNFUl9UT0tFTl9BTVA7ICAgICB9CiAiOyIgICAgICAgICAgICAgeyBSRUNPUkQ7
IHJldHVybiBHUlVCX1BBUlNFUl9UT0tFTl9TRU1JOyAgICB9Ci0iKCIgICAgICAgICAgICAgeyBS
RUNPUkQ7IHJldHVybiBHUlVCX1BBUlNFUl9UT0tFTl9MUEFSOyAgICB9Ci0iKSIgICAgICAgICAg
ICAgeyBSRUNPUkQ7IHJldHVybiBHUlVCX1BBUlNFUl9UT0tFTl9SUEFSOyAgICB9CiAiPCIgICAg
ICAgICAgICAgeyBSRUNPUkQ7IHJldHVybiBHUlVCX1BBUlNFUl9UT0tFTl9MVDsgICAgICB9CiAi
PiIgICAgICAgICAgICAgeyBSRUNPUkQ7IHJldHVybiBHUlVCX1BBUlNFUl9UT0tFTl9HVDsgICAg
ICB9CiAKCg==
--001636d33d1367d764047e0cee29--


