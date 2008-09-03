Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Kagr7-0007k9-DE
	for mharc-grub-devel@gnu.org; Tue, 02 Sep 2008 21:08:21 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Kagr5-0007jx-QG
	for grub-devel@gnu.org; Tue, 02 Sep 2008 21:08:19 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Kagr4-0007jd-A4
	for grub-devel@gnu.org; Tue, 02 Sep 2008 21:08:19 -0400
Received: from [199.232.76.173] (port=56759 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Kagr4-0007ja-4Z
	for grub-devel@gnu.org; Tue, 02 Sep 2008 21:08:18 -0400
Received: from ti-out-0910.google.com ([209.85.142.186]:30320)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <y.volta@gmail.com>) id 1Kagr3-00077U-3q
	for grub-devel@gnu.org; Tue, 02 Sep 2008 21:08:17 -0400
Received: by ti-out-0910.google.com with SMTP id u5so1522371tia.10
	for <grub-devel@gnu.org>; Tue, 02 Sep 2008 18:08:14 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:from:to:subject
	:date:mime-version:content-type:content-transfer-encoding:x-priority
	:x-msmail-priority:x-mailer:x-mimeole;
	bh=vT3hJtDc/sWy77ma1vw567Ru5KfFTqmFv4n28wdW+rI=;
	b=RRkDA5h9fMjQC4IDRXvimpCZ8yMqfTR1xXqa7gY4J36N6rAdSRz8S4/d9/uWL22HXc
	oDwIlt1I4Txoc+0dOQRW8kcYGD2rhQBAuidhWgmN32wrKKjOKggghd68WDqjJGIWNt/g
	6PyyrFVDEkDU47jO50I3rL/bQdorF3GLn6pmc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:from:to:subject:date:mime-version:content-type
	:content-transfer-encoding:x-priority:x-msmail-priority:x-mailer
	:x-mimeole;
	b=mSYLA/NHfL7DHAukXMCjXlHKVOqyXgDSBx0kN+/wuYct19CWJXjl/APla//Q+I+W9N
	Gp7ThjAf+B/dOYOe1YpT3RiBU2YzczkQqHx+cRE826YXbqgsKR1PChwyZWsMBz2p0h1p
	F4uVMEw6CmgTleAeb6/TEtSw4spaunC1JkjGY=
Received: by 10.110.8.5 with SMTP id 5mr10422399tih.3.1220404094045;
	Tue, 02 Sep 2008 18:08:14 -0700 (PDT)
Received: from hp2003 ( [61.149.159.207])
	by mx.google.com with ESMTPS id i9sm2697037tid.15.2008.09.02.18.08.11
	(version=SSLv3 cipher=RC4-MD5); Tue, 02 Sep 2008 18:08:13 -0700 (PDT)
Message-ID: <F605D781B7D64D879003D1639BBC347C@hp2003>
From: "y.volta" <y.volta@gmail.com>
To: <grub-devel@gnu.org>
Date: Wed, 3 Sep 2008 09:08:13 +0800
MIME-Version: 1.0
Content-Type: text/plain;
	charset="gb2312"
Content-Transfer-Encoding: base64
X-Priority: 3
X-MSMail-Priority: Normal
X-Mailer: Microsoft Outlook Express 6.00.3790.3959
X-MimeOLE: Produced By Microsoft MimeOLE V6.00.3790.4325
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Can LUA e coming with future Grub2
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
X-List-Received-Date: Wed, 03 Sep 2008 01:08:20 -0000

aGksDQoNCiAgICBpIGdldCB0byBrbm93IHRoZSBGYW5jeSBtZW51IGJyYW5jaCBoYXMgbHVhIHN1
cHBvcnRlZCwgYW5kIGp1c3Qgd29uZGVyaW5nLCB0aGUgDQpvZmZpY2lhbCByZWxlYXNlIG9mIEdy
dWIyIHdpbGwgaGF2ZSBMdWEgaW5zaWRlICggYXMgYSBtb2QgKT8gDQoNCiAgICBpZiBzbywgaSdt
IHVzcmUsIGl0IHdpbGwgZXh0ZW5kIGdydWIyIG11Y2ggbW9yZTogZm9yIGl0IGNhbiBsb2FkIGl0
cyBmdW5jdGlvbg0KbGlicmFyeSBhbmQgaXRzIHNjcmlwdHMuIExldCdzIHN1cHBvc2Ugd2UgYXJl
IHRyeWluZyBkZXZlbG9wIGEgd2luZG93IEdVSSBzdHlsZSBtZW51DQpzeXN0ZW0sIGp1c3QgbGlr
ZSB0aGUgWE9TTCBkb2VzLCB3ZSBjYW4gbWFrZSB0aGlzIGFzIGEgbHVhIG1vZHVsZSwgdXNlciBj
YW4gZGVzaWduDQppdHMgZGlhbG9nIG9yIGNvbnRyb2xzIGxheW91dCBpbiBpdHMgc2NyaXB0cyBh
bmQgJ3JlcXVpcmUgKCJndWkuc28iKTsnIHRvIGhhdmUgDQptb2Rlcm4gd2luZG93IGJhc2VkIG1l
bnUgVUkuIDstKQ0KDQogICAgYXQgdGhlIHNhbWUgdGltZSwgd2UgY2FuIGFsc28gdXNlIGx1YSB0
byBleHRlbmQgdGhlIGdydWIuY2ZnLCBpc24ndCBpdD8NCg0KDQotLS0tLS0tLS0tLS0tLS0tDQp5
LnZvbHRhDQo=



