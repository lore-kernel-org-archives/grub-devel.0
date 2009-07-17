Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MRs03-0007u1-Op
	for mharc-grub-devel@gnu.org; Fri, 17 Jul 2009 14:17:39 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MRs02-0007tT-C9
	for grub-devel@gnu.org; Fri, 17 Jul 2009 14:17:38 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MRrzy-0007sO-UY
	for grub-devel@gnu.org; Fri, 17 Jul 2009 14:17:38 -0400
Received: from [199.232.76.173] (port=51600 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MRrzy-0007sL-P5
	for grub-devel@gnu.org; Fri, 17 Jul 2009 14:17:34 -0400
Received: from mail-px0-f193.google.com ([209.85.216.193]:33218)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MRrzy-00026n-FX
	for grub-devel@gnu.org; Fri, 17 Jul 2009 14:17:34 -0400
Received: by pxi31 with SMTP id 31so673103pxi.14
	for <grub-devel@gnu.org>; Fri, 17 Jul 2009 11:17:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=5Jx5cwPumNOtlRt7+Jdnfm/7ql7vW+fcFRej7GVAVlw=;
	b=lvjZlr6SsaR00eWI8NS6bPipqCvl0GGkcJWqBnXLYRifiNUxK6cgim2vTX5at0584N
	+aTiZKgE7GSaF7x+m1qPPdKjuu8eLYyVQRuFlIjQEnd0Z3PiVMDA5OMxyfhVyyIuvJK0
	fMi0qjlp6sDSgWQMFcbzWcJvnPBlDWhLiWldE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=Xe2HMGrEPO7jnFJo6Dl4bnrJr+yj9kWK2WQdbKHmZQr3mycRZCKVApJzRTJgWSiLTq
	J3f0YJo9jvkvkxwOK2chpM5tj1IV8Ww8dgxuok6hUqproyuBfPy/cQH7xGn4PUjj4k9Z
	fta4crQBsZk702LEZsnYtv7QIWSTzKxqaPMLg=
MIME-Version: 1.0
Received: by 10.114.133.1 with SMTP id g1mr1965217wad.162.1247854653434; Fri, 
	17 Jul 2009 11:17:33 -0700 (PDT)
Date: Sat, 18 Jul 2009 02:17:33 +0800
Message-ID: <ca0f59980907171117m77ee8bb9x2607a95359811fff@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=0016e64dd4ce596d21046eeacd87
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [PATCH] xfs bug fix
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
X-List-Received-Date: Fri, 17 Jul 2009 18:17:38 -0000

--0016e64dd4ce596d21046eeacd87
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Hi,

The current xfs driver uses fixed inode size (256), this patch should fix it.

-- 
Bean

--0016e64dd4ce596d21046eeacd87
Content-Type: text/x-patch; charset=US-ASCII; name="xfs.diff"
Content-Disposition: attachment; filename="xfs.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fx98ensb0

ZGlmZiAtLWdpdCBhL2ZzL3hmcy5jIGIvZnMveGZzLmMKaW5kZXggNjhhNGI0Zi4uYjlkNjYyOCAx
MDA2NDQKLS0tIGEvZnMveGZzLmMKKysrIGIvZnMveGZzLmMKQEAgLTQ2LDcgKzQ2LDggQEAgc3Ry
dWN0IGdydWJfeGZzX3NibG9jawogICBncnViX3VpbnQ4X3QgdW51c2VkNFsyMF07CiAgIGdydWJf
dWludDhfdCBsYWJlbFsxMl07CiAgIGdydWJfdWludDhfdCBsb2cyX2JzaXplOwotICBncnViX3Vp
bnQ4X3QgdW51c2VkNVsyXTsKKyAgZ3J1Yl91aW50OF90IGxvZzJfc2VjdDsKKyAgZ3J1Yl91aW50
OF90IGxvZzJfaW5vZGU7CiAgIGdydWJfdWludDhfdCBsb2cyX2lub3A7CiAgIGdydWJfdWludDhf
dCBsb2cyX2FnYmxrOwogICBncnViX3VpbnQ4X3QgdW51c2VkNls2N107CkBAIC0xOTQsNyArMTk1
LDcgQEAgZ3J1Yl94ZnNfaW5vZGVfYmxvY2sgKHN0cnVjdCBncnViX3hmc19kYXRhICpkYXRhLAog
ICBsb25nIGxvbmcgYWcgPSBHUlVCX1hGU19JTk9fQUcgKGRhdGEsIGlubyk7CiAgIGxvbmcgbG9u
ZyBibG9jazsKIAotICBibG9jayA9IChpbm9pbmFnID4+IDQpICsgYWcgKiBkYXRhLT5hZ3NpemU7
CisgIGJsb2NrID0gKGlub2luYWcgPj4gZGF0YS0+c2Jsb2NrLmxvZzJfaW5vcCkgKyBhZyAqIGRh
dGEtPmFnc2l6ZTsKICAgYmxvY2sgPDw9IChkYXRhLT5zYmxvY2subG9nMl9ic2l6ZSAtIEdSVUJf
RElTS19TRUNUT1JfQklUUyk7CiAgIHJldHVybiBibG9jazsKIH0KQEAgLTIwNSw3ICsyMDYsOCBA
QCBncnViX3hmc19pbm9kZV9vZmZzZXQgKHN0cnVjdCBncnViX3hmc19kYXRhICpkYXRhLAogCQkg
ICAgICAgZ3J1Yl91aW50NjRfdCBpbm8pCiB7CiAgIGludCBpbm9hZyA9IEdSVUJfWEZTX0lOT19J
Tk9JTkFHIChkYXRhLCBpbm8pOwotICByZXR1cm4gKGlub2FnICYgKCgxIDw8IDQpIC0gMSkpIDw8
IDg7CisgIHJldHVybiAoKGlub2FnICYgKCgxIDw8IGRhdGEtPnNibG9jay5sb2cyX2lub3ApIC0g
MSkpIDw8CisJICBkYXRhLT5zYmxvY2subG9nMl9pbm9kZSk7CiB9CiAKIAo=
--0016e64dd4ce596d21046eeacd87--


