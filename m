Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hVSPl-0001f1-K8
	for mharc-grub-devel@gnu.org; Mon, 27 May 2019 23:04:37 -0400
Received: from eggs.gnu.org ([209.51.188.92]:34251)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <stevendoesstuffs@protonmail.com>) id 1hVSPi-0001eW-O5
	for grub-devel@gnu.org; Mon, 27 May 2019 23:04:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <stevendoesstuffs@protonmail.com>) id 1hVSPd-0005UH-SQ
	for grub-devel@gnu.org; Mon, 27 May 2019 23:04:32 -0400
Received: from mail-40136.protonmail.ch ([185.70.40.136]:53878)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <stevendoesstuffs@protonmail.com>)
	id 1hVSPa-0005HJ-1P
	for grub-devel@gnu.org; Mon, 27 May 2019 23:04:27 -0400
Date: Tue, 28 May 2019 03:04:09 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=default; t=1559012658;
	bh=h3tl31p/KH/31bWzzfzLklpQrOG+7fcVFDAt3tk7l/c=;
	h=Date:To:From:Reply-To:Subject:Feedback-ID:From;
	b=gUZY8oc5P+iRYUJ59SryPiug0cUcTdIdw/pBO4WR9PndZnrPv+FNmJzSomgijUc5S
	oWYYv/KUHzNvHEJGia2MIAEFaFNKVCvVOXxhH4d2ZD8i/6heSVwQcIdIMWppxkUehc
	yhu/bwAQs+/i21Zz/PSgqGu4UWs9eHUafu/5wiXw=
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
From: StevenDoesStuffs <stevendoesstuffs@protonmail.com>
Reply-To: StevenDoesStuffs <stevendoesstuffs@protonmail.com>
Subject: LUKS 2 support
Message-ID: <TzJZcH9rCmfg_DY82lVioqnU1ykfK9l0CJ3t73Re2oDiFJnTjWrexL_IiElZg0Eg4F8-nby8Rq1ILasksQhynXVWH3pYGkYxpFoLv7gNRUo=@protonmail.com>
Feedback-ID: 6iI2At_T8_jSCUvdpcY6VJsEyexTiKJMEozrkT_PKNN3dH3ll4LFuZvgZt4CYN6MueGbCmDWegcJK8pFkNzyqA==:Ext:ProtonMail
MIME-Version: 1.0
Content-Type: multipart/alternative;
	boundary="b1_4ae719a08ca7b10fe040829f4364b7fd"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 185.70.40.136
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
X-List-Received-Date: Tue, 28 May 2019 03:04:35 -0000

This is a multi-part message in MIME format.

--b1_4ae719a08ca7b10fe040829f4364b7fd
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: base64

SSB3YXMganVzdCB3b25kZXJpbmcgd291bGQgeSdhbGwgYmUgb3BlbiB0byB0YWtpbmcgcGF0Y2hl
cyBmb3IgbHVrczIgc3VwcG9ydCAoYW5kIG1heWJlIGEgZmV3IG90aGVyIGNyeXB0byBlbmhhbmNl
bWVudHMpLCBvciBpZiBzb21lb25lIGVsc2Ugd2FzIGFscmVhZHkgd29ya2luZyBvbiB0aG9zZSB0
aGluZ3MuCgpTZW50IHdpdGggW1Byb3Rvbk1haWxdKGh0dHBzOi8vcHJvdG9ubWFpbC5jb20pIFNl
Y3VyZSBFbWFpbC4=


--b1_4ae719a08ca7b10fe040829f4364b7fd
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: base64

PGRpdj5JIHdhcyBqdXN0IHdvbmRlcmluZyB3b3VsZCB5J2FsbCBiZSBvcGVuIHRvIHRha2luZyBw
YXRjaGVzIGZvciBsdWtzMiBzdXBwb3J0IChhbmQgbWF5YmUgYSBmZXcgb3RoZXIgY3J5cHRvIGVu
aGFuY2VtZW50cyksIG9yIGlmIHNvbWVvbmUgZWxzZSB3YXMgYWxyZWFkeSB3b3JraW5nIG9uIHRo
b3NlIHRoaW5ncy48L2Rpdj48ZGl2Pjxicj48L2Rpdj48ZGl2IGNsYXNzPSJwcm90b25tYWlsX3Np
Z25hdHVyZV9ibG9jayI+PGRpdiBjbGFzcz0icHJvdG9ubWFpbF9zaWduYXR1cmVfYmxvY2stdXNl
ciBwcm90b25tYWlsX3NpZ25hdHVyZV9ibG9jay1lbXB0eSI+PGJyPjwvZGl2PjxkaXYgY2xhc3M9
InByb3Rvbm1haWxfc2lnbmF0dXJlX2Jsb2NrLXByb3RvbiI+U2VudCB3aXRoIDxhIGhyZWY9Imh0
dHBzOi8vcHJvdG9ubWFpbC5jb20iIHRhcmdldD0iX2JsYW5rIj5Qcm90b25NYWlsPC9hPiBTZWN1
cmUgRW1haWwuPGJyPjwvZGl2PjwvZGl2PjxkaXY+PGJyPjwvZGl2Pg==



--b1_4ae719a08ca7b10fe040829f4364b7fd--


