Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Jz359-0006jr-Ca
	for mharc-grub-devel@gnu.org; Thu, 22 May 2008 01:11:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Jz356-0006iX-SP
	for grub-devel@gnu.org; Thu, 22 May 2008 01:11:12 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Jz355-0006hB-1A
	for grub-devel@gnu.org; Thu, 22 May 2008 01:11:12 -0400
Received: from [199.232.76.173] (port=33880 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Jz354-0006gs-CU
	for grub-devel@gnu.org; Thu, 22 May 2008 01:11:10 -0400
Received: from m12-11.163.com ([220.181.12.11]:60292)
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <f22_storm@163.com>) id 1Jz351-00088h-Vc
	for grub-devel@gnu.org; Thu, 22 May 2008 01:11:10 -0400
Received: from ES4ZEXI (unknown [123.112.31.56])
	by smtp7 (Coremail) with SMTP id C8CowLDLSXWo9TRIN1SyAg==.65342S2;
	Thu, 22 May 2008 12:25:13 +0800 (CST)
Message-ID: <60FA19EB42F4447AB4EAB995AE13BEB8@ES4ZEXI>
From: "apollo" <f22_storm@163.com>
To: "gnu grub2" <grub-devel@gnu.org>
Date: Thu, 22 May 2008 12:24:54 +0800
MIME-Version: 1.0
Content-Type: text/plain;
	charset="gb2312"
Content-Transfer-Encoding: base64
X-Priority: 3
X-MSMail-Priority: Normal
X-Mailer: Microsoft Outlook Express 6.00.3790.3959
X-MimeOLE: Produced By Microsoft MimeOLE V6.00.3790.4133
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUUYxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUjxAYjsxI4VW7JwAYFVCjjxCrM7AC8VAFwI0_Jr0_Gr1l1I0E4x80
	FVCIwcAKzIAtM7C26IkvcIIF6IxKo4kEV4yl1IIY67AEw4v_Jr0_Jr4l5I8CrVACY4xI64
	kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8JwAC
	Y4xI67k04243AVAKzVAKj4xxM4xvF2IEb7IF0Fy26I8I3I1lFVAaXTZC67ZELSn0mTvEwa
	V2v3VFvVW8M4IE42xK82IY64kIx2x0424l7I0Y64k_MxkFs20EY4vE8sxKj4xv1wCY1Ik2
	6cxK6x8YrwCY1Ik26cxK6s8YrwCY02Avz4vE14v_Grylc2IjII80xcxEwVAKI48JMxCjnV
	Aqn7xvrwC2zVAF1VAY17CE14v26r1j6r15MVCEFcxC0VAYjxAxZFUvcSsGvfC2KfnxnUUI
	43ZEXa7IU59BMtUUUUU==
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
X-Greylist: delayed 2730 seconds by postgrey-1.27 at monty-python;
	Thu, 22 May 2008 01:10:58 EDT
Subject: Compile Grub2 on cygwin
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
X-List-Received-Date: Thu, 22 May 2008 05:11:13 -0000

SSBpbnN0YWxsZWQgbGF0ZXN0IGN5Z3dpbiwgYW5kIGdldCB0aGUgQ2hyaXN0aWFuJ3MgYGdydWIy
IGZvciBjeWd3aW4nLCBidXQgaSBmYWlsZWQgdG8gY29uZmlndXJlIHRoaXMgZ3J1YjIgd2l0aCB0
aGUgZXJyb3I6IA0KDQonY29uZmlndXJlOiBlcnJvcjogR1JVQiByZXF1aXJlcyBhIHdvcmtpbmcg
YWJzb2x1dGUgb2JqY29weTsgdXBncmFkZSB5b3VyIGJpbnV0aWxzJy4NCg0Kc28gaSB0cmVkIHRo
ZSAndWJ1bnR1JyBsYXRlc3QgdmVyc2lvbiBvZiBHcnViMiBmcm9tIA0KDQpgaHR0cDovL21lcmdl
cy51YnVudHUuY29tL2cvZ3J1YjIvYCwgYW5kIHRoaXMgdGltZSwgaSBmYWlsZWQgd2l0aCAnY29u
ZmlndXJlOiBlcnJvcjogbmVpdGhlciBzdGFydCBub3IgX3N0YXJ0IGlzIGRlZmluZWQnLg0KDQoN
CnNvLCBob3cgY2FuIEkgZ2V0IGEgd29ya2luZyBjb3B5IG9mIGdydWIyIG9uIGN5Z3dpbj8gQW55
IHN1Z2dlc3Rpb24gcGxlYXNlPw0KDQp5LnZvbHRhDQo=




