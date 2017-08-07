Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1deknL-0004qU-Gm
	for mharc-grub-devel@gnu.org; Mon, 07 Aug 2017 12:22:19 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45462)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pete@akeo.ie>) id 1deknF-0004lw-Bb
	for grub-devel@gnu.org; Mon, 07 Aug 2017 12:22:18 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <pete@akeo.ie>) id 1deknA-0006ub-BL
	for grub-devel@gnu.org; Mon, 07 Aug 2017 12:22:13 -0400
Received: from mail-wm0-x22f.google.com ([2a00:1450:400c:c09::22f]:36053)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <pete@akeo.ie>) id 1deknA-0006uF-1f
	for grub-devel@gnu.org; Mon, 07 Aug 2017 12:22:08 -0400
Received: by mail-wm0-x22f.google.com with SMTP id t201so11258880wmt.1
	for <grub-devel@gnu.org>; Mon, 07 Aug 2017 09:22:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=akeo-ie.20150623.gappssmtp.com; s=20150623;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to:content-language;
	bh=M4FjPoRlzjzsWdgkgyr1JaEAQYYspcMtwKhbq/IaZFE=;
	b=ArVFkNnWqYm83Vy2d+gatUF8pyR+jGrBltvj9Iszcbuqz/+9bp1W1XGI+ZNpBJxpFt
	Lf11NfuO4KR5UuZpAtbgSUOdy4gajcb28urOeuPinKyET/moOqHWpYZB9BbfszCrz8eV
	JcDWbjQjjc6Uz7EAkCzkfI3j6OWKDm4uaakMx3jFlhFTCF5BNh8t6qIA3Tp6oQEIMgP1
	0jabs+OeFNntsZDh1mAel8Tjmtcx5SAbwR/Nge7DE/+Za0zDR324TDBlqBWYbW510Tp5
	Ld58Su5ZzgwKsPQJNrQK4gS7lgU9tbXuQml+1+Bc55D4Av78nrZAqyYgtCy397KXuLrE
	9DcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:subject:to:references:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-language;
	bh=M4FjPoRlzjzsWdgkgyr1JaEAQYYspcMtwKhbq/IaZFE=;
	b=edS56oNGQP1ZDHOCjrWny5PflYWDrBVZz8FdUlmMK34fPIlbqQySZKdEJzI72sR4nS
	I2wy1Hsht9ibAKwOc4qDfVzq6lgz/uypKnL7vPRpRjm0zdJMaf6saVUQcjhGJm82UllJ
	G3EYq9jy0KSe7AIEbclsHYxB+JMdAst2Aw69Wz8U+YHMJPn2HNHekFVSev6Jlzed919V
	yykEYMR/QN/+gU6YV9e0fzk5tM8+UoNCdL6LErZNy83A247z8xaqTGsq4rydUk2Rs4kT
	I/L8/NPgHkLsI3SEoIEiFA/asz66pmurHHyKsYVggqgY0p+44k77hJsxX7QDJ/Z1ILq+
	g2gg==
X-Gm-Message-State: AHYfb5j+72DOzUICrUMjzxgAG4z//l+1Yc3jlZYP6DistzJz21eAJtK8
	N43Zmu/Sm8BPVYWxuiFzHg==
X-Received: by 10.80.167.65 with SMTP id h59mr1450646edc.142.1502122926906;
	Mon, 07 Aug 2017 09:22:06 -0700 (PDT)
Received: from [10.0.0.101] ([84.203.43.41])
	by smtp.googlemail.com with ESMTPSA id
	r19sm6240779edb.45.2017.08.07.09.22.05 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Mon, 07 Aug 2017 09:22:06 -0700 (PDT)
Subject: Re: [PATCHv2 3/3] io: add a GRUB_GZ prefix to gzio specific defines
To: grub-devel@gnu.org
References: <c17e6c33-ca28-de38-8832-c5c46a728bb8@akeo.ie>
	<CAEaD8JNuP3ffwpMT=Mci5f8DLuHOcpan7kfZYNOPiB+NmxYByg@mail.gmail.com>
From: Pete Batard <pete@akeo.ie>
Message-ID: <8f56659d-5e0e-cc9e-dccd-6cd9b166e415@akeo.ie>
Date: Mon, 7 Aug 2017 17:22:05 +0100
User-Agent: Mozilla/5.0 (Windows NT 10.0; WOW64; rv:52.0) Gecko/20100101
	Thunderbird/52.2.1
MIME-Version: 1.0
In-Reply-To: <CAEaD8JNuP3ffwpMT=Mci5f8DLuHOcpan7kfZYNOPiB+NmxYByg@mail.gmail.com>
Content-Type: multipart/mixed; boundary="------------2CD2456451CCA1842490AAF1"
Content-Language: en-GB
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c09::22f
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 07 Aug 2017 16:22:18 -0000

This is a multi-part message in MIME format.
--------------2CD2456451CCA1842490AAF1
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: 7bit

As requested, this new proposal uses GRUB_GZ_ instead of GZ_ as the new 
prefix.

Regards,

/Pete

--------------2CD2456451CCA1842490AAF1
Content-Type: text/plain; charset=UTF-8;
 name="0003-io-add-a-GRUB_GZ-prefix-to-gzio-specific-defines.patch"
Content-Transfer-Encoding: base64
Content-Disposition: inline;
 filename*0="0003-io-add-a-GRUB_GZ-prefix-to-gzio-specific-defines.patch"

RnJvbSBkZTNmNjk5MGM3NzA1ZGQ2NmI2MDg2ODQwNjZiMzVjZTNmMDYyOGU0IE1vbiBTZXAg
MTcgMDA6MDA6MDAgMjAwMQpGcm9tOiBQZXRlIEJhdGFyZCA8cGV0ZUBha2VvLmllPgpEYXRl
OiBNb24sIDcgQXVnIDIwMTcgMTY6MjM6MTIgKzAxMDAKU3ViamVjdDogW1BBVENIIDMvM10g
aW86IGFkZCBhIEdSVUJfR1ogcHJlZml4IHRvIGd6aW8gc3BlY2lmaWMgZGVmaW5lcwoKKiBU
aGlzIGlzIGRvbmUgdG8gYXZvaWQgYSBjb25mbGljdCB3aXRoIGEgUEFDS0VEIGRlZmluZSBp
biB0aGUgRURLMgotLS0KIGdydWItY29yZS9pby9nemlvLmMgfCA0MCArKysrKysrKysrKysr
KysrKysrKy0tLS0tLS0tLS0tLS0tLS0tLS0tCiAxIGZpbGUgY2hhbmdlZCwgMjAgaW5zZXJ0
aW9ucygrKSwgMjAgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2lvL2d6
aW8uYyBiL2dydWItY29yZS9pby9nemlvLmMKaW5kZXggMGYyZWE2Yi4uYThlMzMwMyAxMDA2
NDQKLS0tIGEvZ3J1Yi1jb3JlL2lvL2d6aW8uYworKysgYi9ncnViLWNvcmUvaW8vZ3ppby5j
CkBAIC0xNDAsMjQgKzE0MCwyNCBAQCBlYXRfZmllbGQgKGdydWJfZmlsZV90IGZpbGUsIGlu
dCBsZW4pCiAjZGVmaW5lIE9MRF9HWklQX01BR0lDCWdydWJfbGVfdG9fY3B1MTYgKDB4OUUx
RikKIAogLyogQ29tcHJlc3Npb24gbWV0aG9kcyAoc2VlIGFsZ29yaXRobS5kb2MpICovCi0j
ZGVmaW5lIFNUT1JFRCAgICAgIDAKLSNkZWZpbmUgQ09NUFJFU1NFRCAgMQotI2RlZmluZSBQ
QUNLRUQgICAgICAyCi0jZGVmaW5lIExaSEVEICAgICAgIDMKKyNkZWZpbmUgR1JVQl9HWl9T
VE9SRUQgICAgICAwCisjZGVmaW5lIEdSVUJfR1pfQ09NUFJFU1NFRCAgMQorI2RlZmluZSBH
UlVCX0daX1BBQ0tFRCAgICAgIDIKKyNkZWZpbmUgR1JVQl9HWl9MWkhFRCAgICAgICAzCiAv
KiBtZXRob2RzIDQgdG8gNyByZXNlcnZlZCAqLwotI2RlZmluZSBERUZMQVRFRCAgICA4Ci0j
ZGVmaW5lIE1BWF9NRVRIT0RTIDkKKyNkZWZpbmUgR1JVQl9HWl9ERUZMQVRFRCAgICA4Cisj
ZGVmaW5lIEdSVUJfR1pfTUFYX01FVEhPRFMgOQogCiAvKiBnemlwIGZsYWcgYnl0ZSAqLwot
I2RlZmluZSBBU0NJSV9GTEFHICAgMHgwMQkvKiBiaXQgMCBzZXQ6IGZpbGUgcHJvYmFibHkg
YXNjaWkgdGV4dCAqLwotI2RlZmluZSBDT05USU5VQVRJT04gMHgwMgkvKiBiaXQgMSBzZXQ6
IGNvbnRpbnVhdGlvbiBvZiBtdWx0aS1wYXJ0IGd6aXAgZmlsZSAqLwotI2RlZmluZSBFWFRS
QV9GSUVMRCAgMHgwNAkvKiBiaXQgMiBzZXQ6IGV4dHJhIGZpZWxkIHByZXNlbnQgKi8KLSNk
ZWZpbmUgT1JJR19OQU1FICAgIDB4MDgJLyogYml0IDMgc2V0OiBvcmlnaW5hbCBmaWxlIG5h
bWUgcHJlc2VudCAqLwotI2RlZmluZSBDT01NRU5UICAgICAgMHgxMAkvKiBiaXQgNCBzZXQ6
IGZpbGUgY29tbWVudCBwcmVzZW50ICovCi0jZGVmaW5lIEVOQ1JZUFRFRCAgICAweDIwCS8q
IGJpdCA1IHNldDogZmlsZSBpcyBlbmNyeXB0ZWQgKi8KLSNkZWZpbmUgUkVTRVJWRUQgICAg
IDB4QzAJLyogYml0IDYsNzogICByZXNlcnZlZCAqLworI2RlZmluZSBHUlVCX0daX0FTQ0lJ
X0ZMQUcgICAweDAxCS8qIGJpdCAwIHNldDogZmlsZSBwcm9iYWJseSBhc2NpaSB0ZXh0ICov
CisjZGVmaW5lIEdSVUJfR1pfQ09OVElOVUFUSU9OIDB4MDIJLyogYml0IDEgc2V0OiBjb250
aW51YXRpb24gb2YgbXVsdGktcGFydCBnemlwIGZpbGUgKi8KKyNkZWZpbmUgR1JVQl9HWl9F
WFRSQV9GSUVMRCAgMHgwNAkvKiBiaXQgMiBzZXQ6IGV4dHJhIGZpZWxkIHByZXNlbnQgKi8K
KyNkZWZpbmUgR1JVQl9HWl9PUklHX05BTUUgICAgMHgwOAkvKiBiaXQgMyBzZXQ6IG9yaWdp
bmFsIGZpbGUgbmFtZSBwcmVzZW50ICovCisjZGVmaW5lIEdSVUJfR1pfQ09NTUVOVCAgICAg
IDB4MTAJLyogYml0IDQgc2V0OiBmaWxlIGNvbW1lbnQgcHJlc2VudCAqLworI2RlZmluZSBH
UlVCX0daX0VOQ1JZUFRFRCAgICAweDIwCS8qIGJpdCA1IHNldDogZmlsZSBpcyBlbmNyeXB0
ZWQgKi8KKyNkZWZpbmUgR1JVQl9HWl9SRVNFUlZFRCAgICAgMHhDMAkvKiBiaXQgNiw3OiAg
IHJlc2VydmVkICovCiAKLSNkZWZpbmUgVU5TVVBQT1JURURfRkxBR1MJKENPTlRJTlVBVElP
TiB8IEVOQ1JZUFRFRCB8IFJFU0VSVkVEKQorI2RlZmluZSBHUlVCX0daX1VOU1VQUE9SVEVE
X0ZMQUdTCShHUlVCX0daX0NPTlRJTlVBVElPTiB8IEdSVUJfR1pfRU5DUllQVEVEIHwgR1JV
Ql9HWl9SRVNFUlZFRCkKIAogLyogaW5mbGF0ZSBibG9jayBjb2RlcyAqLwogI2RlZmluZSBJ
TkZMQVRFX1NUT1JFRAkwCkBAIC0yMDEsMTQgKzIwMSwxNCBAQCB0ZXN0X2d6aXBfaGVhZGVy
IChncnViX2ZpbGVfdCBmaWxlKQogICAgKiAgcHJvYmxlbSBvY2N1cnMgZnJvbSBoZXJlIG9u
LCB0aGVuIHdlIGhhdmUgY29ycnVwdCBvciBvdGhlcndpc2UKICAgICogIGJhZCBkYXRhLCBh
bmQgdGhlIGVycm9yIHNob3VsZCBiZSByZXBvcnRlZCB0byB0aGUgdXNlci4KICAgICovCi0g
IGlmIChoZHIubWV0aG9kICE9IERFRkxBVEVECi0gICAgICB8fCAoaGRyLmZsYWdzICYgVU5T
VVBQT1JURURfRkxBR1MpCi0gICAgICB8fCAoKGhkci5mbGFncyAmIEVYVFJBX0ZJRUxEKQor
ICBpZiAoaGRyLm1ldGhvZCAhPSBHUlVCX0daX0RFRkxBVEVECisgICAgICB8fCAoaGRyLmZs
YWdzICYgR1JVQl9HWl9VTlNVUFBPUlRFRF9GTEFHUykKKyAgICAgIHx8ICgoaGRyLmZsYWdz
ICYgR1JVQl9HWl9FWFRSQV9GSUVMRCkKIAkgICYmIChncnViX2ZpbGVfcmVhZCAoZ3ppby0+
ZmlsZSwgJmV4dHJhX2xlbiwgMikgIT0gMgogCSAgICAgIHx8IGVhdF9maWVsZCAoZ3ppby0+
ZmlsZSwKIAkJCSAgICBncnViX2xlX3RvX2NwdTE2IChleHRyYV9sZW4pKSkpCi0gICAgICB8
fCAoKGhkci5mbGFncyAmIE9SSUdfTkFNRSkgJiYgZWF0X2ZpZWxkIChnemlvLT5maWxlLCAt
MSkpCi0gICAgICB8fCAoKGhkci5mbGFncyAmIENPTU1FTlQpICYmIGVhdF9maWVsZCAoZ3pp
by0+ZmlsZSwgLTEpKSkKKyAgICAgIHx8ICgoaGRyLmZsYWdzICYgR1JVQl9HWl9PUklHX05B
TUUpICYmIGVhdF9maWVsZCAoZ3ppby0+ZmlsZSwgLTEpKQorICAgICAgfHwgKChoZHIuZmxh
Z3MgJiBHUlVCX0daX0NPTU1FTlQpICYmIGVhdF9maWVsZCAoZ3ppby0+ZmlsZSwgLTEpKSkK
ICAgICByZXR1cm4gMDsKIAogICBnemlvLT5kYXRhX29mZnNldCA9IGdydWJfZmlsZV90ZWxs
IChnemlvLT5maWxlKTsKQEAgLTExODMsNyArMTE4Myw3IEBAIHRlc3RfemxpYl9oZWFkZXIg
KGdydWJfZ3ppb190IGd6aW8pCiAgIGZsZyA9IGdldF9ieXRlIChnemlvKTsKIAogICAvKiBD
aGVjayB0aGF0IGNvbXByZXNzaW9uIG1ldGhvZCBpcyBERUZMQVRFLiAgKi8KLSAgaWYgKChj
bWYgJiAweGYpICE9IERFRkxBVEVEKQorICBpZiAoKGNtZiAmIDB4ZikgIT0gR1JVQl9HWl9E
RUZMQVRFRCkKICAgICB7CiAgICAgICAvKiBUUkFOU0xBVE9SUzogSXQncyBhYm91dCBnaXZl
biBmaWxlIGhhdmluZyBzb21lIHN0cmFuZ2UgZm9ybWF0LCBub3QKIAkgY29tcGxldGUgbGFj
ayBvZiBnemlwIHN1cHBvcnQuICAqLwotLSAKMi45LjMud2luZG93cy4yCgo=
--------------2CD2456451CCA1842490AAF1--

