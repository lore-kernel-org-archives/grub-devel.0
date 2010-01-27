Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NaBE2-000255-Go
	for mharc-grub-devel@gnu.org; Wed, 27 Jan 2010 11:58:42 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NaBE1-00023y-6E
	for grub-devel@gnu.org; Wed, 27 Jan 2010 11:58:41 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NaBDw-00020o-NJ
	for grub-devel@gnu.org; Wed, 27 Jan 2010 11:58:40 -0500
Received: from [199.232.76.173] (port=41439 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NaBDw-00020f-Fl
	for grub-devel@gnu.org; Wed, 27 Jan 2010 11:58:36 -0500
Received: from mail-vw0-f41.google.com ([209.85.212.41]:55596)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bvk.groups@gmail.com>) id 1NaBDw-0005CX-5s
	for grub-devel@gnu.org; Wed, 27 Jan 2010 11:58:36 -0500
Received: by vws8 with SMTP id 8so243672vws.0
	for <grub-devel@gnu.org>; Wed, 27 Jan 2010 08:58:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=4bk2wAF1P0MiYsi7kym/uCeqUhzYQbYuznkTEgEiIEc=;
	b=jh4EJeezZhpF/ZpphIeCakTrdyfdD+5cu/b0rX3elS+fRmR0sss8h5q76INYC6P+Wx
	AYaLEUipfVD+oCO4AU4M3WLf5SZBp0n242OME07dmeu4Jc+9DiqOwBvYO467z6Miw12+
	6uXxBC4AD4PWtZ4CbFyGETnKBMbKfy+CT0rrU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=NFB8jldR1wD3Q4okenM5t762AKZopdTFKixmI4S8rvU9xI14m5WGAunDz0NOyrUeMr
	mGZGmaC7VF/o76nul55rATMZltvBAJ/H0i+Sv847DYvdVyQUYWmuZEKlTWOYOdV5NpKH
	QedBVx4iaO33hEDFrzqTtJ5CTojKhqberkkh4=
MIME-Version: 1.0
Received: by 10.220.123.215 with SMTP id q23mr3259433vcr.119.1264611514909; 
	Wed, 27 Jan 2010 08:58:34 -0800 (PST)
In-Reply-To: <d019d53c1001260550v5d34dd30q356dc7471ef72498@mail.gmail.com>
References: <d019d53c1001260550v5d34dd30q356dc7471ef72498@mail.gmail.com>
Date: Wed, 27 Jan 2010 22:28:34 +0530
Message-ID: <d019d53c1001270858l21675ca5i79d0274823dcb3c8@mail.gmail.com>
From: BVK Chaitanya <bvk.groups@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=001636c93488200437047e285089
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Fwd: On boot tests
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 27 Jan 2010 16:58:41 -0000

--001636c93488200437047e285089
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable

FYI


---------- Forwarded message ----------
From: BVK Chaitanya <bvk.groups@gmail.com>
Date: 2010/1/26
Subject: On boot tests
To: Vladimir '=F6-coder/phcoder' Serbinenko <phcoder@gmail.com>


Hi Vladimir,


Let me know what you think of the attached linux boot testcase. =A0It is
similar to what you have done, except that it does everything only
using shell script commands.


thanks,
--
bvk.chaitanya



--=20
bvk.chaitanya

--001636c93488200437047e285089
Content-Type: application/octet-stream; name="test_boot_linux.in"
Content-Disposition: attachment; filename="test_boot_linux.in"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_g4wqsezy0

IyEgL2Jpbi9iYXNoCgojIGRvd25sb2FkIHZtbGludXogYW5kIGluaXRyZCBmaWxlcwp0ZXN0IC1m
IEBidWlsZGRpckAvdm1saW51eiB8fCB3Z2V0IC1jIGh0dHA6Ly9mdHAudXMuZGViaWFuLm9yZy9k
ZWJpYW4vZGlzdHMvdGVzdGluZy9tYWluL2luc3RhbGxlci1pMzg2L2N1cnJlbnQvaW1hZ2VzL2hk
LW1lZGlhL3ZtbGludXoKdGVzdCAtZiBAYnVpbGRkaXJAL2luaXRyZC5neiB8fCB3Z2V0IC1jIGh0
dHA6Ly9mdHAudXMuZGViaWFuLm9yZy9kZWJpYW4vZGlzdHMvdGVzdGluZy9tYWluL2luc3RhbGxl
ci1pMzg2L2N1cnJlbnQvaW1hZ2VzL2hkLW1lZGlhL2luaXRyZC5negoKc2NyaXB0PWBta3RlbXBg
CmNobW9kIGEreCAkc2NyaXB0CgpjYXQgPiRzY3JpcHQgPDxFT0YKIyEvYmluL3NoCmVjaG8gImBi
YXNlbmFtZSAkMGA6IFBBU1MiID4vZGV2L3R0eVMwCnBvd2Vyb2ZmCkVPRgoKIyB1cGRhdGUgaW5p
dHJkLmltZyB3aXRoIHNjcmlwdApkaXI9YG1rdGVtcCAtZGAKemNhdCBpbml0cmQuZ3ogfCAoY2Qg
JGRpcjsgY3BpbyAtaSkgMj4vZGV2L251bGwKbWtkaXIgLXAgJGRpci9ib290L2dydWIKY3AgJHNj
cmlwdCAkZGlyL2Jvb3QvZ3J1Yi9pbml0Cm5ld2luaXRyZD1gbWt0ZW1wYAooY2QgJGRpciAmJiBm
aW5kIC4gfCBjcGlvICAtbyAtSCBuZXdjIHwgZ3ppcCkgPiRuZXdpbml0cmQgMj4vZGV2L251bGwK
CkZJTEVTPSIvYm9vdC92bWxpbnV6PXZtbGludXogL2Jvb3QvaW5pdHJkLmd6PSR7bmV3aW5pdHJk
fSAvYm9vdC9pbml0PSRzY3JpcHQiCkBidWlsZGRpckAvZ3J1Yi1zaGVsbCAtLWluY2x1ZGUtZmls
ZXM9IiRGSUxFUyIgLS1ib290PWNkIDw8RU9GCmxpbnV4IC9ib290L3ZtbGludXogaW5pdD0vYm9v
dC9ncnViL2luaXQgcGFuaWM9MQppbml0cmQgL2Jvb3QvaW5pdHJkLmd6CmJvb3QKaGFsdApFT0YK
CmV4aXQgMAo=
--001636c93488200437047e285089--


