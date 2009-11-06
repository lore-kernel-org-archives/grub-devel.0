Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N6QsU-0007YA-9o
	for mharc-grub-devel@gnu.org; Fri, 06 Nov 2009 10:37:30 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N6QsR-0007Wt-VY
	for grub-devel@gnu.org; Fri, 06 Nov 2009 10:37:28 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N6QsN-0007TR-9o
	for grub-devel@gnu.org; Fri, 06 Nov 2009 10:37:27 -0500
Received: from [199.232.76.173] (port=36513 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N6QsN-0007TI-0h
	for grub-devel@gnu.org; Fri, 06 Nov 2009 10:37:23 -0500
Received: from mail-px0-f203.google.com ([209.85.216.203]:59808)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bvk.groups@gmail.com>) id 1N6QsM-0007OW-LA
	for grub-devel@gnu.org; Fri, 06 Nov 2009 10:37:22 -0500
Received: by pxi41 with SMTP id 41so770818pxi.24
	for <grub-devel@gnu.org>; Fri, 06 Nov 2009 07:37:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=33OofygIuC0dccHQKMAXuJz95TnFLUBbTCpuEiTxPT4=;
	b=cu2bWuyfloNfDPGISZ8eQTuuJAv0ujxpK7K9ZuxUl8mQXo8rLwJUbnq+qkggHmxp82
	5vzV5SLneJNllDkY7nCtNWQBMXdCHwz6zI8takPV1crQZ7FA3ko0uyqnh1aQjnbTDx6X
	LpXpF88gqNtXznn7ukGx1vJ4/vBVFuoHB71DI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=WfZAlszRFpTkcMuLmJMTLE6m+9DS8sJICxhBW96W/AyOSRw5rgRxQ848AtRqzL1TiY
	fgtbCDDy6/BLOIyUgijM1l0ZCCub2nsGOzLlnm6jQJklYknFIYn2gs/zd1v4rw2MWf0S
	hyIio6cqRwpchdQ0tv2ekaYzC/5DNQDXjBbfA=
MIME-Version: 1.0
Received: by 10.142.9.29 with SMTP id 29mr465809wfi.131.1257521841966; Fri, 06 
	Nov 2009 07:37:21 -0800 (PST)
Date: Fri, 6 Nov 2009 21:07:21 +0530
Message-ID: <d019d53c0911060737s76ce913kdb011242ddb0655f@mail.gmail.com>
From: BVK <bvk.groups@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=00504502b851b00f520477b59e87
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [PATCH] bug 27695: parser.sh ignores the closing quote when
	preceeded by a variable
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
X-List-Received-Date: Fri, 06 Nov 2009 15:37:28 -0000

--00504502b851b00f520477b59e87
Content-Type: text/plain; charset=ISO-8859-1

Fix for bug,

https://savannah.gnu.org/bugs/?27695

which is about variable names not parsed properly in quoted strings.



-- 
bvk.chaitanya

--00504502b851b00f520477b59e87
Content-Type: application/octet-stream; 
	name="fix-var-name-in-dquote-string.patch"
Content-Disposition: attachment; 
	filename="fix-var-name-in-dquote-string.patch"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_g1p3xjd30

SW5kZXg6IENoYW5nZUxvZwo9PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09Ci0tLSBDaGFuZ2VMb2cJKHJldmlzaW9uIDI2ODIp
CisrKyBDaGFuZ2VMb2cJKHdvcmtpbmcgY29weSkKQEAgLTEsMyArMSw4IEBACisyMDA5LTExLTA2
ICBCVksgQ2hhaXRhbnlhICA8YnZrLmdyb3Vwc0BnbWFpbC5jb20+CisKKwkqIHNjcmlwdC9zaC9s
ZXhlci5jIChncnViX3NjcmlwdF95eWxleCk6IEZpeCBmb3IgIzI3Njk1LCB2YXJpYWJsZQorCXBh
cnNpbmcgaW4gZG91YmxlIHF1b3RlZCBzdHJpbmdzLgorCiAyMDA5LTExLTA0ICBGZWxpeCBaaWVs
Y2tlICA8ZnppZWxja2VAei01MS5kZT4KIAogCSogY29uZmlndXJlLmFjIChBQ19QUkVSRVEpOiBC
dW1wIHRvIDIuNTlkLgpJbmRleDogc2NyaXB0L3NoL2xleGVyLmMKPT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PQotLS0gc2Ny
aXB0L3NoL2xleGVyLmMJKHJldmlzaW9uIDI2ODIpCisrKyBzY3JpcHQvc2gvbGV4ZXIuYwkod29y
a2luZyBjb3B5KQpAQCAtMzQ5LDggKzM0OSw3IEBACiAJCSBhbnltb3JlLiAgKi8KIAkgICAgICBp
ZiAoISAoY2hlY2tfdmFyc3RhdGUgKG5ld3N0YXRlKSkpCiAJCXsKLQkJICBpZiAoc3RhdGUtPnN0
YXRlID09IEdSVUJfUEFSU0VSX1NUQVRFX1ZBUk5BTUUyCi0JCSAgfHwgc3RhdGUtPnN0YXRlID09
IEdSVUJfUEFSU0VSX1NUQVRFX1FWQVJOQU1FMikKKwkJICBpZiAoISB1c2UpCiAJCSAgICBuZXh0
Y2hhciAoc3RhdGUpOwogCQkgIHN0YXRlLT5zdGF0ZSA9IG5ld3N0YXRlOwogCQkgIGJyZWFrOwo=
--00504502b851b00f520477b59e87--


