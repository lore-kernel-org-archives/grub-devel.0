Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Iu4Zh-0005Aj-Bs
	for mharc-grub-devel@gnu.org; Mon, 19 Nov 2007 06:13:57 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Iu4Zf-00059g-AA
	for grub-devel@gnu.org; Mon, 19 Nov 2007 06:13:55 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Iu4Zd-00057j-W2
	for grub-devel@gnu.org; Mon, 19 Nov 2007 06:13:54 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Iu4Zd-00056D-M6
	for grub-devel@gnu.org; Mon, 19 Nov 2007 06:13:53 -0500
Received: from py-out-1112.google.com ([64.233.166.180])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1Iu4Zc-0001z6-O8
	for grub-devel@gnu.org; Mon, 19 Nov 2007 06:13:52 -0500
Received: by py-out-1112.google.com with SMTP id a73so6302581pye
	for <grub-devel@gnu.org>; Mon, 19 Nov 2007 03:13:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:mime-version:content-type;
	bh=V1rAg5ZmmFqhwC83O687nnaJy6o2YHklonHwWy8SyOo=;
	b=IIaq3h/aT9TrVZM3oP5L89bk0vuNVpG7VPf37Hc3TN4CQ6hukLPlwMVGcTvV+zsLFkMtANk4zHAgVB7xvAORAqv8mETWt5hXbLEmt8C2icOyqvl73OgIVtTttpX22SnZRmlLtiEEXsruDuyKF0yPjvUwI4u0wXle4zN4E6SvuP8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:mime-version:content-type;
	b=gLt6Irx2fWIILIoHjagIDePYzeUepqGkGMQ9egV8n+yp5R5VgzOFQ9OQkhYkbap7HJGvtk8xzfPhBdTuB8b7Ay/HV14zP6RpbdJwtm+m3Jy1Uj75L5z/JXpIxAGAE+JkZdoA5QGsCY2bwGQEeH7r69NJ6fGM16r3N/bZYMmjAFA=
Received: by 10.35.75.15 with SMTP id c15mr6084786pyl.1195470831792;
	Mon, 19 Nov 2007 03:13:51 -0800 (PST)
Received: by 10.35.48.5 with HTTP; Mon, 19 Nov 2007 03:13:51 -0800 (PST)
Message-ID: <ca0f59980711190313x47edaee8rf1b1946bc2d88f1c@mail.gmail.com>
Date: Mon, 19 Nov 2007 19:13:51 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; 
	boundary="----=_Part_10742_24075833.1195470831782"
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: [PATCH] Misc bug fix for grub2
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
X-List-Received-Date: Mon, 19 Nov 2007 11:13:55 -0000

------=_Part_10742_24075833.1195470831782
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi,

These small patches have been in my hd for quite some time, just post
it together.

1, echo.mod missing in pkgdata_MODULES

2, Check for undefined variable, for example, if AA is not defined,
echo $AA will output garbage, after this patch, echo $AA will output
empty string.

3, Properly reset error number. In the following grub.cfg,

aaa

menuentry m1 {
    set root=(hd0,1)
    chainloader +1
}

menuentry m2 {
    set root=(hd0,2)
    chainloader +1
}


The menu will not be showed because the error caused by undefined
command aaa will affect the parser. After the patch, the error number
is reset and this problem wouldn't happen any more.

-- 
Bean

------=_Part_10742_24075833.1195470831782
Content-Type: application/octet-stream; name=grub2-misc.diff
Content-Transfer-Encoding: base64
X-Attachment-Id: f_f96wf1v00
Content-Disposition: attachment; filename=grub2-misc.diff

MjAwNy0xMS0xOSAgQmVhbiAgPGJlYW4xMjNjaEBnbWFpbC5jb20+CgoJKiBub3JtYWwvZXhlY3V0
ZS5jIChncnViX3NjcmlwdF9leGVjX2FyZ3VtZW50X3RvX3N0cmluZyk6IENoZWNrIGZvciB1bmRl
ZmluZWQgdmFyaWFibGUuCgkoZ3J1Yl9zY3JpcHRfZXhlY3V0ZV9jbWRsaW5lKTogUmVzZXQgZ3J1
Yl9lcnJuby4KCgkqIG5vcm1hbC9tYWluLmMgKHJlYWRfY29uZmlnX2ZpbGUpOiBSZXNldCBncnVi
X2Vycm5vLgoKCSogY29uZi9jb21tb24ucm1rIChwa2dkYXRhX01PRFVMRVMpOiBBZGQgZWNoby5t
b2QuCgoKSW5kZXg6IG5vcm1hbC9leGVjdXRlLmMKPT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PQpSQ1MgZmlsZTogL3NvdXJj
ZXMvZ3J1Yi9ncnViMi9ub3JtYWwvZXhlY3V0ZS5jLHYKcmV0cmlldmluZyByZXZpc2lvbiAxLjUK
ZGlmZiAtdSAtcCAtcjEuNSBleGVjdXRlLmMKLS0tIG5vcm1hbC9leGVjdXRlLmMJMjEgSnVsIDIw
MDcgMjM6MzI6MjkgLTAwMDAJMS41CisrKyBub3JtYWwvZXhlY3V0ZS5jCTE5IE5vdiAyMDA3IDA2
OjQ3OjU1IC0wMDAwCkBAIC00OSw3ICs0OSw4IEBAIGdydWJfc2NyaXB0X2V4ZWN1dGVfYXJndW1l
bnRfdG9fc3RyaW5nICgKICAgICAgIGlmIChhcmdpLT50eXBlID09IDEpCiAJewogCSAgdmFsID0g
Z3J1Yl9lbnZfZ2V0IChhcmdpLT5zdHIpOwotCSAgc2l6ZSArPSBncnViX3N0cmxlbiAodmFsKTsK
KwkgIGlmICh2YWwpCisJICAgIHNpemUgKz0gZ3J1Yl9zdHJsZW4gKHZhbCk7CiAJfQogICAgICAg
ZWxzZQogCXNpemUgKz0gZ3J1Yl9zdHJsZW4gKGFyZ2ktPnN0cik7CkBAIC02Nyw3ICs2OCw4IEBA
IGdydWJfc2NyaXB0X2V4ZWN1dGVfYXJndW1lbnRfdG9fc3RyaW5nICgKICAgICAgIGlmIChhcmdp
LT50eXBlID09IDEpCiAJewogCSAgdmFsID0gZ3J1Yl9lbnZfZ2V0IChhcmdpLT5zdHIpOwotCSAg
Z3J1Yl9zdHJjYXQgKGNoYXJhcmcsIHZhbCk7CisJICBpZiAodmFsKQorCSAgICBncnViX3N0cmNh
dCAoY2hhcmFyZywgdmFsKTsKIAl9CiAgICAgICBlbHNlCiAJZ3J1Yl9zdHJjYXQgKGNoYXJhcmcs
IGFyZ2ktPnN0cik7CkBAIC05OSw2ICsxMDEsOSBAQCBncnViX3NjcmlwdF9leGVjdXRlX2NtZGxp
bmUgKHN0cnVjdCBncnViCiAgIGdydWJjbWQgPSBncnViX2NvbW1hbmRfZmluZCAoY21kbGluZS0+
Y21kbmFtZSk7CiAgIGlmICghIGdydWJjbWQpCiAgICAgeworICAgICAgLyogSWdub3JlIGVycm9y
cy4gICovCisgICAgICBncnViX2Vycm5vID0gR1JVQl9FUlJfTk9ORTsKKwogICAgICAgLyogSXQn
cyBub3QgYSBHUlVCIGNvbW1hbmQsIHRyeSBhbGwgZnVuY3Rpb25zLiAgKi8KICAgICAgIGZ1bmMg
PSBncnViX3NjcmlwdF9mdW5jdGlvbl9maW5kIChjbWRsaW5lLT5jbWRuYW1lKTsKICAgICAgIGlm
ICghIGZ1bmMpCkBAIC0xMTgsNyArMTIzLDggQEAgZ3J1Yl9zY3JpcHRfZXhlY3V0ZV9jbWRsaW5l
IChzdHJ1Y3QgZ3J1YgogCSAgICAgIGdydWJfZXJybm8gPSBHUlVCX0VSUl9OT05FOwogCSAgICB9
CiAJICBncnViX2ZyZWUgKGFzc2lnbik7Ci0JICByZXR1cm4gMDsKKwkgIHJldCA9IGdydWJfZXJy
bm87CisJICBnb3RvIHF1aXQ7CiAJfQogICAgIH0KIApAQCAtMTY3LDYgKzE3Myw3IEBAIGdydWJf
c2NyaXB0X2V4ZWN1dGVfY21kbGluZSAoc3RydWN0IGdydWIKICAgICBncnViX2ZyZWUgKGFyZ3Nb
aV0pOwogICBncnViX2ZyZWUgKGFyZ3MpOwogCitxdWl0OgogICBncnViX3NwcmludGYgKGVycm5v
YnVmLCAiJWQiLCByZXQpOwogICBncnViX2Vudl9zZXQgKCI/IiwgZXJybm9idWYpOwogCkluZGV4
OiBub3JtYWwvbWFpbi5jCj09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT0KUkNTIGZpbGU6IC9zb3VyY2VzL2dydWIvZ3J1YjIv
bm9ybWFsL21haW4uYyx2CnJldHJpZXZpbmcgcmV2aXNpb24gMS4yMQpkaWZmIC11IC1wIC1yMS4y
MSBtYWluLmMKLS0tIG5vcm1hbC9tYWluLmMJMjEgSnVsIDIwMDcgMjM6MzI6MjkgLTAwMDAJMS4y
MQorKysgbm9ybWFsL21haW4uYwkxOSBOb3YgMjAwNyAwNjo0ODowMiAtMDAwMApAQCAtMjYxLDYg
KzI2MSw5IEBAIHJlYWRfY29uZmlnX2ZpbGUgKGNvbnN0IGNoYXIgKmNvbmZpZywgaW4KICAgICAg
IC8qIEV4ZWN1dGUgdGhlIGNvbW1hbmQocykuICAqLwogICAgICAgZ3J1Yl9zY3JpcHRfZXhlY3V0
ZSAocGFyc2VkX3NjcmlwdCk7CiAKKyAgICAgIC8qIElnbm9yZSBlcnJvcnMuICAqLworICAgICAg
Z3J1Yl9lcnJubyA9IEdSVUJfRVJSX05PTkU7CisKICAgICAgIC8qIFRoZSBwYXJzZWQgc2NyaXB0
IHdhcyBleGVjdXRlZCwgdGhyb3cgaXQgYXdheS4gICovCiAgICAgICBncnViX3NjcmlwdF9mcmVl
IChwYXJzZWRfc2NyaXB0KTsKICAgICB9CkluZGV4OiBjb25mL2NvbW1vbi5ybWsKPT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PQpSQ1MgZmlsZTogL3NvdXJjZXMvZ3J1Yi9ncnViMi9jb25mL2NvbW1vbi5ybWssdgpyZXRyaWV2
aW5nIHJldmlzaW9uIDEuMTcKZGlmZiAtdSAtcCAtcjEuMTcgY29tbW9uLnJtawotLS0gY29uZi9j
b21tb24ucm1rCTE4IE5vdiAyMDA3IDA2OjQxOjQ1IC0wMDAwCTEuMTcKKysrIGNvbmYvY29tbW9u
LnJtawkxOSBOb3YgMjAwNyAxMDo1MDoyMCAtMDAwMApAQCAtMTk3LDcgKzE5Nyw3IEBAIGx2bV9t
b2RfTERGTEFHUyA9ICQoQ09NTU9OX0xERkxBR1MpCiAKICMgQ29tbWFuZHMuCiBwa2dkYXRhX01P
RFVMRVMgKz0gaGVsbG8ubW9kIGJvb3QubW9kIHRlcm1pbmFsLm1vZCBscy5tb2QJXAotCWNtcC5t
b2QgY2F0Lm1vZCBoZWxwLm1vZCBmb250Lm1vZCBzZWFyY2gubW9kCQlcCisJZWNoby5tb2QgY21w
Lm1vZCBjYXQubW9kIGhlbHAubW9kIGZvbnQubW9kIHNlYXJjaC5tb2QJXAogCWxvb3BiYWNrLm1v
ZCBjb25maWdmaWxlLm1vZAkJCQlcCiAJdGVybWluZm8ubW9kIHRlc3QubW9kIGJsb2NrbGlzdC5t
b2QgaGV4ZHVtcC5tb2QKIAo=
------=_Part_10742_24075833.1195470831782--


