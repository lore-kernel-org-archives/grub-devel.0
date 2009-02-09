Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LWZrF-0007tt-Ex
	for mharc-grub-devel@gnu.org; Mon, 09 Feb 2009 12:23:45 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LWZrD-0007ry-9l
	for grub-devel@gnu.org; Mon, 09 Feb 2009 12:23:43 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LWZr7-0007nP-PZ
	for grub-devel@gnu.org; Mon, 09 Feb 2009 12:23:42 -0500
Received: from [199.232.76.173] (port=53774 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LWZr7-0007nF-Dx
	for grub-devel@gnu.org; Mon, 09 Feb 2009 12:23:37 -0500
Received: from fg-out-1718.google.com ([72.14.220.159]:55817)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <florian.idelberger@gmail.com>) id 1LWZr6-0007rK-Ty
	for grub-devel@gnu.org; Mon, 09 Feb 2009 12:23:37 -0500
Received: by fg-out-1718.google.com with SMTP id l27so1207978fgb.30
	for <grub-devel@gnu.org>; Mon, 09 Feb 2009 09:23:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=rK/iGFXOWqvgZhaen5ocKIlO2G7ggmz12EdrDxIQbBY=;
	b=WGAxDWJafJwe0WeVWMYavlVX9ClOJbpnUevZhEfgf9LeAazijnZGvvR935hZSzgKz3
	9CCkNMff09W+uyQN9pB938jlW17bXVHs/ssRmMBjxrxuRrbvsC7xSpeR5tX1LqUYVh42
	fOPqv14h7B3tEJKzF+C6OXd3i2K3L1izqrpkM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=mW3yC5N9+NK88PqTsNRbirN7ulxUpSweUuDEqvNplGykzlVUOSw+cV0HgzO29daI8b
	hBp9BLA3NTp7v0o3v2UcBJOnn1mj3t71yfbvhxW5uhfNmly43RT8Z1m5LvKoDCl2KWKQ
	okvvcPS0DVbufQijOMqKXFte+QDZAAM2hsNNU=
MIME-Version: 1.0
Sender: florian.idelberger@gmail.com
Received: by 10.86.92.9 with SMTP id p9mr2823014fgb.15.1234200214613; Mon, 09 
	Feb 2009 09:23:34 -0800 (PST)
In-Reply-To: <acc911d90902090627s47288f5h3f42882a108671f3@mail.gmail.com>
References: <20090208195323.GA3425@thorin>
	<acc911d90902081204o6e312c0ek1dcde1e8607bb883@mail.gmail.com>
	<20090209140914.GC4394@thorin>
	<acc911d90902090627s47288f5h3f42882a108671f3@mail.gmail.com>
Date: Mon, 9 Feb 2009 18:23:34 +0100
X-Google-Sender-Auth: e7c80792a4697033
Message-ID: <acc911d90902090923n224638efr991525a96eeaafa0@mail.gmail.com>
From: step21 <flo@terrorpop.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] USB keyboard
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
X-List-Received-Date: Mon, 09 Feb 2009 17:23:43 -0000

O.k., finally got everything patched and booted from it.
What I did: Just to be sure set root with "root=3D(hd0,2)"
then set debug=3Dusbkeyb or usb_keyboard (tried both)
then insmod uhci;insmod usb_keyboard; terminal_input usb_keyboard
I get no new promp and it "hangs".
To get debug output, do I have to include a #define DEBUG_USB_KEYBOARD
or something in the src too in addition to debug=3Dusbkeyb
?



On Mon, Feb 9, 2009 at 3:27 PM, step21 <flo@terrorpop.de> wrote:
> Thanks for clarifying this.
>
>
>
> On Mon, Feb 9, 2009 at 3:09 PM, Robert Millan <rmh@aybabtu.com> wrote:
>> On Sun, Feb 08, 2009 at 09:04:56PM +0100, step21 wrote:
>>> didn't this work already? or was this only cause of efi? just while tes=
ting
>>> the input issue on my mac i attached a usb keyboard too, and that worke=
d.
>>
>> When the firmware (BIOS/EFI/OFW) supports USB and GRUB uses its callback=
s,
>> then USB keyboards can work. =A0Using the driver helps when the firmware
>> doesn't support USB, or when its USB support is broken in some way.
>>
>> --
>> Robert Millan
>>
>> =A0The DRM opt-in fallacy: "Your data belongs to us. We will decide when=
 (and
>> =A0how) you may access your data; but nobody's threatening your freedom:=
 we
>> =A0still allow you to remove your data and not access it at all."
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
>


