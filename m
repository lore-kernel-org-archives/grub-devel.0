Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OfMQn-0008AL-4D
	for mharc-grub-devel@gnu.org; Sat, 31 Jul 2010 20:29:33 -0400
Received: from [140.186.70.92] (port=48276 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OfMQj-00089I-1d
	for grub-devel@gnu.org; Sat, 31 Jul 2010 20:29:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1OfMQi-00059t-0O
	for grub-devel@gnu.org; Sat, 31 Jul 2010 20:29:28 -0400
Received: from mail-iw0-f169.google.com ([209.85.214.169]:53239)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1OfMQh-00059k-Ty
	for grub-devel@gnu.org; Sat, 31 Jul 2010 20:29:27 -0400
Received: by iwn2 with SMTP id 2so3454837iwn.0
	for <grub-devel@gnu.org>; Sat, 31 Jul 2010 17:29:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:sender:received:date
	:x-google-sender-auth:message-id:subject:from:to:content-type;
	bh=C9BIOOE3WraOEDcQWR5GiEA2OMJmMN3N2aQDHbrCCk4=;
	b=PAFen2AJlomXxMr6zMW05quf3QjhAQqt5t9sPJ5iDGkHMftSmjMrj7R4G0pmhRSz9O
	fVXxNeFYHcSHVf7pStNCjz9KkqISI62/T/fzcMkWud46wxBNL6hHicLw/SpioyHPYryF
	rJzNrehnVI9XBHfdtK2bNSlPpYX7+9mi6tSJY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:date:x-google-sender-auth:message-id:subject
	:from:to:content-type;
	b=RwAJMYWqj9dfJ2mP80UJVdt4689pArpAOBTScqY0kQUHlAS5yEGuGlZqf5CPJS6pV8
	e65GMKxykhrO0nSRyTDK37IELlzu7/hqUr04ov0ElF8V/bY9/aZDKNrtISgoWBAseInO
	w0qUjOkVhIWWwHZ2gULoyQVg45kFLRwoS7ii8=
MIME-Version: 1.0
Received: by 10.231.144.15 with SMTP id x15mr4509598ibu.73.1280622564937; Sat, 
	31 Jul 2010 17:29:24 -0700 (PDT)
Sender: rmh.aybabtu@gmail.com
Received: by 10.231.152.140 with HTTP; Sat, 31 Jul 2010 17:29:24 -0700 (PDT)
Date: Sun, 1 Aug 2010 02:29:24 +0200
X-Google-Sender-Auth: D_yStRVw73av7MjxK4okkYAFH6U
Message-ID: <AANLkTi=X75tPoo1-RFzQ+-c4YSh3S=vi-iY3okVXy+mp@mail.gmail.com>
From: Robert Millan <rmh@gnu.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=0016e6469b60130e6a048cb82d3f
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [PATCH] ZFS root in 10_kfreebsd.in
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 01 Aug 2010 00:29:30 -0000

--0016e6469b60130e6a048cb82d3f
Content-Type: text/plain; charset=UTF-8

This adds support for ZFS root in 10_kfreebsd.in.  It works with
current trunk if my grub-mkrelpath patch has been applied, and if
ZFS from grub-extras has been built into GRUB.

--0016e6469b60130e6a048cb82d3f
Content-Type: text/x-diff; charset=US-ASCII; name="mkconfig.diff"
Content-Disposition: attachment; filename="mkconfig.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: file0

MjAxMC0wNy0zMSAgUm9iZXJ0IE1pbGxhbiAgPHJtaEBnbnUub3JnPgoKCSogdXRpbC9ncnViLmQv
MTBfa2ZyZWVic2QuaW46IEluaXRpYWxpemUgJHtrZnJlZWJzZF9kZXZpY2V9IGFzIHRoZQoJa0Zy
ZWVCU0QgZGV2aWNlIG5hbWUsIGV4Y2VwdCBvbiBaRlMgd2hlcmUgdGhlIGZpbGVzeXN0ZW0gbGFi
ZWwgaXMKCXVzZWQuCgkoa2ZyZWVic2RfZW50cnkpOiBPbiBaRlMgcm9vdCwgbG9hZCBgb3BlbnNv
bGFyaXMua28nLCBgemZzLmtvJyBhbmQKCWAvYm9vdC96ZnMvenBvb2wuY2FjaGUnLgoJU2V0IG1v
dW50ZnJvbSBrZXJuZWwgdmFyaWFibGUgdXNpbmcgJHtrZnJlZWJzZF9kZXZpY2V9LgoKPT09IG1v
ZGlmaWVkIGZpbGUgJ3V0aWwvZ3J1Yi5kLzEwX2tmcmVlYnNkLmluJwotLS0gdXRpbC9ncnViLmQv
MTBfa2ZyZWVic2QuaW4JMjAxMC0wOC0wMSAwMDoxNDowNyArMDAwMAorKysgdXRpbC9ncnViLmQv
MTBfa2ZyZWVic2QuaW4JMjAxMC0wOC0wMSAwMDoyMTo0MSArMDAwMApAQCAtNzQsOCArNzQsMjcg
QEAgRU9GCiBFT0YKICAgZmkKIAorICBjYXNlICIke2tmcmVlYnNkX2ZzfSIgaW4KKyAgICB6ZnMp
CisgICAgICB0ZXN0IC1lICIke21vZHVsZV9kaXJ9L29wZW5zb2xhcmlzLmtvIgorICAgICAgdGVz
dCAtZSAiJHttb2R1bGVfZGlyfS96ZnMua28iCisKKyAgICAgIHByaW50ZiAnJXNcbicgIiR7cHJl
cGFyZV9tb2R1bGVfZGlyX2NhY2hlfSIKKyAgICAgIGNhdCA8PCBFT0YKKwlrZnJlZWJzZF9tb2R1
bGVfZWxmCSR7bW9kdWxlX2Rpcl9yZWx9L29wZW5zb2xhcmlzLmtvCisJa2ZyZWVic2RfbW9kdWxl
X2VsZgkke21vZHVsZV9kaXJfcmVsfS96ZnMua28KK0VPRgorCisgICAgICBwcmludGYgJyVzXG4n
ICIke3ByZXBhcmVfYm9vdF9jYWNoZX0iCisgIGNhdCA8PCBFT0YKKwlrZnJlZWJzZF9tb2R1bGUJ
CSR7cmVsX2Rpcm5hbWV9L3pmcy96cG9vbC5jYWNoZSB0eXBlPS9ib290L3pmcy96cG9vbC5jYWNo
ZQorRU9GCisgICAgOzsKKyAgZXNhYworCisKICAgY2F0IDw8IEVPRgotCXNldCBrRnJlZUJTRC52
ZnMucm9vdC5tb3VudGZyb209JHtrZnJlZWJzZF9mc306JHtHUlVCX0RFVklDRX0KKwlzZXQga0Zy
ZWVCU0QudmZzLnJvb3QubW91bnRmcm9tPSR7a2ZyZWVic2RfZnN9OiR7a2ZyZWVic2RfZGV2aWNl
fQogCXNldCBrRnJlZUJTRC52ZnMucm9vdC5tb3VudGZyb20ub3B0aW9ucz1ydwogfQogRU9GCkBA
IC0xMDUsNiArMTI0LDExIEBAIHdoaWxlIFsgIngkbGlzdCIgIT0gIngiIF0gOyBkbwogICAgICop
ICAgICAgICAgICAgICAgICAga2ZyZWVic2RfZnM9JHtHUlVCX0ZTfSA7OwogICBlc2FjCiAKKyAg
Y2FzZSAke0dSVUJfRlN9IGluCisgICAgemZzKQkJa2ZyZWVic2RfZGV2aWNlPSQoZ3J1Yi1wcm9i
ZSAtdCBsYWJlbCAtLWRldmljZSAke0dSVUJfREVWSUNFfSkgOzsKKyAgICAqKQkJCWtmcmVlYnNk
X2RldmljZT0ke0dSVUJfREVWSUNFfSA7OworICBlc2FjCisKICAgdmVyc2lvbj1gZWNobyAkYmFz
ZW5hbWUgfCBzZWQgLWUgInMsXlteMC05XSotLCxnO3MvXC5neiQvL2ciYAogICBhbHRfdmVyc2lv
bj1gZWNobyAkdmVyc2lvbiB8IHNlZCAtZSAicyxcLm9sZCQsLGciYAogCgo=
--0016e6469b60130e6a048cb82d3f--

