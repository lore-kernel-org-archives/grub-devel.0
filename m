Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EXK73-0007z9-6G
	for mharc-grub-devel@gnu.org; Wed, 02 Nov 2005 10:01:17 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EXK72-0007yy-4B
	for grub-devel@gnu.org; Wed, 02 Nov 2005 10:01:16 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EXK71-0007yj-CT
	for grub-devel@gnu.org; Wed, 02 Nov 2005 10:01:15 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EXK71-0007yg-A7
	for grub-devel@gnu.org; Wed, 02 Nov 2005 10:01:15 -0500
Received: from [66.249.82.203] (helo=xproxy.gmail.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EXK70-0000yc-RQ
	for grub-devel@gnu.org; Wed, 02 Nov 2005 10:01:14 -0500
Received: by xproxy.gmail.com with SMTP id s16so262841wxc
	for <grub-devel@gnu.org>; Wed, 02 Nov 2005 07:01:13 -0800 (PST)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:message-id:date:from:reply-to:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	b=nBzjBdCeumSBcPBJ5j6yGGrg/wQ6HCFFpnkns2O84Nmu4fX/mxoyYzfpePhw209Oh5r8UHyx8SJG0Iw/ZgEfBMJOL1Co+P7/skuP7U+PZ+ttUlZ3Y2AsrhcX0A9axCEXbWcHkQ9JhS6YLWZxTBKa6Y05QOQRd/o+kjgLVJ/bp6E=
Received: by 10.65.236.1 with SMTP id n1mr1968892qbr;
	Wed, 02 Nov 2005 07:01:13 -0800 (PST)
Received: by 10.65.154.16 with HTTP; Wed, 2 Nov 2005 07:01:13 -0800 (PST)
Message-ID: <a6265da20511020701g2aead913h3ac719ddf03dcf32@mail.gmail.com>
Date: Wed, 2 Nov 2005 10:01:13 -0500
From: Dennis Clarke <blastwave@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: base64
Content-Disposition: inline
Subject: Fix for strange characters in GRUB 1.91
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
X-List-Received-Date: Wed, 02 Nov 2005 15:01:16 -0000

QSBwaWN0dXJlIHNheXMgYSAxMDAwIHdvcmRzIDoKCiAgICBodHRwOi8vd3d3LmJsYXN0d2F2ZS5v
cmcvZGNsYXJrZS9ncnViL2dydWJfMS45MS9kYXlfMDEvaW1nXzEyODAuanBnCgpJIHdhcyB0aGlu
a2luZyB0aGF0IHBlcmhhcHMgc2ltcGxlIGxpbmUgZHJhd2luZyB3aXRoICItIiBhbmQgIisiIGNv
dWxkCmJlIHVzZWQgZm9yIG5vdyBhbmQgdGhhdCB3b3VsZCBhbHNvIHdvcmsgbmljZWx5IG9uIHNl
cmlhbCBjb25zb2xlcyBhbmQKb2xkIERFViBWVCB1bml0cyB0aGF0IHNvbWUgb2YgdXMgc3RpbGwg
dXNlIG9uIGhlYWRsZXNzIGhhcmR3YXJlLiAgU28KcGVyaGFwcyBhIGNvbmZpZyBvcHRpb24gaW4g
dGhlIGdydWIuY2ZnIGZvciBjaGFyc2V0IHdvdWxkIGJlIHVzZWZ1bC4KCkRlbm5pcwo=


