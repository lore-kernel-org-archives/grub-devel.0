Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aanpp-0000p1-QW
	for mharc-grub-devel@gnu.org; Tue, 01 Mar 2016 12:11:45 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44189)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1aanpn-0000ot-Ji
	for grub-devel@gnu.org; Tue, 01 Mar 2016 12:11:44 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1aanph-0006OM-TF
	for grub-devel@gnu.org; Tue, 01 Mar 2016 12:11:43 -0500
Received: from mail-io0-x235.google.com ([2607:f8b0:4001:c06::235]:36529)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1aanph-0006OI-Mm
	for grub-devel@gnu.org; Tue, 01 Mar 2016 12:11:37 -0500
Received: by mail-io0-x235.google.com with SMTP id l127so229741103iof.3
	for <grub-devel@gnu.org>; Tue, 01 Mar 2016 09:11:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-transfer-encoding;
	bh=VYbzTUvxqvqkGTpotp/mo3dqyMpgbU5Kn9rXA2db7tY=;
	b=Nlkp3pxBmU1X5F31Q51UPd7DjEkcsHWNsHbYPZBAGbZf/QKgepN3Jw9mAtIWt0xbmB
	7kGMxmOEwl/sIqi8uMvAMyARd6VJA8YdjIRkr24xE0rf1mJSWxMIDuxKQN1o9IvEqA85
	mixXiOIRN+f+K0QVxtQfV12hBRo82Bf9cC6Gg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-transfer-encoding;
	bh=VYbzTUvxqvqkGTpotp/mo3dqyMpgbU5Kn9rXA2db7tY=;
	b=FrS6UwquzINAXneOWfhrHnxSTTu/LMiXVI8EztUpx6At2hBIwJ9UMdfY653hjp1nyb
	xi7TqO+EZpFD9hSGO0NlKvY6GihuuK4Vso63qY0QHGXI7+UgF6bKSpU3ihtilsnweZ6n
	N2ZYTHqtClFv4dDOanpI74ycL/DRN5pVUseyDQhFQb62ovRiVdiLQC51SZM18w0IkCwE
	Q5206x+KulAWUl4sQJ6yb9h2Toy+Wpa+6osdsep2NwwGU8Lvnxe12G39+Xp/LSA7BnHw
	FWZKypIBaw9XnracI/JRRf6vNRsSH+beD+mkfo+SE1weeXLxStcHP01TzHjKwheOK3kT
	ArMw==
X-Gm-Message-State: AG10YOS0SwNRu1miGUJ3c1CHwtwpsQ4BqSBUQWxtrWpgXDotGUK8IpC0axvWoVFgWLu18ayABygig0JIIFFqvtbn
MIME-Version: 1.0
X-Received: by 10.107.33.7 with SMTP id h7mr25624234ioh.30.1456852296957; Tue,
	01 Mar 2016 09:11:36 -0800 (PST)
Received: by 10.64.128.38 with HTTP; Tue, 1 Mar 2016 09:11:36 -0800 (PST)
In-Reply-To: <56CDEB27.6060606@gmail.com>
References: <1455898714-25127-1-git-send-email-leif.lindholm@linaro.org>
	<1455898714-25127-2-git-send-email-leif.lindholm@linaro.org>
	<56CABF64.7020003@gmail.com>
	<20160222140255.GO1159@bivouac.eciton.net>
	<56CB3DB9.4050102@gmail.com>
	<20160224115921.GU1159@bivouac.eciton.net>
	<CAA91j0XqTGQ1jGB7AhJ7GKyn2EumdzYR+-SBty+uF3wz+oCj8Q@mail.gmail.com>
	<20160224135738.GV1159@bivouac.eciton.net>
	<56CDEB27.6060606@gmail.com>
Date: Tue, 1 Mar 2016 17:11:36 +0000
Message-ID: <CAF7UmSwm3d79Yw4Wz+xwpP97e4re6rsqxkyB5+r8=J6z2F8K2Q@mail.gmail.com>
Subject: Re: [PATCH 1/2] disk: Add support for device-specific malloc function
From: Leif Lindholm <leif.lindholm@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4001:c06::235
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
X-List-Received-Date: Tue, 01 Mar 2016 17:11:44 -0000

On 24 February 2016 at 17:40, Andrei Borzenkov <arvidjaar@gmail.com> wrote:
> 24.02.2016 16:57, Leif Lindholm =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>> On Wed, Feb 24, 2016 at 03:09:13PM +0300, Andrei Borzenkov wrote:
>>>>> Could you test attached patch with your alignment fixes on top. This
>>>>> implements my idea of using shared buffers. Seems to work in naive te=
sting.
>>>>
>>>> Testing this with a grub-mkstandalone image, I get:
>>>>
>>>> kern/dl.c:556: flushing 0x10f1 bytes at 0x9ffb5ac20
>>>> kern/dl.c:649: module name: tar
>>>> kern/dl.c:650: init function: 0x9ffb5b220
>>>> kern/disk.c:217: Opening `memdisk'...
>>>> kern/fs.c:56: Detecting tarfs...
>>>>
>>>> And then spectacular crash in UEFI due to an EL2 translation fault.
>>>
>>> To be sure - is it with my patch alone or with your patches? If some
>>> more patches are used - could you send exact diff to trunk to avoid
>>> misunderstanding?
>>
>> Double checked with only your patch on top of
>> 1b782e902e69516f82158203674d4951a40c82d4 (previously running with
>> _only_ my alignment fixup in efidisk.c). Same behaviour.
>
> I cannot reproduce it on x86_64 (also with mm-debug enabled) and I do
> not know how to load standalone image on ppc; is it possible to use QEMU
> to run ARM64 (I assume you have it)? If not what are options to test it?
>
> Anyway, there was one problem I fixed later (although I did not get any
> issue before as well), I attach updated version. Thank you for testing!

I can confirm that:
1) The first patch exhibits no bad behaviour on QEMU [1].
2) The second patch exhibits no bad behaviour on either QEMU nor HW.

This still generates fixups in efidisk for each call though.
Could I rework my disk->malloc patch on top of this for 2.02 release?

/
    Leif

[1] qemu-system-aarch64 -m 1024 -cpu cortex-a57 -M virt -bios
QEMU_EFI.fd -nographic -hda fat:fat/
With QEMU_EFI.fd from
http://releases.linaro.org/components/kernel/uefi-linaro/16.02/debug/qemu64=
/
And fat/ being a directory holding the image generated with grub-mkstandalo=
ne.

