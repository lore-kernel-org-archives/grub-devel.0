Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fNPMH-0003ic-QB
	for mharc-grub-devel@gnu.org; Mon, 28 May 2018 17:07:13 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37847)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <amit94@protonmail.com>) id 1fNPLb-0003c6-EV
	for grub-devel@gnu.org; Mon, 28 May 2018 17:06:32 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <amit94@protonmail.com>) id 1fNPLX-0004m5-AX
	for grub-devel@gnu.org; Mon, 28 May 2018 17:06:31 -0400
Received: from mail5.protonmail.ch ([185.70.40.28]:55118)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <amit94@protonmail.com>)
	id 1fNPLX-0004eP-0A
	for grub-devel@gnu.org; Mon, 28 May 2018 17:06:27 -0400
Date: Mon, 28 May 2018 17:06:04 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=default; t=1527541565;
	bh=/nKxngzyYk30Dn1k1fgN+pMI7v21jmYL9YFWMeQQW4A=;
	h=Date:To:From:Reply-To:Subject:Feedback-ID:From;
	b=fe6VF0aJVRgwCzafYXYvRVUmKHFVvI1a2VtAUSgm3e8pKH1KgD8m0tFJ7pLSd16jt
	rDRuN2SYSg2UhjdzPhx/PQ5YU0xnjEgGKeuNNhoa3WHBaBu8oZCzwn1HsFSbGeSqWO
	pRnMHHTbaIjdSugnGIl4YrB/MFK5/vEOa/zjVS4w=
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
From: amit94 <amit94@protonmail.com>
Reply-To: amit94 <amit94@protonmail.com>
Subject: Additional Relocations (R_ARM_THM_MOVT_ABS) support in mkimage.
Message-ID: <WW-TiuTI7AJ07DO2J7s_2h48MUtg_gj9McnTlFis38gOAKwdMbshMHTbe341XPCXEjAqTTdYVlBMe_c1O7PJwvYHY4koOT12NK0BeZAJjbE=@protonmail.com>
Feedback-ID: Dei0yBXgm1YyjZMDCngaOS4_nmTKDjGxkipKWG7QCaIppsnrXHGym7pJVIw0T0wppubafmJUCdoZtFW248ntnA==:Ext:ProtonMail
MIME-Version: 1.0
Content-Type: multipart/alternative;
	boundary="b1_6bb5bc27edd4cf5b7b9d5518d5b6df46"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic] [fuzzy]
X-Received-From: 185.70.40.28
X-Mailman-Approved-At: Mon, 28 May 2018 17:07:12 -0400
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
X-List-Received-Date: Mon, 28 May 2018 21:06:32 -0000

This is a multi-part message in MIME format.

--b1_6bb5bc27edd4cf5b7b9d5518d5b6df46
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: base64

SGksCgpJJ20gdHJ5aW5nIHRvIGNyb3NzIGNvbXBpbGUgZ3J1YiBmb3IgYXJtdjcsIGFuZCBJIGdl
dCB0aGVzZSBlcnJvcnMgb24gcnVubmluZyBgZ3J1Yi1ta3N0YW5kYWxvbmVgCj4gZ3J1Yi1ta3N0
YW5kYWxvbmU6IGVycm9yOiByZWxvY2F0aW9uIDB4MmYgaXMgbm90IGltcGxlbWVudGVkIHlldC4K
ClRoZSBpc3N1ZSBzZWVtcyB0byBiZSB0aGF0IHRoZSBSX0FSTV9USE1fTU9WVF9BQlNfTkMgaXMg
bm90IHN1cHBvcnRlZCBpbiB0aGUgdXRpbC9ncnViLW1raW1hZ2V4eC5jIGZpbGUuIEkgc2VhcmNo
ZWQgYSBiaXQgYW5kIGZvdW5kIHRoYXQgc3VwcG9ydCBmb3IgdGhpcyB3YXMgYWRkZWQgdG8gZ3J1
Yi1jb3JlL2tlcm4vYXJtL2RsLmMgaW4gY29tbWl0IGMwZjUyOWVhNjc5YmRmNDhjYmUxYzRiM2Rk
OTJmYjU1MjQ1NmExZmUgYnkgTGVpZiBMaW5kaG9sbS4KCklzIGl0IHBvc3NpYmxlIHRvIGltcGxl
bWVudCB0aGlzIGhlcmU/CgpUaGFua3MsCkFtaXQu


--b1_6bb5bc27edd4cf5b7b9d5518d5b6df46
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: base64

PGRpdj5IaSw8YnI+PC9kaXY+PGRpdj48YnI+PC9kaXY+PGRpdj5JJ20gdHJ5aW5nIHRvIGNyb3Nz
IGNvbXBpbGUgZ3J1YiBmb3IgYXJtdjcsIGFuZCBJIGdldCB0aGVzZSBlcnJvcnMgb24gcnVubmlu
ZyBgZ3J1Yi1ta3N0YW5kYWxvbmVgPGJyPjwvZGl2PjxkaXY+Jmd0OyBncnViLW1rc3RhbmRhbG9u
ZTogZXJyb3I6IHJlbG9jYXRpb24gMHgyZiBpcyBub3QgaW1wbGVtZW50ZWQgeWV0Ljxicj48L2Rp
dj48ZGl2Pjxicj48L2Rpdj48ZGl2PlRoZSBpc3N1ZSBzZWVtcyB0byBiZSB0aGF0IHRoZSBSX0FS
TV9USE1fTU9WVF9BQlNfTkMgaXMgbm90IHN1cHBvcnRlZCBpbiB0aGUgdXRpbC9ncnViLW1raW1h
Z2V4eC5jIGZpbGUuIEkgc2VhcmNoZWQgYSBiaXQgYW5kIGZvdW5kIHRoYXQgc3VwcG9ydCBmb3Ig
dGhpcyB3YXMgYWRkZWQgdG8gZ3J1Yi1jb3JlL2tlcm4vYXJtL2RsLmMgaW4gY29tbWl0IGMwZjUy
OWVhNjc5YmRmNDhjYmUxYzRiM2RkOTJmYjU1MjQ1NmExZmUgYnkgTGVpZiBMaW5kaG9sbS48YnI+
PC9kaXY+PGRpdj48YnI+PC9kaXY+PGRpdj5JcyBpdCBwb3NzaWJsZSB0byBpbXBsZW1lbnQgdGhp
cyBoZXJlPzxicj48L2Rpdj48ZGl2Pjxicj48L2Rpdj48ZGl2PlRoYW5rcyw8YnI+PC9kaXY+PGRp
dj5BbWl0Ljxicj48L2Rpdj48ZGl2Pjxicj48L2Rpdj4=



--b1_6bb5bc27edd4cf5b7b9d5518d5b6df46--


