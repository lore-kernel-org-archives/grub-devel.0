Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K5F3q-0004Aa-B8
	for mharc-grub-devel@gnu.org; Sun, 08 Jun 2008 03:11:30 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K5F3p-0004AV-Bh
	for grub-devel@gnu.org; Sun, 08 Jun 2008 03:11:29 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K5F3m-0004AJ-U9
	for grub-devel@gnu.org; Sun, 08 Jun 2008 03:11:28 -0400
Received: from [199.232.76.173] (port=60220 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K5F3m-0004AE-MZ
	for grub-devel@gnu.org; Sun, 08 Jun 2008 03:11:26 -0400
Received: from mx20.gnu.org ([199.232.41.8]:56440)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <bean123ch@gmail.com>) id 1K5F3m-0007pZ-5x
	for grub-devel@gnu.org; Sun, 08 Jun 2008 03:11:26 -0400
Received: from ti-out-0910.google.com ([209.85.142.187])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K5F3l-0001xA-2B
	for grub-devel@gnu.org; Sun, 08 Jun 2008 03:11:25 -0400
Received: by ti-out-0910.google.com with SMTP id u5so476313tia.10
	for <grub-devel@gnu.org>; Sun, 08 Jun 2008 00:11:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type:references;
	bh=QhAQQJ+ZJESJWHrON3Du9OtPwNaoc2GOkJLdL+LSmT0=;
	b=wgFyKyc30mYN1TiC+YwuLzOBPyvZ5GFPpxq+O1X41K8ObVtZCVclGWr8fugi8YnwcX
	uWLQRW4XGk0BW1+UCZ376uGz3BuC529pCn0SnMbvLOGsnCZZKD/GrArsHDiaMkDymwD7
	TiNFG6yT8fmZWfdGSU1gEfZLypA3swazcpMQk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:references;
	b=hspstdI8HQmCqCsq06GNLieyfPJJvHszUBXA3B0Yly2v93hpMMsJgHdk9TvRjWeSd+
	FRpgymezz/au6cQNWGY2yTGdbBUaL1Q489cG/hLawIop6DNuzH0kNm3q2QTs/yhEYXQA
	XQqkd3Kkut6y8USgId5wx2OcD/dfA1N0h2Eyc=
Received: by 10.110.46.3 with SMTP id t3mr463394tit.30.1212909081443;
	Sun, 08 Jun 2008 00:11:21 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Sun, 8 Jun 2008 00:11:21 -0700 (PDT)
Message-ID: <ca0f59980806080011w6859c047v54bf72f680893183@mail.gmail.com>
Date: Sun, 8 Jun 2008 15:11:21 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <1212907952.31548.2.camel@rd>
MIME-Version: 1.0
Content-Type: multipart/mixed; 
	boundary="----=_Part_12694_9660152.1212909081432"
References: <20080604233536.GA21711@thorin> <20080606155649.GA13255@thorin>
	<1212792832.1893.17.camel@dv> <20080606233843.GB7956@thorin>
	<20080607023314.kftgc01au2o4c8sw-cebfxv@webmail.spamcop.net>
	<ca0f59980806070048g4d150845jeb8c145b14b2f7fc@mail.gmail.com>
	<1212904845.3071.52.camel@rd>
	<ca0f59980806072344mccc9ac6l7a3dcd0d41a6ba0e@mail.gmail.com>
	<1212907952.31548.2.camel@rd>
X-detected-kernel: by mx20.gnu.org: Linux 2.6 (newer, 2)
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: [PATCH] biosdisk / open_device() messing up offsets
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
X-List-Received-Date: Sun, 08 Jun 2008 07:11:29 -0000

------=_Part_12694_9660152.1212909081432
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

On Sun, Jun 8, 2008 at 2:52 PM, Pavel Roskin <proski@gnu.org> wrote:
>>
>> The reason I add device support for hexdump is to debug the nand
>> driver. I need to go around the disk cache and call the underlying
>> disk driver directly, so I use disk->dev->read. For (nand), there is
>> just one partition, so I didn't notice the problem then.
>
> Here's the patch.  Everything seems to be OK.  "--skip=N" is not
> recognized, but it's something in the option parsing code.  "-s N" is
> working.
>
> Please feel free to apply.

Perhaps we should keep the low level api, just fix the offset. Hexdump
is normally used for debugging, and the disk cache is quite annoying.

btw, please try the patch, it dumps the journal information. There
could be quite some output, you can use grub-fstest to capture it.

-- 
Bean

------=_Part_12694_9660152.1212909081432
Content-Type: text/x-diff; name=e1.diff
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fh7ap50d0
Content-Disposition: attachment; filename=e1.diff

ZGlmZiAtLWdpdCBhL2ZzL2V4dDIuYyBiL2ZzL2V4dDIuYwppbmRleCBmZmU5ZTMzLi40ZTc2MDk3
IDEwMDY0NAotLS0gYS9mcy9leHQyLmMKKysrIGIvZnMvZXh0Mi5jCkBAIC00NDMsMTQgKzQ0Mywx
OSBAQCBncnViX2V4dDNfZ2V0X2pvdXJuYWwgKHN0cnVjdCBncnViX2V4dDJfZGF0YSAqZGF0YSkK
ICAgbG9nLT5sYXN0X2Jsb2NrID0gZ3J1Yl9iZV90b19jcHUzMiAoanNiLT5tYXhsZW4pOwogICBs
b2ctPnN0YXJ0X2Jsb2NrID0gZ3J1Yl9iZV90b19jcHUzMiAoanNiLT5zdGFydCk7CiAKKyAgZ3J1
Yl9wcmludGYgKCJoZWFkZXI6ICVkICVkICVkXG4iLCBsb2ctPmZpcnN0X2Jsb2NrLCBsb2ctPmxh
c3RfYmxvY2ssIGxvZy0+c3RhcnRfYmxvY2spOworCiAgIGxhc3RfbnVtID0gbnVtID0gMDsKICAg
YmxvY2sgPSBsb2ctPnN0YXJ0X2Jsb2NrOwogICBzZXEgPSBncnViX2JlX3RvX2NwdTMyIChqc2It
PnNlcXVlbmNlKTsKKyAgZ3J1Yl9wcmludGYgKCJzZXE6ICVkXG4iLCBzZXEpOwogCiAgIHdoaWxl
ICgxKQogICAgIHsKICAgICAgIHN0cnVjdCBncnViX2V4dDNfam91cm5hbF9oZWFkZXIgKmpoOwog
CisgICAgICBncnViX3ByaW50ZiAoImJsb2NrOiAlZFxuIiwgYmxvY2spOworCiAgICAgICBpZiAo
Z3J1Yl9mc2hlbHBfcmVhZF9maWxlIChkYXRhLT5kaXNrLCAmZGF0YS0+bG9nZmlsZSwgMCwKICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIGJsb2NrIDw8IChsb2cyYnMgKyA5KSwgc2l6
ZW9mIChidWYpLAogICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgYnVmLCBncnViX2V4
dDJfcmVhZF9ibG9jaywKQEAgLTQ3Niw2ICs0ODEsNyBAQCBncnViX2V4dDNfZ2V0X2pvdXJuYWwg
KHN0cnVjdCBncnViX2V4dDJfZGF0YSAqZGF0YSkKICAgICAgICAgICAgIHN0cnVjdCBncnViX2V4
dDNfam91cm5hbF9ibG9ja190YWcgKnRhZzsKICAgICAgICAgICAgIGludCBvZnMsIGZsYWdzOwog
CisgICAgICAgICAgICBncnViX3ByaW50ZiAoImRibG9jazogIik7CiAgICAgICAgICAgICBvZnMg
PSBzaXplb2YgKHN0cnVjdCBncnViX2V4dDNfam91cm5hbF9oZWFkZXIpOwogCiAgICAgICAgICAg
ICBkbwpAQCAtNDkxLDE1ICs0OTcsMTkgQEAgZ3J1Yl9leHQzX2dldF9qb3VybmFsIChzdHJ1Y3Qg
Z3J1Yl9leHQyX2RhdGEgKmRhdGEpCiAgICAgICAgICAgICAgICAgICBvZnMgKz0gMTY7CiAKICAg
ICAgICAgICAgICAgICBsb2ctPm1hcHBpbmdbbnVtKytdID0gZ3J1Yl9iZV90b19jcHUzMiAodGFn
LT5ibG9jayk7CisgICAgICAgICAgICAgICAgZ3J1Yl9wcmludGYgKCIlZCAiLCBncnViX2JlX3Rv
X2NwdTMyICh0YWctPmJsb2NrKSk7CiAgICAgICAgICAgICAgICAgbmV4dF9ibG9jaygpOwogICAg
ICAgICAgICAgICB9CiAgICAgICAgICAgICB3aGlsZSAoISAoZmxhZ3MgJiBFWFQzX0pPVVJOQUxf
RkxBR19MQVNUX1RBRykpOwogCisgICAgICAgICAgICBncnViX3ByaW50ZiAoIlxuIik7CisKICAg
ICAgICAgICAgIGNvbnRpbnVlOwogICAgICAgICAgIH0KIAogICAgICAgICBjYXNlIEVYVDNfSk9V
Uk5BTF9DT01NSVRfQkxPQ0s6CiAgICAgICAgICAgeworICAgICAgICAgICAgZ3J1Yl9wcmludGYg
KCJjYmxvY2s6ICVkXG4iLCBzZXEpOwogICAgICAgICAgICAgc2VxKys7CiAgICAgICAgICAgICBs
YXN0X251bSA9IG51bSAtIDE7CiAgICAgICAgICAgICBjb250aW51ZTsKQEAgLTUxMCw2ICs1MjAs
OCBAQCBncnViX2V4dDNfZ2V0X2pvdXJuYWwgKHN0cnVjdCBncnViX2V4dDJfZGF0YSAqZGF0YSkK
ICAgICAgICAgICAgIHN0cnVjdCBncnViX2V4dDNfam91cm5hbF9yZXZva2VfaGVhZGVyICpqcmg7
CiAgICAgICAgICAgICBncnViX3VpbnQzMl90IGk7CiAKKyAgICAgICAgICAgIGdydWJfcHJpbnRm
ICgicmJsb2NrOiAlZCAiLCBqcmgtPmNvdW50KTsKKwogICAgICAgICAgICAganJoID0gKHN0cnVj
dCBncnViX2V4dDNfam91cm5hbF9yZXZva2VfaGVhZGVyICopIGpoOwogCiAgICAgICAgICAgICBm
b3IgKGkgPSAwOyBpIDwgZ3J1Yl9iZV90b19jcHUzMiAoanJoLT5jb3VudCk7IGkrKykKQEAgLTUx
OCwxMSArNTMwLDEyIEBAIGdydWJfZXh0M19nZXRfam91cm5hbCAoc3RydWN0IGdydWJfZXh0Ml9k
YXRhICpkYXRhKQogICAgICAgICAgICAgICAgIGdydWJfdWludDMyX3QgbWFwOwogCiAgICAgICAg
ICAgICAgICAgbWFwID0gZ3J1Yl9iZV90b19jcHUzMiAoanJoLT5kYXRhW2ldKTsKKyAgICAgICAg
ICAgICAgICBncnViX3ByaW50ZiAoIiVkICIsIG1hcCk7CiAgICAgICAgICAgICAgICAgZm9yIChq
ID0gMDsgaiA8IG51bTsgaisrKQogICAgICAgICAgICAgICAgICAgaWYgKGxvZy0+bWFwcGluZ1tq
XSA9PSBtYXApCiAgICAgICAgICAgICAgICAgICAgIGxvZy0+bWFwcGluZ1tqXSA9IEdSVUJfRlNI
RUxQX0pPVVJOQUxfVU5VU0VEX01BUFBJTkc7CiAgICAgICAgICAgICAgIH0KLQorICAgICAgICAg
ICAgZ3J1Yl9wcmludGYgKCJcbiIpOwogICAgICAgICAgICAgY29udGludWU7CiAgICAgICAgICAg
fQogICAgICAgICBkZWZhdWx0OgpAQCAtNTM4LDYgKzU1MSw3IEBAIHF1aXQ6CiAgICAgewogICAg
ICAgaW50IHNpemU7CiAKKyAgICAgIGdydWJfcHJpbnRmICgibnVtOiAlZFxuIiwgbGFzdF9udW0p
OwogICAgICAgc2l6ZSA9IHNpemVvZiAoc3RydWN0IGdydWJfZnNoZWxwX2pvdXJuYWwpICsKICAg
ICAgICAgICAgIGxhc3RfbnVtICogc2l6ZW9mIChncnViX2Rpc2tfYWRkcl90KTsKIAo=
------=_Part_12694_9660152.1212909081432--


