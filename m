Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KLxU0-0004ZI-MJ
	for mharc-grub-devel@gnu.org; Thu, 24 Jul 2008 05:51:36 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KLxTy-0004XY-6Z
	for grub-devel@gnu.org; Thu, 24 Jul 2008 05:51:34 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KLxTt-0004Uq-RA
	for grub-devel@gnu.org; Thu, 24 Jul 2008 05:51:33 -0400
Received: from [199.232.76.173] (port=46299 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KLxTt-0004Um-NF
	for grub-devel@gnu.org; Thu, 24 Jul 2008 05:51:29 -0400
Received: from ti-out-0910.google.com ([209.85.142.186]:17719)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KLxTt-0005lo-Cb
	for grub-devel@gnu.org; Thu, 24 Jul 2008 05:51:30 -0400
Received: by ti-out-0910.google.com with SMTP id u5so1264341tia.10
	for <grub-devel@gnu.org>; Thu, 24 Jul 2008 02:51:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type:references;
	bh=D9wkax6HybwEIMEbNtIRdMTACmSv/30G6g2PWMZqriA=;
	b=NFOPURFVZNc9wVn0As7CJKu8i7xHB/F1mt4lKeRiZ0iffESYRwMD8Pr83INe4BTXLs
	JxO1FFvmpJKFoq4gz+tELjWu6FXN6zz+b5ZgLq7IwlUo6GEqxk5Mf5YlHJ+ZkIRkH3K0
	A28FTk6ihe0aJUGNHeCG/6Q9DzKXqhRZj7sp4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:references;
	b=TreStIGQqdzKFdTGj8TbriE7Ux5BDyZizbHTk2ToBLwn+aY0PjC/tiuWH26dUZM9Od
	DvMRw1zud0cTjuhNTcDJ0fhfL0yt690VUl89f4w9CEocfWxXKWQpSX/JnLJQ6OGJBpIx
	VZviHg6IMusZNEAhyCjuixaTrFYokKCwj7yVE=
Received: by 10.110.57.6 with SMTP id f6mr51251tia.38.1216893083733;
	Thu, 24 Jul 2008 02:51:23 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Thu, 24 Jul 2008 02:51:23 -0700 (PDT)
Message-ID: <ca0f59980807240251m7c05e9ddtb03ca3defc8021d8@mail.gmail.com>
Date: Thu, 24 Jul 2008 17:51:23 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080723075603.4e28906c@gibibit.com>
MIME-Version: 1.0
Content-Type: multipart/mixed; 
	boundary="----=_Part_66193_22303818.1216893083753"
References: <20080722084347.53863920@gibibit.com> <1216752511.5029.4.camel@dv>
	<20080722120632.7aa611ce@gibibit.com>
	<ca0f59980807221905j5b7d9e2blec3b0bc473420667@mail.gmail.com>
	<20080723073332.66008014@gibibit.com>
	<20080723075603.4e28906c@gibibit.com>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] File readahead buffering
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
X-List-Received-Date: Thu, 24 Jul 2008 09:51:34 -0000

------=_Part_66193_22303818.1216893083753
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

On Wed, Jul 23, 2008 at 10:56 PM, Colin D Bennett <colin@gibibit.com> wrote:
> On Wed, 23 Jul 2008 07:33:32 -0700
> Colin D Bennett <colin@gibibit.com> wrote:
>
>> On Wed, 23 Jul 2008 10:05:36 +0800
>> Bean <bean123ch@gmail.com> wrote:
>>
>> > On Wed, Jul 23, 2008 at 3:06 AM, Colin D Bennett <colin@gibibit.com>
>> > wrote:
>> > > On Tue, 22 Jul 2008 14:48:31 -0400
>> > > Pavel Roskin <proski@gnu.org> wrote:
>> > >
>> > >> On Tue, 2008-07-22 at 08:43 -0700, Colin D Bennett wrote:
>> > >> > This patch speeds up loading a TGA image on my test system from
>> > >> > 29 seconds to approximately 1 second.
>> > >> >
>> > >> > I noticed that on my 1 GHz test system running from an IDE
>> > >> > CompactFlash drive, loading a certain TGA image in GRUB takes
>> > >> > about 29 seconds.
>> > >>
>> > >> I'm sorry for straying from your point, but maybe we should drop
>> > >> TGA support.  It was the first image format for GRUB to support,
>> > >> but now PNG is supported, and it should be better in all aspects.
>> > >
>> > > I agree that TGA is not, in general, a great choice for an image
>> > > format (unless it is faster to load a large background image -- a
>> > > 1024x768 RGB PNG file may take more time to decompress than a TGA
>> > > image would take to load -- although perhaps an uncompressed PNG
>> > > file would be comparable in speed to load).  However, I have not
>> > > been able to load any PNG images that I have tried to use.
>> > > Something about the chunk type not being supported.
>> > >
>> >
>> > Hi,
>> >
>> > Please upload the png file that cause problem.
>> >
>> > Also note that png use DEFLATE compression. I write a decoder in
>> > png, which may be a little slow. Perhaps I can import the decoder
>> > from zlib, if copyright allows.
>>
>> Ok, after some more testing, I have found that if I create PNG images
>> with ImageMagick or The GIMP, they work.  However, I have an image
>> that I was trying to use as a GRUB background which is from a MythTV
>> theme called Titivillus.  The PNG file from the MythTV theme doesn't
>> load in GRUB.  I get the message "error: png: block type fixed not
>> supported".
>
> Oops!  After more testing, I have found PNG images that I saved in The
> GIMP which also refuse to load due to the "block type fixed not
> supported" error.  One ZIP file [1] contains images that all fail to
> load in GRUB with that error, and the other [2] contains similar images
> that load just fine.
>
> [1] gibibit.com/upload/grub-png-bad.zip
> [2] gibibit.com/upload/grub-png-good.zip

Hi,

This patch should fix the problem.

-- 
Bean

------=_Part_66193_22303818.1216893083753
Content-Type: text/x-diff; name=png.diff
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fj16n81f1
Content-Disposition: attachment; filename=png.diff

ZGlmZiAtLWdpdCBhL3ZpZGVvL3JlYWRlcnMvcG5nLmMgYi92aWRlby9yZWFkZXJzL3BuZy5jCmlu
ZGV4IDYwOGZhNWUuLjlkYWM0YjYgMTAwNjQ0Ci0tLSBhL3ZpZGVvL3JlYWRlcnMvcG5nLmMKKysr
IGIvdmlkZW8vcmVhZGVycy9wbmcuYwpAQCAtNjgsNyArNjgsNyBAQAogI2RlZmluZSBERUZMQVRF
X0hDTEVOX0JBU0UJNAogI2RlZmluZSBERUZMQVRFX0hDTEVOX01BWAkxOQogI2RlZmluZSBERUZM
QVRFX0hMSVRfQkFTRQkyNTcKLSNkZWZpbmUgREVGTEFURV9ITElUX01BWAkyODYKKyNkZWZpbmUg
REVGTEFURV9ITElUX01BWAkyODgKICNkZWZpbmUgREVGTEFURV9IRElTVF9CQVNFCTEKICNkZWZp
bmUgREVGTEFURV9IRElTVF9NQVgJMzAKIApAQCAtMzkxLDYgKzM5MSw0MSBAQCBncnViX3BuZ19n
ZXRfaHVmZl9jb2RlIChzdHJ1Y3QgZ3J1Yl9wbmdfZGF0YSAqZGF0YSwgc3RydWN0IGh1ZmZfdGFi
bGUgKmh0KQogfQogCiBzdGF0aWMgZ3J1Yl9lcnJfdAorZ3J1Yl9wbmdfaW5pdF9maXhlZF9ibG9j
ayAoc3RydWN0IGdydWJfcG5nX2RhdGEgKmRhdGEpCit7CisgIGludCBpOworCisgIGdydWJfcG5n
X2luaXRfaHVmZl90YWJsZSAoJmRhdGEtPmNvZGVfdGFibGUsIERFRkxBVEVfSFVGRl9MRU4sCisJ
CQkgICAgZGF0YS0+Y29kZV92YWx1ZXMsIGRhdGEtPmNvZGVfbWF4dmFsLAorCQkJICAgIGRhdGEt
PmNvZGVfb2Zmc2V0KTsKKworICBmb3IgKGkgPSAwOyBpIDwgMTQ0OyBpKyspCisgICAgZ3J1Yl9w
bmdfaW5zZXJ0X2h1ZmZfaXRlbSAoJmRhdGEtPmNvZGVfdGFibGUsIGksIDgpOworCisgIGZvciAo
OyBpIDwgMjU2OyBpKyspCisgICAgZ3J1Yl9wbmdfaW5zZXJ0X2h1ZmZfaXRlbSAoJmRhdGEtPmNv
ZGVfdGFibGUsIGksIDkpOworCisgIGZvciAoOyBpIDwgMjgwOyBpKyspCisgICAgZ3J1Yl9wbmdf
aW5zZXJ0X2h1ZmZfaXRlbSAoJmRhdGEtPmNvZGVfdGFibGUsIGksIDcpOworCisgIGZvciAoOyBp
IDwgREVGTEFURV9ITElUX01BWDsgaSsrKQorICAgIGdydWJfcG5nX2luc2VydF9odWZmX2l0ZW0g
KCZkYXRhLT5jb2RlX3RhYmxlLCBpLCA4KTsKKworICBncnViX3BuZ19idWlsZF9odWZmX3RhYmxl
ICgmZGF0YS0+Y29kZV90YWJsZSk7CisKKyAgZ3J1Yl9wbmdfaW5pdF9odWZmX3RhYmxlICgmZGF0
YS0+ZGlzdF90YWJsZSwgREVGTEFURV9IVUZGX0xFTiwKKwkJCSAgICBkYXRhLT5kaXN0X3ZhbHVl
cywgZGF0YS0+ZGlzdF9tYXh2YWwsCisJCQkgICAgZGF0YS0+ZGlzdF9vZmZzZXQpOworCisgIGZv
ciAoaSA9IDA7IGkgPCBERUZMQVRFX0hESVNUX01BWDsgaSsrKQorICAgIGdydWJfcG5nX2luc2Vy
dF9odWZmX2l0ZW0gKCZkYXRhLT5kaXN0X3RhYmxlLCBpLCA1KTsKKworICBncnViX3BuZ19idWls
ZF9odWZmX3RhYmxlICgmZGF0YS0+ZGlzdF90YWJsZSk7CisKKyAgcmV0dXJuIGdydWJfZXJybm87
Cit9CisKK3N0YXRpYyBncnViX2Vycl90CiBncnViX3BuZ19pbml0X2R5bmFtaWNfYmxvY2sgKHN0
cnVjdCBncnViX3BuZ19kYXRhICpkYXRhKQogewogICBpbnQgbmwsIG5kLCBuYiwgaSwgcHJldjsK
QEAgLTY5OSw4ICs3MzQsOSBAQCBncnViX3BuZ19kZWNvZGVfaW1hZ2VfZGF0YSAoc3RydWN0IGdy
dWJfcG5nX2RhdGEgKmRhdGEpCiAJICB9CiAKIAljYXNlIElORkxBVEVfRklYRUQ6Ci0JICByZXR1
cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFEX0ZJTEVfVFlQRSwKLQkJCSAgICAgInBuZzogYmxv
Y2sgdHlwZSBmaXhlZCBub3Qgc3VwcG9ydGVkIik7CisgICAgICAgICAgZ3J1Yl9wbmdfaW5pdF9m
aXhlZF9ibG9jayAoZGF0YSk7CisJICBncnViX3BuZ19yZWFkX2R5bmFtaWNfYmxvY2sgKGRhdGEp
OworCSAgYnJlYWs7CiAKIAljYXNlIElORkxBVEVfRFlOQU1JQzoKIAkgIGdydWJfcG5nX2luaXRf
ZHluYW1pY19ibG9jayAoZGF0YSk7Cg==
------=_Part_66193_22303818.1216893083753--


