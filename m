Received: from list by lists.gnu.org with archive (Exim 4.86_2)
	id 1hvBmG-0002eS-66
	for mharc-grub-devel@gnu.org; Tue, 06 Aug 2019 22:34:12 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:50884)
 by lists.gnu.org with esmtp (Exim 4.86_2)
 (envelope-from <zhang_uestc1@163.com>) id 1hvBmE-0002eL-BQ
 for grub-devel@gnu.org; Tue, 06 Aug 2019 22:34:11 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <zhang_uestc1@163.com>) id 1hvBmD-0008Rj-Ex
 for grub-devel@gnu.org; Tue, 06 Aug 2019 22:34:10 -0400
Received: from m13-116.163.com ([220.181.13.116]:16328)
 by eggs.gnu.org with esmtp (Exim 4.71)
 (envelope-from <zhang_uestc1@163.com>) id 1hvBmC-0008O0-A9
 for grub-devel@gnu.org; Tue, 06 Aug 2019 22:34:09 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=Date:From:Subject:MIME-Version:Message-ID; bh=Z014t
 gFZfNXvcWsEQ3isKDn0a1m8BGg6lhLYtRVTJWo=; b=LnIr8jxAsZdlbaappGFVi
 EtF3T6GReKKC0U9FIScknA8Jx3W/4ES/WYl2N4+TwrwZzsOWdLB6e1yzmeWCWp0e
 k4366CsTM5ku/1B89U3SFw2aGxnk2okbrB9F6+b/05IjHrTxHUxjW1bU1GqxUAbP
 Gl84XFiKvSYnZfnawEuMOk=
Received: from zhang_uestc1$163.com ( [210.12.195.129] ) by
 ajax-webmail-wmsvr116 (Coremail) ; Wed, 7 Aug 2019 10:18:52 +0800 (CST)
X-Originating-IP: [210.12.195.129]
Date: Wed, 7 Aug 2019 10:18:52 +0800 (CST)
From: Zhang <zhang_uestc1@163.com>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: How can I debug the function of malloc_in_range?
X-Priority: 3
X-Mailer: Coremail Webmail Server Version XT5.0.10 build 20190724(ac680a23)
 Copyright (c) 2002-2019 www.mailtech.cn 163com
X-CM-CTRLDATA: /9QZuGZvb3Rlcl9odG09MTg2Nzo1Ng==
Content-Type: multipart/alternative; 
 boundary="----=_Part_69030_810473842.1565144332670"
MIME-Version: 1.0
Message-ID: <472760a9.4623.16c69df397f.Coremail.zhang_uestc1@163.com>
X-Coremail-Locale: zh_CN
X-CM-TRANSID: dMGowACHpjQNNUpdca0TAQ--.47408W
X-CM-SenderInfo: x2kd0wpbxh23jfr6il2tof0z/1tbiDh0J81XltKSHLwADsi
X-Coremail-Antispam: 1U5529EdanIXcx71UUUUU7vcSsGvfC2KfnxnUU==
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 220.181.13.116
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 07 Aug 2019 02:34:11 -0000

------=_Part_69030_810473842.1565144332670
Content-Type: text/plain; charset=GBK
Content-Transfer-Encoding: base64

SGkgQWxsLApJIHdhbnQgdG8gc3R1ZHkgdGhlIGZ1bmN0aW9uIG1hbGxvY19pbl9yYW5nZSBvZiB0
aGUgZ3J1YjIuMDIuClNvIEkgc2V0IHRoZSBmb2xsb3dpbmdzIGluIHRoZSBncnViLmNmZy4KCnNl
cmlhbCAtLXVuaXQ9MCAtLXNwZWVkPTExNTIwMCAtLXdvcmQ9OCAgLS1wYXJpdHk9bm8gLS1zdG9w
PTEKCnRlcm1pbmFsX2lucHV0IHNlcmlhbCBjb25zb2xlCgp0ZXJtaW5hbF9vdXRwdXQgc2VyaWFs
IGNvbnNvbGUKCnNldCBkZWJ1Zz1hbGwKCkJ1dCB3aGVuIEkgYWRkIHNvbWUgIGdydWJfcHJpbnRm
IHRvIHRoZSBmdW5jdGlvbiBvZiBtYWxsb2NfaW5fcmFuZ2UsIHRoZSBzZXJpYWwgYW5kIFZHQSBi
b3RoIGRpc3BsYXkgbWVzc3kgY29kZS4KClNvIGhvdyBjYW4gSSBkZWJ1ZyB0aGUgZnVuY3Rpb24g
b2YgbWFsbG9jX2luX3JhbmdlCgoK
------=_Part_69030_810473842.1565144332670
Content-Type: text/html; charset=GBK
Content-Transfer-Encoding: base64

PGRpdiBzdHlsZT0ibGluZS1oZWlnaHQ6MS43O2NvbG9yOiMwMDAwMDA7Zm9udC1zaXplOjE0cHg7
Zm9udC1mYW1pbHk6QXJpYWwiPjxkaXY+SGkgQWxsLDwvZGl2PjxkaXY+SSB3YW50IHRvIHN0dWR5
IHRoZSBmdW5jdGlvbiBtYWxsb2NfaW5fcmFuZ2Ugb2YgdGhlIGdydWIyLjAyLjwvZGl2PjxkaXY+
U28gSSBzZXQgdGhlIGZvbGxvd2luZ3MgaW4gdGhlIGdydWIuY2ZnLjwvZGl2PjxkaXY+PHAgY2xh
c3M9Ik1zb0xpc3RQYXJhZ3JhcGgiIGFsaWduPSJsZWZ0IiBzdHlsZT0ibWFyZ2luLWxlZnQ6MTgu
MHB0O3RleHQtYWxpZ246bGVmdDsKdGV4dC1pbmRlbnQ6MGNtO21zby1jaGFyLWluZGVudC1jb3Vu
dDowIj48YiBzdHlsZT0ibXNvLWJpZGktZm9udC13ZWlnaHQ6bm9ybWFsIj48c3BhbiBsYW5nPSJF
Ti1VUyIgc3R5bGU9ImNvbG9yOiNDMDAwMDAiPnNlcmlhbCAtLXVuaXQ9MCAtLXNwZWVkPTExNTIw
MCAtLXdvcmQ9OCZuYnNwOyAtLXBhcml0eT1ubyAtLXN0b3A9MTxvOnA+PC9vOnA+PC9zcGFuPjwv
Yj48L3A+Cgo8cCBjbGFzcz0iTXNvTGlzdFBhcmFncmFwaCIgYWxpZ249ImxlZnQiIHN0eWxlPSJt
YXJnaW4tbGVmdDoxOC4wcHQ7dGV4dC1hbGlnbjpsZWZ0Owp0ZXh0LWluZGVudDowY207bXNvLWNo
YXItaW5kZW50LWNvdW50OjAiPjxiIHN0eWxlPSJtc28tYmlkaS1mb250LXdlaWdodDpub3JtYWwi
PjxzcGFuIGxhbmc9IkVOLVVTIiBzdHlsZT0iY29sb3I6I0MwMDAwMCI+dGVybWluYWxfaW5wdXQg
c2VyaWFsIGNvbnNvbGU8bzpwPjwvbzpwPjwvc3Bhbj48L2I+PC9wPgoKPHAgY2xhc3M9Ik1zb0xp
c3RQYXJhZ3JhcGgiIGFsaWduPSJsZWZ0IiBzdHlsZT0ibWFyZ2luLWxlZnQ6MTguMHB0O3RleHQt
YWxpZ246bGVmdDsKdGV4dC1pbmRlbnQ6MGNtO21zby1jaGFyLWluZGVudC1jb3VudDowIj48YiBz
dHlsZT0ibXNvLWJpZGktZm9udC13ZWlnaHQ6bm9ybWFsIj48c3BhbiBsYW5nPSJFTi1VUyIgc3R5
bGU9ImNvbG9yOiNDMDAwMDAiPnRlcm1pbmFsX291dHB1dCBzZXJpYWwgY29uc29sZTwvc3Bhbj48
L2I+PC9wPjxwIGNsYXNzPSJNc29MaXN0UGFyYWdyYXBoIiBhbGlnbj0ibGVmdCIgc3R5bGU9Im1h
cmdpbi1sZWZ0OjE4LjBwdDt0ZXh0LWFsaWduOmxlZnQ7CnRleHQtaW5kZW50OjBjbTttc28tY2hh
ci1pbmRlbnQtY291bnQ6MCI+PGIgc3R5bGU9Im1zby1iaWRpLWZvbnQtd2VpZ2h0Om5vcm1hbCI+
PHNwYW4gbGFuZz0iRU4tVVMiIHN0eWxlPSJjb2xvcjojQzAwMDAwIj5zZXQgZGVidWc9YWxsPC9z
cGFuPjwvYj48L3A+PHAgY2xhc3M9Ik1zb0xpc3RQYXJhZ3JhcGgiIGFsaWduPSJsZWZ0IiBzdHls
ZT0ibWFyZ2luLWxlZnQ6MTguMHB0O3RleHQtYWxpZ246bGVmdDsKdGV4dC1pbmRlbnQ6MGNtO21z
by1jaGFyLWluZGVudC1jb3VudDowIj48c3BhbiBzdHlsZT0iYmFja2dyb3VuZC1jb2xvcjogcmdi
KDI1NSwgMjU1LCAyNTUpOyBjb2xvcjogcmdiKDAsIDAsIDApOyI+QnV0IHdoZW4gSSBhZGQgc29t
ZSZuYnNwOyBncnViX3ByaW50ZiB0byB0aGUgZnVuY3Rpb24gb2YgbWFsbG9jX2luX3JhbmdlLCB0
aGUgc2VyaWFsIGFuZCBWR0EgYm90aCBkaXNwbGF5IG1lc3N5IGNvZGUuPC9zcGFuPjwvcD48cCBj
bGFzcz0iTXNvTGlzdFBhcmFncmFwaCIgYWxpZ249ImxlZnQiIHN0eWxlPSJtYXJnaW4tbGVmdDox
OC4wcHQ7dGV4dC1hbGlnbjpsZWZ0Owp0ZXh0LWluZGVudDowY207bXNvLWNoYXItaW5kZW50LWNv
dW50OjAiPjxzcGFuIHN0eWxlPSJiYWNrZ3JvdW5kLWNvbG9yOiByZ2IoMjU1LCAyNTUsIDI1NSk7
IGNvbG9yOiByZ2IoMCwgMCwgMCk7Ij5TbyBob3cgY2FuIEkgZGVidWcgdGhlIGZ1bmN0aW9uIG9m
IG1hbGxvY19pbl9yYW5nZTwvc3Bhbj48L3A+PGJyPjwvZGl2PjwvZGl2Pjxicj48YnI+PHNwYW4g
dGl0bGU9Im5ldGVhc2Vmb290ZXIiPjxwPiZuYnNwOzwvcD48L3NwYW4+
------=_Part_69030_810473842.1565144332670--


