Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MVkqp-00047s-Nr
	for mharc-grub-devel@gnu.org; Tue, 28 Jul 2009 07:28:12 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MVkql-00046V-GT
	for grub-devel@gnu.org; Tue, 28 Jul 2009 07:28:07 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MVkqj-00044d-HO
	for grub-devel@gnu.org; Tue, 28 Jul 2009 07:28:06 -0400
Received: from [199.232.76.173] (port=41150 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MVkqj-00044L-3W
	for grub-devel@gnu.org; Tue, 28 Jul 2009 07:28:05 -0400
Received: from mail-fx0-f217.google.com ([209.85.220.217]:63767)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MVkqi-0001Da-Jo
	for grub-devel@gnu.org; Tue, 28 Jul 2009 07:28:04 -0400
Received: by fxm17 with SMTP id 17so281517fxm.42
	for <grub-devel@gnu.org>; Tue, 28 Jul 2009 04:28:03 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=n2R98FfAFbodHCw08TntlVXPKGXRvkvvxS+gnOdAwUM=;
	b=SLj7KRI7KuWXyYau45pdCMNyBSsA+Alaoafsvek0ekj7cMIWk1r/e4tkWS+WPNy5AO
	BNCRJAb/93G+1UO5cmONEQWR7adp6gKQ/KRTOh2ctZNsPmiux9piGeZQXz6FfGu+chAh
	q+/aG1+tzDsQRlZUa9X7piYcMzgAGVWB9yYD4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=iv3UtVe7Tr6eyjlJqFle1s9Gg8UN+DKiXbwQk1kTbMvdaAfuWWqovs4B69EA9xu1CZ
	uzjDRkaarRTUaH+IpE7gL63DD/JD9VGqx0D/UfyGfviKMjDX7bEqgE/J6cwpcKxu6oXd
	cSe/SuJc1fHzBVQFGtQ+PmtP+ljoifWTnQgY4=
MIME-Version: 1.0
Received: by 10.204.63.8 with SMTP id z8mr3808172bkh.55.1248780483574; Tue, 28 
	Jul 2009 04:28:03 -0700 (PDT)
In-Reply-To: <d7ead6de0907280340i14dde52dtc99a91ca2729f6a3@mail.gmail.com>
References: <d7ead6de0907280340i14dde52dtc99a91ca2729f6a3@mail.gmail.com>
Date: Tue, 28 Jul 2009 13:28:03 +0200
Message-ID: <d7ead6de0907280428n3c54be0flac1412e5d4aa2abb@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=001636c5b7e4203adf046fc25d96
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Support Apple partition map with sector size different 
	from 512 bytes.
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
X-List-Received-Date: Tue, 28 Jul 2009 11:28:07 -0000

--001636c5b7e4203adf046fc25d96
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Reading specs revealed further problems. Here is a fix


-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git

--001636c5b7e4203adf046fc25d96
Content-Type: text/plain; charset=US-ASCII; name="applemap.diff"
Content-Disposition: attachment; filename="applemap.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fxojng1k1

ZGlmZiAtLWdpdCBhL0NoYW5nZUxvZyBiL0NoYW5nZUxvZwppbmRleCA3NTJiZGU4Li4yYzQ2Zjc2
IDEwMDY0NAotLS0gYS9DaGFuZ2VMb2cKKysrIGIvQ2hhbmdlTG9nCkBAIC0xLDMgKzEsMTEgQEAK
KzIwMDktMDctMjggIFZsYWRpbWlyIFNlcmJpbmVua28gIDxwaGNvZGVyQGdtYWlsLmNvbT4KKwor
CVN1cHBvcnQgQXBwbGUgcGFydGl0aW9uIG1hcCB3aXRoIHNlY3RvciBzaXplIGRpZmZlcmVudCBm
cm9tIDUxMiBieXRlcy4KKworCSogcGFydG1hcC9hcHBsZS5jIChncnViX2FwcGxlX2hlYWRlcik6
IE5ldyBmaWVsZCAnYmxvY2tzaXplJy4KKwkoYXBwbGVfcGFydGl0aW9uX21hcF9pdGVyYXRlKTog
UmVzcGVjdCAnYWhlYWRlci5ibG9ja3NpemUnCisJYW5kICdhcGFydC5wYXJ0bWFwX3NpemUnLgor
CiAyMDA5LTA3LTI1ICBGZWxpeCBaaWVsY2tlICA8ZnppZWxja2VAei01MS5kZT4KIAogCSoga2Vy
bi9maWxlLmMgKGdydWJfZmlsZV9vcGVuKTogUmV2ZXJ0IHRvIHByZXZpb3VzIGNoZWNrIHdpdGgK
ZGlmZiAtLWdpdCBhL3BhcnRtYXAvYXBwbGUuYyBiL3BhcnRtYXAvYXBwbGUuYwppbmRleCBmY2Uy
ZjJjLi4wNGNjZmYxIDEwMDY0NAotLS0gYS9wYXJ0bWFwL2FwcGxlLmMKKysrIGIvcGFydG1hcC9h
cHBsZS5jCkBAIC0zMCw2ICszMCw3IEBAIHN0cnVjdCBncnViX2FwcGxlX2hlYWRlcgogICAvKiBU
aGUgbWFnaWMgbnVtYmVyIHRvIGlkZW50aWZ5IHRoZSBwYXJ0aXRpb24gbWFwLCBpdCBzaG91bGQg
aGF2ZQogICAgICB0aGUgdmFsdWUgYDB4NDU1MicuICAqLwogICBncnViX3VpbnQxNl90IG1hZ2lj
OworICBncnViX3VpbnQxNl90IGJsb2Nrc2l6ZTsKIH07CiAKIHN0cnVjdCBncnViX2FwcGxlX3Bh
cnQKQEAgLTEwNSw4ICsxMDYsOCBAQCBhcHBsZV9wYXJ0aXRpb25fbWFwX2l0ZXJhdGUgKGdydWJf
ZGlza190IGRpc2ssCiAgIHN0cnVjdCBncnViX2FwcGxlX2hlYWRlciBhaGVhZGVyOwogICBzdHJ1
Y3QgZ3J1Yl9hcHBsZV9wYXJ0IGFwYXJ0OwogICBzdHJ1Y3QgZ3J1Yl9kaXNrIHJhdzsKLSAgaW50
IHBhcnRubyA9IDA7Ci0gIHVuc2lnbmVkIHBvcyA9IEdSVUJfRElTS19TRUNUT1JfU0laRTsKKyAg
aW50IHBhcnRubyA9IDAsIHBhcnRudW0gPSAwOworICB1bnNpZ25lZCBwb3M7CiAKICAgLyogRW5m
b3JjZSByYXcgZGlzayBhY2Nlc3MuICAqLwogICByYXcgPSAqZGlzazsKQEAgLTEyNiw3ICsxMjcs
OSBAQCBhcHBsZV9wYXJ0aXRpb25fbWFwX2l0ZXJhdGUgKGdydWJfZGlza190IGRpc2ssCiAgICAg
ICBnb3RvIGZhaWw7CiAgICAgfQogCi0gIGZvciAoOzspCisgIHBvcyA9IGdydWJfYmVfdG9fY3B1
MTYgKGFoZWFkZXIuYmxvY2tzaXplKTsKKworICBkbwogICAgIHsKICAgICAgIGlmIChncnViX2Rp
c2tfcmVhZCAoJnJhdywgcG9zIC8gR1JVQl9ESVNLX1NFQ1RPUl9TSVpFLAogCQkJICBwb3MgJSBH
UlVCX0RJU0tfU0VDVE9SX1NJWkUsCkBAIC0xNDIsOCArMTQ1LDE1IEBAIGFwcGxlX3BhcnRpdGlv
bl9tYXBfaXRlcmF0ZSAoZ3J1Yl9kaXNrX3QgZGlzaywKIAkgIGJyZWFrOwogCX0KIAotICAgICAg
cGFydC5zdGFydCA9IGdydWJfYmVfdG9fY3B1MzIgKGFwYXJ0LmZpcnN0X3BoeXNfYmxvY2spOwot
ICAgICAgcGFydC5sZW4gPSBncnViX2JlX3RvX2NwdTMyIChhcGFydC5ibG9ja2NudCk7CisgICAg
ICBpZiAocGFydG51bSA9PSAwKQorCXBhcnRudW0gPSBncnViX2JlX3RvX2NwdTMyIChhcGFydC5w
YXJ0bWFwX3NpemUpOworCisgICAgICBwYXJ0LnN0YXJ0ID0gKChncnViX2Rpc2tfYWRkcl90KSBn
cnViX2JlX3RvX2NwdTMyIChhcGFydC5maXJzdF9waHlzX2Jsb2NrKQorCQkgICAgKiBncnViX2Jl
X3RvX2NwdTE2IChhaGVhZGVyLmJsb2Nrc2l6ZSkpCisJLyBHUlVCX0RJU0tfU0VDVE9SX1NJWkU7
CisgICAgICBwYXJ0LmxlbiA9ICgoZ3J1Yl9kaXNrX2FkZHJfdCkgZ3J1Yl9iZV90b19jcHUzMiAo
YXBhcnQuYmxvY2tjbnQpCisJCSAgKiBncnViX2JlX3RvX2NwdTE2IChhaGVhZGVyLmJsb2Nrc2l6
ZSkpCisJLyBHUlVCX0RJU0tfU0VDVE9SX1NJWkU7CiAgICAgICBwYXJ0Lm9mZnNldCA9IHBvczsK
ICAgICAgIHBhcnQuaW5kZXggPSBwYXJ0bm87CiAKQEAgLTE1NiwxNSArMTY2LDEyIEBAIGFwcGxl
X3BhcnRpdGlvbl9tYXBfaXRlcmF0ZSAoZ3J1Yl9kaXNrX3QgZGlzaywKICAgICAgIGlmIChob29r
IChkaXNrLCAmcGFydCkpCiAJcmV0dXJuIGdydWJfZXJybm87CiAKLSAgICAgIGlmIChncnViX2Jl
X3RvX2NwdTMyIChhcGFydC5maXJzdF9waHlzX2Jsb2NrKQotCSAgPT0gR1JVQl9ESVNLX1NFQ1RP
Ul9TSVpFICogMikKLQlyZXR1cm4gMDsKLQotICAgICAgcG9zICs9IHNpemVvZiAoc3RydWN0IGdy
dWJfYXBwbGVfcGFydCk7CisgICAgICBwb3MgKz0gZ3J1Yl9iZV90b19jcHUxNiAoYWhlYWRlci5i
bG9ja3NpemUpOwogICAgICAgcGFydG5vKys7CiAgICAgfQorICB3aGlsZSAocGFydG5vIDwgcGFy
dG51bSk7CiAKLSAgaWYgKHBvcyAhPSBHUlVCX0RJU0tfU0VDVE9SX1NJWkUpCisgIGlmIChwYXJ0
bm8gIT0gMCkKICAgICByZXR1cm4gMDsKIAogIGZhaWw6Cg==
--001636c5b7e4203adf046fc25d96--


