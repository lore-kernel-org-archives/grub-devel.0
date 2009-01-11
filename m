Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LLqJz-0002f6-F2
	for mharc-grub-devel@gnu.org; Sat, 10 Jan 2009 21:45:03 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LLqJx-0002dC-FR
	for grub-devel@gnu.org; Sat, 10 Jan 2009 21:45:01 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LLqJw-0002d0-Mo
	for grub-devel@gnu.org; Sat, 10 Jan 2009 21:45:01 -0500
Received: from [199.232.76.173] (port=39567 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LLqJw-0002cx-JN
	for grub-devel@gnu.org; Sat, 10 Jan 2009 21:45:00 -0500
Received: from mail-fx0-f17.google.com ([209.85.220.17]:37473)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <pxwpxw8@gmail.com>) id 1LLqJw-0003TI-1E
	for grub-devel@gnu.org; Sat, 10 Jan 2009 21:45:00 -0500
Received: by fxm10 with SMTP id 10so1657084fxm.18
	for <grub-devel@gnu.org>; Sat, 10 Jan 2009 18:44:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=25uiNoUFwzFajJmkNIkq3IzpdHAlMM6yOIrPj2kMmto=;
	b=nh7Xmh+hpSfIdNk1svnqgoUtNYweXQJ01TjuX1CDsc4Uq90gq5FRD0LYvgzN3ix+Gk
	r2buLnrGmFuhi9hdwLZWSciyYQY5lbBqGtBv+iKTKs00GaDGL7wJuZEvpdue9eQmsx1Z
	vfJNmkYvNzwYfo+B4Q4EiWFA+ADwJfvA7IgUI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=PjLBphhcNu1P8xIqGETwRTPytH1mF+l5q389Es+cy9NBWxJb11gy2zvHaw5TX/5K2P
	23QSnrmh/8zJ8XK5Ywn8rVcKzEzkRwfKRE0nKjrlWQ2TlvS/i5ZXrOGXSCyYAiK3WF4G
	NT2QLxsuqMh+MYyxmYcND3eZTBphVSawh+9sI=
MIME-Version: 1.0
Received: by 10.181.205.3 with SMTP id h3mr9414508bkq.91.1231641897244; Sat, 
	10 Jan 2009 18:44:57 -0800 (PST)
In-Reply-To: <48f46e890901080402g678703a9xcd3261d16ec45427@mail.gmail.com>
References: <90cb5db20901061342x6c517037u26f50ef7e6bfb36c@mail.gmail.com>
	<48f46e890901080402g678703a9xcd3261d16ec45427@mail.gmail.com>
Date: Sun, 11 Jan 2009 13:44:57 +1100
Message-ID: <48f46e890901101844j5563ad85w9d9d60ab782590c4@mail.gmail.com>
From: peter cros <pxwpxw8@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001636c5a345c698a004602bf90c
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: EFI Boot on MacPro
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
X-List-Received-Date: Sun, 11 Jan 2009 02:45:01 -0000

--001636c5a345c698a004602bf90c
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

iMac8,1 - grub.efi x86_64 hangs.

built and run on the imac81 --with-platfrom=efi --target=x86_64
version 1913 and 1940 (current).

Host ubuntu 810 amd64 kernel Linux im64 2.6.27-9-server #1 SMP Thu Nov 20
22:56:07 UTC 2008 x86_64 GNU/Linux

grub.efi appears to be accepted by the firmware (started), but hangs
immediately without any message.
Tried with macosx bless, and with rEFIt, on HD and external usb.

 This differs from the 64/32 mismatch behaviour with the refit message
'unsupported while loading grub.efi') or the apple boot default to MacOSX.

The x86_64 reult is different - bug in the start up?

I will try to get some debug info.

--001636c5a345c698a004602bf90c
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

iMac8,1 - grub.efi x86_64 hangs.<br><br>built and run on the imac81 --with-=
platfrom=3Defi --target=3Dx86_64<br>version 1913 and 1940 (current).<br><br=
>Host ubuntu 810 amd64 kernel Linux im64 2.6.27-9-server #1 SMP Thu Nov 20 =
22:56:07 UTC 2008 x86_64 GNU/Linux<br>
<br>grub.efi appears to be accepted by the firmware (started), but hangs im=
mediately without any message. <br>Tried with macosx bless, and with rEFIt,=
 on HD and external usb.<br><br>&nbsp;This differs from the 64/32 mismatch =
behaviour with the refit message &#39;unsupported while loading grub.efi&#3=
9;) or the apple boot default to MacOSX. <br>
<br>The x86_64 reult is different - bug in the start up?<br><br>I will try =
to get some debug info.<br>

--001636c5a345c698a004602bf90c--


