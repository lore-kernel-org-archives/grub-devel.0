Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Hc4ow-0004jU-9f
	for mharc-grub-devel@gnu.org; Thu, 12 Apr 2007 15:19:02 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Hc4ou-0004i3-BF
	for grub-devel@gnu.org; Thu, 12 Apr 2007 15:19:00 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Hc4os-0004gr-GG
	for grub-devel@gnu.org; Thu, 12 Apr 2007 15:19:00 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Hc4os-0004go-Cz
	for grub-devel@gnu.org; Thu, 12 Apr 2007 15:18:58 -0400
Received: from mx10.ms.so-net.ne.jp ([202.238.82.10])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <h-ozeki@ck2.so-net.ne.jp>) id 1Hc4kf-0004zo-Ke
	for grub-devel@gnu.org; Thu, 12 Apr 2007 15:14:38 -0400
Received: from temjin (pddf819.gifunt01.ap.so-net.ne.jp [218.221.248.25])
	by mx10.ms.so-net.ne.jp  with ESMTP id l3CJE8ZP026033
	for <grub-devel@gnu.org>; Fri, 13 Apr 2007 04:14:27 +0900 (JST)
From: "Hitoshi Ozeki" <h-ozeki@ck2.so-net.ne.jp>
To: "'The development of GRUB 2'" <grub-devel@gnu.org>
Date: Fri, 13 Apr 2007 04:14:29 +0900
Message-ID: <000001c77d36$d27e7f80$030010ac@ozeki>
MIME-Version: 1.0
Content-Type: multipart/mixed;
	boundary="----=_NextPart_000_0001_01C77D82.42662780"
X-Priority: 3 (Normal)
X-MSMail-Priority: Normal
X-Mailer: Microsoft Outlook, Build 10.0.6822
Importance: Normal
Thread-Index: Acd9NriHE2vzYW+NS6SVqQzNaAANEg==
X-MimeOLE: Produced By Microsoft MimeOLE V6.00.2900.3028
X-detected-kernel: Solaris 9.1
Subject: GRUB 1.95 cannot read the ufs filesystem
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
X-List-Received-Date: Thu, 12 Apr 2007 19:19:00 -0000

This is a multi-part message in MIME format.

------=_NextPart_000_0001_01C77D82.42662780
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit

Hello, all.

GRUB 1.95 cannot read the ufs filesystem.
Because, 1.95 mistakes a usage of char pointer.
This patch fixes this problem, and make it a bit better.

Attached file: ufs.patch.gz (1Kbytes)

-- 
 Hitoshi Ozeki h-ozeki@ck2.so-net.ne.jp

------=_NextPart_000_0001_01C77D82.42662780
Content-Type: application/x-gzip-compressed;
	name="ufs.patch.gz"
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
	filename="ufs.patch.gz"

H4sIAKmDHkYAA71W227bRhB9pr5i7ACyKJISqYutSxQ4gZVCQOoUdvLQpgHB8BIRkUiBXKZxHf97
Z2aXpG5W+1TBJsXhXM6eOTsry7Lga1Z8sZzOeNiN8m4R5R1f69n2pUV/A3CuJsPhZHjZscsPGPbY
thuGYdShVhL+tRN+hbGW0wN7NLGHE3vcuRyPnMG43++p8OtrsPrjgelcgsH3PlxfNyAXnoh9TuyG
WeaKhvyOid0oTgK8rEJo5SIrfFG/CjzhQZuuJvhpkgvwl14G7Y0nlnoDHhsWSEtElk8chzlWYQIt
9vk8rVzaibcOYSZdt83hDzFtGLBTQPlK1/13HAAARZLHX5MwgDgRsElzDLD5BT0HcRYnKT9SrRJa
4m8eoMUYTJDXQ9Q6w6PQbhvuv8UbEMsQojhDDPnKy5cdgHaXfOIIWoT1k/0ZZjO46F7oBJfMag3K
CPR5lDcAemUY0/KR3M/YX+cGDpye6VyBMbDHpjPgBiow8x8i87BDhAfvhbfCRWQCoixds5HwUyKJ
kEohW0hMuUh/mUnEJuOaVotAN50eQHYVVCgvDC7+tC+m22YCz49P5XLPZAYD6ppNZmaLXi5MmgDJ
bpDu8XKgvzgLZS/xVtFVAqGyO83j9ES5rYDUa4OXM5AEg5aFosgS+OXu4xt3fnfn3r6/ndfJYS85
4chCr9wicjPYJgnOhDz+O0zRUyLUTdm+vm06Q2xfr9p/Zc1yAyplbhdE2jW5l7AOMyeTdug7Lc8A
B6kzTjoRt1jtv4DHfAfoQcPPbkazKqXDSyIWNIBjq9EQ/3OoagmRF8ulEuR6UwqyKoTdY6dW83iy
GStMh2YTzuqNfZjIhN1QXaJ/5CuoEYHYiBbrlRwX/GaXO3wRVOTxq1XoitT1NwXOXcVeB71ocLAA
hiiAEQpg0CMhsACeY002/wnbZmnVLFB7qTa0paV0V5ls2W2y1ONP5VETVA5LZfq3UVDVU9NAq5Wp
HQwDaeJBUC3C2C9Nop2We7EeH6dQ7DjvT5aDNCdmjCZ3V01i2SmSh3jYhNCUM+Dj23v37eLd/MPv
v83dm8WdfkB02bIUsVZj483rGw5zKc6E8yQV4LHifJFmD+dKDMPx2OwPwBiORuZAToNKXumGxtb2
1ON92qareXAg8ol7bEpWpzSy1zBexFEShJFa24fFO6KOnYMVChqZWD+46zQgrl+ESRBH5MDzmBLN
6sTrtMDp2yI01qsg/B77dI/zb7o8ZolUilHH2/EZ1zi9n3p1rjpw/ySS1GShitKrs+hIyfpYwrhU
pBB58UpN2wo1S/TnTyjP7rOjx/TJtt++/pW6/sULqnlzfhKYEvA+pqcDkrZ+kEmOuPn/G030r1ou
9SCVVVnp1EDr4vb9zdy9X/wxr6px6PHTFXXJFSasNeMYVn5xUrxF8rx8jeP6o8EKjX8AzuFjj5AL
AAA=

------=_NextPart_000_0001_01C77D82.42662780--




