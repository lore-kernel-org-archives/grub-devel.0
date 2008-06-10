Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K5y5h-0000GL-2T
	for mharc-grub-devel@gnu.org; Tue, 10 Jun 2008 03:16:25 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K5y5f-0000EF-69
	for grub-devel@gnu.org; Tue, 10 Jun 2008 03:16:23 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K5y5c-0000B8-Mb
	for grub-devel@gnu.org; Tue, 10 Jun 2008 03:16:21 -0400
Received: from [199.232.76.173] (port=50179 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K5y5c-0000As-Gr
	for grub-devel@gnu.org; Tue, 10 Jun 2008 03:16:20 -0400
Received: from po-out-1718.google.com ([72.14.252.156]:20966)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K5y5c-0005O2-8n
	for grub-devel@gnu.org; Tue, 10 Jun 2008 03:16:20 -0400
Received: by po-out-1718.google.com with SMTP id c31so5105532poi.1
	for <grub-devel@gnu.org>; Tue, 10 Jun 2008 00:16:14 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type:references;
	bh=6YTna+aiIzFkjl/OlKcaIMnVeW+0rY1RJSKs/uUY8fU=;
	b=NqyVhhnAEE2MrXk2Ok8LWNFAe5gkg+0POnU0TXYcSmu4qd/kZnPvUyEaSN7oRoJR3E
	pZ1A99loEKYaVcNrz5wom+zV73j1zxP7W8uO3Gbc72RhaGuIWULJWf+ok4A+0uiy8bxd
	3LE304XUHx7wzi4OiH7OMmxpop/MMTVBDNxVQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:references;
	b=Ld9ld+dLfGCuTugn2hS8P0i+Zl1NiTtW2HK6iFgTQ5dx7cIcQ23ozNmysvbW5feah7
	tEfIneGQb8LcBZQI80kzbKRmM0xSQd2j9crhXSIul+rl7H+iJ1L8tQOeOTU9W9tR6S+k
	ZOqOckdl3OnuEJYEFedvbf/nEDSinz6PdQM/Q=
Received: by 10.141.164.13 with SMTP id r13mr2780331rvo.53.1213082174308;
	Tue, 10 Jun 2008 00:16:14 -0700 (PDT)
Received: by 10.141.66.21 with HTTP; Tue, 10 Jun 2008 00:16:14 -0700 (PDT)
Message-ID: <ca0f59980806100016k4f1307a9y16a260aab94a7887@mail.gmail.com>
Date: Tue, 10 Jun 2008 15:16:14 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <ca0f59980806091130n679c5d6av7301ccc738d92699@mail.gmail.com>
MIME-Version: 1.0
Content-Type: multipart/mixed; 
	boundary="----=_Part_12836_3096968.1213082174309"
References: <20080604233536.GA21711@thorin>
	<ca0f59980806072344mccc9ac6l7a3dcd0d41a6ba0e@mail.gmail.com>
	<1212907952.31548.2.camel@rd>
	<ca0f59980806080011w6859c047v54bf72f680893183@mail.gmail.com>
	<1212910148.14564.4.camel@rd>
	<ca0f59980806080449q1982d4f6r7d3f89b9abae9ac@mail.gmail.com>
	<1212950530.8619.7.camel@dv>
	<ca0f59980806081157v1d6fd59ducd9998c52a2196bc@mail.gmail.com>
	<1212975838.3863.35.camel@dv>
	<ca0f59980806091130n679c5d6av7301ccc738d92699@mail.gmail.com>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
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
X-List-Received-Date: Tue, 10 Jun 2008 07:16:23 -0000

------=_Part_12836_3096968.1213082174309
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi,

Ok, I fix some bugs, please see if the new patch works.

-- 
Bean

------=_Part_12836_3096968.1213082174309
Content-Type: text/x-diff; name=e2.diff
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fha5p7m90
Content-Disposition: attachment; filename=e2.diff

ZGlmZiAtLWdpdCBhL2ZzL2V4dDIuYyBiL2ZzL2V4dDIuYwppbmRleCBmZmU5ZTMzLi40ZDFlM2Ux
IDEwMDY0NAotLS0gYS9mcy9leHQyLmMKKysrIGIvZnMvZXh0Mi5jCkBAIC00NDMsMjAgKzQ0Mywy
NSBAQCBncnViX2V4dDNfZ2V0X2pvdXJuYWwgKHN0cnVjdCBncnViX2V4dDJfZGF0YSAqZGF0YSkK
ICAgbG9nLT5sYXN0X2Jsb2NrID0gZ3J1Yl9iZV90b19jcHUzMiAoanNiLT5tYXhsZW4pOwogICBs
b2ctPnN0YXJ0X2Jsb2NrID0gZ3J1Yl9iZV90b19jcHUzMiAoanNiLT5zdGFydCk7CiAKKyAgZ3J1
Yl9wcmludGYgKCJoZWFkZXI6ICVkICVkICVkXG4iLCBsb2ctPmZpcnN0X2Jsb2NrLCBsb2ctPmxh
c3RfYmxvY2ssIGxvZy0+c3RhcnRfYmxvY2spOworCiAgIGxhc3RfbnVtID0gbnVtID0gMDsKICAg
YmxvY2sgPSBsb2ctPnN0YXJ0X2Jsb2NrOwogICBzZXEgPSBncnViX2JlX3RvX2NwdTMyIChqc2It
PnNlcXVlbmNlKTsKKyAgZ3J1Yl9wcmludGYgKCJzZXE6ICVkXG4iLCBzZXEpOwogCiAgIHdoaWxl
ICgxKQogICAgIHsKICAgICAgIHN0cnVjdCBncnViX2V4dDNfam91cm5hbF9oZWFkZXIgKmpoOwog
Ci0gICAgICBpZiAoZ3J1Yl9mc2hlbHBfcmVhZF9maWxlIChkYXRhLT5kaXNrLCAmZGF0YS0+bG9n
ZmlsZSwgMCwKLSAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIGJsb2NrIDw8IChsb2cy
YnMgKyA5KSwgc2l6ZW9mIChidWYpLAotICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
YnVmLCBncnViX2V4dDJfcmVhZF9ibG9jaywKLSAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgIGxvZy0+bGFzdF9ibG9jayA8PCAobG9nMmJzICsgOSksCi0gICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICBsb2cyYnMpICE9Ci0gICAgICAgICAgKGludCkgc2l6ZW9mIChidWYpKQor
ICAgICAgZ3J1Yl9wcmludGYgKCJibG9jazogJWRcbiIsIGJsb2NrKTsKKworICAgICAgZ3J1Yl9m
c2hlbHBfcmVhZF9maWxlIChkYXRhLT5kaXNrLCAmZGF0YS0+bG9nZmlsZSwgMCwKKyAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgYmxvY2sgPDwgKGxvZzJicyArIDkpLCBzaXplb2YgKGJ1Ziks
CisgICAgICAgICAgICAgICAgICAgICAgICAgICAgIGJ1ZiwgZ3J1Yl9leHQyX3JlYWRfYmxvY2ss
CisgICAgICAgICAgICAgICAgICAgICAgICAgICAgIGxvZy0+bGFzdF9ibG9jayA8PCAobG9nMmJz
ICsgOSksCisgICAgICAgICAgICAgICAgICAgICAgICAgICAgIGxvZzJicyk7CisgICAgICBpZiAo
Z3J1Yl9lcnJubykKICAgICAgICAgYnJlYWs7CiAKICAgICAgIGpoID0gKHN0cnVjdCBncnViX2V4
dDNfam91cm5hbF9oZWFkZXIgKikgJmJ1ZlswXTsKQEAgLTQ3Niw2ICs0ODEsNyBAQCBncnViX2V4
dDNfZ2V0X2pvdXJuYWwgKHN0cnVjdCBncnViX2V4dDJfZGF0YSAqZGF0YSkKICAgICAgICAgICAg
IHN0cnVjdCBncnViX2V4dDNfam91cm5hbF9ibG9ja190YWcgKnRhZzsKICAgICAgICAgICAgIGlu
dCBvZnMsIGZsYWdzOwogCisgICAgICAgICAgICBncnViX3ByaW50ZiAoImRibG9jazogIik7CiAg
ICAgICAgICAgICBvZnMgPSBzaXplb2YgKHN0cnVjdCBncnViX2V4dDNfam91cm5hbF9oZWFkZXIp
OwogCiAgICAgICAgICAgICBkbwpAQCAtNDkxLDE1ICs0OTcsMTkgQEAgZ3J1Yl9leHQzX2dldF9q
b3VybmFsIChzdHJ1Y3QgZ3J1Yl9leHQyX2RhdGEgKmRhdGEpCiAgICAgICAgICAgICAgICAgICBv
ZnMgKz0gMTY7CiAKICAgICAgICAgICAgICAgICBsb2ctPm1hcHBpbmdbbnVtKytdID0gZ3J1Yl9i
ZV90b19jcHUzMiAodGFnLT5ibG9jayk7CisgICAgICAgICAgICAgICAgZ3J1Yl9wcmludGYgKCIl
ZCAiLCBncnViX2JlX3RvX2NwdTMyICh0YWctPmJsb2NrKSk7CiAgICAgICAgICAgICAgICAgbmV4
dF9ibG9jaygpOwogICAgICAgICAgICAgICB9CiAgICAgICAgICAgICB3aGlsZSAoISAoZmxhZ3Mg
JiBFWFQzX0pPVVJOQUxfRkxBR19MQVNUX1RBRykpOwogCisgICAgICAgICAgICBncnViX3ByaW50
ZiAoIlxuIik7CisKICAgICAgICAgICAgIGNvbnRpbnVlOwogICAgICAgICAgIH0KIAogICAgICAg
ICBjYXNlIEVYVDNfSk9VUk5BTF9DT01NSVRfQkxPQ0s6CiAgICAgICAgICAgeworICAgICAgICAg
ICAgZ3J1Yl9wcmludGYgKCJjYmxvY2s6ICVkXG4iLCBzZXEpOwogICAgICAgICAgICAgc2VxKys7
CiAgICAgICAgICAgICBsYXN0X251bSA9IG51bSAtIDE7CiAgICAgICAgICAgICBjb250aW51ZTsK
QEAgLTUwOCwyMSArNTE4LDI0IEBAIGdydWJfZXh0M19nZXRfam91cm5hbCAoc3RydWN0IGdydWJf
ZXh0Ml9kYXRhICpkYXRhKQogICAgICAgICBjYXNlIEVYVDNfSk9VUk5BTF9SRVZPS0VfQkxPQ0s6
CiAgICAgICAgICAgewogICAgICAgICAgICAgc3RydWN0IGdydWJfZXh0M19qb3VybmFsX3Jldm9r
ZV9oZWFkZXIgKmpyaDsKLSAgICAgICAgICAgIGdydWJfdWludDMyX3QgaTsKKyAgICAgICAgICAg
IGdydWJfdWludDMyX3QgaSwgY250OwogCiAgICAgICAgICAgICBqcmggPSAoc3RydWN0IGdydWJf
ZXh0M19qb3VybmFsX3Jldm9rZV9oZWFkZXIgKikgamg7CisgICAgICAgICAgICBjbnQgPSAoZ3J1
Yl9iZV90b19jcHUzMiAoanJoLT5jb3VudCkgLQorICAgICAgICAgICAgICAgICAgIHNpemVvZiAo
c3RydWN0IGdydWJfZXh0M19qb3VybmFsX3Jldm9rZV9oZWFkZXIpKSA+PiAyOwogCi0gICAgICAg
ICAgICBmb3IgKGkgPSAwOyBpIDwgZ3J1Yl9iZV90b19jcHUzMiAoanJoLT5jb3VudCk7IGkrKykK
KyAgICAgICAgICAgIGZvciAoaSA9IDA7IGkgPCBjbnQ7IGkrKykKICAgICAgICAgICAgICAgewog
ICAgICAgICAgICAgICAgIGludCBqOwogICAgICAgICAgICAgICAgIGdydWJfdWludDMyX3QgbWFw
OwogCiAgICAgICAgICAgICAgICAgbWFwID0gZ3J1Yl9iZV90b19jcHUzMiAoanJoLT5kYXRhW2ld
KTsKKyAgICAgICAgICAgICAgICBncnViX3ByaW50ZiAoIiVkICIsIG1hcCk7CiAgICAgICAgICAg
ICAgICAgZm9yIChqID0gMDsgaiA8IG51bTsgaisrKQogICAgICAgICAgICAgICAgICAgaWYgKGxv
Zy0+bWFwcGluZ1tqXSA9PSBtYXApCiAgICAgICAgICAgICAgICAgICAgIGxvZy0+bWFwcGluZ1tq
XSA9IEdSVUJfRlNIRUxQX0pPVVJOQUxfVU5VU0VEX01BUFBJTkc7CiAgICAgICAgICAgICAgIH0K
LQorICAgICAgICAgICAgZ3J1Yl9wcmludGYgKCJcbiIpOwogICAgICAgICAgICAgY29udGludWU7
CiAgICAgICAgICAgfQogICAgICAgICBkZWZhdWx0OgpAQCAtNTM4LDYgKzU1MSw3IEBAIHF1aXQ6
CiAgICAgewogICAgICAgaW50IHNpemU7CiAKKyAgICAgIGdydWJfcHJpbnRmICgibnVtOiAlZFxu
IiwgbGFzdF9udW0pOwogICAgICAgc2l6ZSA9IHNpemVvZiAoc3RydWN0IGdydWJfZnNoZWxwX2pv
dXJuYWwpICsKICAgICAgICAgICAgIGxhc3RfbnVtICogc2l6ZW9mIChncnViX2Rpc2tfYWRkcl90
KTsKIAo=
------=_Part_12836_3096968.1213082174309--


