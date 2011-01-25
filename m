Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PhgEU-0004tx-PQ
	for mharc-grub-devel@gnu.org; Tue, 25 Jan 2011 05:34:42 -0500
Received: from [140.186.70.92] (port=57081 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PhgER-0004ri-GV
	for grub-devel@gnu.org; Tue, 25 Jan 2011 05:34:41 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <l.gnanasekar@gmail.com>) id 1PhgEQ-000389-5g
	for grub-devel@gnu.org; Tue, 25 Jan 2011 05:34:39 -0500
Received: from mail-iy0-f169.google.com ([209.85.210.169]:54097)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <l.gnanasekar@gmail.com>) id 1PhgEP-000385-St
	for grub-devel@gnu.org; Tue, 25 Jan 2011 05:34:38 -0500
Received: by iyj17 with SMTP id 17so6010640iyj.0
	for <grub-devel@gnu.org>; Tue, 25 Jan 2011 02:34:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:content-type;
	bh=vwGhz+q6v0R7X5Td5E6dfB69XSuPtvir2g540AtKNUE=;
	b=pbuY9sBDme+OesEB1iD4gcOJmfqApXQ5+rMKvcSDT4ByBjrzThu/OQ1qD9jHpYSw1T
	vd7GZu3WsmzdE8yJaqYqgsPLXXKuN6PoyGO0MXat42ljNWYLtkObGa0EimPc9rSAM/SB
	l6/RGRTWHW3E4bHRcceJ4lOvevJkd5mS8J/GQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type;
	b=svu+FsoHiYn6G0YINiRLLofU6w/SM7onkVJAsgLSZ93VD9DqA/YTeAuYImCXpLQRdL
	8uj/M3uo0oqwPyDBF19ezDo0KahSk++ShVdIZiR77e+VrpTf0wEst4VVP6JnGpboCaW4
	thRrLMZ+smjh9VbI/ErbfEIMwQ0vdmJRX3/nU=
Received: by 10.42.171.70 with SMTP id i6mr6353907icz.322.1295951677208; Tue,
	25 Jan 2011 02:34:37 -0800 (PST)
MIME-Version: 1.0
Received: by 10.42.180.135 with HTTP; Tue, 25 Jan 2011 02:34:17 -0800 (PST)
In-Reply-To: <4D3E766D.9050307@gmail.com>
References: <AANLkTinL5ytCsD-a112pXuXSq6DS3O5zFn9Lof2j+jaW@mail.gmail.com>
	<4D3D9345.7000204@gmail.com>
	<AANLkTi=QLe3LTZD+aWb7ZscscknmwTsCYF93Z1xOKO2D@mail.gmail.com>
	<4D3E766D.9050307@gmail.com>
From: Gnanasekar Loganathan <l.gnanasekar@gmail.com>
Date: Tue, 25 Jan 2011 16:04:17 +0530
Message-ID: <AANLkTin+OJcpaPMz68HTB6r=RNRC0DhSvmUnF8UPj=VD@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=90e6ba6139d45db8b7049aa943f4
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Regarding writing into raw file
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
X-List-Received-Date: Tue, 25 Jan 2011 10:34:41 -0000

--90e6ba6139d45db8b7049aa943f4
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hi,

Attached my c file, kindly review and let me know if any mistakes that
i did in this file.

Thanks,
Gnana

2011/1/25 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>:
> On 01/25/2011 07:02 AM, Gnanasekar Loganathan wrote:
>> Hi Vladimir,
>>
>> I'm using the grub_disk_write function to write the data.
>>
> This should work (as long as used right, of course).
>> My goal is to erase all the data in that particular partition.
>>
>>
> GRUB isn't the right place to write so much data. I recommend having a
> small kernel with ramdisk.
>> Booted os will do read and write operation on that partition.
>>
>> -Gnana
>>
>> 2011/1/24 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>=
:
>>
>>> On 01/24/2011 03:49 PM, Gnanasekar Loganathan wrote:
>>>
>>>> Hi All,
>>>>
>>>> I try to opening a file called "(hd0,2,a)+10" from GRUB.
>>>>
>>>>
>>> This is old syntax. New one is (hd0,netbsd1)
>>>
>>>> For me open got success and able read some of the data.
>>>> But i'm not able to write some data into the file, getting "out of
>>>> partition" error.
>>>>
>>>>
>>> GRUB has no file writing functions whatsoever, only disk writing
>>> (grub_disk_write)
>>> You can look into save_env in grub-core/commands/loadenv.c for referenc=
e
>>> on the limited file overwrite possibilities.
>>> I would be able to help better if I knew what your end goal is.
>>>
>>>> Kindly help me, how to open, read and write into a raw file from the G=
RUB.
>>>>
>>>> FYI: Partition type is NetBSD one.
>>>>
>>>> If you need any info, kindly revert back.
>>>>
>>>> Thanks,
>>>> Gnana
>>>>
>>>> _______________________________________________
>>>> Grub-devel mailing list
>>>> Grub-devel@gnu.org
>>>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>>>
>>>>
>>>>
>>>
>>> --
>>> Regards
>>> Vladimir '=CF=86-coder/phcoder' Serbinenko
>>>
>>>
>>>
>>> _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>>
>>>
>>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
>>
>
>
> --
> Regards
> Vladimir '=CF=86-coder/phcoder' Serbinenko
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>

--90e6ba6139d45db8b7049aa943f4
Content-Type: text/x-csrc; charset=US-ASCII; name="dev_reset.c"
Content-Disposition: attachment; filename="dev_reset.c"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_gjcnzpjs1

Y2hhciByQnVmWzIwOCAqIDUxMl0gPSB7MH07DQpzdGF0aWMgaW50IGRldl9yZXNldCh2b2lkKSB7
DQogICAgY2hhciAqZGV2X2ZpbGUgPSAiKGhkMCwyLGEpKzIwNDgiOw0KICAgIGdydWJfZmlsZV90
IGZpbGU7DQogICAgZ3J1Yl9kaXNrX3QgZGlzazsNCiAgICBncnViX2Rpc2tfYWRkcl90IHBhcnRf
c3RhcnQgPSAwOw0KICAgIGdydWJfZGlza19hZGRyX3QgYnRfc2VjdG9yID0gMDsNCg0KICAgIHVu
c2lnbmVkIGJ0X29mZnNldCA9IDA7DQogICAgdW5zaWduZWQgYnRfbGVuZ3RoID0gMDsNCg0KICAg
IGF1dG8gdm9pZCBORVNURURfRlVOQ19BVFRSIHJlYWRfaG9vayAoZ3J1Yl9kaXNrX2FkZHJfdCBz
ZWN0b3IsDQogICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICB1bnNpZ25l
ZCBvZmZzZXQsDQogICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICB1bnNp
Z25lZCBsZW5ndGgpOw0KDQogICAgdm9pZCBORVNURURfRlVOQ19BVFRSIHJlYWRfaG9vayAoZ3J1
Yl9kaXNrX2FkZHJfdCBzZWN0b3IsDQogICAgICAgICAgICAgICAgICAgIHVuc2lnbmVkIG9mZnNl
dCwgdW5zaWduZWQgbGVuZ3RoKSB7DQogICAgICAgIGlmKCBidF9zZWN0b3IgPT0gMCApIHsNCiAg
ICAgICAgYnRfc2VjdG9yID0gc2VjdG9yOw0KICAgICAgICBidF9vZmZzZXQgPSBvZmZzZXQ7DQog
ICAgICAgIGJ0X2xlbmd0aCA9IGxlbmd0aDsNCiAgICAgICAgZ3J1Yl9wcmludGYoImJ0X3NlY3Rv
ciA9ICVsbHVcbmJ0X29mZnNldCA9ICV1XG5idF9sZW5ndGggPSAldVxuIiwNCiAgICAgICAgICAg
IGJ0X3NlY3RvciwgYnRfb2Zmc2V0LCBidF9sZW5ndGgpOw0KICAgICAgICB9IGVsc2Ugew0KICAg
ICAgICAgICAgZ3J1Yl9kcHJpbnRmKCJic2QiLCAiJXM6JXM6JWQgU3RpbGwgbW9yZS4uLiFcbiIs
DQogICAgICAgICAgICAgICAgX19GSUxFX18sIF9fRlVOQ1RJT05fXywgX19MSU5FX18pOw0KICAg
ICAgICB9DQogICAgfQ0KDQogICAgZmlsZSA9IGdydWJfZmlsZV9vcGVuKGRldl9maWxlKTsNCiAg
ICBpZiggIWZpbGUgKSB7DQogICAgICAgICBncnViX3ByaW50ZigiRXJyb3I6IFVuYWJsZSB0byBv
cGVuICclcycgLlxuIiwgZGV2X2ZpbGUpOw0KICAgICAgICAgcmV0dXJuIGdydWJfZXJybm87DQog
ICAgfQ0KDQogICAgaWYoICEgZmlsZS0+ZGV2aWNlLT5kaXNrICkgew0KICAgICAgICBncnViX3By
aW50ZigiZGlzayBkZXZpY2UgcmVxdWlyZWQhXG4iKTsNCiAgICAgICAgcmV0dXJuIGdydWJfZXJy
bm87DQogICAgfQ0KDQogICAgZmlsZS0+cmVhZF9ob29rID0gcmVhZF9ob29rOw0KICAgIGdydWJf
ZmlsZV9yZWFkKGZpbGUsIHJCdWYsIHNpemVvZihyQnVmKSk7DQogICAgZmlsZS0+cmVhZF9ob29r
ID0gMDsNCg0KICAgIGRpc2sgPSBmaWxlLT5kZXZpY2UtPmRpc2s7DQoNCiAgICBncnViX3ByaW50
ZigiRmlsZSBzaXplOiAlbGx1XG50b3RhbF9zZWN0b3JzID0gJWxsdSIsIGZpbGUtPnNpemUsDQog
ICAgICAgICAgICBkaXNrLT50b3RhbF9zZWN0b3JzKTsNCg0KDQogICAgaWYoIGRpc2stPnBhcnRp
dGlvbiApDQogICAgICAgIHBhcnRfc3RhcnQgPSBncnViX3BhcnRpdGlvbl9nZXRfc3RhcnQoZGlz
ay0+cGFydGl0aW9uKTsNCiAgICBlbHNlDQogICAgICAgIHBhcnRfc3RhcnQgPSAwOw0KDQogICAg
Z3J1Yl9wcmludGYoIiVzWyVkXTogJWxsdVxuIiwgX19GVU5DVElPTl9fLCBfX0xJTkVfXywgcGFy
dF9zdGFydCk7DQoNCiAgICBpZiggYnRfc2VjdG9yID4gcGFydF9zdGFydCApIHsNCiAgICAgICAg
cGFydF9zdGFydCA9IGJ0X3NlY3RvciAtIHBhcnRfc3RhcnQ7DQogICAgfQ0KDQogICAgZ3J1Yl9w
cmludGYoIiVzWyVkXTogJWxsdVxuIiwgX19GVU5DVElPTl9fLCBfX0xJTkVfXywgcGFydF9zdGFy
dCk7DQoNCiAgICB7DQogICAgICAgIGludCBpPTA7DQogICAgICAgIGRvIHsNCiAgICAgICAgICAg
IGdydWJfcHJpbnRmKCIleCAiLHJCdWZbaSsrXSk7DQogICAgICAgIH0gd2hpbGUoaTw1MTIpOw0K
ICAgIH0NCg0KICAgIGdydWJfbWVtc2V0KG52YnVmLCAwLCBTRUNUT1JfU0laRSk7DQoNCiAgICBp
ZihncnViX2Rpc2tfd3JpdGUoZGlzaywgcGFydF9zdGFydCwgMCwgU0VDVE9SX1NJWkUsIG52YnVm
KSApIHsNCiAgICAgICAgZ3J1Yl9wcmludGYoIiVzICVzOiVkIERpc2sgd3JpdGUgZXJyb3IhXG4i
LCBfX0ZJTEVfXywgX19GVU5DVElPTl9fLCBfX0xJTkVfXyk7DQogICAgICAgIGdydWJfcHJpbnRm
KCJkaXNrID0gJXhcbiBwYXJ0X3N0YXJ0ID0gJWxsdVxuIiwgKHVuc2lnbmVkIGludClkaXNrLCBw
YXJ0X3N0YXJ0KTsNCiAgICB9IGVsc2UNCiAgICAgICAgZ3J1Yl9kcHJpbnRmKCJic2QiLCAiRGV2
aWNlIHJlc2V0IGRvbmUhIik7DQoNCiAgICBncnViX2ZpbGVfY2xvc2UoZmlsZSk7DQoNCiAgICBy
ZXR1cm4gZ3J1Yl9lcnJubzsNCn0NCg0K
--90e6ba6139d45db8b7049aa943f4--

