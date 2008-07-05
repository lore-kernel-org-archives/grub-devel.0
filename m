Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KFBWO-0002ux-8j
	for mharc-grub-devel@gnu.org; Sat, 05 Jul 2008 13:26:04 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KFBWN-0002uD-8T
	for grub-devel@gnu.org; Sat, 05 Jul 2008 13:26:03 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KFBWL-0002sO-Ps
	for grub-devel@gnu.org; Sat, 05 Jul 2008 13:26:02 -0400
Received: from [199.232.76.173] (port=47687 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KFBWL-0002s8-CZ
	for grub-devel@gnu.org; Sat, 05 Jul 2008 13:26:01 -0400
Received: from ti-out-0910.google.com ([209.85.142.184]:38604)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KFBWK-0001pi-Qg
	for grub-devel@gnu.org; Sat, 05 Jul 2008 13:26:01 -0400
Received: by ti-out-0910.google.com with SMTP id u5so204208tia.10
	for <grub-devel@gnu.org>; Sat, 05 Jul 2008 10:25:58 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type:references;
	bh=MCw4yS17gfffAv3IcTS+vwDGh71XfZBuysXQGfVC9Jo=;
	b=tITH5tgMPJyyCylfH9EBz5mZ1ms5Dmj+iq3Pbe0qoreGScLNR9TUxpboa7avMdUA/D
	OKrIDfR/rwQ3GJOzRBMuv8w8SroUV0IxFdGi7imMZeDgMSv9aHxo2+R4tZWYqehIR3Tc
	ao7uiuFW63QJL12DoMdEV7q3LXwqsqN1L8ihw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:references;
	b=XooQ5NPNh/QTyiq+bQVzhiPHfV4GwKAoAylMG6rMmMPWvo6SAPl++cWgHx1AYKCuMd
	eQr+ExaXStDBrxknNVn61dfQEboAn4hyJ4f6eHNSjLCDGUDtPBT/biWgCazwCJ6FQEzF
	0tpb2kZBSx074INk0CeJ94S7BByJEplRjUukM=
Received: by 10.110.14.12 with SMTP id 12mr1100114tin.31.1215278758790;
	Sat, 05 Jul 2008 10:25:58 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Sat, 5 Jul 2008 10:25:58 -0700 (PDT)
Message-ID: <ca0f59980807051025w17343007xfd927ed27219a1fa@mail.gmail.com>
Date: Sun, 6 Jul 2008 01:25:58 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <87prpsfvc0.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: multipart/mixed; 
	boundary="----=_Part_4393_4314221.1215278758792"
References: <ca0f59980807041059u7fc01857tc225ab1bbd0df5e1@mail.gmail.com>
	<87prpsfvc0.fsf@xs4all.nl>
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
X-List-Received-Date: Sat, 05 Jul 2008 17:26:03 -0000

------=_Part_4393_4314221.1215278758792
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

On Sat, Jul 5, 2008 at 7:01 PM, Marco Gerards <mgerards@xs4all.nl> wrote:
>> +      grub_printf ("HH\n");
>
> Whoops? ;-)
>
>> +      return grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET,
>> +                         "ext2fs doesn't support extents");
>
> Why the error?  I thought you have added extent support?  Doesn't this
> mean the extent has another error of some kind?

Hi,

Oh, I forget to cleanup the code, here is the new patch.

2008-07-06  Bean  <bean123ch@gmail.com>

	* fs/ext2.c (EXT4_EXTENTS_FLAG): New macro.
	(grub_ext4_extent_header): New structure.
	(grub_ext4_extent): Likewise.
	(grub_ext4_extent_idx): Likewise.
	(grub_ext4_find_leaf): New function.
	(grub_ext2_read_block): Handle extents.

-- 
Bean

------=_Part_4393_4314221.1215278758792
Content-Type: text/x-diff; name=extent.diff
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fiahjdg10
Content-Disposition: attachment; filename=extent.diff

ZGlmZiAtLWdpdCBhL2ZzL2V4dDIuYyBiL2ZzL2V4dDIuYwppbmRleCAyMmZkMjcyLi44MGU2NTc2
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
NDYgQEAgZ3J1Yl9leHQyX2Jsb2NrZ3JvdXAgKHN0cnVjdCBncnViX2V4dDJfZGF0YSAqZGF0YSwg
aW50IGdyb3VwLAogCQkJIHNpemVvZiAoc3RydWN0IGdydWJfZXh0Ml9ibG9ja19ncm91cCksIChj
aGFyICopIGJsa2dycCk7CiB9CiAKK3N0YXRpYyBzdHJ1Y3QgZ3J1Yl9leHQ0X2V4dGVudF9oZWFk
ZXIgKgorZ3J1Yl9leHQ0X2ZpbmRfbGVhZiAoc3RydWN0IGdydWJfZXh0Ml9kYXRhICpkYXRhLAor
ICAgICAgICAgICAgICAgICAgICAgc3RydWN0IGdydWJfZXh0NF9leHRlbnRfaGVhZGVyICpleHRf
YmxvY2ssCisgICAgICAgICAgICAgICAgICAgICBncnViX3VpbnQzMl90IGZpbGVibG9jaykKK3sK
KyAgY2hhciBidWZbRVhUMl9CTE9DS19TSVpFKGRhdGEpXTsKKyAgc3RydWN0IGdydWJfZXh0NF9l
eHRlbnRfaWR4ICppbmRleDsKKworICB3aGlsZSAoMSkKKyAgICB7CisgICAgICBpbnQgaTsKKyAg
ICAgIGdydWJfZGlza19hZGRyX3QgYmxvY2s7CisKKyAgICAgIGluZGV4ID0gKHN0cnVjdCBncnVi
X2V4dDRfZXh0ZW50X2lkeCAqKSAoZXh0X2Jsb2NrICsgMSk7CisKKyAgICAgIGlmIChncnViX2xl
X3RvX2NwdTE2KGV4dF9ibG9jay0+bWFnaWMpICE9IEVYVDRfRVhUX01BR0lDKQorICAgICAgICBy
ZXR1cm4gMDsKKworICAgICAgaWYgKGV4dF9ibG9jay0+ZGVwdGggPT0gMCkKKyAgICAgICAgcmV0
dXJuIGV4dF9ibG9jazsKKworICAgICAgZm9yIChpID0gMDsgaSA8IGdydWJfbGVfdG9fY3B1MTYg
KGV4dF9ibG9jay0+ZW50cmllcyk7IGkrKykKKyAgICAgICAgeworICAgICAgICAgIGlmIChmaWxl
YmxvY2sgPCBncnViX2xlX3RvX2NwdTMyKGluZGV4W2ldLmJsb2NrKSkKKyAgICAgICAgICAgIGJy
ZWFrOworICAgICAgICB9CisKKyAgICAgIGlmIChpID09IDApCisgICAgICAgIHJldHVybiAwOwor
CisgICAgICBibG9jayA9IGdydWJfbGVfdG9fY3B1MTYgKGluZGV4W2ldLmxlYWZfaGkpOworICAg
ICAgYmxvY2sgPSAoYmxvY2sgPDwgMzIpICsgZ3J1Yl9sZV90b19jcHUzMiAoaW5kZXhbaV0ubGVh
Zik7CisgICAgICBpZiAoZ3J1Yl9kaXNrX3JlYWQgKGRhdGEtPmRpc2ssCisgICAgICAgICAgICAg
ICAgICAgICAgICAgIGJsb2NrIDw8IExPRzJfRVhUMl9CTE9DS19TSVpFIChkYXRhKSwKKyAgICAg
ICAgICAgICAgICAgICAgICAgICAgMCwgc2l6ZW9mIChidWYpLCBidWYpKQorICAgICAgICByZXR1
cm4gMDsKKworICAgICAgZXh0X2Jsb2NrID0gKHN0cnVjdCBncnViX2V4dDRfZXh0ZW50X2hlYWRl
ciAqKSBidWY7CisgICAgfQorfQogCiBzdGF0aWMgZ3J1Yl9kaXNrX2FkZHJfdAogZ3J1Yl9leHQy
X3JlYWRfYmxvY2sgKGdydWJfZnNoZWxwX25vZGVfdCBub2RlLCBncnViX2Rpc2tfYWRkcl90IGZp
bGVibG9jaykKQEAgLTI3Miw2ICszNDEsMzggQEAgZ3J1Yl9leHQyX3JlYWRfYmxvY2sgKGdydWJf
ZnNoZWxwX25vZGVfdCBub2RlLCBncnViX2Rpc2tfYWRkcl90IGZpbGVibG9jaykKICAgdW5zaWdu
ZWQgaW50IGJsa3N6ID0gRVhUMl9CTE9DS19TSVpFIChkYXRhKTsKICAgaW50IGxvZzJfYmxrc3og
PSBMT0cyX0VYVDJfQkxPQ0tfU0laRSAoZGF0YSk7CiAgIAorICBpZiAoaW5vZGUtPmZsYWdzICYg
RVhUNF9FWFRFTlRTX0ZMQUcpCisgICAgeworICAgICAgc3RydWN0IGdydWJfZXh0NF9leHRlbnRf
aGVhZGVyICpsZWFmOworICAgICAgc3RydWN0IGdydWJfZXh0NF9leHRlbnQgKmV4dDsKKyAgICAg
IGludCBpOworCisgICAgICBsZWFmID0gZ3J1Yl9leHQ0X2ZpbmRfbGVhZiAoZGF0YSwKKyAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAoc3RydWN0IGdydWJfZXh0NF9leHRlbnRfaGVh
ZGVyICopIGlub2RlLT5ibG9ja3MuZGlyX2Jsb2NrcywKKyAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICBmaWxlYmxvY2spOworICAgICAgaWYgKCEgbGVhZikKKyAgICAgICAgeworICAg
ICAgICAgIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9GUywgImludmFsaWQgZXh0ZW50Iik7Cisg
ICAgICAgICAgcmV0dXJuIC0xOworICAgICAgICB9CisKKyAgICAgIGV4dCA9IChzdHJ1Y3QgZ3J1
Yl9leHQ0X2V4dGVudCAqKSAobGVhZiArIDEpOworICAgICAgZm9yIChpID0gMDsgaSA8IGdydWJf
bGVfdG9fY3B1MTYgKGxlYWYtPmVudHJpZXMpOyBpKyspCisgICAgICAgIGlmICgoZmlsZWJsb2Nr
ID49IGdydWJfbGVfdG9fY3B1MzIgKGV4dFtpXS5ibG9jaykpICYmCisgICAgICAgICAgICAoZmls
ZWJsb2NrIDwgZ3J1Yl9sZV90b19jcHUzMiAoZXh0W2ldLmJsb2NrKSArCisgICAgICAgICAgICAg
Z3J1Yl9sZV90b19jcHUxNiAoZXh0W2ldLmxlbikpICYmCisgICAgICAgICAgICAoKGdydWJfbGVf
dG9fY3B1MTYgKGV4dFtpXS5sZW4pID4+IDE1KSA9PSAwKSkKKyAgICAgICAgICB7CisgICAgICAg
ICAgICBncnViX2Rpc2tfYWRkcl90IHN0YXJ0OworCisgICAgICAgICAgICBzdGFydCA9IGdydWJf
bGVfdG9fY3B1MTYgKGV4dFtpXS5zdGFydF9oaSk7CisgICAgICAgICAgICBzdGFydCA9IChzdGFy
dCA8PCAzMikgKyBncnViX2xlX3RvX2NwdTMyIChleHRbaV0uc3RhcnQpOworICAgICAgICAgICAg
cmV0dXJuIGZpbGVibG9jayAtIGdydWJfbGVfdG9fY3B1MzIgKGV4dFtpXS5ibG9jaykgKyBzdGFy
dDsKKyAgICAgICAgICB9CisKKyAgICAgIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9GUywgInNv
bWV0aGluZyB3cm9uZyB3aXRoIGV4dGVudCIpOworICAgICAgcmV0dXJuIC0xOworICAgIH0KICAg
LyogRGlyZWN0IGJsb2Nrcy4gICovCiAgIGlmIChmaWxlYmxvY2sgPCBJTkRJUkVDVF9CTE9DS1Mp
CiAgICAgYmxrbnIgPSBncnViX2xlX3RvX2NwdTMyIChpbm9kZS0+YmxvY2tzLmRpcl9ibG9ja3Nb
ZmlsZWJsb2NrXSk7Cg==
------=_Part_4393_4314221.1215278758792--


