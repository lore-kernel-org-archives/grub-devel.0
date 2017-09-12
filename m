Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1drpcg-0001LG-7M
	for mharc-grub-devel@gnu.org; Tue, 12 Sep 2017 14:09:22 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41401)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Golden_Miller83@protonmail.ch>) id 1drpce-0001Io-Gb
	for grub-devel@gnu.org; Tue, 12 Sep 2017 14:09:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Golden_Miller83@protonmail.ch>) id 1drpcb-0004Ns-B7
	for grub-devel@gnu.org; Tue, 12 Sep 2017 14:09:20 -0400
Received: from mail3.protonmail.ch ([185.70.40.25]:20981)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <Golden_Miller83@protonmail.ch>)
	id 1drpca-0004MG-Ua
	for grub-devel@gnu.org; Tue, 12 Sep 2017 14:09:17 -0400
Date: Tue, 12 Sep 2017 14:09:03 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.ch;
	s=default; t=1505239752;
	bh=88XIuYoR2S0QTWdiXmljGz2J3mwMsul/deqk6RS2JtU=;
	h=To:From:Reply-To:Subject:Feedback-ID:From;
	b=hh5qZZetw6g05pziRjnBb+i+Gza1WT3CXvv7j/rVtd8if77oiLAP4hoN4xZWrgMf/
	xEubMirx62iS/XvBh7/pk2r1Qjwto3T9x8y0803udrFK/dMTGQX5qkSCWPY2VyMkuH
	pNJtRqGbbWvTibsoB0rEhXe+R3TAGbnl3kLnNreQ=
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
From: Jordan Glover <Golden_Miller83@protonmail.ch>
Reply-To: Jordan Glover <Golden_Miller83@protonmail.ch>
Subject: [PATCH] Fix grub-mkconfig detecting .sig files as system images
Message-ID: <txjakh08qtEA_TlwqMEUYLZgCOayU9Bdw72EdMMUXbnIEFnuiNhXxJGk_s8RaMWaF4Ceius1d_TEzJejZx39kEV6xN0kXdR9cY-MEL11uHM=@protonmail.ch>
Feedback-ID: QEdvdaLhFJaqnofhWA-dldGwsuoeDdDw7vz0UPs8r8sanA3bIt8zJdf4aDqYKSy4gJuZ0WvFYJtvq21y6ge_uQ==:Ext:ProtonMail
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="b1_fe82637727c0547808b74ff0b255d685"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic] [fuzzy]
X-Received-From: 185.70.40.25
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
X-List-Received-Date: Tue, 12 Sep 2017 18:09:21 -0000

This is a multi-part message in MIME format.

--b1_fe82637727c0547808b74ff0b255d685
Content-Type: multipart/alternative;
	boundary="b2_fe82637727c0547808b74ff0b255d685"

--b2_fe82637727c0547808b74ff0b255d685
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: base64

VGhpcyBwYXRjaCBzb2x2ZXMgaHR0cHM6Ly9zYXZhbm5haC5nbnUub3JnL2J1Z3MvaW5kZXgucGhw
PzUyMDAyCgotLS0gYS91dGlsL2dydWItbWtjb25maWdfbGliLmluCisrKyBiL3V0aWwvZ3J1Yi1t
a2NvbmZpZ19saWIuaW4KQEAgLTE4OCw2ICsxODgsNyBAQAogICAgICAgKi5kcGtnLSopIHJldHVy
biAxIDs7ICMgZGViaWFuIGRwa2cKICAgICAgICoucnBtc2F2ZXwqLnJwbW5ldykgcmV0dXJuIDEg
OzsKICAgICAgIFJFQURNRSp8Ki9SRUFETUUqKSAgcmV0dXJuIDEgOzsgIyBkb2N1bWVudGF0aW9u
CisgICAgICAqLnNpZykgcmV0dXJuIDEgOzsgIyBzaWduYXR1cmVzCiAgICAgZXNhYwogICBlbHNl
CiAgICAgcmV0dXJuIDE=


--b2_fe82637727c0547808b74ff0b255d685
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: base64

PGRpdj5UaGlzIHBhdGNoIHNvbHZlcyBodHRwczovL3NhdmFubmFoLmdudS5vcmcvYnVncy9pbmRl
eC5waHA/NTIwMDI8YnI+PC9kaXY+PGRpdj48YnI+PC9kaXY+PGRpdiBjbGFzcz0icHJvdG9ubWFp
bF9zaWduYXR1cmVfYmxvY2sgIj48ZGl2IGNsYXNzPSJwcm90b25tYWlsX3NpZ25hdHVyZV9ibG9j
ay11c2VyIHByb3Rvbm1haWxfc2lnbmF0dXJlX2Jsb2NrLWVtcHR5Ij48YnI+PC9kaXY+PC9kaXY+
PGRpdj48cHJlPi0tLSBhL3V0aWwvZ3J1Yi1ta2NvbmZpZ19saWIuaW4KKysrIGIvdXRpbC9ncnVi
LW1rY29uZmlnX2xpYi5pbgpAQCAtMTg4LDYgKzE4OCw3IEBACiAgICAgICAqLmRwa2ctKikgcmV0
dXJuIDEgOzsgIyBkZWJpYW4gZHBrZwogICAgICAgKi5ycG1zYXZlfCoucnBtbmV3KSByZXR1cm4g
MSA7OwogICAgICAgUkVBRE1FKnwqL1JFQURNRSopICByZXR1cm4gMSA7OyAjIGRvY3VtZW50YXRp
b24KKyAgICAgICouc2lnKSByZXR1cm4gMSA7OyAjIHNpZ25hdHVyZXMKICAgICBlc2FjCiAgIGVs
c2UKICAgICByZXR1cm4gMTwvcHJlPjwvZGl2Pg==



--b2_fe82637727c0547808b74ff0b255d685--

--b1_fe82637727c0547808b74ff0b255d685
Content-Type: text/x-diff; name="grub-mkconfig.patch"
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename=grub-mkconfig.patch

LS0tIGEvdXRpbC9ncnViLW1rY29uZmlnX2xpYi5pbgorKysgYi91dGlsL2dydWItbWtjb25maWdf
bGliLmluCkBAIC0xODgsNiArMTg4LDcgQEAKICAgICAgICouZHBrZy0qKSByZXR1cm4gMSA7OyAj
IGRlYmlhbiBkcGtnCiAgICAgICAqLnJwbXNhdmV8Ki5ycG1uZXcpIHJldHVybiAxIDs7CiAgICAg
ICBSRUFETUUqfCovUkVBRE1FKikgIHJldHVybiAxIDs7ICMgZG9jdW1lbnRhdGlvbgorICAgICAg
Ki5zaWcpIHJldHVybiAxIDs7ICMgc2lnbmF0dXJlcwogICAgIGVzYWMKICAgZWxzZQogICAgIHJl
dHVybiAxCg==


--b1_fe82637727c0547808b74ff0b255d685--


