Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KHKe1-00043x-29
	for mharc-grub-devel@gnu.org; Fri, 11 Jul 2008 11:34:49 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KHKdz-00042R-KD
	for grub-devel@gnu.org; Fri, 11 Jul 2008 11:34:47 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KHKdy-000416-Ag
	for grub-devel@gnu.org; Fri, 11 Jul 2008 11:34:46 -0400
Received: from [199.232.76.173] (port=55794 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KHKdy-00040x-4u
	for grub-devel@gnu.org; Fri, 11 Jul 2008 11:34:46 -0400
Received: from po-out-1718.google.com ([72.14.252.152]:3747)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KHKdx-00082D-O9
	for grub-devel@gnu.org; Fri, 11 Jul 2008 11:34:46 -0400
Received: by po-out-1718.google.com with SMTP id c31so1333964poi.1
	for <grub-devel@gnu.org>; Fri, 11 Jul 2008 08:34:43 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type:references;
	bh=NkieSzHObITXiHdlPT17S7Qs3LGB5LiNTEJ9IIxw/BQ=;
	b=SjrapLyMLRnJUtFwoq/OFcKGorOcDQt/O2K80I5CQ8fXaay6t3oKpLAexBRz9W3NpW
	D1TVC4OEJLTzB+vDxzOVo8lWM/zRLd+BtV1xZq4Rxh3RCvMQg2FN9CZhCObXU00wvKUp
	xF88zzkpyH8ONyDjhK7VzVFPF3px7hEhc/G5A=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:references;
	b=i6/NLJW7wosTWJ1AfeU4lnHT6RW74ERZxZ6O3yC1Y0i3nYJ4BTS45bjCrGLRRaGu1Q
	qomnfZdAj8xB/TljutTgQB+yC9ll2Nk8cIm4vO+MtwzFldMd7T+zP6FFJNISEdPuJru5
	i+Rn31xwmPJ0OFUQ+Sjj0H2TXHfHMItqRqoz0=
Received: by 10.110.8.5 with SMTP id 5mr6142866tih.3.1215790483005;
	Fri, 11 Jul 2008 08:34:43 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Fri, 11 Jul 2008 08:34:42 -0700 (PDT)
Message-ID: <ca0f59980807110834n669da078w4716098c394376ea@mail.gmail.com>
Date: Fri, 11 Jul 2008 23:34:42 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <2A763A121BC1406BB029D5488C4E5A10@fz>
MIME-Version: 1.0
Content-Type: multipart/mixed; 
	boundary="----=_Part_20559_26255364.1215790482968"
References: <ca0f59980807041059u7fc01857tc225ab1bbd0df5e1@mail.gmail.com>
	<D3847051B34641FA9E3E67FBBDEF6C01@fz>
	<ca0f59980807110025m3ad93c8at706dcde24131dd97@mail.gmail.com>
	<AE1B09919A134F0E9D76869E67654202@fz>
	<ca0f59980807110117ycd1b586s5ed66d60e7e46e9f@mail.gmail.com>
	<2A763A121BC1406BB029D5488C4E5A10@fz>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] ext4 extent support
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
X-List-Received-Date: Fri, 11 Jul 2008 15:34:48 -0000

------=_Part_20559_26255364.1215790482968
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

On Fri, Jul 11, 2008 at 4:39 PM, Felix Zielcke <fzielcke@z-51.de> wrote:
> From: "Bean" <bean123ch@gmail.com>
> Sent: Friday, July 11, 2008 10:17 AM
> To: "The development of GRUB 2" <grub-devel@gnu.org>
> Subject: Re: [PATCH] ext4 extent support
>
>> Hi,
>>
>> Is the image empty ? Perhaps you can add a few files to it. Also, you
>> can use grub-fstest to check if grub can access it, For example:
>>
>
> Urm, yeah sorry, didn't think that it could be more helpful with files on it
> I copied now my /boot to it
> Seems like 1,9 MB is too big for the mailing list, message returned
> So i just uploaded to rapidshare
>
> http://rapidshare.com/files/128833892/ext4.img.bz2.html
>
> But if you like i'll send it to you offlist
>
>> grub-fstest ext4.img ls /
>> grub-fstest ext4.img ls /boot
>> grub-fstest ext4.img hex /boot/grub.cfg
>
> just with ext4.img it didn't worked, it complained about not using an
> absolute path
>
> # grub2/grub-fstest /root/ext4.img ls /
> lost+found/ grub/ System.map-2.6.26-rc9 config-2.6.26-rc9 vmlinuz-2.6.26-rc9
> # grub2/grub-fstest /root/ext4.img ls /grub/
> _linux.mod amiga.mod ascii.pff biosdisk.mod bitmap.mod cdboot.img [...]
> vbeinfo.mod video.mod
> # grub2/grub-fstest /root/ext4.img hex /grub/grub.cfg
> 00000000  23 0a 23 20 44 4f 20 4e  4f 54 20 45 44 49 54 20  |#.# DO NOT EDIT
> |
> 00000010  54 48 49 53 20 46 49 4c  45 0a 23 0a 23 20 49 74  |THIS FILE.#.#
> It|
> 00000020  20 69 73 20 61 75 74 6f  6d 61 74 69 63 61 6c 6c  | is
> automaticall|
> [...]
> 00000470  44 20 2f 65 74 63 2f 67  72 75 62 2e 64 2f 33 30  |D
> /etc/grub.d/30|
> 00000480  5f 6f 73 2d 70 72 6f 62  65 72 20 23 23 23 0a     |_os-prober
> ###.|
> # grub2/grub-fstest /root/ext4.img hex /vmlinuz-2.6.26-rc9
> grub-fstest: error: read error at offset 0.
> # grub2/grub-fstest /root/ext4.img ls /vmlinuz-2.6.26-rc9
> vmlinuz-2.6.26-rc9

Hi,

This patch should fix the problem.

-- 
Bean

------=_Part_20559_26255364.1215790482968
Content-Type: text/x-diff; name=extent_2.diff
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fiiy6wul0
Content-Disposition: attachment; filename=extent_2.diff

ZGlmZiAtLWdpdCBhL2ZzL2V4dDIuYyBiL2ZzL2V4dDIuYwppbmRleCAyMmZkMjcyLi5kOGUxYjNl
IDEwMDY0NAotLS0gYS9mcy9leHQyLmMKKysrIGIvZnMvZXh0Mi5jCkBAIC04Niw2ICs4Niw4IEBA
CiAjZGVmaW5lIEVYVDNfSk9VUk5BTF9GTEFHX0RFTEVURUQJNAogI2RlZmluZSBFWFQzX0pPVVJO
QUxfRkxBR19MQVNUX1RBRwk4CiAKKyNkZWZpbmUgRVhUNF9FWFRFTlRTX0ZMQUcJCTB4ODAwMDAK
KwogLyogVGhlIGV4dDIgc3VwZXJibG9jay4gICovCiBzdHJ1Y3QgZ3J1Yl9leHQyX3NibG9jawog
ewpAQCAtMjI2LDYgKzIyOCwzMyBAQCBzdHJ1Y3QgZ3J1Yl9leHQzX2pvdXJuYWxfc2Jsb2NrCiAg
IGdydWJfdWludDMyX3Qgc3RhcnQ7CiB9OwogCisjZGVmaW5lIEVYVDRfRVhUX01BR0lDCQkweGYz
MGEKKworc3RydWN0IGdydWJfZXh0NF9leHRlbnRfaGVhZGVyCit7CisgIGdydWJfdWludDE2X3Qg
bWFnaWM7CisgIGdydWJfdWludDE2X3QgZW50cmllczsKKyAgZ3J1Yl91aW50MTZfdCBtYXg7Cisg
IGdydWJfdWludDE2X3QgZGVwdGg7CisgIGdydWJfdWludDMyX3QgZ2VuZXJhdGlvbjsKK307CisK
K3N0cnVjdCBncnViX2V4dDRfZXh0ZW50Cit7CisgIGdydWJfdWludDMyX3QgYmxvY2s7CisgIGdy
dWJfdWludDE2X3QgbGVuOworICBncnViX3VpbnQxNl90IHN0YXJ0X2hpOworICBncnViX3VpbnQz
Ml90IHN0YXJ0OworfTsKKworc3RydWN0IGdydWJfZXh0NF9leHRlbnRfaWR4Cit7CisgIGdydWJf
dWludDMyX3QgYmxvY2s7CisgIGdydWJfdWludDMyX3QgbGVhZjsKKyAgZ3J1Yl91aW50MTZfdCBs
ZWFmX2hpOworICBncnViX3VpbnQxNl90IHVudXNlZDsKK307CisKIHN0cnVjdCBncnViX2ZzaGVs
cF9ub2RlCiB7CiAgIHN0cnVjdCBncnViX2V4dDJfZGF0YSAqZGF0YTsKQEAgLTI2Miw2ICsyOTEs
NDUgQEAgZ3J1Yl9leHQyX2Jsb2NrZ3JvdXAgKHN0cnVjdCBncnViX2V4dDJfZGF0YSAqZGF0YSwg
aW50IGdyb3VwLAogCQkJIHNpemVvZiAoc3RydWN0IGdydWJfZXh0Ml9ibG9ja19ncm91cCksIChj
aGFyICopIGJsa2dycCk7CiB9CiAKK3N0YXRpYyBzdHJ1Y3QgZ3J1Yl9leHQ0X2V4dGVudF9oZWFk
ZXIgKgorZ3J1Yl9leHQ0X2ZpbmRfbGVhZiAoc3RydWN0IGdydWJfZXh0Ml9kYXRhICpkYXRhLCBj
aGFyICpidWYsCisgICAgICAgICAgICAgICAgICAgICBzdHJ1Y3QgZ3J1Yl9leHQ0X2V4dGVudF9o
ZWFkZXIgKmV4dF9ibG9jaywKKyAgICAgICAgICAgICAgICAgICAgIGdydWJfdWludDMyX3QgZmls
ZWJsb2NrKQoreworICBzdHJ1Y3QgZ3J1Yl9leHQ0X2V4dGVudF9pZHggKmluZGV4OworCisgIHdo
aWxlICgxKQorICAgIHsKKyAgICAgIGludCBpOworICAgICAgZ3J1Yl9kaXNrX2FkZHJfdCBibG9j
azsKKworICAgICAgaW5kZXggPSAoc3RydWN0IGdydWJfZXh0NF9leHRlbnRfaWR4ICopIChleHRf
YmxvY2sgKyAxKTsKKworICAgICAgaWYgKGdydWJfbGVfdG9fY3B1MTYoZXh0X2Jsb2NrLT5tYWdp
YykgIT0gRVhUNF9FWFRfTUFHSUMpCisgICAgICAgIHJldHVybiAwOworCisgICAgICBpZiAoZXh0
X2Jsb2NrLT5kZXB0aCA9PSAwKQorICAgICAgICByZXR1cm4gZXh0X2Jsb2NrOworCisgICAgICBm
b3IgKGkgPSAwOyBpIDwgZ3J1Yl9sZV90b19jcHUxNiAoZXh0X2Jsb2NrLT5lbnRyaWVzKTsgaSsr
KQorICAgICAgICB7CisgICAgICAgICAgaWYgKGZpbGVibG9jayA8IGdydWJfbGVfdG9fY3B1MzIo
aW5kZXhbaV0uYmxvY2spKQorICAgICAgICAgICAgYnJlYWs7CisgICAgICAgIH0KKworICAgICAg
aWYgKC0taSA8IDApCisgICAgICAgIHJldHVybiAwOworCisgICAgICBibG9jayA9IGdydWJfbGVf
dG9fY3B1MTYgKGluZGV4W2ldLmxlYWZfaGkpOworICAgICAgYmxvY2sgPSAoYmxvY2sgPDwgMzIp
ICsgZ3J1Yl9sZV90b19jcHUzMiAoaW5kZXhbaV0ubGVhZik7CisgICAgICBpZiAoZ3J1Yl9kaXNr
X3JlYWQgKGRhdGEtPmRpc2ssCisgICAgICAgICAgICAgICAgICAgICAgICAgIGJsb2NrIDw8IExP
RzJfRVhUMl9CTE9DS19TSVpFIChkYXRhKSwKKyAgICAgICAgICAgICAgICAgICAgICAgICAgMCwg
RVhUMl9CTE9DS19TSVpFKGRhdGEpLCBidWYpKQorICAgICAgICByZXR1cm4gMDsKKworICAgICAg
ZXh0X2Jsb2NrID0gKHN0cnVjdCBncnViX2V4dDRfZXh0ZW50X2hlYWRlciAqKSBidWY7CisgICAg
fQorfQogCiBzdGF0aWMgZ3J1Yl9kaXNrX2FkZHJfdAogZ3J1Yl9leHQyX3JlYWRfYmxvY2sgKGdy
dWJfZnNoZWxwX25vZGVfdCBub2RlLCBncnViX2Rpc2tfYWRkcl90IGZpbGVibG9jaykKQEAgLTI3
Miw2ICszNDAsNTAgQEAgZ3J1Yl9leHQyX3JlYWRfYmxvY2sgKGdydWJfZnNoZWxwX25vZGVfdCBu
b2RlLCBncnViX2Rpc2tfYWRkcl90IGZpbGVibG9jaykKICAgdW5zaWduZWQgaW50IGJsa3N6ID0g
RVhUMl9CTE9DS19TSVpFIChkYXRhKTsKICAgaW50IGxvZzJfYmxrc3ogPSBMT0cyX0VYVDJfQkxP
Q0tfU0laRSAoZGF0YSk7CiAgIAorICBpZiAoaW5vZGUtPmZsYWdzICYgRVhUNF9FWFRFTlRTX0ZM
QUcpCisgICAgeworICAgICAgY2hhciBidWZbRVhUMl9CTE9DS19TSVpFKGRhdGEpXTsKKyAgICAg
IHN0cnVjdCBncnViX2V4dDRfZXh0ZW50X2hlYWRlciAqbGVhZjsKKyAgICAgIHN0cnVjdCBncnVi
X2V4dDRfZXh0ZW50ICpleHQ7CisgICAgICBpbnQgaTsKKworICAgICAgbGVhZiA9IGdydWJfZXh0
NF9maW5kX2xlYWYgKGRhdGEsIGJ1ZiwKKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAoc3RydWN0IGdydWJfZXh0NF9leHRlbnRfaGVhZGVyICopIGlub2RlLT5ibG9ja3MuZGlyX2Js
b2NrcywKKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBmaWxlYmxvY2spOworICAg
ICAgaWYgKCEgbGVhZikKKyAgICAgICAgeworICAgICAgICAgIGdydWJfZXJyb3IgKEdSVUJfRVJS
X0JBRF9GUywgImludmFsaWQgZXh0ZW50Iik7CisgICAgICAgICAgcmV0dXJuIC0xOworICAgICAg
ICB9CisKKyAgICAgIGV4dCA9IChzdHJ1Y3QgZ3J1Yl9leHQ0X2V4dGVudCAqKSAobGVhZiArIDEp
OworICAgICAgZm9yIChpID0gMDsgaSA8IGdydWJfbGVfdG9fY3B1MTYgKGxlYWYtPmVudHJpZXMp
OyBpKyspCisgICAgICAgIHsKKyAgICAgICAgICBpZiAoZmlsZWJsb2NrIDwgZ3J1Yl9sZV90b19j
cHUzMiAoZXh0W2ldLmJsb2NrKSkKKyAgICAgICAgICAgIGJyZWFrOworICAgICAgICB9CisKKyAg
ICAgIGlmICgtLWkgPj0gMCkKKyAgICAgICAgeworICAgICAgICAgIGZpbGVibG9jayAtPSBncnVi
X2xlX3RvX2NwdTMyIChleHRbaV0uYmxvY2spOworICAgICAgICAgIGlmIChmaWxlYmxvY2sgPj0g
Z3J1Yl9sZV90b19jcHUxNiAoZXh0W2ldLmxlbikpCisgICAgICAgICAgICByZXR1cm4gMDsKKyAg
ICAgICAgICBlbHNlCisgICAgICAgICAgICB7CisgICAgICAgICAgICAgIGdydWJfZGlza19hZGRy
X3Qgc3RhcnQ7CisKKyAgICAgICAgICAgICAgc3RhcnQgPSBncnViX2xlX3RvX2NwdTE2IChleHRb
aV0uc3RhcnRfaGkpOworICAgICAgICAgICAgICBzdGFydCA9IChzdGFydCA8PCAzMikgKyBncnVi
X2xlX3RvX2NwdTMyIChleHRbaV0uc3RhcnQpOworCisgICAgICAgICAgICAgIHJldHVybiBmaWxl
YmxvY2sgKyBzdGFydDsKKyAgICAgICAgICAgIH0KKyAgICAgICAgfQorICAgICAgZWxzZQorICAg
ICAgICB7CisgICAgICAgICAgZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFEX0ZTLCAic29tZXRoaW5n
IHdyb25nIHdpdGggZXh0ZW50Iik7CisgICAgICAgICAgcmV0dXJuIC0xOworICAgICAgICB9Cisg
ICAgfQogICAvKiBEaXJlY3QgYmxvY2tzLiAgKi8KICAgaWYgKGZpbGVibG9jayA8IElORElSRUNU
X0JMT0NLUykKICAgICBibGtuciA9IGdydWJfbGVfdG9fY3B1MzIgKGlub2RlLT5ibG9ja3MuZGly
X2Jsb2Nrc1tmaWxlYmxvY2tdKTsK
------=_Part_20559_26255364.1215790482968--


