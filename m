Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MRqVa-00034C-Ql
	for mharc-grub-devel@gnu.org; Fri, 17 Jul 2009 12:42:06 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MRqVY-00032D-Ej
	for grub-devel@gnu.org; Fri, 17 Jul 2009 12:42:04 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MRqVU-00031i-Rx
	for grub-devel@gnu.org; Fri, 17 Jul 2009 12:42:04 -0400
Received: from [199.232.76.173] (port=39448 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MRqVU-00031Q-LO
	for grub-devel@gnu.org; Fri, 17 Jul 2009 12:42:00 -0400
Received: from mail-ew0-f222.google.com ([209.85.219.222]:45496)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MRqVU-00023X-01
	for grub-devel@gnu.org; Fri, 17 Jul 2009 12:42:00 -0400
Received: by ewy22 with SMTP id 22so403595ewy.26
	for <grub-devel@gnu.org>; Fri, 17 Jul 2009 09:41:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=Ewx3S+d2fypDPfUPbRnm0Mylg2pLCXWb+vJAB7IKYSM=;
	b=goHO81whph5fRneWuCa4H+z/+M+tRl2JOA07CAUc4CBE4BILeCSnNkNc9/HVgRz96k
	FR8NC+EQar5nRUxVmL9AmnnRCD1JH84gYJFMwHxkSVmbz3HaIkhj0kLokEHDYgpNzCyX
	YLqq23rDICtMi9rwppYpXyH40Pl8s1oZxGXHg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=oGrsw2F1CVC92dwil6H6oR6icpSjDLcKszLm4ft/ih8qzrdEqZ+KuKq/7GWkRX9NQv
	To/ZjbAWU0aDpT9wrze4tb4jFvKn/a2qPPJGZor6wR6V3+QnnnxGffY1aVQR18B5Xf25
	IIP1TpiRslMBSfqos0pYmk+PWDyBvuqnniChg=
MIME-Version: 1.0
Received: by 10.210.118.13 with SMTP id q13mr1590003ebc.45.1247848919260; Fri, 
	17 Jul 2009 09:41:59 -0700 (PDT)
Date: Fri, 17 Jul 2009 18:41:59 +0200
Message-ID: <d7ead6de0907170941v377b4a95x283714d43fe6d885@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=0015174c338890dfea046ee97766
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [PATCH] Fix when installing on pationless but partionable medium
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
X-List-Received-Date: Fri, 17 Jul 2009 16:42:04 -0000

--0015174c338890dfea046ee97766
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Sometimes a media that can be partioned isn't really partioned. E.g.
usb sticks. This is a patch to handle this situation. Unfortunately
such medium is often formated with a flavour of FAT which shares its
signature with MBR so it may be easily misidentified as
pc_partition_table. Furthermore the same signature is shared with
bootsectors including grub. One possibility is to try interpret disk
as known filesystems and see if we succeed. But the problem is that
the check for FAT are light and may result in false positives too. The
only more or less advanced check there is a check for FATXX string.
But I was about to propose to eliminate this check since I encountered
a FAT filesystem without this string on friend's SD card formatted
with symbian which he wanted to use as liveusb. Does anyone has a
better idea?

-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git

--0015174c338890dfea046ee97766
Content-Type: video/dv; name="installfix.dif"
Content-Disposition: attachment; filename="installfix.dif"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fx94e0su0

ZGlmZiAtLWdpdCBhL0NoYW5nZUxvZyBiL0NoYW5nZUxvZwppbmRleCBlMzhlYmM1Li5lMzZiNTg4
IDEwMDY0NAotLS0gYS9DaGFuZ2VMb2cKKysrIGIvQ2hhbmdlTG9nCkBAIC0xLDMgKzEsOCBAQAor
MjAwOS0wNy0xNyAgVmxhZGltaXIgU2VyYmluZW5rbyAgPHBoY29kZXJAZ21haWwuY29tPgorCisJ
KiB1dGlsL2kzODYvcGMvZ3J1Yi1zZXR1cC5jIChzZXR1cCk6IEZpeCBidWcgd2hlbiAKKwlpbnN0
YWxsaW5nIG9uIHBhcnRpb25sZXNzIGRpc2suCisKIDIwMDktMDctMTYgIFBhdmVsIFJvc2tpbiAg
PHByb3NraUBnbnUub3JnPgogCiAJKiBjb25maWd1cmUuYWM6IE5ldmVyIGFkZCAiLWMiIHRvIENG
TEFHUy4KZGlmZiAtLWdpdCBhL3V0aWwvaTM4Ni9wYy9ncnViLXNldHVwLmMgYi91dGlsL2kzODYv
cGMvZ3J1Yi1zZXR1cC5jCmluZGV4IDVhNTE5NjQuLjg1MmI0OTggMTAwNjQ0Ci0tLSBhL3V0aWwv
aTM4Ni9wYy9ncnViLXNldHVwLmMKKysrIGIvdXRpbC9pMzg2L3BjL2dydWItc2V0dXAuYwpAQCAt
MzI5LDEwICszMjksMTggQEAgc2V0dXAgKGNvbnN0IGNoYXIgKmRpciwKICAgICAgIGRlc3RfcGFy
dG1hcCA9IHAtPnBhcnRtYXAtPm5hbWU7CiAgICAgICByZXR1cm4gMTsKICAgICB9CisgIGRlc3Rf
cGFydG1hcCA9IDA7CiAgIGdydWJfcGFydGl0aW9uX2l0ZXJhdGUgKGRlc3RfZGV2LT5kaXNrLCBp
ZGVudGlmeV9wYXJ0bWFwKTsKIAorICBpZiAoISBkZXN0X3BhcnRtYXApCisgICAgeworICAgICAg
Z3J1Yl91dGlsX3dhcm4gKCJBdHRlbXB0aW5nIHRvIGluc3RhbGwgR1JVQiB0byBhIHBhcnRpdGlv
bmxlc3MgZGlzay4gIFRoaXMgaXMgYSBCQUQgaWRlYS4iKTsKKyAgICAgIGdvdG8gdW5hYmxlX3Rv
X2VtYmVkOworICAgIH0KKwogICBncnViX3BhcnRpdGlvbl9pdGVyYXRlIChkZXN0X2Rldi0+ZGlz
aywgKHN0cmNtcCAoZGVzdF9wYXJ0bWFwLCAicGNfcGFydGl0aW9uX21hcCIpID8KIAkJCQkJICAg
ZmluZF91c2FibGVfcmVnaW9uX2dwdCA6IGZpbmRfdXNhYmxlX3JlZ2lvbl9tc2RvcykpOworCiAg
IGlmIChlbWJlZF9yZWdpb24uZW5kID09IGVtYmVkX3JlZ2lvbi5zdGFydCkKICAgICB7CiAgICAg
ICBpZiAoISBzdHJjbXAgKGRlc3RfcGFydG1hcCwgInBjX3BhcnRpdGlvbl9tYXAiKSkK
--0015174c338890dfea046ee97766--


