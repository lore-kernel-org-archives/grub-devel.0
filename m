Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ms2kh-0002LJ-D3
	for mharc-grub-devel@gnu.org; Sun, 27 Sep 2009 19:01:59 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ms2kg-0002LE-G8
	for grub-devel@gnu.org; Sun, 27 Sep 2009 19:01:58 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ms2ke-0002Kp-Mu
	for grub-devel@gnu.org; Sun, 27 Sep 2009 19:01:57 -0400
Received: from [199.232.76.173] (port=32988 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ms2ke-0002Km-H5
	for grub-devel@gnu.org; Sun, 27 Sep 2009 19:01:56 -0400
Received: from fg-out-1718.google.com ([72.14.220.155]:46589)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1Ms2kd-0007S2-Qc
	for grub-devel@gnu.org; Sun, 27 Sep 2009 19:01:56 -0400
Received: by fg-out-1718.google.com with SMTP id 22so1188387fge.12
	for <grub-devel@gnu.org>; Sun, 27 Sep 2009 16:01:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type; bh=mFgbAhBK8v+NM1cIMjLKLEodmagcPs+MU0p67nmHNQI=;
	b=EIZHanNAGn6e2GAhvUj3qFgLVUyMj1y6nmu0XPFmva8mdg3+aJXvLViC66nSNJW0Cv
	15/2/iY/5a5yQOSVT4GkotWledCBffKLRpVUjMC47egqFvK+QjP+Ho7Qhc0n/Xqrfdn8
	l94PLbIJnc6ohtDKGtkRQTciBCyv5lRPncy/o=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type;
	b=IyBkwtEL+BlAM7cwlLCV2OYRxH9t8nI9P2uIaG2I40inYJQNmQ7atu04yj0QHrV4uz
	rOIj76mrCwJtYTBEOsqliPHxCvNxrZDTZfffCBdwE4mNSWOsE6q9qyQu1jR6heuFC9h1
	B58kfr2nhQG24khmtX0nNOgdh2oTnCkPHnAzU=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.86.243.15 with SMTP id q15mr2817744fgh.21.1254092515024; Sun, 
	27 Sep 2009 16:01:55 -0700 (PDT)
In-Reply-To: <ca0f59980909271133p633a34d7s2d4c92a86390291f@mail.gmail.com>
References: <ca0f59980909161355h35df69a8ra32ccc3b4b06a41f@mail.gmail.com>
	<ca0f59980909250212o198b66aeo519690e0a4ff9471@mail.gmail.com>
	<a5d587fb0909250246k26d32f47kb6b13e4a15016cb@mail.gmail.com>
	<ca0f59980909250302v5b8064f9jf05e2b31ed3d8dcd@mail.gmail.com>
	<a5d587fb0909250313l7619ade4u1ffe73c0a145779a@mail.gmail.com>
	<ca0f59980909250319j48350caahc7f509ab25e4eaa1@mail.gmail.com>
	<a5d587fb0909250337m54bcc6qe42bee4962ce8d65@mail.gmail.com>
	<ca0f59980909250845u3e524b2ekcc54bb6d2cd51cba@mail.gmail.com>
	<a5d587fb0909270912u43e4882bpd05250fd93ff7ca0@mail.gmail.com>
	<ca0f59980909271133p633a34d7s2d4c92a86390291f@mail.gmail.com>
Date: Mon, 28 Sep 2009 01:01:54 +0200
X-Google-Sender-Auth: 3bea4e2c0806e875
Message-ID: <a5d587fb0909271601x5031219axcf3ddd5787eb3985@mail.gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=001485eb9daedf9fc20474972ac0
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [GITGRUB] New menu interface (implementation)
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
X-List-Received-Date: Sun, 27 Sep 2009 23:01:58 -0000

--001485eb9daedf9fc20474972ac0
Content-Type: text/plain; charset=UTF-8

Hello

I tried looking at the overflow but i seriously have no idea what are
all these regions the gfx_region_update_* gets.

There is some scn_x and scn_y but these do not seem to be the screen
coordinates of the region.

If I could tell for what region I am doing the update (that is the
x,y,width,height of the region in screen coordinates) I could set the
viewport accordingly so that the content does not overflow.

At the very least the patch replicates the same breakage in much fewer
lines of code.

Thanks

Michal

--001485eb9daedf9fc20474972ac0
Content-Type: text/x-diff; charset=US-ASCII; name="menu-viewport.patch"
Content-Disposition: attachment; filename="menu-viewport.patch"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_g04dinq30

ZGlmZiAtLWdpdCBhL21lbnUvZ2Z4X3JlZ2lvbi5jIGIvbWVudS9nZnhfcmVnaW9uLmMKaW5kZXgg
ODgxMmRhNy4uMzlkY2MxZCAxMDA2NDQKLS0tIGEvbWVudS9nZnhfcmVnaW9uLmMKKysrIGIvbWVu
dS9nZnhfcmVnaW9uLmMKQEAgLTI3LDggKzI3LDggQEAKIAogI2RlZmluZSBERUZBVUxUX1ZJREVP
X01PREUgImF1dG8iCiAKLXN0YXRpYyBpbnQgc2NyZWVuX3dpZHRoOwotc3RhdGljIGludCBzY3Jl
ZW5faGVpZ2h0Oworc3RhdGljIHVuc2lnbmVkIHNjcmVlbl93aWR0aDsKK3N0YXRpYyB1bnNpZ25l
ZCBzY3JlZW5faGVpZ2h0OwogCiBzdGF0aWMgZ3J1Yl9lcnJfdAogZ3J1Yl9nZnhfcmVnaW9uX2lu
aXQgKHZvaWQpCkBAIC0zNiw2ICszNiw3IEBAIGdydWJfZ2Z4X3JlZ2lvbl9pbml0ICh2b2lkKQog
ICBjb25zdCBjaGFyICptb2RldmFyOwogICBzdHJ1Y3QgZ3J1Yl92aWRlb19tb2RlX2luZm8gbW9k
ZV9pbmZvOwogICBncnViX2Vycl90IGVycjsKKyAgdW5zaWduZWQgc2l6ZSA9IC0xOyAvKkZJWE1F
IGludF9tYXg/ICovCiAKICAgbW9kZXZhciA9IGdydWJfZW52X2dldCAoImdmeG1vZGUiKTsKICAg
aWYgKCEgbW9kZXZhciB8fCAqbW9kZXZhciA9PSAwKQpAQCAtNjEsOCArNjIsOCBAQCBncnViX2dm
eF9yZWdpb25faW5pdCAodm9pZCkKICAgaWYgKGVycikKICAgICByZXR1cm4gZXJyOwogCi0gIHNj
cmVlbl93aWR0aCA9IG1vZGVfaW5mby53aWR0aDsKLSAgc2NyZWVuX2hlaWdodCA9IG1vZGVfaW5m
by5oZWlnaHQ7CisgIGdydWJfdmlkZW9fc2V0X3ZpZXdwb3J0KDAsIDAsIHNpemUsIHNpemUpOyAv
KiBTZXQgbWF4aW11bSB2aWV3cG9ydC4gKi8KKyAgZ3J1Yl92aWRlb19nZXRfdmlld3BvcnQoJnNp
emUsICZzaXplLCAmc2NyZWVuX3dpZHRoLCAmc2NyZWVuX2hlaWdodCk7CiAKICAgcmV0dXJuIGdy
dWJfZXJybm87CiB9CkBAIC0xNDAsNyArMTQxLDggQEAgc3RhdGljIHZvaWQKIGdydWJfZ2Z4X3Jl
Z2lvbl91cGRhdGVfcmVjdCAoc3RydWN0IGdydWJfbWVudV9yZWdpb25fcmVjdCAqcmVjdCwKIAkJ
CSAgICAgaW50IHdpZHRoLCBpbnQgaGVpZ2h0LCBpbnQgc2NuX3gsIGludCBzY25feSkKIHsKLSAg
Z3J1Yl92aWRlb19maWxsX3JlY3QgKHJlY3QtPmNvbG9yLCBzY25feCwgc2NuX3ksIHdpZHRoLCBo
ZWlnaHQpOworICBncnViX3ZpZGVvX3NldF92aWV3cG9ydChzY25feCwgc2NuX3ksIHdpZHRoLCBo
ZWlnaHQpOworICBncnViX3ZpZGVvX2ZpbGxfcmVjdCAocmVjdC0+Y29sb3IsIDAsIDAsIHdpZHRo
LCBoZWlnaHQpOwogfQogCiBzdGF0aWMgdm9pZApAQCAtMTQ4LDYwICsxNTAsMTEgQEAgZ3J1Yl9n
ZnhfcmVnaW9uX3VwZGF0ZV90ZXh0IChzdHJ1Y3QgZ3J1Yl9tZW51X3JlZ2lvbl90ZXh0ICp0ZXh0
LAogCQkJICAgICBpbnQgeCwgaW50IHksIGludCB3aWR0aCwgaW50IGhlaWdodCwKIAkJCSAgICAg
aW50IHNjbl94LCBpbnQgc2NuX3kpCiB7Ci0gIGludCBsZWZ0X3gsIGJhc2VfeTsKLSAgZ3J1Yl91
aW50MzJfdCBjb2RlOwotICBjb25zdCBncnViX3VpbnQ4X3QgKnB0cjsKLSAgc3RydWN0IGdydWJf
dmlkZW9fYml0bWFwIGdseXBoX2JpdG1hcDsKLQotICBzY25feCAtPSB4OwotICBzY25feSAtPSB5
OwotCi0gIGdseXBoX2JpdG1hcC5tb2RlX2luZm8ubW9kZV90eXBlID0KLSAgICAoMSA8PCBHUlVC
X1ZJREVPX01PREVfVFlQRV9ERVBUSF9QT1MpCi0gICAgfCBHUlVCX1ZJREVPX01PREVfVFlQRV8x
QklUX0JJVE1BUDsKLSAgZ2x5cGhfYml0bWFwLm1vZGVfaW5mby5ibGl0X2Zvcm1hdCA9IEdSVUJf
VklERU9fQkxJVF9GT1JNQVRfMUJJVF9QQUNLRUQ7Ci0gIGdseXBoX2JpdG1hcC5tb2RlX2luZm8u
YnBwID0gMTsKLSAgZ2x5cGhfYml0bWFwLm1vZGVfaW5mby5ieXRlc19wZXJfcGl4ZWwgPSAwOwot
ICBnbHlwaF9iaXRtYXAubW9kZV9pbmZvLm51bWJlcl9vZl9jb2xvcnMgPSAyOwotICBnbHlwaF9i
aXRtYXAubW9kZV9pbmZvLmJnX3JlZCA9IDA7Ci0gIGdseXBoX2JpdG1hcC5tb2RlX2luZm8uYmdf
Z3JlZW4gPSAwOwotICBnbHlwaF9iaXRtYXAubW9kZV9pbmZvLmJnX2JsdWUgPSAwOwotICBnbHlw
aF9iaXRtYXAubW9kZV9pbmZvLmJnX2FscGhhID0gMDsKLSAgZ3J1Yl92aWRlb191bm1hcF9jb2xv
cih0ZXh0LT5jb2xvciwKLQkJCSAmZ2x5cGhfYml0bWFwLm1vZGVfaW5mby5mZ19yZWQsCi0JCQkg
JmdseXBoX2JpdG1hcC5tb2RlX2luZm8uZmdfZ3JlZW4sCi0JCQkgJmdseXBoX2JpdG1hcC5tb2Rl
X2luZm8uZmdfYmx1ZSwKLQkJCSAmZ2x5cGhfYml0bWFwLm1vZGVfaW5mby5mZ19hbHBoYSk7Cisg
IGludCBiYXNlX3k7CisgIGdydWJfdmlkZW9fc2V0X3ZpZXdwb3J0KHNjbl94LCBzY25feSwgd2lk
dGgsIGhlaWdodCk7CiAKICAgYmFzZV95ID0gZ3J1Yl9mb250X2dldF9hc2NlbnQgKHRleHQtPmZv
bnQpOwotICBmb3IgKHB0ciA9IChjb25zdCBncnViX3VpbnQ4X3QgKikgdGV4dC0+dGV4dCwgbGVm
dF94ID0gMDsKLSAgICAgICBncnViX3V0ZjhfdG9fdWNzNCAoJmNvZGUsIDEsIHB0ciwgLTEsICZw
dHIpID4gMDsgKQotICAgIHsKLSAgICAgIHN0cnVjdCBncnViX2ZvbnRfZ2x5cGggKmdseXBoOwot
ICAgICAgaW50IHgxLCB5MSwgdzEsIGgxLCBveCwgb3k7Ci0KLSAgICAgIGdseXBoID0gZ3J1Yl9m
b250X2dldF9nbHlwaF93aXRoX2ZhbGxiYWNrICh0ZXh0LT5mb250LCBjb2RlKTsKLSAgICAgIHgx
ID0gbGVmdF94ICsgZ2x5cGgtPm9mZnNldF94OwotICAgICAgeTEgPSBiYXNlX3kgLSBnbHlwaC0+
b2Zmc2V0X3kgLSBnbHlwaC0+aGVpZ2h0OwotICAgICAgb3ggPSB4MTsKLSAgICAgIG95ID0geTE7
Ci0gICAgICB3MSA9IGdseXBoLT53aWR0aDsKLSAgICAgIGgxID0gZ2x5cGgtPmhlaWdodDsKLQot
ICAgICAgaWYgKGdydWJfbWVudV9yZWdpb25fY2hlY2tfcmVjdCAoJngxLCAmeTEsICZ3MSwgJmgx
LAotCQkJCSAgICAgICB4LCB5LCB3aWR0aCwgaGVpZ2h0KSkKLQl7Ci0JICBnbHlwaF9iaXRtYXAu
bW9kZV9pbmZvLnBpdGNoID0gZ2x5cGgtPndpZHRoOwotCSAgZ2x5cGhfYml0bWFwLm1vZGVfaW5m
by53aWR0aCA9IGdseXBoLT53aWR0aDsKLQkgIGdseXBoX2JpdG1hcC5tb2RlX2luZm8uaGVpZ2h0
ID0gZ2x5cGgtPmhlaWdodDsKLQkgIGdseXBoX2JpdG1hcC5kYXRhID0gZ2x5cGgtPmJpdG1hcDsK
LQkgIGdydWJfdmlkZW9fYmxpdF9iaXRtYXAgKCZnbHlwaF9iaXRtYXAsIEdSVUJfVklERU9fQkxJ
VF9CTEVORCwKLQkJCQkgIHNjbl94ICsgeDEsIHNjbl95ICsgeTEsCi0JCQkJICB4MSAtIG94LCB5
MSAtIG95LCB3MSwgaDEpOwotCX0KLQotICAgICAgbGVmdF94ICs9IGdseXBoLT5kZXZpY2Vfd2lk
dGg7Ci0gICAgfQorICBncnViX2ZvbnRfZHJhd19zdHJpbmcodGV4dC0+dGV4dCwgdGV4dC0+Zm9u
dCwgdGV4dC0+Y29sb3IsIC14LCAteSArIGJhc2VfeSk7CiB9CiAKIHN0YXRpYyB2b2lkCkBAIC0y
MDksOCArMTYyLDkgQEAgZ3J1Yl9nZnhfcmVnaW9uX3VwZGF0ZV9iaXRtYXAgKHN0cnVjdCBncnVi
X21lbnVfcmVnaW9uX2JpdG1hcCAqYml0bWFwLAogCQkJICAgICAgIGludCB4LCBpbnQgeSwgaW50
IHdpZHRoLCBpbnQgaGVpZ2h0LAogCQkJICAgICAgIGludCBzY25feCwgaW50IHNjbl95KQogewor
ICBncnViX3ZpZGVvX3NldF92aWV3cG9ydChzY25feCwgc2NuX3ksIHdpZHRoLCBoZWlnaHQpOwog
ICBncnViX3ZpZGVvX2JsaXRfYml0bWFwIChiaXRtYXAtPmJpdG1hcCwgR1JVQl9WSURFT19CTElU
X1JFUExBQ0UsCi0JCQkgIHNjbl94LCBzY25feSwgeCwgeSwgd2lkdGgsIGhlaWdodCk7CisJCQkg
IDAsIDAsIHgsIHksIHdpZHRoLCBoZWlnaHQpOwogfQogCiBzdGF0aWMgc3RydWN0IGdydWJfbWVu
dV9yZWdpb24gZ3J1Yl9nZnhfcmVnaW9uID0K
--001485eb9daedf9fc20474972ac0--


