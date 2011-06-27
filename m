Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Qb8vG-0000lO-Ua
	for mharc-grub-devel@gnu.org; Mon, 27 Jun 2011 06:20:07 -0400
Received: from eggs.gnu.org ([140.186.70.92]:51701)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Qb8v9-0000iA-QX
	for grub-devel@gnu.org; Mon, 27 Jun 2011 06:20:05 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Qb8v6-00042Y-OW
	for grub-devel@gnu.org; Mon, 27 Jun 2011 06:19:59 -0400
Received: from mail-wy0-f169.google.com ([74.125.82.169]:41649)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Qb8v5-00042U-Ue
	for grub-devel@gnu.org; Mon, 27 Jun 2011 06:19:56 -0400
Received: by wyg36 with SMTP id 36so3768651wyg.0
	for <grub-devel@gnu.org>; Mon, 27 Jun 2011 03:19:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=TmjSlxbnJa63AvXgKREAHP7jCZHQ+WAuvZ//fYVTw2g=;
	b=tkHiCmMAmDc+Zv9H4g6QCcEQz7Y3YJdxf0z+NU2zM9H9Z4lhv1P+qN+fSqiBLQTTAw
	EHB9KExdzCxVbInGBgov04wAqvrjTG9rJbgKj9nLCd21DThoBiuMpNqYp44CGhPM/r0y
	2sK6/TerhphpO8MWj2gqijLeSyG8op2LWOxGk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=xZrY/vYY034Ghz0skjkMHO2SDd7aAwRxnKHXm6ETTbgHQ1pi4VOeFb9J+jgPR8kdkl
	VKNTkbBwGecjhUZRJZ0wIqknV2crG1QWDu4icSPv48HFLK72KT237D+KJgKSx+s/whFm
	idi7wDy+1ed5tNL5DPGIKo7yALHGJVN2lpF+g=
Received: by 10.227.37.83 with SMTP id w19mr1577259wbd.101.1309169994137;
	Mon, 27 Jun 2011 03:19:54 -0700 (PDT)
Received: from debian.x201.phnet (224.82.63.81.cust.bluewin.ch [81.63.82.224])
	by mx.google.com with ESMTPS id
	ej7sm3970172wbb.53.2011.06.27.03.19.52
	(version=TLSv1/SSLv3 cipher=OTHER);
	Mon, 27 Jun 2011 03:19:53 -0700 (PDT)
Message-ID: <4E085945.3010408@gmail.com>
Date: Mon, 27 Jun 2011 12:19:49 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.17) Gecko/20110606 Iceowl/1.0b2 Icedove/3.1.10
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: Grub2 can not detect usb disk
References: <4E030EF9.4060907@163.com>	<4E034071.9040205@gmail.com>	<4E03FD0C.2060400@163.com>	<4E084A56.1030908@163.com>	<4E084D04.4040001@gmail.com>
	<4E0855C6.8060704@viatech.com.cn>
In-Reply-To: <4E0855C6.8060704@viatech.com.cn>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig0BD178436BD86E0AD9860361"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.169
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
X-List-Received-Date: Mon, 27 Jun 2011 10:20:05 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig0BD178436BD86E0AD9860361
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 27.06.2011 12:04, Rock Cui wrote:
> If I run "usb", it reboot right now.
>
Which GRUB version is it?
>> On 27.06.2011 11:16, Cui Lei wrote:
>>>  Hi all,
>>> I have gotten the uhci.mod and usbms.mod, then I insmoded them. But I=

>>> still can not see a usb device.
>> What does "usb" (from usbtest.mod) say?
>>
>>> I set "debug=3Dall" and
>>> got the following results:
>>>
>>> /********************************************************************=
*********************************************************/
>>>   1 grub> insmod uhci
>>>   2 [...]
>>>   3 kern/dl.c:556: module name: uhci
>>>   4
>>>   5 kern/dl.c:557: init function: 0x7fe393ce
>>>   6
>>>   7 bus/usb/uhci.c:178: class=3D0x0c 0x03 interface 0x00 base=3D0x300=
0
>>>   8
>>>   9 bus/usb/uhci.c:268: UHCI initialized
>>>  10 bus/usb/uhci.c:178: class=3D0x0c 0x03 interface 0x00 base=3D0x302=
0
>>>  11
>>>  12 bus/usb/uhci.c:268: UHCI initialized
>>>  13 bus/usb/uhci.c:178: class=3D0x0c 0x03 interface 0x00 base=3D0x304=
0
>>>  14
>>>  15 bus/usb/uhci.c:268: UHCI initialized
>>>  16 bus/usb/uhci.c:178: class=3D0x0c 0x03 interface 0x00 base=3D0x306=
0
>>>  17
>>>  18 bus/usb/uhci.c:268: UHCI initialized
>>>  19 bus/usb/uhci.c:644: detect=3D0x480 port=3D0
>>>  20
>>>  21 bus/usb/uhci.c:644: detect=3D0x480 port=3D1
>>>  22
>>>  23 bus/usb/uhci.c:644: detect=3D0x493 port=3D0
>>>  24
>>>  25 bus/usb/uhci.c:586: enable=3D1 port=3D0
>>>  26
>>>  27 bus/usb/uhci.c:597: detect=3D0x493
>>>  28
>>>  29 bus/usb/uhci.c:606: reset completed
>>>  30
>>>  31 bus/usb/uhci.c:613: waiting for the port to be enabled
>>>  32
>>>  33 bus/usb/uhci.c:621: >3detect=3D0x497
>>>  34
>>>  35 bus/usb/usbtrans.c:43: control: reqtype=3D0x80 req=3D0x06 val=3D0=
x100
>>> idx=3D0x00 size=3D18
>>>  36
>>>  37 bus/usb/uhci.c:402: transaction: endp=3D0, type=3D2, addr=3D0, to=
ggle=3D0,
>>> size=3D8 data=3D0x7fccc td=3D0x5ff87000
>>>  38
>>>  39 bus/usb/uhci.c:402: transaction: endp=3D0, type=3D0, addr=3D0, to=
ggle=3D1,
>>> size=3D18 data=3D0x5ff8d760 td=3D0x5ff87020
>>>  40
>>>  41 bus/usb/uhci.c:402: transaction: endp=3D0, type=3D1, addr=3D0, to=
ggle=3D1,
>>> size=3D0 data=3D0x0 td=3D0x5ff87040
>>>  42
>>>  43 bus/usb/uhci.c:476: setup transaction 0
>>>  44
>>>  45 bus/usb/uhci.c:482: initiate transaction
>>>  46
>>>  47 bus/usb/uhci.c:494: >t status=3D0x18800000 data=3D0x7fcc0 td=3D0x=
5ff87000
>>>  48
>>>  49 bus/usb/uhci.c:500: t status=3D0x18800000
>>>  50
>>>  51 bus/usb/uhci.c:494: >t status=3D0x18800000 data=3D0x7fcc0 td=3D0x=
5ff87000
>>>  52
>>>  53 bus/usb/uhci.c:500: t status=3D0x18800000
>>>  54
>>>  55 bus/usb/uhci.c:494: >t status=3D0x18800000 data=3D0x7fcc0 td=3D0x=
5ff87000
>>>  56
>>>  57 bus/usb/uhci.c:500: t status=3D0x18800000
>>>  [...](retry...)
>>>  bus/usb/uhci.c:541: transaction timed out
>>>  bus/usb/uhci.c:551: transaction failed
>>>
>>> [...]
>>>
>>> 169 bus/usb/uhci.c:644: detect=3D0x480 port=3D1
>>> 170
>>> 171 bus/usb/uhci.c:676: registered
>>> 172
>>> 173 script/script.c:65: free 0x7fe73fd0
>>> 174
>>> 175 script/script.c:65: free 0x7fe74000
>>> 176
>>> 177 script/script.c:65: free 0x7fe74030
>>> 178
>>> 179 script/script.c:65: free 0x7fe73f80
>>> 180
>>> 181 script/script.c:65: free 0x7fe73fa0
>>> 182 .
>>> 183 script/script.c:65: free 0x7fe50620
>>> 184
>>> 185 script/script.c:65: free 0x7fe50570
>>> 186
>>> 187 script/script.c:65: free 0x7fe50590
>>> /********************************************************************=
************************************/
>>>
>>> Can anyone give me some advices?
>>> Thanks for your time.
>>>
>>> BRs,
>>>
>>> Rock.
>>>
>>>
>>>
>>>
>>>> Thank you for you help, I searched them in my grub1.98 folder, but
>>>> did not find any one. I found them in the grub1.99rc folder. I think=

>>>> may be I lost some configure option, but I built them with the same
>>>> configure option:
>>>>
>>>> ./configure --with-platform=3Dcoreboot
>>>>
>>>>
>>>>
>>>>> On 23.06.2011 12:01, Cui Lei wrote:
>>>>>> Hi all,
>>>>>> I had build a coreboot with grub-1.98 as payload and I can use it =
to
>>>>>> boot ubuntu11.04. Now I want to use it to boot
>>>>>> the ubuntu11.04 liveUSB, but it seems the usb device can not be de=
tected
>>>>>> or grub don't do that, because when I
>>>>>> type "ls", just get "memdisk" and "ata0". I don't know which modul=
e I
>>>>>> need to add in.
>>>>> usbms and uhci or ohci depending on USB controller
>>>>>>  In addition, where can I get
>>>>>> the detail about those grub2' modules ?
>>>>>>
>>>>>> BRs,
>>>>>>
>>>>>> Rock.
>>>>>>
>>>>>>
>>>>>> _______________________________________________
>>>>>> Grub-devel mailing list
>>>>>> Grub-devel@gnu.org
>>>>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>>>>>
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



--------------enig0BD178436BD86E0AD9860361
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk4IWUUACgkQNak7dOguQgkKNgD+PF+jrvNI25GjEhDZyhTIONfj
ZvPbmuDPY0RP/u4byyABALs80+jprbt0RUbTJpX+c8CWeGyyGItljAtgB5yPFwb8
=Hy4k
-----END PGP SIGNATURE-----

--------------enig0BD178436BD86E0AD9860361--

