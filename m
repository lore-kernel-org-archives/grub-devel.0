Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZcjKo-0003N5-51
	for mharc-grub-devel@gnu.org; Thu, 17 Sep 2015 20:15:26 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59188)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <archstacker@gmail.com>) id 1ZcjKm-0003Md-Ea
	for grub-devel@gnu.org; Thu, 17 Sep 2015 20:15:25 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <archstacker@gmail.com>) id 1ZcjKl-0002SC-KI
	for grub-devel@gnu.org; Thu, 17 Sep 2015 20:15:24 -0400
Received: from mail-wi0-x22f.google.com ([2a00:1450:400c:c05::22f]:33137)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <archstacker@gmail.com>) id 1ZcjKl-0002S2-DM
	for grub-devel@gnu.org; Thu, 17 Sep 2015 20:15:23 -0400
Received: by wiclk2 with SMTP id lk2so44074964wic.0
	for <grub-devel@gnu.org>; Thu, 17 Sep 2015 17:15:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to:content-type;
	bh=yJeMbom+F2Cy7LhCk8Hq4LGg6DXAIzNi0hveeKvSLow=;
	b=fFeH7lBE2eK6YZNqqxAv9ywcatWdrxokjWwd8aNtS6po27gkkqv6iyFSmsMWVlGaI/
	/02TwCmIm38PbOJgHEa3qKjH60s4riwtch49u5+KPlcHtk+A5NgRyZOoOgTFBPJwWHoO
	Yv3VEzJN0YS5hUluX5uhksVdL/a0sngSJyn3Y/3rkVNtsn84jIpYmkB8riRTdXFf1VrN
	vK8rpwQK8yjanNTesmWebC879DX0MpyO2o/lfJ0uEXMB08en//wsUREHd5KH1fPX+G8p
	OQ7IU6T2DipLMtmC4aX0T6BBKltpRQYhz5gIOIsSyKwiZcQqrfTVGFsLwjFHHUTrNbrP
	Ktkg==
MIME-Version: 1.0
X-Received: by 10.194.117.70 with SMTP id kc6mr3295119wjb.13.1442535322334;
	Thu, 17 Sep 2015 17:15:22 -0700 (PDT)
Received: by 10.27.45.72 with HTTP; Thu, 17 Sep 2015 17:15:22 -0700 (PDT)
Date: Fri, 18 Sep 2015 08:15:22 +0800
Message-ID: <CANeKxEAZ1gKK63jkZjL7+qrdKuZbywRF5j1rwTcZDnOQGtiksg@mail.gmail.com>
Subject: Add check when store disk cache
From: Arch Stack <archstacker@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/mixed; boundary=001a1130cdca76d752051ffa6daa
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::22f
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
X-List-Received-Date: Fri, 18 Sep 2015 00:15:25 -0000

--001a1130cdca76d752051ffa6daa
Content-Type: multipart/alternative; boundary=001a1130cdca76d74f051ffa6da8

--001a1130cdca76d74f051ffa6da8
Content-Type: text/plain; charset=UTF-8

I found that the function *grub_disk_cache_store* didn't check for
*cache->lock* before free *cache->data*, and didn't set *cache->lock*
before memcpy something to *cache->data*. If multi thread handle with the
same cache at the same time, it will cause a fault. I have created a patch
for it.

--001a1130cdca76d74f051ffa6da8
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">I found that the function <i>grub_disk_cache_store</i> did=
n&#39;t check for <i>cache-&gt;lock</i> before free <i>cache-&gt;data</i>, =
and didn&#39;t set <i>cache-&gt;lock</i> before memcpy something to <i>cach=
e-&gt;data</i>. If multi thread handle with the same cache at the same time=
, it will cause a fault. I have created a patch for it.<br></div>

--001a1130cdca76d74f051ffa6da8--
--001a1130cdca76d752051ffa6daa
Content-Type: application/octet-stream; 
	name="0001-Add-check-when-store-disk-cache.patch"
Content-Disposition: attachment; 
	filename="0001-Add-check-when-store-disk-cache.patch"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_ieow29w00

RnJvbSBiMzFjOTRhNjBjODQxZjYxNTcyYzdmMjdhZmRhMWY2ODg1NzNmNGMyIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBBcmNoU3RhY2tlciA8QXJjaFN0YWNrZXJAZ21haWwuY29tPgpE
YXRlOiBUaHUsIDE3IFNlcCAyMDE1IDExOjE5OjUzICswODAwClN1YmplY3Q6IFtQQVRDSF0gQWRk
IGNoZWNrIHdoZW4gc3RvcmUgZGlzayBjYWNoZQoKLS0tCiBncnViLWNvcmUva2Vybi9kaXNrLmMg
fCA1ICsrKystCiAxIGZpbGUgY2hhbmdlZCwgNCBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0p
CgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2tlcm4vZGlzay5jIGIvZ3J1Yi1jb3JlL2tlcm4vZGlz
ay5jCmluZGV4IDc4OWY4YzAuLmFjZDA4OTQgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9rZXJuL2Rp
c2suYworKysgYi9ncnViLWNvcmUva2Vybi9kaXNrLmMKQEAgLTEyNCwxMCArMTI0LDEyIEBAIGdy
dWJfZGlza19jYWNoZV9zdG9yZSAodW5zaWduZWQgbG9uZyBkZXZfaWQsIHVuc2lnbmVkIGxvbmcg
ZGlza19pZCwKICAgY2FjaGVfaW5kZXggPSBncnViX2Rpc2tfY2FjaGVfZ2V0X2luZGV4IChkZXZf
aWQsIGRpc2tfaWQsIHNlY3Rvcik7CiAgIGNhY2hlID0gZ3J1Yl9kaXNrX2NhY2hlX3RhYmxlICsg
Y2FjaGVfaW5kZXg7CiAKKyAgaWYoY2FjaGUtPmxvY2spCisgICAgcmV0dXJuIEdSVUJfRVJSX05P
TkU7CisKICAgY2FjaGUtPmxvY2sgPSAxOwogICBncnViX2ZyZWUgKGNhY2hlLT5kYXRhKTsKICAg
Y2FjaGUtPmRhdGEgPSAwOwotICBjYWNoZS0+bG9jayA9IDA7CiAKICAgY2FjaGUtPmRhdGEgPSBn
cnViX21hbGxvYyAoR1JVQl9ESVNLX1NFQ1RPUl9TSVpFIDw8IEdSVUJfRElTS19DQUNIRV9CSVRT
KTsKICAgaWYgKCEgY2FjaGUtPmRhdGEpCkBAIC0xMzgsNiArMTQwLDcgQEAgZ3J1Yl9kaXNrX2Nh
Y2hlX3N0b3JlICh1bnNpZ25lZCBsb25nIGRldl9pZCwgdW5zaWduZWQgbG9uZyBkaXNrX2lkLAog
ICBjYWNoZS0+ZGV2X2lkID0gZGV2X2lkOwogICBjYWNoZS0+ZGlza19pZCA9IGRpc2tfaWQ7CiAg
IGNhY2hlLT5zZWN0b3IgPSBzZWN0b3I7CisgIGNhY2hlLT5sb2NrID0gMDsKIAogICByZXR1cm4g
R1JVQl9FUlJfTk9ORTsKIH0KLS0gCjIuNC4zCgo=
--001a1130cdca76d752051ffa6daa--

