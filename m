Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MTk36-0005VK-5q
	for mharc-grub-devel@gnu.org; Wed, 22 Jul 2009 18:12:32 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MTk33-0005S5-1a
	for grub-devel@gnu.org; Wed, 22 Jul 2009 18:12:29 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MTk2x-0005NQ-Rq
	for grub-devel@gnu.org; Wed, 22 Jul 2009 18:12:27 -0400
Received: from [199.232.76.173] (port=60810 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MTk2x-0005NL-Oj
	for grub-devel@gnu.org; Wed, 22 Jul 2009 18:12:23 -0400
Received: from mail-ew0-f213.google.com ([209.85.219.213]:47478)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jpflori@gmail.com>) id 1MTk2x-0007n6-DT
	for grub-devel@gnu.org; Wed, 22 Jul 2009 18:12:23 -0400
Received: by ewy9 with SMTP id 9so621671ewy.42
	for <grub-devel@gnu.org>; Wed, 22 Jul 2009 15:12:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:from:date:message-id:subject:to:content-type;
	bh=E1v4V9PkLaO0KsOr1bvAAuurISSHhjAE4fQvx4aIxik=;
	b=egZGwLZowwDpnkS8mJ1ByAQs2TdjmHOvMl/Fk28FPiNGmDkKe/7LkzLOJ3W6RAdZVr
	Ub3LtWkYvL66vI6N9UExIacwXeaDWz7c58slwuIfLIoHRO+7syiiK6U/Bs00G/FbKlQG
	wQpha8bEt8Dju2YrgnYQh1j0nk2/UMhdaqWCw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type;
	b=HXH5S3iyHVapfljtBZ3WNocG/wQaa7u37UWpO+ANk4h5+J5qGTVvSLoQJlN/yGTOpC
	Ef+tirA/11czbMbat8FkzRV41ezadgzkNSaRZPaTLTeVXiZdfhUp835ro+kWD7iJOcLb
	/1Aye0hLABgiyNbaW5C1M3rCuadnYSvMyRQEI=
MIME-Version: 1.0
Received: by 10.216.28.207 with SMTP id g57mr399529wea.163.1248300740139; Wed, 
	22 Jul 2009 15:12:20 -0700 (PDT)
In-Reply-To: <d013d84b0907221500h690d263g4cd1b9949c53c4b8@mail.gmail.com>
References: <d013d84b0907221500h690d263g4cd1b9949c53c4b8@mail.gmail.com>
From: Jean-Pierre Flori <jpflori@gmail.com>
Date: Thu, 23 Jul 2009 00:11:59 +0200
Message-ID: <d013d84b0907221511s4171c418w7aeaa88f8e724ed2@mail.gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/mixed; boundary=0016e6db76b4305a0a046f52aa4c
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Fix chainloding + Chainloading into logical partitions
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
X-List-Received-Date: Wed, 22 Jul 2009 22:12:30 -0000

--0016e6db76b4305a0a046f52aa4c
Content-Type: multipart/alternative; boundary=0016e6db76b4305a04046f52aa4a

--0016e6db76b4305a04046f52aa4a
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

As already mentioned in this mailing list (
http://lists.gnu.org/archive/html/grub-devel/2008-07/msg00192.html)n<http://lists.gnu.org/archive/html/grub-devel/2008-07/msg00192.html%29n>I
can't chainload Syslinux from Grub2 on a disk with a pc partition
table
(Syslinux is installed on a primary partition).
I just get "Boot error" (from Syslinux i guess).
However it does work from Grub Legacy.
I also couldn't chainload Syslinux from Grub2 if the disk used a GPT
partition table.
The patch provided in the previous thread and adapted to current Debian
unstable Grub2 package (1.96+20090721-3, patch attached) fixes the problem.
Have any decision been made to include that patch in a future release (or a
"better" one just providing enough information for Syslinux to boot as it
was mentioned that this one copies more than necessary) ?

Thanks.

-- 
Jean-Pierre Flori

--0016e6db76b4305a04046f52aa4a
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

As already mentioned in this mailing list (<a href=3D"http://lists.gnu.org/=
archive/html/grub-devel/2008-07/msg00192.html%29n" target=3D"_blank">http:/=
/lists.gnu.org/archive/html/grub-devel/2008-07/msg00192.html)n</a> I can&#3=
9;t chainload Syslinux from Grub2 on a disk with a pc partition table (Sysl=
inux is installed on a primary partition).<br>




I just get &quot;Boot error&quot; (from Syslinux i guess).<br>However it do=
es work from Grub Legacy.<br>I also couldn&#39;t chainload Syslinux from Gr=
ub2 if the disk used a GPT partition table.<br>The
patch provided in the previous thread and adapted to current Debian
unstable Grub2 package (1.96+20090721-3, patch attached) fixes the
problem.<br>
Have any decision been made to include that patch in a future release
(or a &quot;better&quot; one just providing enough information for Syslinux=
 to
boot as it was mentioned that this one copies more than necessary) ?<br>
<br>Thanks.<br clear=3D"all"><br>-- <br>Jean-Pierre Flori<br>

--0016e6db76b4305a04046f52aa4a--
--0016e6db76b4305a0a046f52aa4c
Content-Type: text/x-patch; charset=US-ASCII; name="chainloader.diff"
Content-Disposition: attachment; filename="chainloader.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fxglzfra0

ZGlmZiAtcnUgZ3J1YjItMS45NisyMDA5MDcyMS9pbmNsdWRlL2dydWIvcGNfcGFydGl0aW9uLmgg
Z3J1YjIrcGF0Y2gvaW5jbHVkZS9ncnViL3BjX3BhcnRpdGlvbi5oCi0tLSBncnViMi0xLjk2KzIw
MDkwNzIxL2luY2x1ZGUvZ3J1Yi9wY19wYXJ0aXRpb24uaAkyMDA5LTA1LTA5IDEzOjA0OjA4LjAw
MDAwMDAwMCArMDIwMAorKysgZ3J1YjIrcGF0Y2gvaW5jbHVkZS9ncnViL3BjX3BhcnRpdGlvbi5o
CTIwMDktMDctMjIgMTA6NDk6MzQuNTU3NTM2NDU2ICswMjAwCkBAIC0xODQsNiArMTg0LDkgQEAK
IAogICAvKiBUaGUgb2Zmc2V0IG9mIHRoZSBleHRlbmRlZCBwYXJ0aXRpb24uICAqLwogICB1bnNp
Z25lZCBsb25nIGV4dF9vZmZzZXQ7CisKKyAgLyogUGFydGl0aW9uIGVudHJ5LiAqLworICBzdHJ1
Y3QgZ3J1Yl9wY19wYXJ0aXRpb25fZW50cnkgcGNfcGFydF9lbnRyeTsKIH07CiAKIHN0YXRpYyBp
bmxpbmUgaW50CmRpZmYgLXJ1IGdydWIyLTEuOTYrMjAwOTA3MjEvbG9hZGVyL2kzODYvcGMvY2hh
aW5sb2FkZXIuYyBncnViMitwYXRjaC9sb2FkZXIvaTM4Ni9wYy9jaGFpbmxvYWRlci5jCi0tLSBn
cnViMi0xLjk2KzIwMDkwNzIxL2xvYWRlci9pMzg2L3BjL2NoYWlubG9hZGVyLmMJMjAwOS0wNi0x
MSAxODoxMzozOS4wMDAwMDAwMDAgKzAyMDAKKysrIGdydWIyK3BhdGNoL2xvYWRlci9pMzg2L3Bj
L2NoYWlubG9hZGVyLmMJMjAwOS0wNy0yMiAxMDo1MTozNi4xNzA1MTYyNTggKzAyMDAKQEAgLTMy
LDYgKzMyLDcgQEAKICNpbmNsdWRlIDxncnViL2RsLmg+CiAjaW5jbHVkZSA8Z3J1Yi9jb21tYW5k
Lmg+CiAjaW5jbHVkZSA8Z3J1Yi9tYWNoaW5lL2Jpb3NudW0uaD4KKyNpbmNsdWRlIDxncnViL3Bj
X3BhcnRpdGlvbi5oPgogCiBzdGF0aWMgZ3J1Yl9kbF90IG15X21vZDsKIHN0YXRpYyBpbnQgYm9v
dF9kcml2ZTsKQEAgLTk0LDEwICs5NSwxMSBAQAogICBkZXYgPSBncnViX2RldmljZV9vcGVuICgw
KTsKICAgaWYgKGRldiAmJiBkZXYtPmRpc2sgJiYgZGV2LT5kaXNrLT5wYXJ0aXRpb24pCiAgICAg
ewotICAgICAgZ3J1Yl9kaXNrX3JlYWQgKGRldi0+ZGlzaywgZGV2LT5kaXNrLT5wYXJ0aXRpb24t
Pm9mZnNldCwgNDQ2LCA2NCwKLQkJICAgICAgKHZvaWQgKikgR1JVQl9NRU1PUllfTUFDSElORV9Q
QVJUX1RBQkxFX0FERFIpOwotICAgICAgcGFydF9hZGRyID0gKHZvaWQgKikgKEdSVUJfTUVNT1JZ
X01BQ0hJTkVfUEFSVF9UQUJMRV9BRERSCi0JCQkgICAgKyAoZGV2LT5kaXNrLT5wYXJ0aXRpb24t
PmluZGV4IDw8IDQpKTsKKyAgICAgIHN0cnVjdCBncnViX3BjX3BhcnRpdGlvbiAqcGNkYXRhID0g
ZGV2LT5kaXNrLT5wYXJ0aXRpb24tPmRhdGE7CisgICAgICBncnViX21lbWNweSgodm9pZCAqKSBH
UlVCX01FTU9SWV9NQUNISU5FX1BBUlRfVEFCTEVfQUREUiwKKwkJCSAgKHZvaWQgKikgJnBjZGF0
YS0+cGNfcGFydF9lbnRyeSwKKwkJCSAgc2l6ZW9mKHN0cnVjdCBncnViX3BjX3BhcnRpdGlvbl9l
bnRyeSkpOworICAgICAgcGFydF9hZGRyID0gKHZvaWQgKikgKEdSVUJfTUVNT1JZX01BQ0hJTkVf
UEFSVF9UQUJMRV9BRERSKTsKICAgICB9CiAKICAgaWYgKGRldikKZGlmZiAtcnUgZ3J1YjItMS45
NisyMDA5MDcyMS9wYXJ0bWFwL3BjLmMgZ3J1YjIrcGF0Y2gvcGFydG1hcC9wYy5jCi0tLSBncnVi
Mi0xLjk2KzIwMDkwNzIxL3BhcnRtYXAvcGMuYwkyMDA5LTA2LTEwIDIzOjA0OjIzLjAwMDAwMDAw
MCArMDIwMAorKysgZ3J1YjIrcGF0Y2gvcGFydG1hcC9wYy5jCTIwMDktMDctMjIgMTA6NTM6MzQu
Njc5NDk1ODI4ICswMjAwCkBAIC0xMzEsNiArMTMxLDggQEAKIAkgIHBjZGF0YS5ic2RfcGFydCA9
IC0xOwogCSAgcGNkYXRhLmRvc190eXBlID0gZS0+dHlwZTsKIAkgIHBjZGF0YS5ic2RfdHlwZSA9
IC0xOworCSAgZ3J1Yl9tZW1jcHkoJnBjZGF0YS5wY19wYXJ0X2VudHJ5LCBlLCBzaXplb2Yoc3Ry
dWN0IGdydWJfcGNfcGFydGl0aW9uX2VudHJ5KSk7CisJICBwY2RhdGEucGNfcGFydF9lbnRyeS5z
dGFydCA9IGdydWJfY3B1X3RvX2xlMzIocC5vZmZzZXQgKyBncnViX2xlX3RvX2NwdTMyIChlLT5z
dGFydCkpOwogCiAJICBncnViX2RwcmludGYgKCJwYXJ0aXRpb24iLAogCQkJInBhcnRpdGlvbiAl
ZDogZmxhZyAweCV4LCB0eXBlIDB4JXgsIHN0YXJ0IDB4JWxseCwgbGVuIDB4JWxseFxuIiwK
--0016e6db76b4305a0a046f52aa4c--


