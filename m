Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LiWXJ-0002Db-S8
	for mharc-grub-devel@gnu.org; Sat, 14 Mar 2009 12:16:33 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LiWXH-0002Ap-Un
	for grub-devel@gnu.org; Sat, 14 Mar 2009 12:16:31 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LiWXC-00029N-Ma
	for grub-devel@gnu.org; Sat, 14 Mar 2009 12:16:30 -0400
Received: from [199.232.76.173] (port=46838 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LiWXC-00029D-Fw
	for grub-devel@gnu.org; Sat, 14 Mar 2009 12:16:26 -0400
Received: from ti-out-0910.google.com ([209.85.142.191]:4308)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1LiWXB-0003la-TJ
	for grub-devel@gnu.org; Sat, 14 Mar 2009 12:16:26 -0400
Received: by ti-out-0910.google.com with SMTP id j3so522811tid.10
	for <grub-devel@gnu.org>; Sat, 14 Mar 2009 09:16:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=9fU0oEaoU4yYRH+NKbwaaXI+n02SA6uAgQnKUm8lVO4=;
	b=sv8i7crxRjNIbmBImZmY0W/YlLhrnQYfrhkno/wEfB6GuT6rEXYgDuKxzXrqZIj1Va
	bVe9oGi9m7beLiiRSTZy/ezgMQyKLMas3QG7Xsl4KrhFEkMDBIXCYrxlfhl5Yoziub17
	9eDYKNfqjA3iZoQVwalNoOo2qwIoQtZF1F9yk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=Zm6HaQxCUaXw0SorR9fIpC336dpoPzmkpA5DsCUFPOArheppe7iVGSofV3d3Yr70ls
	4DF1PfgDD6tmXrwiMUSUvyHu6l35h4DAc+uaIxGeq7WXQLURojLf6kL0MqJB63Wp7ka7
	6mhC/hfKOH7Cb1j6xIwP4tNN90ycYog7seWSc=
MIME-Version: 1.0
Received: by 10.110.43.18 with SMTP id q18mr4173209tiq.21.1237047383296; Sat, 
	14 Mar 2009 09:16:23 -0700 (PDT)
Date: Sun, 15 Mar 2009 00:16:23 +0800
Message-ID: <ca0f59980903140916i62deb797va96a7b0caee098d7@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=001485f07c0cda0d93046516897f
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [PATCH] Bug fix for ext2.c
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
X-List-Received-Date: Sat, 14 Mar 2009 16:16:32 -0000

--001485f07c0cda0d93046516897f
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Hi,

I've discovered a bug in ext2.c, inside grub_ext2_mount. The mount
function must return GRUB_ERR_BAD_FS if something goes wrong, because
grub_fs_probe would stop as soon as it sees a non-GRUB_ERR_BAD_FS
error, thus preventing other fs driver from detecting the correct fs
type. This patch fixes the problem.

-- 
Bean

--001485f07c0cda0d93046516897f
Content-Type: application/octet-stream; name="ext2.diff"
Content-Disposition: attachment; filename="ext2.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fsai1v1p0

ZGlmZiAtLWdpdCBhL2ZzL2V4dDIuYyBiL2ZzL2V4dDIuYwppbmRleCBhYzA3NTdlLi5hYWQxMzg0
IDEwMDY0NAotLS0gYS9mcy9leHQyLmMKKysrIGIvZnMvZXh0Mi5jCkBAIC01NDgsMTcgKzU0OCwx
NCBAQCBncnViX2V4dDJfbW91bnQgKGdydWJfZGlza190IGRpc2spCiAKICAgLyogTWFrZSBzdXJl
IHRoaXMgaXMgYW4gZXh0MiBmaWxlc3lzdGVtLiAgKi8KICAgaWYgKGdydWJfbGVfdG9fY3B1MTYg
KGRhdGEtPnNibG9jay5tYWdpYykgIT0gRVhUMl9NQUdJQykKLSAgICB7Ci0gICAgICBncnViX2Vy
cm9yIChHUlVCX0VSUl9CQURfRlMsICJub3QgYW4gZXh0MiBmaWxlc3lzdGVtIik7Ci0gICAgICBn
b3RvIGZhaWw7Ci0gICAgfQorICAgIGdvdG8gZmFpbDsKICAgCiAgIC8qIENoZWNrIHRoZSBGUyBk
b2Vzbid0IGhhdmUgZmVhdHVyZSBiaXRzIGVuYWJsZWQgdGhhdCB3ZSBkb24ndCBzdXBwb3J0LiAq
LwogICBpZiAoZ3J1Yl9sZV90b19jcHUzMiAoZGF0YS0+c2Jsb2NrLmZlYXR1cmVfaW5jb21wYXQp
CiAgICAgICAgICYgfihFWFQyX0RSSVZFUl9TVVBQT1JURURfSU5DT01QQVQgfCBFWFQyX0RSSVZF
Ul9JR05PUkVEX0lOQ09NUEFUKSkKICAgICB7CiAgICAgICBncnViX2Vycm9yIChHUlVCX0VSUl9C
QURfRlMsICJmaWxlc3lzdGVtIGhhcyB1bnN1cHBvcnRlZCBpbmNvbXBhdGlibGUgZmVhdHVyZXMi
KTsKLSAgICAgIGdvdG8gZmFpbDsKKyAgICAgIGdvdG8gZmFpbF8xOwogICAgIH0KICAgICAKICAg
CkBAIC01NzYsNyArNTczLDEwIEBAIGdydWJfZXh0Ml9tb3VudCAoZ3J1Yl9kaXNrX3QgZGlzaykK
ICAgCiAgIHJldHVybiBkYXRhOwogCi0gZmFpbDoKK2ZhaWw6CisgIGdydWJfZXJyb3IgKEdSVUJf
RVJSX0JBRF9GUywgIm5vdCBhbiBleHQyIGZpbGVzeXN0ZW0iKTsKKyAKK2ZhaWxfMToKICAgZ3J1
Yl9mcmVlIChkYXRhKTsKICAgcmV0dXJuIDA7CiB9Cg==
--001485f07c0cda0d93046516897f--


