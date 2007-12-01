Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IyT9C-000638-8c
	for mharc-grub-devel@gnu.org; Sat, 01 Dec 2007 09:16:46 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IyT99-000632-RN
	for grub-devel@gnu.org; Sat, 01 Dec 2007 09:16:43 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IyT97-00062q-9J
	for grub-devel@gnu.org; Sat, 01 Dec 2007 09:16:42 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IyT97-00062n-4F
	for grub-devel@gnu.org; Sat, 01 Dec 2007 09:16:41 -0500
Received: from rv-out-0910.google.com ([209.85.198.191])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1IyT96-0001MP-R9
	for grub-devel@gnu.org; Sat, 01 Dec 2007 09:16:41 -0500
Received: by rv-out-0910.google.com with SMTP id c27so2897229rvf
	for <grub-devel@gnu.org>; Sat, 01 Dec 2007 06:16:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:mime-version:content-type;
	bh=jC4zdj5FKhZ1qKkUghA4IujJlHTVbGlrdFZSV+m1ASo=;
	b=Bl/5A8hGfuTeHDQ+rtajmguEMJGzOok6I1Mm8Oxw8PD9lOll8/5ip8mZxVtk4dvtbPkEEyqckWEAid66FE4ZNoE6HAYsl2kOGIUJ3u7YTRMNH0LpgRUPRpcj9m996WkjEiXsCClZMKpnrsEm2HjPE9wU4D2SMI+/jeLtkqXoSRo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=received:message-id:date:from:to:subject:mime-version:content-type;
	b=TsHT1igA1nsG4iUfoe4et26OlPJDM+QuOEuX5XI+7NV0WXtASCMumLwVI7xRzJZQwCIiA5HhlbjuWIWZ6Fx9kPqbPTw53YM/OaTTlBLk7S6chhjUjZhSFYuae6rhvCNKUYcKuYwJTFSh+aGuNvRtFhPFD+Y1LElJlLHpfWvvvBk=
Received: by 10.141.153.16 with SMTP id f16mr4597071rvo.1196518599120;
	Sat, 01 Dec 2007 06:16:39 -0800 (PST)
Received: by 10.35.48.5 with HTTP; Sat, 1 Dec 2007 06:16:38 -0800 (PST)
Message-ID: <ca0f59980712010616p2791f2c0hb8e76ad9e9b9994e@mail.gmail.com>
Date: Sat, 1 Dec 2007 22:16:38 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; 
	boundary="----=_Part_4650_5185984.1196518599022"
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Convert grub2 kernel core.img to linux kernel format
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
X-List-Received-Date: Sat, 01 Dec 2007 14:16:44 -0000

------=_Part_4650_5185984.1196518599022
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi,

I've just written a header file that can be used to convert core.img
to linux kernel format:

cat lnxhdr.bin core.img > grub2.bin

You can then load grub2.bin from syslinux/isolinux/pxelinux/lilo or
any other boot loader that supports linux kernel.

qemu support linux kernel as well. Now you can start grub2 like this:

qemu -kernel grub2.bin -hda aa.dsk

To compile lnxhdr.bin, use the following commands:

gcc -nostdlib -Wl,-N -o lnxhdr lnxhdr.S
objcopy -O binary lnxhdr lnxhdr.bin

-- 
Bean

------=_Part_4650_5185984.1196518599022
Content-Type: application/zip; name=lnxhdr.zip
Content-Transfer-Encoding: base64
X-Attachment-Id: f_f9o86srg0
Content-Disposition: attachment; filename=lnxhdr.zip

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
------=_Part_4650_5185984.1196518599022--


