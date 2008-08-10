Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KS0f4-0000cs-E4
	for mharc-grub-devel@gnu.org; Sat, 09 Aug 2008 22:28:02 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KS0f1-0000cn-Qf
	for grub-devel@gnu.org; Sat, 09 Aug 2008 22:27:59 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KS0ez-0000cY-V2
	for grub-devel@gnu.org; Sat, 09 Aug 2008 22:27:59 -0400
Received: from [199.232.76.173] (port=37468 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KS0ez-0000cV-R2
	for grub-devel@gnu.org; Sat, 09 Aug 2008 22:27:57 -0400
Received: from m5-84.163.com ([202.108.5.84]:42908)
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <f22_storm@163.com>) id 1KS0ez-0003UH-Pf
	for grub-devel@gnu.org; Sat, 09 Aug 2008 22:27:58 -0400
Received: from hp2003 (unknown [221.219.33.57])
	by smtp4 (Coremail) with SMTP id DtGowLCLrJGKR55Iq7chDQ==.55085S2;
	Sun, 10 Aug 2008 09:42:34 +0800 (CST)
Message-ID: <81F75CB724D94C639091E84E81C41AAC@hp2003>
From: "y.volta" <f22_storm@163.com>
To: <grub-devel@gnu.org>
References: <489DB869.36DEE3.07156@m12-70.163.com>
Date: Sun, 10 Aug 2008 09:42:39 +0800
MIME-Version: 1.0
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: base64
X-Priority: 3
X-MSMail-Priority: Normal
X-Mailer: Microsoft Outlook Express 6.00.3790.3959
X-MimeOLE: Produced By Microsoft MimeOLE V6.00.3790.4133
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUUYxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUjzxYjsxI4VWUJwAYFVCjjxCrM7AC8VAFwI0_Jr0_Gr1l1I0E4x80
	FVCIwcAKzIAtM7C26IkvcIIF6IxKo4kEV4yl1IIY67AEw4v_Jr0_Jr4l5I8CrVACY4xI64
	kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8JwAC
	Y4xI67k04243AVAKzVAKj4xxM4xvF2IEb7IF0Fy26I8I3I1lFVAaXTZC67ZELSn0mTvEwa
	V2v3VFvVW8M4IE42xK82IY64kIx2x0424l7I0Y64k_MxkFs20EY4vE77kJMxkFs20EY4vE
	44CYbxCE4x80FwCY0x0Ix7I2Y4AK64vIr41l4x8a6c8ajcxJMI8E67AF67kF1VAFwI0_Jr
	0_Jryl6VACY4xI67k04243AbIYCTnIWIevJa73UjIFyTuYvjxU8pBTDUUUU
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
X-Greylist: delayed 2712 seconds by postgrey-1.27 at monty-python;
	Sat, 09 Aug 2008 22:27:55 EDT
Subject: How to synchronize local svn with official svn?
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
X-List-Received-Date: Sun, 10 Aug 2008 02:28:00 -0000

aGkgYWxsLA0KDQogICAgSSBoYXZlIGEgcXVlc3Rpb24gYWJvdXQgdXNpbmcgc3ZuOiBob3cgY2Fu
IGkgc3luY2hyb25pemUgdGhlIGxvY2FsIGNvcHkgd2l0aCB0aGUgbG9jYWwgc3ZuIGFuZCBvZmZp
Y2lhbCBzdm4/IA0KZm9yIGV4YW1sZToNCg0KICAgIDEuIGkgY2hlY2tvdXQgdGhlIG9mZmljaWFs
IGdydWIyIGZyb20gU0EgKHN2bjovL3N2bi5zdi5nbnUub3JnL2dydWIvdHJ1bmsvZ3J1YjIpIHRv
IExEICgvaG9tZS9ncnViMik7DQoNCiAgICAyLiBhbmQgdGhlbiwgaSBjcmVhdGUgYSBsb2NhbCBz
aXRlIHRvIGhvc3QgdGhlIGdydWIyIC0gU0IgKCBpLmUuIHN2bjovL2xvY2FsL2dydWIyICksIA0K
ICAgIA0KICAgIG5vdywgaSBjYW4gJ1JlbG9jYXRlJyBMRCdzIHVybCB0byBTQiwgYW5kICdVcGRh
dGUnIExEIHRvIFNCLiBoZXJlLCBpIGdldCBhIGxvY2FsIHN2biBjb3B5LCBhbmQgY2FuIGRvIGFu
eXRoaW5ncyBidXQgdGhlIHN5bmNocm9uaXphdGlvbiBmcm9tIFNBLg0KDQogICAgc28sIGhvdyB0
byBzeW5jaHJvbml6ZSBsb2NhbCBzdm4gd2l0aCBvZmZpY2lhbCBzdm4/IGFueSBzdWdnZXN0aW9u
Pw0KDQpZLlZvbHRhDQoNCg0K




