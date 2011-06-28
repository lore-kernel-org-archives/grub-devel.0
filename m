Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QbQLy-0003aX-9w
	for mharc-grub-devel@gnu.org; Tue, 28 Jun 2011 00:56:50 -0400
Received: from eggs.gnu.org ([140.186.70.92]:54046)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QbQLt-0003ZU-9x
	for grub-devel@gnu.org; Tue, 28 Jun 2011 00:56:46 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QbQLn-0002DL-8A
	for grub-devel@gnu.org; Tue, 28 Jun 2011 00:56:45 -0400
Received: from mail-ww0-f49.google.com ([74.125.82.49]:37369)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QbQLm-0002Cq-S8
	for grub-devel@gnu.org; Tue, 28 Jun 2011 00:56:39 -0400
Received: by wwf22 with SMTP id 22so4285500wwf.30
	for <grub-devel@gnu.org>; Mon, 27 Jun 2011 21:56:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=XpXv59en6BQrVvsCrJHPDERhf7f2/MOqz6ABqVuRIS4=;
	b=v0ZYUGyonjdLnA2p82BkRkvcnQe7kxuYGSbQ/zlIkBOVTXU/ZehCUh8ar9qmzPRZvp
	BSAzVO3dp266TKS7YDqriv9YGUVHqco/RYj+Lvbl2Mr78CSE/nkSewsLYSGIQCeJ5X5u
	Gi+7R8WbNAEBB+A7+oaBKArtA7Ouvp//5/Dqk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=axMqsBRiXXXvVcz2a9/I4pFHd23t76Xr02oyDEHOUIm6zda/+q7qMw+1gUy4we3baO
	0o32QeFxSMmUUYa13JgcJLS0/ORIu9Tx0JzWLG3fBjZ4iIqxNQ+qAYviSiTyLmeMDICj
	eBv2ITlVJ+z5Hp8OpF7nvhudSVya/9XyniZWY=
Received: by 10.227.19.209 with SMTP id c17mr6095174wbb.8.1309236997819;
	Mon, 27 Jun 2011 21:56:37 -0700 (PDT)
Received: from debian.x201.phnet (68-33.203-62.cust.bluewin.ch [62.203.33.68])
	by mx.google.com with ESMTPS id
	ei4sm4555909wbb.43.2011.06.27.21.56.35
	(version=TLSv1/SSLv3 cipher=OTHER);
	Mon, 27 Jun 2011 21:56:36 -0700 (PDT)
Message-ID: <4E095F02.9050504@gmail.com>
Date: Tue, 28 Jun 2011 06:56:34 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.17) Gecko/20110606 Iceowl/1.0b2 Icedove/3.1.10
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: Grub2 can not detect usb disk
References: <4E030EF9.4060907@163.com>	<4E034071.9040205@gmail.com>	<4E03FD0C.2060400@163.com>	<4E084A56.1030908@163.com>	<4E084D04.4040001@gmail.com>	<4E0855C6.8060704@viatech.com.cn>	<4E085945.3010408@gmail.com>
	<4E092C1B.70906@viatech.com.cn>
In-Reply-To: <4E092C1B.70906@viatech.com.cn>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig884DAA76C78F483C33085373"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.49
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 28 Jun 2011 04:56:47 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig884DAA76C78F483C33085373
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 28.06.2011 03:19, Rock Cui wrote:
> COREBOOTV4   GRUB1.98
>
USB in 1.98 has a lot of problems. Please use something more recent.
Ideally HEAD
>> Which GRUB version is it?
>>>> On 27.06.2011 11:16, Cui Lei wrote:
>>>>>  Hi all,
>>>>> I have gotten the uhci.mod and usbms.mod, then I insmoded them. But=
 I
>>>>> still can not see a usb device.
>>>> What does "usb" (from usbtest.mod) say?
>>>>
>>>>> I set "debug=3Dall" and
>>>>> got the following results:
>>>>>
>>>>> /******************************************************************=
***********************************************************/
>>>>>   1 grub> insmod uhci
>>>>>   2 [...]
>>>>>   3 kern/dl.c:556: module name: uhci
>>>>>   4
>>>>>   5 kern/dl.c:557: init function: 0x7fe393ce
>>>>>   6
>>>>>   7 bus/usb/uhci.c:178: class=3D0x0c 0x03 interface 0x00 base=3D0x3=
000
>>>>>   8
>>>>>   9 bus/usb/uhci.c:268: UHCI initialized
>>>>>  10 bus/usb/uhci.c:178: class=3D0x0c 0x03 interface 0x00 base=3D0x3=
020
>>>>>  11
>>>>>  12 bus/usb/uhci.c:268: UHCI initialized
>>>>>  13 bus/usb/uhci.c:178: class=3D0x0c 0x03 interface 0x00 base=3D0x3=
040
>>>>>  14
>>>>>  15 bus/usb/uhci.c:268: UHCI initialized
>>>>>  16 bus/usb/uhci.c:178: class=3D0x0c 0x03 interface 0x00 base=3D0x3=
060
>>>>>  17
>>>>>  18 bus/usb/uhci.c:268: UHCI initialized
>>>>>  19 bus/usb/uhci.c:644: detect=3D0x480 port=3D0
>>>>>  20
>>>>>  21 bus/usb/uhci.c:644: detect=3D0x480 port=3D1
>>>>>  22
>>>>>  23 bus/usb/uhci.c:644: detect=3D0x493 port=3D0
>>>>>  24
>>>>>  25 bus/usb/uhci.c:586: enable=3D1 port=3D0
>>>>>  26
>>>>>  27 bus/usb/uhci.c:597: detect=3D0x493
>>>>>  28
>>>>>  29 bus/usb/uhci.c:606: reset completed
>>>>>  30
>>>>>  31 bus/usb/uhci.c:613: waiting for the port to be enabled
>>>>>  32
>>>>>  33 bus/usb/uhci.c:621: >3detect=3D0x497
>>>>>  34
>>>>>  35 bus/usb/usbtrans.c:43: control: reqtype=3D0x80 req=3D0x06 val=3D=
0x100
>>>>> idx=3D0x00 size=3D18
>>>>>  36
>>>>>  37 bus/usb/uhci.c:402: transaction: endp=3D0, type=3D2, addr=3D0, =
toggle=3D0,
>>>>> size=3D8 data=3D0x7fccc td=3D0x5ff87000
>>>>>  38
>>>>>  39 bus/usb/uhci.c:402: transaction: endp=3D0, type=3D0, addr=3D0, =
toggle=3D1,
>>>>> size=3D18 data=3D0x5ff8d760 td=3D0x5ff87020
>>>>>  40
>>>>>  41 bus/usb/uhci.c:402: transaction: endp=3D0, type=3D1, addr=3D0, =
toggle=3D1,
>>>>> size=3D0 data=3D0x0 td=3D0x5ff87040
>>>>>  42
>>>>>  43 bus/usb/uhci.c:476: setup transaction 0
>>>>>  44
>>>>>  45 bus/usb/uhci.c:482: initiate transaction
>>>>>  46
>>>>>  47 bus/usb/uhci.c:494: >t status=3D0x18800000 data=3D0x7fcc0 td=3D=
0x5ff87000
>>>>>  48
>>>>>  49 bus/usb/uhci.c:500: t status=3D0x18800000
>>>>>  50
>>>>>  51 bus/usb/uhci.c:494: >t status=3D0x18800000 data=3D0x7fcc0 td=3D=
0x5ff87000
>>>>>  52
>>>>>  53 bus/usb/uhci.c:500: t status=3D0x18800000
>>>>>  54
>>>>>  55 bus/usb/uhci.c:494: >t status=3D0x18800000 data=3D0x7fcc0 td=3D=
0x5ff87000
>>>>>  56
>>>>>  57 bus/usb/uhci.c:500: t status=3D0x18800000
>>>>>  [...](retry...)
>>>>>  bus/usb/uhci.c:541: transaction timed out
>>>>>  bus/usb/uhci.c:551: transaction failed
>>>>>
>>>>> [...]
>>>>>
>>>>> 169 bus/usb/uhci.c:644: detect=3D0x480 port=3D1
>>>>> 170
>>>>> 171 bus/usb/uhci.c:676: registered
>>>>> 172
>>>>> 173 script/script.c:65: free 0x7fe73fd0
>>>>> 174
>>>>> 175 script/script.c:65: free 0x7fe74000
>>>>> 176
>>>>> 177 script/script.c:65: free 0x7fe74030
>>>>> 178
>>>>> 179 script/script.c:65: free 0x7fe73f80
>>>>> 180
>>>>> 181 script/script.c:65: free 0x7fe73fa0
>>>>> 182 .
>>>>> 183 script/script.c:65: free 0x7fe50620
>>>>> 184
>>>>> 185 script/script.c:65: free 0x7fe50570
>>>>> 186
>>>>> 187 script/script.c:65: free 0x7fe50590
>>>>> /******************************************************************=
**************************************/
>>>>>
>>>>> Can anyone give me some advices?
>>>>> Thanks for your time.
>>>>>
>>>>> BRs,
>>>>>
>>>>> Rock.
>>>>>
>>>>>
>>>>>
>>>>>
>>>>>> Thank you for you help, I searched them in my grub1.98 folder, but=

>>>>>> did not find any one. I found them in the grub1.99rc folder. I thi=
nk
>>>>>> may be I lost some configure option, but I built them with the sam=
e
>>>>>> configure option:
>>>>>>
>>>>>> ./configure --with-platform=3Dcoreboot
>>>>>>
>>>>>>
>>>>>>
>>>>>>> On 23.06.2011 12:01, Cui Lei wrote:
>>>>>>>> Hi all,
>>>>>>>> I had build a coreboot with grub-1.98 as payload and I can use i=
t to
>>>>>>>> boot ubuntu11.04. Now I want to use it to boot
>>>>>>>> the ubuntu11.04 liveUSB, but it seems the usb device can not be =
detected
>>>>>>>> or grub don't do that, because when I
>>>>>>>> type "ls", just get "memdisk" and "ata0". I don't know which mod=
ule I
>>>>>>>> need to add in.
>>>>>>> usbms and uhci or ohci depending on USB controller
>>>>>>>>  In addition, where can I get
>>>>>>>> the detail about those grub2' modules ?
>>>>>>>>
>>>>>>>> BRs,
>>>>>>>>
>>>>>>>> Rock.
>>>>>>>>
>>>>>>>>
>>>>>>>> _______________________________________________
>>>>>>>> Grub-devel mailing list
>>>>>>>> Grub-devel@gnu.org
>>>>>>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>>>>>>>
>>>>>>> _______________________________________________
>>>>>>> Grub-devel mailing list
>>>>>>> Grub-devel@gnu.org
>>>>>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>>>>> _______________________________________________
>>>>>> Grub-devel mailing list
>>>>>> Grub-devel@gnu.org
>>>>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>>>> _______________________________________________
>>>>> Grub-devel mailing list
>>>>> Grub-devel@gnu.org
>>>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>>> _______________________________________________
>>>> Grub-devel mailing list
>>>> Grub-devel@gnu.org
>>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>> _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig884DAA76C78F483C33085373
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk4JXwIACgkQNak7dOguQgmH/AD/Ts059MzCWLxMc3lPj1EaKc4T
N4j92upsHbOWGG1nw0cBAI/lEgHambjJWkIFT22gn1PN5cd/TxdYBqSHm0FejfY0
=fywA
-----END PGP SIGNATURE-----

--------------enig884DAA76C78F483C33085373--

